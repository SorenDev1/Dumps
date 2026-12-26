-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient

local function v1(p1, p2) -- line: 10
    -- upvalues: RuntimeLib (copy), Maid (copy), src (copy), images (copy), ItemType (copy), Workspace (copy), KnitClient (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState("")
    local v4, v5 = useState(0)
    local v6, v7 = useState(nil)

    useEffect(function() -- line: 16
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), v7 (copy), RuntimeLib (copy), Maid (copy), images (copy), ItemType (copy), Workspace (copy), KnitClient (copy)
        v3(if p1.claimPresent == ItemType.GREEN_PRESENT then images.items.green_present_render elseif p1.claimPresent == ItemType.RED_PRESENT then images.items.red_present_render else images.items.silver_present_render)

        local v9 = Maid.new()
        local v10 = Maid.new()

        v9:GiveTask(p1.chimneyBlock:GetAttributeChangedSignal("NextActivation"):Connect(function() -- line: 20
            -- upvalues: v10 (copy), p1 (copy), v5 (copy), RuntimeLib (copy), Workspace (copy)
            local NextActivation = p1.chimneyBlock:GetAttribute("NextActivation")

            v10:DoCleaning()

            local v11 = RuntimeLib.Promise.new(function(p3) -- line: 23
                -- upvalues: NextActivation (copy), v5 (copy), Workspace (copy)
                while true do
                    local v12 = NextActivation

                    if NextActivation ~= 0 and NextActivation == NextActivation then
                        v12 = NextActivation and Workspace:GetServerTimeNow() < NextActivation
                    end

                    if v12 ~= 0 and v12 == v12 and v12 then
                        v5((math.floor(NextActivation - Workspace:GetServerTimeNow())))
                        task.wait(1)
                        continue
                    end

                    break
                end

                p3()
            end)

            v10:GiveTask(function() -- line: 37
                -- upvalues: v11 (copy)
                return v11:cancel()
            end)
        end))
        v9:GiveTask(p1.chimneyBlock:GetAttributeChangedSignal("ClaimPlayerTeamId"):Connect(function() -- line: 41
            -- upvalues: p1 (copy), v7 (copy), KnitClient (copy)
            local ClaimPlayerTeamId = p1.chimneyBlock:GetAttribute("ClaimPlayerTeamId")

            if ClaimPlayerTeamId ~= "" and ClaimPlayerTeamId then
                local v14 = KnitClient.Controllers.TeamController:getTeamById(ClaimPlayerTeamId)

                if v14 then
                    v7(v14.color)
                end
            end
        end))

        return function() -- line: 50
            -- upvalues: v9 (copy)
            return v9:DoCleaning()
        end
    end, {})

    local t1 = {
        ZIndex = 0,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(0, 0.625),
        Size = UDim2.fromScale(1.25, 1.25),
        SizeConstraint = Enum.SizeConstraint.RelativeYY,
        BackgroundColor3 = Color3.fromRGB(61, 61, 61),
        BackgroundTransparency = p1.isLocalSantaPlayer and 0.5 or 0.7,
        BorderSizePixel = v6 and 4 or 0,
        BorderColor3 = v6 or Color3.fromRGB(255, 255, 255)
    }
    local t3 = {
        src.createElement("UIListLayout", {
            HorizontalFlex = "SpaceEvenly",
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ZIndex = 10,
            LayoutOrder = 0,
            Size = if v4 > 0 then UDim2.fromScale(0.5, 0.5) else UDim2.fromScale(0.8, 0.8),
            Image = v2,
            ImageTransparency = p1.isLocalSantaPlayer and 0.2 or 0.5,
            AnchorPoint = Vector2.new(0.5, 0.5)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    }
    local v16 = #t3
    local v17 = v4 > 0 and src.createElement("TextLabel", {
        TextScaled = true,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Text = tostring(v4) .. "s",
        TextColor3 = Color3.fromRGB(255, 255, 255),
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        Size = UDim2.fromScale(0.5, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center
    })

    if v17 then
        t3[v16 + 1] = v17
    end

    return src.createElement("Frame", t1, t3)
end

return {
    ChimneyBillboardUi = src2.new(src)(v1)
}
