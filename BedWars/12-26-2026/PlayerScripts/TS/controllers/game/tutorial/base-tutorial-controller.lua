-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchPlayerCharacter = out.AudioManager, out.WatchPlayerCharacter
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "BaseTutorialController"
    end,
    __index = KnitController
})

self.__index = self

function self.constructor(p1, p2) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BaseTutorialController"
    p1.sectionMaids = {}
    p1.taskMaids = {}
    p1.assigningSectionGuides = false
    p1.assigningTaskGuides = false
    p1.tutorialType = p2
end

function self.KnitStart(p3) -- line: 37
    -- upvalues: AudioManager (copy), KnitController (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p3)
    default.Client:OnEvent("TutorialStart", function(p4) -- line: 39
        -- upvalues: p3 (copy)
        if p4.tutorialType ~= p3.tutorialType then
            return nil
        end

        p3:onTutorialStart()
    end)
    default.Client:OnEvent("TutorialEnd", function(p5) -- line: 45
        -- upvalues: p3 (copy)
        if p5.tutorialType ~= p3.tutorialType then
            return nil
        end

        p3:onTutorialEnd()
    end)
    default.Client:OnEvent("TutorialSectionStart", function(p6) -- line: 51
        -- upvalues: p3 (copy)
        if p6.tutorialType ~= p3.tutorialType then
            return nil
        end

        p3:onSectionStart(p6.sectionId)
        p3.assigningSectionGuides = true
        p3.sectionMaids[p6.sectionId] = p3:assignSectionGuides(p6.sectionId)
        p3.assigningSectionGuides = false
    end)
    default.Client:OnEvent("TutorialTasksAssigned", function(p7) -- line: 63
        -- upvalues: p3 (copy), AudioManager (copy), GameSound (copy)
        if p7.tutorialType ~= p3.tutorialType then
            return nil
        end

        AudioManager:playAudio(GameSound.TASK_START, {
            playbackSpeedMultiplier = 1.1,
            volumeMultiplier = 0.8
        })
    end)
    default.Client:OnEvent("TutorialSectionEnd", function(p8) -- line: 73
        -- upvalues: p3 (copy)
        if p8.tutorialType ~= p3.tutorialType then
            return nil
        end

        p3:onSectionEnd(p8.sectionId)
        task.spawn(function() -- line: 78
            -- upvalues: p8 (copy), p3 (copy)
            while p3.assigningSectionGuides do
                task.wait(0.01)
            end

            local v2 = p3.sectionMaids[p8.sectionId]

            if v2 ~= nil then
                v2:DoCleaning()
            end
        end)
    end)
    default.Client:OnEvent("TutorialTaskStart", function(p9) -- line: 90
        -- upvalues: p3 (copy)
        if p9.tutorialType ~= p3.tutorialType then
            return nil
        end

        p3:onTaskStart(p9.taskId)
        p3.assigningTaskGuides = true
        p3.taskMaids[p9.taskId] = p3:assignTaskGuides(p9.taskId)
        p3.assigningTaskGuides = false
    end)
    default.Client:OnEvent("TutorialTaskEnd", function(p10) -- line: 102
        -- upvalues: p3 (copy), AudioManager (copy), GameSound (copy)
        if p10.tutorialType ~= p3.tutorialType then
            return nil
        end

        p3:onTaskEnd(p10.taskId)
        AudioManager:playAudio(GameSound.QUEST_COMPLETE, {
            volumeMultiplier = 0.4
        })
        task.spawn(function() -- line: 111
            -- upvalues: p10 (copy), p3 (copy)
            while p3.assigningTaskGuides do
                task.wait(0.01)
            end

            local v3 = p3.taskMaids[p10.taskId]

            if v3 ~= nil then
                v3:DoCleaning()
            end
        end)
    end)
end

function self.createHighlight(_, p12, p13) -- line: 124
    -- upvalues: make (copy)
    local v4 = if p13 == nil then p13 else p13.name

    if v4 == nil then
        v4 = "Highlight"
    end

    local t3 = {}

    t3.Name = v4
    t3.Parent = p12

    local v5 = if p13 == nil then p13 else p13.color

    t3.OutlineColor = if v5 == nil then Color3.fromRGB(0, 237, 255) else v5
    t3.FillTransparency = 1
    t3.OutlineTransparency = 0
    t3.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

    return make("Highlight", t3)
