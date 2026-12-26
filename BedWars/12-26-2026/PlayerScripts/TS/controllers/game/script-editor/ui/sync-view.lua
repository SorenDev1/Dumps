-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, CircularSpinner = out.Button, out.CircularSpinner
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local v1 = RuntimeLib.import(script, script.Parent, "script-editor-ui-scale")
local scaleScriptEditorText, scaleScriptEditorUi = v1.scaleScriptEditorText, v1.scaleScriptEditorUi

local function v2(p1, p2) -- line: 15
    -- upvalues: Button (copy), CircularSpinner (copy), KnitClient (copy), src (copy), BedwarsImageId (copy), scaleScriptEditorText (copy), scaleScriptEditorUi (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(if p1.syncToken == nil or p1.syncToken == "" then nil else p1.syncToken)
    local v5, v6 = useState(KnitClient.Controllers.ScriptSyncController:isSyncTokenRequestPending())
    local v7, v8 = useState(false)

    local function v9(p3) -- line: 24
        -- upvalues: p1 (copy), scaleScriptEditorUi (copy)
        return scaleScriptEditorUi(p3, p1.fontSizeScale)
    end

    useEffect(function() -- line: 27
        -- upvalues: p1 (copy), v4 (copy), v6 (copy)
        v4(if p1.syncToken == nil or p1.syncToken == "" then nil else p1.syncToken)
        v6(false)
    end, { p1.syncToken })
    useEffect(function() -- line: 31
        -- upvalues: v4 (copy), v6 (copy), v8 (copy), KnitClient (copy)
        local connection = KnitClient.Controllers.ScriptSyncController.syncTokenGenerated:Connect(function(p4) -- line: 32
            -- upvalues: v4 (copy), v6 (copy)
            v4(p4)
            v6(false)
        end)
        local connection2 = KnitClient.Controllers.ScriptSyncController.syncTokenRequestFailed:Connect(function() -- line: 36
            -- upvalues: v6 (copy)
            v6(false)
        end)
        local connection3 = KnitClient.Controllers.ScriptSyncController.syncTokenCleared:Connect(function() -- line: 39
            -- upvalues: v4 (copy), v6 (copy), v8 (copy)
            v4(nil)
            v6(false)
            v8(false)
        end)

        return function() -- line: 44
            -- upvalues: connection (copy), connection2 (copy), connection3 (copy)
            connection:Disconnect()
            connection2:Disconnect()
            connection3:Disconnect()
        end
    end, {})

    local t1 = {
        ScrollBarImageTransparency = 0.35,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        CanvasSize = UDim2.fromOffset(0, v9(478)),
        AutomaticCanvasSize = Enum.AutomaticSize.None,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ScrollBarThickness = scaleScriptEditorUi(6, p1.fontSizeScale),
        BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    }
    local t2 = {}
    local v10 = #t2
    local t3 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(scaleScriptEditorUi(32, p1.fontSizeScale), v9(28)),
        Size = UDim2.new(1, -scaleScriptEditorUi(64, p1.fontSizeScale), 0, v9(430))
    }
    local t4 = {
        src.createElement("UISizeConstraint", {
            MaxSize = Vector2.new(scaleScriptEditorUi(820, p1.fontSizeScale), v9(430))
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            Text = "Code Sync",
            Size = UDim2.new(1, 0, 0, v9(34)),
            TextColor3 = Color3.fromRGB(240, 240, 240),
            TextSize = scaleScriptEditorText(26, p1.fontSizeScale),
            Font = Enum.Font.Arial,
            TextXAlignment = Enum.TextXAlignment.Left
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            Text = "Use the BedWars Scripting Toolkit extension for VS Code to edit scripts locally and sync them into this match.",
            TextWrapped = true,
            Position = UDim2.fromOffset(0, v9(44)),
            Size = UDim2.new(1, 0, 0, v9(58)),
            TextColor3 = Color3.fromRGB(190, 190, 190),
            TextSize = scaleScriptEditorText(15, p1.fontSizeScale),
            Font = Enum.Font.Arial,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            Text = "SYNC TOKEN",
            Position = UDim2.fromOffset(0, v9(122)),
            Size = UDim2.new(1, 0, 0, v9(20)),
            TextColor3 = Color3.fromRGB(205, 205, 205),
            TextSize = scaleScriptEditorText(12, p1.fontSizeScale),
            Font = Enum.Font.ArialBold,
            TextXAlignment = Enum.TextXAlignment.Left
        })
    }
    local v11 = #t4
    local v12

    if v3 ~= nil then
        v12 = false
    else
        v12 = not v5
        v12 = v12 and src.createElement(Button, {
            Text = "GENERATE SYNC TOKEN",
            Position = UDim2.fromOffset(0, v9(150)),
            Size = UDim2.fromOffset(scaleScriptEditorUi(190, p1.fontSizeScale), v9(34)),
            BackgroundColor3 = Color3.fromRGB(14, 99, 156),
            TextLabel = {
                TextSize = scaleScriptEditorText(12, p1.fontSizeScale)
            },
            OnClick = function() -- OnClick | line: 113
                -- upvalues: v6 (copy), KnitClient (copy)
                local ScriptSyncController = KnitClient.Controllers.ScriptSyncController

                v6(ScriptSyncController:sendSyncEnableRequest() or ScriptSyncController:isSyncTokenRequestPending())
            end
        })
    end

    if v12 then
        t4[v11 + 1] = v12
    end

    local v14 = #t4
    local v15 = v3 == nil and v5 and src.createElement("Frame", {
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(0, v9(150)),
        Size = UDim2.fromOffset(scaleScriptEditorUi(190, p1.fontSizeScale), v9(34)),
        BackgroundColor3 = Color3.fromRGB(45, 45, 48)
    }, {
        src.createElement(CircularSpinner, {
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromOffset(scaleScriptEditorUi(22, p1.fontSizeScale), v9(22))
        })
    })

    if v15 then
        t4[v14 + 1] = v15
    end

    local v16 = #t4
    local v17 = v3 ~= nil and src.createElement("Frame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(0, v9(150)),
        Size = UDim2.new(1, 0, 0, v9(36))
    }, {
        src.createElement("TextBox", {
            BorderSizePixel = 0,
            ClearTextOnFocus = false,
            TextEditable = false,
            Size = UDim2.new(1, -scaleScriptEditorUi(44, p1.fontSizeScale), 1, 0),
            BackgroundColor3 = Color3.fromRGB(45, 45, 48),
            Text = if v7 then v3 else "Token hidden - click the eye to reveal",
            TextColor3 = if v7 then Color3.fromRGB(235, 235, 235) else Color3.fromRGB(150, 150, 150),
            TextSize = scaleScriptEditorText(13, p1.fontSizeScale),
            Font = Enum.Font.RobotoMono,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd
        }, {
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0, v9(10)),
                PaddingRight = UDim.new(0, v9(10))
            })
        }),
        src.createElement("ImageButton", {
            Position = UDim2.new(1, -scaleScriptEditorUi(36, p1.fontSizeScale), 0, 0),
            Size = UDim2.fromOffset(scaleScriptEditorUi(36, p1.fontSizeScale), v9(36)),
            BackgroundColor3 = Color3.fromRGB(45, 45, 48),
            BorderSizePixel = 0,
            Image = BedwarsImageId.EYE_ICON_1,
            ImageColor3 = Color3.fromRGB(220, 220, 220),
            ScaleType = Enum.ScaleType.Fit,
            [src.Event.MouseButton1Click] = function() -- line: 171
                -- upvalues: v7 (copy), v8 (copy)
                return v8(not v7)
            end
        }, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, v9(8)),
                PaddingBottom = UDim.new(0, v9(8)),
                PaddingLeft = UDim.new(0, v9(8)),
                PaddingRight = UDim.new(0, v9(8))
            })
        })
    })

    if v17 then
        t4[v16 + 1] = v17
    end

    local v19 = #t4

    t4[v19 + 1] = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        Text = "Paste this token into the Code Sync panel in VS Code to begin syncing.",
        TextWrapped = true,
        Position = UDim2.fromOffset(0, v9(204)),
        Size = UDim2.new(1, 0, 0, v9(42)),
        TextColor3 = Color3.fromRGB(190, 190, 190),
        TextSize = scaleScriptEditorText(14, p1.fontSizeScale),
        Font = Enum.Font.Arial,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top
    })
    t4[v19 + 2] = src.createElement("Frame", {
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(0, v9(270)),
        Size = UDim2.new(1, 0, 0, v9(82)),
        BackgroundColor3 = Color3.fromRGB(40, 36, 30)
    }, {
        src.createElement("Frame", {
            BorderSizePixel = 0,
            Size = UDim2.fromOffset(scaleScriptEditorUi(3, p1.fontSizeScale), v9(82)),
            BackgroundColor3 = Color3.fromRGB(204, 167, 0)
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            Text = "KEEP YOUR TOKEN PRIVATE",
            Position = UDim2.fromOffset(scaleScriptEditorUi(16, p1.fontSizeScale), v9(10)),
            Size = UDim2.new(1, -scaleScriptEditorUi(30, p1.fontSizeScale), 0, v9(18)),
            TextColor3 = Color3.fromRGB(235, 205, 95),
            TextSize = scaleScriptEditorText(12, p1.fontSizeScale),
            Font = Enum.Font.ArialBold,
            TextXAlignment = Enum.TextXAlignment.Left
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            Text = "Anyone with this token can sync scripts into your editor. The token expires when the session ends.",
            TextWrapped = true,
            Position = UDim2.fromOffset(scaleScriptEditorUi(16, p1.fontSizeScale), v9(32)),
            Size = UDim2.new(1, -scaleScriptEditorUi(30, p1.fontSizeScale), 0, v9(40)),
            TextColor3 = Color3.fromRGB(190, 190, 190),
            TextSize = scaleScriptEditorText(13, p1.fontSizeScale),
            Font = Enum.Font.Arial,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top
        })
    })
    t2[v10 + 1] = src.createElement("Frame", t3, t4)

    return src.createElement("ScrollingFrame", t1, t2)
end

return {
    SyncView = src2.new(src)(v2)
}
