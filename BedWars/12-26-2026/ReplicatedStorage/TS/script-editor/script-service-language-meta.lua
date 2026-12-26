-- https://lua.expert

local function v1(p1, p2, p3) -- line: 2
    return {
        variadic = false,
        parameterCount = #p1,
        parameters = p1,
        returnType = p2,
        description = p3
    }
end

local t2 = {
    {
        name = "abilityName",
        type = "string"
    },
    {
        name = "abilityType",
        type = "AbilityType"
    },
    {
        name = "config",
        type = "AbilityConfig"
    }
}
local t1 = {}

t1["AbilityService.createAbility"] = {
    variadic = false,
    returnType = "nil",
    description = "Creates a custom ability that can be enabled for players.",
    parameterCount = #t2,
    parameters = t2
}

local t3 = {
    {
        name = "player",
        type = "Player"
    },
    {
        name = "abilityName",
        type = "string"
    }
}

t1["AbilityService.enableAbility"] = {
    variadic = false,
    returnType = "bool",
    description = "Enables a custom ability for a player.",
    parameterCount = #t3,
    parameters = t3
}

local t4 = {
    {
        name = "player",
        type = "Player"
    },
    {
        name = "abilityName",
        type = "string"
    }
}

t1["AbilityService.removeAbility"] = {
    variadic = false,
    returnType = "nil",
    description = "Removes a custom ability from a player.",
    parameterCount = #t4,
    parameters = t4
}

local t5 = {
    {
        name = "player",
        type = "Player"
    },
    {
        name = "abilityName",
        type = "string"
    }
}

t1["AbilityService.getProgress"] = {
    variadic = false,
    returnType = "number",
    description = "Returns the current progress of an ability.",
    parameterCount = #t5,
    parameters = t5
}

local t6 = {
    {
        name = "player",
        type = "Player"
    },
    {
        name = "abilityName",
        type = "string"
    },
    {
        name = "amount",
        type = "number"
    }
}

t1["AbilityService.addProgress"] = {
    variadic = false,
    returnType = "nil",
    description = "Adds an amount to the current progress of an ability.",
    parameterCount = #t6,
    parameters = t6
}

local t7 = {
    {
        name = "player",
        type = "Player"
    },
    {
        name = "abilityName",
        type = "string"
    },
    {
        name = "amount",
        type = "number"
    }
}

t1["AbilityService.subProgress"] = {
    variadic = false,
    returnType = "nil",
    description = "Subtracts an amount from the current progress of an ability.",
    parameterCount = #t7,
    parameters = t7
}

local t8 = {
    {
        name = "player",
        type = "Player"
    },
    {
        name = "abilityName",
        type = "string"
    },
    {
        name = "amount",
        type = "number"
    }
}

t1["AbilityService.setProgress"] = {
    variadic = false,
    returnType = "nil",
    description = "Sets the current progress of an ability.",
    parameterCount = #t8,
    parameters = t8
}

local t9 = {
    {
        name = "player",
        type = "Player"
    },
    {
        name = "abilityName",
        type = "string"
    },
    {
        name = "progressRate",
        type = "number | nil",
        optional = true
    }
}

t1["AbilityService.setProgressRate"] = {
    variadic = false,
    returnType = "nil",
    description = "Sets the rate in seconds at which an ability restores progress.",
    parameterCount = #t9,
    parameters = t9
}

local t10 = {
    {
        name = "player",
        type = "Player"
    }
}

t1["AbilityService.getAbilities"] = {
    variadic = false,
    returnType = "string[] | nil",
    description = "Returns the custom abilities currently enabled for a player.",
    parameterCount = #t10,
    parameters = t10
}

local t11 = {
    {
        name = "message",
        type = "string"
    },
    {
        name = "color",
        type = "Color3 | nil",
        optional = true
    }
}

t1["AnnouncementService.sendAnnouncement"] = {
    variadic = false,
    returnType = "nil",
    description = "Sends an announcement to all players, optionally using a custom color.",
    parameterCount = #t11,
    parameters = t11
}

local t12 = {
    {
        name = "blockType",
        type = "ItemType"
    },
    {
        name = "position",
        type = "Vector3"
    }
}

t1["BlockService.placeBlock"] = {
    variadic = false,
    returnType = "bool",
    description = "Places a block at a world position and returns whether it was placed.",
    parameterCount = #t12,
    parameters = t12
}

