-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").OfflinePlayerUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local WaterGunMode = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "water-gun", "water-gun-util").WaterGunMode
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local ScriptEditorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-editor-util").ScriptEditorUtil
local t1 = {
    teams = {},
    myTeam = nil,
    startTime = os.time() + 15,
    endTime = -1,
    matchState = MatchState.PRE,
    queueType = nil,
    teleportingToLobbyAtTime = -1,
    spectating = false,
    spectatingPlayer = nil,
    spectatingPlayerLocked = false,
    customMatch = nil,
    kitSelectionEnded = false,
    pregameVotingEnabled = false,
    sprayModeEnabled = false,
    teamScores = {},
    serverRegion = "",
    unlockedShopCategories = {},
    matchEvents = {},
    murderCoins = 0,
    scripts = {},
    scriptContents = {},
    scriptDiagnostics = {},
    scriptDiagnosticRevisions = {},
    consoleGroups = {},
    consoleOccurrenceCount = 0,
    nextConsoleGroupId = 0,
    openScript = nil,
    consoleOpen = false,
    infoOpen = true,
    syncOpen = false,
    scriptUpdateId = 0,
    scriptAnalysisUpdateId = 0,
    scriptsRunning = false,
    scriptCollaborationStatus = "disabled",
    scriptCollaborationConnectionId = nil,
    scriptCollaborationParticipants = {},
    scriptCollaborationPresences = {},
    scriptCollaborationDocumentGenerations = {},
    scriptCollaborationRecoveryConflicts = {},
    scriptCollaborationDeletedDrafts = {},
    scriptCollaborationFollowConnectionId = nil,
    activeGoose = nil,
    gooseHolder = nil,
    gooseOwnerTeam = nil,
    eggCountMap = {},
    dragonEggTeamScores = {},
    pvpArenaTeamHealth = {},
    matchEndSummaryVisible = false,
    honoredPlayers = {},
    waterGunMode = WaterGunMode.SINGLE_SHOT
}

