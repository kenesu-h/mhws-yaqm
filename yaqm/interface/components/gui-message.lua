local GUI_MESSAGE_TYPE_NAME = "via.gui.message"

---@class GuiMessage
---@field __definition RETypeDefinition
local GuiMessage = {}

---@param definition RETypeDefinition
---@return GuiMessage
function GuiMessage:new(definition)
    self.__index = self
    return setmetatable({ __definition = definition }, self)
end

function GuiMessage:default()
    return GuiMessage:new(
        sdk.find_type_definition(GUI_MESSAGE_TYPE_NAME)
    )
end

local GET_METHOD_NAME = "get(System.Guid)"

---@param guid string
---@return string
function GuiMessage:localize_guid(guid)
    return self.__definition:get_method(GET_METHOD_NAME):call(nil, guid)
end

return GuiMessage
