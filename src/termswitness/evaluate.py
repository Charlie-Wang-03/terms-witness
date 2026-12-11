"""Independent executable semantics for bounded case inputs."""
from .ir import Truth, truth, negate, conjunction


def trial_timely(cancel_second: int, end_second: int):
    if type(cancel_second) is not int or type(end_second) is not int or cancel_second < 0 or end_second < cancel_second:
        raise ValueError("invalid trial time domain")
    return cancel_second + 86400 <= end_second


def inactivity_trigger(past_two_years, active_subscription, other_exception):
    """None is an unknown reviewed fact, never automatically false."""
    return conjunction((truth(past_two_years), negate(truth(active_subscription)),
                        negate(truth(other_exception))))


def request_close(request_id: int, window: int, state):
    if type(request_id) is not int or request_id < 0 or window not in (30, 60) or state != "active":
        raise ValueError("invalid closure request")
    return ("pending", request_id, window)


def closure_tick(endpoint: str, request_id: int, elapsed: int, login: bool, state):
    if endpoint not in ("exclusive", "inclusive") or type(elapsed) is not int or elapsed < 0 or type(login) is not bool:
        raise ValueError("invalid closure event")
    if state == "active" or state == "closed":
        return state
    if not isinstance(state, tuple) or len(state) != 3 or state[0] != "pending" or state[2] not in (30, 60):
        raise ValueError("invalid closure state")
    _, active_id, window = state
    if request_id != active_id:
        return state
    inside = elapsed < window if endpoint == "exclusive" else elapsed <= window
    return ("active" if login else state) if inside else "closed"
