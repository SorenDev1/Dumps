-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out")
local BlockEngine, GreedyBlockHandler = out.BlockEngine, out.GreedyBlockHandler
local out2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager, WatchCharacter = out2.AudioCategory, out2.RandomUtil, out2.AudioManager, out2.WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local InOutSine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InOutSine
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Workspace = services.CollectionService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local BridgeState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit", "builder", "builder-constants").BridgeState
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local t1 = {
    [BridgeState.EXTENDED] = {
        GameSound.BRIDGE_EXPAND_1,
        GameSound.BRIDGE_EXPAND_2,
        GameSound.BRIDGE_EXPAND_3
    },
    [BridgeState.RETRACTED] = {
        GameSound.BRIDGE_RETRACT_1,
        GameSound.BRIDGE_RETRACT_2,
        GameSound.BRIDGE_RETRACT_3
    }
}
local t2 = {
    [BridgeState.EXTENDED] = {
        GameSound.NUTCRACKER_BUILDER_BRIDGE_EXPAND_1,
        GameSound.NUTCRACKER_BUILDER_BRIDGE_EXPAND_2,
        GameSound.NUTCRACKER_BUILDER_BRIDGE_EXPAND_3
    },
    [BridgeState.RETRACTED] = {
        GameSound.NUTCRACKER_BUILDER_BRIDGE_RETRACT_1,
        GameSound.NUTCRACKER_BUILDER_BRIDGE_RETRACT_2,
        GameSound.NUTCRACKER_BUILDER_BRIDGE_RETRACT_3
    }
}

TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 1, true)

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 45
        return "BridgeBuilderController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 51
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 55
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BridgeBuilderController"
end

function self.KnitStart(p2) -- line: 59
    -- upvalues: WatchCharacter (copy), KnitClient (copy), CollectionService (copy), KnitController (copy), BedwarsKitSkin (copy), ItemType (copy), BridgeState (copy), default2 (copy), GameSound (copy), t1 (copy), t2 (copy)
    KnitController.KnitStart(p2)

    local PreloadController = KnitClient.Controllers.PreloadController
    local DRAWBRIDGE = ItemType.DRAWBRIDGE
    local t6 = {}
    local t7 = {}
    local v3 = #t7
    local v4 = t1[BridgeState.EXTENDED]
    local v5 = #v4

    table.move(v4, 1, v5, v3 + 1, t7)

    local v6 = v3 + v5
    local v7 = t1[BridgeState.RETRACTED]
    local v8 = #v7

    table.move(v7, 1, v8, v6 + 1, t7)

    local v9 = v6 + v8

    t7[v9 + 1] = GameSound.BRIDGE_DESTROY_1
    t7[v9 + 2] = GameSound.BRIDGE_DESTROY_2
    t7[v9 + 3] = GameSound.BRIDGE_DESTROY_3
    t6.sounds = t7
    PreloadController:preloadForItemType(DRAWBRIDGE, t6)
    WatchCharacter(function(_, p4) -- line: 80
        -- upvalues: KnitClient (copy), BedwarsKitSkin (copy), ItemType (copy), BridgeState (copy), GameSound (copy), t2 (copy)
        if KnitClient.Controllers.KitController:getKitSkin(p4) ~= BedwarsKitSkin.NUTCRACKER_BUILDER then
            return
        end

        local PreloadController = KnitClient.Controllers.PreloadController
        local DRAWBRIDGE = ItemType.DRAWBRIDGE
        local t8 = {}
        local t9 = {}
        local v10 = #t9
        local v11 = t2[BridgeState.EXTENDED]
        local v12 = #v11

        table.move(v11, 1, v12, v10 + 1, t9)

        local v13 = v10 + v12
        local v14 = t2[BridgeState.RETRACTED]
        local v15 = #v14

        table.move(v14, 1, v15, v13 + 1, t9)

        local v16 = v13 + v15

        t9[v16 + 1] = GameSound.NUTCRACKER_BUILDER_BRIDGE_DESTROY_1
        t9[v16 + 2] = GameSound.NUTCRACKER_BUILDER_BRIDGE_DESTROY_2
        t9[v16 + 3] = GameSound.NUTCRACKER_BUILDER_BRIDGE_DESTROY_3
        t8.sounds = t9
        PreloadController:preloadForItemType(DRAWBRIDGE, t8)
    end)
    default2.Client:WaitFor("BridgeStateUpdate"):expect():Connect(function(p5) -- line: 105
        -- upvalues: p2 (copy)
        return p2:handleBridgeStateUpdate(p5.state, p5.position, p5.skin)
    end)
    CollectionService:GetInstanceAddedSignal("scaffold"):Connect(function(p6) -- line: 109
        -- upvalues: p2 (copy)
        p2:handleBridgeBlockAdded(p6)
    end)
end

function self.handleBridgeStateUpdate(p7, p8, p9, p10) -- line: 114
    p7:playBridgeSound(p8, p9, p10)
end

function self.playBridgeSound(_, p12, p13, p14) -- line: 117
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), BedwarsKitSkin (copy), t1 (copy), t2 (copy)
    local v17 = if p14 == BedwarsKitSkin.NUTCRACKER_BUILDER then t2 else t1

    AudioManager:playAudio(RandomUtil.fromList(unpack(v17[p12])), {
        rollOffMaxDistance = 100,
        position = p13,
        category = AudioCategory.EFFECTS
    })
end

function self.handleBridgeBlockAdded(p15, p16) -- line: 126
    p15:playBridgeBlockAddedEffect(p16)
end

function self.playBridgeBlockAddedEffect(_, p18) -- line: 129
    -- upvalues: RuntimeLib (copy), BlockEngine (copy), GreedyBlockHandler (copy), InOutSine (copy), CollectionService (copy), Workspace (copy), default (copy), BLOCK_SIZE (copy), ItemType (copy)
    if CollectionService:HasTag(p18, "falling-block") then
        return nil
    end

    local v20 = BlockEngine:getHandlerRegistry():getHandler(ItemType.SCAFFOLD)
    local v21 = v20:place(BlockEngine:getBlockPosition(p18.Position), 0)

    v21.Parent = Workspace

    local v22 = v21.Size / BLOCK_SIZE
    local v23 = default(0.1, InOutSine, function(p19) -- line: 142
        -- upvalues: v20 (copy), v21 (copy), v22 (copy), RuntimeLib (copy), GreedyBlockHandler (copy)
        if RuntimeLib.instanceof(v20, GreedyBlockHandler) then
            v20:resize(v21, v22 * (1.1 * p19))
        end
    end)

    task.spawn(function() -- line: 149
        -- upvalues: v21 (copy), v23 (copy)
        v23:Wait()
        v21:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
