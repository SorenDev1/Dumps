-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, MarketplaceService, Players, ReplicatedStorage = services.CollectionService, services.MarketplaceService, services.Players, services.ReplicatedStorage
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local getArmorTrimTierDevProduct = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-dev-products").getArmorTrimTierDevProduct
local getArmorTrimEffect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-effect-definition").getArmorTrimEffect
local ArmorTrimEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-effect-type").ArmorTrimEffectType
local ArmorTrimMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-meta").ArmorTrimMeta
local ArmorTrimEffectRankMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-rank").ArmorTrimEffectRankMeta
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local humanoidAttachments = RuntimeLib.import(script, script.Parent, "roblox-humanoid-attachments").humanoidAttachments
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "ArmorTrimController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ArmorTrimController"
    p1.armorTrimsHooked = false
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: KnitClient (copy), ClientSyncEvents (copy), KnitController (copy), ClientStore (copy), MatchState (copy), default (copy), PlaceUtil (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("UpdatedArmorTrimConfig "):Connect(function(p3) -- line: 44
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "SetArmorTrimData",
            allKitProgress = p3.progress,
            effectUnlocks = p3.effectUnlocks,
            allKitXpPotential = p3.xpPotential,
            selectedArmorTrimConfigs = p3.configs
        })
    end)

    if PlaceUtil.isGameServer() then
        if KnitClient.Controllers.MatchController:getMatchState() == MatchState.RUNNING then
            p2:hookArmorTrim()
        else
            ClientSyncEvents.MatchStateChange:connect(function(p4) -- line: 59
                -- upvalues: p2 (copy), MatchState (copy)
                if p4.matchState == MatchState.RUNNING then
                    p2:hookArmorTrim()
                end
            end)
        end
    end
end

function self.equipArmorTrimConfig(_, p6, p7, p8, p9) -- line: 67
    -- upvalues: default (copy)
    default.Client:Get("SetSelectedArmorTrimConfig"):SendToServer({
        kit = p6,
        trim = p7,
        color = p8,
        effectType = p9
    })
end

function self.promptPurchaseToTier(_, p11, p12, p13) -- line: 75
    -- upvalues: MarketplaceService (copy), Players (copy), getArmorTrimTierDevProduct (copy), default (copy)
    default.Client:Get("AttemptArmorTrimPurchaseTier"):SendToServer({
        armorTrimType = p11,
        kit = p12
    })

    local v3 = getArmorTrimTierDevProduct(p13)

    MarketplaceService:PromptProductPurchase(Players.LocalPlayer, v3)
end

function self.attachArmorTrim(p14, p15, p16, p17) -- line: 83
    local ArmorTrimEffectRank = p15:GetAttribute("ArmorTrimEffectRank")
    local ArmorTrimType = p15:GetAttribute("ArmorTrimType")
    local ArmorTrimColor = p15:GetAttribute("ArmorTrimColor")
    local ArmorTrimEffectType = p15:GetAttribute("ArmorTrimEffectType")

    if ArmorTrimEffectRank == nil or ArmorTrimType == nil then
        return nil
    end

    p14:attachArmorTrimEffects(p16, ArmorTrimType, ArmorTrimColor, ArmorTrimEffectRank, ArmorTrimEffectType, p17)
end

