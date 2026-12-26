-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, WatchCollectionTag = out.ColorUtil, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local CreativeQueueCard = RuntimeLib.import(script, script.Parent, "creative-queue-card").CreativeQueueCard
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "CreativeQueueDisplayController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "CreativeQueueDisplayController"
    p1.liveServerTrees = {}
    p1.liveServerDisplays = {}
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: ColorUtil (copy), WatchCollectionTag (copy), make (copy), src (copy), Workspace (copy), KnitController (copy), default (copy), CreativeQueueCard (copy)
    KnitController.KnitStart(p2)
    default.Client:GetNamespace("LiveCreativeServers"):Get("LiveServerDisplayUpdate"):Connect(function(p3) -- line: 35
        -- upvalues: p2 (copy), src (copy), CreativeQueueCard (copy)
        p2.liveServerDisplays = p3

        local n1 = 0
        local v3 = false

        while true do
            if v3 then
                n1 += 1
            else
                v3 = true
            end

            if n1 < #p2.liveServerTrees then
                src.update(p2.liveServerTrees[n1 + 1].tree, src.createElement(CreativeQueueCard, {
                    Adornee = p2.liveServerTrees[n1 + 1].part,
                    DisplayDto = p2.liveServerDisplays[n1 + 1]
                }))
                continue
            end

            break
        end
    end)
    WatchCollectionTag("CustomMatchesNpc", function(p4) -- line: 56
        -- upvalues: p2 (copy), ColorUtil (copy), make (copy), src (copy), Workspace (copy), CreativeQueueCard (copy)
        local _CFrame = p4.PrimaryPart.CFrame
        local n2 = 0
        local v4 = false

        while true do
            if v4 then
                n2 += 1
            else
                v4 = true
            end

            if not (n2 < 3) then
                break
            end

            local v8 = Vector3.new(0, -5, -3) + Vector3.new(n2 * 4 + -4, math.random() * 0.5, if n2 == 1 then -1 else 0)
            local v10 = make("Part", {
                Size = Vector3.new(4, 4, 0.2),
                Anchored = true,
                CanCollide = false,
                Transparency = 1,
                CFrame = CFrame.new(_CFrame * v8) * (_CFrame - _CFrame.Position),
                Material = Enum.Material.Rock,
                Color = ColorUtil.WHITE,
                Parent = Workspace
            })
            local v11 = src.mount(src.createElement(CreativeQueueCard, {
                Adornee = v10,
                DisplayDto = p2.liveServerDisplays[n2 + 1]
            }), v10)

            table.insert(p2.liveServerTrees, {
                tree = v11,
                part = v10
            })
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
