local GUI_SYSTEM_MODULE_TYPE_NAME = "app.cGUISystemModuleOpenTentMenu"

---@class GuiSystemModuleOpenTentMenu
---@field __definition RETypeDefinition
local GuiSystemModuleOpenTentMenu = {}

---@param definition RETypeDefinition
---@return GuiSystemModuleOpenTentMenu
function GuiSystemModuleOpenTentMenu:new(definition)
    self.__index = self
    return setmetatable({ __definition = definition }, self)
end

---@return GuiSystemModuleOpenTentMenu
function GuiSystemModuleOpenTentMenu:default()
    return GuiSystemModuleOpenTentMenu:new(
        sdk.find_type_definition(GUI_SYSTEM_MODULE_TYPE_NAME)
    )
end

local EXIT_TENT_METHOD_NAME = "exitTent(app.FacilityMenu.TYPE)"

---@param pre_function function?
---@param post_function function?
function GuiSystemModuleOpenTentMenu:hook_exit_tent(pre_function, post_function)
    sdk.hook(
        self.__definition:get_method(EXIT_TENT_METHOD_NAME),
        pre_function,
        post_function
    )
end

return GuiSystemModuleOpenTentMenu
