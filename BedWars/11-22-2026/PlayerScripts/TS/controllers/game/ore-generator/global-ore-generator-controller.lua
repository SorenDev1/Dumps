-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "components", "generator-component").default
local GlobalOreGeneratorApp = RuntimeLib.import(script, script.Parent, "global-ore-generator-app").GlobalOreGeneratorApp
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "GlobalOreGeneratorController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "GlobalOreGeneratorController"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: WatchCollectionTag (copy), default (copy)
    WatchCollectionTag(default:getTag(), function(p3) -- line: 31
        -- upvalues: p2 (copy)
        if p3:GetAttribute("ItemType") ~= nil then
            p2:setupBillboard(p3)

            return nil
        end

        local connection

        connection = p3:GetAttributeChangedSignal("ItemType"):Connect(function() -- line: 39
            -- upvalues: p3 (copy), connection (ref), p2 (copy)
            connection:Disconnect()
            p2:setupBillboard(p3)
        end)
    end)
end

function self.setupBillboard(_, p5) -- line: 45
    -- upvalues: src (copy), Workspace (copy), GlobalOreGeneratorApp (copy)
    local v4, v5 = src.createBinding(0)
    local Cooldown = p5:GetAttribute("Cooldown")

    if Cooldown == nil then
        Cooldown = 0
    end

    local genSpeedMultiplier = p5:GetAttribute("genSpeedMultiplier")

    if genSpeedMultiplier == nil then
        genSpeedMultiplier = 1
    end

    local v7, v8 = src.createBinding((math.floor(Cooldown / genSpeedMultiplier)))
    local v9, v10 = src.createBinding(0)
    local v11, v12 = src.createBinding(false)

    local function v13() -- line: 61
        -- upvalues: p5 (copy), v4 (copy), v5 (copy), v7 (copy), v9 (copy), v11 (copy), v12 (copy), src (copy), GlobalOreGeneratorApp (copy)
        local BillboardOffsetY = p5:GetAttribute("BillboardOffsetY")

        if BillboardOffsetY == nil then
            BillboardOffsetY = 5.5
        end

        local Disrupted = p5:GetAttribute("Disrupted")
        local GeneratorLevel = p5:GetAttribute("GeneratorLevel")

        if GeneratorLevel == nil then
            GeneratorLevel = 0
        end

        v5(GeneratorLevel)
        v12(Disrupted ~= nil and Disrupted)

        return src.createElement("BillboardGui", {
            MaxDistance = 110,
            ExtentsOffset = Vector3.new(0, 0, 2),
            Size = UDim2.fromScale(9, 2),
            StudsOffsetWorldSpace = Vector3.new(0, BillboardOffsetY, 0)
        }, {
            src.createElement(GlobalOreGeneratorApp, {
                ItemType = p5:GetAttribute("ItemType"),
                Level = v4,
                Countdown = v7,
                Capturable = p5:GetAttribute("Capturable"),
                CapturedByTeamId = p5:GetAttribute("CapturedByTeamId"),
                CaptureLockCountdown = v9,
                Disrupted = if Disrupted == nil then nil else v11
            })
        })
    end

    local v15 = src.mount(v13(), p5)
    local t6 = {}

    local function v16(p6, p7) -- line: 98
        -- upvalues: p5 (copy), t6 (copy), Workspace (copy)
        local v17 = t6[p6]

        if v17 then
            task.cancel(v17)
        end

        local Attribute = p5:GetAttribute(p6)

        if type(Attribute) ~= "number" then
            return nil
        end

        t6[p6] = task.spawn(function() -- line: 108
            -- upvalues: p7 (copy), Attribute (copy), Workspace (copy)
            while true do
                local v19 = Attribute - Workspace:GetServerTimeNow()

                p7((math.floor((math.max(0, v19)))))

                if v19 <= 0 or v19 == 1e999 then
                    break
                end

                local v21 = v19 - math.floor(v19)
                local wait = task.wait

                if not (v21 > 0) then
                    v21 = 1
                end

                wait(v21)
            end

            return nil
        end)
    end

    v16("NextDropTime", v8)
    v16("CaptureLockEndTime", v10)

    local connection = p5.AttributeChanged:Connect(function(p8) -- line: 125
        -- upvalues: v8 (copy), v10 (copy), v13 (copy), v15 (copy), v16 (copy), src (copy)
        if p8 == "NextDropTime" then
            v16(p8, v8)
        elseif p8 == "CaptureLockEndTime" then
            v16(p8, v10)
        else
            src.update(v15, v13())
        end
    end)

    p5.Destroying:Once(function() -- line: 134
        -- upvalues: v15 (copy), t6 (copy), connection (copy), src (copy)
        connection:Disconnect()

        local function v22(p9) -- line: 136
            return task.cancel(p9)
        end

        for _, v23 in t6 do
            task.cancel(v23)
        end

        src.unmount(v15)
    end)
end

KnitClient.CreateController(self.new())

return nil
