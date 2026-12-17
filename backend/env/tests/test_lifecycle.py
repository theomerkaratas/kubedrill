"""python3 -m unittest discover -s backend/env/tests"""
import asyncio
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import json  # noqa: E402

from lifecycle import Lifecycle, describe, explain_timeout, setup_progress  # noqa: E402


class Base(unittest.IsolatedAsyncioTestCase):
    def setUp(self):
        self.now = 1000.0
        self.calls = []
        self.checking = False
        self.start_error = None
        self.spare_error = None
        self.pause_error = None

        async def create_spare():
            self.calls.append("create spare")
            if self.spare_error:
                raise RuntimeError(self.spare_error)

        async def pause_spare():
            self.calls.append("pause")
            if self.pause_error:
                raise RuntimeError(self.pause_error)

        async def stop():
            self.calls.append("stop")

        async def start():
            self.calls.append("start")
            if self.start_error:
                raise RuntimeError(self.start_error)

        async def delete():
            self.calls.append("delete")

        def guard():
            return None if self.checking else (lambda: None)

        self.life = Lifecycle(stop_cluster=stop, start_cluster=start, delete_cluster=delete, create_spare=create_spare,
                              pause_spare=pause_spare, check_guard=guard,
                              clock=lambda: self.now, ttl=180, grace=30, log=lambda _: None)
        self.life.set_state("ready")

    async def settle(self):
        while self.life.tasks:
            await asyncio.gather(*list(self.life.tasks))

    async def open_and_leave(self):
        self.life.acquire("tab")
        self.life.release("tab")
        self.now += 31


class Stopping(Base):
    async def test_leaving_stops_after_the_grace_period(self):
        self.life.acquire("tab")
        self.life.release("tab")
        self.now += 29
        self.assertFalse(await self.life.tick())
        self.now += 2
        self.assertTrue(await self.life.tick())
        self.assertEqual(self.calls, ["stop"])
        self.assertEqual(self.life.state, "stopped")

    async def test_nothing_is_stopped_while_a_scenario_is_open(self):
        for _ in range(20):
            self.life.acquire("tab")
            self.now += 120
            self.assertFalse(await self.life.tick())

    async def test_switching_questions_in_an_exam_keeps_the_same_lease(self):
        self.life.acquire("tab")
        for _ in range(17):
            self.now += 60
            self.life.acquire("tab")
            self.assertFalse(await self.life.tick())
        self.assertEqual(self.calls, [])

    async def test_reload_reacquires_within_the_grace_period(self):
        self.life.acquire("old-page")
        self.life.release("old-page")
        self.now += 5
        self.life.acquire("new-page")
        self.now += 100
        self.assertFalse(await self.life.tick())

    async def test_another_tab_keeps_the_cluster_running(self):
        self.life.acquire("a")
        self.life.acquire("b")
        self.life.release("a")
        self.now += 100
        self.assertFalse(await self.life.tick())

    async def test_a_tab_that_vanishes_expires(self):
        self.life.acquire("tab")
        self.now += 179
        self.assertFalse(await self.life.tick())
        self.now += 2
        self.assertTrue(await self.life.tick())

    async def test_not_stopped_while_an_answer_is_checked(self):
        await self.open_and_leave()
        self.checking = True
        self.assertFalse(await self.life.tick())
        self.assertEqual(self.calls, [])

    async def test_terminal_input_counts_as_use(self):
        await self.open_and_leave()
        self.life.touch()
        self.assertFalse(await self.life.tick())

    async def test_an_error_state_is_left_alone(self):
        await self.open_and_leave()
        self.life.set_state("error", "boom")
        self.assertFalse(await self.life.tick())
        self.assertEqual(self.life.state, "error")