return {
    GameReducer = function(p1, p2) -- GameReducer | line: 61
        -- upvalues: OfflinePlayerUtil (copy), v1 (copy), Players (copy), MatchState (copy), ScriptEditorUtil (copy), t1 (copy)
        local v2 = if p1 == nil then t1 else p1
        local type = p2.type

        if type == "GameSetSome" then
            local t2 = {}

            for v4, v5 in v2 do
                t2[v4] = v5
            end

            for v6, v7 in p2.data do
                t2[v6] = v7
            end

            return t2
        end

        if type == "GameSetScriptCollaborationState" then
            local t3 = {}

            for v8, v9 in v2 do
                t3[v8] = v9
            end

            t3.scriptCollaborationStatus = p2.data.scriptCollaborationStatus
            t3.scriptCollaborationConnectionId = p2.data.scriptCollaborationConnectionId
            t3.scriptCollaborationParticipants = p2.data.scriptCollaborationParticipants
            t3.scriptCollaborationPresences = p2.data.scriptCollaborationPresences
            t3.scriptCollaborationDocumentGenerations = p2.data.scriptCollaborationDocumentGenerations
            t3.scriptCollaborationRecoveryConflicts = p2.data.scriptCollaborationRecoveryConflicts
            t3.scriptCollaborationDeletedDrafts = p2.data.scriptCollaborationDeletedDrafts
            t3.scriptCollaborationFollowConnectionId = p2.data.scriptCollaborationFollowConnectionId

            return t3
        end

        local v3

        if type == "GameSetUnlockedShopCategories" then
            v3 = {}

            for v10, v11 in v2 do
                v3[v10] = v11
            end

            v3.unlockedShopCategories = p2.unlockedShopCategories

            return v3
        end

        local scriptName, v12

        if type == "GameSetTeams" then
            v3 = Players.LocalPlayer

            if v3 ~= nil then
                v3 = v3:GetAttribute("Team")
            end

            for v13, v14 in p2.teams do
                scriptName = v13 - 1

                if v14.id == v3 == true then
                    v12 = v14
                    break
                end

                v12 = nil
            end

            local t4 = {}

            for v15, v16 in v2 do
                t4[v15] = v16
            end

            t4.teams = p2.teams
            t4.myTeam = v12

            return t4
        end

        local teams, v17, v18, v19

        if type == "GameAddTeamMember" then
            v3 = p2.player.UserId == Players.LocalPlayer.UserId

            local t5

            teams = v2.myTeam

            if teams ~= nil then
                teams = teams.id
            end

            v12 = teams == p2.teamId
            teams = v2.teams

            v17 = function(p3) -- line: 138
                -- upvalues: p2 (copy), t5 (ref), OfflinePlayerUtil (copy)
                if p3.id ~= p2.teamId then
                    return p3
                end

                local t6 = {}

                for v20, v21 in p3 do
                    t6[v20] = v21
                end

                local t7 = {}
                local v22 = #t7

                for v23, v24 in p3.members do
                    v22 += 1
                    t7[v22] = { v23, v24 }
                end

                local t8 = {}

                for _, v25 in t7 do
                    t8[v25[1]] = v25[2]
                end

                t6.members = t8
                t5 = t6
                t5.members[p2.player.UserId] = OfflinePlayerUtil.getOfflinePlayer(p2.player)

                return t5
            end

            v19 = #teams
            v18 = table.create(v19)

            for v26, v27 in teams do
                v18[v26] = v17(v27, v26 - 1, teams)
            end

            v17 = {}

            for v28, v29 in v2 do
                v17[v28] = v29
            end

            v17.teams = v18

            if v3 or v12 then
                v17.myTeam = t5
            else
                v17.myTeam = v2.myTeam
            end

            return v17
        end

        if type == "GameRemoveTeamMember" then
            v3 = p2.player.UserId == Players.LocalPlayer.UserId

            local t9

            teams = v2.myTeam

            if teams ~= nil then
                teams = teams.id
            end

            v12 = teams == p2.teamId
            teams = v2.teams

            v17 = function(p4) -- line: 189
                -- upvalues: p2 (copy), t9 (ref)
                if p4.id ~= p2.teamId then
                    return p4
                end

                local t10 = {}

                for v30, v31 in p4 do
                    t10[v30] = v31
                end

                local t11 = {}
                local v32 = #t11

                for v33, v34 in p4.members do
                    v32 += 1
                    t11[v32] = { v33, v34 }
                end

                local t12 = {}

                for _, v35 in t11 do
                    t12[v35[1]] = v35[2]
                end

                t10.members = t12
                t9 = t10
                t9.members[p2.player.UserId] = nil
                t9.members[tostring(p2.player.UserId)] = nil

                return t9
            end

            v19 = #teams
            v18 = table.create(v19)

            for v36, v37 in teams do
                v18[v36] = v17(v37, v36 - 1, teams)
            end

            v17 = {}

            for v38, v39 in v2 do
                v17[v38] = v39
            end

            v17.teams = v18

            if v3 then
                v17.myTeam = nil
            elseif v12 then
                v17.myTeam = t9
            else
                v17.myTeam = v2.myTeam
            end

            return v17
        end

        if type == "GameSetEndTime" then
            v3 = {}

            for v40, v41 in v2 do
                v3[v40] = v41
            end

            v3.endTime = p2.endTime

            return v3
        end

        local v42

        if type == "GameSetMatchState" then
            v3 = v2.teleportingToLobbyAtTime

            if p2.matchState == MatchState.POST then
                v3 = tick() + 10
            end

            v42 = {}

            for v43, v44 in v2 do
                v42[v43] = v44
            end

            v42.matchState = p2.matchState
            v42.teleportingToLobbyAtTime = v3

            return v42
        end

        if type == "GameSetQueueType" then
            v3 = {}

            for v45, v46 in v2 do
                v3[v45] = v46
            end

            v3.queueType = p2.queueType

            return v3
        end

        if type == "GameSetSpectator" then
            v3 = {}

            for v47, v48 in v2 do
                v3[v47] = v48
            end

            v3.spectating = p2.spectating
            v3.spectatingPlayer = p2.spectatingPlayer

            return v3
        end

        if type == "GameSetStartTime" then
            v3 = {}

            for v49, v50 in v2 do
                v3[v49] = v50
            end

            v3.startTime = p2.startTime

            return v3
        end

        if type == "SetCustomMatchData" then
            v3 = {}

            for v51, v52 in v2 do
                v3[v51] = v52
            end

            v3.customMatch = {
                joinCode = p2.customMatch.joinCode,
                hostUserId = p2.customMatch.hostUserId
            }

            return v3
        end

        if type == "SetSpectatedTurret" then
            v3 = {}

            for v53, v54 in v2 do
                v3[v53] = v54
            end

            v3.selectedTurret = p2.selectedTurret

            return v3
        end

        if type == "SetCustomMatchData" then
            v3 = {}

            for v55, v56 in v2 do
                v3[v55] = v56
            end

            v3.customMatch = {
                joinCode = p2.customMatch.joinCode,
                hostUserId = p2.customMatch.hostUserId
            }

            return v3
        end

        if type == "GameSetSprayModeEnabled" then
            v3 = {}

            for v57, v58 in v2 do
                v3[v57] = v58
            end

            v3.sprayModeEnabled = p2.sprayModeEnabled

            return v3
        end

        if type == "GameSetTeamScores" then
            local t13 = {}

            for v59, v60 in v2 do
                t13[v59] = v60
            end

            local t14 = {}

            teams = #t14
            v12 = p2.teamScores
            table.move(v12, 1, #v12, teams + 1, t14)
            t13.teamScores = t14

            return t13
        end

        if type == "GameAddTeamScore" then
            local t15 = {}

            for v61, v62 in v2 do
                t15[v61] = v62
            end

            local t16 = {}

            teams = #t16
            v12 = v2.teamScores
            v17 = #v12
            table.move(v12, 1, v17, teams + 1, t16)
            t16[teams + v17 + 1] = {
                teamId = p2.teamId,
                score = p2.score
            }
            t15.teamScores = t16

            return t15
        end

        if type == "GameUpdateTeamScore" then
            local t17 = {}

            for v63, v64 in v2 do
                t17[v63] = v64
            end

            v42 = v2.teamScores
            v17 = #v42
            v12 = table.create(v17)

            for v65, v66 in v42 do
                scriptName = v65 - 1

                if v66.teamId == p2.teamId then
                    scriptName = {}

                    for v67, v68 in v66 do
                        scriptName[v67] = v68
                    end

                    scriptName.score = p2.score
                else
                    scriptName = v66
                end

                v12[v65] = scriptName
            end

            t17.teamScores = v12

            return t17
        end

        if type == "SetServerRegion" then
            v3 = {}

            for v69, v70 in v2 do
                v3[v69] = v70
            end

            v3.serverRegion = p2.serverRegion

            return v3
        end

        if type == "GameAddMatchEvent" then
            v2.matchEvents[p2.matchEvent.id] = p2.matchEvent

            local t18 = {}

            for v71, v72 in v2 do
                t18[v71] = v72
            end

            return t18
        end

        if type == "GameRemoveMatchEvent" then
            v2.matchEvents[p2.matchEventId] = nil

            local t19 = {}

            for v73, v74 in v2 do
                t19[v73] = v74
            end

            return t19
        end

        if type == "GameRegisterScriptDiagnostics" then
            teams = v2.scriptDiagnosticRevisions[p2.scriptId]

            if teams ~= nil and p2.revision < teams then
                return v2
            end

            v2.scriptDiagnostics[p2.scriptId] = p2.diagnostics
            v2.scriptDiagnosticRevisions[p2.scriptId] = p2.revision
            v3 = v2.scripts[p2.scriptId]

            if v3 then
                v3.knownSyntaxError = p2.syntaxError
            end

            teams = {}

            for v75, v76 in v2 do
                teams[v75] = v76
            end

            teams.scriptUpdateId = v2.scriptUpdateId + 1
            teams.scriptAnalysisUpdateId = v2.scriptAnalysisUpdateId + 1

            return teams
        end

        if type == "GameRefreshScriptLanguage" then
            v3 = {}

            for v77, v78 in v2 do
                v3[v77] = v78
            end

            v3.scriptUpdateId = v2.scriptUpdateId + 1
            v3.scriptAnalysisUpdateId = v2.scriptAnalysisUpdateId + 1

            return v3
        end

        local v79, updateFromServer, editInProgress, knownSyntaxError, v80, context, v81

        if type == "GameUpdateScript" then
            v80 = false

            for _, v82 in p2.scriptUpdates do
                v79 = v2.scripts[v82.scriptId]
                updateFromServer = p2.updateFromServer

                if updateFromServer then
                    v19 = v82.editedByUserId

                    local v83 = Players

                    if Players ~= nil then
                        v83 = Players.LocalPlayer

                        if v83 ~= nil then
                            v83 = v83.UserId
                        end
                    end

                    updateFromServer = v19 ~= v83

                    if updateFromServer then
                        v83 = if v79 ~= nil then v79.editInProgress else v79
                        updateFromServer = v83 == true
                    end
                end

                context = p2.updateFromServer

                if context then
                    scriptName = v82.editedByUserId
                    editInProgress = Players

                    if Players ~= nil then
                        editInProgress = Players.LocalPlayer

                        if editInProgress ~= nil then
                            editInProgress = editInProgress.UserId
                        end
                    end

                    context = scriptName ~= editInProgress and not updateFromServer
                end

                if context then
                    scriptName = v2.scriptDiagnostics
                    editInProgress = v82.scriptId
                    knownSyntaxError = scriptName[editInProgress] ~= nil
                    scriptName[editInProgress] = nil
                    editInProgress = v2.scriptDiagnosticRevisions
                    scriptName = v82.scriptId
                    v81 = editInProgress[scriptName] ~= nil
                    editInProgress[scriptName] = nil
                    v80 = v80 or knownSyntaxError or v81
                end

                if v79 then
                    scriptName = v79.scriptName
                    editInProgress = v79.editInProgress
                    knownSyntaxError = v79.knownSyntaxError

                    local v84 = v2.scriptContents[v82.scriptId]

                    if v82.scriptName ~= nil then
                        v79.scriptName = v82.scriptName
                    end

                    if p2.updateFromServer and not updateFromServer then
                        v79.editInProgress = false
                    end

                    if not updateFromServer and (p2.updateFromServer or v82.knownSyntaxError ~= nil) then
                        v79.knownSyntaxError = v82.knownSyntaxError
                    end

                    if v82.scriptContents ~= nil then
                        local v85 = not updateFromServer

                        if v85 then
                            v85 = not p2.updateFromServer

                            if not v85 then
                                local editedByUserId = v82.editedByUserId
                                local v86 = Players

                                if Players ~= nil then
                                    v86 = Players.LocalPlayer

                                    if v86 ~= nil then
                                        v86 = v86.UserId
                                    end
                                end

                                v85 = editedByUserId ~= v86
                            end
                        end

                        if v85 then
                            v2.scriptContents[v82.scriptId] = v82.scriptContents
                        elseif not updateFromServer and v82.scriptContents ~= v2.scriptContents[v82.scriptId] then
                            v79.editInProgress = true
                        end
                    end

                    if not v80 then
                        v80 = v79.scriptName ~= scriptName or v79.editInProgress ~= editInProgress or v79.knownSyntaxError ~= knownSyntaxError
                    end

                    v80 = v80 or v2.scriptContents[v82.scriptId] ~= v84
                elseif v82.scriptName ~= nil and v82.scriptContents ~= nil then
                    v2.scripts[v82.scriptId] = {
                        loaded = false,
                        editInProgress = false,
                        scriptId = v82.scriptId,
                        scriptName = v82.scriptName,
                        knownSyntaxError = v82.knownSyntaxError
                    }
                    v80 = true
                    v2.scriptContents[v82.scriptId] = v82.scriptContents
                end
            end

            if not v80 then
                return v2
            end

            v3 = {}

            for v87, v88 in v2 do
                v3[v87] = v88
            end

            v3.scriptUpdateId = v2.scriptUpdateId + 1
            v3.scriptAnalysisUpdateId = v2.scriptAnalysisUpdateId + 1

            return v3
        end

        if type == "GameDeleteScript" then
            v2.scripts[p2.scriptId] = nil
            v2.scriptContents[p2.scriptId] = nil
            v2.scriptDiagnostics[p2.scriptId] = nil
            v2.scriptDiagnosticRevisions[p2.scriptId] = nil
            v42 = {}

            for v89, v90 in v2 do
                v42[v89] = v90
            end

            if v2.openScript == p2.scriptId then
                v42.openScript = nil
            else
                v42.openScript = v2.openScript
            end

            v42.scriptUpdateId = v2.scriptUpdateId + 1
            v42.scriptAnalysisUpdateId = v2.scriptAnalysisUpdateId + 1

            return v42
        end

        if type == "GameRegisterNewConsoleLines" then
            for _, v91 in p2.newLines do
                v18 = {}

                for v92, v93 in v91 do
                    v18[v92] = v93
                end

                v18.text = ScriptEditorUtil:truncateConsoleMessage(v91.text)
                v19 = v2.consoleGroups[#v2.consoleGroups - 1 + 1]
                updateFromServer = if v19 ~= nil then v19.latestLine.context else v19
                context = v18.context
                v80 = if updateFromServer ~= nil then updateFromServer.kind else updateFromServer
                scriptName = if context ~= nil then context.kind else context
                editInProgress = v80 == scriptName

                if editInProgress then
                    scriptName = if updateFromServer ~= nil then updateFromServer.label else updateFromServer
                    v80 = if context ~= nil then context.label else context
                    editInProgress = scriptName == v80

                    if editInProgress then
                        scriptName = if updateFromServer ~= nil then updateFromServer.scriptId else updateFromServer
                        v80 = if context ~= nil then context.scriptId else context
                        editInProgress = scriptName == v80

                        if editInProgress then
                            if updateFromServer ~= nil then
                                updateFromServer = updateFromServer.userId
                            end

                            if context ~= nil then
                                context = context.userId
                            end

                            editInProgress = updateFromServer == context
                        end
                    end
                end

                updateFromServer = (if v19 == nil then v19 else v19.latestLine.text) == v18.text

                if updateFromServer then
                    if v19.latestLine.lineType ~= v18.lineType or v19.latestLine.sourceLine ~= v18.sourceLine then
                        editInProgress = false
                    end
                else
                    editInProgress = updateFromServer
                end

                if editInProgress then
                    v19.totalCount += 1
                    v19.latestLine = v18
                    v81 = v19.occurrences
                    table.insert(v81, v18)
                else
                    editInProgress = v2.consoleGroups
                    v79 = {}
                    knownSyntaxError = v2.nextConsoleGroupId
                    v2.nextConsoleGroupId += 1
                    v79.id = "console-" .. tostring(knownSyntaxError)
                    v79.latestLine = v18
                    v79.totalCount = 1
                    v79.occurrences = { v18 }
                    table.insert(editInProgress, v79)

                    if #v2.consoleGroups > ScriptEditorUtil.MAX_VISIBLE_CONSOLE_GROUPS then
                        knownSyntaxError = table.remove(v2.consoleGroups, 1)

                        if knownSyntaxError ~= nil then
                            knownSyntaxError = #knownSyntaxError.occurrences
                        end

                        if knownSyntaxError == nil then
                            knownSyntaxError = 0
                        end

                        v2.consoleOccurrenceCount -= knownSyntaxError
                    end
                end

                v2.consoleOccurrenceCount += 1

                if v2.consoleOccurrenceCount > ScriptEditorUtil.MAX_RETAINED_CONSOLE_OCCURRENCES then
                    for _, v94 in v2.consoleGroups do
                        if #v94.occurrences ~= 0 then
                            table.remove(v94.occurrences, 1)
                            v2.consoleOccurrenceCount -= 1
                            break
                        end
                    end
                end
            end

            v3 = {}

            for v95, v96 in v2 do
                v3[v95] = v96
            end

            local t20 = {}

            teams = #t20
            v12 = v2.consoleGroups
            table.move(v12, 1, #v12, teams + 1, t20)
            v3.consoleGroups = t20
            v3.scriptUpdateId = v2.scriptUpdateId + 1

            return v3
        end

        if type == "GameClearConsole" then
            v3 = {}

            for v97, v98 in v2 do
                v3[v97] = v98
            end

            v3.consoleGroups = {}
            v3.consoleOccurrenceCount = 0
            v3.scriptUpdateId = v2.scriptUpdateId + 1

            return v3
        end

        if type == "GameSetScriptSyncOpen" then
            v3 = {}

            for v99, v100 in v2 do
                v3[v99] = v100
            end

            v3.syncOpen = p2.open

            if p2.open then
                v3.infoOpen = false
            else
                v3.infoOpen = v2.infoOpen
            end

            if p2.open then
                v3.consoleOpen = false
            else
                v3.consoleOpen = v2.consoleOpen
            end

            return v3
        end

        if type == "GameSetConsoleOpen" then
            v3 = {}

            for v101, v102 in v2 do
                v3[v101] = v102
            end

            v3.consoleOpen = p2.open

            if p2.open then
                v3.syncOpen = false
            else
                v3.syncOpen = v2.syncOpen
            end

            if p2.open then
                v3.infoOpen = false
            else
                v3.infoOpen = v2.infoOpen
            end

            return v3
        end

        if type == "GameSetScriptInfoOpen" then
            v3 = {}

            for v103, v104 in v2 do
                v3[v103] = v104
            end

            v3.infoOpen = p2.open

            if p2.open then
                v3.syncOpen = false
            else
                v3.syncOpen = v2.syncOpen
            end

            if p2.open then
                v3.consoleOpen = false
            else
                v3.consoleOpen = v2.consoleOpen
            end

            return v3
        end

        if type == "GameSetOpenScript" then
            v3 = if p2.scriptId ~= nil then v2.scripts[p2.scriptId] else nil

            if v3 then
                v3.loaded = true
            end

            v42 = {}

            for v105, v106 in v2 do
                v42[v105] = v106
            end

            v42.infoOpen = false
            v42.syncOpen = false
            v42.openScript = p2.scriptId
            v42.scriptUpdateId = v2.scriptUpdateId + 1

            return v42
        end

        if type == "GameSetScriptLoaded" then
            teams = v2.scripts[p2.scriptId]

            if not teams or teams.loaded == p2.loaded then
                return v2
            end

            teams.loaded = p2.loaded
            teams = {}

            for v107, v108 in v2 do
                teams[v107] = v108
            end

            if p2.loaded or v2.openScript ~= p2.scriptId then
                teams.openScript = v2.openScript
            else
                teams.openScript = nil
            end

            teams.scriptUpdateId = v2.scriptUpdateId + 1

            return teams
        end

        if type == "GameSetScriptsRunning" then
            v3 = {}

            for v109, v110 in v2 do
                v3[v109] = v110
            end

            v3.scriptsRunning = p2.running

            return v3
        end

        if type == "GameSetScriptEditInProgress" then
            teams = v2.scripts[p2.scriptId]

            if not teams or teams.editInProgress == p2.editInProgress then
                return v2
            end

            teams.editInProgress = p2.editInProgress
            teams = {}

            for v111, v112 in v2 do
                teams[v111] = v112
            end

            teams.scriptUpdateId = v2.scriptUpdateId + 1

            return teams
        end

        if type == "GameSetMyTeam" then
            v3 = {}

            for v113, v114 in v2 do
                v3[v113] = v114
            end

            v3.myTeam = p2.myTeam

            return v3
        end

        if type == "RegisterActiveGoose" then
            v3 = {}

            for v115, v116 in v2 do
                v3[v115] = v116
            end

            v3.activeGoose = {
                despawnTime = p2.despawnTime
            }

            return v3
        end

        if type == "SetGooseHolder" then
            v3 = {}

            for v117, v118 in v2 do
                v3[v117] = v118
            end

            v3.gooseHolder = p2.gooseHolder

            return v3
        end

        if type == "DeleteGooseHolder" then
            local t21 = {}

            for v119, v120 in v2 do
                t21[v119] = v120
            end

            t21.gooseHolder = nil

            return t21
        end

        if type == "SetGooseOwnerTeam" then
            v3 = {}

            for v121, v122 in v2 do
                v3[v121] = v122
            end

            v3.gooseOwnerTeam = p2.ownerTeam

            return v3
        end

        if type == "DeleteGooseOwnerTeam" then
            local t22 = {}

            for v123, v124 in v2 do
                t22[v123] = v124
            end

            t22.gooseOwnerTeam = nil

            return t22
        end

        if type == "GameSetPlayerEggCount" then
            v2.eggCountMap = v1.deepCopy(v2.eggCountMap)
            v2.eggCountMap[p2.userID] = p2.count

            local t23 = {}

            for v125, v126 in v2 do
                t23[v125] = v126
            end

            return t23
        end

        if type == "AddDragonEggTeamScores" then
            local t24 = {}

            for v127, v128 in v2 do
                t24[v127] = v128
            end

            local t25 = {}

            teams = #t25
            v12 = v2.dragonEggTeamScores
            v17 = #v12
            table.move(v12, 1, v17, teams + 1, t25)
            t25[teams + v17 + 1] = {
                teamId = p2.teamId,
                score = p2.score
            }
            t24.dragonEggTeamScores = t25

            return t24
        end

        if type == "SetDragonEggTeamScores" then
            local t26 = {}

            for v129, v130 in v2 do
                t26[v129] = v130
            end

            v42 = v2.dragonEggTeamScores
            v17 = #v42
            v12 = table.create(v17)

            for v131, v132 in v42 do
                scriptName = v131 - 1

                if v132.teamId == p2.teamId then
                    scriptName = {}

                    for v133, v134 in v132 do
                        scriptName[v133] = v134
                    end

                    scriptName.score = p2.score
                else
                    scriptName = v132
                end

                v12[v131] = scriptName
            end

            t26.dragonEggTeamScores = v12

            return t26
        end

        if type == "AddPvPArenaTeamHealth" then
            local t27 = {}

            for v135, v136 in v2 do
                t27[v135] = v136
            end

            local t28 = {}

            teams = #t28
            v12 = v2.pvpArenaTeamHealth
            v17 = #v12
            table.move(v12, 1, v17, teams + 1, t28)
            t28[teams + v17 + 1] = {
                team = p2.team,
                health = p2.health
            }
            t27.pvpArenaTeamHealth = t28

            return t27
        end

        if type == "SetPvPArenaTeamHealth" then
            local t29 = {}

            for v137, v138 in v2 do
                t29[v137] = v138
            end

            v42 = v2.pvpArenaTeamHealth
            v17 = #v42
            v12 = table.create(v17)

            for v139, v140 in v42 do
                scriptName = v139 - 1

                if v140.team.id == p2.team.id then
                    scriptName = {}

                    for v141, v142 in v140 do
                        scriptName[v141] = v142
                    end

                    scriptName.health = p2.health
                else
                    scriptName = v140
                end

                v12[v139] = scriptName
            end

            t29.pvpArenaTeamHealth = v12

            return t29
        end

        if type == "SetMatchEndSummaryVisible" then
            v3 = {}

            for v143, v144 in v2 do
                v3[v143] = v144
            end

            v3.matchEndSummaryVisible = p2.visible

            return v3
        end

        if type == "GameAddHonoredPlayer" then
            local t30 = {}

            for v145, v146 in v2 do
                t30[v145] = v146
            end

            local t31 = {}

            teams = #t31
            v12 = v2.honoredPlayers
            v17 = #v12
            table.move(v12, 1, v17, teams + 1, t31)
            t31[teams + v17 + 1] = p2.userId
            t30.honoredPlayers = t31

            return t30
        end

        if type ~= "WaterGunSetMode" then
            return v2
        end

        v3 = {}

        for v147, v148 in v2 do
            v3[v147] = v148
        end

        v3.waterGunMode = p2.waterGunMode

        return v3
    end
}
