-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService

local function v1(p1, p2) -- line: 9
    -- upvalues: ColorUtil (copy), KnitClient (copy), Maid (copy), src (copy), TweenService (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()

    useEffect(function() -- line: 13
        -- upvalues: v2 (copy), KnitClient (copy), Maid (copy), src (copy), TweenService (copy)
        local v3 = v2:getValue()

        if not v3 then
            return nil
        end

        local v4 = Maid.new()

        TweenService:Create(v3, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), {
            StudsOffsetWorldSpace = Vector3.new(0, 3, 0)
        }):Play()
        TweenService:Create(v3, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), {
            Size = UDim2.fromScale(1.5, 1.5)
        }):Play()

        local v5 = TweenService:Create(v3, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), {
            StudsOffsetWorldSpace = Vector3.new(0, 2.5, 0)
        })
        local v6 = TweenService:Create(v3, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), {
            Size = UDim2.fromScale(0, 0)
        })

        task.delay(3, function() -- line: 34
            -- upvalues: v4 (copy), v5 (copy), v6 (copy), KnitClient (copy), src (copy)
            local rpsTree = KnitClient.Controllers.RockPaperScissorsHandlerController.rpsTree

            if not rpsTree then
                return
            end

            v5:Play()
            v6:Play()
            v4:GiveTask(v6.Completed:Connect(function() -- line: 39
                -- upvalues: rpsTree (copy), src (copy)
                src.unmount(rpsTree)
            end))
        end)

        return function() -- line: 44
            -- upvalues: v4 (copy)
            v4:DoCleaning()
        end
    end, {})

    return src.createFragment({
        RockPaperScissorsEmoteGui = src.createElement("BillboardGui", {
            Size = UDim2.fromScale(0, 0),
            StudsOffsetWorldSpace = Vector3.new(0, 2.5, 0),
            Adornee = p1.Character.Head,
            [src.Ref] = v2
        }, {
            RockPaperScissorsEmoteResult = src.createElement("Frame", {
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.1, 0)
                }),
                Result = src.createElement("ImageLabel", {
                    ScaleType = "Fit",
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(0.7, 0.7),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Image = p1.ResultImage,
                    ImageColor3 = Color3.fromRGB(51, 51, 51)
                })
            })
        })
    })
end

return {
    RPSResult = src2.new(src)(v1)
}