local t13 = {
    {
        name = "position",
        type = "Vector3"
    }
}

t1["BlockService.getBlockAt"] = {
    variadic = false,
    returnType = "Block | nil",
    description = "Returns the block at a world position, or nil if none exists.",
    parameterCount = #t13,
    parameters = t13
}

local t14 = {
    {
        name = "aboveBlockTypes",
        type = "ItemType[] | nil",
        optional = true
    }
}

t1["BlockService.getAboveRandomBlock"] = {
    variadic = false,
    returnType = "Vector3",
    description = "Returns a random position above a block, optionally filtered by block type.",
    parameterCount = #t14,
    parameters = t14
}

local t15 = {
    {
        name = "position",
        type = "Vector3"
    }
}

t1["BlockService.destroyBlock"] = {
    variadic = false,
    returnType = "bool",
    description = "Destroys a block at a world position and returns whether one was destroyed.",
    parameterCount = #t15,
    parameters = t15
}

local t16 = {
    {
        name = "blockTypes",
        type = "ItemType[] | nil",
        optional = true
    }
}

t1["BlockService.getAllBlocks"] = {
    variadic = false,
    returnType = "Block[]",
    description = "Returns all blocks, optionally filtered by block type. Filtering is significantly faster.",
    parameterCount = #t16,
    parameters = t16
}

local t17 = {
    {
        name = "center",
        type = "Vector3"
    },
    {
        name = "size",
        type = "Vector3"
    },
    {
        name = "blockTypes",
        type = "ItemType[] | nil",
        optional = true
    }
}

t1["BlockService.getNearbyBlocks"] = {
    variadic = false,
    returnType = "Block[]",
    description = "Returns blocks inside a region, optionally filtered by block type.",
    parameterCount = #t17,
    parameters = t17
}

local t18 = {
    {
        name = "message",
        type = "string"
    },
    {
        name = "color",
        type = "Color3 | nil",
        optional = true
    }
}

t1["ChatService.sendMessage"] = {
    variadic = false,
    returnType = "nil",
    description = "Sends a chat message to all players, optionally using a custom color.",
    parameterCount = #t18,
    parameters = t18
}

local t19 = {
    {
        name = "entity",
        type = "Entity"
    },
    {
        name = "amount",
        type = "number"
    },
    {
        name = "fromEntity",
        type = "Entity | nil",
        optional = true
    },
    {
        name = "knockback",
        type = "Knockback | nil",
        optional = true
    }
}

t1["CombatService.damage"] = {
    variadic = false,
    returnType = "nil",
    description = "Deals damage to an entity, optionally specifying its source and knockback.",
    parameterCount = #t19,
    parameters = t19
}

local t20 = {
    {
        name = "entity",
        type = "Entity"
    },
    {
        name = "amount",
        type = "number"
    }
}

t1["CombatService.heal"] = {
    variadic = false,
    returnType = "nil",
    description = "Heals an entity by the specified amount.",
    parameterCount = #t20,
    parameters = t20
}

local t21 = {
    {
        name = "key",
        type = "string | number"
    }
}

t1["DataStoreService.getAsync"] = {
    variadic = false,
    returnType = "any",
    description = "Returns the latest stored value for a key.",
    parameterCount = #t21,
    parameters = t21
}

local t22 = {
    {
        name = "key",
        type = "string | number"
    },
    {
        name = "value",
        type = "any"
    }
}

t1["DataStoreService.setAsync"] = {
    variadic = false,
    returnType = "bool",
    description = "Stores a value and returns whether the network call succeeded.",
    parameterCount = #t22,
    parameters = t22
}

local t23 = {
    {
        name = "key",
        type = "string | number"
    },
    {
        name = "amount",
        type = "number"
    }
}

t1["DataStoreService.incrementAsync"] = {
    variadic = false,
    returnType = "bool",
    description = "Increments an integer value and returns whether the network call succeeded.",
    parameterCount = #t23,
    parameters = t23
}

local t24 = {
    {
        name = "key",
        type = "string | number"
    }
}

t1["DataStoreService.removeAsync"] = {
    variadic = false,
    returnType = "bool",
    description = "Marks a key as deleted and returns whether the network call succeeded.",
    parameterCount = #t24,
    parameters = t24
}

