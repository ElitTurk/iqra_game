extends Control

@onready var inventory_grid: GridContainer = $ScrollContainer/GridContainer
@onready var item_detail: Label = $ItemDetail

var inventory: Dictionary = {}

func _ready() -> void:
	visible = false
	EventBus.item_acquired.connect(_on_item_acquired)
	EventBus.inventory_changed.connect(_refresh_inventory)

func open() -> void:
	visible = true
	_refresh_inventory()
	EventBus.menu_opened.emit("Inventory")

func close() -> void:
	visible = false
	EventBus.menu_closed.emit("Inventory")

func _on_item_acquired(item_id: String, quantity: int) -> void:
	if inventory.has(item_id):
		inventory[item_id] += quantity
	else:
		inventory[item_id] = quantity
	EventBus.inventory_changed.emit()

func _refresh_inventory() -> void:
	for child in inventory_grid.get_children():
		child.queue_free()
	
	for item_id in inventory:
		var item_button = Button.new()
		item_button.text = "%s x%d" % [item_id, inventory[item_id]]
		item_button.pressed.connect(func(): _show_item_detail(item_id))
		inventory_grid.add_child(item_button)

func _show_item_detail(item_id: String) -> void:
	item_detail.text = "Item: %s\nQuantity: %d" % [item_id, inventory[item_id]]
