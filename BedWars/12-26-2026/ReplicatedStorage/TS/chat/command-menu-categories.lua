-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.GENERAL = "General"
t1.General = "GENERAL"
self.CUSTOM_MATCHES = "Custom Matches"
t1["Custom Matches"] = "CUSTOM_MATCHES"
self.EASY_EDIT = "Easy Edit"
t1["Easy Edit"] = "EASY_EDIT"
self.MATCH_TOOLS = "Match Tools"
t1["Match Tools"] = "MATCH_TOOLS"
self.REWARDS_PROGRESSION = "Rewards & Progression"
t1["Rewards & Progression"] = "REWARDS_PROGRESSION"
self.MODERATION = "Moderation"
t1.Moderation = "MODERATION"
self.LIVE_OPS = "Live Ops"
t1["Live Ops"] = "LIVE_OPS"
self.DEVELOPER_DEBUG = "Developer & Debug"
t1["Developer & Debug"] = "DEVELOPER_DEBUG"

return {
    ALL_COMMANDS_CATEGORY = "All Commands",
    CommandMenuCategory = self,
    COMMAND_MENU_CATEGORY_ORDER = {
        "All Commands",
        self.GENERAL,
        self.CUSTOM_MATCHES,
        self.EASY_EDIT,
        self.MATCH_TOOLS,
        self.REWARDS_PROGRESSION,
        self.MODERATION,
        self.LIVE_OPS,
        self.DEVELOPER_DEBUG
    }
}
