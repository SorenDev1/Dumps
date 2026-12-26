-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local SkyboxTextureMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "skybox", "skybox-util").SkyboxTextureMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "SkyboxController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 20
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SkyboxController"
end

function self.KnitStart(p2) -- line: 24
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.setSkybox(p3, p4) -- line: 27
    -- upvalues: KnitClient (copy), SkyboxTextureMeta (copy)
    if p3.currentSkyboxModifier then
        p3.currentSkyboxModifier:Destroy()
        p3.currentSkyboxModifier = nil
    end

    local v3 = SkyboxTextureMeta[p4]

    p3.currentSkyboxModifier = KnitClient.Controllers.LightingController.skyModifier:addModifier(10, {
        CelestialBodiesShown = false,
        SkyboxBk = v3.backTexture,
        SkyboxDn = v3.downTexture,
        SkyboxFt = v3.frontTexture,
        SkyboxLf = v3.leftTexture,
        SkyboxRt = v3.rightTexture,
        SkyboxUp = v3.upTexture
    })

    return p3.currentSkyboxModifier
end

function self.clearSkybox(p5) -- line: 46
    if p5.currentSkyboxModifier then
        p5.currentSkyboxModifier:Destroy()
        p5.currentSkyboxModifier = nil
    end
end

KnitClient.CreateController(self.new())

return nil
