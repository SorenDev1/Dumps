-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local SCRIPT_ABILITY_TYPES = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "types", "script-ability-type").SCRIPT_ABILITY_TYPES
local CustomMatchRole = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "custom-match", "custom-match-role").CustomMatchRole
local DisasterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "disaster", "disaster-type").DisasterType
local WeaponEnchantType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-type").WeaponEnchantType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local MonsterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "monster", "monster-type").MonsterType
local MountType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mount", "mount-type").MountType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local VehicleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "vehicle", "vehicle-type").VehicleType
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-language-meta-helpers")
local enumFields, qualifySignatures, robloxEnumFields, scriptSignature = v1.enumFields, v1.qualifySignatures, v1.robloxEnumFields, v1.scriptSignature
local ScriptModelType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "types", "script-model-type").ScriptModelType

local function v2(p1, p2) -- line: 21
    -- upvalues: scriptSignature (copy)
    local v3 = if p1 == nil then "nil" else p1

    return scriptSignature({}, v3, p2)
end

local function v4(p3, p4, p5) -- line: 27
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
    "__G",
    "AbilityType",
    "CreatureType",
    "DisasterType",
    "EnchantType",
    "Font",
    "ItemType",
    "KeyCode",
    "KitType",
    "MatchRole",
    "MatchState",
    "ModelType",
    "MountType",
    "ParticleOrientation",
    "RotationOrder",
    "SoundType",
    "StatusEffectType",
    "VehicleType",
    "error",
    "getmetatable",
    "inspect",
    "ipairs",
    "pairs",
    "print",
    "require",
    "setmetatable",
    "tick",
    "tonumber",
    "tostring",
    "wait",
    "warn"
}
local t2 = {
    "CFrame",
    "Color3",
    "ColorSequence",
    "ColorSequenceKeypoint",
    "NumberRange",
    "NumberSequence",
    "NumberSequenceKeypoint",
    "UDim2",
    "Vector2",
    "Vector3",
    "math",
    "os",
    "string",
    "table",
    "task"
}
local t3 = {
    pairs = v4("value", "table", "any"),
    ipairs = v4("value", "table", "any"),
    wait = scriptSignature({
        {
            name = "duration",
            type = "number",
            optional = true
        }
    }, "number"),
    tick = scriptSignature({}, "number", nil),
    tostring = v4("value", "any", "string"),
    tonumber = scriptSignature({
        {
            name = "value",
            type = "string | number"
        },
        {
            name = "radix",
            type = "number",
            optional = true
        }
    }, "number | nil"),
    inspect = scriptSignature({
        {
            name = "value",
            type = "any",
            description = "The value to inspect."
        },
        {
            name = "depth",
            type = "number",
            optional = true,
            description = "Maximum nested table depth. Defaults to 4 and is limited to 10."
        }
    }, "string", "Returns a readable, multiline representation of a value. Script objects include their public stored data without invoking methods."),
    print = scriptSignature({
        {
            name = "value",
            type = "any"
        }
    }, "nil", nil, true),
    warn = scriptSignature({
        {
            name = "value",
            type = "any"
        }
    }, "nil", "Writes a warning to the script console without stopping execution.", true),
    error = scriptSignature({
        {
            name = "message",
            type = "any"
        },
        {
            name = "level",
            type = "number",
            optional = true
        }
    }, "nil", "Raises a runtime error and stops the current script or callback."),
    getmetatable = scriptSignature({
        {
            name = "value",
            type = "table"
        }
    }, "table | nil", "Returns a metatable assigned through the script sandbox. Sandbox services and game object wrappers are protected.")
}
local t4 = {}

for v6, v7 in scriptSignature({
        {
            name = "value",
            type = "T"
        },
        {
            name = "metatable",
            type = "table | nil"
        }
    }, "T", "Assigns or removes a metatable on an unprotected table. Sandbox services and game object wrappers are protected.") do
    t4[v6] = v7
end

