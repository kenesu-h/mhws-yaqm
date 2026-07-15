local GUI_SYSTEM_TYPE_NAME = "via.gui.GUISystem"

---@class GuiSystem
---@field __definition RETypeDefinition
local GuiSystem = {}

---@param definition RETypeDefinition
---@return GuiSystem
function GuiSystem:new(definition)
    self.__index = self
    return setmetatable({ __definition = definition }, self)
end

---@return GuiSystem
function GuiSystem:default()
    return GuiSystem:new(
        sdk.find_type_definition(GUI_SYSTEM_TYPE_NAME)
    )
end

local GET_MESSAGE_LANGUAGE_METHOD_NAME = "get_MessageLanguage()"

---@return integer?
function GuiSystem:get_message_language()
    return self.__definition:get_method(GET_MESSAGE_LANGUAGE_METHOD_NAME):call(nil)
end

return GuiSystem
