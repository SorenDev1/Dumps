-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "analytics", "funnel", "match", "match-funnel")
local MATCH_FUNNEL_NAME, MATCH_FUNNEL_STEPS = v1.MATCH_FUNNEL_NAME, v1.MATCH_FUNNEL_STEPS
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "analytics", "funnel", "onboarding", "onboarding-funnel")
local ONBOARDING_FUNNEL_NAME, ONBOARDING_FUNNEL_STEPS = v2.ONBOARDING_FUNNEL_NAME, v2.ONBOARDING_FUNNEL_STEPS
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "analytics", "funnel", "tutorial", "tutorial-funnel")
local TUTORIAL_FUNNEL_NAME, TUTORIAL_FUNNEL_STEPS = v3.TUTORIAL_FUNNEL_NAME, v3.TUTORIAL_FUNNEL_STEPS
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.ONBOARDING = "ONBOARDING"
t1.ONBOARDING = "ONBOARDING"
self.MATCH = "MATCH"
t1.MATCH = "MATCH"
self.TUTORIAL = "TUTORIAL"
t1.TUTORIAL = "TUTORIAL"

return {
    FunnelId = self,
    FUNNEL_CONFIGS = {
        [self.ONBOARDING] = {
            type = "ONE_TIME",
            name = ONBOARDING_FUNNEL_NAME,
            steps = ONBOARDING_FUNNEL_STEPS
        },
        [self.MATCH] = {
            type = "RECURRING",
            name = MATCH_FUNNEL_NAME,
            steps = MATCH_FUNNEL_STEPS
        },
        [self.TUTORIAL] = {
            type = "ONE_TIME",
            name = TUTORIAL_FUNNEL_NAME,
            steps = TUTORIAL_FUNNEL_STEPS
        }
    }
}
