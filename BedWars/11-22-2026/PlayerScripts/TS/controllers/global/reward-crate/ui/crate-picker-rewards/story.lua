-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, Empty, Padding = out.ButtonComponent, out.Empty, out.Padding
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local CrateMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-meta").CrateMeta
local CrateType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-type").CrateType
local CratePickerRewards = RuntimeLib.import(script, script.Parent, "crate-picker-rewards").CratePickerRewards
local v2 = v1.values(CrateType)

local function v3(_, p2) -- line: 14
    -- upvalues: ButtonComponent (copy), Empty (copy), Padding (copy), src (copy), CrateMeta (copy), CratePickerRewards (copy), v2 (copy)
    local v4, v5 = p2.useState(0)
    local v6 = v2[v4 + 1]

    return src.createElement("Frame", {
        BorderSizePixel = 0,
        Size = UDim2.fromOffset(315, 230),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Color3.fromRGB(39, 39, 39)
    }, {
        src.createElement(Padding, {
            Padding = {
                Horizontal = 12,
                Vertical = 12
            }
        }),
        src.createElement(ButtonComponent, {
            Size = UDim2.new(1, 0, 0, 32),
            Text = CrateMeta[v6].displayName .. " >",
            OnClick = function() -- OnClick | line: 34
                -- upvalues: v4 (copy), v5 (copy), v2 (copy)
                return v5((v4 + 1) % #v2)
            end
        }),
        src.createElement(Empty, {
            Position = UDim2.fromOffset(0, 44),
            Size = UDim2.new(1, 0, 1, -44)
        }, {
            src.createElement(CratePickerRewards, {
                crateType = v6,
                Size = UDim2.fromScale(1, 1)
            })
        })
    })
end

local v8 = src2.new(src)(v3)

return function(p3) -- line: 50
    -- upvalues: src (copy), v8 (copy)
    local v9 = src.mount(src.createElement(v8), p3)

    return function() -- line: 52
        -- upvalues: v9 (copy), src (copy)
        return src.unmount(v9)
    end
end
