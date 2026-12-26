-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, Empty, TextInputComponent, UIUtil = out.ButtonComponent, out.Empty, out.TextInputComponent, out.UIUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local UserInputService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").UserInputService
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 13
    -- upvalues: RuntimeLib (copy), ButtonComponent (copy), Empty (copy), TextInputComponent (copy), UIUtil (copy), KnitClient (copy), src (copy), UserInputService (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = ""
    local v3, v4 = useState(false)
    local v5, v6 = useState(false)
    local v7, v8 = useState("")
    local v9, v10 = useState("")

    useState("")

    local v11 = src.createRef()

    useEffect(function() -- line: 23
        -- upvalues: v11 (copy), UIUtil (copy), UserInputService (copy)
        if UserInputService.GamepadEnabled then
            UIUtil:selectGui(v11:getValue())
        end
    end, {})

    local t1 = {
        AutomaticSize = "Y",
        Size = UDim2.new(1, 0, 0, 0)
    }
    local LayoutOrder = p1.LayoutOrder

    t1.LayoutOrder = if LayoutOrder == nil then 1 else LayoutOrder

    local FrameProps = p1.FrameProps

    if FrameProps then
        for v12, v13 in FrameProps do
            t1[v12] = v13
        end
    end

    return src.createFragment({
        CodeInputsSection = src.createElement("Frame", t1, {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                HorizontalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 0)
            }),
            JoinCodeContainer = src.createElement("Frame", {
                BackgroundTransparency = 1,
                ZIndex = 2,
                LayoutOrder = 1,
                Size = UDim2.new(0.5, -1, 1, 0)
            }, {
                src.createElement("UIPadding", {
                    PaddingLeft = UDim.new(0.05, 0),
                    PaddingRight = UDim.new(0.05, 0),
                    PaddingTop = UDim.new(0, 12),
                    PaddingBottom = UDim.new(0, 12)
                }),
                src.createElement(Empty, {
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.fromScale(0, 0.64),
                    Size = UDim2.fromOffset(136, 32)
                }, {
                    src.createElement("TextLabel", {
                        BackgroundTransparency = 1,
                        Text = "<b>ENTER JOIN CODE</b>",
                        RichText = true,
                        TextTransparency = 0.1,
                        TextSize = 12,
                        Size = UDim2.new(1, 0, 0, 14),
                        Position = UDim2.new(0, 0, 0, -14),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextColor3 = Color3.new(1, 1, 1),
                        Font = Enum.Font.Roboto
                    }),
                    src.createElement(TextInputComponent, {
                        MaxCharacters = 4,
                        TextBox = {
                            PlaceholderText = "EZGG",
                            ClearTextOnFocus = false,
                            Position = UDim2.fromScale(0, 0.11),
                            Size = UDim2.fromScale(1, 0.9)
                        },
                        OnFocusLost = function(p3) -- OnFocusLost | line: 88
                            -- upvalues: v2 (ref)
                            v2 = p3

                            return v2
                        end
                    })
                }),
                src.createElement(ButtonComponent, {
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.fromScale(1, 0.64),
                    Size = UDim2.fromOffset(115, 32),
                    Text = v5 and "JOINING MATCH..." or "JOIN MATCH",
                    BackgroundColor3 = Color3.fromRGB(100, 103, 167),
                    OnClick = function() -- OnClick | line: 101
                        -- upvalues: p1 (copy), v2 (ref), v5 (copy), v6 (copy), RuntimeLib (copy)
                        if v5 then
                            return nil
                        end

                        v6(true)
                        p1.OnJoinMatch(v2)
                        RuntimeLib.Promise.delay(5):andThen(function() -- line: 108
                            -- upvalues: v6 (copy)
                            return v6(false)
                        end)
                    end,
                    Selectable = true,
                    CornerRadius = UDim.new(0, 3),
                    [src.Ref] = v11
                })
            }),
            MapSaveCodeContainer = src.createElement("Frame", {
                BackgroundTransparency = 1,
                LayoutOrder = 3,
                Size = UDim2.new(0.5, -1, 1, 0)
            }, {
                src.createElement("UIPadding", {
                    PaddingLeft = UDim.new(0.05, 0),
                    PaddingRight = UDim.new(0.05, 0),
                    PaddingTop = UDim.new(0, 12),
                    PaddingBottom = UDim.new(0, 12)
                }),
                src.createElement(Empty, {
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.fromScale(0, 0.64),
                    Size = UDim2.fromOffset(136, 32)
                }, {
                    src.createElement("TextLabel", {
                        BackgroundTransparency = 1,
                        Text = "<b>MAP CODE</b>",
                        RichText = true,
                        TextTransparency = 0.1,
                        TextSize = 12,
                        Size = UDim2.new(1, 0, 0, 14),
                        Position = UDim2.new(0, 0, 0, -14),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextColor3 = Color3.new(1, 1, 1),
                        Font = Enum.Font.Roboto
                    }),
                    src.createElement(TextInputComponent, {
                        MaxCharacters = 18,
                        TextBox = {
                            PlaceholderText = "1234-ABCD-5678",
                            ClearTextOnFocus = false,
                            Position = UDim2.fromScale(0, 0.11),
                            Size = UDim2.fromScale(1, 0.9)
                        },
                        OnFocusLost = function(p4) -- OnFocusLost | line: 153
                            -- upvalues: v8 (copy)
                            return v8(p4)
                        end
                    })
                }),
                src.createElement(ButtonComponent, {
                    Selectable = true,
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.fromScale(1, 0.64),
                    Size = UDim2.fromOffset(115, 32),
                    Text = v3 and "LOADING MAP..." or "LOAD MAP",
                    BackgroundColor3 = Color3.fromRGB(100, 103, 167),
                    OnClick = function() -- OnClick | line: 165
                        -- upvalues: p1 (copy), v3 (copy), v4 (copy), v7 (copy), v10 (copy), KnitClient (copy)
                        if v3 then
                            return nil
                        end

                        if #v7 < 12 then
                            v10("INVALID MAP CODE")
                            v4(false)

                            return nil
                        end

                        v4(true)
                        KnitClient.Controllers.CustomMatchController:getMapDisplayInfo(v7):andThen(function(p5) -- line: 177
                            -- upvalues: p1 (copy), v4 (copy), v10 (copy)
                            v10("")

                            if if p5 == nil then p5 else p5.success then
                                p1.OnCreateMatch(p5.data.queueType, p5.data.code, {
                                    isPublishedMap = true,
                                    mapName = p5.data.name,
                                    mapThumbnail = p5.data.image
                                }):andThen(function(_) -- line: 189
                                    -- upvalues: v4 (copy)
                                    v4(false)
                                end)
                            else
                                v4(false)

                                local v19 = if p5 == nil then p5 else p5.errorMessage

                                if v19 == nil then
                                    v19 = "Could not load that map. Please try again."
                                end

                                v10(v19)
                            end
                        end)
                    end,
                    CornerRadius = UDim.new(0, 3)
                }),
                src.createElement("TextLabel", {
                    AutomaticSize = "X",
                    TextXAlignment = "Right",
                    TextScaled = true,
                    RichText = true,
                    TextTransparency = 0.1,
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, 0, 0.5, 32),
                    Size = UDim2.new(0, 0, 0, 10),
                    Text = if v9 == "" then "" else "<b>" .. v9 .. "</b>",
                    TextColor3 = Theme.mcRed
                })
            })
        })
    })
end

return {
    CustomMatchesCodeInputs = src2.new(src)(v1)
}
