-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ExpireList, GameQueryUtil, AudioManager = out.AudioCategory, out.ExpireList, out.GameQueryUtil, out.AudioManager
local WatchCharacterAnimation = out.WatchCharacterAnimation
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local v1 = Color3.fromRGB(237, 69, 41)
local v2 = Color3.new(0, 0, 0)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "BobaBlasterController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 39
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 43
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "BobaBlasterController"
    p1.effectCooldown = {}
end

function self.KnitStart(p2) -- line: 48
    -- upvalues: MapUtil (copy), AudioCategory (copy), ExpireList (copy), GameQueryUtil (copy), AudioManager (copy), WatchCharacterAnimation (copy), make (copy), Workspace (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), InventoryUtil (copy), default (copy), GameSound (copy), WeldUtil (copy), v1 (copy), v2 (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("BobaStickEvent", function(p3) -- line: 50
        -- upvalues: p2 (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), make (copy), Workspace (copy), GameSound (copy), WeldUtil (copy), v1 (copy), v2 (copy)
        local v5 = make("Part", {
            Name = "BobaPearl",
            Transparency = 0.5,
            Size = Vector3.new(1, 1, 1),
            CanQuery = false,
            CanCollide = false,
            Position = p3.position,
            Color = Color3.fromRGB(0, 0, 0),
            Material = Enum.Material.Neon,
            Shape = Enum.PartType.Ball,
            Parent = Workspace
        })

        if p3.hitEntity then
            v5.Parent = p3.hitEntity
        end

        if p3.hitEntity then
            local v6 = RaycastParams.new()
            local t4 = {}
            local v7 = #t4
            local Children = p3.hitEntity:GetChildren()

            local function v8(p4) -- line: 72
                return p4.Name ~= "BobaPearl"
            end

            local t5 = {}
            local n1 = 0

            for v9, v10 in Children do
                local _ = v9 - 1

                if v10.Name ~= "BobaPearl" == true then
                    n1 += 1
                    t5[n1] = v10
                end
            end

            table.move(t5, 1, #t5, v7 + 1, t4)
            v6.FilterDescendantsInstances = t4
            v6.FilterType = Enum.RaycastFilterType.Whitelist

            local v11 = GameQueryUtil:raycast(v5.Position, p3.hitPart.Position - v5.Position, v6)

            if if v11 == nil then v11 else v11.Position then
                local Position, Position2, Normal = v11.Position, v11.Position, v11.Normal

                v5.CFrame = CFrame.new(Position, Position2 + Normal)
            end
        end

        WeldUtil:weldParts(p3.hitPart, v5)

        local v12 = time()
        local v13 = false
        local n2 = 0.22

        while time() - v12 < 3 do
            n2 -= 0.007

            if v13 then
                v5.Color = v1
            else
                v5.Color = v2
            end

            v5.Transparency = v13 and 0 or 0.5

            if v13 then
                v5.Material = Enum.Material.Neon
                AudioManager:playAudio(GameSound.BEEPING, {
                    rollOffMaxDistance = 45,
                    volumeMultiplier = 0.25,
                    position = v5.Position,
                    category = AudioCategory.EFFECTS
                })
            else
                v5.Material = Enum.Material.Glass
            end

            v13 = not v13
            task.wait(n2)
        end

        p2:playEffect(v5.CFrame)
        v5:Destroy()
    end)
    WatchCharacterAnimation({ GameAnimationUtil:getAssetId(AnimationType.BOBA_BLASTER_FIRE) }, function(p5, _) -- line: 130
        -- upvalues: p2 (copy), MapUtil (copy), ExpireList (copy), InventoryUtil (copy)
        local Character = p5.Character

        if not Character then
            return nil
        end

        local v14 = InventoryUtil.getHandItem(p5)

        if v14 ~= nil then
            v14 = v14.tool
        end

        if not v14 then
            return
        end

        local v15 = MapUtil.getOrCreate(p2.effectCooldown, p5.UserId, ExpireList.new(0.35))

        if #v15:getValues() >= 1 then
            return nil
        end

        v15:add(math.random())
        p2:playBlastEffect(Character)
    end)
end

function self.playEffect(_, p8) -- line: 150
    -- upvalues: AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    AudioManager:playAudio(GameSound.GOO_SPLAT, {
        rollOffMaxDistance = 45,
        position = p8.Position,
        category = AudioCategory.EFFECTS
    })
    AudioManager:playAudio(GameSound.FIREWORK_EXPLODE_1, {
        rollOffMaxDistance = 45,
        volumeMultiplier = 0.1,
        position = p8.Position,
        category = AudioCategory.EFFECTS
    })

    local clone = ReplicatedStorage.Assets.Effects.BobaPearlPop:Clone()

    clone.CFrame = p8
    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil, {
        destroyAfterSec = 1,
        sizeMultiplier = 1.4
    })
end

function self.playBlastEffect(_, p10) -- line: 170
    -- upvalues: KnitClient2 (copy), Players (copy), Workspace (copy), ItemType (copy), EffectUtil (copy)
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera.CFrame.Position
    end

    local v16

    if not CurrentCamera or (p10:GetPrimaryPartCFrame().Position - CurrentCamera).Magnitude > 300 then
        return nil
    else
        v16 = p10 == Players.LocalPlayer.Character and KnitClient2.Controllers.ViewmodelController:isVisible() and KnitClient2.Controllers.ViewmodelController:getViewModel() or p10
    end

    local v18 = v16:FindFirstChild(ItemType.BOBA_BLASTER)

    if not v18 then
        return nil
    end

    EffectUtil:playEffects(v18:GetDescendants(), nil)
end

KnitClient.CreateController(self.new())

return nil
