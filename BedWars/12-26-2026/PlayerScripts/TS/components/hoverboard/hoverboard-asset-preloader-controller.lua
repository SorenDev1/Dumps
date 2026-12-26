-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "HoverboardAssetPreloaderController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "HoverboardAssetPreloaderController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: KnitClient2 (copy), KnitController (copy), AnimationType (copy), PlaceUtil (copy)
    KnitController.KnitStart(p2)

    if PlaceUtil.isLobbyServer() then
        KnitClient2.Controllers.PreloadController:runPreload({
            animations = {
                AnimationType.HOVER_BOARD_IDLE,
                AnimationType.HOVER_BOARD_MOVE,
                AnimationType.HOVER_BOARD_JUMP,
                AnimationType.HOVERBOARD_IDLE,
                AnimationType.HOVERBOARD_MOVEMENT
            }
        })
    end
end

KnitClient.CreateController(self.new())

return nil
