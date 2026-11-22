-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local MarketplaceService, Players = services.MarketplaceService, services.Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local DevProduct = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "devproduct").DevProduct
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "KitContractController"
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
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "KitContractController"
    p1.remotes = default.Client:GetNamespace("KitStat")
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: KnitController (copy), ClientStore (copy)
    KnitController.KnitStart(p2)
    p2.remotes:Get("UpdateKitStats"):Connect(function(p3) -- line: 33
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "LobbyUpdateAllKitStatsProfiles",
            kitStatsProfiles = p3.kitStatsProfiles
        })
    end)
end

function self.getKitContractProfile(p4, p5, p6) -- line: 40
    -- upvalues: RuntimeLib (copy), ClientStore (copy)
    if p6 then
        local v4 = p4.remotes:Get("GetKitContractProfile"):CallServerAsync(p5)

        v4:andThen(function(p7) -- line: 43
            -- upvalues: p5 (copy), ClientStore (copy)
            if p7 then
                ClientStore:dispatch({
                    type = "LobbySetKitContractProfile",
                    kit = p5,
                    kitContractProfile = p7
                })
            end
        end)

        return v4
    end

    local v5 = ClientStore:getState().Lobby.kitContractProfiles[p5]

    if v5 then
        return RuntimeLib.Promise.new(function(p8) -- line: 62
            -- upvalues: v5 (copy)
            return p8(v5)
        end)
    end

    local v6 = p4.remotes:Get("GetKitContractProfile"):CallServerAsync(p5)

    v6:andThen(function(p9) -- line: 43
        -- upvalues: p5 (copy), ClientStore (copy)
        if p9 then
            ClientStore:dispatch({
                type = "LobbySetKitContractProfile",
                kit = p5,
                kitContractProfile = p9
            })
        end
    end)

    return v6
end

function self.getKitStats(p10, p11, p12) -- line: 70
    -- upvalues: RuntimeLib (copy), ClientStore (copy)
    if p12 then
        local v7 = p10.remotes:Get("GetKitStats"):CallServerAsync(p11)

        v7:andThen(function(p13) -- line: 73
            -- upvalues: p11 (copy), ClientStore (copy)
            if p13 then
                ClientStore:dispatch({
                    type = "LobbySetKitStatsProfile",
                    kit = p11,
                    kitStatsProfile = p13
                })
            end
        end)

        return v7
    end

    local v8 = ClientStore:getState().Lobby.kitStatsProfiles[p11]

    if v8 then
        return RuntimeLib.Promise.new(function(p14) -- line: 92
            -- upvalues: v8 (copy)
            return p14(v8)
        end)
    end

    local v9 = p10.remotes:Get("GetKitStats"):CallServerAsync(p11)

    v9:andThen(function(p15) -- line: 73
        -- upvalues: p11 (copy), ClientStore (copy)
        if p15 then
            ClientStore:dispatch({
                type = "LobbySetKitStatsProfile",
                kit = p11,
                kitStatsProfile = p15
            })
        end
    end)

    return v9
end

function self.getKitsStats(p16, p17, p18) -- line: 100
    -- upvalues: RuntimeLib (copy), v1 (copy), ClientStore (copy)
    if p18 then
        local v10 = p16.remotes:Get("GetKitsStats"):CallServerAsync(p17)

        v10:andThen(function(p19) -- line: 103
            -- upvalues: v1 (copy), ClientStore (copy)
            local v11 = v1.entries(p19)

            local function v12(p20) -- line: 105
                -- upvalues: ClientStore (copy)
                ClientStore:dispatch({
                    type = "LobbySetKitStatsProfile",
                    kit = p20[1],
                    kitStatsProfile = p20[2]
                })
            end

            for v15, v16 in v11 do
                local _ = v15 - 1

                ClientStore:dispatch({
                    type = "LobbySetKitStatsProfile",
                    kit = v16[1],
                    kitStatsProfile = v16[2]
                })
            end
        end)

        return v10
    end

    local t4 = {}

    for v19, v20 in p17 do
        local _ = v19 - 1
        local v21 = ClientStore:getState().Lobby.kitStatsProfiles[v20]

        if v21 then
            t4[v20] = v21
        end
    end

    local n1 = 0

    for _ in t4 do
        n1 += 1
    end

    if n1 == #p17 then
        return RuntimeLib.Promise.new(function(p21) -- line: 147
            -- upvalues: t4 (copy)
            return p21(t4)
        end)
    end

    local v22 = v1.keys(t4)
    local t5 = {}
    local n2 = 0

    for v23, v24 in p17 do
        local _ = v23 - 1

        if table.find(v22, v24) == nil == true then
            n2 += 1
            t5[n2] = v24
        end
    end

    local all = RuntimeLib.Promise.all
    local v25 = RuntimeLib.Promise.new(function(p22) -- line: 169
        -- upvalues: t4 (copy)
        return p22(t4)
    end)
    local v26 = p16.remotes:Get("GetKitsStats"):CallServerAsync(t5)

    v26:andThen(function(p23) -- line: 103
        -- upvalues: v1 (copy), ClientStore (copy)
        local v27 = v1.entries(p23)

        local function v28(p24) -- line: 105
            -- upvalues: ClientStore (copy)
            ClientStore:dispatch({
                type = "LobbySetKitStatsProfile",
                kit = p24[1],
                kitStatsProfile = p24[2]
            })
        end

        for v31, v32 in v27 do
            local _ = v31 - 1

            ClientStore:dispatch({
                type = "LobbySetKitStatsProfile",
                kit = v32[1],
                kitStatsProfile = v32[2]
            })
        end
    end)

    return all({ v25, v26 }):andThen(function(p25) -- line: 172
        local v35 = p25[1]
        local v36 = p25[2]
        local t6 = {}

        for v37, v38 in v35 do
            t6[v37] = v38
        end

        for v39, v40 in v36 do
            t6[v39] = v40
        end

        return t6
    end)
end

function self.promptPurchaseToContract(_, p27) -- line: 188
    -- upvalues: MarketplaceService (copy), Players (copy), DevProduct (copy), default (copy)
    default.Client:Get("AttemptKitContractPurchase"):SendToServer({
        kit = p27
    })
    MarketplaceService:PromptProductPurchase(Players.LocalPlayer, DevProduct.KIT_CONTRACT)
end

KnitClient.CreateController(self.new())

return nil
