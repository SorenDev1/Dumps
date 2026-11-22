-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local MaterialService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").MaterialService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClanHqSkyboxType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "hq", "clan-hq-types").ClanHqSkyboxType
local LobbyEnvironment = RuntimeLib.import(script, script.Parent, "environments", "lobby-environment").LobbyEnvironment
local VoidLobbyEnvironment = RuntimeLib.import(script, script.Parent, "environments", "void-lobby-environment").VoidLobbyEnvironment
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "LobbyLightingController"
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
    p1.Name = "LobbyLightingController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: KnitClient (copy), KnitController (copy), LobbyEnvironment (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.EnvironmentController:setupEnvironment(LobbyEnvironment)
    p2:setupDefaultMaterials()
end

function self.setupEnvironment(p3, p4) -- line: 32
    -- upvalues: KnitClient (copy), ClanHqSkyboxType (copy), LobbyEnvironment (copy), VoidLobbyEnvironment (copy)
    KnitClient.Controllers.EnvironmentController:cleanupEnvironment()

    if p4 == ClanHqSkyboxType.VOID_SKYBOX then
        KnitClient.Controllers.EnvironmentController:setupEnvironment(VoidLobbyEnvironment)
    else
        if p4 == ClanHqSkyboxType.DEFAULT then
        end

        KnitClient.Controllers.EnvironmentController:setupEnvironment(LobbyEnvironment)
    end

    p3:setupDefaultMaterials()
end

function self.setupDefaultMaterials(_) -- line: 48
    -- upvalues: MaterialService (copy)
    MaterialService:SetBaseMaterialOverride(Enum.Material.Ground, "Ground V2")
    MaterialService:SetBaseMaterialOverride(Enum.Material.Ground, "Groundconcrete")
    MaterialService:SetBaseMaterialOverride(Enum.Material.Concrete, "TilesStylized")
    MaterialService:SetBaseMaterialOverride(Enum.Material.Concrete, "M Clay")
    MaterialService:SetBaseMaterialOverride(Enum.Material.Wood, "M Wood")
    MaterialService:SetBaseMaterialOverride(Enum.Material.LeafyGrass, "Leaf Stylized")
    MaterialService:SetBaseMaterialOverride(Enum.Material.Glacier, "SnowMaterialnew")
    MaterialService:SetBaseMaterialOverride(Enum.Material.Sand, "SandPixel")
    MaterialService:SetBaseMaterialOverride(Enum.Material.Limestone, "SandstoneStylized")
end

KnitClient.CreateController(self.new())

return nil
