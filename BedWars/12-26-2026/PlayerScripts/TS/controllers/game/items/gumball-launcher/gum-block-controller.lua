-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Controller = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Controller
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local TeamIdAttr = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "attributes").TeamIdAttr
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local GetAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").GetAttribute
local StickyBootsClientStatusEffectHandler = RuntimeLib.import(script, script.Parent.Parent.Parent, "status-effect", "handlers", "sticky-boots-client-status-effect-handler").StickyBootsClientStatusEffectHandler
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local v1 = Color3.new(1, 0.4, 0.8)
local v2 = Color3.new(1, 0.35, 0.35)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "GumBlockController"
    end
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 28
end

function self.onStart(_) -- line: 30
    -- upvalues: default (copy), WatchCollectionTag (copy), KnitClient (copy), Players (copy), TeamIdAttr (copy), StatusEffectType (copy), GetAttribute (copy), StickyBootsClientStatusEffectHandler (copy), images (copy), v1 (copy), v2 (copy)
    WatchCollectionTag("GumBlock", function(p3) -- line: 31
        -- upvalues: default (copy), KnitClient (copy), Players (copy), TeamIdAttr (copy), GetAttribute (copy), images (copy), v1 (copy), v2 (copy)
        local v5 = GetAttribute(p3, TeamIdAttr)
        local v6 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

        if v6 ~= nil then
            v6 = v6.id
        end

        local v7, v8

        if v5 == v6 then
            v8 = images.items.gumball_launcher.gumball_friendly_block_texture
            v7 = v1
        else
            v8 = images.items.gumball_launcher.gumball_enemy_block_texture
            v7 = v2
        end

        local v9 = p3:WaitForChild("Part", 5)

        if not v9 then
            default.Warn("GumBlockController: \"Part\" did not appear under " .. p3:GetFullName())

            return nil
        end

        local v10 = v9:WaitForChild("Decal", 5)

        if v10 then
            p3:GetRootPart().Color = v7
            v10.Texture = v8

            if v10.Parent then
                v10.Parent.Color = v7
            end

            return
        end

        default.Warn("GumBlockController: \"Decal\" did not appear under " .. v9:GetFullName())

        return nil
    end)
    KnitClient.Controllers.StatusEffectController:setHandler(StatusEffectType.STICKY_BOOTS, StickyBootsClientStatusEffectHandler)
end

Reflect.defineMetadata(self, "identifier", "client/controllers/game/items/gumball-launcher/gum-block-controller@GumBlockController")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })
Reflect.decorate(self, "$:flamework@Controller", Controller, { {} })

return {
    FRIENDLY_BLOCK_COLOR = v1,
    ENEMY_BLOCK_COLOR = v2,
    default = self
}
