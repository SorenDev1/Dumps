-- https://lua.expert

local ABTestId = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "ab-tests", "ab-test-ids").ABTestId

return {
    ABTestConfig = {
        [ABTestId.SHIFT_LOCK_DEFAULT] = {
            values = { true, false },
            ratios = { 0.5, 0.5 }
        },
        [ABTestId.SEND_SESSION_DATA] = {
            values = { true, false },
            ratios = { 0.1, 0.9 }
        },
        [ABTestId.REWARD_DATA] = {
            values = { true, false },
            ratios = { 0.1, 0.9 }
        }
    }
}
