-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "games", "bedwars", "kit", "base-kit-controller").BaseKitController
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "AxolotlKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 21
    -- upvalues: BaseKitController (copy), BedwarsKit (copy)
    BaseKitController.constructor(p1, BedwarsKit.AXOLOTL)
    p1.Name = "AxolotlKitController"
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(_, _) -- line: 28
    -- upvalues: KnitClient (copy), images (copy)
    KnitClient.Controllers.PreloadController:runPreload({
        imageIds = {
            images.kits.axolotl.axolotl_blue_low,
            images.kits.axolotl.axolotl_orange_low,
            images.kits.axolotl.axolotl_white_low,
            images.kits.axolotl.axolotl_pink_low
        }
    })
end

function self.onKitLocalDeactivated(_) -- line: 33
end

function self.onKitReplicationActivated(_, _) -- line: 35
end

function self.onKitReplicationDeactivated(_) -- line: 37
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 39
end

function self.onAbilityUsed(_, _, _) -- line: 41
end

KnitClient.CreateController(self.new())

return nil
