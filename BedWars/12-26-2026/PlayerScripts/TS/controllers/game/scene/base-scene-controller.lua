-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "BaseSceneController"
    end,
    __index = KnitController
})

self.__index = self

function self.constructor(p1, p2) -- line: 16
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BaseSceneController"
    p1.active = false
    p1.sceneKey = p2
end

function self.KnitStart(p3) -- line: 22
    -- upvalues: ClientSyncEvents (copy)
    ClientSyncEvents.SceneStarted:connect(function(p4) -- line: 24
        -- upvalues: p3 (copy)
        if p3.active then
            p3.active = false
            p3:onSceneShutdown()
            p3.sceneAssets = nil
        end

        if p4.sceneKey ~= p3.sceneKey then
            return
        end

        p3.active = true
        p3.sceneAssets = p4.sceneAssets
        p3:onSceneStart()
    end)
    ClientSyncEvents.SceneLoadingScreenStart:connect(function(p5) -- line: 36
        -- upvalues: p3 (copy)
        if p5.sceneActivatedFrom == p3.sceneKey then
            p3:onSceneLoadingScreenStart()
        end
    end)
end

function self.delayForScene(p6, p7, p8) -- line: 42
    -- upvalues: Workspace (copy)
    local sceneAssets = p6.sceneAssets

    task.delay(p7, function() -- line: 44
        -- upvalues: p6 (copy), p8 (copy), sceneAssets (copy), Workspace (copy)
        local v2 = p6.active and p6.sceneAssets == sceneAssets

        if v2 then
            local v3 = sceneAssets

            if sceneAssets ~= nil then
                v3 = sceneAssets.Parent
            end

            v2 = v3 == Workspace
        end

        if v2 then
            p8()
        end
    end)
end

return {
    BaseSceneController = self
}