local t25 = {
    {
        name = "disasterType",
        type = "DisasterType"
    },
    {
        name = "duration",
        type = "number | nil",
        optional = true
    }
}

t1["DisasterService.startDisaster"] = {
    variadic = false,
    returnType = "nil",
    description = "Starts a disaster, optionally for a specified duration in seconds.",
    parameterCount = #t25,
    parameters = t25
}

local t26 = {
    {
        name = "center",
        type = "Vector3"
    },
    {
        name = "radius",
        type = "number"
    }
}

t1["EntityService.getNearbyEntities"] = {
    variadic = false,
    returnType = "Entity[] | nil",
    description = "Returns entities within a radius of a world position.",
    parameterCount = #t26,
    parameters = t26
}

local t27 = {
    {
        name = "kitType",
        type = "KitType"
    },
    {
        name = "position",
        type = "Vector3"
    }
}

t1["EntityService.spawnKitEntity"] = {
    variadic = false,
    returnType = "KitEntity | nil",
    description = "Spawns an entity using a BedWars kit model.",
    parameterCount = #t27,
    parameters = t27
}

local t28 = {
    {
        name = "creatureType",
        type = "CreatureType"
    },
    {
        name = "position",
        type = "Vector3"
    },
    {
        name = "team",
        type = "Team | nil",
        optional = true
    }
}

t1["EntityService.spawnCreatureEntity"] = {
    variadic = false,
    returnType = "CreatureEntity | nil",
    description = "Spawns a creature, optionally allied with a team.",
    parameterCount = #t28,
    parameters = t28
}

local t29 = {
    {
        name = "image",
        type = "string"
    },
    {
        name = "position",
        type = "Vector3"
    }
}

t1["EntityService.spawnImageEntity"] = {
    variadic = false,
    returnType = "ImageEntity | nil",
    description = "Creates an image entity from an rbxassetid at a world position.",
    parameterCount = #t29,
    parameters = t29
}

local t30 = {
    {
        name = "itemType",
        type = "ItemType"
    },
    {
        name = "position",
        type = "Vector3"
    }
}

t1["GeneratorService.createGenerator"] = {
    variadic = false,
    returnType = "Generator",
    description = "Creates a generator that drops an item on a cooldown.",
    parameterCount = #t30,
    parameters = t30
}

local t31 = {
    {
        name = "gravity",
        type = "number"
    }
}

t1["GravityService.setGravity"] = {
    variadic = false,
    returnType = "nil",
    description = "Sets the world's gravity.",
    parameterCount = #t31,
    parameters = t31
}

local t32 = {
    {
        name = "keyCodes",
        type = "KeyCode | KeyCode[]"
    },
    {
        name = "callback",
        type = "(player: Player) => nil"
    }
}

t1["InputService.registerInputBegan"] = {
    variadic = false,
    returnType = "nil",
    description = "Runs a callback when any tracked key begins input for a player.",
    parameterCount = #t32,
    parameters = t32
}

local t33 = {
    {
        name = "keyCodes",
        type = "KeyCode | KeyCode[]"
    },
    {
        name = "callback",
        type = "(player: Player) => nil"
    }
}

t1["InputService.registerInputEnded"] = {
    variadic = false,
    returnType = "nil",
    description = "Runs a callback when any tracked key ends input for a player.",
    parameterCount = #t33,
    parameters = t33
}

local t34 = {
    {
        name = "player",
        type = "Player"
    },
    {
        name = "itemType",
        type = "ItemType"
    },
    {
        name = "amount",
        type = "number"
    },
    {
        name = "playWorldEffect",
        type = "bool | nil",
        optional = true
    }
}

t1["InventoryService.giveItem"] = {
    variadic = false,
    returnType = "nil",
    description = "Gives a player an item, optionally showing the loot gain world effect.",
    parameterCount = #t34,
    parameters = t34
}

local t35 = {
    {
        name = "player",
        type = "Player"
    },
    {
        name = "itemType",
        type = "ItemType"
    }
}

t1["InventoryService.getAmount"] = {
    variadic = false,
    returnType = "number",
    description = "Returns how many of an item a player has.",
    parameterCount = #t35,
    parameters = t35
}

local t36 = {
    {
        name = "player",
        type = "Player"
    },
    {
        name = "itemType",
        type = "ItemType"
    },
    {
        name = "amount",
        type = "number"
    }
}

