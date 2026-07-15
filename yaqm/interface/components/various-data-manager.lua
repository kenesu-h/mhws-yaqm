local VARIOUS_DATA_MANAGER_TYPE_NAME = "app.VariousDataManager"

---@class VariousDataManager
---@field __singleton REManagedObject
local VariousDataManager = {}

---@param singleton REManagedObject
---@return VariousDataManager
function VariousDataManager:new(singleton)
    self.__index = self
    return setmetatable({ __singleton = singleton }, self)
end

---@return VariousDataManager
function VariousDataManager:default()
    return VariousDataManager:new(
        sdk.get_managed_singleton(VARIOUS_DATA_MANAGER_TYPE_NAME)
    )
end

---@return { [FacilityMenu]: string }
function VariousDataManager:get_facility_name_guids()
    local raw_facility_data = self.__singleton
        :get_field("_Setting")
        :get_field("_FacilitySetting")
        :get_field("_FacilityData")
        :call("getValues()")
        :call("ToArray()")

    local guids --[[@type { [FacilityMenu]: string }]] = {}
    for _, facility_data in pairs(raw_facility_data) do
        local menu = facility_data:call("get_MenuType()")
        local name_guid = facility_data:call("get_Name()")
        guids[menu] = name_guid
    end

    return guids
end

return VariousDataManager
