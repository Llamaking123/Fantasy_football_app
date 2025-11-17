extends Node
class_name InventorySystem

## Hero Land - Inventory System
## Manages player inventory, equipment, and item interactions

signal inventory_changed()
signal item_equipped(item: Dictionary, slot: String)
signal item_unequipped(slot: String)

var inventory_items: Array[Dictionary] = []
var max_slots: int = 40

func add_item(item_data: ItemData, quantity: int = 1) -> bool:
	# Check if item can stack with existing items
	if item_data.max_stack > 1:
		for item in inventory_items:
			if item.data == item_data and item.quantity < item_data.max_stack:
				var space_available = item_data.max_stack - item.quantity
				var amount_to_add = min(quantity, space_available)
				item.quantity += amount_to_add
				quantity -= amount_to_add

				inventory_changed.emit()

				if quantity <= 0:
					return true

	# Add as new stack(s)
	while quantity > 0:
		if inventory_items.size() >= max_slots:
			return false

		var stack_size = min(quantity, item_data.max_stack)
		inventory_items.append({
			"data": item_data,
			"quantity": stack_size
		})
		quantity -= stack_size

	inventory_changed.emit()
	return true

func remove_item(item_index: int, quantity: int = 1) -> bool:
	if item_index < 0 or item_index >= inventory_items.size():
		return false

	var item = inventory_items[item_index]
	item.quantity -= quantity

	if item.quantity <= 0:
		inventory_items.remove_at(item_index)

	inventory_changed.emit()
	return true

func get_item(item_index: int) -> Dictionary:
	if item_index >= 0 and item_index < inventory_items.size():
		return inventory_items[item_index]
	return {}

func get_item_count(item_data: ItemData) -> int:
	var count = 0
	for item in inventory_items:
		if item.data == item_data:
			count += item.quantity
	return count

func has_item(item_data: ItemData, quantity: int = 1) -> bool:
	return get_item_count(item_data) >= quantity

func sort_by_rarity() -> void:
	inventory_items.sort_custom(func(a, b): return a.data.rarity > b.data.rarity)
	inventory_changed.emit()

func sort_by_type() -> void:
	inventory_items.sort_custom(func(a, b): return a.data.item_type < b.data.item_type)
	inventory_changed.emit()

func sort_by_name() -> void:
	inventory_items.sort_custom(func(a, b): return a.data.item_name < b.data.item_name)
	inventory_changed.emit()
