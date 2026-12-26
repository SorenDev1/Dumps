-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Debris, HttpService, Players, TweenService = services.Debris, services.HttpService, services.Players, services.TweenService
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local anvil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "anvil")
local ANVIL_OFFER, anvilBoostAttribute = anvil.ANVIL_OFFER, anvil.anvilBoostAttribute
local AnvilPicker = RuntimeLib.import(script, script.Parent, "ui", "anvil-picker").AnvilPicker
local PowerBoostHud = RuntimeLib.import(script, script.Parent, "ui", "power-boost-hud").PowerBoostHud
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "SurvivalAnvilController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.SURVIVAL })
    p1.Name = "SurvivalAnvilController"
end

function self.onGameInit(p2) -- line: 40
    -- upvalues: Flamework (copy), KnitClient (copy), Maid (copy), src (copy), HttpService (copy), Players (copy), BedwarsAppIds (copy), default (copy), ANVIL_OFFER (copy), anvilBoostAttribute (copy), AnvilPicker (copy), PowerBoostHud (copy)
    local LocalPlayer = Players.LocalPlayer
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

    src.mount(src.createElement(PowerBoostHud), PlayerGui, "SurvivalPowerBoosts")

    local v3 = Maid.new()
    local v4 = false

    local function v5() -- line: 46
        -- upvalues: p2 (copy), LocalPlayer (copy), PlayerGui (copy), v3 (copy), v4 (ref), Flamework (copy), src (copy), HttpService (copy), BedwarsAppIds (copy), default (copy), ANVIL_OFFER (copy), AnvilPicker (copy)
        v3:DoCleaning()

        local Attribute = LocalPlayer:GetAttribute(ANVIL_OFFER)

        if type(Attribute) ~= "string" then
            if v4 then
                p2:burst(PlayerGui)
            end

            v4 = false

            return nil
        end

        local v6 = HttpService:JSONDecode(Attribute)

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.BEDWARS_ITEM_SHOP)

        local SurvivalAnvil = src.mount(src.createElement(AnvilPicker, {
            offer = v6,
            onSelect = function(p3) -- onSelect | line: 60
                -- upvalues: v6 (copy), v4 (ref), default (copy)
                v4 = v6.cards[p3 + 1].rarity == "Legendary"
                default.Client:Get("SurvivalAnvilSelect"):SendToServer({
                    offerId = v6.id,
                    index = p3
                })
            end
        }), PlayerGui, "SurvivalAnvil")

        v3:GiveTask(function() -- line: 68
            -- upvalues: SurvivalAnvil (copy), src (copy)
            return src.unmount(SurvivalAnvil)
        end)
    end

    LocalPlayer:GetAttributeChangedSignal(ANVIL_OFFER):Connect(v5)
    v5()

    local speed = anvilBoostAttribute("speed")
    local t5

    local function v7() -- line: 76
        -- upvalues: LocalPlayer (copy), speed (copy), t5 (ref), KnitClient (copy)
        local v8 = KnitClient.Controllers.SprintController:getMovementStatusModifier()

        if t5 then
            v8:removeModifier(t5)
        end

        t5 = nil

        local Attribute = LocalPlayer:GetAttribute(speed)

        if type(Attribute) ~= "number" then
            return
        end

        t5 = {
            blockSprint = false,
            moveSpeedMultiplier = 1 + Attribute / 100
        }
        v8:addModifier(t5)
    end

    LocalPlayer:GetAttributeChangedSignal(speed):Connect(v7)
    LocalPlayer.CharacterAdded:Connect(function() -- line: 92
        -- upvalues: v7 (copy)
        return task.defer(v7)
    end)
    v7()
end

function self.burst(_, p5) -- line: 97
    -- upvalues: Debris (copy), TweenService (copy), BedwarsImageId (copy)
    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.DisplayOrder = 71
    ScreenGui.Parent = p5
    Debris:AddItem(ScreenGui, 1)

    local n1 = 0
    local v9 = false

    while true do
        if v9 then
            n1 += 1
        else
            v9 = true
        end

        if n1 < 26 then
            local ImageLabel = Instance.new("ImageLabel")

            ImageLabel.BackgroundTransparency = 1
            ImageLabel.Image = BedwarsImageId.STAR_SOLID
            ImageLabel.ImageColor3 = Color3.fromRGB(255, 209, 67)
            ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
            ImageLabel.Position = UDim2.fromScale(0.5, 0.5)

            local v10 = math.random(9, 26)

            ImageLabel.Size = UDim2.fromOffset(v10, v10)
            ImageLabel.Parent = ScreenGui

            local v11 = 6.283185307179586 * n1 / 26
            local v12 = math.random(80, 230)

            TweenService:Create(ImageLabel, TweenInfo.new(0.72, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Rotation = 180,
                ImageTransparency = 1,
                Position = UDim2.new(0.5, math.cos(v11) * v12, 0.5, math.sin(v11) * v12),
                Size = UDim2.fromOffset(2, 2)
            }):Play()
            continue
        end

        break
    end
end

KnitClient.CreateController(self.new())

return nil
