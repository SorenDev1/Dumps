-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local TutorialDialogue = RuntimeLib.import(script, script.Parent, "ui", "tutorial-dialogue").TutorialDialogue
local TutorialTaskTracker = RuntimeLib.import(script, script.Parent, "ui", "tutorial-task-tracker").TutorialTaskTracker
local DIALOGUE = GameSound.DIALOGUE
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "TutorialController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "TutorialController"
    p1.mountingUi = false
    p1.tasksMaid = Maid.new()
    p1.dialogueMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 41
    -- upvalues: default (copy), KnitClient (copy), KnitClient2 (copy), src2 (copy), Players (copy), Workspace (copy), KnitController (copy), QueueType (copy), default2 (copy), TutorialDialogue (copy), TutorialTaskTracker (copy), DIALOGUE (copy)
    KnitController.KnitStart(p2)

    local v3, v4 = KnitClient2.Controllers.MatchController:getQueueTypeAsync():await()

    if v3 and v4 == QueueType.BEGINNER_TUTORIAL then
        KnitClient.Controllers.PreloadController:runPreload({
            sounds = { DIALOGUE }
        })
    end

    default2.Client:OnEvent("TutorialTasksAssigned", function(p3) -- line: 50
        -- upvalues: p2 (copy), default (copy), src2 (copy), Players (copy), Workspace (copy), TutorialTaskTracker (copy)
        p2.mountingUi = true

        local LocalPlayer = Players.LocalPlayer
        local CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera ~= nil then
            CurrentCamera = CurrentCamera.ViewportSize.Y
        end

        if CurrentCamera == nil then
            CurrentCamera = 374
        end

        local v5 = LocalPlayer:WaitForChild("PlayerGui", 5)

        if not v5 then
            default.Warn("TutorialUiController: \"PlayerGui\" did not appear under " .. LocalPlayer:GetFullName())
            p2.mountingUi = false

            return nil
        end

        local v6 = src2.mount(src2.createElement(TutorialTaskTracker, {
            CurrentTasks = p3.tutorialData.currentTasks,
            ScreenSizeY = CurrentCamera
        }), v5)

        p2.tasksMaid:GiveTask(function() -- line: 72
            -- upvalues: v6 (copy), src2 (copy)
            src2.unmount(v6)
        end)
        p2.mountingUi = false
    end)
    default2.Client:OnEvent("TutorialDialogueBegin", function(p4) -- line: 78
        -- upvalues: p2 (copy), default (copy), src2 (copy), Players (copy), TutorialDialogue (copy), DIALOGUE (copy)
        local LocalPlayer = Players.LocalPlayer
        local v7 = LocalPlayer:WaitForChild("PlayerGui", 5)

        if not v7 then
            default.Warn("TutorialUiController: \"PlayerGui\" did not appear under " .. LocalPlayer:GetFullName())

            return nil
        end

        local v8 = src2.mount(src2.createElement(TutorialDialogue, {
            TutorialType = p4.tutorialType,
            Dialogue = p2:getStringsFromDialogue(p4.dialogue),
            TalkSound = DIALOGUE
        }), v7)

        p2.dialogueMaid:GiveTask(function() -- line: 90
            -- upvalues: v8 (copy), src2 (copy)
            src2.unmount(v8)
        end)
    end)
    default2.Client:OnEvent("TutorialTasksComplete", function(_) -- line: 95
        -- upvalues: p2 (copy)
        task.spawn(function() -- line: 96
            -- upvalues: p2 (copy)
            while p2.mountingUi == true do
                task.wait(0.01)
            end

            p2.tasksMaid:DoCleaning()
        end)
    end)
end

function self.closeDialogue(p6) -- line: 104
    p6.dialogueMaid:DoCleaning()
end

function self.getStringsFromDialogue(_, p8) -- line: 107
    -- upvalues: DeviceUtil (copy)
    local t4 = {}

    for _, v9 in p8 do
        if typeof(v9) == "string" then
            table.insert(t4, v9)
        else
            local v10 = DeviceUtil.isMobileControls() and v9.mobileText

            if v10 == "" then
                local v11 = DeviceUtil.isGamepadControls() and v9.gamepadText

                if v11 == "" then
                    table.insert(t4, v9.text)
                elseif v11 then
                    table.insert(t4, v9.gamepadText)
                else
                    table.insert(t4, v9.text)
                end
            elseif v10 then
                table.insert(t4, v9.mobileText)
            else
                local v12 = DeviceUtil.isGamepadControls() and v9.gamepadText

                if v12 == "" then
                    table.insert(t4, v9.text)
                elseif v12 then
                    table.insert(t4, v9.gamepadText)
                else
                    table.insert(t4, v9.text)
                end
            end
        end
    end

    return t4
end

KnitClient.CreateController(self.new())

return nil
