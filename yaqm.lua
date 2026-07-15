local FacilityMenu = require("yaqm.enum.facility-menu")
local GameInterface = require("yaqm.interface.game-interface")

local SCRIPT_TREE_NODE_LABEL = "yaqm"

local COMMON_MENUS = {
    FacilityMenu.ITEM_BOX,
    FacilityMenu.DINING_MENU,
    FacilityMenu.QUEST_COUNTER,
}

local RESOURCE_MENUS = {
    FacilityMenu.ITEM_SHOP,
    FacilityMenu.VILLAGE_HUB,
    FacilityMenu.SHIP,
}

local MISC_MENUS = {
    FacilityMenu.MACA_ALCHEMY,
    FacilityMenu.WORK_SHOP_SMALL,
    FacilityMenu.SUPPORT_CAT_LEADER,
}

---@class Script
---@field __game_interface GameInterface
---@field __is_config_menu_open boolean
local Script = {}

---@param game_interface GameInterface
---@param is_config_menu_open boolean
---@return Script
function Script:new(
    game_interface,
    is_config_menu_open
)
    self.__index = self
    return setmetatable(
        {
            __game_interface = game_interface,
            __is_config_menu_open = is_config_menu_open,
        },
        self
    )
end

---@return Script
function Script:default()
    return Script:new(
        GameInterface:default(),
        false
    )
end

function Script:initialize()
    self.__game_interface:initialize_hooks()

    local localized_facility_names = self.__game_interface:get_localized_facility_names()
    self:__initialize_reframework_gui(localized_facility_names)
end

---@param localized_facility_names { [integer]: string }
function Script:__initialize_reframework_gui(localized_facility_names)
    re.on_draw_ui(function()
        if imgui.tree_node(SCRIPT_TREE_NODE_LABEL) then
            -- It'd be cheating if you could i.e: switch equipment loadouts during a hunt
            -- outside of a "life area" (safe zone) like the base camps or Grand Hub
            local is_enabled = (
                not self.__game_interface:is_game_menu_open()
                and self.__game_interface:is_in_life_area()
            )

            if not is_enabled then
                imgui.begin_disabled(true)
            end

            for _, menu in ipairs(COMMON_MENUS) do
                self:__menu_button(menu, localized_facility_names[menu] or "")
            end
            imgui.new_line()

            for _, menu in ipairs(RESOURCE_MENUS) do
                self:__menu_button(menu, localized_facility_names[menu] or "")
            end
            imgui.new_line()

            for _, menu in ipairs(MISC_MENUS) do
                self:__menu_button(menu, localized_facility_names[menu] or "")
            end
            imgui.new_line() -- A new line isn't necessary, just gives some visual padding

            if not is_enabled then
                imgui.end_disabled()
            end

            imgui.tree_pop()
        end
    end)
end

---@param menu integer
---@param label string
function Script:__menu_button(menu, label)
    local is_pressed = imgui.button(label)

    if is_pressed then
        self.__game_interface:open_common_menu(menu)
    end
end

Script:default():initialize()
