-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, Empty = out.ButtonComponent, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ImageInput = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "image-input").ImageInput
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 12
    -- upvalues: Flamework (copy), ButtonComponent (copy), Empty (copy), KnitClient (copy), src (copy), ImageInput (copy), Theme (copy)
    local useState = p2.useState
    local CurrentEmblem = p1.CurrentEmblem

    if CurrentEmblem == nil then
        CurrentEmblem = ""
    end

    local v2, v3 = useState(CurrentEmblem)
    local v4, v5 = useState(false)

    local function v6() -- line: 20
        -- upvalues: p1 (copy), v2 (copy), v5 (copy), Flamework (copy), KnitClient (copy)
        v5(true)
        KnitClient.Controllers.ClanController:updateClanEmblem(v2, p1.ClanId):andThen(function(p3) -- line: 23
            -- upvalues: v5 (copy), Flamework (copy)
            v5(false)

            if if p3 == nil then p3 else p3.success then
                return
            end

            local v7 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController")
            local v8 = if p3 == nil then p3 else p3.errorMessage

            if v8 == nil then
                v8 = "Failed to update the clan emblem"
            end

            v7:sendErrorNotification({
                message = v8
            })
        end)
    end

    local createFragment = src.createFragment
    local t2 = {}
    local createElement = src.createElement
    local t3 = {
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 60)
    }
    local v9 = src.createElement("UIListLayout", {
        FillDirection = "Horizontal",
        HorizontalAlignment = "Left",
        VerticalAlignment = "Center",
        SortOrder = "LayoutOrder",
        Padding = UDim.new(0, 0)
    })
    local v10 = src.createElement(ImageInput, {
        InputBoxLabel = "Clan Emblem",
        StartingValue = v2,
        OnInput = function(p4) -- OnInput | line: 62
            -- upvalues: v3 (copy)
            v3(p4)
        end,
        ContainerProps = {
            LayoutOrder = 1,
            Size = UDim2.new(0.5, 0, 1, 0)
        }
    })
    local createElement3 = src.createElement
    local t5 = {
        Text = "<b>Update Emblem</b>",
        Selectable = false,
        LayoutOrder = 3,
        Size = UDim2.new(0.2, 0, 0, 30),
        BackgroundColor3 = Theme.backgroundSuccess
    }

    if v4 then
        v6 = function() -- line: 75
        end
    end

    t5.OnClick = v6
    t5.Loading = v4
    t2.EmblemUploadContainer = createElement(Empty, t3, {
        v9,
        v10,
        createElement3(ButtonComponent, t5)
    })

    return createFragment(t2)
end

return {
    ClanManagementEmblemUpload = src2.new(src)(v1)
}
