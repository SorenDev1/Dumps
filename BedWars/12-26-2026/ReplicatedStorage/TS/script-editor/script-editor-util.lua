-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitServer = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitServer
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService = services.Players, services.RunService
local MapSaveUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "map", "map-save-util").MapSaveUtil
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "ScriptEditorUtil"
    end
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
end

function self.isFiniteInteger(p2, p3) -- line: 29
    local v3 = type(p3) == "number"

    if not v3 then
        return v3
    end

    if p3 == p3 and math.abs(p3) <= p2.MAX_SAFE_INTEGER then
        return p3 == math.floor(p3)
    end

    return false
end

function self.isValidUtf8(p4, p5) -- line: 37
    local function v4() -- line: 38
        -- upvalues: p5 (copy)
        for v5, v6 in utf8.graphemes(p5) do
            local t4 = {
                v5,
                v6
            }
        end
    end

    return (pcall(v4))
end

function self.setServerScriptDataReady(p6, p7) -- line: 45
    -- upvalues: RunService (copy)
    if not RunService:IsClient() then
        p6.serverScriptDataReady = p7
    end
end

function self.isServerScriptDataReady(p8) -- line: 50
    return p8.serverScriptDataReady
end

function self.truncateConsoleMessage(p9, p10) -- line: 53
    if #p10 <= p9.MAX_CONSOLE_MESSAGE_LENGTH then
        return p10
    end

    return string.sub(p10, 1, p9.MAX_CONSOLE_MESSAGE_LENGTH - #p9.CONSOLE_TRUNCATED_MESSAGE_SUFFIX) .. p9.CONSOLE_TRUNCATED_MESSAGE_SUFFIX
end

function self.hasScriptEditorPermission(p11, p12) -- line: 59
    return p11:getScriptEditorAccess(p12).allowed
end

function self.getScriptEditorAccess(p13, p14) -- line: 62
    -- upvalues: KnitServer (copy), RunService (copy), MapSaveUtil (copy), PlaceUtil (copy)
    if RunService:IsClient() or KnitServer.Services.BedwarsPermissionService:playerHasPermission(p14, "admin") then
        return {
            allowed = true
        }
    end

    local CustomMatchService = KnitServer.Services.CustomMatchService

    if not CustomMatchService:isCustomMatch() or not CustomMatchService:isCustomMatchAdmin(p14) then
        return {
            allowed = false
        }
    end

    if PlaceUtil.isGameServer() then
        if not p13.serverScriptDataReady then
            return {
                allowed = false
            }
        end

        local v8 = KnitServer.Services.MapService:getMapDocument()

        if not v8 then
            return {
                allowed = false
            }
        end

        local v9 = v8:getLoadedCustomMapSave()

        if (if v9 == nil then v9 else v9.copylock) and not MapSaveUtil:canBypassCopylock(p14, v9.creator) then
            local v10 = CustomMatchService:getCustomMatchHost()

            if v10 == nil or not MapSaveUtil:canBypassCopylock(v10, v9.creator) then
                return {
                    allowed = false,
                    denial = "copylocked"
                }
            end
        end
    end

    return {
        allowed = true
    }
end

function self.hasScriptCollaborationPermission(p15, p16) -- line: 126
    -- upvalues: KnitServer (copy), RunService (copy), PlaceUtil (copy)
    if RunService:IsClient() then
        return true
    end

    if KnitServer.Services.CustomMatchService:isCustomMatch() and (not PlaceUtil.isGameServer() or p15.serverScriptDataReady) then
        return p15:hasScriptEditorPermission(p16)
    end

    return false
end

function self.getAllPlayersWithScriptEditPerms(p17) -- line: 139
    -- upvalues: Players (copy), self (copy)
    local t5 = {}
    local n1 = 0

    for v11, player in (Players:GetPlayers()) do
        local v12 = v11 - 1

        if self:hasScriptEditorPermission(player) == true then
            n1 += 1
            t5[n1] = player
        end
    end

    return t5
end

function self.cleanScriptName(p18, p19) -- line: 156
    local v14 = p18:liveCleanScriptName(if string.sub(string.lower(p19), -4) == ".lua" then string.sub(p19, 1, -5) else p19)
    local v15 = string.gsub(v14, "-*$", "")

    return (string.gsub(v15, "_*$", ""))
end

function self.getUniqueScriptName(p20, p21, p22) -- line: 163
    local v16 = p20:cleanScriptName(p21)

    if v16 == "" or table.find(p22, v16) == nil then
        return v16
    end

    local n2 = 1
    local v17

    while true do
        local v18 = "-" .. tostring(n2)

        v17 = string.sub(v16, 1, (math.max(1, p20.MAX_SCRIPT_NAME_LENGTH - #v18))) .. v18

        if table.find(p22, v17) == nil then
            break
        end

        n2 += 1
    end

    return v17
end

function self.liveCleanScriptName(p23, p24) -- line: 179
    local v21 = string.gsub(p24, " +", "-")
    local v22 = string.gsub(v21, "[^a-zA-Z0-9_-]", "")
    local v23 = string.gsub(v22, "-+", "-")
    local _ = string.gsub(v23, "_+", "_")
    local v24 = string.gsub(_, "^-*", "")

    return (string.sub(string.gsub(v24, "^_*", ""), 1, p23.MAX_SCRIPT_NAME_LENGTH))
end

function self.setModelCollisions(p25, p26, p27) -- line: 190
    for v26, descendant in (p26:GetDescendants()) do
        local v27 = v26 - 1

        if descendant:IsA("MeshPart") or descendant:IsA("BasePart") then
            descendant.CanCollide = p27
        end
    end
end

function self.setModelAnchored(p28, p29, p30) -- line: 201
    for v28, descendant in (p29:GetDescendants()) do
        local v29 = v28 - 1

        if descendant:IsA("MeshPart") or descendant:IsA("BasePart") then
            descendant.Anchored = p30
            descendant.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
        end
    end
end

function self.setModelTransparency(p31, p32, p33) -- line: 213
    for v30, descendant in (p32:GetDescendants()) do
        local v31 = v30 - 1

        if descendant:IsA("BasePart") or descendant:IsA("MeshPart") or descendant:IsA("Decal") or descendant:IsA("Texture") then
            descendant.Transparency = p33
        end
    end
end

self.MAX_SAFE_INTEGER = 9007199254740991
self.MAX_SCRIPTS = 512
self.MAX_SCRIPT_LENGTH = 3E+05
self.MAX_TOTAL_SCRIPT_SOURCE_LENGTH = 1500000
self.MAX_SCRIPT_NAME_LENGTH = 32
self.MAX_VISIBLE_CONSOLE_GROUPS = 500
self.MAX_RETAINED_CONSOLE_OCCURRENCES = 500
self.MAX_BUFFERED_CONSOLE_LINES = 500
self.MAX_CONSOLE_MESSAGE_LENGTH = 90000
self.CONSOLE_TRUNCATED_MESSAGE_SUFFIX = "\n... output truncated"
self.serverScriptDataReady = false

return {
    ScriptEditorLockedAttribute = "ScriptEditorLocked",
    ScriptEditorUtil = self
}
