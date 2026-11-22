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

    local v17 = table.create(#t7)

    for v18, v19 in t7 do
        local _ = v18 - 1

        v17[v18] = v19.Name
    end

    local Descendants = v7:GetDescendants()

    local function v20(p29) -- line: 174
        -- upvalues: p19 (copy), t4 (copy), v10 (copy), v17 (copy)
        local Children = p29:GetChildren()

        local function v21(p30) -- line: 176
            return p30:IsA("ParticleEmitter") or p30:IsA("Beam")
        end

        local v22

        for v23, v24 in Children do
            local _ = v23 - 1

            if v21(v24) == true then
                v22 = v24
                break
            end

            v22 = nil
        end

        if v22 ~= nil then
            local v25 = p29
            local v26 = p29

            while v26 do
                local Name = v26.Name

                if table.find(v17, Name) == nil then
                    v25 = v26
                    v26 = v26.Parent
                    continue
                end

                break
            end

            if v26 then
                local Name = v25.Name

                if table.find(v17, Name) == nil then
                    if t4[v25] ~= nil then
                        return nil
                    end

                    if v25:IsA("Attachment") then
                        local clone = v25:Clone()

                        clone.Parent = p19:FindFirstChild(v26.Name)
                        v10(v25, clone)
                    elseif v25:IsA("BasePart") then
                        local v27 = p19:FindFirstChild(v26.Name)

                        if not v27 then
                            return nil
                        end

                        local Parent = v25.Parent

                        if not Parent then
                            return nil
                        end

                        local clone = v25:Clone()
                        local v28 = Parent.CFrame * clone.CFrame:Inverse()

                        clone.CFrame = v27.CFrame * v28:Inverse()
                        clone.CanCollide = false
                        clone.CanQuery = false
                        clone.CanTouch = false
                        clone.Transparency = 1
                        clone.Parent = v27

                        local WeldConstraint = clone:FindFirstChildWhichIsA("WeldConstraint")

                        if WeldConstraint then
                            WeldConstraint.Part0 = clone
                            WeldConstraint.Part1 = v27
                        end

                        v10(v25, clone)
                    end
                end
            end
        else
            local Beam = if p29:IsA("ParticleEmitter") then p29.Parent else p29:IsA("Beam") and p29.Parent

            if Beam then
                local Name = p29.Parent.Name

                Beam = table.find(v17, Name) ~= nil
            end

            if Beam then
                local clone = p29:Clone()

                clone.Parent = p19:FindFirstChild(p29.Parent.Name)
                v10(p29, clone)
            end
        end
    end

    for v29, v30 in Descendants do
        v20(v30, v29 - 1, Descendants)
    end

    local function v31(p31) -- line: 259
        -- upvalues: p19 (copy), t4 (copy), v10 (copy), humanoidAttachments (copy)
        local v32, v33

        if not p31 or p31:IsDescendantOf(p19) then
            return p31
        else
            v32 = t4[p31]
            v33 = if v32 ~= nil then v32:IsA("Attachment") else v32
        end

        if v33 then
            return v32
        end

        local v35 = p31.Parent and p19:FindFirstChild(p31.Parent.Name)

        if not (if v35 == nil then v35 else v35:IsA("BasePart")) then
            return nil
        end

        local v36 = v35:FindFirstChild(p31.Name)

        if humanoidAttachments[p31.Name] ~= nil and (if v36 == nil then v36 else v36:IsA("Attachment")) then
            return v36
        end

        local clone = p31:Clone()

        clone.Parent = v35
        v10(p31, clone)

        return clone
    end

    for _, v37 in t5 do
        v37.Attachment0 = v31(v37.Attachment0)
        v37.Attachment1 = v31(v37.Attachment1)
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
        local v38 = Maid.new()

        p35:GiveTask(v38)

        local v39 = true
        local v40 = false

        p35:GiveTask(function() -- line: 313
            -- upvalues: v39 (ref)
            v39 = false
        end)

        local function v41() -- line: 316
            -- upvalues: p33 (copy), p34 (copy), v38 (copy), v39 (ref), v40 (ref), p32 (copy)
            if not v39 or v40 then
                return nil
            end

            v40 = true
            task.defer(function() -- line: 321
                -- upvalues: p33 (copy), p34 (copy), v38 (copy), v39 (ref), v40 (ref), p32 (copy)
                v40 = false

                if not v39 or p33.Character ~= p34 then
                    return nil
                end

                v38:DoCleaning()

                if not p34:FindFirstChildOfClass("Humanoid") then
                    return
                end

                p32:attachArmorTrim(p33, p34, v38)
            end)
        end

        for _, v43 in { "ArmorTrimType", "ArmorTrimColor", "ArmorTrimEffectRank", "ArmorTrimEffectType" } do
            p35:GiveTask(p33:GetAttributeChangedSignal(v43):Connect(v41))
        end

        p35:GiveTask(p34.ChildAdded:Connect(function(p36) -- line: 335
            -- upvalues: p33 (copy), p34 (copy), v38 (copy), v39 (ref), v40 (ref), p32 (copy)
            if not ((p36:IsA("Humanoid") or p36:IsA("BasePart")) and v39) or v40 then
                return
            end

            v40 = true
            task.defer(function() -- line: 321
                -- upvalues: p33 (copy), p34 (copy), v38 (copy), v39 (ref), v40 (ref), p32 (copy)
                v40 = false

                if not v39 or p33.Character ~= p34 then
                    return nil
                end

                v38:DoCleaning()

                if not p34:FindFirstChildOfClass("Humanoid") then
                    return
                end

                p32:attachArmorTrim(p33, p34, v38)
            end)
        end))

        if not v39 or v40 then
            return
        end

        v40 = true
        task.defer(function() -- line: 321
            -- upvalues: p33 (copy), p34 (copy), v38 (copy), v39 (ref), v40 (ref), p32 (copy)
            v40 = false

            if not v39 or p33.Character ~= p34 then
                return nil
            end

            v38:DoCleaning()

            if not p34:FindFirstChildOfClass("Humanoid") then
                return
            end

            p32:attachArmorTrim(p33, p34, v38)
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
