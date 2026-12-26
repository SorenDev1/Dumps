-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, RunService, Workspace = services.Lighting, services.RunService, services.Workspace
local GargoyleControlFilter = src.Component:extend("GargoyleControlFilter")

function GargoyleControlFilter.init(p1, _) -- line: 17
    -- upvalues: Maid (copy), src (copy)
    p1.maid = Maid.new()
    p1.sizeX = 400
    p1.sizeY = 400

    local v1, v2 = src.createBinding(UDim2.new(0.18, 0, 0.18, 0))

    p1.tileSize = v1
    p1.setTileSize = v2
end

function GargoyleControlFilter.render(p3) -- line: 23
    -- upvalues: src (copy), Lighting (copy)
    return src.createFragment({
        src.createElement(src.Portal, {
            target = Lighting
        }, {
            src.createElement("ColorCorrectionEffect", {
                Contrast = 0.1,
                Saturation = -0.3,
                TintColor = p3.props.color,
                Enabled = p3.props.transparency ~= 1
            })
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ScaleType = "Tile",
            Image = "http://www.roblox.com/asset/?id=28756351",
            Size = UDim2.fromScale(1.5, 1.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            ImageTransparency = p3.props.transparency,
            TileSize = p3.tileSize
        })
    })
end

function GargoyleControlFilter.updateSize(p4) -- line: 47
    -- upvalues: Workspace (copy)
    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return nil
    end

    p4.sizeX = 3E+05 / CurrentCamera.ViewportSize.X
    p4.sizeY = 3E+05 / CurrentCamera.ViewportSize.Y
end

function GargoyleControlFilter.didMount(p5) -- line: 55
    -- upvalues: RunService (copy), Workspace (copy)
    p5.maid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 56
        -- upvalues: p5 (copy)
        p5.setTileSize(UDim2.fromScale(math.random(p5.sizeX * 0.9, p5.sizeX * 1.1) / 1000, math.random(p5.sizeY * 0.9, p5.sizeY * 1.1) / 1000))
    end))
    p5:updateSize()

    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    p5.maid:GiveTask(CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() -- line: 62
        -- upvalues: p5 (copy)
        return p5:updateSize()
    end))
end

function GargoyleControlFilter.willUnmount(p6) -- line: 67
    p6.maid:DoCleaning()
end

return {
    GargoyleControlFilter = GargoyleControlFilter
}
