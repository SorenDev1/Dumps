-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, HttpService = services.ContextActionService, services.HttpService
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local EngineerCameraSwitch = src2.Component:extend("EngineerCameraSwitch")

function EngineerCameraSwitch.init(p1, _) -- line: 17
    -- upvalues: AudioManager (copy), src (copy), Maid (copy), src2 (copy), GameSound (copy)
    p1.maid = Maid.new()
    p1.sizeMotor = src.GroupMotor.new({
        x = 65,
        y = 50
    })

    local v1, v2 = src2.createBinding({
        x = 65,
        y = 50
    })

    p1.size = v1
    p1.setSize = v2
    p1.sizeMotor:onStep(p1.setSize)

    p1.activatedFunc = function() -- line: 28
        -- upvalues: p1 (copy), AudioManager (copy), src (copy), GameSound (copy)
        p1.props.clicked()
        p1.sizeMotor:setGoal({
            x = src.Spring.new(85, {
                frequency = 4,
                dampingRatio = 1
            }),
            y = src.Spring.new(70, {
                frequency = 4,
                dampingRatio = 1
            })
        })
        AudioManager:playAudio(GameSound.UI_CLICK)
        task.delay(0.1, function() -- line: 41
            -- upvalues: p1 (copy), src (copy)
            p1.sizeMotor:setGoal({
                x = src.Spring.new(65, {
                    frequency = 4,
                    dampingRatio = 1
                }),
                y = src.Spring.new(50, {
                    frequency = 4,
                    dampingRatio = 1
                })
            })
        end)
    end
end

function EngineerCameraSwitch.render(p3) -- line: 55
    -- upvalues: src2 (copy), Theme (copy)
    local t1 = {
        BorderSizePixel = 0,
        AnchorPoint = p3.props.anchorPoint,
        Position = p3.props.position,
        Size = p3.size:map(function(p4) -- line: 59
            return UDim2.fromOffset(p4.x, p4.y)
        end),
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local t2 = {
        src2.createElement("UICorner", {
            CornerRadius = UDim.new(0, 8)
        })
    }
    local v3 = #t2
    local t3 = {
        AnchorPoint = Vector2.new(0.5, 0.5)
    }

    t3.Position = UDim2.fromScale(0.5, 0.5) + p3.props.iconShift
    t3.Size = UDim2.fromScale(0.6, 0.6)
    t3.BackgroundTransparency = 1
    t3.Image = p3.props.imageId
    t3.ImageColor3 = Color3.fromRGB(255, 255, 255)
    t3.ScaleType = "Fit"
    t3[src2.Event.MouseButton1Click] = p3.activatedFunc
    t2[v3 + 1] = src2.createElement("ImageButton", t3)

    local v4 = #p3.props.inputDisplay > 0

    if v4 then
        local t4 = {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.new(0.4, 0, 0.4, 0)
        }

        t4.Position = UDim2.fromScale(0.5, 0.5) + p3.props.textShift
        t4.BackgroundTransparency = 1
        t4.Text = "(" .. p3.props.inputDisplay .. ")"
        t4.TextScaled = true
        t4.Font = "SourceSansBold"
        t4.TextColor3 = Theme.textPrimary
        v4 = src2.createElement("TextLabel", t4)
    end

    if v4 then
        t2[v3 + 2] = v4
    end

    return src2.createElement("Frame", t1, t2)
end

function EngineerCameraSwitch.didMount(p5) -- line: 105
    -- upvalues: ContextActionService (copy), HttpService (copy)
    local v5 = HttpService:GenerateGUID(false)

    ContextActionService:BindAction("switch-camera-" .. v5, function(_, p7, _) -- line: 107
        -- upvalues: p5 (copy)
        if p7 == Enum.UserInputState.End then
            p5.activatedFunc()
        end
    end, false, unpack(p5.props.inputTypes))
    p5.maid:GiveTask(function() -- line: 112
        -- upvalues: v5 (copy), ContextActionService (copy)
        ContextActionService:UnbindAction("switch-camera-" .. v5)
    end)
end

function EngineerCameraSwitch.willUnmount(p9) -- line: 116
    p9.maid:DoCleaning()
end

return {
    EngineerCameraSwitch = EngineerCameraSwitch
}