t4.genericParameters = {
    {
        name = "T",
        constraintTypeName = "table"
    }
}
t3.setmetatable = t4
t3.require = v4("scriptName", "string", "any")
t3["os.clock"] = scriptSignature({}, "number", nil)
t3["os.time"] = scriptSignature({}, "number", nil)

local t5 = {}

for v8, v9 in scriptSignature({
        {
            name = "list",
            type = "{T}"
        },
        {
            name = "value",
            type = "T"
        }
    }, "nil", "Appends a value to the list. To insert at a specific position, use table.insert(list, value, position).") do
    t5[v8] = v9
end

t5.genericParameters = {
    {
        name = "T",
        constraintTypeName = "any"
    }
}
t5.overloads = {
    scriptSignature({
        {
            name = "list",
            type = "{T}"
        },
        {
            name = "value",
            type = "T"
        },
        {
            name = "position",
            type = "number"
        }
    }, "nil", "Inserts the value at a one-based position using the custom script API's list, value, position order.")
}
t3["table.insert"] = t5

local t6 = {}

for v10, v11 in scriptSignature({
        {
            name = "list",
            type = "{T}"
        },
        {
            name = "value",
            type = "T"
        },
        {
            name = "start",
            type = "number",
            optional = true
        }
    }, "number | nil") do
    t6[v10] = v11
end

t6.genericParameters = {
    {
        name = "T",
        constraintTypeName = "any"
    }
}
t3["table.find"] = t6

local t7 = {}

for v12, v13 in scriptSignature({
        {
            name = "list",
            type = "{T}"
        },
        {
            name = "position",
            type = "number",
            optional = true
        }
    }, "T | nil") do
    t7[v12] = v13
end

t7.genericParameters = {
    {
        name = "T",
        constraintTypeName = "any"
    }
}
t3["table.remove"] = t7
t3["table.clear"] = v4("value", "table")

local t8 = {}

for v14, v15 in scriptSignature({
        {
            name = "list",
            type = "{T}"
        },
        {
            name = "comparator",
            type = "(a: T, b: T) => bool",
            optional = true
        }
    }, "nil") do
    t8[v14] = v15
end

t8.genericParameters = {
    {
        name = "T",
        constraintTypeName = "any"
    }
}
t3["table.sort"] = t8
t3["table.getn"] = v4("value", "table", "number")

local t9 = {}

for v16, v17 in v4("value", "T", "T") do
    t9[v16] = v17
end

t9.genericParameters = {
    {
        name = "T",
        constraintTypeName = "table"
    }
}
t3["table.freeze"] = t9
t3["table.isFrozen"] = v4("value", "table", "bool")

local t10 = {}

for v18, v19 in scriptSignature({
        {
            name = "count",
            type = "number"
        },
        {
            name = "value",
            type = "T",
            optional = true
        }
    }, "{T}") do
    t10[v18] = v19
end

