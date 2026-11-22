-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1) -- line: 5
    if p1.direction == "up" then
        return 180
    end

    if p1.direction == "left" then
        return 90
    end

    if p1.direction == "right" or p1.direction ~= "down" and p1.expanded == false then
        return -90
    end

    return 0
end

return {
    ScriptEditorDisclosureIcon = function(p2) -- line: 20
        -- upvalues: src (copy), BedwarsImageId (copy)
        local t1 = {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = p2.position or UDim2.fromScale(0.5, 0.5)
        }
        local _UDim2 = UDim2
        local size = p2.size

        if size == nil then
            size = 8
        end

        local size2 = p2.size

        if size2 == nil then
            size2 = 8
        end

        t1.Size = _UDim2.fromOffset(size, size2)
        t1.BackgroundTransparency = 1
        t1.BorderSizePixel = 0
        t1.Image = BedwarsImageId.CARET_DOWN
        t1.ImageColor3 = p2.color or Color3.fromRGB(190, 190, 190)
        t1.Rotation = if p2.direction == "up" then 180
            elseif p2.direction == "left" then 90
            elseif p2.direction == "right" then -90
            elseif p2.direction == "down" then 0
            elseif p2.expanded == false then -90
            else 0
        t1.ScaleType = Enum.ScaleType.Fit
        t1.ZIndex = p2.zIndex

        return src.createElement("ImageLabel", t1)
    end
}
