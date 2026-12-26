-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local MarketplaceService, Players = services.MarketplaceService, services.Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BattlePassLevelDevProducts = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-dev-products").BattlePassLevelDevProducts
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "BattlePassController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "BattlePassController"
    p1.remotes = default.Client:GetNamespace("BattlePass")
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: Players (copy), ClientStore (copy), BattlePassUtils (copy)
    Players.LocalPlayer:GetAttributeChangedSignal("BattlePassXP"):Connect(function() -- line: 32
        -- upvalues: Players (copy), ClientStore (copy)
        ClientStore:dispatch({
            type = "BattlePassSetXP",
            experience = Players.LocalPlayer:GetAttribute("BattlePassXP")
        })
    end)
    ClientStore:dispatch({
        type = "BattlePassSetPaid",
        paid = Players.LocalPlayer:GetAttribute("BattlePassPaid")
    })
    Players.LocalPlayer:GetAttributeChangedSignal("BattlePassPaid"):Connect(function() -- line: 42
        -- upvalues: Players (copy), ClientStore (copy)
        ClientStore:dispatch({
            type = "BattlePassSetPaid",
            paid = Players.LocalPlayer:GetAttribute("BattlePassPaid")
        })
    end)

    if BattlePassUtils.isActiveBattlePass() then
        p2.remotes:WaitFor("GetBattlePass"):andThen(function(p3) -- line: 50
            -- upvalues: ClientStore (copy)
            local v3 = p3:CallServer()

            if not v3 then
                return nil
            end

            ClientStore:dispatch({
                type = "BattlePassUpdateAll",
                battlePass = v3
            })
        end)
    end
end

function self.promptPurchaseToLevel(_, p5) -- line: 63
    -- upvalues: MarketplaceService (copy), Players (copy), ClientStore (copy), BattlePassLevelDevProducts (copy), BattlePassUtils (copy)
    if not BattlePassUtils.isActiveBattlePass() then
        return nil
    end

    local v4 = p5 - ClientStore:getState().BattlePass.level

    if v4 > 0 and v4 - 1 < #BattlePassLevelDevProducts then
        local v5 = BattlePassLevelDevProducts[v4 - 1 + 1]

        MarketplaceService:PromptProductPurchase(Players.LocalPlayer, v5)
    end
end

function self.promptBattlePassPurchase(_) -- line: 74
    -- upvalues: MarketplaceService (copy), Players (copy), ClientStore (copy), BattlePassUtils (copy)
    if not ClientStore:getState().BattlePass.paid and BattlePassUtils.isActiveBattlePassPaid() then
        MarketplaceService:PromptGamePassPurchase(Players.LocalPlayer, BattlePassUtils.BATTLE_PASS_SEASON_GAMEPASS)
    end
end

KnitClient.CreateController(self.new())

return nil
