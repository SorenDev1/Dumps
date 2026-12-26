-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out")
local BlockEngine, BreakBlockDamageType = out.BlockEngine, out.BreakBlockDamageType
local BlockHealthbar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "break", "block-healthbar").BlockHealthbar
local BlockHighlighter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "highlight", "block-highlighter").BlockHighlighter
local BlockSelectorMode = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "select", "block-selector").BlockSelectorMode
local out2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, AudioManager = out2.AudioCategory, out2.AnimationUtil, out2.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players, UserInputService, Workspace = services.ContextActionService, services.Players, services.UserInputService, services.Workspace
local ClientBlockEngine = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "block-engine", "client-block-engine").ClientBlockEngine
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "BlockRepair"
    end
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: BlockHealthbar (copy), BlockHighlighter (copy), BlockSelectorMode (copy), Maid (copy), ClientBlockEngine (copy)
    p1.maid = Maid.new()
    p1.highlightMaid = Maid.new()
    p1.cooldown = 0.3
    p1.blockHealthbar = BlockHealthbar.new(p1.cooldown)
    p1.range = 12
    p1.lastHitTime = 0
    p1.blockHighlighter = BlockHighlighter.new(ClientBlockEngine, BlockSelectorMode.SELECT)
    p1.blockHighlighter:setRange(p1.range)
    p1.blockHighlighter:setAllowHighlight(function(p2, _) -- line: 46
        -- upvalues: p1 (copy)
        return p1:canHighlight(p2)
    end)
    p1.blockHighlighter:setOnHighlight(function(p4, _) -- line: 49
        if p4 then
            return
        end

        return nil
    end)
    p1.blockHighlighter:setOnHighlightEnded(function() -- line: 54
        -- upvalues: p1 (copy)
        p1.highlightMaid:DoCleaning()
    end)
end

function self.canHighlight(_, p7) -- line: 58
    -- upvalues: getItemMeta (copy)
    if not p7 then
        return false
    end

    local block = getItemMeta(p7.Name).block

    if not block or block.noRegen then
        return false
    end

    return not p7:GetAttribute("NoBreak")
end

function self.repairBlock(p8, p9, p10) -- line: 74
    -- upvalues: BlockEngine (copy), BreakBlockDamageType (copy), BlockHealthbar (copy), AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), Players (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), getItemMeta (copy), default (copy), GameSound (copy)
    p8.lastHitTime = Workspace:GetServerTimeNow()
    AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.BUILDER_HAMMER_HIT), {
        fadeInTime = 0.02
    })

    local block = getItemMeta(p10.Name).block

    if block ~= nil then
        block = block.breakType
    end

    local FORTIFY_BLOCK = GameSound.FORTIFY_BLOCK

    if block == BreakBlockDamageType.STONE then
        FORTIFY_BLOCK = GameSound.STONE_BREAK
    elseif block == BreakBlockDamageType.WOOD then
        FORTIFY_BLOCK = GameSound.WOOD_BREAK
    elseif block ~= BreakBlockDamageType.DIRT and block == BreakBlockDamageType.WOOL then
        FORTIFY_BLOCK = GameSound.WOOL_BREAK
    end

    local v3 = default.Client:Get("RepairBlock"):CallServer({
        blockPosition = p9
    })

    AudioManager:playAudio(FORTIFY_BLOCK, {
        position = BlockEngine:getWorldPosition(p9),
        category = AudioCategory.EFFECTS
    })

    local v4 = BlockEngine:getStore():getBlockData(p9)
    local v5 = BlockHealthbar:getHealthKey(p10)
    local MaxHealth = p10:GetAttribute("MaxHealth")

    if v4 ~= nil then
        v4 = v4:GetAttribute(v5)
    end

    if v4 == nil then
        v4 = p10:GetAttribute("Health")
    end

    if MaxHealth == 0 or MaxHealth ~= MaxHealth or not MaxHealth or v3 == nil or v3 < 0 then
        return nil
    end

    p8.blockHealthbar:show({
        blockPosition = p9,
        blockInstance = p10,
        preHitHealth = v4,
        newHealth = math.min(v4 + v3, MaxHealth),
        maxHealth = MaxHealth
    })
end

function self.enable(p11) -- line: 132
    -- upvalues: BlockSelectorMode (copy), ContextActionService (copy), UserInputService (copy), Workspace (copy), ClientBlockEngine (copy)
    p11.blockHighlighter:enable()
    p11.maid:GiveTask(function() -- line: 134
        -- upvalues: p11 (copy)
        p11.blockHighlighter:disable()
    end)
    p11.maid:GiveTask(UserInputService.TouchTapInWorld:Connect(function(p12, p13) -- line: 138
        -- upvalues: p11 (copy), BlockSelectorMode (copy), Workspace (copy), ClientBlockEngine (copy)
        if p13 or p11.lastHitTime + p11.cooldown > Workspace:GetServerTimeNow() then
            return nil
        end

        local v7 = ClientBlockEngine:getBlockSelector():getMouseInfo(BlockSelectorMode.SELECT, {
            ray = Workspace.CurrentCamera:ViewportPointToRay(p12.X, p12.Y),
            range = p11.range
        })

        if (if v7 == nil then v7 else v7.target) and p11:canHighlight(v7.target.blockInstance) then
            p11:repairBlock(v7.target.blockRef.blockPosition, v7.target.blockInstance)
        end
    end))
    ContextActionService:BindAction("repair-block", function(_, p15, _) -- line: 162
        -- upvalues: p11 (copy), BlockSelectorMode (copy), Workspace (copy), ClientBlockEngine (copy)
        if p15 ~= Enum.UserInputState.Begin or p11.lastHitTime + p11.cooldown > Workspace:GetServerTimeNow() then
            return nil
        end

        local v8 = ClientBlockEngine:getBlockSelector():getMouseInfo(BlockSelectorMode.SELECT, {
            range = p11.range
        })

        if (if v8 == nil then v8 else v8.target) and p11:canHighlight(v8.target.blockInstance) then
            p11:repairBlock(v8.target.blockRef.blockPosition, v8.target.blockInstance)
        end
    end, false, Enum.UserInputType.MouseButton1)
    p11.maid:GiveTask(function() -- line: 184
        -- upvalues: ContextActionService (copy)
        ContextActionService:UnbindAction("repair-block")
    end)
end

function self.disable(p17) -- line: 188
    p17.maid:DoCleaning()
    p17.blockHealthbar:destroy()
end

return {
    BlockRepair = self
}
