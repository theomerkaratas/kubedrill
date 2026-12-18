"""What the env service does when it starts. Docker is faked."""
import os
import sys
import tempfile
import unittest
from pathlib import Path
from unittest import mock

backend = Path(__file__).resolve().parents[2]
sys.path[:0] = [str(backend), str(backend / "env")]
os.environ.setdefault("NODE_IMAGE", "test")
with mock.patch.dict(sys.modules, {"aiohttp": mock.MagicMock()}):
    import server  # noqa: E402


class Boot(unittest.IsolatedAsyncioTestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.markers = {name: os.path.join(tmp.name, name)
                        for name in ("STOPPED_MARKER", "DELETED_MARKER", "WARM_MARKER")}
        self.running = []
        self.calls = []

        async def run(*cmd, **_):
            self.calls.append(cmd)
            return 0, "\n".join(self.running) if cmd[:2] == ("docker", "ps") else ""

        life = server.Lifecycle(stop_cluster=None, start_cluster=None, delete_cluster=None,
                                create_spare=None, pause_spare=None, check_guard=None, log=lambda _: None)
        for name, value in {**self.markers, "run": run, "life": life, "set_state": life.set_state,
                             "verify_content": lambda: None}.items():
            patcher = mock.patch.object(server, name, value)
            patcher.start()
            self.addCleanup(patcher.stop)

    def mark(self, name):
        Path(self.markers[name]).write_text("cka-control-plane\ncka-worker")

    def stops(self):
        return [c for c in self.calls if c[:2] == ("docker", "stop")]

    async def test_nodes_that_docker_brought_back_are_stopped(self):
        self.mark("STOPPED_MARKER")
        self.running = ["cka-control-plane", "cka-worker"]
        await server.boot()
        self.assertEqual(self.stops(), [("docker", "stop", "-t", "30", "cka-control-plane", "cka-worker")])
        self.assertEqual(server.life.state, "stopped")

    async def test_the_marker_is_kept_as_it_was(self):
        self.mark("STOPPED_MARKER")
        self.running = ["cka-worker"]
        await server.boot()
        self.assertEqual(Path(self.markers["STOPPED_MARKER"]).read_text(), "cka-control-plane\ncka-worker")

    async def test_a_warm_spare_that_came_back_is_stopped(self):
        self.mark("WARM_MARKER")
        self.running = ["cka-control-plane"]
        await server.boot()
        self.assertEqual(len(self.stops()), 1)

    async def test_questions_the_lab_cannot_run_stop_the_start(self):
        def refuse():
            raise server.content.ContentError("Questions 9.0.0 use format 2")
        with mock.patch.object(server, "verify_content", refuse):
            await server.boot()
        self.assertEqual(server.life.state, "error")
        self.assertIn("format 2", server.life.detail)
        self.assertEqual(self.calls, [])

    async def test_nothing_to_do_when_the_nodes_stayed_off(self):
        self.mark("STOPPED_MARKER")
        await server.boot()
        self.assertEqual(self.stops(), [])
        self.assertEqual(server.life.state, "stopped")


if __name__ == "__main__":
    unittest.main()
