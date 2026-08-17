class_name InventorySlot extends Label

func show_item(item_name,item_quantity):
	self.text = item_name + " (x"+str(item_quantity)+")"
