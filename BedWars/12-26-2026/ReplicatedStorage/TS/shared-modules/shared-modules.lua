-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local inspect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "inspect", "inspect")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")

local function loadModule(p1) -- line: 6
    -- upvalues: RuntimeLib (copy), default (copy), v1 (copy), loadModule (copy)
    if p1:IsA("ModuleScript") and v1.endsWith(p1.Name, ".module") then
        RuntimeLib.Promise.new(function(p2, p3) -- line: 9
            -- upvalues: p1 (copy), RuntimeLib (copy)
            RuntimeLib.try(function() -- line: 10
                -- upvalues: p2 (copy), p1 (copy)
                p2(require(p1))
            end, function(p4) -- line: 12
                -- upvalues: p3 (copy)
                p3(p4)
            end)
        end):timeout(10):catch(function(p5) -- line: 15
            -- upvalues: p1 (copy), default (copy)
            default.Warn("Error while trying to require shared module " .. p1.Name .. " with reason: " .. tostring(p5))
        end):await()
    elseif p1:IsA("Folder") then
        local Children = p1:GetChildren()

        local function v2(p6) -- line: 20
            -- upvalues: loadModule (copy)
            return loadModule(p6)
        end

        for v3, v4 in Children do
            local _ = v3 - 1

            loadModule(v4)
        end
    end
end

local t1 = {}

local function createPromise(p7) -- line: 33
    -- upvalues: RuntimeLib (copy), inspect (copy), default (copy), loadModule (copy)
    RuntimeLib.Promise.new(function(p8, p9) -- line: 34
        -- upvalues: p7 (copy)
        local Parent = script.Parent

        if Parent ~= nil then
            Parent = Parent:WaitForChild(p7, 9.5)
        end

        if Parent then
            p8(Parent)
        else
            p9()
        end
    end):timeout(10):andThen(function(p10) -- line: 46
        -- upvalues: loadModule (copy)
        for _, v5 in p10:GetChildren() or {} do
            loadModule(v5)
        end
    end):catch(function(p11) -- line: 51
        -- upvalues: p7 (copy), inspect (copy), default (copy)
        return default.Warn("[SETUP] Failed to setup shared " .. p7 .. " modules for reason " .. inspect(p11))
    end):await()
end

function t1.loadGlobalModules() -- line: 55
    -- upvalues: createPromise (copy)
    createPromise("global")
end

function t1.loadGameModules(p12) -- line: 59
    -- upvalues: RuntimeLib (copy), inspect (copy), default (copy), loadModule (copy), createPromise (copy)
    createPromise("game")
    RuntimeLib.Promise.new(function(p13, p14) -- line: 61
        -- upvalues: p12 (copy)
        local Parent = script.Parent

        if Parent ~= nil then
            Parent = Parent:WaitForChild("games", 9.5)

            if Parent ~= nil then
                Parent = Parent:WaitForChild(p12, 9.5)
            end
        end

        if Parent then
            p13(Parent)
        else
            p14()
        end
    end):timeout(10):andThen(function(p15) -- line: 76
        -- upvalues: loadModule (copy)
        for _, v6 in p15:GetChildren() or {} do
            loadModule(v6)
        end
    end):catch(function(p16) -- line: 81
        -- upvalues: p12 (copy), inspect (copy), default (copy)
        return default.Warn("[SETUP] Failed to setup shared " .. p12 .. " modules for reason " .. inspect(p16))
    end):await()
end

function t1.loadLobbyModules() -- line: 86
    -- upvalues: createPromise (copy)
    createPromise("lobby")
end

function t1.loadAfkModules() -- line: 90
    -- upvalues: createPromise (copy)
    createPromise("afk-place")
end

return {
    SharedModules = t1
}
