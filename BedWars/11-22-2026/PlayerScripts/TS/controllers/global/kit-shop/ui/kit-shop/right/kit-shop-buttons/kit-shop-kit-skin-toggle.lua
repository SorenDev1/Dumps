-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Checkbox = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Checkbox
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local UserInputService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").UserInputService
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default

local function v1(p1, p2) -- line: 9
    -- upvalues: Checkbox (copy), src (copy), UserInputService (copy), ClientStore (copy), default (copy)
    local _ = p2.useState

    return src.createElement(Checkbox, {
        AspectRatio = 4.85,
        Selectable = false,
        Text = "<b>USE KIT SKIN" .. (UserInputService.GamepadEnabled and " (X)" or "") .. "</b>",
        Value = p1.UseKitSkin,
        SetValue = function(p3) -- SetValue | line: 14
            -- upvalues: ClientStore (copy), default (copy)
            default.Client:Get("BedwarsSetUseKitSkin"):CallServerAsync({
                useKitSkin = p3
            }):andThen(function() -- line: 18
            end):catch(function(p4) -- line: 19
                warn(p4)
            end)
            ClientStore:dispatch({
                type = "SetUseKitSkin",
                useKitSkin = p3
            })
        end,
        Size = p1.Size,
        LayoutOrder = p1.LayoutOrder
    })
end

return {
    KitShopKitSkinToggle = src2.new(src)(v1)
}
