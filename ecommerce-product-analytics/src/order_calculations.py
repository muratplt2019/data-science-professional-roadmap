def calculate_item_total(quantity: int, unit_price: float) -> float:
    return quantity * unit_price


def calculate_order_total(order_items: list[dict]) -> float:
    total = 0.0

    for item in order_items:
        total += calculate_item_total(
            item["quantity"],
            item["unit_price"]
        )

    return total