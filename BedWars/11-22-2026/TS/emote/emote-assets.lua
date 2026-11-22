-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "asphalt-helpers")
local GetAsphaltAsset, GetAsphaltAssetFromPath = v2.GetAsphaltAsset, v2.GetAsphaltAssetFromPath
local t1 = {}
local v3 = v1.values(EmoteType)
local setEmoteAssets

local function setupEmotes() -- line: 11
    -- upvalues: GetAsphaltAssetFromPath (copy), setEmoteAssets (ref)
    local v4 = GetAsphaltAssetFromPath({ "locker", "emotes" })

    if type(v4) == "table" then
        setEmoteAssets(v4)
    end
end

function setEmoteAssets(p1) -- line: 17
    -- upvalues: v1 (copy), GetAsphaltAsset (copy), t1 (copy), v3 (copy), setEmoteAssets (ref)
    for _, v5 in v1.keys(p1) do
        if type(v5) == "string" then
            local v6 = p1[v5]

            if type(v6) == "table" then
                setEmoteAssets(v6)
            elseif type(v6) == "string" and table.find(v3, v5) ~= nil then
                t1[v5] = GetAsphaltAsset(v5, p1)
            end
        end
    end
end

local function getEmoteAsset(p2) -- line: 34
    -- upvalues: t1 (copy)
    return t1[p2]
end

local function getEmoteAssetFromString(p3) -- line: 38
    -- upvalues: t1 (copy)
    return t1[p3]
end

local v8 = GetAsphaltAssetFromPath({ "locker", "emotes" })

if type(v8) == "table" then
    setEmoteAssets(v8)
end

return {
    getEmoteAsset = getEmoteAsset,
    getEmoteAssetFromString = getEmoteAssetFromString,
    EmoteAssets = t1
}
