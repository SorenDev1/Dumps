-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local inspect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "inspect", "inspect")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Workspace = services.CollectionService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "TeamOreGeneratorVisualizerController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "TeamOreGeneratorVisualizerController"
end

function self.KnitStart(_) -- line: 30
    -- upvalues: RuntimeLib (copy), inspect (copy), default (copy), make (copy), CollectionService (copy), Workspace (copy), default2 (copy)
    RuntimeLib.Promise.retryWithDelay(function() -- line: 31
        -- upvalues: RuntimeLib (copy), make (copy), CollectionService (copy), Workspace (copy), default2 (copy)
        return default2.Client:Get("GetAllTeamGenerators"):CallServerAsync():andThen(function(p3) -- line: 32
            -- upvalues: RuntimeLib (copy), make (copy), CollectionService (copy), Workspace (copy)
            if not (if p3 == nil then p3 else p3.ready) then
                return RuntimeLib.Promise.reject("Team generator setup is not complete")
            end

            local generators = p3.generators

            local function v3(p4) -- line: 41
                -- upvalues: make (copy), CollectionService (copy), Workspace (copy)
                local v4 = make("CFrameValue", {
                    Name = "cframe-" .. p4.id,
                    Parent = Workspace,
                    Value = CFrame.new(p4.position)
                })

                v4:SetAttribute("id", p4.id)
                v4:SetAttribute("teamId", p4.teamId)
                v4:SetAttribute("position", v4.Value.Position)
                CollectionService:AddTag(v4, "TeamOreGeneratorVisualizer")
            end

            for v5, v6 in generators do
                v3(v6, v5 - 1, generators)
            end
        end)
    end, 12, 5):catch(function(p5) -- line: 56
        -- upvalues: inspect (copy), default (copy)
        return default.Warn("Failed to setup generator visuals with error reason: " .. inspect(p5))
    end)
end

KnitClient.CreateController(self.new())

return nil