class Leaving(Base):
    def leave_scenario(self):
        self.life.acquire("tab")
        self.life.release("tab", discard=True)
        self.now += 31

    async def test_leaving_a_scenario_deletes_the_cluster(self):
        self.leave_scenario()
        self.assertTrue(await self.life.tick())
        self.assertEqual(self.calls, ["delete", "create spare", "pause"])
        self.assertEqual(self.life.state, "stopped")
        self.assertIn("waiting for your next scenario", self.life.detail)
        self.assertFalse(await self.life.tick())

    async def test_not_before_the_grace_period_is_over(self):
        self.life.acquire("tab")
        self.life.release("tab", discard=True)
        self.now += 29
        self.assertFalse(await self.life.tick())

    async def test_navigating_away_deletes_at_once(self):
        self.life.acquire("tab")
        self.life.release("tab", discard=True, now=True)
        await self.settle()
        self.assertEqual(self.calls, ["delete", "create spare", "pause"])

    async def test_navigating_away_in_one_tab_keeps_the_cluster_of_another(self):
        self.life.acquire("a")
        self.life.acquire("b")
        self.life.release("a", discard=True, now=True)
        await self.settle()
        self.assertEqual(self.calls, [])

    async def test_pausing_an_exam_still_gets_the_grace_period(self):
        self.life.acquire("tab")
        self.life.release("tab", now=True)
        await self.settle()
        self.assertFalse(await self.life.tick())
        self.assertEqual(self.calls, [])

    async def test_a_reload_keeps_the_cluster(self):
        self.life.acquire("old-page")
        self.life.release("old-page", discard=True)
        self.life.acquire("new-page")
        self.now += 100
        self.assertFalse(await self.life.tick())
        self.assertEqual(self.calls, [])

    async def test_another_open_tab_keeps_the_cluster(self):
        self.life.acquire("a")
        self.life.acquire("b")
        self.life.release("a", discard=True)
        self.now += 100
        self.assertFalse(await self.life.tick())

    async def test_the_last_tab_decides(self):
        self.life.acquire("scenario")
        self.life.acquire("exam")
        self.life.release("scenario", discard=True)
        self.life.release("exam")
        self.now += 31
        self.assertTrue(await self.life.tick())
        self.assertEqual(self.calls, ["stop"])

    async def test_a_tab_that_vanishes_only_stops_it(self):
        self.life.acquire("tab")
        self.now += 181
        self.assertTrue(await self.life.tick())
        self.assertEqual(self.calls, ["stop"])

    async def test_a_cluster_that_is_already_stopped_is_deleted(self):
        self.life.set_state("stopped")
        self.life.stop_after = self.now
        self.life.leases["tab"] = self.now + 10
        self.life.release("tab", discard=True)
        self.now += 31
        self.assertTrue(await self.life.tick())
        self.assertEqual(self.calls, ["delete", "create spare", "pause"])


class WarmSpare(Base):
    def setUp(self):
        super().setUp()
        self.life.acquire("tab")
        self.life.release("tab", discard=True)
        self.now += 31

    async def test_the_next_scenario_wakes_the_spare(self):
        await self.life.tick()
        self.calls.clear()
        self.life.acquire("tab")
        await self.settle()
        self.assertEqual(self.calls, ["start"])
        self.assertEqual(self.life.state, "ready")

    async def test_coming_back_while_it_is_being_created_does_not_pause_it(self):
        finish = asyncio.Event()

        async def slow():
            self.calls.append("create spare")
            await finish.wait()

        self.life.create_spare = slow
        ticking = asyncio.ensure_future(self.life.tick())
        await asyncio.sleep(0.01)
        self.assertEqual(self.life.state, "warming")
        self.life.acquire("tab")
        finish.set()
        await ticking
        self.assertEqual(self.calls, ["delete", "create spare"])
        self.assertEqual(self.life.state, "ready")

    async def test_no_setup_starts_while_it_is_being_created(self):
        self.life.set_state("warming")

        async def work():
            raise AssertionError("must not run")

        self.assertIsNone(await self.life.prepare("a-1-x", None, work))

    async def test_a_spare_that_cannot_be_created_is_created_later(self):
        self.spare_error = "no disk space"
        await self.life.tick()
        self.assertEqual(self.calls, ["delete", "create spare"])
        self.assertEqual(self.life.state, "stopped")
        self.assertIn("created with your next scenario", self.life.detail)

    async def test_a_spare_that_cannot_be_paused_is_stopped_like_any_idle_cluster(self):
        self.pause_error = "freezer unavailable"
        await self.life.tick()
        self.assertEqual(self.life.state, "ready")
        self.now += 31
        self.assertTrue(await self.life.tick())
        self.assertEqual(self.calls[-1], "stop")

    async def test_an_unfinished_exam_gets_no_spare(self):
        self.life.acquire("exam")
        self.life.release("exam")
        self.now += 31
        await self.life.tick()
        self.assertEqual(self.calls, ["stop"])


