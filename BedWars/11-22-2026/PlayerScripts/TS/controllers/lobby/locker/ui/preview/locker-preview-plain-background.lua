-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")

local function v1(p1) -- line: 6
    -- upvalues: src (copy)
    return src.createElement("ScreenGui", {
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        ClipToDeviceSafeArea = false,
        DisplayOrder = 101
    }, {
        CloseHitbox = src.createElement("TextButton", {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = "",
            AutoButtonColor = false,
            Active = true,
            Selectable = false,
            [src.Event.MouseButton1Click] = function() -- line: 21
                -- upvalues: p1 (copy)
                local OnClose = p1.OnClose

                if OnClose ~= nil then
                    OnClose = OnClose()
                end

                return OnClose
            end
        })
    })
end

local v2 = src2.new(src)(v1)

return {
    LockerPreviewPlainBackground = src3.connect(function() -- line: 32
        return {}
    end)(v2)
}
