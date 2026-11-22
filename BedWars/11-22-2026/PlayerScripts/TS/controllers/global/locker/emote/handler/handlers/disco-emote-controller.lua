-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "DiscoEmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "DiscoEmoteController"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), EmoteType (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local DISCO = EmoteType.DISCO
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 36
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 42
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 46
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(_, _, p6, _, p8) -- line: 49
        -- upvalues: ReplicatedStorage (copy), Workspace (copy)
        local clone = ReplicatedStorage.Assets.Misc.DiscoFloorTile:Clone()
        local Tile1 = clone:FindFirstChild("Tile1")
        local Tile2 = clone:FindFirstChild("Tile2")
        local Tile3 = clone:FindFirstChild("Tile3")
        local Tile4 = clone:FindFirstChild("Tile4")
        local v5 = not (if Tile1 == nil then Tile1 else Tile1:IsA("BasePart"))
        local v6

        if v5 then
            v6 = v5
        else
            local v7 = not (if Tile2 == nil then Tile2 else Tile2:IsA("BasePart"))

            if v7 then
                v6 = v7
            else
                local v8 = not (if Tile3 == nil then Tile3 else Tile3:IsA("BasePart"))

                v6 = v8 or not (if Tile4 == nil then Tile4 else Tile4:IsA("BasePart"))
            end
        end

        if v6 then
            clone:Destroy()

            return nil
        end

        local Descendants = clone:GetDescendants()

        local function v9(p9) -- line: 86
            if p9:IsA("BasePart") then
                p9.CanQuery = false
                p9.CanCollide = false
            end
        end

        for v10, v11 in Descendants do
            local _ = v10 - 1

            if v11:IsA("BasePart") then
                v11.CanQuery = false
                v11.CanCollide = false
            end
        end

        clone.Parent = Workspace
        clone:PivotTo(p6:GetPivot() - Vector3.new(0, p6.Humanoid.HipHeight + p6.PrimaryPart.Size.Y / 2, 0))

        local v13 = true

        task.spawn(function() -- line: 102
            -- upvalues: clone (copy), Tile1 (copy), Tile2 (copy), Tile3 (copy), Tile4 (copy), v13 (ref)
            local v14 = false

            while true do
                if v13 then
                    task.wait(0.5)

                    if not (v13 and clone.Parent and Tile1:IsDescendantOf(clone) and Tile2:IsDescendantOf(clone) and Tile3:IsDescendantOf(clone) and Tile4:IsDescendantOf(clone)) then
                        break
                    end

                    Tile1.Color = if v14 then Color3.fromRGB(255, 0, 0) else Color3.fromRGB(255, 102, 204)
                    Tile2.Color = if v14 then Color3.fromRGB(255, 102, 204) else Color3.fromRGB(255, 0, 0)
                    Tile3.Color = if v14 then Color3.fromRGB(255, 0, 0) else Color3.fromRGB(255, 102, 204)
                    Tile4.Color = if v14 then Color3.fromRGB(255, 102, 204) else Color3.fromRGB(255, 0, 0)
                    v14 = not v14
                    continue
                end

                return
            end

            return nil
        end)
        p8:GiveTask(function() -- line: 116
            -- upvalues: clone (copy), v13 (ref)
            v13 = false
            clone:Destroy()
        end)
    end

    function self.onDisable(_, _, _, _) -- line: 121
    end

    EmoteHandlerController:registerHandler(DISCO, self)
end

KnitClient.CreateController(self.new())

return nil
