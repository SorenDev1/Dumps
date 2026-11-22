-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContentProvider, MaterialService, Workspace = services.ContentProvider, services.MaterialService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "PreloadController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 32
    -- upvalues: v1 (copy), KnitController (copy), ItemType (copy)
    KnitController.constructor(p1)
    p1.Name = "PreloadController"
    p1.itemPreloads = {}

    for _, v4 in v1.values(ItemType) do
        p1.itemPreloads[v4] = {}
    end
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: MaterialService (copy), ClientSyncEvents (copy), KnitController (copy), getItemMeta (copy)
    KnitController.KnitStart(p2)
    MaterialService.ChildAdded:Connect(function(p3) -- line: 44
        -- upvalues: p2 (copy)
        if p3:IsA("MaterialVariant") then
            p2:preloadMaterialVariant(p3)
        end
    end)

    for _, child in MaterialService:GetChildren() do
        if child:IsA("MaterialVariant") then
            p2:preloadMaterialVariant(child)
        end
    end

    ClientSyncEvents.ItemAdded:connect(function(p4) -- line: 54
        -- upvalues: p2 (copy), getItemMeta (copy)
        local v5 = p2.itemPreloads[p4.item.Name]
        local v6 = getItemMeta(p4.item.Name)
        local block = v6.block

        if block ~= nil then
            block = block.greedyMesh
        end

        if block then
            p2:runPreload({
                imageIds = v6.block.greedyMesh.textures
            })
        end

        if #v5 == 0 then
            return nil
        end

        task.spawn(function() -- line: 71
            -- upvalues: v5 (copy), p2 (copy)
            for _, v7 in v5 do
                p2:runPreload(v7)
            end
        end)
    end)
end

function self.preloadMaterialVariant(_, p6) -- line: 78
    -- upvalues: make (copy), Workspace (copy)
    local v8 = make("Part", {
        Name = "PreloadMaterial",
        CanCollide = false,
        CanQuery = false,
        Anchored = true,
        Size = Vector3.new(0, 0, 0),
        Material = Enum.Material.Fabric,
        MaterialVariant = p6.Name
    })
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera.CFrame * Vector3.new(0, 0, -80)
    end

    v8.Position = if CurrentCamera == nil then Vector3.new(0, 0, 0) else CurrentCamera
    v8.Parent = Workspace
    task.delay(5, function() -- line: 100
        -- upvalues: v8 (copy)
        v8:Destroy()
    end)
end

function self.preloadForItemType(p7, p8, p9) -- line: 104
    table.insert(p7.itemPreloads[p8], p9)
end

function self.runPreload(_, p11) -- line: 111
    -- upvalues: RuntimeLib (copy), KnitClient2 (copy), make (copy), ContentProvider (copy), GameAnimationUtil (copy), getQueueMeta (copy)
    if p11.loadOnGameTypes then
        local v10, v11 = KnitClient2.Controllers.MatchController:getQueueTypeAsync():await()
        local loadOnGameTypes

        if v10 then
            local v12 = getQueueMeta(v11)

            loadOnGameTypes = p11.loadOnGameTypes

            if loadOnGameTypes ~= nil then
                local game = v12.game

                loadOnGameTypes = table.find(loadOnGameTypes, game) ~= nil
            end

            if not loadOnGameTypes then
                return nil
            end
        end
    end

    if p11.instances ~= nil then
        task.spawn(function() -- line: 127
            -- upvalues: p11 (copy), ContentProvider (copy)
            ContentProvider:PreloadAsync(p11.instances)
        end)
    end

    if p11.callback ~= nil then
        local callback = p11.callback

        task.spawn(function() -- line: 133
            -- upvalues: callback (copy)
            callback()
        end)
    end

    if p11.sounds ~= nil then
        task.spawn(function() -- line: 138
            -- upvalues: p11 (copy), RuntimeLib (copy), ContentProvider (copy)
            local sounds = p11.sounds

            local function v13(p12) -- line: 140
                local AudioPlayer = Instance.new("AudioPlayer")

                AudioPlayer.Asset = p12
                AudioPlayer:SetAttribute("AudioPreloadOnly", true)

                return AudioPlayer
            end

            local v14 = table.create(#sounds)

            for v15, v16 in sounds do
                local _ = v15 - 1
                local AudioPlayer = Instance.new("AudioPlayer")

                AudioPlayer.Asset = v16
                AudioPlayer:SetAttribute("AudioPreloadOnly", true)
                v14[v15] = AudioPlayer
            end

            RuntimeLib.try(function() -- line: 153
                -- upvalues: v14 (copy), ContentProvider (copy)
                ContentProvider:PreloadAsync(v14)
            end, nil, function() -- line: 155
                -- upvalues: v14 (copy)
                for _, v17 in v14 do
                    v17:Destroy()
                end
            end)
        end)
    end

    if p11.animations ~= nil then
        task.spawn(function() -- line: 163
            -- upvalues: p11 (copy), ContentProvider (copy), GameAnimationUtil (copy)
            local animations = p11.animations

            local function v18(p13) -- line: 166
                -- upvalues: GameAnimationUtil (copy)
                return GameAnimationUtil:getAnimation(p13)
            end

            local v19 = table.create(#animations)

            for v20, v21 in animations do
                local _ = v20 - 1

                v19[v20] = GameAnimationUtil:getAnimation(v21)
            end

            ContentProvider:PreloadAsync(v19)
        end)
    end

    if p11.imageIds ~= nil then
        task.spawn(function() -- line: 179
            -- upvalues: p11 (copy), RuntimeLib (copy), make (copy), ContentProvider (copy)
            local imageIds = p11.imageIds

            local function v22(p14) -- line: 181
                -- upvalues: make (copy)
                return make("ImageLabel", {
                    Image = p14
                })
            end

            local v23 = table.create(#imageIds)

            for v24, v25 in imageIds do
                local _ = v24 - 1

                v23[v24] = make("ImageLabel", {
                    Image = v25
                })
            end

            RuntimeLib.try(function() -- line: 193
                -- upvalues: v23 (copy), ContentProvider (copy)
                ContentProvider:PreloadAsync(v23)
            end, nil, function() -- line: 195
                -- upvalues: v23 (copy)
                for _, v26 in v23 do
                    v26:Destroy()
                end
            end)
        end)
    end
end

KnitClient.CreateController(self.new())

return nil
