-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCollectionTag = out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local MurderBedState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "murderer", "murderer-costants").MurderBedState
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local MurderBed = RuntimeLib.import(script, script.Parent, "ui", "murder-bed-progress").MurderBed
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "MurderBedController"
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
    p1.Name = "MurderBedController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: AudioManager (copy), WatchCollectionTag (copy), src (copy), KnitController (copy), MurderBedState (copy), GameSound (copy), MurderBed (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("MurderGameBed", function(p3) -- line: 32
        -- upvalues: p2 (copy), AudioManager (copy), src (copy), MurderBedState (copy), GameSound (copy), MurderBed (copy)
        p2.bedProgressTree = src.mount(src.createElement(MurderBed, {
            BedStage = 1,
            Progress = 0,
            Adornee = p3,
            BedState = MurderBedState.IDLE
        }), p3)
        p3.AttributeChanged:Connect(function(p4) -- line: 40
            -- upvalues: p3 (copy), p2 (copy), AudioManager (copy), src (copy), MurderBedState (copy), GameSound (copy), MurderBed (copy)
            local Progress = p3:GetAttribute("Progress")
            local State = p3:GetAttribute("State")
            local Stage = p3:GetAttribute("Stage")

            if p4 == "State" and State == MurderBedState.IDLE then
                AudioManager:playAudio(GameSound.FLAG_CAPTURE, {
                    position = p3:GetPivot().Position
                })
            end

            AudioManager:playAudio(GameSound.WOOL_PLACE, {
                position = p3:GetPivot().Position
            })

            if p2.bedProgressTree then
                p2.bedProgressTree = src.update(p2.bedProgressTree, src.createElement(MurderBed, {
                    Adornee = p3,
                    BedState = State,
                    BedStage = Stage,
                    Progress = Progress
                }))
            else
                p2.bedProgressTree = src.mount(src.createElement(MurderBed, {
                    Adornee = p3,
                    BedState = State,
                    BedStage = Stage,
                    Progress = Progress
                }), p3)
            end
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