t1["InventoryService.removeItemAmount"] = {
    variadic = false,
    returnType = "nil",
    description = "Removes an amount of an item from a player's inventory.",
    parameterCount = #t36,
    parameters = t36
}

local t37 = {
    {
        name = "player",
        type = "Player"
    }
}

t1["InventoryService.clearInventory"] = {
    variadic = false,
    returnType = "nil",
    description = "Clears a player's inventory.",
    parameterCount = #t37,
    parameters = t37
}

local t38 = {
    {
        name = "player",
        type = "Player"
    }
}

t1["InventoryService.getInventory"] = {
    variadic = false,
    returnType = "{ itemType: ItemType, amount: number }[]",
    description = "Returns the item stacks in a player's inventory.",
    parameterCount = #t38,
    parameters = t38
}

local t39 = {
    {
        name = "itemType",
        type = "ItemType"
    },
    {
        name = "position",
        type = "Vector3"
    },
    {
        name = "amount",
        type = "number | nil",
        optional = true
    }
}

t1["ItemService.dropItem"] = {
    variadic = false,
    returnType = "nil",
    description = "Drops an item stack at a world position.",
    parameterCount = #t39,
    parameters = t39
}

local t40 = {}

t1["MatchService.getMatchDurationSec"] = {
    variadic = false,
    returnType = "number",
    description = "Returns the number of seconds since the match started, or 0 during pre-game.",
    parameterCount = #t40,
    parameters = t40
}

local t41 = {}

t1["MatchService.getMatchState"] = {
    variadic = false,
    returnType = "MatchState",
    description = "Returns the current match state.",
    parameterCount = #t41,
    parameters = t41
}

local t42 = {
    {
        name = "winningTeam",
        type = "Team | nil",
        optional = true
    }
}

t1["MatchService.endMatch"] = {
    variadic = false,
    returnType = "nil",
    description = "Ends the match with a winning team, or with no winner when omitted.",
    parameterCount = #t42,
    parameters = t42
}

local t43 = {
    {
        name = "player",
        type = "Player"
    }
}

t1["MatchService.getPlayerRole"] = {
    variadic = false,
    returnType = "MatchRole | nil",
    description = "Returns a player's custom match role, if one exists.",
    parameterCount = #t43,
    parameters = t43
}

local t44 = {}

t1["MatchService.getHost"] = {
    variadic = false,
    returnType = "Player | nil",
    description = "Returns the player hosting the match.",
    parameterCount = #t44,
    parameters = t44
}

local t45 = {
    {
        name = "message",
        type = "string"
    }
}

t1["MessageService.broadcast"] = {
    variadic = false,
    returnType = "nil",
    description = "Broadcasts an informational message to all players.",
    parameterCount = #t45,
    parameters = t45
}

local t46 = {
    {
        name = "player",
        type = "Player"
    },
    {
        name = "message",
        type = "string"
    }
}

t1["MessageService.sendInfo"] = {
    variadic = false,
    returnType = "nil",
    description = "Sends an informational message to a player.",
    parameterCount = #t46,
    parameters = t46
}

local t47 = {
    {
        name = "player",
        type = "Player"
    },
    {
        name = "message",
        type = "string"
    }
}

t1["MessageService.sendError"] = {
    variadic = false,
    returnType = "nil",
    description = "Sends an error message to a player.",
    parameterCount = #t47,
    parameters = t47
}

local t48 = {
    {
        name = "modelType",
        type = "ModelType"
    },
    {
        name = "position",
        type = "Vector3"
    }
}

t1["ModelService.createModel"] = {
    variadic = false,
    returnType = "Model",
    description = "Creates a model at a world position.",
    parameterCount = #t48,
    parameters = t48
}

local t49 = {
    {
        name = "itemType",
        type = "ItemType"
    },
    {
        name = "position",
        type = "Vector3"
    }
}

t1["ModelService.createItemModel"] = {
    variadic = false,
    returnType = "Model",
    description = "Creates the model for an item at a world position.",
    parameterCount = #t49,
    parameters = t49
}

local t50 = {
    {
        name = "mountType",
        type = "MountType"
    },
    {
        name = "player",
        type = "Player"
    }
}

t1["MountService.spawnMount"] = {
    variadic = false,
    returnType = "nil",
    description = "Spawns a mount for a player and mounts the player on it.",
    parameterCount = #t50,
    parameters = t50
}

