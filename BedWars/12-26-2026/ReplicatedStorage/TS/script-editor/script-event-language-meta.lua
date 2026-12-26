-- https://lua.expert

local scriptSignature = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-language-meta-helpers").scriptSignature

local function v1(p1, p2) -- line: 4
    -- upvalues: scriptSignature (copy)
    return scriptSignature({
        {
            name = "callback",
            type = if p2 == nil then "() => nil" else "(event: " .. p2 .. ") => nil",
            description = "Called whenever " .. p1 .. " fires."
        }
    }, "nil", "Registers a callback for the " .. p1 .. " event.")
end

return {
    DOCUMENTED_EVENT_SIGNATURES = {
        ["Events.PlayerAdded"] = scriptSignature({
            {
                name = "callback",
                type = "(event: PlayerAddedEvent) => nil",
                description = "Called whenever PlayerAdded fires."
            }
        }, "nil", "Registers a callback for the PlayerAdded event."),
        ["Events.PlayerRemoving"] = scriptSignature({
            {
                name = "callback",
                type = "(event: PlayerRemovingEvent) => nil",
                description = "Called whenever PlayerRemoving fires."
            }
        }, "nil", "Registers a callback for the PlayerRemoving event."),
        ["Events.ConsumeItem"] = scriptSignature({
            {
                name = "callback",
                type = "(event: ConsumeItemEvent) => nil",
                description = "Called whenever ConsumeItem fires."
            }
        }, "nil", "Registers a callback for the ConsumeItem event."),
        ["Events.UseAbility"] = scriptSignature({
            {
                name = "callback",
                type = "(event: UseAbilityEvent) => nil",
                description = "Called whenever UseAbility fires."
            }
        }, "nil", "Registers a callback for the UseAbility event."),
        ["Events.PlayerDropItem"] = scriptSignature({
            {
                name = "callback",
                type = "(event: PlayerDropItemEvent) => nil",
                description = "Called whenever PlayerDropItem fires."
            }
        }, "nil", "Registers a callback for the PlayerDropItem event."),
        ["Events.PlayerPickupItem"] = scriptSignature({
            {
                name = "callback",
                type = "(event: PlayerPickupItemEvent) => nil",
                description = "Called whenever PlayerPickupItem fires."
            }
        }, "nil", "Registers a callback for the PlayerPickupItem event."),
        ["Events.WeaponSwing"] = scriptSignature({
            {
                name = "callback",
                type = "(event: WeaponSwingEvent) => nil",
                description = "Called whenever WeaponSwing fires."
            }
        }, "nil", "Registers a callback for the WeaponSwing event."),
        ["Events.EntityDamage"] = scriptSignature({
            {
                name = "callback",
                type = "(event: EntityDamageEvent) => nil",
                description = "Called whenever EntityDamage fires."
            }
        }, "nil", "Registers a callback for the EntityDamage event."),
        ["Events.EntityDeath"] = scriptSignature({
            {
                name = "callback",
                type = "(event: EntityDeathEvent) => nil",
                description = "Called whenever EntityDeath fires."
            }
        }, "nil", "Registers a callback for the EntityDeath event."),
        ["Events.BlockPlace"] = scriptSignature({
            {
                name = "callback",
                type = "(event: BlockPlaceEvent) => nil",
                description = "Called whenever BlockPlace fires."
            }
        }, "nil", "Registers a callback for the BlockPlace event."),
        ["Events.BlockBreak"] = scriptSignature({
            {
                name = "callback",
                type = "(event: BlockBreakEvent) => nil",
                description = "Called whenever BlockBreak fires."
            }
        }, "nil", "Registers a callback for the BlockBreak event."),
        ["Events.MatchStart"] = scriptSignature({
            {
                name = "callback",
                type = "() => nil",
                description = "Called whenever MatchStart fires."
            }
        }, "nil", "Registers a callback for the MatchStart event."),
        ["Events.PlayerChatted"] = scriptSignature({
            {
                name = "callback",
                type = "(event: PlayerChattedEvent) => nil",
                description = "Called whenever PlayerChatted fires."
            }
        }, "nil", "Registers a callback for the PlayerChatted event."),
        ["Events.EntitySpawn"] = scriptSignature({
            {
                name = "callback",
                type = "(event: EntitySpawnEvent) => nil",
                description = "Called whenever EntitySpawn fires."
            }
        }, "nil", "Registers a callback for the EntitySpawn event."),
        ["Events.ItemPurchase"] = scriptSignature({
            {
                name = "callback",
                type = "(event: ItemPurchaseEvent) => nil",
                description = "Called whenever ItemPurchase fires."
            }
        }, "nil", "Registers a callback for the ItemPurchase event."),
        ["Events.TeamUpgradePurchased"] = scriptSignature({
            {
                name = "callback",
                type = "(event: TeamUpgradePurchasedEvent) => nil",
                description = "Called whenever TeamUpgradePurchased fires."
            }
        }, "nil", "Registers a callback for the TeamUpgradePurchased event."),
        ["Events.InventoryItemAdded"] = scriptSignature({
            {
                name = "callback",
                type = "(event: InventoryItemAddedEvent) => nil",
                description = "Called whenever InventoryItemAdded fires."
            }
        }, "nil", "Registers a callback for the InventoryItemAdded event."),
        ["Events.Enchant"] = scriptSignature({
            {
                name = "callback",
                type = "(event: EnchantEvent) => nil",
                description = "Called whenever Enchant fires."
            }
        }, "nil", "Registers a callback for the Enchant event."),
        ["Events.ProjectileHit"] = scriptSignature({
            {
                name = "callback",
                type = "(event: ProjectileHitEvent) => nil",
                description = "Called whenever ProjectileHit fires."
            }
        }, "nil", "Registers a callback for the ProjectileHit event."),
        ["Events.BeforeProjectileLaunched"] = scriptSignature({
            {
                name = "callback",
                type = "(event: BeforeProjectileLaunchedEvent) => nil",
                description = "Called whenever BeforeProjectileLaunched fires."
            }
        }, "nil", "Registers a callback for the BeforeProjectileLaunched event."),
        ["Events.ProjectileLaunched"] = scriptSignature({
            {
                name = "callback",
                type = "(event: ProjectileLaunchedEvent) => nil",
                description = "Called whenever ProjectileLaunched fires."
            }
        }, "nil", "Registers a callback for the ProjectileLaunched event."),
        ["Events.StatusEffectAdded"] = scriptSignature({
            {
                name = "callback",
                type = "(event: StatusEffectAddedEvent) => nil",
                description = "Called whenever StatusEffectAdded fires."
            }
        }, "nil", "Registers a callback for the StatusEffectAdded event."),
        ["Events.StatusEffectRemoved"] = scriptSignature({
            {
                name = "callback",
                type = "(event: StatusEffectRemovedEvent) => nil",
                description = "Called whenever StatusEffectRemoved fires."
            }
        }, "nil", "Registers a callback for the StatusEffectRemoved event."),
        ["Events.Telepearled"] = scriptSignature({
            {
                name = "callback",
                type = "(event: TelepearledEvent) => nil",
                description = "Called whenever Telepearled fires."
            }
        }, "nil", "Registers a callback for the Telepearled event.")
    },
    DOCUMENTED_EVENT_FIELDS = {
        PlayerAddedEvent = {
            {
                name = "player",
                kind = "Field",
                type = "Player"
            }
        },
        PlayerRemovingEvent = {
            {
                name = "player",
                kind = "Field",
                type = "Player"
            }
        },
        ConsumeItemEvent = {
            {
                name = "player",
                kind = "Field",
                type = "Player"
            },
            {
                name = "itemType",
                kind = "Field",
                type = "ItemType"
            },
            {
                name = "cancelled",
                kind = "Field",
                type = "bool"
            }
        },
        UseAbilityEvent = {
            {
                name = "entity",
                kind = "Field",
                type = "Entity | nil"
            },
            {
                name = "abilityName",
                kind = "Field",
                type = "string"
            },
            {
                name = "cancelled",
                kind = "Field",
                type = "bool"
            }
        },
        PlayerDropItemEvent = {
            {
                name = "player",
                kind = "Field",
                type = "Player"
            },
            {
                name = "itemType",
                kind = "Field",
                type = "ItemType"
            },
            {
                name = "amount",
                kind = "Field",
                type = "number"
            },
            {
                name = "cancelled",
                kind = "Field",
                type = "bool"
            }
        },
        PlayerPickupItemEvent = {
            {
                name = "player",
                kind = "Field",
                type = "Player"
            },
            {
                name = "itemType",
                kind = "Field",
                type = "ItemType"
            },
            {
                name = "amount",
                kind = "Field",
                type = "number"
            },
            {
                name = "cancelled",
                kind = "Field",
                type = "bool"
            }
        },
        WeaponSwingEvent = {
            {
                name = "player",
                kind = "Field",
                type = "Player"
            },
            {
                name = "weapon",
                kind = "Field",
                type = "ItemType"
            },
            {
                name = "hitEntity",
                kind = "Field",
                type = "Entity | nil"
            },
            {
                name = "cancelled",
                kind = "Field",
                type = "bool"
            }
        },
        EntityDamageEvent = {
            {
                name = "damage",
                kind = "Field",
                type = "number"
            },
            {
                name = "knockback",
                kind = "Field",
                type = "Knockback"
            },
            {
                name = "entity",
                kind = "Field",
                type = "Entity"
            },
            {
                name = "fromEntity",
                kind = "Field",
                type = "Entity | nil"
            },
            {
                name = "cancelled",
                kind = "Field",
                type = "bool"
            }
        },
        Knockback = {
            {
                name = "horizontal",
                kind = "Field",
                type = "number"
            },
            {
                name = "vertical",
                kind = "Field",
                type = "number"
            }
        },
        EntityDeathEvent = {
            {
                name = "entity",
                kind = "Field",
                type = "Entity"
            },
            {
                name = "killer",
                kind = "Field",
                type = "Entity | nil"
            },
            {
                name = "finalKill",
                kind = "Field",
                type = "bool"
            },
            {
                name = "assists",
                kind = "Field",
                type = "Entity[]"
            }
        },
        BlockPlaceEvent = {
            {
                name = "player",
                kind = "Field",
                type = "Player | nil"
            },
            {
                name = "position",
                kind = "Field",
                type = "Vector3"
            },
            {
                name = "blockType",
                kind = "Field",
                type = "ItemType"
            },
            {
                name = "cancelled",
                kind = "Field",
                type = "bool"
            }
        },
        BlockBreakEvent = {
            {
                name = "player",
                kind = "Field",
                type = "Player | nil"
            },
            {
                name = "position",
                kind = "Field",
                type = "Vector3"
            },
            {
                name = "blockType",
                kind = "Field",
                type = "ItemType"
            }
        },
        PlayerChattedEvent = {
            {
                name = "player",
                kind = "Field",
                type = "Player"
            },
            {
                name = "message",
                kind = "Field",
                type = "string"
            }
        },
        EntitySpawnEvent = {
            {
                name = "entity",
                kind = "Field",
                type = "Entity"
            }
        },
        ItemPurchaseEvent = {
            {
                name = "player",
                kind = "Field",
                type = "Player"
            },
            {
                name = "itemType",
                kind = "Field",
                type = "ItemType"
            },
            {
                name = "amount",
                kind = "Field",
                type = "number"
            },
            {
                name = "costItem",
                kind = "Field",
                type = "ItemType"
            },
            {
                name = "price",
                kind = "Field",
                type = "number"
            }
        },
        TeamUpgradePurchasedEvent = {
            {
                name = "player",
                kind = "Field",
                type = "Player | nil"
            },
            {
                name = "team",
                kind = "Field",
                type = "Team | nil"
            },
            {
                name = "upgrade",
                kind = "Field",
                type = "string"
            },
            {
                name = "tier",
                kind = "Field",
                type = "number"
            }
        },
        InventoryItemAddedEvent = {
            {
                name = "player",
                kind = "Field",
                type = "Player"
            },
            {
                name = "item",
                kind = "Field",
                type = "ItemType"
            },
            {
                name = "amount",
                kind = "Field",
                type = "number"
            }
        },
        EnchantEvent = {
            {
                name = "player",
                kind = "Field",
                type = "Player | nil"
            },
            {
                name = "enchant",
                kind = "Field",
                type = "EnchantType"
            },
            {
                name = "cancelled",
                kind = "Field",
                type = "bool"
            }
        },
        ProjectileHitEvent = {
            {
                name = "shooter",
                kind = "Field",
                type = "Entity | nil"
            },
            {
                name = "projectileType",
                kind = "Field",
                type = "string"
            },
            {
                name = "position",
                kind = "Field",
                type = "Vector3"
            },
            {
                name = "hitEntity",
                kind = "Field",
                type = "Entity | nil"
            },
            {
                name = "cancelled",
                kind = "Field",
                type = "bool"
            }
        },
        BeforeProjectileLaunchedEvent = {
            {
                name = "shooter",
                kind = "Field",
                type = "Entity | nil"
            },
            {
                name = "projectileType",
                kind = "Field",
                type = "string"
            },
            {
                name = "position",
                kind = "Field",
                type = "Vector3"
            },
            {
                name = "velocity",
                kind = "Field",
                type = "Vector3"
            },
            {
                name = "sourceItemType",
                kind = "Field",
                type = "ItemType | nil"
            },
            {
                name = "cancelled",
                kind = "Field",
                type = "bool"
            }
        },
        ProjectileLaunchedEvent = {
            {
                name = "shooter",
                kind = "Field",
                type = "Entity | nil"
            },
            {
                name = "projectileType",
                kind = "Field",
                type = "string"
            },
            {
                name = "position",
                kind = "Field",
                type = "Vector3"
            },
            {
                name = "velocity",
                kind = "Field",
                type = "Vector3"
            }
        },
        StatusEffectAddedEvent = {
            {
                name = "entity",
                kind = "Field",
                type = "Entity | nil"
            },
            {
                name = "statusEffect",
                kind = "Field",
                type = "StatusEffectType"
            }
        },
        StatusEffectRemovedEvent = {
            {
                name = "entity",
                kind = "Field",
                type = "Entity | nil"
            },
            {
                name = "statusEffect",
                kind = "Field",
                type = "StatusEffectType"
            }
        },
        TelepearledEvent = {
            {
                name = "player",
                kind = "Field",
                type = "Player"
            },
            {
                name = "startPos",
                kind = "Field",
                type = "Vector3"
            },
            {
                name = "endPos",
                kind = "Field",
                type = "Vector3"
            }
        }
    }
}