t10.genericParameters = {
    {
        name = "T",
        constraintTypeName = "any"
    }
}
t3["table.create"] = t10
t3["math.random"] = scriptSignature({
    {
        name = "minimum",
        type = "number",
        optional = true
    },
    {
        name = "maximum",
        type = "number",
        optional = true
    }
}, "number")
t3["math.abs"] = v4("value", "number", "number")
t3["math.cos"] = v4("value", "number", "number")
t3["math.sin"] = v4("value", "number", "number")
t3["math.tan"] = v4("value", "number", "number")
t3["math.max"] = scriptSignature({
    {
        name = "values",
        type = "number"
    }
}, "number", nil, true)
t3["math.min"] = scriptSignature({
    {
        name = "values",
        type = "number"
    }
}, "number", nil, true)
t3["math.clamp"] = scriptSignature({
    {
        name = "value",
        type = "number"
    },
    {
        name = "minimum",
        type = "number"
    },
    {
        name = "maximum",
        type = "number"
    }
}, "number")
t3["math.pow"] = scriptSignature({
    {
        name = "value",
        type = "number"
    },
    {
        name = "power",
        type = "number"
    }
}, "number")
t3["math.floor"] = v4("value", "number", "number")
t3["math.ceil"] = v4("value", "number", "number")
t3["math.round"] = v4("value", "number", "number")
t3["math.acos"] = v4("value", "number", "number")
t3["math.asin"] = v4("value", "number", "number")
t3["math.atan"] = v4("value", "number", "number")
t3["math.atan2"] = scriptSignature({
    {
        name = "y",
        type = "number"
    },
    {
        name = "x",
        type = "number"
    }
}, "number")
t3["math.exp"] = v4("value", "number", "number")
t3["math.cosh"] = v4("value", "number", "number")
t3["math.sinh"] = v4("value", "number", "number")
t3["math.tanh"] = v4("value", "number", "number")
t3["math.sqrt"] = v4("value", "number", "number")
t3["math.log"] = scriptSignature({
    {
        name = "value",
        type = "number"
    },
    {
        name = "base",
        type = "number",
        optional = true
    }
}, "number")
t3["task.wait"] = scriptSignature({
    {
        name = "duration",
        type = "number",
        optional = true
    }
}, "number")
t3["task.spawn"] = v4("callback", "(...any) => nil")
t3["task.delay"] = scriptSignature({
    {
        name = "duration",
        type = "number"
    },
    {
        name = "callback",
        type = "(...any) => nil"
    }
}, "nil")
t3["string.includes"] = scriptSignature({
    {
        name = "value",
        type = "string"
    },
    {
        name = "search",
        type = "string"
    }
}, "bool")
t3["string.startsWith"] = scriptSignature({
    {
        name = "value",
        type = "string"
    },
    {
        name = "prefix",
        type = "string"
    }
}, "bool")
t3["string.endsWith"] = scriptSignature({
    {
        name = "value",
        type = "string"
    },
    {
        name = "suffix",
        type = "string"
    }
}, "bool")
t3["string.lower"] = v4("value", "string", "string")
t3["string.upper"] = v4("value", "string", "string")
t3["string.split"] = scriptSignature({
    {
        name = "value",
        type = "string"
    },
    {
        name = "separator",
        type = "string"
    }
}, "string[]")
t3["Color3.new"] = scriptSignature({
    {
        name = "red",
        type = "number",
        optional = true
    },
    {
        name = "green",
        type = "number",
        optional = true
    },
    {
        name = "blue",
        type = "number",
        optional = true
    }
}, "Color3")
t3["Color3.fromRGB"] = scriptSignature({
    {
        name = "red",
        type = "number",
        optional = true
    },
    {
        name = "green",
        type = "number",
        optional = true
    },
    {
        name = "blue",
        type = "number",
        optional = true
    }
}, "Color3")
t3["Color3.fromHSV"] = scriptSignature({
    {
        name = "hue",
        type = "number"
    },
    {
        name = "saturation",
        type = "number"
    },
    {
        name = "value",
        type = "number"
    }
}, "Color3")

local t11 = {}

for v20, v21 in v4("color", "Color3", "number") do
    t11[v20] = v21
end

t11.returns = {
    {
        name = "hue",
        typeName = "number"
    },
    {
        name = "saturation",
        typeName = "number"
    },
    {
        name = "value",
        typeName = "number"
    }
}
t3["Color3.toHSV"] = t11
t3["Color3.fromHex"] = v4("hex", "string", "Color3")
t3["UDim2.new"] = scriptSignature({
    {
        name = "xScale",
        type = "number",
        optional = true
    },
    {
        name = "xOffset",
        type = "number",
        optional = true
    },
    {
        name = "yScale",
        type = "number",
        optional = true
    },
    {
        name = "yOffset",
        type = "number",
        optional = true
    }
}, "UDim2")
t3["UDim2.fromOffset"] = scriptSignature({
    {
        name = "x",
        type = "number",
        optional = true
    },
    {
        name = "y",
        type = "number",
        optional = true
    }
}, "UDim2")
t3["UDim2.fromScale"] = scriptSignature({
    {
        name = "x",
        type = "number",
        optional = true
    },
    {
        name = "y",
        type = "number",
        optional = true
    }
}, "UDim2")
t3["Vector2.new"] = scriptSignature({
    {
        name = "x",
        type = "number",
        optional = true
    },
    {
        name = "y",
        type = "number",
        optional = true
    }
}, "Vector2")
t3["Vector3.new"] = scriptSignature({
    {
        name = "x",
        type = "number",
        optional = true
    },
    {
        name = "y",
        type = "number",
        optional = true
    },
    {
        name = "z",
        type = "number",
        optional = true
    }
}, "Vector3")
t3["NumberRange.new"] = scriptSignature({
    {
        name = "minimum",
        type = "number"
    },
    {
        name = "maximum",
        type = "number",
        optional = true
    }
}, "NumberRange")
t3["NumberSequence.new"] = scriptSignature({
    {
        name = "value",
        type = "number | NumberSequenceKeypoint[]"
    },
    {
        name = "endValue",
        type = "number",
        optional = true
    }
}, "NumberSequence")
t3["NumberSequenceKeypoint.new"] = scriptSignature({
    {
        name = "time",
        type = "number"
    },
    {
        name = "value",
        type = "number"
    },
    {
        name = "envelope",
        type = "number",
        optional = true
    }
}, "NumberSequenceKeypoint")
t3["ColorSequence.new"] = scriptSignature({
    {
        name = "value",
        type = "Color3 | ColorSequenceKeypoint[]"
    },
    {
        name = "endValue",
        type = "Color3",
        optional = true
    }
}, "ColorSequence")
t3["ColorSequenceKeypoint.new"] = scriptSignature({
    {
        name = "time",
        type = "number"
    },
    {
        name = "value",
        type = "Color3"
    }
}, "ColorSequenceKeypoint")
t3["CFrame.new"] = scriptSignature({
    {
        name = "values",
        type = "number | Vector3"
    }
}, "CFrame", nil, true)
t3["CFrame.Angles"] = scriptSignature({
    {
        name = "x",
        type = "number"
    },
    {
        name = "y",
        type = "number"
    },
    {
        name = "z",
        type = "number"
    }
}, "CFrame")
t3["CFrame.fromAxisAngle"] = scriptSignature({
    {
        name = "unit",
        type = "Vector3"
    },
    {
        name = "rotation",
        type = "number"
    }
}, "CFrame")
t3["CFrame.fromEulerAngles"] = scriptSignature({
    {
        name = "x",
        type = "number"
    },
    {
        name = "y",
        type = "number"
    },
    {
        name = "z",
        type = "number"
    },
    {
        name = "order",
        type = "RotationOrder",
        optional = true
    }
}, "CFrame")
t3["CFrame.fromEulerAnglesXYZ"] = scriptSignature({
    {
        name = "x",
        type = "number"
    },
    {
        name = "y",
        type = "number"
    },
    {
        name = "z",
        type = "number"
    }
}, "CFrame")
t3["CFrame.fromEulerAnglesYXZ"] = scriptSignature({
    {
        name = "x",
        type = "number"
    },
    {
        name = "y",
        type = "number"
    },
    {
        name = "z",
        type = "number"
    }
}, "CFrame")
t3["CFrame.fromMatrix"] = scriptSignature({
    {
        name = "position",
        type = "Vector3"
    },
    {
        name = "xVector",
        type = "Vector3"
    },
    {
        name = "yVector",
        type = "Vector3"
    },
    {
        name = "zVector",
        type = "Vector3",
        optional = true
    }
}, "CFrame")
t3["CFrame.fromOrientation"] = scriptSignature({
    {
        name = "x",
        type = "number"
    },
    {
        name = "y",
        type = "number"
    },
    {
        name = "z",
        type = "number"
    }
}, "CFrame")
t3["CFrame.lookAt"] = scriptSignature({
    {
        name = "at",
        type = "Vector3"
    },
    {
        name = "lookAt",
        type = "Vector3"
    },
    {
        name = "up",
        type = "Vector3",
        optional = true
    }
}, "CFrame")
t3["CFrame.lookAlong"] = scriptSignature({
    {
        name = "at",
        type = "Vector3"
    },
    {
        name = "direction",
        type = "Vector3"
    },
    {
        name = "up",
        type = "Vector3",
        optional = true
    }
}, "CFrame")

local t12 = {}
local t13 = {
    Abs = scriptSignature({}, "Vector2", nil),
    Ceil = scriptSignature({}, "Vector2", nil),
    Floor = scriptSignature({}, "Vector2", nil),
    Sign = scriptSignature({}, "Vector2", nil),
    Angle = scriptSignature({
        {
            name = "other",
            type = "Vector2"
        },
        {
            name = "isSigned",
            type = "bool",
            optional = true
        }
    }, "number"),
    Dot = v4("other", "Vector2", "number"),
    Lerp = scriptSignature({
        {
            name = "goal",
            type = "Vector2"
        },
        {
            name = "alpha",
            type = "number"
        }
    }, "Vector2"),
    Cross = v4("other", "Vector2", "number"),
    Min = scriptSignature({
        {
            name = "vectors",
            type = "Vector2"
        }
    }, "Vector2", nil, true),
    Max = scriptSignature({
        {
            name = "vectors",
            type = "Vector2"
        }
    }, "Vector2", nil, true)
}

for v22, v23 in qualifySignatures("Vector2", t13) do
    t12[v22] = v23
end

local t14 = {
    Abs = scriptSignature({}, "Vector3", nil),
    Ceil = scriptSignature({}, "Vector3", nil),
    Floor = scriptSignature({}, "Vector3", nil),
    Sign = scriptSignature({}, "Vector3", nil),
    Lerp = scriptSignature({
        {
            name = "goal",
            type = "Vector3"
        },
        {
            name = "alpha",
            type = "number"
        }
    }, "Vector3"),
    Dot = v4("other", "Vector3", "number"),
    Cross = v4("other", "Vector3", "Vector3"),
    FuzzyEq = scriptSignature({
        {
            name = "other",
            type = "Vector3"
        },
        {
            name = "epsilon",
            type = "number",
            optional = true
        }
    }, "bool"),
    Min = scriptSignature({
        {
            name = "vectors",
            type = "Vector3"
        }
    }, "Vector3", nil, true),
    Max = scriptSignature({
        {
            name = "vectors",
            type = "Vector3"
        }
    }, "Vector3", nil, true),
    Angle = scriptSignature({
        {
            name = "other",
            type = "Vector3"
        },
        {
            name = "axis",
            type = "Vector3",
            optional = true
        }
    }, "number")
}

for v24, v25 in qualifySignatures("Vector3", t14) do
    t12[v24] = v25
end

local t15 = {
    Lerp = scriptSignature({
        {
            name = "goal",
            type = "Color3"
        },
        {
            name = "alpha",
            type = "number"
        }
    }, "Color3")
}
local t16 = {}

for v26, v27 in scriptSignature({}, "number", nil) do
    t16[v26] = v27
end

t16.returns = {
    {
        name = "hue",
        typeName = "number"
    },
    {
        name = "saturation",
        typeName = "number"
    },
    {
        name = "value",
        typeName = "number"
    }
}
t15.ToHSV = t16
t15.ToHex = scriptSignature({}, "string", nil)

for v28, v29 in qualifySignatures("Color3", t15) do
    t12[v28] = v29
end

local t17 = {
    Inverse = scriptSignature({}, "CFrame", nil),
    Lerp = scriptSignature({
        {
            name = "goal",
            type = "CFrame"
        },
        {
            name = "alpha",
            type = "number"
        }
    }, "CFrame"),
    Orthonormalize = scriptSignature({}, "CFrame", nil),
    ToWorldSpace = v4("cframe", "CFrame", "CFrame"),
    ToObjectSpace = v4("cframe", "CFrame", "CFrame"),
    PointToWorldSpace = v4("point", "Vector3", "Vector3"),
    PointToObjectSpace = v4("point", "Vector3", "Vector3"),
    VectorToWorldSpace = v4("vector", "Vector3", "Vector3"),
    VectorToObjectSpace = v4("vector", "Vector3", "Vector3")
}
local t18 = {}

for v30, v31 in scriptSignature({}, "number", nil) do
    t18[v30] = v31
end

t18.returns = {
    {
        name = "x",
        typeName = "number"
    },
    {
        name = "y",
        typeName = "number"
    },
    {
        name = "z",
        typeName = "number"
    },
    {
        name = "r00",
        typeName = "number"
    },
    {
        name = "r01",
        typeName = "number"
    },
    {
        name = "r02",
        typeName = "number"
    },
    {
        name = "r10",
        typeName = "number"
    },
    {
        name = "r11",
        typeName = "number"
    },
    {
        name = "r12",
        typeName = "number"
    },
    {
        name = "r20",
        typeName = "number"
    },
    {
        name = "r21",
        typeName = "number"
    },
    {
        name = "r22",
        typeName = "number"
    }
}
t17.GetComponents = t18

local t19 = {}

for v32, v33 in scriptSignature({}, "number", nil) do
    t19[v32] = v33
end

t19.returns = {
    {
        name = "x",
        typeName = "number"
    },
    {
        name = "y",
        typeName = "number"
    },
    {
        name = "z",
        typeName = "number"
    }
}
t17.ToEulerAnglesXYZ = t19

local t20 = {}

for v34, v35 in scriptSignature({}, "number", nil) do
    t20[v34] = v35
end

t20.returns = {
    {
        name = "y",
        typeName = "number"
    },
    {
        name = "x",
        typeName = "number"
    },
    {
        name = "z",
        typeName = "number"
    }
}
t17.ToEulerAnglesYXZ = t20

local t21 = {}

for v36, v37 in scriptSignature({}, "number", nil) do
    t21[v36] = v37
end

t21.returns = {
    {
        name = "x",
        typeName = "number"
    },
    {
        name = "y",
        typeName = "number"
    },
    {
        name = "z",
        typeName = "number"
    }
}
t17.ToOrientation = t21

local t22 = {}

for v38, v39 in scriptSignature({}, "Vector3", nil) do
    t22[v38] = v39
end

t22.returns = {
    {
        name = "axis",
        typeName = "Vector3"
    },
    {
        name = "angle",
        typeName = "number"
    }
}
t17.ToAxisAngle = t22
t17.FuzzyEq = scriptSignature({
    {
        name = "other",
        type = "CFrame"
    },
    {
        name = "epsilon",
        type = "number",
        optional = true
    }
}, "bool")

for v40, v41 in qualifySignatures("CFrame", t17) do
    t12[v40] = v41
end

for v42, v43 in qualifySignatures("UDim2", {
        Lerp = scriptSignature({
            {
                name = "goal",
                type = "UDim2"
            },
            {
                name = "alpha",
                type = "number"
            }
        }, "UDim2")
    }) do
    t12[v42] = v43
end

local t23 = {}
local t24 = {}

for v44, v45 in scriptSignature({
        {
            name = "start",
            type = "number",
            optional = true
        },
        {
            name = "end",
            type = "number",
            optional = true
        }
    }, "number | nil") do
    t24[v44] = v45
end

t24.returns = {
    {
        name = "codepoints",
        typeName = "number",
        variadic = true
    }
}
t23.byte = t24

local t25 = {}

for v46, v47 in scriptSignature({
        {
            name = "pattern",
            type = "string"
        },
        {
            name = "start",
            type = "number",
            optional = true
        },
        {
            name = "plain",
            type = "bool",
            optional = true
        }
    }, "number | nil") do
    t25[v46] = v47
end

t25.returns = {
    {
        name = "start",
        typeName = "number | nil"
    },
    {
        name = "end",
        typeName = "number | nil"
    },
    {
        name = "captures",
        typeName = "string | number",
        variadic = true
    }
}
t23.find = t25
t23.format = scriptSignature({
    {
        name = "values",
        type = "number | string"
    }
}, "string", nil, true)
t23.gmatch = v4("pattern", "string", "any")

local t26 = {}

for v48, v49 in scriptSignature({
        {
            name = "pattern",
            type = "string"
        },
        {
            name = "replacement",
            type = "string | number | table | function"
        },
        {
            name = "limit",
            type = "number",
            optional = true
        }
    }, "string") do
    t26[v48] = v49
end

t26.returns = {
    {
        name = "result",
        typeName = "string"
    },
    {
        name = "replacements",
        typeName = "number"
    }
}
t23.gsub = t26
t23.lower = scriptSignature({}, "string", nil)

local t27 = {}

for v50, v51 in scriptSignature({
        {
            name = "pattern",
            type = "string"
        },
        {
            name = "start",
            type = "number",
            optional = true
        }
    }, "string | number | nil") do
    t27[v50] = v51
end

t27.returns = {
    {
        name = "captures",
        typeName = "string | number | nil",
        variadic = true
    }
}
t23.match = t27
t23.rep = v4("count", "number", "string")
t23.reverse = scriptSignature({}, "string", nil)
t23.split = v4("separator", "string", "string[]")
t23.sub = scriptSignature({
    {
        name = "start",
        type = "number"
    },
    {
        name = "end",
        type = "number",
        optional = true
    }
}, "string")
t23.upper = scriptSignature({}, "string", nil)

for v52, v53 in qualifySignatures("string", t23) do
    t12[v52] = v53
end

local t28 = {
    {
        name = "Name",
        kind = "Field",
        type = "string"
    },
    {
        name = "Value",
        kind = "Field",
        type = "number"
    },
    {
        name = "EnumType",
        kind = "Field",
        type = "Enum"
    }
}

return {
    DOCUMENTED_SCRIPT_BUILTINS = t1,
    DOCUMENTED_RUNTIME_LIBRARY_GLOBALS = t2,
    DOCUMENTED_RUNTIME_SIGNATURES = t3,
    DOCUMENTED_RUNTIME_INSTANCE_SIGNATURES = t12,
    DOCUMENTED_RUNTIME_INSTANCE_FIELDS = {
        AbilityType = {},
        CreatureType = {},
        DisasterType = {},
        EnchantType = {},
        ItemType = {},
        KitType = {},
        MatchRole = {},
        MatchState = {},
        ModelType = {},
        MountType = {},
        SoundType = {},
        StatusEffectType = {},
        VehicleType = {},
        KeyCode = t28,
        Font = t28,
        ParticleOrientation = t28,
        RotationOrder = t28,
        Vector2 = {
            {
                name = "X",
                kind = "Field",
                type = "number"
            },
            {
                name = "Y",
                kind = "Field",
                type = "number"
            },
            {
                name = "Unit",
                kind = "Field",
                type = "Vector2"
            },
            {
                name = "Magnitude",
                kind = "Field",
                type = "number"
            }
        },
        Vector3 = {
            {
                name = "X",
                kind = "Field",
                type = "number"
            },
            {
                name = "Y",
                kind = "Field",
                type = "number"
            },
            {
                name = "Z",
                kind = "Field",
                type = "number"
            },
            {
                name = "Unit",
                kind = "Field",
                type = "Vector3"
            },
            {
                name = "Magnitude",
                kind = "Field",
                type = "number"
            }
        },
        Color3 = {
            {
                name = "R",
                kind = "Field",
                type = "number"
            },
            {
                name = "G",
                kind = "Field",
                type = "number"
            },
            {
                name = "B",
                kind = "Field",
                type = "number"
            }
        },
        CFrame = {
            {
                name = "Position",
                kind = "Field",
                type = "Vector3"
            },
            {
                name = "Rotation",
                kind = "Field",
                type = "CFrame"
            },
            {
                name = "X",
                kind = "Field",
                type = "number"
            },
            {
                name = "Y",
                kind = "Field",
                type = "number"
            },
            {
                name = "Z",
                kind = "Field",
                type = "number"
            },
            {
                name = "LookVector",
                kind = "Field",
                type = "Vector3"
            },
            {
                name = "RightVector",
                kind = "Field",
                type = "Vector3"
            },
            {
                name = "UpVector",
                kind = "Field",
                type = "Vector3"
            },
            {
                name = "XVector",
                kind = "Field",
                type = "Vector3"
            },
            {
                name = "YVector",
                kind = "Field",
                type = "Vector3"
            },
            {
                name = "ZVector",
                kind = "Field",
                type = "Vector3"
            }
        },
        UDim2 = {
            {
                name = "X",
                kind = "Field",
                type = "UDim"
            },
            {
                name = "Y",
                kind = "Field",
                type = "UDim"
            },
            {
                name = "Width",
                kind = "Field",
                type = "UDim"
            },
            {
                name = "Height",
                kind = "Field",
                type = "UDim"
            }
        },
        NumberRange = {
            {
                name = "Min",
                kind = "Field",
                type = "number"
            },
            {
                name = "Max",
                kind = "Field",
                type = "number"
            }
        },
        NumberSequence = {
            {
                name = "Keypoints",
                kind = "Field",
                type = "NumberSequenceKeypoint[]"
            }
        },
        NumberSequenceKeypoint = {
            {
                name = "Envelope",
                kind = "Field",
                type = "number"
            },
            {
                name = "Time",
                kind = "Field",
                type = "number"
            },
            {
                name = "Value",
                kind = "Field",
                type = "number"
            }
        },
        ColorSequence = {
            {
                name = "Keypoints",
                kind = "Field",
                type = "ColorSequenceKeypoint[]"
            }
        },
        ColorSequenceKeypoint = {
            {
                name = "Time",
                kind = "Field",
                type = "number"
            },
            {
                name = "Value",
                kind = "Field",
                type = "Color3"
            }
        }
    },
    DOCUMENTED_RUNTIME_FIELDS = {
        AbilityType = enumFields(SCRIPT_ABILITY_TYPES, "AbilityType"),
        CreatureType = enumFields(MonsterType, "CreatureType"),
        DisasterType = enumFields(DisasterType, "DisasterType"),
        EnchantType = enumFields(WeaponEnchantType, "EnchantType"),
        ItemType = enumFields(ItemType, "ItemType"),
        KitType = enumFields(BedwarsKit, "KitType"),
        MatchRole = enumFields(CustomMatchRole, "MatchRole"),
        MatchState = enumFields(MatchState, "MatchState"),
        ModelType = enumFields(ScriptModelType, "ModelType"),
        MountType = enumFields(MountType, "MountType"),
        SoundType = enumFields(GameSound, "SoundType"),
        StatusEffectType = enumFields(StatusEffectType, "StatusEffectType"),
        VehicleType = enumFields(VehicleType, "VehicleType"),
        KeyCode = robloxEnumFields(Enum.KeyCode, "KeyCode"),
        Font = robloxEnumFields(Enum.Font, "Font"),
        ParticleOrientation = robloxEnumFields(Enum.ParticleOrientation, "ParticleOrientation"),
        RotationOrder = robloxEnumFields(Enum.RotationOrder, "RotationOrder"),
        Vector2 = {
            {
                name = "zero",
                kind = "Field",
                type = "Vector2"
            },
            {
                name = "one",
                kind = "Field",
                type = "Vector2"
            },
            {
                name = "xAxis",
                kind = "Field",
                type = "Vector2"
            },
            {
                name = "yAxis",
                kind = "Field",
                type = "Vector2"
            }
        },
        Vector3 = {
            {
                name = "zero",
                kind = "Field",
                type = "Vector3"
            },
            {
                name = "one",
                kind = "Field",
                type = "Vector3"
            },
            {
                name = "xAxis",
                kind = "Field",
                type = "Vector3"
            },
            {
                name = "yAxis",
                kind = "Field",
                type = "Vector3"
            },
            {
                name = "zAxis",
                kind = "Field",
                type = "Vector3"
            }
        },
        CFrame = {
            {
                name = "identity",
                kind = "Field",
                type = "CFrame"
            }
        },
        math = {
            {
                name = "pi",
                kind = "Field",
                type = "number",
                description = "The ratio of a circle's circumference to its diameter."
            },
            {
                name = "huge",
                kind = "Field",
                type = "number",
                description = "Positive infinity; larger than any other number."
            }
        }
    }
}