class DuringSetup(Base):
    async def test_leaving_during_setup_lets_it_finish_then_stops(self):
        finish = asyncio.Event()

        async def work():
            await finish.wait()
            self.calls.append("setup done")
            return 0, ""

        self.life.acquire("tab")
        running = asyncio.ensure_future(self.life.prepare("helm-1-x", None, work))
        await asyncio.sleep(0.01)
        self.assertEqual(self.life.state, "preparing")
        self.life.release("tab")
        self.now += 500
        self.assertFalse(await self.life.tick())
        finish.set()
        self.assertEqual(await running, (0, ""))
        self.assertEqual(self.life.state, "ready")
        self.assertFalse(await self.life.tick())  # grace counts from the end of the setup
        self.now += 31
        self.assertTrue(await self.life.tick())
        self.assertEqual(self.calls, ["setup done", "stop"])

    async def test_a_disconnected_client_does_not_interrupt_the_setup(self):
        finish = asyncio.Event()

        async def work():
            await finish.wait()
            self.calls.append("setup done")
            return 0, ""

        request = asyncio.ensure_future(self.life.prepare("helm-1-x", None, work))
        await asyncio.sleep(0.01)
        request.cancel()
        await asyncio.sleep(0.01)
        self.assertEqual(self.life.state, "preparing")
        self.assertTrue(self.life.lock.locked())
        finish.set()
        await self.settle()
        self.assertEqual(self.calls, ["setup done"])
        self.assertEqual(self.life.state, "ready")

    async def test_coming_back_during_a_setup_waits_for_it(self):
        finish = asyncio.Event()
        runs = []

        async def work():
            runs.append(1)
            await finish.wait()
            return 0, "done"

        first = asyncio.ensure_future(self.life.prepare("a-1-x", None, work))
        await asyncio.sleep(0.01)
        again = asyncio.ensure_future(self.life.prepare("a-1-x", None, work))
        await asyncio.sleep(0.01)
        first.cancel()
        finish.set()
        self.assertEqual(await again, (0, "done"))
        self.assertEqual(runs, [1])

    async def test_a_second_setup_is_refused(self):
        finish = asyncio.Event()

        async def work():
            await finish.wait()
            return 0, ""

        first = asyncio.ensure_future(self.life.prepare("a-1-x", None, work))
        await asyncio.sleep(0.01)
        self.assertIsNone(await self.life.prepare("b-1-x", None, work))
        finish.set()
        await first


class StartingAgain(Base):
    async def stopped(self):
        await self.open_and_leave()
        self.assertTrue(await self.life.tick())
        self.calls.clear()

    async def test_opening_a_scenario_starts_the_cluster(self):
        await self.stopped()
        self.life.acquire("tab")
        self.assertEqual(self.life.state, "starting")
        await self.settle()
        self.assertEqual(self.calls, ["start"])
        self.assertEqual(self.life.state, "ready")

    async def test_prepare_on_a_stopped_cluster_starts_it_and_asks_for_a_retry(self):
        await self.stopped()

        async def work():
            raise AssertionError("must not run yet")

        self.assertIsNone(await self.life.prepare("a-1-x", None, work))
        self.assertEqual(self.life.state, "starting")
        await self.settle()
        self.assertEqual(self.life.state, "ready")

    async def test_a_failed_start_is_reported(self):
        await self.stopped()
        self.start_error = "api server did not become ready"
        self.life.acquire("tab")
        await self.settle()
        self.assertEqual(self.life.state, "error")
        self.assertIn("did not become ready", self.life.status()["detail"])

    async def test_scenario_opened_while_it_was_stopping(self):
        async def slow_stop():
            self.calls.append("stop")
            self.life.acquire("tab")

        self.life.stop_cluster = slow_stop
        await self.open_and_leave()
        self.assertTrue(await self.life.tick())
        await self.settle()
        self.assertEqual(self.calls, ["stop", "start"])
        self.assertEqual(self.life.state, "ready")


INDEX = [
    {"exam": "cka", "id": "helm-02-rollback", "title": "Helm: Roll back a release"},
    {"exam": "cka", "id": "cka-sim-j-01-first", "title": "Exam Simulator #10: First task"},
    {"exam": "cka", "id": "cka-sim-j-02-second", "title": "Exam Simulator #10: Second task"},
    {"exam": "cka", "id": "cka-sim-k-01-other", "title": "Exam Simulator #11: Other"},
]


class Details(Base):
    def test_a_scenario(self):
        self.assertEqual(describe("helm-02-rollback", INDEX),
                         {"track": "CKA", "category": "Helm", "title": "Roll back a release", "exam": None})

    def test_an_exam_question(self):
        self.assertEqual(describe("cka-sim-j-02-second", INDEX)["exam"],
                         {"name": "Exam Simulator #10", "number": 2, "total": 2})

    def test_an_unknown_id(self):
        self.assertIsNone(describe("nope-1-x", INDEX))

    async def test_the_status_names_the_job_and_drops_it_when_finished(self):
        seen = []

        async def work():
            seen.append(self.life.status())
            return 0, ""

        await self.life.prepare("helm-02-rollback", describe("helm-02-rollback", INDEX), work)
        self.assertEqual(seen[0]["state"], "preparing")
        self.assertEqual(seen[0]["job"]["title"], "Roll back a release")
        self.assertIsNone(self.life.status()["job"])

    async def test_the_job_is_dropped_when_the_setup_raises(self):
        async def work():
            raise RuntimeError("boom")

        with self.assertRaises(RuntimeError):
            await self.life.prepare("helm-02-rollback", None, work)
        self.assertIsNone(self.life.status()["job"])
        self.assertEqual(self.life.state, "ready")


