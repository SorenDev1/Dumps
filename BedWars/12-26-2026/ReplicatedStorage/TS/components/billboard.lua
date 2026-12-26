-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "components", "out")
local BaseComponent, Component = out.BaseComponent, out.Component
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "attribute-config")
local attributes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "components", "billboard", "attributes")
local BillboardAlwaysOnTopAttr, BillboardAutomaticSizeAttr, BillboardMaxSizeAttr, BillboardSizeAttr = attributes.BillboardAlwaysOnTopAttr, attributes.BillboardAutomaticSizeAttr, attributes.BillboardMaxSizeAttr, attributes.BillboardSizeAttr
local BillboardStudsOffsetAttr, BillboardSubtitleAttr, BillboardTitleAttr = attributes.BillboardStudsOffsetAttr, attributes.BillboardSubtitleAttr, attributes.BillboardTitleAttr
local BillboardUI = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "components", "billboard", "ui", "billboard-ui").BillboardUI
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "BillboardComponent"
    end,
    __index = BaseComponent
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: BaseComponent (copy), v1 (copy), BillboardAlwaysOnTopAttr (copy), BillboardAutomaticSizeAttr (copy), BillboardMaxSizeAttr (copy), BillboardSizeAttr (copy), BillboardStudsOffsetAttr (copy), BillboardSubtitleAttr (copy), BillboardTitleAttr (copy)
    BaseComponent.constructor(p1)

    if not p1.instance:IsA("BasePart") then
        error("Any instance with Billboard tag must be a BasePart")
    end

    p1.config = v1.new(p1.instance, { BillboardTitleAttr, BillboardSubtitleAttr, BillboardSizeAttr, BillboardMaxSizeAttr, BillboardStudsOffsetAttr, BillboardAlwaysOnTopAttr, BillboardAutomaticSizeAttr })
end

function self.getTag(_) -- line: 43
    return "Billboard"
end

function self.onStart(p3) -- line: 46
    local t4 = {}

    for v4, v5 in p3.config.Values do
        t4[v4] = v5
    end

    for v6, v7 in p3.attributes do
        t4[v6] = v7
    end

    p3.config.Values = t4

    local t5 = {}

    for v8, v9 in p3.config.Values do
        t5[v8] = v9
    end

    for v10, v11 in p3.attributes do
        t5[v10] = v11
    end

    p3.attributes = t5
    p3:createBillboard()
end

function self.createBillboard(p4) -- line: 67
    -- upvalues: src (copy), RunService (copy)
    if RunService:IsServer() then
        return nil
    end

    local v12 = src.mount(p4:renderBillboard(), p4.instance)

    p4.maid:GiveTask(function() -- line: 72
        -- upvalues: v12 (copy), src (copy)
        return src.unmount(v12)
    end)

    for _, v13 in { "BillboardTitle", "BillboardSubtitle" } do
        p4:onAttributeChanged(v13, function(p5) -- line: 76
            -- upvalues: p4 (copy), v12 (copy), v13 (copy), src (copy)
            p4.config.Values[v13] = p5
            src.update(v12, p4:renderBillboard())
        end)
    end
end

function self.renderBillboard(p6) -- line: 82
    -- upvalues: ColorUtil (copy), src (copy), BillboardUI (copy)
    local Values = p6.config.Values
    local BillboardTitle = Values.BillboardTitle

    if BillboardTitle == nil then
        BillboardTitle = ""
    end

    local t6 = {
        Text = BillboardTitle,
        TextColor = ColorUtil.hexColor(16382311)
    }

    t6.LabelSize = UDim2.fromScale(1, 0.6)

    local v14 = table.create(1, t6)
    local BillboardSubtitle = Values.BillboardSubtitle

    if BillboardSubtitle ~= "" and BillboardSubtitle then
        table.insert(v14, {
            Text = Values.BillboardSubtitle,
            TextColor = ColorUtil.hexColor(9893366),
            LabelSize = UDim2.fromScale(1, 0.45)
        })
    end

    local t8 = {
        LightInfluence = 0,
        MaxDistance = 115,
        Size = Values.BillboardSize or UDim2.fromScale(10, 2),
        StudsOffset = Values.BillboardStudsOffset
    }
    local AlwaysOnTop = p6.config.Values.AlwaysOnTop

    t8.AlwaysOnTop = AlwaysOnTop == nil or AlwaysOnTop

    return src.createFragment({
        roact_billboard = src.createElement("BillboardGui", t8, {
            src.createElement(BillboardUI, {
                Texts = v14,
                ItemPadding = UDim.new(0, 5),
                MaxSize = Values.BillboardMaxSize,
                AutomaticSize = Values.AutomaticSize
            })
        })
    })
end

Reflect.defineMetadata(self, "identifier", "shared/components/billboard/init@BillboardComponent")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })
Reflect.decorate(self, "$c:init@Component", Component, {
    {
        tag = "Billboard",
        attributes = {
            BillboardTitle = t.optional(t.string),
            BillboardSubtitle = t.optional(t.string),
            BillboardSize = t.optional(t.UDim2),
            BillboardMaxSize = t.optional(t.Vector2),
            BillboardStudsOffset = t.optional(t.Vector3),
            AlwaysOnTop = t.optional(t.boolean),
            AutomaticSize = t.optional(t.boolean)
        }
    }
})

return {
    default = self
}
