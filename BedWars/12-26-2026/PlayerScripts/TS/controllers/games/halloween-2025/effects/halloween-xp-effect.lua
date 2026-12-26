-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, TweenService, Workspace = services.Players, services.ReplicatedStorage, services.TweenService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ClassSelectionColors = RuntimeLib.import(script, script.Parent.Parent, "ui", "halloween-ability-selection-constants").ClassSelectionColors
local bca0ff = Color3.fromHex("bca0ff")
local HIGHLIGHT = ClassSelectionColors.HIGHLIGHT
local playCrystalBurst

local function playHalloweenXpEffect(p1, p2, p3) -- line: 29
    -- upvalues: AudioManager (copy), make (copy), Maid (copy), Players (copy), TweenService (copy), Workspace (copy), ClientSyncEvents (copy), GameSound (copy), HIGHLIGHT (copy), playCrystalBurst (ref)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character or (Character.Position - p1).Magnitude > 150 then
        return nil
    end

    local v1 = Maid.new()
    local v2 = make("Folder", {
        Name = "HalloweenXpEffect",
        Parent = Workspace
    })

    v1:GiveTask(v2)
    v1:GiveTask(ClientSyncEvents.SceneLoadingScreenStart:connect(function() -- line: 50
        -- upvalues: v1 (copy)
        return v1:DoCleaning()
    end))

    if p3 then
        playCrystalBurst(p1, v2)
    end

    AudioManager:playAudio(GameSound.EXPERIENCE_ORB_GAIN, {
        volumeMultiplier = 0.5
    })

    local t1 = {
        Name = "XpTextAnchor",
        Size = Vector3.new(0.1, 0.1, 0.1)
    }

    t1.CFrame = CFrame.new(p1 + Vector3.new(0, 3, 0))
    t1.Transparency = 1
    t1.Anchored = true
    t1.CanCollide = false
    t1.CanQuery = false
    t1.CanTouch = false
    t1.Parent = v2

    local v3 = make("Part", t1)
    local v4 = make("BillboardGui", {
        MaxDistance = 80,
        AlwaysOnTop = false,
        Size = UDim2.fromOffset(110, 40),
        Parent = v3
    })
    local v5 = make("UIScale", {
        Scale = 0,
        Parent = v4
    })
    local v6 = make("TextLabel", {
        BackgroundTransparency = 1,
        TextSize = 24,
        TextStrokeTransparency = 0.2,
        Size = UDim2.fromScale(1, 1),
        Text = "+" .. tostring(p2) .. " XP",
        Font = Enum.Font.GothamBlack,
        TextColor3 = HIGHLIGHT,
        TextStrokeColor3 = Color3.fromHex("24132d"),
        Parent = v4
    })
    local v7 = TweenService:Create(v5, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    })
    local v8 = TweenInfo.new(1.4, Enum.EasingStyle.Linear)
    local t2 = {
        CFrame = CFrame.new(p1 + Vector3.new(0, 3.84, 0))
    }

    for _, v9 in {
            v7,
            TweenService:Create(v3, v8, t2),
            TweenService:Create(v6, TweenInfo.new(0.4999999999999999, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false, 0.9), {
                TextTransparency = 1,
                TextStrokeTransparency = 1
            })
        } do
        v9:Play()
        v1:GiveTask(function() -- line: 113
            -- upvalues: v9 (copy)
            return v9:Cancel()
        end)
    end

    task.delay(1.4, function() -- line: 117
        -- upvalues: v1 (copy)
        return v1:DoCleaning()
    end)
end

function playCrystalBurst(p4, p5) -- line: 122
    -- upvalues: ReplicatedStorage (copy), bca0ff (copy)
    local clone = ReplicatedStorage.Assets.Effects.CrystalExplosion:Clone()

    if clone:IsA("Model") then
        clone:ScaleTo(0.5)
    elseif clone:IsA("BasePart") then
        clone.Size *= 0.5
    end

    clone:PivotTo(CFrame.new(p4))

    local t3 = {
        clone
    }
    local v10 = #t3
    local Descendants = clone:GetDescendants()

    table.move(Descendants, 1, #Descendants, v10 + 1, t3)

    for _, v11 in t3 do
        if v11:IsA("BasePart") then
            v11.Anchored = true
            v11.CanCollide = false
            v11.CanQuery = false
            v11.CanTouch = false
        elseif v11:IsA("ParticleEmitter") then
            v11.Enabled = false
            v11.Color = ColorSequence.new(bca0ff)
        end
    end

    clone.Parent = p5

    for _, descendant in clone:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            local _math = math
            local EmitCount = descendant:GetAttribute("EmitCount")

            if EmitCount == nil then
                EmitCount = 8
            end

            descendant:Emit((_math.min(EmitCount, 12)))
        end
    end
end

return {
    playHalloweenXpEffect = playHalloweenXpEffect
}
