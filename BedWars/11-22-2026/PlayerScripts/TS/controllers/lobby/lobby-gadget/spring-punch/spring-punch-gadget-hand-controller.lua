-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local MobileTouchType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").MobileTouchType
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "SpringPunchGadgetHandController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "SpringPunchGadgetHandController"
    p1.maid = Maid.new()
    p1.lastAttackTime = 0
    p1.enableTime = 0
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
end

function self.onEnable(p3, _) -- line: 37
    -- upvalues: Flamework (copy), MobileTouchType (copy), Workspace (copy)
    p3.enableTime = Workspace:GetServerTimeNow()

    local v4 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "Spring Punch Attack",
        boundFunction = function(_, p6, _) -- boundFunction | line: 43
            -- upvalues: p3 (copy)
            if p6 == Enum.UserInputState.Begin then
                p3:attack()
            end
        end,
        mobile = {
            touchType = MobileTouchType.TouchTap,
            mobileBoundFunction = function() -- mobileBoundFunction | line: 50
                -- upvalues: p3 (copy)
                p3:attack()
            end
        }
    })

    p3.maid:GiveTask(v4)
end

function self.onDisable(p8) -- line: 57
    p8.maid:DoCleaning()
end

function self.isRelevantItem(_, p10) -- line: 60
    -- upvalues: ItemType (copy)
    return p10.itemType == ItemType.LOBBY_SPRING_PUNCH
end

function self.attack(p11) -- line: 63
    -- upvalues: KnitClient (copy), Players (copy), Workspace (copy), default (copy)
    if Workspace:GetServerTimeNow() - p11.enableTime < 0.1 or Workspace:GetServerTimeNow() - p11.lastAttackTime < 0.25 then
        return nil
    end

    p11.lastAttackTime = Workspace:GetServerTimeNow()

    local LookVector = Workspace.CurrentCamera.CFrame.LookVector
    local PrimaryPartPosition = Players.LocalPlayer.Character.PrimaryPart.Position

    task.spawn(function() -- line: 74
        -- upvalues: KnitClient (copy), Players (copy)
        KnitClient.Controllers.SpringPunchGadgetController:animatePunch(Players.LocalPlayer, nil)
    end)
    default.Client:Get("LobbySpringPunchFromClient"):SendToServer({
        originPosition = PrimaryPartPosition,
        direction = LookVector
    })
end

KnitClient.CreateController(self.new())

return nil