local t51 = {
    {
        name = "position",
        type = "Vector3"
    },
    {
        name = "regionSize",
        type = "Vector3 | nil",
        optional = true
    }
}

t1["ParticleService.createParticleEmitter"] = {
    variadic = false,
    returnType = "ParticleEmitter",
    description = "Creates a particle emitter at a point (a region size of 0, 0, 0) or within a region. Without a region size, particles spawn across a default 4 x 1 x 2 stud area until setRegionSize is called.",
    parameterCount = #t51,
    parameters = t51
}

local t52 = {
    {
        name = "blockType",
        type = "ItemType"
    },
    {
        name = "position",
        type = "Vector3 | nil",
        optional = true
    }
}

t1["PartService.createPart"] = {
    variadic = false,
    returnType = "Part | nil",
    description = "Creates a part textured using a block type at a world position, or at the origin when no position is given.",
    parameterCount = #t52,
    parameters = t52
}

local t53 = {}

t1["PlayerService.getPlayers"] = {
    variadic = false,
    returnType = "Player[]",
    description = "Returns all players in the server.",
    parameterCount = #t53,
    parameters = t53
}

local t54 = {
    {
        name = "center",
        type = "Vector3"
    },
    {
        name = "radius",
        type = "number"
    }
}

t1["PlayerService.getNearbyPlayers"] = {
    variadic = false,
    returnType = "Player[] | nil",
    description = "Returns players within a radius of a world position.",
    parameterCount = #t54,
    parameters = t54
}

local t55 = {
    {
        name = "name",
        type = "string"
    }
}

t1["PlayerService.getPlayerByUserName"] = {
    variadic = false,
    returnType = "Player | nil",
    description = "Returns the player whose username matches a string.",
    parameterCount = #t55,
    parameters = t55
}

local t56 = {
    {
        name = "name",
        type = "string"
    }
}

t1["PlayerService.getPlayerByDisplayName"] = {
    variadic = false,
    returnType = "Player | nil",
    description = "Returns the player whose display name matches a string.",
    parameterCount = #t56,
    parameters = t56
}

local t57 = {
    {
        name = "objectText",
        type = "string"
    },
    {
        name = "actionText",
        type = "string"
    },
    {
        name = "position",
        type = "Vector3"
    },
    {
        name = "holdDurationSec",
        type = "number | nil",
        optional = true
    }
}

t1["PromptService.createPrompt"] = {
    variadic = false,
    returnType = "Prompt",
    description = "Creates an in-world proximity prompt.",
    parameterCount = #t57,
    parameters = t57
}

local t58 = {}

t1["ShopService.getAllShopkeeperIds"] = {
    variadic = false,
    returnType = "string[]",
    description = "Returns the IDs of all item and upgrade shopkeepers.",
    parameterCount = #t58,
    parameters = t58
}

local t59 = {
    {
        name = "shopType",
        type = "\"items\" | \"upgrade\""
    },
    {
        name = "position",
        type = "Vector3"
    }
}

t1["ShopService.spawnShopkeeper"] = {
    variadic = false,
    returnType = "string | nil",
    description = "Spawns an item or upgrade shopkeeper and returns its ID.",
    parameterCount = #t59,
    parameters = t59
}

local t60 = {
    {
        name = "shopId",
        type = "string"
    }
}

t1["ShopService.despawnShopkeeper"] = {
    variadic = false,
    returnType = "nil",
    description = "Despawns the shopkeeper with an ID.",
    parameterCount = #t60,
    parameters = t60
}

local t61 = {
    {
        name = "item",
        type = "ItemType"
    },
    {
        name = "amount",
        type = "number"
    },
    {
        name = "costItem",
        type = "ItemType"
    },
    {
        name = "price",
        type = "number"
    }
}

t1["ShopService.addItem"] = {
    variadic = false,
    returnType = "nil",
    description = "Adds an item to the shop for all players.",
    parameterCount = #t61,
    parameters = t61
}

local t62 = {
    {
        name = "item",
        type = "ItemType"
    }
}

t1["ShopService.removeItem"] = {
    variadic = false,
    returnType = "nil",
    description = "Removes an item from the shop for all players.",
    parameterCount = #t62,
    parameters = t62
}

