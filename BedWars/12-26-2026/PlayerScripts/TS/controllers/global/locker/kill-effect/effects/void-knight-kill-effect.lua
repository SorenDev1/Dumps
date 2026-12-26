-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, GameQueryUtil, RandomUtil, AudioManager = out.AudioCategory, out.GameQueryUtil, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InExpo, Linear = v1.InExpo, v1.Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local TweenService, Workspace = services.TweenService, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local ArmorSlot = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "armor-slot").ArmorSlot
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "VoidKnightKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 35
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 39
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, p4, p5, p6) -- line: 43
    -- upvalues: default (copy), AudioCategory (copy), GameQueryUtil (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), InExpo (copy), Linear (copy), Maid (copy), make (copy), TweenService (copy), Workspace (copy), default2 (copy), EntityUtil (copy), BedwarsKit (copy), ArmorSlot (copy), getItemMeta (copy), GameSound (copy), KillEffect (copy)
    local v4 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone:PivotTo(p6)
    clone.Parent = Workspace
    clone.HumanoidRootPart.Anchored = false
    KillEffect.hideCharacter(p3, p5)
    v4:GiveTask(clone)
    clone:BreakJoints()

    for _, descendant in clone:GetDescendants() do
        if descendant:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(descendant, false)
        end
    end

    local v5 = EntityUtil:getEntity(p3.killerPlayer)
    local v6 = if v5 == nil then v5 else v5:getHandItemInstanceFromCharacter()
    local v7 = if v5 == nil then v5 else v5:getItemsFromArmorSlot(ArmorSlot.HELMET)

    if v7 == nil then
        v7 = {}
    end

    local v8 = if v5 == nil then v5 else v5:getItemsFromArmorSlot(ArmorSlot.CHESTPLATE)

    if v8 == nil then
        v8 = {}
    end

    local v9 = if v5 == nil then v5 else v5:getItemsFromArmorSlot(ArmorSlot.BOOTS)

    if v9 == nil then
        v9 = {}
    end

    local v10 = v6 and getItemMeta(v6.Name).sword ~= nil
    local v11
    local t4 = {}
    local v12 = #t4
    local v13 = #v7

    table.move(v7, 1, v13, v12 + 1, t4)

    local v14 = v12 + v13
    local v15 = #v8

    table.move(v8, 1, v15, v14 + 1, t4)

    local v16 = v14 + v15

    table.move(v9, 1, #v9, v16 + 1, t4)

    if v10 then
        table.insert(t4, v6)
    end

    local v17

    if KnitClient.Controllers.KitController:isUsingKit(p3.killerPlayer, BedwarsKit.VOID_KNIGHT) then
        local VoidKnightTier = p3.killerPlayer:GetAttribute("VoidKnightTier")

        if VoidKnightTier == nil then
            VoidKnightTier = 0
        end

        local Character = p3.killerPlayer.Character

        if Character ~= nil then
            Character = Character:WaitForChild("3DClothing", 1)
        end

        if Character then
            local v19 = Character:FindFirstChild("Tier" .. tostring(VoidKnightTier + 1) .. "Clothing")
            local t5 = {}

            if v19 ~= nil then
                for v20, child in (v19:GetChildren()) do
                    local _ = v20 - 1

                    if child:IsA("MeshPart") then
                        table.insert(t5, child)
                    end
                end
            end

            v17 = RandomUtil.fromList(unpack(t5))
            v11 = v17
        end
    end

    local v21, v22

    if v17 then
        v22 = true
    elseif #t4 == 0 then
        v21 = if v5 ~= nil then v5:getInstance().PrimaryPart else v5
        v22 = false
    else
        v22 = true
    end

    local v23

    if v22 then
        if v17 then
            v23 = v17
        else
            local v25 = RandomUtil.fromList(unpack(t4)):WaitForChild("Handle", 3)

            v11 = v25

            local v24

            if v25 then
                v23 = v25
            else
                v24 = if v5 ~= nil then v5:getInstance().PrimaryPart else v5
                v23 = v24
                v11 = v24
            end
        end
    else
        v23 = v21
        v11 = v21
    end

    if v23 then
        AudioManager:playAudio(GameSound.VOID_KNIGHT_KILL_EFFECT, {
            volumeMultiplier = 2,
            position = p6.Position
        })

        local Children = clone:GetChildren()

        local function v26(p7) -- line: 167
            -- upvalues: InExpo (copy), default2 (copy)
            if p7:IsA("MeshPart") then
                local Color = p7.Color

                default2(1, InExpo, function(p8) -- line: 170
                    -- upvalues: p7 (copy), Color (copy)
                    p7.Color = Color:Lerp(Color3.fromRGB(94, 0, 107), p8)
                    p7.Transparency = p8 / 2
                end)
            end
        end

        for v27, v28 in Children do
            local _ = v27 - 1

            if v28:IsA("MeshPart") then
                local Color = v28.Color

                default2(1, InExpo, function(p9) -- line: 170
                    -- upvalues: v28 (copy), Color (copy)
                    v28.Color = Color:Lerp(Color3.fromRGB(94, 0, 107), p9)
                    v28.Transparency = p9 / 2
                end)
            end
        end

        task.delay(1, function() -- line: 179
            -- upvalues: p4 (copy), clone (copy), v11 (ref), default (copy), TweenService (copy), Workspace (copy)
            local v29 = clone:WaitForChild("Head", 5)

            if v29 then
                local v30 = v29:WaitForChild("Nametag", 3)

                if v30 ~= nil then
                    v30:Destroy()
                end
            else
                default.Warn("[VoidKnightKillEffect] Missing Head for player " .. tostring(p4.UserId))
            end

            clone:BreakJoints()

            local Children = clone:GetChildren()

            local function v31(p10) -- line: 191
                -- upvalues: v11 (ref), TweenService (copy), Workspace (copy)
                if p10:IsA("MeshPart") then
                    local Size = p10.Size
                    local v32

                    p10.Anchored = true
                    task.spawn(function() -- line: 197
                        -- upvalues: p10 (copy), Size (copy), v32 (ref), v11 (ref), TweenService (copy), Workspace (copy)
                        local n1 = 0
                        local v33 = false

                        while true do
                            if v33 then
                                n1 += 1
                            else
                                v33 = true
                            end

                            if not (n1 < 3 and v11 and v11:IsDescendantOf(Workspace)) then
                                break
                            end

                            local v34 = v32

                            if v34 ~= nil then
                                v34:Destroy()
                            end

                            v32 = TweenService:Create(p10, TweenInfo.new(0.75), {
                                Size = Size * 0.5,
                                CFrame = v11.CFrame
                            })
                            v32:Play()
                            task.wait(0.3)
                        end
                    end)
                    task.delay(0.9, function() -- line: 226
                        -- upvalues: p10 (copy), v32 (ref), v11 (ref), TweenService (copy), Workspace (copy)
                        if not (v11 and v11:IsDescendantOf(Workspace) and (v11.Position - p10.Position).Magnitude > 3) then
                            return
                        end

                        local v35 = v32

                        if v35 ~= nil then
                            v35:Destroy()
                        end

                        TweenService:Create(p10, TweenInfo.new(0.3), {
                            CFrame = v11.CFrame
                        }):Play()
                    end)
                end
            end

            for v36, v37 in Children do
                v31(v37, v36 - 1, Children)
            end
        end)
        task.delay(2, function() -- line: 249
            -- upvalues: v4 (copy), clone (copy), v11 (ref), AudioCategory (copy), AudioManager (copy), Linear (copy), make (copy), Workspace (copy), default2 (copy), GameSound (copy)
            clone:Destroy()

            local t6 = {}

            if not (v11 and v11:IsDescendantOf(Workspace)) then
                return v4
            end

            AudioManager:playAudio(GameSound.VOID_KNIGHT_CONSUME, {
                position = v11.Position,
                category = AudioCategory.COSMETICS
            })

            local v38 = make("Highlight", {
                Name = "handleHighlight",
                FillTransparency = 1,
                OutlineTransparency = 1,
                Parent = v11,
                FillColor = Color3.fromRGB(173, 33, 255),
                DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            })

            table.insert(t6, v38)
            v4:GiveTask(v38)

            local Children = v11:GetChildren()

            local function v39(p11) -- line: 270
                -- upvalues: t6 (copy), v4 (copy), make (copy)
                if not p11:IsA("MeshPart") then
                    return
                end

                local v40 = make("Highlight", {
                    Name = "highlight",
                    FillTransparency = 1,
                    OutlineTransparency = 1,
                    Parent = p11,
                    FillColor = Color3.fromRGB(173, 33, 255),
                    DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                })

                table.insert(t6, v40)
                v4:GiveTask(v40)
            end

            for v41, v42 in Children do
                v39(v42, v41 - 1, Children)
            end

            default2(1, Linear, function(p12) -- line: 287
                -- upvalues: t6 (copy)
                for v43, v44 in t6 do
                    local _ = v43 - 1

                    v44.FillTransparency = math.abs(p12) + 0.5
                end
            end, 0.5, -0.5)
        end)
    end

    return v4
end

return self
