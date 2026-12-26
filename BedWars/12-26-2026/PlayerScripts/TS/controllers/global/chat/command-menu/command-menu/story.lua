-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CommandMenuCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "chat", "command-menu-categories").CommandMenuCategory
local CommandMenuArgumentType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "chat", "command-menu-types").CommandMenuArgumentType
local CommandMenu = RuntimeLib.import(script, script.Parent, "command-menu").CommandMenu
local t1 = {
    {
        primaryAlias = "ping",
        description = "Run a command with no arguments.",
        aliases = { "ping" },
        category = CommandMenuCategory.GENERAL,
        signatures = { {} }
    },
    {
        primaryAlias = "worldedit",
        description = "Run a command that accepts raw arguments.",
        aliases = { "worldedit", "we" },
        category = CommandMenuCategory.EASY_EDIT,
        signatures = {}
    },
    {
        primaryAlias = "setMap",
        description = "Choose a map from a fixed list.",
        aliases = { "setMap", "map" },
        category = CommandMenuCategory.CUSTOM_MATCHES,
        signatures = {
            {
                {
                    name = "Map",
                    optional = false,
                    type = CommandMenuArgumentType.STRING,
                    options = { "Aztec", "Blossom", "Honey-Falls" }
                }
            }
        }
    },
    {
        primaryAlias = "setHealth",
        description = "Set a player or team's health.",
        aliases = { "setHealth" },
        category = CommandMenuCategory.CUSTOM_MATCHES,
        signatures = {
            {
                {
                    name = "Target",
                    optional = false,
                    type = CommandMenuArgumentType.PLAYER,
                    targetSelectors = { "@s", "@a", "@team" }
                },
                {
                    name = "Health",
                    optional = false,
                    type = CommandMenuArgumentType.NUMBER
                }
            }
        }
    },
    {
        primaryAlias = "give",
        description = "Give an optional amount of an item to a target.",
        aliases = { "give", "g" },
        category = CommandMenuCategory.MATCH_TOOLS,
        signatures = {
            {
                {
                    name = "Target",
                    optional = false,
                    type = CommandMenuArgumentType.PLAYER,
                    targetSelectors = { "@s", "@a" }
                },
                {
                    name = "Item",
                    optional = false,
                    type = CommandMenuArgumentType.STRING,
                    options = { "iron", "diamond", "emerald" }
                },
                {
                    name = "Amount",
                    optional = true,
                    type = CommandMenuArgumentType.NUMBER
                }
            }
        }
    },
    {
        primaryAlias = "teleport",
        description = "Select one of multiple command signatures.",
        aliases = { "teleport", "tp" },
        category = CommandMenuCategory.MATCH_TOOLS,
        signatures = {
            {
                {
                    name = "Destination",
                    optional = false,
                    type = CommandMenuArgumentType.PLAYER,
                    targetSelectors = { "@s" }
                }
            },
            {
                {
                    name = "Player",
                    optional = false,
                    type = CommandMenuArgumentType.PLAYER
                },
                {
                    name = "Destination",
                    optional = false,
                    type = CommandMenuArgumentType.PLAYER
                }
            }
        }
    }
}

return function(p1) -- line: 85
    -- upvalues: RuntimeLib (copy), src (copy), CommandMenu (copy), t1 (copy)
    local v1 = src.mount(src.createElement(CommandMenu, {
        AppId = "CommandMenuStory",
        Catalog = t1,
        OnExecute = function() -- OnExecute | line: 89
            -- upvalues: RuntimeLib (copy)
            return RuntimeLib.Promise.resolve({
                success = true
            })
        end
    }), p1)

    return function() -- line: 95
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
