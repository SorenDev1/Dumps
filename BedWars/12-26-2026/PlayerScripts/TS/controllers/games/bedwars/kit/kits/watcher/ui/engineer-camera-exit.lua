-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local ContextActionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ContextActionService
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local EngineerCameraExit = src2.Component:extend("EngineerCameraExit")

function EngineerCameraExit.init(p1, _) -- line: 15
    -- upvalues: AudioManager (copy), src (copy), Maid (copy), src2 (copy), GameSound (copy)
    p1.maid = Maid.new()
    p1.sizeMotor = src.GroupMotor.new({
        x = 120,
        y = 50
    })

    local v1, v2 = src2.createBinding({
        x = 120,
        y = 50
    })

    p1.size = v1
    p1.setSize = v2
    p1.sizeMotor:onStep(p1.setSize)

    p1.activatedFunc = function() -- line: 26
        -- upvalues: p1 (copy), AudioManager (copy), src (copy), GameSound (copy)
        p1.props.activated()
        p1.sizeMotor:setGoal({
            x = src.Spring.new(140, {
                frequency = 4,
                dampingRatio = 1
            }),
            y = src.Spring.new(70, {
                frequency = 4,
                dampingRatio = 1
            })
        })
        AudioManager:playAudio(GameSound.UI_CLICK)
        task.delay(0.1, function() -- line: 39
            -- upvalues: p1 (copy), src (copy)
            p1.sizeMotor:setGoal({
                x = src.Spring.new(120, {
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

function EngineerCameraExit.render(p3) -- line: 53
    -- upvalues: src2 (copy), Theme (copy)
    return src2.createElement("Frame", {
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = p3.size:map(function(p4) -- line: 57
            return UDim2.fromOffset(p4.x, p4.y)
        end),
        BackgroundColor3 = Theme.backgroundPrimary
    }, {
        src2.createElement("UICorner", {
            CornerRadius = UDim.new(0, 8)
        }),
        src2.createElement("TextButton", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.new(1, 0, 0.4, 0),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundTransparency = 1,
            Text = "<font color=\"rgb(255, 255, 255)\">Exit</font> (" .. p3.props.inputDisplay .. ")",
            RichText = true,
            TextScaled = true,
            Font = "SourceSansBold",
            TextColor3 = Theme.textPrimary,
            [src2.Event.MouseButton1Click] = p3.activatedFunc
        })
    })
end

function EngineerCameraExit.didMount(p5) -- line: 80
    -- upvalues: ContextActionService (copy)
    ContextActionService:BindAction("engineer-camera-exit", function(_, p7, _) -- line: 81
        -- upvalues: p5 (copy)
        if p7 == Enum.UserInputState.End then
            p5.activatedFunc()
        end
    end, false, unpack(p5.props.inputTypes))
    p5.maid:GiveTask(function() -- line: 86
        -- upvalues: ContextActionService (copy)
        ContextActionService:UnbindAction("engineer-camera-exit")
    end)
end

function EngineerCameraExit.willUnmount(p9) -- line: 90
    p9.maid:DoCleaning()
end

return {
    EngineerCameraExit = EngineerCameraExit
}
