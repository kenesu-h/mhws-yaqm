local GUI_MANAGER_TYPE_NAME = "app.GUIManager"

---@class GuiManager
---@field __definition RETypeDefinition
---@field __singleton REManagedObject
local GuiManager = {}

---@param definition RETypeDefinition
---@param singleton REManagedObject
---@return GuiManager
function GuiManager:new(definition, singleton)
    self.__index = self
    return setmetatable(
        {
            __definition = definition,
            __singleton = singleton,
        },
        self
    )
end

---@return GuiManager
function GuiManager:default()
    return GuiManager:new(
        sdk.find_type_definition(GUI_MANAGER_TYPE_NAME),
        sdk.get_managed_singleton(GUI_MANAGER_TYPE_NAME)
    )
end

local IS_ACTIVE_FACILITY_MENU_METHOD_NAME = "isActiveFacilityMenu(System.Boolean)"

---@param pre_function function?
---@param post_function function?
function GuiManager:hook_is_active_facility_menu(pre_function, post_function)
    sdk.hook(
        self.__definition:get_method(IS_ACTIVE_FACILITY_MENU_METHOD_NAME),
        pre_function,
        post_function
    )
end

local OPEN_COMMON_MENU_METHOD_NAME =
"openCommonMenu(app.FacilityMenu.TYPE, System.Func`2<app.GUIDefApp.SHUTDOWN_TYPE,System.Boolean>, app.cNpcContext, System.Action`1<app.GUIDefApp.SHUTDOWN_TYPE>)"

---@param pre_function function?
---@param post_function function?
function GuiManager:hook_open_common_menu(pre_function, post_function)
    sdk.hook(
        self.__definition:get_method(OPEN_COMMON_MENU_METHOD_NAME),
        pre_function,
        post_function
    )
end

---@param menu integer
function GuiManager:open_common_menu(menu)
    self.__singleton:call(OPEN_COMMON_MENU_METHOD_NAME, menu, nil, nil, nil)
end

return GuiManager
