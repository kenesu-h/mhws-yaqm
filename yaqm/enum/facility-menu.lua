---@class FacilityMenu
local FacilityMenu = {
    INVALID = -1,
    TENT = 0,
    SESSION = 1,
    CIRCLE = 2,
    ITEM_SHOP = 3,
    QUEST_COUNTER = 4,
    OUTDOOR_COOKING = 5,
    PROCESSING_SHOP = 6,
    TEMPORARY_TENT = 7,
    SIMPLE_TENT = 8,
    SHIP = 9,
    SUPPORT_CAT_LEADER = 10,
    SELECT_LOBBY = 11,
    CIRCLE_COUNTER = 12,
    VILLAGE_HUB = 13,
    TRAINING_COUNTER = 14,
    TENT_CARPENTER_MASTER = 15,
    TENT_CARPENTER = 16,
    WORK_SHOP_SMALL = 17,
    MACA_ALCHEMY = 18,
    POOGIE_MENU = 19,
    QUEST_COUNTER_COMBAT = 20,
    BARREL_BOWLING = 21,
    ACTIVITY_BOARD = 22,
    QUEST_COUNTER_FISHING = 23,
    CIRCLE_CREATE = 24,
    CIRCLE_EDIT = 25,
    DINING_MENU = 26,
    BIOLOGIST = 27,
    ITEM_BOX = 28,
    MAX = 29,
}

local STRINGS_TO_FACILITY_MENUS = {
    ["INVALID"] = FacilityMenu.INVALID,
    ["TENT"] = FacilityMenu.TENT,
    ["SESSION"] = FacilityMenu.SESSION,
    ["CIRCLE"] = FacilityMenu.CIRCLE,
    ["ITEM_SHOP"] = FacilityMenu.ITEM_SHOP,
    ["QUEST_COUNTER"] = FacilityMenu.QUEST_COUNTER,
    ["OUTDOOR_COOKING"] = FacilityMenu.OUTDOOR_COOKING,
    ["PROCESSING_SHOP"] = FacilityMenu.PROCESSING_SHOP,
    ["TEMPORARY_TENT"] = FacilityMenu.TEMPORARY_TENT,
    ["SIMPLE_TENT"] = FacilityMenu.SIMPLE_TENT,
    ["SHIP"] = FacilityMenu.SHIP,
    ["SUPPORT_CAT_LEADER"] = FacilityMenu.SUPPORT_CAT_LEADER,
    ["SELECT_LOBBY"] = FacilityMenu.SELECT_LOBBY,
    ["CIRCLE_COUNTER"] = FacilityMenu.CIRCLE_COUNTER,
    ["VILLAGE_HUB"] = FacilityMenu.VILLAGE_HUB,
    ["TRAINING_COUNTER"] = FacilityMenu.TRAINING_COUNTER,
    ["TENT_CARPENTER_MASTER"] = FacilityMenu.TENT_CARPENTER_MASTER,
    ["TENT_CARPENTER"] = FacilityMenu.TENT_CARPENTER,
    ["WORK_SHOP_SMALL"] = FacilityMenu.WORK_SHOP_SMALL,
    ["MACA_ALCHEMY"] = FacilityMenu.MACA_ALCHEMY,
    ["POOGIE_MENU"] = FacilityMenu.POOGIE_MENU,
    ["QUEST_COUNTER_COMBAT"] = FacilityMenu.QUEST_COUNTER_COMBAT,
    ["BARREL_BOWLING"] = FacilityMenu.BARREL_BOWLING,
    ["ACTIVITY_BOARD"] = FacilityMenu.ACTIVITY_BOARD,
    ["QUEST_COUNTER_FISHING"] = FacilityMenu.QUEST_COUNTER_FISHING,
    ["CIRCLE_CREATE"] = FacilityMenu.CIRCLE_CREATE,
    ["CIRCLE_EDIT"] = FacilityMenu.CIRCLE_EDIT,
    ["DINING_MENU"] = FacilityMenu.DINING_MENU,
    ["BIOLOGIST"] = FacilityMenu.BIOLOGIST,
    ["ITEM_BOX"] = FacilityMenu.ITEM_BOX,
    ["MAX"] = FacilityMenu.MAX,
}

local FACILITY_MENUS_TO_STRINGS = {}
for str, menu in pairs(STRINGS_TO_FACILITY_MENUS) do
    FACILITY_MENUS_TO_STRINGS[menu] = str
end

---@param str string
---@return integer?
function FacilityMenu.from_string(str)
    return STRINGS_TO_FACILITY_MENUS[str]
end

---@param menu integer
---@return string?
function FacilityMenu.to_string(menu)
    return FACILITY_MENUS_TO_STRINGS[menu]
end

return FacilityMenu
