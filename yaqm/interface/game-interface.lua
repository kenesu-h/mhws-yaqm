local GuiManager = require("yaqm.interface.components.gui-manager")
local GuiMessage = require("yaqm.interface.components.gui-message")
local GuiSystem = require("yaqm.interface.components.gui-system")
local GuiSystemModuleOpenTentMenu = require("yaqm.interface.components.gui-system-module-open-tent-menu")
local LifeAreaMusicAction = require("yaqm.interface.components.life-area-music-action")
local VariousDataManager = require("yaqm.interface.components.various-data-manager")
local FacilityMenu = require("yaqm.enum.facility-menu")
local Language = require("yaqm.enum.language")

local LOCALE_PATH = "yaqm-locale.json"
local DEFAULT_LANGUAGE = Language.ENGLISH

---@class GameInterface
---@field __gui_manager GuiManager
---@field __gui_message GuiMessage
---@field __gui_system GuiSystem
---@field __gui_system_module_open_tent_menu GuiSystemModuleOpenTentMenu
---@field __life_area_music_action LifeAreaMusicAction
---@field __various_data_manager VariousDataManager
---@field __is_game_menu_open boolean
---@field __is_in_life_area boolean
local GameInterface = {}

---@param gui_manager GuiManager
---@param gui_message GuiMessage
---@param gui_system GuiSystem
---@param gui_system_module_open_tent_menu GuiSystemModuleOpenTentMenu
---@param life_area_music_action LifeAreaMusicAction
---@param various_data_manager VariousDataManager
---@param is_game_menu_open boolean
---@param is_in_life_area boolean
---@return GameInterface
function GameInterface:new(
    gui_manager,
    gui_message,
    gui_system,
    gui_system_module_open_tent_menu,
    life_area_music_action,
    various_data_manager,
    is_game_menu_open,
    is_in_life_area
)
    self.__index = self
    return setmetatable(
        {
            __gui_manager = gui_manager,
            __gui_message = gui_message,
            __gui_system = gui_system,
            __gui_system_module_open_tent_menu = gui_system_module_open_tent_menu,
            __life_area_music_action = life_area_music_action,
            __various_data_manager = various_data_manager,
            __is_game_menu_open = is_game_menu_open,
            __is_in_life_area = is_in_life_area
        },
        self
    )
end

---@return GameInterface
function GameInterface:default()
    return GameInterface:new(
        GuiManager:default(),
        GuiMessage:default(),
        GuiSystem:default(),
        GuiSystemModuleOpenTentMenu:default(),
        LifeAreaMusicAction:default(),
        VariousDataManager:default(),
        false,
        true
    )
end

---@return boolean
function GameInterface:is_game_menu_open()
    return self.__is_game_menu_open
end

---@return boolean
function GameInterface:is_in_life_area()
    return self.__is_in_life_area
end

function GameInterface:initialize_hooks()
    self.__gui_manager:hook_is_active_facility_menu(
        nil,
        function(retval)
            -- isActiveFacilityMenu returns true for when closing the current menu
            local is_active = self:__retval_to_boolean(retval)
            if is_active then
                self.__is_game_menu_open = false
            end
            return retval
        end
    )

    self.__gui_manager:hook_open_common_menu(
        nil,
        function(retval)
            self.__is_game_menu_open = true
            return retval
        end
    )

    self.__gui_system_module_open_tent_menu:hook_exit_tent(
        nil,
        function(retval)
            self.__is_game_menu_open = false
            return retval
        end
    )

    self.__life_area_music_action:hook_execute_enter_action(
        nil,
        function(retval)
            self.__is_in_life_area = true
            return retval
        end
    )

    self.__life_area_music_action:hook_execute_exit_action(
        nil,
        function(retval)
            self.__is_in_life_area = false
            return retval
        end
    )
end

---@param retval void*
---@return boolean
function GameInterface:__retval_to_boolean(retval)
    return (sdk.to_int64(retval) & 1) == 1
end

---@param menu integer
function GameInterface:open_common_menu(menu)
    self.__gui_manager:open_common_menu(menu)
end

---@return { [integer]: string }
function GameInterface:get_localized_facility_names()
    local name_guids = self.__various_data_manager:get_facility_name_guids()

    local localized_names --[[@type { [integer]: string }]] = {}
    for menu, name_guid in pairs(name_guids) do
        localized_names[menu] = self.__gui_message:localize_guid(name_guid)
    end

    -- ITEM_BOX and DINING_MENU (the canteen) don't have localized names I could find,
    -- so we need to load them from a separate locale file
    local locale = json.load_file(LOCALE_PATH)
    if not locale then
        log.warn("Locale file not found, some localized names may be missing")
        return localized_names
    end

    local language = self.__gui_system:get_message_language() or DEFAULT_LANGUAGE
    local iso639_code = Language.to_iso639_code(language)

    for menu_str, localized_name in pairs(locale[iso639_code]) do
        local menu = FacilityMenu.from_string(menu_str)
        if not menu then
            log.warn("No menu found for menu string: " .. menu_str)
            goto continue
        end

        localized_names[menu] = localized_name
        ::continue::
    end

    return localized_names
end

return GameInterface
