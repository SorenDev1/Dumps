-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local FROST_CORNERS = RuntimeLib.import(script, script.Parent.Parent, "yeti", "glacial-roar-effects").FROST_CORNERS
local overlays = images.effects.overlays

return {
    preloadUmbraPeekEffect = function(p1) -- preloadUmbraPeekEffect | line: 22
        -- upvalues: KnitClient (copy), overlays (copy)
        local targetParticles, screenFrostColor = p1.targetParticles, p1.screenFrostColor

        KnitClient.Controllers.PreloadController:runPreload({
            instances = targetParticles and { targetParticles },
            imageIds = screenFrostColor and {
                overlays.vignette_overlay,
                overlays.winter_crown_frost_corner_a,
                overlays.winter_crown_frost_corner_b
            }
        })
    end,
    playUmbraPeekScreenFrost = function(p2) -- playUmbraPeekScreenFrost | line: 30
        -- upvalues: Linear (copy), Maid (copy), Players (copy), default (copy), ClientStore (copy), FROST_CORNERS (copy), overlays (copy)
        local v1 = Maid.new()
        local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

        if PlayerGui and ClientStore:getState().Settings.enable_on_screen_effects ~= false then
            local ScreenGui = Instance.new("ScreenGui")

            ScreenGui.Name = "UmbraPeekScreenFrost"
            ScreenGui.ScreenInsets = Enum.ScreenInsets.None
            ScreenGui.ResetOnSpawn = false
            ScreenGui.DisplayOrder = -1

            local ImageLabel = Instance.new("ImageLabel")

            ImageLabel.BackgroundTransparency = 1
            ImageLabel.Size = UDim2.fromScale(1, 1)
            ImageLabel.Image = overlays.vignette_overlay
            ImageLabel.ImageColor3 = p2
            ImageLabel.Parent = ScreenGui

            local function v2(p3) -- line: 47
                -- upvalues: ScreenGui (copy)
                local anchor, rotation, image = p3.anchor, p3.rotation, p3.image
                local ImageLabel = Instance.new("ImageLabel")

                ImageLabel.BackgroundTransparency = 1
                ImageLabel.Image = image
                ImageLabel.ImageRectSize = Vector2.new(656, 656)
                ImageLabel.AnchorPoint = anchor
                ImageLabel.Position = UDim2.fromScale(anchor.X, anchor.Y)
                ImageLabel.Rotation = rotation
                ImageLabel.Size = UDim2.fromScale(0.24, 0.24)
                ImageLabel.ZIndex = 2
                Instance.new("UIAspectRatioConstraint").Parent = ImageLabel
                ImageLabel.Parent = ScreenGui

                return ImageLabel
            end

            local v4 = table.create(#FROST_CORNERS)

            for v5, v6 in FROST_CORNERS do
                v4[v5] = v2(v6, v5 - 1, FROST_CORNERS)
            end

            local n1 = 0

            local function v7(p4) -- line: 72
                -- upvalues: ImageLabel (copy), v4 (copy), n1 (ref)
                n1 = p4
                ImageLabel.ImageTransparency = 1 - n1 * 0.2

                for _, v8 in v4 do
                    v8.ImageTransparency = 1 - n1 * 0.55
                end
            end

            n1 = 0
            ImageLabel.ImageTransparency = 1 - n1 * 0.2

            for _, v9 in v4 do
                v9.ImageTransparency = 1 - n1 * 0.55
            end

            ScreenGui.Parent = PlayerGui

            local v10 = default(0.4, Linear, v7)

            v1:GiveTask(function() -- line: 82
                -- upvalues: ScreenGui (copy), n1 (ref), v7 (copy), v10 (copy), Linear (copy), default (copy)
                v10:Cancel()

                local v11 = n1

                default(0.25, Linear, function(p5) -- line: 85
                    -- upvalues: v11 (copy), v7 (copy)
                    return v7(v11 * (1 - p5))
                end)
                task.delay(0.25, function() -- line: 88
                    -- upvalues: ScreenGui (copy)
                    return ScreenGui:Destroy()
                end)
            end)
        end

        return v1
    end,
    playUmbraPeekTargetParticles = function(p6, p7) -- playUmbraPeekTargetParticles | line: 94
        -- upvalues: Maid (copy), RunService (copy), Workspace (copy), EffectUtil (copy)
        local v12 = Maid.new()
        local clone = p7:Clone()

        local function v13() -- line: 97
            -- upvalues: p6 (copy), clone (copy)
            clone.CFrame = CFrame.new(p6:GetPivot().Position + Vector3.new(0, 6, 0))
        end

        clone.CFrame = CFrame.new(p6:GetPivot().Position + Vector3.new(0, 6, 0))
        clone.Parent = Workspace
        EffectUtil:playEffects({
            clone
        }, nil)
        v12:GiveTask(RunService.RenderStepped:Connect(v13))
        v12:GiveTask(clone)

        return v12
    end
}
