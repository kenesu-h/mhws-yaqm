-- "Life areas" are safe areas such as villages or the Grand Hub
local LIFE_AREA_MUSIC_ACTION_TYPE_NAME =
"app.snd_user_data.SoundLifeAreaMusicActionListData.LifeAreaMusicAction"

---@class LifeAreaMusicAction
---@field __definition RETypeDefinition
local LifeAreaMusicAction = {}

---@param definition RETypeDefinition
---@return LifeAreaMusicAction
function LifeAreaMusicAction:new(definition)
    self.__index = self
    return setmetatable({ __definition = definition }, self)
end

---@return LifeAreaMusicAction
function LifeAreaMusicAction:default()
    return LifeAreaMusicAction:new(
        sdk.find_type_definition(LIFE_AREA_MUSIC_ACTION_TYPE_NAME)
    )
end

local EXECUTE_ENTER_ACTION_METHOD_NAME = "executeEnterAction(System.Int32)"

---@param pre_function function?
---@param post_function function?
function LifeAreaMusicAction:hook_execute_enter_action(pre_function, post_function)
    sdk.hook(
        self.__definition:get_method(EXECUTE_ENTER_ACTION_METHOD_NAME),
        pre_function,
        post_function
    )
end

local EXECUTE_EXIT_ACTION_METHOD_NAME = "executeExitAction(System.Int32)"

---@param pre_function function?
---@param post_function function?
function LifeAreaMusicAction:hook_execute_exit_action(pre_function, post_function)
    sdk.hook(
        self.__definition:get_method(EXECUTE_EXIT_ACTION_METHOD_NAME),
        pre_function,
        post_function
    )
end

return LifeAreaMusicAction
