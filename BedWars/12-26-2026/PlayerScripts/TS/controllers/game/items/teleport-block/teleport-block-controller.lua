-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local CollectionTagAdded, WatchCollectionTag = out.CollectionTagAdded, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "TeleportBlockController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "TeleportBlockController"
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: default (copy), CollectionTagAdded (copy), WatchCollectionTag (copy), Maid (copy), Players (copy), RunService (copy), Workspace (copy), KnitController (copy), default2 (copy)
    KnitController.KnitStart(p2)
    CollectionTagAdded("teleport_block", function(p3) -- line: 35
        -- upvalues: default (copy), WatchCollectionTag (copy), Maid (copy), Players (copy), RunService (copy), Workspace (copy), default2 (copy)
        local n1 = 0

        p3.Touched:Connect(function(p4) -- line: 43
            -- upvalues: p3 (copy), n1 (ref), Players (copy), default2 (copy)
            if not Players.LocalPlayer.Character or p4.Parent ~= Players.LocalPlayer.Character then
                return
            end

            if os.clock() - n1 < 0.25 then
                return nil
            end

            n1 = os.clock()
            default2.Client:Get("StepOnTeleportBlock"):SendToServer({
                teleportBlock = p3
            })
        end)
        WatchCollectionTag("teleport_block", function(p5) -- line: 54
            -- upvalues: default (copy), Maid (copy), RunService (copy), Workspace (copy)
            local v3 = p5:WaitForChild("TeamIndicator", 5)

            if not v3 then
                default.Warn("TeleportBlockController: \"TeamIndicator\" did not appear under " .. p5:GetFullName())

                return nil
            end

            local Position = v3.Position
            local v4 = Maid.new()
            local v5 = Workspace:GetServerTimeNow()

            v4:GiveTask(RunService.Heartbeat:Connect(function(p6) -- line: 63
                -- upvalues: p5 (copy), v3 (copy), Position (copy), v5 (ref)
                v5 += p6

                if p5:GetAttribute("spouseIndex") ~= nil and v3.Transparency > 0 then
                    v3.Transparency -= 0.002
                end

                local v8 = Vector3.new(0, math.sin(v5 * 1.2) + 0.2, 0)

                v3.CFrame = CFrame.new(Position + v8)
            end))
            v3.AncestryChanged:Connect(function(_, p8) -- line: 72
                -- upvalues: v4 (copy)
                if p8 == nil then
                    v4:DoCleaning()
                end
            end)
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
