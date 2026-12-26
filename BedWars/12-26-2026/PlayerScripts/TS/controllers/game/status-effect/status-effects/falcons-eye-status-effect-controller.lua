-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "FalconsEyeStatusEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "FalconsEyeStatusEffectController"
    p1.maidMap = {}
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: Players (copy), ClientSyncEvents (copy), KnitController (copy), default (copy), StatusEffectType (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("FalconsEyeMarked"):Connect(function(p3) -- line: 37
        -- upvalues: p2 (copy), Players (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p3.target)

        if Players.LocalPlayer == p3.giver then
            p2:setEffects(p3.target)
        end

        if PlayerFromCharacter and Players.LocalPlayer == PlayerFromCharacter then
            p2:setEffects(p3.target)
        end
    end)
    default.Client:Get("FalconsEyeUnmarked"):Connect(function(p4) -- line: 46
        -- upvalues: p2 (copy), Players (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p4.target)

        if Players.LocalPlayer ~= p4.giver and Players.LocalPlayer ~= PlayerFromCharacter then
            return nil
        end

        local v3 = p2.maidMap[p4.target]

        if not v3 then
            return nil
        end

        v3:DoCleaning()
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p5) -- line: 59
        -- upvalues: p2 (copy), StatusEffectType (copy)
        if p5.statusEffect ~= StatusEffectType.FALCONS_EYE then
            return
        end

        local v4 = p2.maidMap[p5.entityInstance]

        if not v4 then
            return nil
        end

        v4:DoCleaning()
    end)
end

function self.setEffects(p6, p7, p8, p9) -- line: 71
    -- upvalues: ColorUtil (copy), Maid (copy), make (copy), CollectionService (copy), Players (copy), EntityUtil (copy), images (copy)
    local v5 = make("BillboardGui", {
        ResetOnSpawn = false,
        AlwaysOnTop = true,
        Parent = p7.PrimaryPart,
        Size = UDim2.fromScale(3, 3),
        Children = {
            make("ImageLabel", {
                ImageTransparency = 0.25,
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = p8 or UDim2.new(1.5, 0, 1.5, 0),
                Image = images.kits.bounty_hunter.abilities.targeted_strike_ability_icon,
                ImageColor3 = p9 or ColorUtil.WHITE
            })
        }
    })
    local v6 = EntityUtil:getPlayerFromEntityInstance(p7)

    if v6 and v6 == Players.LocalPlayer then
        CollectionService:AddTag(v5, "FirstPersonHidden")
    end

    if not p6.maidMap[p7] then
        p6.maidMap[p7] = Maid.new()
    end

    p6.maidMap[p7]:GiveTask(function() -- line: 102
        -- upvalues: v5 (copy)
        v5:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
