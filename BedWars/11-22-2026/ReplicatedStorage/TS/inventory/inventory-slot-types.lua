-- https://lua.expert

local t1 = {
    "inventory",
    "hotbar",
    "armor",
    "backpack",
    "chest"
}
local t2 = {
    "player",
    "chest"
}
local t3 = {}
local self = setmetatable({}, {
    __index = t3
})

self.InventoryBusy = "inventory_busy"
t3.inventory_busy = "InventoryBusy"
self.ChestBusy = "chest_busy"
t3.chest_busy = "ChestBusy"
self.PlayerInventoryChanged = "player_inventory_changed"
t3.player_inventory_changed = "PlayerInventoryChanged"
self.ChestChanged = "chest_changed"
t3.chest_changed = "ChestChanged"
self.ChestUnavailable = "chest_unavailable"
t3.chest_unavailable = "ChestUnavailable"
self.ReturnHeldChestItemFirst = "return_held_chest_item_first"
t3.return_held_chest_item_first = "ReturnHeldChestItemFirst"
self.PlayerNotAlive = "player_not_alive"
t3.player_not_alive = "PlayerNotAlive"
self.InvalidRequest = "invalid_request"
t3.invalid_request = "InvalidRequest"
self.SlotEmpty = "slot_empty"
t3.slot_empty = "SlotEmpty"
self.NoHeldItem = "no_held_item"
t3.no_held_item = "NoHeldItem"
self.NoFreeSlot = "no_free_slot"
t3.no_free_slot = "NoFreeSlot"
self.NoRoomForItem = "no_room_for_item"
t3.no_room_for_item = "NoRoomForItem"
self.ItemDoesNotFit = "item_does_not_fit"
t3.item_does_not_fit = "ItemDoesNotFit"
self.PickupDenied = "pickup_denied"
t3.pickup_denied = "PickupDenied"
self.MoveDenied = "move_denied"
t3.move_denied = "MoveDenied"
self.TransferDenied = "transfer_denied"
t3.transfer_denied = "TransferDenied"
self.SwapDenied = "swap_denied"
t3.swap_denied = "SwapDenied"
self.DepositDenied = "deposit_denied"
t3.deposit_denied = "DepositDenied"
self.WithdrawDenied = "withdraw_denied"
t3.withdraw_denied = "WithdrawDenied"
self.DistributeDenied = "distribute_denied"
t3.distribute_denied = "DistributeDenied"
self.DropDenied = "drop_denied"
t3.drop_denied = "DropDenied"

return {
    HOTBAR_SLOT_COUNT = 9,
    BASE_INVENTORY_SLOT_COUNT = 24,
    CHEST_SLOT_COUNT = 24,
    INVENTORY_COLUMNS = 6,
    MAX_INVENTORY_SLOT_COUNT = 4096,
    ARMOR_SLOT_COUNT = 3,
    INVENTORY_SLOT_CONTAINERS = t1,
    INVENTORY_CURSOR_ORIGINS = t2,
    InventorySlotError = self
}
