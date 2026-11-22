-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local BlockHighlighter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "highlight", "block-highlighter").BlockHighlighter
local BlockSelectorMode = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "select", "block-selector").BlockSelectorMode
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players, UserInputService, Workspace = services.ContextActionService, services.Players, services.UserInputService, services.Workspace
local ItemViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "inventory", "ui", "item-viewport").ItemViewport
local ClientBlockEngine = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "block-engine", "client-block-engine").ClientBlockEngine
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BuilderUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "builder", "builder-util").BuilderUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "BlockFortifier"
    end
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: BlockHighlighter (copy), BlockSelectorMode (copy), Maid (copy), src (copy), default (copy), Players (copy), ItemViewport (copy), ClientBlockEngine (copy), BuilderUtil (copy), getItemMeta (copy), default2 (copy), Theme (copy)
    p1.maid = Maid.new()
    p1.highlightMaid = Maid.new()
    p1.costGuiRef = src.createRef()
    p1.blockHighlighter = BlockHighlighter.new(ClientBlockEngine, BlockSelectorMode.SELECT)
    p1.blockHighlighter:setRange(BuilderUtil.FORTIFY_RANGE)
    p1.blockHighlighter:setAllowHighlight(function(p2, _) -- line: 43
        -- upvalues: p1 (copy)
        return p1:canHighlight(p2)
    end)
    p1.blockHighlighter:setOnHighlight(function(p4, _) -- line: 46
        -- upvalues: p1 (copy), Maid (copy), src (copy), default (copy), Players (copy), ItemViewport (copy), BuilderUtil (copy), getItemMeta (copy), Theme (copy)
        if not p4 then
            return nil
        end

        local v3 = Color3.fromRGB(155, 155, 155)
        local drawBridgeSource = getItemMeta(p4.Name).drawBridgeSource

        if drawBridgeSource ~= 0 and drawBridgeSource == drawBridgeSource and drawBridgeSource ~= "" and drawBridgeSource then
            local v4 = Maid.new()

            p1.highlightMaid:GiveTask(v4)

            local function v5() -- line: 57
                -- upvalues: p4 (copy), v3 (copy), v4 (copy), p1 (copy), src (copy), default (copy), Players (copy), Theme (copy)
                v4:DoCleaning()

                local BridgeExtended = p4:GetAttribute("BridgeExtended")

                if BridgeExtended == nil then
                    BridgeExtended = false
                end

                local BridgeActive = p4:GetAttribute("BridgeActive")

                if BridgeActive == nil then
                    BridgeActive = false
                end

                local v7 = src.createElement("BillboardGui", {
                    [src.Ref] = p1.costGuiRef,
                    Adornee = p4,
                    Size = UDim2.new(2, 0, 2, 0),
                    StudsOffsetWorldSpace = Vector3.new(0, 4, 0),
                    AlwaysOnTop = true
                }, {
                    src.createElement("Frame", {
                        BackgroundTransparency = 0.7,
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, 0, 1, 0),
                        BackgroundColor3 = if BridgeActive then v3 elseif BridgeExtended then Theme.mcRed else Theme.mcGreen
                    }, {
                        src.createElement("UICorner", {
                            CornerRadius = UDim.new(0.05, 0)
                        }),
                        src.createElement("TextLabel", {
                            Font = "RobotoMono",
                            RichText = true,
                            TextScaled = true,
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Text = "<b>" .. (if BridgeActive then "Working " elseif BridgeExtended then "Disable " else "Enable ") .. "</b>",
                            TextColor3 = Color3.fromRGB(255, 255, 255),
                            Size = UDim2.fromScale(0.9, 0.4),
                            Position = UDim2.fromScale(0.5, 0.5),
                            AnchorPoint = Vector2.new(0.5, 0.5)
                        })
                    })
                })
                local v8 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

                if not v8 then
                    default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

                    return nil
                end

                p1.costHandle = src.mount(v7, v8)
                v4:GiveTask(function() -- line: 105
                    -- upvalues: p1 (copy), src (copy)
                    if p1.costHandle then
                        src.unmount(p1.costHandle)
                    end

                    local v9 = p1.costGuiRef:getValue()

                    if v9 ~= nil then
                        v9:Destroy()
                    end
                end)
            end

            v5()
            p1.highlightMaid:GiveTask(p4:GetAttributeChangedSignal("BridgeActive"):Connect(function() -- line: 116
                -- upvalues: v5 (copy)
                v5()
            end))
            p1.highlightMaid:GiveTask(p4:GetAttributeChangedSignal("BridgeExtended"):Connect(function() -- line: 119
                -- upvalues: v5 (copy)
                v5()
            end))

            return nil
        end

        local v10 = if p1:hasEnoughMaterialsToUpgrade(p4.Name) then v3 else Theme.mcRed
        local v11 = BuilderUtil.getFortificationCost(p4.Name)

        if not v11 then
            return
        end

        local v12 = src.createElement("BillboardGui", {
            [src.Ref] = p1.costGuiRef,
            Adornee = p4,
            Size = UDim2.new(2, 0, 2, 0),
            StudsOffsetWorldSpace = Vector3.new(0, 4, 0),
            AlwaysOnTop = true
        }, {
            src.createElement("Frame", {
                BackgroundTransparency = 0.7,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundColor3 = v10
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.05, 0)
                }),
                src.createElement(ItemViewport, {
                    IgnoreInitialPop = true,
                    DisplayOneAmount = true,
                    ItemType = v11[1].currency,
                    Amount = v11[1].amount
                })
            })
        })
        local v13 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if not v13 then
            default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

            return nil
        end

        p1.costHandle = src.mount(v12, v13)
        p1.highlightMaid:GiveTask(function() -- line: 160
            -- upvalues: p1 (copy)
            local v14 = p1.costGuiRef:getValue()

            if v14 ~= nil then
                v14:Destroy()
            end
        end)
    end)
    p1.blockHighlighter:setOnHighlightEnded(function() -- line: 168
        -- upvalues: p1 (copy)
        p1.highlightMaid:DoCleaning()
    end)
    default2.Client:WaitFor("BlockFortified"):andThen(function(p6) -- line: 172
        -- upvalues: p1 (copy)
        return p6:Connect(function(p7, p8) -- line: 173
            -- upvalues: p1 (copy)
            p1:playFortifyEffect(p7, p8)
        end)
    end)
