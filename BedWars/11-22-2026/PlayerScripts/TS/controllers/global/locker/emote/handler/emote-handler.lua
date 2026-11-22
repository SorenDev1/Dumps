-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager, WatchCharacterAnimation = out.GameQueryUtil, out.AudioManager, out.WatchCharacterAnimation
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src", "Knit", "KnitClient")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local t1 = {}

function t1.constructor(p1) -- line: 19
    p1.maidMap = {}
end

function t1.enable(p2, p3, p4, p5) -- line: 22
    -- upvalues: Maid (copy)
    local v1 = Maid.new()

    p2:cleanMaid(p3)

    if not p4.PrimaryPart then
        return nil
    end

    p2:onEnable(p3, p4, p5, v1)
    p2.maidMap[p3] = v1
end

function t1.disable(p6, p7, p8, p9) -- line: 33
    p6:cleanMaid(p7)

    if not p8.PrimaryPart then
        return nil
    end

    p6:onDisable(p7, p8, p9)
end

function t1.cleanMaid(p10, p11) -- line: 40
    if p10.maidMap[p11] == nil then
        return false
    end

    local v2 = p10.maidMap[p11]

    if v2 ~= nil then
        v2:DoCleaning()
    end

    p10.maidMap[p11] = nil

    return true
end

function t1.playAudio(p12, p13, p14, p15) -- line: 57
    -- upvalues: AudioManager (copy), BedWarsAudioBuses (copy)
    local t2 = {}

    for v3, v4 in p15 do
        t2[v3] = v4
    end

    t2.bus = BedWarsAudioBuses.EMOTE_MUSIC
    t2.position = if p12:isPreview(p14) then nil else p15.position

    return (AudioManager:playAudio(p13, t2))
end

function t1.isPreview(_, p17) -- line: 69
    return p17 == -1
end

function t1.setupInstance(_, p19) -- line: 72
    -- upvalues: GameQueryUtil (copy)
    GameQueryUtil:setQueryIgnored(p19, true)
    p19:SetAttribute("DisableInPlayerViewport", true)

    local Descendants = p19:GetDescendants()

    local function v5(p20) -- line: 76
        -- upvalues: GameQueryUtil (copy)
        if p20:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(p20, true)
            p20:SetAttribute("DisableInPlayerViewport", true)
        end
    end

    for v6, v7 in Descendants do
        local _ = v6 - 1

        if v7:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(v7, true)
            v7:SetAttribute("DisableInPlayerViewport", true)
        end
    end
end

function t1.watchEmoteAnimation(_, p22, p23, p24, p25) -- line: 86
    -- upvalues: WatchCharacterAnimation (copy), GameAnimationUtil (copy)
    if p22 == -1 then
        return (p23.Humanoid.Animator.AnimationPlayed:Connect(function(p26) -- line: 91
            -- upvalues: p24 (copy), p25 (copy), GameAnimationUtil (copy)
            local Animation = p26.Animation

            if Animation ~= nil then
                Animation = Animation.AnimationId
            end

            if Animation ~= GameAnimationUtil:getAssetId(p24) then
                return nil
            end

            p25(p26)
        end))
    end

    return (WatchCharacterAnimation({ GameAnimationUtil:getAssetId(p24) }, function(p27, p28) -- line: 103
        -- upvalues: p22 (copy), p25 (copy)
        if p27.UserId ~= p22 then
            return nil
        end

        p25(p28)
    end))
end

