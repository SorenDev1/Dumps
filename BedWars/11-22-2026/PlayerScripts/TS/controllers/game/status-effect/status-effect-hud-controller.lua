-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectHudListScreen = RuntimeLib.import(script, script.Parent, "ui", "hud", "status-effect-hud-list").StatusEffectHudListScreen
local StatusEffectTagListBillboard = RuntimeLib.import(script, script.Parent, "ui", "nametag", "status-effect-tag-list").StatusEffectTagListBillboard
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "StatusEffectHudController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "StatusEffectHudController"
    p1.nametagTrees = {}
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: WatchCharacter (copy), src (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), EntityUtil (copy), StatusEffectType (copy)
    KnitController.KnitStart(p2)
    p2:mountStatusEffectHud()
    WatchCharacter(function(p3, p4, p5) -- line: 37
        -- upvalues: p2 (copy), src (copy), EntityUtil (copy)
        local v3 = EntityUtil:getEntity(p3)

        if not v3 then
            return nil
        end

        local v4 = p2.nametagTrees[v3]

        if v4 then
            src.unmount(v4)
        end

        task.spawn(function() -- line: 46
            -- upvalues: p4 (copy), p5 (copy), v3 (copy), p2 (copy)
            local v5 = p2:mountStatusEffectNametag(p4)

            if v5 then
                p2.nametagTrees[v3] = v5
                p5:GiveTask(function() -- line: 50
                    -- upvalues: v3 (copy), p2 (copy)
                    p2.nametagTrees[v3] = nil
                end)
            end
        end)
    end)
    ClientSyncEvents.StatusEffectAdded:connect(function(p6) -- line: 56
        -- upvalues: p2 (copy), Players (copy), StatusEffectType (copy)
        if p6.entityInstance == Players.LocalPlayer.Character then
            return nil
        end

        if p6.statusEffect == StatusEffectType.INVISIBILITY then
            task.spawn(function() -- line: 61
                -- upvalues: p6 (copy), p2 (copy)
                p2:hideStatusEffectNameTag(p6.entityInstance)
            end)
        end
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p7) -- line: 66
        -- upvalues: p2 (copy), Players (copy), StatusEffectType (copy)
        if p7.entityInstance == Players.LocalPlayer.Character then
            return nil
        end

        if p7.statusEffect == StatusEffectType.INVISIBILITY then
            task.spawn(function() -- line: 71
                -- upvalues: p7 (copy), p2 (copy)
                p2:showStatusEffectNameTag(p7.entityInstance)
            end)
        end
    end)
end

function self.mountStatusEffectHud(_) -- line: 77
    -- upvalues: default (copy), src (copy), Players (copy), StatusEffectHudListScreen (copy)
    local v6 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v6 then
        default.Warn("StatusEffectHudController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

        return nil
    end

    src.mount(src.createElement(StatusEffectHudListScreen), v6)
end

function self.mountStatusEffectNametag(_, p10) -- line: 85
    -- upvalues: src (copy), StatusEffectTagListBillboard (copy)
    local v7 = p10:WaitForChild("Head", 1)

    return if v7 and not v7:FindFirstChild("StatusEffectTagBillboard") then src.mount(src.createElement(StatusEffectTagListBillboard, {
        EntityInstance = p10
    }), v7) else nil
end

function self.hideStatusEffectNameTag(_, p12) -- line: 98
    -- upvalues: default (copy)
    local Head = p12:FindFirstChild("Head")

    if Head then
        local v8 = Head:WaitForChild("StatusEffectTagBillboard", 3)

        if v8 then
            local v9 = v8:WaitForChild("StatusEffectTagList", 3)

            if v9 then
                v9.Visible = false

                return
            end

            default.Warn("StatusEffectHudController: \"StatusEffectTagList\" did not appear under " .. v8:GetFullName())
        else
            default.Warn("StatusEffectHudController: \"StatusEffectTagBillboard\" did not appear under " .. Head:GetFullName())
        end
    end

    return nil
end

function self.showStatusEffectNameTag(_, p14) -- line: 115
    -- upvalues: default (copy)
    local Head = p14:FindFirstChild("Head")

    if Head then
        local v10 = Head:WaitForChild("StatusEffectTagBillboard", 3)

        if v10 then
            local v11 = v10:WaitForChild("StatusEffectTagList", 3)

            if v11 then
                v11.Visible = true

                return
            end

            default.Warn("StatusEffectHudController: \"StatusEffectTagList\" did not appear under " .. v10:GetFullName())
        else
            default.Warn("StatusEffectHudController: \"StatusEffectTagBillboard\" did not appear under " .. Head:GetFullName())
        end
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil
