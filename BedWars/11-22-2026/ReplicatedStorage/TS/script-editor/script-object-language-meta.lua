-- https://lua.expert

local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-language-meta-helpers")
local qualifySignatures, scriptSignature = v1.qualifySignatures, v1.scriptSignature

local function v2(p1, p2) -- line: 6
    -- upvalues: scriptSignature (copy)
    local v3 = if p1 == nil then "nil" else p1

    return scriptSignature({}, v3, p2)
end

local function v4(p3, p4, p5) -- line: 12
    -- upvalues: scriptSignature (copy)
    local v5 = if p5 == nil then "nil" else p5

    return scriptSignature({
        {
            name = p3,
            type = p4
        }
    }, v5)
end

local t1 = {
    getHealth = scriptSignature({}, "number", "Returns the entity's current health."),
    getMaxHealth = scriptSignature({}, "number", "Returns the entity's maximum health."),
    isAlive = scriptSignature({}, "bool", "Returns whether the entity is alive."),
    getCFrame = scriptSignature({}, "CFrame", nil),
    setCFrame = v4("cframe", "CFrame"),
    getPosition = scriptSignature({}, "Vector3", nil),
    setPosition = v4("position", "Vector3"),
    getPlayer = scriptSignature({}, "Player | nil", nil),
    setMaxHealth = v4("maxHealth", "number"),
    setCustomName = v4("name", "string"),
    destroy = scriptSignature({}, "nil", nil)
}
local t2 = {
    moveTo = v4("position", "Vector3"),
    attack = scriptSignature({
        {
            name = "targetEntity",
            type = "Entity"
        },
        {
            name = "damage",
            type = "number"
        }
    }, "bool"),
    setSpeed = v4("speed", "number"),
    getModel = scriptSignature({}, "Model | nil", nil),
    destroy = scriptSignature({}, "nil", nil)
}
local t3 = {
    getEntity = scriptSignature({}, "Entity | nil", "Returns the player's entity, if it exists."),
    registerSpeedMultiplier = scriptSignature({
        {
            name = "id",
            type = "string"
        },
        {
            name = "multiplier",
            type = "number"
        }
    }, "nil"),
    registerJumpHeightMultiplier = scriptSignature({
        {
            name = "id",
            type = "string"
        },
        {
            name = "multiplier",
            type = "number"
        }
    }, "nil"),
    registerAdditionalAirJumps = scriptSignature({
        {
            name = "id",
            type = "string"
        },
        {
            name = "count",
            type = "number"
        }
    }, "nil"),
    removeSpeedMultiplier = v4("id", "string"),
    removeJumpHeightMultiplier = v4("id", "string"),
    removeAdditionalAirJumps = v4("id", "string"),
    setScale = v4("scale", "number")
}
local t4 = {
    setCFrame = v4("cframe", "CFrame"),
    getCFrame = scriptSignature({}, "CFrame", nil),
    position = v4("position", "Vector3"),
    setPosition = v4("position", "Vector3"),
    getPosition = scriptSignature({}, "Vector3", nil),
    rotate = v4("rotation", "Vector3"),
    setRotation = v4("rotation", "Vector3"),
    getRotation = scriptSignature({}, "Vector3", nil),
    scale = v4("scale", "number"),
    setScale = v4("scale", "number"),
    getScale = scriptSignature({}, "number", nil),
    setCollidable = v4("collidable", "bool"),
    setAnchored = v4("anchored", "bool"),
    setTransparency = v4("transparency", "number"),
    destroy = scriptSignature({}, "nil", nil)
}
local t5 = {
    setPosition = v4("position", "Vector3"),
    getPosition = scriptSignature({}, "Vector3", nil),
    setRotation = v4("rotation", "Vector3"),
    getRotation = scriptSignature({}, "Vector3", nil),
    setCFrame = v4("cframe", "CFrame"),
    getCFrame = scriptSignature({}, "CFrame", nil),
    setSize = v4("size", "Vector3"),
    getSize = scriptSignature({}, "Vector3", nil),
    setCollidable = v4("collidable", "bool"),
    setAnchored = v4("anchored", "bool"),
    setTransparency = v4("transparency", "number"),
    getTransparency = scriptSignature({}, "number", nil),
    setTexture = v4("itemType", "ItemType"),
    destroy = scriptSignature({}, "nil", nil)
}
local t6 = {
    emit = scriptSignature({
        {
            name = "amount",
            type = "number",
            optional = true
        }
    }, "nil"),
    clear = scriptSignature({}, "nil", nil),
    setLockedToPart = v4("locked", "bool"),
    setTexture = v4("texture", "string"),
    setColor = v4("color", "ColorSequence"),
    setRate = v4("rate", "number"),
    getRate = scriptSignature({}, "number", nil),
    setPosition = v4("position", "Vector3"),
    getPosition = scriptSignature({}, "Vector3", nil),
    setRotation = v4("rotation", "Vector3"),
    getRotation = scriptSignature({}, "Vector3", nil),
    setCFrame = v4("cframe", "CFrame"),
    getCFrame = scriptSignature({}, "CFrame", nil),
    setRegionSize = v4("size", "Vector3"),
    getRegionSize = scriptSignature({}, "Vector3", nil),
    setSize = v4("size", "NumberSequence"),
    getSize = scriptSignature({}, "NumberSequence", nil),
    setTransparency = v4("transparency", "NumberSequence"),
    getTransparency = scriptSignature({}, "NumberSequence", nil),
    setBrightness = v4("brightness", "number"),
    setSpeed = v4("speed", "NumberRange"),
    setAcceleration = v4("acceleration", "Vector3"),
    setDrag = v4("drag", "number"),
    setLifetime = v4("lifetime", "NumberRange"),
    setParticleOrientation = v4("orientation", "ParticleOrientation"),
    setParticleRotation = v4("rotation", "NumberRange"),
    setRotSpeed = v4("speed", "NumberRange"),
    setLightInfluence = v4("influence", "number"),
    setLightEmission = v4("emission", "number"),
    setSquash = v4("squash", "NumberSequence"),
    setSpreadAngle = v4("angle", "Vector2"),
    setTimeScale = v4("timeScale", "number"),
    setEnabled = v4("enabled", "bool"),
    destroy = scriptSignature({}, "nil", nil)
}
local t7 = {}