function t1.handleRightHandItemWithEmote(_, p30, p31, p32, p33, p34) -- line: 112
    -- upvalues: KnitClient (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), InventoryUtil (copy), ItemUtil (copy)
    local v8 = Maid.new()
    local PlayerByUserId = Players:GetPlayerByUserId(p30)

    if PlayerByUserId == Players.LocalPlayer then
        KnitClient.Controllers.ViewmodelController:setHeldItem(nil)
    end

    local v9 = p32(PlayerByUserId)

    if v9 then
        local Items = ReplicatedStorage:FindFirstChild("Items")

        if Items ~= nil then
            Items = Items:FindFirstChild(v9)
        end

        if Items ~= nil and Items:IsA("Accessory") then
            local clone = Items:Clone()
            local Descendants = clone:GetDescendants()

            local function v10(p35) -- line: 135
                if p35:IsA("BasePart") then
                    p35.CanCollide = false
                end
            end

            for v11, v12 in Descendants do
                local _ = v11 - 1

                if v12:IsA("BasePart") then
                    v12.CanCollide = false
                end
            end

            clone.Parent = p31

            local v13 = clone:WaitForChild("Handle", 3)

            if v13 ~= nil then
                local RightGripAttachment = v13:FindFirstChild("RightGripAttachment")

                if RightGripAttachment ~= nil then
                    RightGripAttachment:Destroy()
                end
            end

            local v14 = clone:WaitForChild("Handle", 3)

            if v14 ~= nil then
                local clone2 = v14:Clone()

                clone2.Parent = p31

                local v15 = if p34 == nil then p34 else p34.name

                clone2.Name = if v15 == nil then "item" else v15
                clone2:SetAttribute("DisableInPlayerViewport", true)
                clone:Destroy()

                local v16 = p33(clone2, v9)

                v8:GiveTask(function() -- line: 171
                    -- upvalues: PlayerByUserId (copy), clone2 (copy), v16 (copy), KnitClient (copy), Players (copy), InventoryUtil (copy), ItemUtil (copy)
                    clone2:Destroy()
                    v16:Destroy()

                    if PlayerByUserId ~= Players.LocalPlayer then
                        return
                    end

                    local v17 = InventoryUtil.getHandItem(PlayerByUserId)

                    if v17 ~= nil then
                        v17 = v17.itemType
                    end

                    if not v17 then
                        return nil
                    end

                    local v18 = ItemUtil.createItemInstance(v17)

                    KnitClient.Controllers.ViewmodelController:setHeldItem(v18)
                end)
            end

            return v8
        end
    end

    return v8
end

function t1.handleLeftHandItemWithEmote(_, p37, p38, p39, p40, p41) -- line: 190
    -- upvalues: KnitClient (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), InventoryUtil (copy), ItemUtil (copy)
    local v19 = Maid.new()
    local PlayerByUserId = Players:GetPlayerByUserId(p37)

    if PlayerByUserId == Players.LocalPlayer then
        KnitClient.Controllers.ViewmodelController:setHeldItem(nil)
    end

    local v20 = p39(PlayerByUserId)

    if v20 then
        local Items = ReplicatedStorage:FindFirstChild("Items")

        if Items ~= nil then
            Items = Items:FindFirstChild(v20)
        end

        if Items ~= nil and Items:IsA("Accessory") then
            local clone = Items:Clone()
            local Descendants = clone:GetDescendants()

            local function v21(p42) -- line: 213
                if p42:IsA("BasePart") then
                    p42.CanCollide = false
                end
            end

            for v22, v23 in Descendants do
                local _ = v22 - 1

                if v23:IsA("BasePart") then
                    v23.CanCollide = false
                end
            end

            clone.Parent = p38

            local v24 = clone:WaitForChild("Handle", 3)

            if v24 ~= nil then
                local LeftGripAttachment = v24:FindFirstChild("LeftGripAttachment")

                if LeftGripAttachment ~= nil then
                    LeftGripAttachment:Destroy()
                end
            end

            local v25 = clone:WaitForChild("Handle", 3)

            if v25 ~= nil then
                local clone2 = v25:Clone()

                clone2.Parent = p38

                local v26 = if p41 == nil then p41 else p41.name

                clone2.Name = if v26 == nil then "item" else v26
                clone2:SetAttribute("DisableInPlayerViewport", true)
                clone:Destroy()

                local v27 = p40(clone2, v20)

                v19:GiveTask(function() -- line: 249
                    -- upvalues: PlayerByUserId (copy), clone2 (copy), v27 (copy), KnitClient (copy), Players (copy), InventoryUtil (copy), ItemUtil (copy)
                    clone2:Destroy()
                    v27:Destroy()

                    if PlayerByUserId ~= Players.LocalPlayer then
                        return
                    end

                    local v28 = InventoryUtil.getHandItem(PlayerByUserId)

                    if v28 ~= nil then
                        v28 = v28.itemType
                    end

                    if not v28 then
                        return nil
                    end

                    local v29 = ItemUtil.createItemInstance(v28)

                    KnitClient.Controllers.ViewmodelController:setHeldItem(v29)
                end)
            end

            return v19
        end
    end

    return v19
end

return {
    EmoteHandler = t1
}
