"""The env service refuses terminals beyond MAX_TERMINALS. Docker and aiohttp are faked."""
import os
import sys
import unittest
from pathlib import Path
from unittest import mock

backend = Path(__file__).resolve().parents[2]
sys.path[:0] = [str(backend), str(backend / "env")]
os.environ.setdefault("NODE_IMAGE", "test")
with mock.patch.dict(sys.modules, {"aiohttp": mock.MagicMock()}):
    import server  # noqa: E402


class TerminalLimit(unittest.IsolatedAsyncioTestCase):
    async def open(self):
        ws = mock.MagicMock()
        ws.prepare = mock.AsyncMock()
        ws.close = mock.AsyncMock()
        with mock.patch.object(server.web, "WebSocketResponse", return_value=ws), \
                mock.patch.object(server, "life", mock.MagicMock(state="ready")), \
                mock.patch.object(server.subprocess, "Popen") as popen:
            await server.terminal(mock.MagicMock())
        return ws, popen

    def setUp(self):
        self.addCleanup(setattr, server, "open_terminals", server.open_terminals)

    async def test_refuses_when_full(self):
        server.open_terminals = server.MAX_TERMINALS
        ws, popen = await self.open()
        ws.close.assert_awaited_once()
        self.assertEqual(ws.close.await_args.kwargs["code"], 1013)
        popen.assert_not_called()
        self.assertEqual(server.open_terminals, server.MAX_TERMINALS)

    async def test_not_ready_does_not_count(self):
        server.open_terminals = 0
        with mock.patch.object(server, "life", mock.MagicMock(state="starting")):
            ws = mock.MagicMock(prepare=mock.AsyncMock(), close=mock.AsyncMock())
            with mock.patch.object(server.web, "WebSocketResponse", return_value=ws):
                await server.terminal(mock.MagicMock())
        self.assertEqual(server.open_terminals, 0)


if __name__ == "__main__":
    unittest.main()
