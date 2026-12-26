-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local BlockSelectorMode = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "select", "block-selector").BlockSelectorMode
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ClientBlockEngine = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "block-engine", "client-block-engine").ClientBlockEngine
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GumdropLaunchPadConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "blocks", "gumdrop-launch-pad-constants").GumdropLaunchPadConstants
local GumdropLaunchPadFace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "blocks", "gumdrop-launch-pad-face").GumdropLaunchPadFace
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "GumdropLaunchPadController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "GumdropLaunchPadController"
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: BlockEngine (copy), BlockSelectorMode (copy), MapUtil (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), ClientBlockEngine (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), GumdropLaunchPadConstants (copy), GumdropLaunchPadFace (copy), ItemType (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    BlockEngine:getBlockDamageHook():connect(function(p3) -- line: 40
        -- upvalues: BlockEngine (copy), MapUtil (copy), KnitClient (copy), Players (copy), GumdropLaunchPadConstants (copy), ItemType (copy)
        local v3 = BlockEngine:getStore():getBlockAt(p3.blockRef.blockPosition)

        if (if v3 == nil then v3 else v3.Name) ~= ItemType.GUMDROP_BOUNCE_PAD then
            return nil
        end

        local PlacedByUserId = v3:GetAttribute("PlacedByUserId")

        if PlacedByUserId == nil then
            return nil
        end

        local PlayerByUserId = Players:GetPlayerByUserId(PlacedByUserId)

        if not PlayerByUserId then
            return nil
        end

        local v4 = KnitClient.Controllers.TeamController:getPlayerTeam(PlayerByUserId)

        if not v4 then
            return nil
        end

        local v5 = MapUtil.values(v4.members)

        local function v6(p4) -- line: 62
            -- upvalues: Players (copy)
            return p4.userId == Players.LocalPlayer.UserId
        end

        local v7 = false

        for v8, v9 in v5 do
            local _ = v8 - 1

            if v9.userId == Players.LocalPlayer.UserId then
                v7 = true
                break
            end
        end

        if not v7 then
            p3.damage *= GumdropLaunchPadConstants.NON_FRIENDLY_BREAK_SPEED
        end
    end)
    ClientSyncEvents.PlaceBlock:connect(function(p5) -- line: 79
        -- upvalues: BlockSelectorMode (copy), ClientBlockEngine (copy), GumdropLaunchPadFace (copy), ItemType (copy)
        if p5.blockType ~= ItemType.GUMDROP_BOUNCE_PAD then
            return nil
        end

        local v10 = ClientBlockEngine:getBlockSelector():getMouseInfo(BlockSelectorMode.PLACE)

        if not (if v10 == nil then v10 else v10.target) or v10.placementPosition ~= p5.blockPosition then
            return nil
        end

        p5.blockData = GumdropLaunchPadFace.encodeFromNormal(v10.target.hitNormal)
    end)
    ClientSyncEvents.LaunchPadUsed:connect(function(p6) -- line: 97
        -- upvalues: AnimationUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), ItemType (copy), GameSound (copy)
        if p6.launchpad.Name ~= ItemType.GUMDROP_BOUNCE_PAD then
            return
        end

        local launchpad = p6.launchpad

        AudioManager:playAudio(GameSound.SLIME_SQUISH_2, {
            position = p6.launchpad.Position
        })

        local Jelly = launchpad:FindFirstChild("Jelly")

        if Jelly ~= nil then
            Jelly = Jelly:FindFirstChild("Rig")

            if Jelly ~= nil then
                Jelly = Jelly:FindFirstChild("AnimationController")

                if Jelly ~= nil then
                    Jelly = Jelly:FindFirstChild("Animator")
                end
            end
        end

        if if Jelly == nil then Jelly else Jelly:IsA("Animator") then
            AnimationUtil:playAnimation(Jelly, GameAnimationUtil:getAssetId(AnimationType.JELLY_SQUISH), {
                looped = false
            })
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