for v6, v7 in qualifySignatures("Entity", t1) do
    t7[v6] = v7
end

for v8, v9 in qualifySignatures("Player", t3) do
    t7[v8] = v9
end

local t8 = {}

for v10, v11 in t1 do
    t8[v10] = v11
end

for v12, v13 in t2 do
    t8[v12] = v13
end

for v14, v15 in qualifySignatures("Creature", t8) do
    t7[v14] = v15
end

local t9 = {}

for v16, v17 in t1 do
    t9[v16] = v17
end

for v18, v19 in t2 do
    t9[v18] = v19
end

for v20, v21 in qualifySignatures("CreatureEntity", t9) do
    t7[v20] = v21
end

local t10 = {}

for v22, v23 in t1 do
    t10[v22] = v23
end

for v24, v25 in t2 do
    t10[v24] = v25
end

t10.jump = scriptSignature({}, "nil", nil)

for v26, v27 in qualifySignatures("ImageEntity", t10) do
    t7[v26] = v27
end

local t11 = {}

for v28, v29 in t1 do
    t11[v28] = v29
end

for v30, v31 in t2 do
    t11[v30] = v31
end

t11.jump = scriptSignature({}, "nil", nil)
t11.setArmor = v4("armor", "ItemType")
t11.setHandItem = v4("item", "ItemType")

for v32, v33 in qualifySignatures("KitEntity", t11) do
    t7[v32] = v33
end

local t12 = {
    getInGamePlayers = scriptSignature({}, "Player[]", nil)
}

for v34, v35 in qualifySignatures("Team", t12) do
    t7[v34] = v35
end

local t13 = {
    setCooldown = v4("cooldown", "number"),
    setItem = v4("itemType", "ItemType"),
    setMax = v4("max", "number"),
    setPosition = v4("position", "Vector3"),
    getPosition = scriptSignature({}, "Vector3", nil),
    dropItem = v4("item", "ItemType"),
    destroy = scriptSignature({}, "nil", nil)
}

for v36, v37 in qualifySignatures("Generator", t13) do
    t7[v36] = v37
end

local t14 = {
    getKeys = scriptSignature({}, "(Player | Team | string)[]", nil),
    addKey = scriptSignature({
        {
            name = "key",
            type = "Player | Team | string"
        },
        {
            name = "initialScore",
            type = "number",
            optional = true
        }
    }, "nil"),
    removeKey = v4("key", "Player | Team | string"),
    addScore = scriptSignature({
        {
            name = "key",
            type = "Player | Team | string"
        },
        {
            name = "amount",
            type = "number"
        }
    }, "nil"),
    subScore = scriptSignature({
        {
            name = "key",
            type = "Player | Team | string"
        },
        {
            name = "amount",
            type = "number"
        }
    }, "nil"),
    setScore = scriptSignature({
        {
            name = "key",
            type = "Player | Team | string"
        },
        {
            name = "amount",
            type = "number"
        }
    }, "nil"),
    getScore = v4("key", "Player | Team | string", "number | nil"),
    getPlace = v4("place", "number", "Player | Team | string | nil"),
    clear = scriptSignature({}, "nil", nil)
}

