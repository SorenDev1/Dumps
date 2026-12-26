-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 7
    -- upvalues: Flamework (copy), DeviceUtil (copy), src (copy)
    local useEffect = p2.useEffect
    local value = p2.useValue(src.createRef()).value
    local v2 = if DeviceUtil.isHoarceKat() then nil else Flamework.resolveDependency("client/controllers/global/inventory/inventory-dragging-controller@InventoryDraggingController")

    useEffect(function() -- line: 12
        -- upvalues: value (copy), v2 (copy)
        local v3 = value:getValue()

        if v3 and v2 then
            local v4 = v2:registerInventoryRegion(v3)

            return function() -- line: 18
                -- upvalues: v4 (copy)
                return v4:DoCleaning()
            end
        end

        return nil
    end, {})

    local t1 = {
        [src.Ref] = value,
        Size = p1.Size or UDim2.new(1, 0, 0, 40),
        Position = p1.Position,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 3
    }
    local t2 = {}
    local v5 = #t2
    local v6 = p1.ShowHint ~= false and src.createElement("TextLabel", {
        Text = "Tap to move • Drag to move",
        TextScaled = true,
        TextXAlignment = "Left",
        BackgroundTransparency = 1,
        ZIndex = 3,
        Size = UDim2.fromScale(1, 1),
        TextColor3 = Color3.fromRGB(255, 255, 255),
        FontFace = Font.fromName("Roboto")
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 14
        })
    })

    if v6 then
        t2[v5 + 1] = v6
    end

    return src.createElement("Frame", t1, t2)
end

return {
    InventoryTouchControls = src2.new(src)(v1)
}
