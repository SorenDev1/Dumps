-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out", "shared", "util", "device-util").DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, TweenService = services.CollectionService, services.Players, services.ReplicatedStorage, services.TweenService
local Workspace = services.Workspace
local EmoteViewportUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "locker", "emote", "emote-viewport-util").EmoteViewportUtil
local AccessoriesCovered = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "armor-slot").AccessoriesCovered
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil

local function applyPreviewAccessoryTintToTaggedAccessories(p1, p2) -- line: 21
    -- upvalues: ReplicatedStorage (copy)
    local ArmorTrims = ReplicatedStorage.Assets.ArmorTrims

    for _, descendant in p1:GetDescendants() do
        if descendant:IsA("Accessory") and descendant:GetAttribute("PlayerViewportPreviewAccessory") == true and ArmorTrims:FindFirstChild(descendant.Name, true) ~= nil then
            for v2, descendant in (descendant:GetDescendants()) do
                local _ = v2 - 1

                if descendant:IsA("BasePart") then
                    descendant.Color = p2
                end
            end
        end
    end
end

local function v3(p3, p4) -- line: 37
    -- upvalues: default (copy), DeviceUtil (copy), KnitClient (copy), v1 (copy), Maid (copy), make (copy), src (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), EmoteViewportUtil (copy), AccessoriesCovered (copy), WeldUtil (copy), applyPreviewAccessoryTintToTaggedAccessories (copy)
    local useEffect, useBinding, useState = p4.useEffect, p4.useBinding, p4.useState
    local v4 = useState(src.createRef())
    local v5 = useState(Maid.new())
    local v6 = useBinding(src.createRef())
    local v7

    local function v8() -- line: 45
        -- upvalues: p3 (copy), v4 (copy), v5 (copy), v6 (copy), v7 (ref), default (copy), DeviceUtil (copy), KnitClient (copy), v1 (copy), Maid (copy), make (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), EmoteViewportUtil (copy), AccessoriesCovered (copy), WeldUtil (copy), applyPreviewAccessoryTintToTaggedAccessories (copy)
        local v9 = v4:getValue()

        if v9 ~= nil then
            v5:DoCleaning()

            local v10 = Maid.new()

            v5:GiveTask(v10)

            local v11 = true

            v10:GiveTask(function() -- line: 54
                -- upvalues: v11 (ref)
                v11 = false

                return v11
            end)

            local Kit = v9:FindFirstChild("Kit")

            if Kit ~= nil then
                Kit:Destroy()
            end

            local v12 = make("WorldModel", {
                Name = "Kit",
                Parent = v9
            })

            v10:GiveTask(v12)

            local v18 = (function() -- line: 67
                -- upvalues: default (copy), DeviceUtil (copy), KnitClient (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy)
                local Character = Players.LocalPlayer.Character
                local v14

                if Character ~= nil then
                    if not Character:WaitForChild("HumanoidRootPart", 5) then
                        if Players.LocalPlayer.Character == Character and Character:IsDescendantOf(Workspace) then
                            default.Warn("[PlayerViewport] Local character HumanoidRootPart was not available after 5 seconds.")
                        end

                        return nil
                    end

                    Character.Archivable = true
                    v14 = KnitClient.Controllers.CharacterTransparencyController:getCharacterWithoutModifiers(Character)

                    for v16, v17 in (CollectionService:GetTags(v14)) do
                        local _ = v16 - 1

                        if v14 then
                            CollectionService:RemoveTag(v14, v17)
                        end
                    end
                elseif DeviceUtil.isHoarceKat() then
                    local BaseR15Rig = ReplicatedStorage.Assets.BaseR15Rig

                    if BaseR15Rig ~= nil then
                        BaseR15Rig = BaseR15Rig:Clone()
                    end

                    v14 = BaseR15Rig
                end

                return v14
            end)()

            if v11 then
                if not v18 then
                    return nil
                end

                v10:GiveTask(v18)

                local Descendants = v18:GetDescendants()

                local function v19(p5) -- line: 128
                    if p5:IsA("BasePart") then
                        p5.Anchored = false
                    end

                    local DisableInPlayerViewport = p5:GetAttribute("DisableInPlayerViewport")

                    if DisableInPlayerViewport ~= 0 and DisableInPlayerViewport == DisableInPlayerViewport and DisableInPlayerViewport ~= "" and DisableInPlayerViewport then
                        p5:Destroy()
                    end
                end

                for v20, v21 in Descendants do
                    local _ = v20 - 1

                    if v21:IsA("BasePart") then
                        v21.Anchored = false
                    end

                    local DisableInPlayerViewport = v21:GetAttribute("DisableInPlayerViewport")

                    if DisableInPlayerViewport ~= 0 and DisableInPlayerViewport == DisableInPlayerViewport and DisableInPlayerViewport ~= "" and DisableInPlayerViewport then
                        v21:Destroy()
                    end
                end

                local Descendants2 = v18:GetDescendants()

                local function v22(p6) -- line: 141
                    if p6:IsA("LocalScript") then
                        p6:Destroy()
                    end
                end

                for v23, v24 in Descendants2 do
                    local _ = v23 - 1

                    if v24:IsA("LocalScript") then
                        v24:Destroy()
                    end
                end

                task.defer(function() -- line: 149
                    -- upvalues: v10 (copy), v11 (ref), v12 (copy), v18 (copy), p3 (copy), v6 (copy), v7 (ref), KnitClient (copy), v1 (copy), make (copy), ReplicatedStorage (copy), EmoteViewportUtil (copy), AccessoriesCovered (copy), WeldUtil (copy), applyPreviewAccessoryTintToTaggedAccessories (copy)
                    if not (v18 and v11) then
                        return nil
                    end

                    v18.Name = "Kit"
                    v18.Parent = v12

                    if v18.PrimaryPart then
                        v18.PrimaryPart.Anchored = true
                        v18:PivotTo(CFrame.new() * CFrame.Angles(0, -0.3490658503988659, 0))
                    else
                        warn("No primary part found when mounting kit model. Are your assets out of date?")
                    end

                    local Humanoid = v18:FindFirstChildWhichIsA("Humanoid")
                    local v25 = if Humanoid then Humanoid:FindFirstChildWhichIsA("Animator") or make("Animator", {
                        Parent = Humanoid
                    }) else nil
                    local v26 = p3.PreviewEmote ~= nil and KnitClient.Controllers.EmoteHandlerController:setupViewportPreview(p3.PreviewEmote, v18, v10)
                    local t1 = {}

                    if not v26 then
                        local v27 = #t1
                        local v28 = p3.PreviewAccessories or {}
                        local v29 = #v28

                        table.move(v28, 1, v29, v27 + 1, t1)

                        local v30 = v27 + v29
                        local v31 = EmoteViewportUtil:attachModels(v18, p3.PreviewAssets or {}, v10)

                        table.move(v31, 1, #v31, v30 + 1, t1)

                        if p3.PreviewItemTypes then
                            for _, v32 in p3.PreviewItemTypes do
                                local Items = ReplicatedStorage:FindFirstChild("Items")

                                if Items ~= nil then
                                    Items = Items:FindFirstChild(v32)

                                    if Items ~= nil then
                                        Items = Items:Clone()
                                    end
                                end

                                if Items then
                                    Items.Parent = v18
                                end
                            end

                            WeldUtil:weldCharacterAccessories(v18)
                        end
                    end

                    if #t1 > 0 then
                        local t2 = {}

                        for _, v33 in t1 do
                            local clone = v33:Clone()

                            if clone then
                                for _, descendant in clone:GetDescendants() do
                                    if descendant:IsA("BasePart") then
                                        descendant.Anchored = false
                                    end
                                end

                                clone:SetAttribute("PlayerViewportPreviewAccessory", true)
                                clone.Parent = v18
                            end

                            local t3 = {}
                            local v34 = v1.values(AccessoriesCovered)

                            local function v35(p7) -- line: 215
                                -- upvalues: t3 (copy)
                                for v36, v37 in p7 do
                                    local _ = v36 - 1

                                    table.insert(t3, v37)
                                end
                            end

                            for v38, v39 in v34 do
                                v35(v39, v38 - 1, v34)
                            end

                            local Handle = v33:FindFirstChild("Handle")
                            local v40 = if Handle == nil then Handle else Handle:FindFirstChildOfClass("Attachment")

                            if Handle and v40 then
                                local function v41(p8) -- line: 235
                                    -- upvalues: t3 (copy), v40 (copy)
                                    for _, v42 in t3 do
                                        if p8 == v42 then
                                            local v43 = string.lower(v40.Name)
                                            local v44 = string.lower(v42)

                                            return string.match(v43, v44) ~= nil
                                        end
                                    end
                                end

                                local t4 = {}
                                local n1 = 0

                                for v45, v46 in t3 do
                                    if v41(v46, v45 - 1, t3) == true then
                                        n1 += 1
                                        t4[n1] = v46
                                    end
                                end

                                for v47, v48 in t4 do
                                    local _ = v47 - 1

                                    t2[v48] = true
                                end
                            end
                        end

                        WeldUtil:weldCharacterAccessories(v18)

                        local Humanoid = v18:FindFirstChildWhichIsA("Humanoid")

                        if Humanoid ~= nil then
                            Humanoid = Humanoid:GetAccessories()
                        end

                        if Humanoid == nil then
                            Humanoid = {}
                        end

                        for _, v49 in Humanoid do
                            local Handle = v49:FindFirstChild("Handle")
                            local v50 = if Handle == nil then Handle else Handle:FindFirstChildOfClass("Attachment")

                            if Handle and v50 and not ReplicatedStorage.Assets.Armor:FindFirstChild(v49.Name, true) and not ReplicatedStorage.Assets.ArmorTrims:FindFirstChild(v49.Name, true) and v49:GetAttribute("NoArmorHide") ~= true then
                                local v51 = false

                                for v52 in t2 do
                                    local v53 = string.lower(v50.Name)
                                    local v54 = string.lower(v52)

                                    v51 = string.match(v53, v54) ~= nil

                                    if v51 then
                                        break
                                    end
                                end

                                if v51 then
                                    v49:Destroy()
                                end
                            end
                        end

                        if p3.PreviewAccessoryTint ~= nil then
                            applyPreviewAccessoryTintToTaggedAccessories(v12, p3.PreviewAccessoryTint)
                        end
                    end

                    local Animation = p3.Animation

                    if Animation ~= "" then
                        Animation = Animation and v25
                    end

                    local track, AnimationSpeed

                    if Animation ~= "" and Animation then
                        local v55 = make("Animation", {
                            AnimationId = p3.Animation
                        })

                        track = v25:LoadAnimation(v55)
                        track.Looped = true

                        local track2 = track

                        v10:GiveTask(function() -- line: 327
                            -- upvalues: v55 (copy), track2 (copy)
                            track2:Stop(0)
                            track2:Destroy()
                            v55:Destroy()
                        end)
                        AnimationSpeed = p3.AnimationSpeed

                        if AnimationSpeed == nil then
                            AnimationSpeed = 1
                        end

                        track:Play(0.1, 1, AnimationSpeed)
                    end

                    task.wait(0.01)

                    if not v11 then
                        return nil
                    end

                    local BoundingBox, BoundingBox2 = v18:GetBoundingBox()
                    local v56 = (math.max(BoundingBox2.X, BoundingBox2.Y, BoundingBox2.Z) * -1 / 1.3 - 3) * 50
                    local BoundingBoxPosition = BoundingBox.Position
                    local v57 = BoundingBoxPosition + Vector3.new(0, 0.8 * 50, v56)
                    local v58 = v6:getValue():getValue()

                    if v58 then
                        v58.CFrame = CFrame.new(v57, BoundingBoxPosition)
                    end

                    if p3.Rotate then
                        v7(v18, v10)
                    end
                end)

                return
            end

            if v18 ~= nil then
                v18:Destroy()
            end
        end

        return nil
    end

    v7 = function(p9, p10) -- line: 366
        -- upvalues: TweenService (copy)
        if not p9.PrimaryPart then
            return nil
        end

        local v59 = TweenInfo.new(3, Enum.EasingStyle.Linear)
        local v60 = TweenService:Create(p9.PrimaryPart, v59, {
            CFrame = p9.PrimaryPart.CFrame * CFrame.Angles(0, 2.0943951023931953, 0)
        })
        local v61 = TweenService:Create(p9.PrimaryPart, v59, {
            CFrame = p9.PrimaryPart.CFrame * CFrame.Angles(0, 4.1887902047863905, 0)
        })
        local v62 = TweenService:Create(p9.PrimaryPart, v59, {
            CFrame = p9.PrimaryPart.CFrame * CFrame.Angles(0, 6.283185307179586, 0)
        })

        v60:Play()
        p10:GiveTask(v60.Completed:Connect(function() -- line: 396
            -- upvalues: v61 (copy)
            v61:Play()
        end))
        p10:GiveTask(v61.Completed:Connect(function() -- line: 399
            -- upvalues: v62 (copy)
            v62:Play()
        end))
        p10:GiveTask(v62.Completed:Connect(function() -- line: 402
            -- upvalues: v60 (copy)
            v60:Play()
        end))
        p10:GiveTask(function() -- line: 405
            -- upvalues: v60 (copy), v61 (copy), v62 (copy)
            for _, v63 in { v60, v61, v62 } do
                v63:Cancel()
                v63:Destroy()
            end
        end)
    end

    useEffect(function() -- line: 412
        -- upvalues: v4 (copy), v6 (copy)
        local v64 = v4:getValue()

        v64.Ambient = Color3.fromRGB(162, 162, 162)
        v64.LightColor = Color3.fromRGB(255, 255, 255)
        v64.LightDirection = Vector3.new(0, -1, 0)
        v64.CurrentCamera = v6:getValue():getValue()
    end, {})
    useEffect(function() -- line: 419
        -- upvalues: v5 (copy), v8 (copy)
        v8()

        return function() -- line: 421
            -- upvalues: v5 (copy)
            return v5:DoCleaning()
        end
    end, {
        p3.Animation,
        p3.AnimationSpeed,
        p3.Mode,
        p3.PreviewAccessories,
        p3.PreviewItemTypes,
        p3.PreviewAssets,
        p3.PreviewEmote,
        p3.Rotate
    })
    useEffect(function() -- line: 425
        -- upvalues: p3 (copy), v4 (copy), applyPreviewAccessoryTintToTaggedAccessories (copy)
        if p3.PreviewAccessoryTint == nil then
            return nil
        end

        local v65 = v4:getValue()

        if not v65 then
            return nil
        end

        local Kit = v65:FindFirstChild("Kit")

        if not Kit then
            return nil
        end

        task.defer(function() -- line: 437
            -- upvalues: Kit (copy), p3 (copy), applyPreviewAccessoryTintToTaggedAccessories (copy)
            if p3.PreviewAccessoryTint == nil then
                return nil
            end

            applyPreviewAccessoryTintToTaggedAccessories(Kit, p3.PreviewAccessoryTint)
        end)
    end, { p3.PreviewAccessoryTint })

    local t8 = {}

    for v66, v67 in p3 do
        t8[v66] = v67
    end

    t8[src.Children] = nil
    t8.PreviewItemTypes = nil
    t8.PreviewAccessories = nil
    t8.PreviewAssets = nil
    t8.PreviewEmote = nil
    t8.PreviewAccessoryTint = nil
    t8.Animation = nil
    t8.AnimationSpeed = nil
    t8.Rotate = nil
    t8.Mode = nil
    t8.Kit = nil

    local t9 = {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    }
    local BackgroundTransparency = p3.BackgroundTransparency

    t9.BackgroundTransparency = if BackgroundTransparency == nil then 1 else BackgroundTransparency

    local ImageTransparency = p3.ImageTransparency

    t9.ImageTransparency = if ImageTransparency == nil then 0 else ImageTransparency
    t9[src.Ref] = v4

    for v68, v69 in t8 do
        t9[v68] = v69
    end

    local t10 = {
        src.createElement("Camera", {
            FieldOfView = 1,
            [src.Ref] = v6:getValue()
        })
    }
    local v70 = #t10
    local v71 = p3[src.Children]

    if v71 then
        for v72, v73 in v71 do
            if type(v72) == "number" then
                t10[v70 + v72] = v73
            else
                t10[v72] = v73
            end
        end
    end

    return src.createFragment({
        PlayerViewport = src.createElement("ViewportFrame", t9, t10)
    })
end

return {
    PlayerViewport = src2.new(src)(v3)
}