class Steps(Base):
    def texts(self):
        return [s["text"] for s in self.life.status()["log"]]

    async def test_a_setup_is_logged_from_start_to_ready(self):
        async def work():
            self.life.step("Running the setup script")
            return 0, ""

        await self.life.prepare("helm-02-rollback", describe("helm-02-rollback", INDEX), work)
        self.assertEqual(self.texts(),
                         ["Ready", "Preparing Roll back a release", "Running the setup script", "Ready"])

    async def test_an_exam_question_is_named(self):
        async def work():
            return 0, ""

        await self.life.prepare("cka-sim-j-02-second", describe("cka-sim-j-02-second", INDEX), work)
        self.assertIn("Preparing Exam Simulator #10, question 2 of 2: Second task", self.texts())

    def test_repeating_a_state_is_not_logged_twice(self):
        self.life.set_state("ready")
        self.assertEqual(self.texts(), ["Ready"])

    def test_the_log_is_bounded(self):
        for n in range(500):
            self.life.step(f"step {n}")
        self.assertEqual(len(self.texts()), 300)
        self.assertEqual(self.texts()[-1], "step 499")


class Streaming(Base):
    async def test_the_current_status_comes_first(self):
        stream = self.life.updates()
        self.assertEqual((await anext(stream))["state"], "ready")

    async def test_a_new_step_is_pushed_at_once(self):
        stream = self.life.updates(heartbeat=60)
        await anext(stream)
        waiting = asyncio.ensure_future(anext(stream))
        await asyncio.sleep(0.01)
        self.assertFalse(waiting.done())
        self.life.step("Starting node cka-worker")
        status = await asyncio.wait_for(waiting, 1)
        self.assertEqual(status["log"][-1]["text"], "Starting node cka-worker")

    async def test_a_step_logged_while_the_last_one_was_being_sent_is_not_missed(self):
        stream = self.life.updates(heartbeat=60)
        await anext(stream)
        self.life.step("logged before anyone waits")
        status = await asyncio.wait_for(anext(stream), 1)
        self.assertEqual(status["log"][-1]["text"], "logged before anyone waits")

    async def test_every_open_panel_gets_it(self):
        a, b = self.life.updates(heartbeat=60), self.life.updates(heartbeat=60)
        await anext(a), await anext(b)
        self.life.step("both")
        for status in await asyncio.wait_for(asyncio.gather(anext(a), anext(b)), 1):
            self.assertEqual(status["log"][-1]["text"], "both")

    async def test_silence_produces_a_heartbeat(self):
        stream = self.life.updates(heartbeat=0.01)
        await anext(stream)
        self.assertIsNone(await asyncio.wait_for(anext(stream), 1))


class SetupProgress(unittest.TestCase):
    def test_waiting_lines_are_shown(self):
        for line in ['Waiting for deployment "checkout" rollout to finish: 1 of 2 updated replicas are available...',
                     'deployment "checkout" successfully rolled out', "pod/web condition met"]:
            self.assertEqual(setup_progress(line), line)

    def test_lines_that_give_the_task_away_are_not(self):
        for line in ["service/checkout patched", "deployment.apps/checkout created",
                     'namespace "shop" deleted', "selector changed to app=chekout", ""]:
            self.assertIsNone(setup_progress(line))


def pods(**ready):
    return json.dumps({"items": [
        {"metadata": {"labels": {"component": name.replace("_", "-")}},
         "status": {"containerStatuses": [{"ready": ok, "restartCount": 0 if ok else 51}]}}
        for name, ok in ready.items()]})


class TimeoutReasons(unittest.TestCase):
    def test_names_the_crashing_component(self):
        text = explain_timeout(pods(kube_controller_manager=False, etcd=True))
        self.assertIn("kube-controller-manager (51 restarts) not ready", text)
        self.assertNotIn("etcd", text)

    def test_healthy_control_plane(self):
        self.assertIn("looks healthy", explain_timeout(pods(etcd=True, kube_scheduler=True)))

    def test_api_not_answering(self):
        self.assertIn("did not answer", explain_timeout("timed out after 40s"))


if __name__ == "__main__":
    unittest.main()