end

function self.createArrowBeam(_, p15) -- line: 152
    -- upvalues: Players (copy), ReplicatedStorage (copy), Workspace (copy)
    local clone = ReplicatedStorage.Assets.Effects.QueueTutorialBeam:Clone()

    clone.Parent = Workspace
    clone.Attachment1 = p15
    clone.Color = ColorSequence.new(Color3.fromRGB(0, 166, 204))
    clone.Transparency = NumberSequence.new(0.2)
    clone.LightEmission = 0.4
    clone.ZOffset = 0
    clone.FaceCamera = true
    clone.TextureSpeed = 1.5

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:WaitForChild("UpperTorso", 5)

        if Character ~= nil then
            Character = Character:WaitForChild("BodyFrontAttachment", 10)
        end
    end

    if Character then
        clone.Attachment0 = Character
    else
        warn("Player has no UpperTorso or BodyFrontAttachment")
    end

    return clone
end

function self.setupArrowBeam(p16, p17) -- line: 177
    -- upvalues: WatchPlayerCharacter (copy), Maid (copy), Players (copy)
    local v6 = Maid.new()
    local v7 = p16:createArrowBeam(p17)

    v6:GiveTask(WatchPlayerCharacter(Players.LocalPlayer, function(_, _) -- line: 180
        -- upvalues: p16 (copy), p17 (copy), v7 (ref)
        v7:Destroy()
        v7 = p16:createArrowBeam(p17)
    end))
    v6:GiveTask(function() -- line: 184
        -- upvalues: v7 (ref)
        v7:Destroy()
    end)

    return v6
end

function self.highlightSlotWithItem(_, p21) -- line: 189
    -- upvalues: Maid (copy), Players (copy), ClientStore (copy)
    local v8 = Maid.new()
    local hotbar = ClientStore:getState().Inventory.observedInventory.hotbar
    local v9

    for v10, v11 in hotbar do
        local _ = v10 - 1
        local item = v11.item

        if item ~= nil then
            item = item.itemType
        end

        if item == p21 == true then
            v9 = v11
            break
        end

        v9 = nil
    end

    if v9 then
        local v12 = (table.find(hotbar, v9) or 0) - 1

        Players.LocalPlayer:SetAttribute("TutorialHighlightedSlot", v12)
        v8:GiveTask(function() -- line: 216
            -- upvalues: Players (copy)
            Players.LocalPlayer:SetAttribute("TutorialHighlightedSlot", nil)
        end)

        return v8
    end

    warn("No item slot found: " .. p21)

    return nil
end

function self.highlightTeamUpgradeButton(_) -- line: 221
    -- upvalues: Maid (copy), Players (copy)
    local v13 = Maid.new()

    Players.LocalPlayer:SetAttribute("TutorialHighlightedUpgrade", true)
    v13:GiveTask(function() -- line: 224
        -- upvalues: Players (copy)
        Players.LocalPlayer:SetAttribute("TutorialHighlightedUpgrade", false)
    end)

    return v13
end

function self.highlightBlockPosition(p23, p24, p25) -- line: 229
    -- upvalues: BlockEngine (copy), Maid (copy), make (copy), Workspace (copy), BLOCK_SIZE (copy)
    local v14 = Maid.new()
    local v15 = make("Part", {
        Name = "TutorialSpacePart",
        Anchored = true,
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        Transparency = 1,
        Parent = Workspace,
        Size = Vector3.new(BLOCK_SIZE, BLOCK_SIZE, BLOCK_SIZE),
        Position = BlockEngine:getWorldPosition(BlockEngine:snapPosition(p24)),
        Material = Enum.Material.Glass
    })
    local v16 = p23:createHighlight(v15, {
        name = "SpaceHighlight"
    })

    if p25 then
        local v17 = p23:setupArrowBeam((make("Attachment", {
            Parent = v15
        })))

        v14:GiveTask(function() -- line: 251
            -- upvalues: v17 (copy)
            v17:DoCleaning()
        end)
    end

    v14:GiveTask(function() -- line: 255
        -- upvalues: v15 (copy), v16 (copy)
        v15:Destroy()
        v16:Destroy()
    end)

    return v14
end

return {
    BaseTutorialController = self
}