function self.attachArmorTrimEffects(_, p19, p20, p21, p22, p23, p24) -- line: 93
    -- upvalues: CollectionService (copy), Players (copy), ReplicatedStorage (copy), getArmorTrimEffect (copy), ArmorTrimEffectType (copy), ArmorTrimMeta (copy), ArmorTrimEffectRankMeta (copy), humanoidAttachments (copy)
    local tier = ArmorTrimEffectRankMeta[p22].tier
    local effects = ArmorTrimMeta[p20].effects
    local v4 = if effects == nil then effects else effects.definition
    local v5 = if p23 ~= nil then p23 elseif v4 ~= nil then getArmorTrimEffect(v4, p21) else nil
    local v6 = effects and v5

    if v6 then
        local tierOverrides = effects.tierOverrides

        v6 = table.find(tierOverrides, p22) ~= nil
    end

    local v7

    if v6 then
        local v8 = ReplicatedStorage.Assets.ArmorTrimEffects:FindFirstChild(v5)

        if v8 ~= nil then
            v8 = v8:FindFirstChild(tier)
        end

        v7 = v8
    end

    if v7 == nil then
        local v9 = ReplicatedStorage.Assets.ArmorTrimEffects:FindFirstChild(ArmorTrimEffectType.DEFAULT)

        if v9 ~= nil then
            v9 = v9:FindFirstChild(tier)
        end

        v7 = v9
    end

    if not v7 then
        return nil
    end

    local t4 = {}
    local t5 = {}

    local function v10(p25, p26) -- line: 128
        -- upvalues: p19 (copy), p24 (copy), t4 (copy), t5 (copy), CollectionService (copy), Players (copy)
        t4[p25] = p26

        if p24 ~= nil then
            p24:GiveTask(p26)
        end

        local t6 = {
            p26
        }
        local v11 = #t6
        local Descendants = p26:GetDescendants()

        table.move(Descendants, 1, #Descendants, v11 + 1, t6)

        for _, v12 in t6 do
            if v12:IsA("Beam") then
                table.insert(t5, v12)
            end

            if p19 == Players.LocalPlayer.Character and (v12:IsA("ParticleEmitter") or v12:IsA("Beam")) then
                CollectionService:AddTag(v12, "FirstPersonHidden")
            end
        end
    end

    local Children = p19:GetChildren()

    local function v13(p27) -- line: 150
        return p27:IsA("BasePart")
    end

    local t7 = {}
    local n1 = 0

    for v14, v15 in Children do
        local _ = v14 - 1

        if v15:IsA("BasePart") == true then
            n1 += 1
            t7[n1] = v15
        end
    end

    local function v16(p28) -- line: 163
        return p28.Name
    end

    local v18 = table.create(#t7)

    for v19, v20 in t7 do
        local _ = v19 - 1

        v18[v19] = v20.Name
    end

    local Descendants = v7:GetDescendants()

    local function v21(p29) -- line: 174
        -- upvalues: p19 (copy), t4 (copy), v10 (copy), v18 (copy)
        local Children = p29:GetChildren()

        local function v22(p30) -- line: 176
            return p30:IsA("ParticleEmitter") or p30:IsA("Beam")
        end

        local v23

        for v24, v25 in Children do
            local _ = v24 - 1

            if v22(v25) == true then
                v23 = v25
                break
            end

            v23 = nil
        end

        if v23 ~= nil then
            local v26 = p29
            local v27 = p29

            while v27 do
                local Name = v27.Name

                if table.find(v18, Name) == nil then
                    v26 = v27
                    v27 = v27.Parent
                    continue
                end

                break
            end

            if v27 then
                local Name = v26.Name

                if table.find(v18, Name) == nil then
                    if t4[v26] ~= nil then
                        return nil
                    end

                    if v26:IsA("Attachment") then
                        local clone = v26:Clone()

                        clone.Parent = p19:FindFirstChild(v27.Name)
                        v10(v26, clone)
                    elseif v26:IsA("BasePart") then
                        local v28 = p19:FindFirstChild(v27.Name)

                        if not v28 then
                            return nil
                        end

                        local Parent = v26.Parent

                        if not Parent then
                            return nil
                        end

                        local clone = v26:Clone()
                        local v29 = Parent.CFrame * clone.CFrame:Inverse()

                        clone.CFrame = v28.CFrame * v29:Inverse()
                        clone.CanCollide = false
                        clone.CanQuery = false
                        clone.CanTouch = false
                        clone.Transparency = 1
                        clone.Parent = v28

                        local WeldConstraint = clone:FindFirstChildWhichIsA("WeldConstraint")

                        if WeldConstraint then
                            WeldConstraint.Part0 = clone
                            WeldConstraint.Part1 = v28
                        end

                        v10(v26, clone)
                    end
                end
            end
        else
            local Beam = if p29:IsA("ParticleEmitter") then p29.Parent else p29:IsA("Beam") and p29.Parent

            if Beam then
                local Name = p29.Parent.Name

                Beam = table.find(v18, Name) ~= nil
            end

            if Beam then
                local clone = p29:Clone()

                clone.Parent = p19:FindFirstChild(p29.Parent.Name)
                v10(p29, clone)
            end
        end
    end

    for v30, v31 in Descendants do
        v21(v31, v30 - 1, Descendants)
    end

    local function v32(p31) -- line: 259
        -- upvalues: p19 (copy), t4 (copy), v10 (copy), humanoidAttachments (copy)
        local v33, v34

        if not p31 or p31:IsDescendantOf(p19) then
            return p31
        else
            v33 = t4[p31]
            v34 = if v33 ~= nil then v33:IsA("Attachment") else v33
        end

        if v34 then
            return v33
        end

        local v36 = p31.Parent and p19:FindFirstChild(p31.Parent.Name)

        if not (if v36 == nil then v36 else v36:IsA("BasePart")) then
            return nil
        end

        local v37 = v36:FindFirstChild(p31.Name)

        if humanoidAttachments[p31.Name] ~= nil and (if v37 == nil then v37 else v37:IsA("Attachment")) then
            return v37
        end

        local clone = p31:Clone()

        clone.Parent = v36
        v10(p31, clone)

        return clone
    end

    for _, v38 in t5 do
        v38.Attachment0 = v32(v38.Attachment0)
        v38.Attachment1 = v32(v38.Attachment1)
    end
end

function self.hookArmorTrim(p32) -- line: 303
    -- upvalues: WatchCharacter (copy), Maid (copy)
    if p32.armorTrimsHooked then
        return nil
    end

    p32.armorTrimsHooked = true
    WatchCharacter(function(p33, p34, p35) -- line: 308
        -- upvalues: p32 (copy), Maid (copy)
        local v39 = Maid.new()

        p35:GiveTask(v39)

        local v40 = true
        local v41 = false

        p35:GiveTask(function() -- line: 313
            -- upvalues: v40 (ref)
            v40 = false
        end)

        local function v42() -- line: 316
            -- upvalues: p33 (copy), p34 (copy), v39 (copy), v40 (ref), v41 (ref), p32 (copy)
            if not v40 or v41 then
                return nil
            end

            v41 = true
            task.defer(function() -- line: 321
                -- upvalues: p33 (copy), p34 (copy), v39 (copy), v40 (ref), v41 (ref), p32 (copy)
                v41 = false

                if not v40 or p33.Character ~= p34 then
                    return nil
                end

                v39:DoCleaning()

                if not p34:FindFirstChildOfClass("Humanoid") then
                    return
                end

                p32:attachArmorTrim(p33, p34, v39)
            end)
        end

        for _, v44 in { "ArmorTrimType", "ArmorTrimColor", "ArmorTrimEffectRank", "ArmorTrimEffectType" } do
            p35:GiveTask(p33:GetAttributeChangedSignal(v44):Connect(v42))
        end

        p35:GiveTask(p34.ChildAdded:Connect(function(p36) -- line: 335
            -- upvalues: p33 (copy), p34 (copy), v39 (copy), v40 (ref), v41 (ref), p32 (copy)
            if not ((p36:IsA("Humanoid") or p36:IsA("BasePart")) and v40) or v41 then
                return
            end

            v41 = true
            task.defer(function() -- line: 321
                -- upvalues: p33 (copy), p34 (copy), v39 (copy), v40 (ref), v41 (ref), p32 (copy)
                v41 = false

                if not v40 or p33.Character ~= p34 then
                    return nil
                end

                v39:DoCleaning()

                if not p34:FindFirstChildOfClass("Humanoid") then
                    return
                end

                p32:attachArmorTrim(p33, p34, v39)
            end)
        end))

        if not v40 or v41 then
            return
        end

        v41 = true
        task.defer(function() -- line: 321
            -- upvalues: p33 (copy), p34 (copy), v39 (copy), v40 (ref), v41 (ref), p32 (copy)
            v41 = false

            if not v40 or p33.Character ~= p34 then
                return nil
            end

            v39:DoCleaning()

            if not p34:FindFirstChildOfClass("Humanoid") then
                return
            end

            p32:attachArmorTrim(p33, p34, v39)
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
