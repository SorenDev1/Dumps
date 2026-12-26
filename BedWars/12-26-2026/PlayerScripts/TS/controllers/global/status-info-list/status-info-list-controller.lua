-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, Signal = src.KnitClient, src.Signal
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local StatusInfoList = RuntimeLib.import(script, script.Parent, "status-info-list").StatusInfoList
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "StatusInfoListController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: Signal (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "StatusInfoListController"
    p1.isListSetup = false
    p1.listSetupSignal = Signal.new()
    p1.listElementsQueue = {}
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: default (copy), src2 (copy), Players (copy), KnitController (copy), StatusInfoList (copy)
    KnitController.KnitStart(p2)

    local v3 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v3 then
        default.Warn("[StatusInfoListController] Timed out waiting for LocalPlayer.PlayerGui")

        return nil
    end

    p2.tree = src2.mount(src2.createElement(StatusInfoList, {
        SetupRef = function(p3) -- SetupRef | line: 41
            -- upvalues: p2 (copy)
            p2.list = p3
            p2.isListSetup = true
            p2.listSetupSignal:Fire(p3)
        end
    }), v3)
    p2.listSetupSignal:Connect(function(_) -- line: 47
        -- upvalues: p2 (copy)
        for v4, v5 in p2.listElementsQueue do
            local _ = v4 - 1

            p2:addElement(v5.element, v5.position)
        end
    end)
end

function self.addElement(p5, p6, p7, p8, p9) -- line: 57
    -- upvalues: Empty (copy), src2 (copy)
    if p5.list then
        local v6

        if p7 then
            local v7 = if p7 == "Right" then #p5.list:GetChildren() else 0

            if p7 == "Left" then
                v7 = 0
                p5:shiftListLayoutOrder()
            end

            local v8 = if p9 == nil then "StatusInfoElement" else p9

            v6 = src2.createFragment({
                [v8] = src2.createElement(Empty, {
                    Size = p8 or UDim2.fromScale(1, 1),
                    LayoutOrder = v7
                }, { p6 })
            })
        else
            v6 = p6
        end

        return src2.mount(v6, p5.list)
    end

    table.insert(p5.listElementsQueue, {
        element = p6,
        position = p7
    })

    return nil
end

function self.waitForSetupAddElement(p10, p11, p12, p13, p14) -- line: 91
    if not p10.isListSetup then
        p10.listSetupSignal:Wait()
    end

    return p10:addElement(p11, p12, p14, p13)
end

function self.getList(p15) -- line: 97
    return p15.list
end

function self.shiftListLayoutOrder(p16) -- line: 100
    local list = p16.list

    if list == nil then
        return
    end

    local Children = list:GetChildren()

    local function v9(p17) -- line: 104
        if p17:IsA("GuiObject") then
            p17.LayoutOrder += 1
        end
    end

    for v10, v11 in Children do
        local _ = v10 - 1

        if v11:IsA("GuiObject") then
            v11.LayoutOrder += 1
        end
    end
end

KnitClient.CreateController(self.new())

return nil