end

function self.hasEnoughMaterialsToUpgrade(_, p10) -- line: 179
    -- upvalues: Players (copy), BuilderUtil (copy), InventoryUtil (copy), getItemMeta (copy)
    local drawBridgeSource = getItemMeta(p10).drawBridgeSource

    if drawBridgeSource ~= 0 and drawBridgeSource == drawBridgeSource and drawBridgeSource ~= "" and drawBridgeSource then
        return true
    end

    local v15 = BuilderUtil.getFortificationCost(p10)

    if not v15 then
        return false
    end

    for _, v16 in v15 do
        if not InventoryUtil.hasEnough(Players.LocalPlayer, v16.currency, v16.amount) then
            return false
        end
    end

    return true
end

function self.playFortifyEffect(_, p12, p13) -- line: 196
    -- upvalues: BlockEngine (copy), AudioManager (copy), Players (copy), GameSound (copy)
    if not (Players.LocalPlayer:DistanceFromCharacter(BlockEngine:getWorldPosition(p13)) < 50) then
        return
    end

    AudioManager:playAudio(GameSound.FORTIFY_BLOCK, {
        position = if Players.LocalPlayer == p12 then nil else BlockEngine:getWorldPosition(p13)
    })
end

function self.canHighlight(_, p15) -- line: 203
    -- upvalues: BuilderUtil (copy), getItemMeta (copy)
    if not p15 then
        return false
    end

    local drawBridgeSource = getItemMeta(p15.Name).drawBridgeSource

    if drawBridgeSource ~= 0 and drawBridgeSource == drawBridgeSource and drawBridgeSource ~= "" and drawBridgeSource then
        return true
    end

    local v17 = if p15 == nil then p15 else p15:GetAttribute("PlacedByUserId")

    if v17 ~= 0 and v17 == v17 and v17 and v17 ~= 0 then
        local v18 = p15 ~= nil and p15:GetAttribute("Fortified") ~= true and BuilderUtil.getFortificationCost(p15.Name) ~= nil

        return v18
    end

    return false
end

function self.fortifyBlock(p16, p17) -- line: 221
    -- upvalues: RuntimeLib (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), default2 (copy)
    GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.BUILDER_HAMMER_HIT, {
        fadeInTime = 0.02,
        fadeSamePriorityTracks = false
    })
    p16:playFortifyEffect(Players.LocalPlayer, p17)
    RuntimeLib.try(function() -- line: 227
        -- upvalues: p17 (copy), default2 (copy)
        default2.Client:Get("FortifyBlock"):SendToServer(p17)
    end, function(p18) -- line: 229
        warn("Failed block placement:", p18)
    end)
end

function self.enable(p19) -- line: 233
    -- upvalues: BlockSelectorMode (copy), ContextActionService (copy), UserInputService (copy), Workspace (copy), ClientBlockEngine (copy)
    p19.blockHighlighter:enable()
    p19.maid:GiveTask(function() -- line: 235
        -- upvalues: p19 (copy)
        p19.blockHighlighter:disable()
    end)
    p19.maid:GiveTask(UserInputService.TouchTapInWorld:Connect(function(p20, p21) -- line: 239
        -- upvalues: p19 (copy), BlockSelectorMode (copy), Workspace (copy), ClientBlockEngine (copy)
        if p21 then
            return nil
        end

        local v19 = ClientBlockEngine:getBlockSelector():getMouseInfo(BlockSelectorMode.SELECT, {
            ray = Workspace.CurrentCamera:ViewportPointToRay(p20.X, p20.Y)
        })

        if (if v19 == nil then v19 else v19.target) and p19:canHighlight(v19.target.blockInstance) and p19:hasEnoughMaterialsToUpgrade(v19.target.blockInstance.Name) then
            p19:fortifyBlock(v19.target.blockRef.blockPosition)
        end
    end))
    ContextActionService:BindAction("fortify-block", function(_, p23, _) -- line: 261
        -- upvalues: p19 (copy), BlockSelectorMode (copy), ClientBlockEngine (copy)
        if p23 ~= Enum.UserInputState.Begin then
            return nil
        end

        local v20 = ClientBlockEngine:getBlockSelector():getMouseInfo(BlockSelectorMode.SELECT)

        if (if v20 == nil then v20 else v20.target) and p19:canHighlight(v20.target.blockInstance) and p19:hasEnoughMaterialsToUpgrade(v20.target.blockInstance.Name) then
            p19:fortifyBlock(v20.target.blockRef.blockPosition)
        end
    end, false, Enum.UserInputType.MouseButton1)
    p19.maid:GiveTask(function() -- line: 280
        -- upvalues: ContextActionService (copy)
        ContextActionService:UnbindAction("fortify-block")
    end)
end

function self.disable(p25) -- line: 284
    p25.maid:DoCleaning()
end

return {
    BlockFortifier = self
}
