-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local TNT_WARS_IMAGE_ID = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "tnt-wars", "tnt-wars-constants").TNT_WARS_IMAGE_ID
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local TNTWarsBlockCounter = src.Component:extend("TNTWarsBlockCounter")

function TNTWarsBlockCounter.init(p1) -- line: 11
    -- upvalues: src (copy)
    p1.avatarRef = src.createRef()
    p1.counterRef = src.createRef()
    p1.blockCount = 0
end

function TNTWarsBlockCounter.render(p2) -- line: 16
    -- upvalues: src (copy), TNT_WARS_IMAGE_ID (copy), Theme (copy)
    return src.createFragment({
        BlockDestroyedCounter = src.createElement("Frame", {
            BackgroundTransparency = 0.2,
            Size = UDim2.fromScale(0.225, 0.1),
            Position = UDim2.fromScale(0.5, -0.1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Theme.Gray
        }, {
            src.createElement("UIStroke", {
                Thickness = 3,
                Color = Color3.fromRGB(255, 255, 255)
            }),
            src.createElement("UICorner"),
            BlockImage = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Image = TNT_WARS_IMAGE_ID.GRASS_BLOCK,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(-0.1, 0.5),
                SizeConstraint = Enum.SizeConstraint.RelativeXX,
                Size = UDim2.fromScale(0.3, 0.3)
            }),
            CounterText = src.createElement("TextLabel", {
                [src.Ref] = p2.counterRef,
                Text = "X" .. tostring(p2.blockCount) .. " DESTROYED",
                Font = Enum.Font.Arcade,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0.5, 0.5),
                TextScaled = true,
                BackgroundTransparency = 1,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextStrokeTransparency = 0,
                TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            }, {
                src.createElement("UIPadding", {
                    PaddingLeft = UDim.new(0, 5)
                })
            }),
            AvatarImage = src.createElement("ImageLabel", {
                [src.Ref] = p2.avatarRef,
                BackgroundTransparency = 0,
                BackgroundColor3 = Theme.Gray,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(1.125, 0.5),
                SizeConstraint = Enum.SizeConstraint.RelativeXX,
                Size = UDim2.fromScale(0.25, 0.25)
            }, {
                src.createElement("UIStroke", {
                    Thickness = 3,
                    Color = Color3.fromRGB(255, 255, 255)
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 30)
                })
            })
        })
    })
end

function TNTWarsBlockCounter.didMount(p3) -- line: 77
    p3:setAvatar()
    p3:handleBlockUpdates()
end

function TNTWarsBlockCounter.setAvatar(p4) -- line: 81
    -- upvalues: Players (copy)
    local v1 = p4.avatarRef:getValue()

    if not v1 then
        return nil
    end

    v1.Image = Players:GetUserThumbnailAsync(Players.LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size352x352)
end

function TNTWarsBlockCounter.handleBlockUpdates(p5) -- line: 89
    -- upvalues: default (copy)
    local v2 = p5.counterRef:getValue()

    if not v2 then
        return nil
    end

    default.Client:WaitFor("BlocksBrokenByExplosion"):expect():Connect(function(p6) -- line: 94
        -- upvalues: p5 (copy), v2 (copy)
        p5.blockCount += p6.amount
        v2.Text = "X" .. tostring(p5.blockCount) .. " DESTROYED"
    end)
end

return {
    TNTWarsBlockCounter = TNTWarsBlockCounter
}