local t63 = {
    {
        name = "sound",
        type = "SoundType"
    },
    {
        name = "position",
        type = "Vector3 | nil",
        optional = true
    }
}

t1["SoundService.playSound"] = {
    variadic = false,
    returnType = "nil",
    description = "Plays a sound globally, optionally from a world position.",
    parameterCount = #t63,
    parameters = t63
}

local t64 = {
    {
        name = "player",
        type = "Player"
    },
    {
        name = "sound",
        type = "SoundType"
    },
    {
        name = "position",
        type = "Vector3 | nil",
        optional = true
    }
}

t1["SoundService.playSoundForPlayer"] = {
    variadic = false,
    returnType = "nil",
    description = "Plays a sound for a player, optionally from a world position.",
    parameterCount = #t64,
    parameters = t64
}

local t65 = {
    {
        name = "entity",
        type = "Entity"
    },
    {
        name = "effect",
        type = "StatusEffectType"
    },
    {
        name = "duration",
        type = "number | nil",
        optional = true
    }
}

t1["StatusEffectService.giveEffect"] = {
    variadic = false,
    returnType = "nil",
    description = "Gives an entity a status effect, optionally for a duration in seconds.",
    parameterCount = #t65,
    parameters = t65
}

local t66 = {
    {
        name = "entity",
        type = "Entity"
    },
    {
        name = "effect",
        type = "StatusEffectType"
    }
}

t1["StatusEffectService.removeEffect"] = {
    variadic = false,
    returnType = "nil",
    description = "Removes a status effect from an entity.",
    parameterCount = #t66,
    parameters = t66
}

local t67 = {
    {
        name = "entity",
        type = "Entity"
    },
    {
        name = "effect",
        type = "StatusEffectType"
    }
}

t1["StatusEffectService.hasEffect"] = {
    variadic = false,
    returnType = "bool",
    description = "Returns whether an entity currently has a status effect.",
    parameterCount = #t67,
    parameters = t67
}

local t68 = {
    {
        name = "player",
        type = "Player"
    }
}

t1["TeamService.getTeam"] = {
    variadic = false,
    returnType = "Team | nil",
    description = "Returns a player's team, or nil if the player is not on a team.",
    parameterCount = #t68,
    parameters = t68
}

local t69 = {
    {
        name = "player",
        type = "Player"
    },
    {
        name = "team",
        type = "Team"
    }
}

t1["TeamService.setTeam"] = {
    variadic = false,
    returnType = "nil",
    description = "Moves a player to a team.",
    parameterCount = #t69,
    parameters = t69
}

local t70 = {}

t1["TeamService.getAllTeams"] = {
    variadic = false,
    returnType = "Team[]",
    description = "Returns all teams.",
    parameterCount = #t70,
    parameters = t70
}

local t71 = {
    {
        name = "team",
        type = "Team"
    }
}

t1["TeamService.getTeamBed"] = {
    variadic = false,
    returnType = "Block | nil",
    description = "Returns a team's bed block, if it exists.",
    parameterCount = #t71,
    parameters = t71
}

local t72 = {
    {
        name = "maxProgress",
        type = "number"
    }
}

t1["UIService.createProgressBar"] = {
    variadic = false,
    returnType = "ProgressBar",
    description = "Creates a configurable progress bar visible to players.",
    parameterCount = #t72,
    parameters = t72
}

local t73 = {}

t1["UIService.createLeaderboard"] = {
    variadic = false,
    returnType = "Leaderboard",
    description = "Creates the match's custom leaderboard.",
    parameterCount = #t73,
    parameters = t73
}

local t74 = {
    {
        name = "text",
        type = "string"
    },
    {
        name = "position",
        type = "Vector3"
    }
}

t1["UIService.createTextLabel"] = {
    variadic = false,
    returnType = "TextLabel",
    description = "Creates an in-world text label.",
    parameterCount = #t74,
    parameters = t74
}

local t75 = {
    {
        name = "vehicleType",
        type = "VehicleType"
    },
    {
        name = "position",
        type = "Vector3"
    }
}

t1["VehicleService.spawnVehicle"] = {
    variadic = false,
    returnType = "nil",
    description = "Spawns a vehicle at a world position.",
    parameterCount = #t75,
    parameters = t75
}

return {
    DOCUMENTED_SERVICE_SIGNATURES = t1
}
