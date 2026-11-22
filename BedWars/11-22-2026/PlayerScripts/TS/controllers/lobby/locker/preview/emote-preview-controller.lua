-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local EmoteDisplayType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteDisplayType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "EmotePreviewController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "EmotePreviewController"
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.previewEmote(_, p4, p5) -- line: 29
    -- upvalues: KnitClient (copy), Maid (copy), EmoteMeta (copy), EmoteDisplayType (copy)
    local v3 = Maid.new()
    local v4 = EmoteMeta[p4]

    if v4.emoteDisplayType ~= EmoteDisplayType.IMAGE_DEFAULT or v4.animation ~= nil then
        KnitClient.Controllers.LockerPreviewController:setPreviewAngle(CFrame.Angles(0, 3.141592653589793, 0))
        KnitClient.Controllers.LockerPreviewController:setPreviewOffset((Vector3.new(0.5, 2.5, 0)))

        if p5 ~= nil then
            p5:PivotTo(CFrame.new(KnitClient.Controllers.LockerPreviewController:getPreviewDummyPosition()))
        end

        v3:GiveTask(function() -- line: 41
            -- upvalues: p5 (copy), KnitClient (copy)
            if p5 ~= nil then
                p5:PivotTo(KnitClient.Controllers.LockerPreviewController:getBackstageWorldPosition())
            end
        end)

        local Children = p5:GetChildren()

        local function v5(p6) -- line: 49
            local DisableInPlayerViewport = p6:GetAttribute("DisableInPlayerViewport")

            if DisableInPlayerViewport ~= 0 and DisableInPlayerViewport == DisableInPlayerViewport and DisableInPlayerViewport ~= "" and DisableInPlayerViewport then
                p6:Destroy()
            end
        end

        for v6, v7 in Children do
            local _ = v6 - 1
            local DisableInPlayerViewport = v7:GetAttribute("DisableInPlayerViewport")

            if DisableInPlayerViewport ~= 0 and DisableInPlayerViewport == DisableInPlayerViewport and DisableInPlayerViewport ~= "" and DisableInPlayerViewport then
                v7:Destroy()
            end
        end

        p5:SetAttribute("PlayingEmote", p4)
        v3:GiveTask(function() -- line: 60
            -- upvalues: p5 (copy)
            return p5:SetAttribute("PlayingEmote", nil)
        end)

        if v4.animation then
            v3:GiveTask(KnitClient.Controllers.EmoteController:playEmoteAnimation(-1, p5, v4.animation, p4))
        end

        local v8 = KnitClient.Controllers.EmoteController:createEmoteBeginAudioPlayers(p4)

        v3:GiveTask(function() -- line: 67
            -- upvalues: v8 (copy)
            if v8 == nil then
                return
            end

            local function v9(p7) -- line: 70
                p7:Stop()
                p7:Destroy()
            end

            for v10, v11 in v8 do
                local _ = v10 - 1

                v11:Stop()
                v11:Destroy()
            end
        end)
    end

    return v3
end

KnitClient.CreateController(self.new())

return nil
