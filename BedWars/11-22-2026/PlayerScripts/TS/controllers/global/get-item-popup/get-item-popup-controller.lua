-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService = services.ReplicatedStorage, services.RunService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local CFrameUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cframe", "cframe-util").CFrameUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "GetItemPopupController"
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
    p1.Name = "GetItemPopupController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("GetItemPopupServerToClient"):Connect(function(p3) -- line: 33
        -- upvalues: p2 (copy)
        p2:createPopup(p3.player, p3.itemPart, p3.offset)
    end)
end

function self.createPopup(_, p5, p6, p7) -- line: 37
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), RunService (copy), CFrameUtil (copy), GameSound (copy), WeldUtil (copy)
    local v3 = p7
    local Character = p5.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    task.spawn(function() -- line: 47
        -- upvalues: Character (ref), AudioManager (copy), GameSound (copy)
        local COIN_FOUNTAIN_2 = GameSound.COIN_FOUNTAIN_2
        local v4 = Character

        if Character ~= nil then
            v4 = Character.Position
        end

        local t4 = {
            position = v4
        }

        t4.volumeMultiplier = 2
        AudioManager:playAudio(COIN_FOUNTAIN_2, t4)
        task.wait(0.1)

        local COIN_FOUNTAIN_1 = GameSound.COIN_FOUNTAIN_1
        local v5 = Character

        if Character ~= nil then
            v5 = Character.Position
        end

        local t5 = {
            position = v5
        }

        t5.volumeMultiplier = 2
        AudioManager:playAudio(COIN_FOUNTAIN_1, t5)
    end)

    local clone = ReplicatedStorage.Assets.Misc.GetItemPopup:Clone()

    clone.Parent = Character

    local clone2 = p6:Clone()

    clone2:PivotTo(clone.Pivot.SpinPivot.CFrame)
    clone2.Parent = clone.Pivot.SpinPivot
    WeldUtil:weldParts(clone2, clone.Pivot.SpinPivot)

    local Descendants = clone2:GetDescendants()

    local function v6(p8) -- line: 81
        return p8:IsA("BasePart") and p8.Transparency ~= 1
    end

    local t6 = {}
    local n1 = 0

    for v7, v8 in Descendants do
        local _ = v7 - 1

        if v6(v8) == true then
            n1 += 1
            t6[n1] = v8
        end
    end

    table.insert(t6, clone2)

    local v9

    if p7 then
        v9 = p7
    else
        v3 = Vector3.new(0, 4, 0)
        v9 = Vector3.new(0, 4, 0)
    end

    local CharacterPosition = Character.Position

    clone:PivotTo(CFrame.new(CharacterPosition + v9))

    local SpinPivot = clone.Pivot.SpinPivot
    local n2 = 0
    local connection

    connection = RunService.Heartbeat:Connect(function(p9) -- line: 108
        -- upvalues: v3 (ref), Character (ref), clone (copy), t6 (copy), SpinPivot (copy), n2 (ref), connection (ref), CFrameUtil (copy)
        n2 += p9

        local v11 = 100 * p9

        CFrameUtil.rotateLocalDegrees(SpinPivot, Vector3.new(0, 1, 0) * v11)

        local CharacterPosition = Character.Position
        local v12 = v3

        CFrameUtil.setPosition(clone, CharacterPosition + v12)

        if n2 > 1 then
            local v13 = n2 - 1

            if v13 >= 1 then
                clone:Destroy()

                if connection then
                    connection:Disconnect()
                end
            else
                for v14, v15 in t6 do
                    local _ = v14 - 1

                    v15.Transparency = v13
                end
            end
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