for v38, v39 in qualifySignatures("Leaderboard", t14) do
    t7[v38] = v39
end

for v40, v41 in qualifySignatures("Model", t4) do
    t7[v40] = v41
end

for v42, v43 in qualifySignatures("Part", t5) do
    t7[v42] = v43
end

for v44, v45 in qualifySignatures("ParticleEmitter", t6) do
    t7[v44] = v45
end

local t15 = {
    setColor = v4("color", "Color3"),
    setMaxProgress = v4("max", "number"),
    setText = v4("text", "string"),
    get = scriptSignature({}, "number", nil),
    add = v4("amount", "number"),
    sub = v4("amount", "number"),
    set = v4("amount", "number"),
    addPlayer = v4("player", "Player"),
    removePlayer = v4("player", "Player"),
    destroy = scriptSignature({}, "nil", nil)
}

for v46, v47 in qualifySignatures("ProgressBar", t15) do
    t7[v46] = v47
end

local t16 = {
    setObjectText = v4("text", "string"),
    setActionText = v4("text", "string"),
    setActivationDistance = v4("distanceStuds", "number"),
    setKeyboardKey = v4("keyCode", "KeyCode"),
    setKeyCode = v4("keyCode", "KeyCode"),
    setHoldDuration = v4("durationSec", "number"),
    setPosition = v4("position", "Vector3"),
    getPosition = scriptSignature({}, "Vector3", nil),
    onActivated = v4("callback", "(player: Player) => nil"),
    destroy = scriptSignature({}, "nil", nil)
}

for v48, v49 in qualifySignatures("Prompt", t16) do
    t7[v48] = v49
end

local t17 = {
    setText = v4("text", "string"),
    setFont = v4("font", "Font"),
    setPosition = v4("position", "Vector3"),
    getPosition = scriptSignature({}, "Vector3", nil),
    setTextColor = v4("color", "Color3"),
    setBackgroundColor = v4("color", "Color3"),
    setTextTransparency = v4("transparency", "number"),
    setBackgroundTransparency = v4("transparency", "number"),
    setSize = v4("size", "UDim2"),
    getSize = scriptSignature({}, "UDim2", nil),
    setMaxDistance = v4("distance", "number"),
    destroy = scriptSignature({}, "nil", nil)
}

for v50, v51 in qualifySignatures("TextLabel", t17) do
    t7[v50] = v51
end

return {
    DOCUMENTED_OBJECT_SIGNATURES = t7,
    DOCUMENTED_OBJECT_FIELDS = {
        Block = {
            {
                name = "blockType",
                kind = "Field",
                type = "ItemType"
            },
            {
                name = "position",
                kind = "Field",
                type = "Vector3"
            },
            {
                name = "placedByUserId",
                kind = "Field",
                type = "number"
            }
        },
        Player = {
            {
                name = "name",
                kind = "Field",
                type = "string"
            },
            {
                name = "displayName",
                kind = "Field",
                type = "string"
            },
            {
                name = "userId",
                kind = "Field",
                type = "number"
            }
        },
        Team = {
            {
                name = "name",
                kind = "Field",
                type = "string"
            },
            {
                name = "id",
                kind = "Field",
                type = "string"
            }
        },
        Creature = {
            {
                name = "creatureType",
                kind = "Field",
                type = "CreatureType"
            },
            {
                name = "player",
                kind = "Field",
                type = "Player | nil"
            },
            {
                name = "team",
                kind = "Field",
                type = "Team | nil"
            }
        },
        CreatureEntity = {
            {
                name = "creatureType",
                kind = "Field",
                type = "CreatureType"
            },
            {
                name = "player",
                kind = "Field",
                type = "Player | nil"
            },
            {
                name = "team",
                kind = "Field",
                type = "Team | nil"
            }
        },
        ImageEntity = {
            {
                name = "image",
                kind = "Field",
                type = "string | nil"
            },
            {
                name = "team",
                kind = "Field",
                type = "Team | nil"
            }
        },
        KitEntity = {
            {
                name = "kitType",
                kind = "Field",
                type = "KitType"
            }
        },
        Model = {
            {
                name = "modelName",
                kind = "Field",
                type = "string"
            }
        }
    }
}
