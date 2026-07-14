"""Custom Robot Framework library exposing helper keywords to the suites.

Imported from the suites via `Library  shared_state.py`.
"""

from robot.api.deco import keyword

# Carried between test cases so later suites can reuse the last order created.
last_order_id = None
cart_item_count = 0
run_counter = 0


@keyword("Remember Order Id")
def remember_order_id(order_id):
    global last_order_id
    last_order_id = order_id
    return last_order_id


@keyword("Get Remembered Order Id")
def get_remembered_order_id():
    return last_order_id


@keyword("Increment Cart Count")
def increment_cart_count(delta=1):
    global cart_item_count
    cart_item_count += int(delta)
    return cart_item_count


@keyword("Reset Run Counter")
def reset_run_counter():
    global run_counter
    run_counter = 0
    return run_counter
