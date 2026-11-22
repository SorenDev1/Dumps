-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, GameComponent = out.ColorUtil, out.GameComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Component = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "components", "out").Component
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "CreativeIdBillboardComponent"
    end,
    __index = GameComponent
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 28
    -- upvalues: GameComponent (copy), Maid (copy)
    GameComponent.constructor(p1, ...)
    p1.billboardMaid = Maid.new()
end

function self.onStart(p2) -- line: 32
    -- upvalues: KnitClient (copy)
    if not KnitClient then
        return nil
    end

    if KnitClient.Controllers.GamemodeController:isLocalPlayerInCreativeMode() then
        p2:displayBillboard()
    end
end

function self.getTag(_) -- line: 41
    return "CreativeIdBillboardComponent"
end

function self.displayBillboard(p4) -- line: 44
    -- upvalues: ColorUtil (copy), src (copy), Theme (copy)
    local v3 = src.mount(src.createFragment({
        UIDBillboard = src.createElement("BillboardGui", {
            StudsOffsetWorldSpace = Vector3.new(0, 3.7, 0),
            AlwaysOnTop = true,
            MaxDistance = 110,
            Size = UDim2.fromScale(7, 0.75)
        }, {
            src.createElement("Frame", {
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                BackgroundTransparency = Theme.nametagBackgroundTransparency
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical"
                }),
                src.createElement("TextLabel", {
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Font = "RobotoMono",
                    TextScaled = true,
                    Text = "Id: " .. p4.attributes.Id,
                    Size = UDim2.fromScale(1, 1),
                    TextColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UIPadding", {
                        PaddingTop = UDim.new(0.15, 0),
                        PaddingBottom = UDim.new(0.15, 0)
                    })
                })
            })
        })
    }), p4.instance)

    p4.billboardMaid:GiveTask(function() -- line: 78
        -- upvalues: v3 (copy), src (copy)
        src.unmount(v3)
    end)
    p4.maid:GiveTask(p4.billboardMaid)
end

function self.removeBillboard(p5) -- line: 83
    p5.billboardMaid:DoCleaning()
end

Reflect.defineMetadata(self, "identifier", "shared/components/creative-id-billboard-component@CreativeIdBillboardComponent")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })

local t4 = {
    tag = "CreativeIdBillboardComponent"
}

t4.defaults = {
    Id = "",
    BlockPosition = Vector3.new()
}
t4.attributes = {
    Id = t.string,
    BlockPosition = t.Vector3
}
t4.instanceGuard = t.instanceIsA("BasePart")
Reflect.decorate(self, "$c:init@Component", Component, { t4 })

return {
    default = self
}
