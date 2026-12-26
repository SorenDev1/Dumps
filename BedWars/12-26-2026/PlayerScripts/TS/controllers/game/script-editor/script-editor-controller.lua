-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, AudioManager = out.ColorUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "custom-match", "custom-match-role")
local CustomMatchRole, CustomMatchRoleAttribute = v1.CustomMatchRole, v1.CustomMatchRoleAttribute
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-editor-preferences")
local makeDefaultScriptEditorPreferences, mergeScriptEditorPreferences, sanitizeScriptEditorPreferences = v2.makeDefaultScriptEditorPreferences, v2.mergeScriptEditorPreferences, v2.sanitizeScriptEditorPreferences
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-editor-util")
local ScriptEditorLockedAttribute, ScriptEditorUtil = v3.ScriptEditorLockedAttribute, v3.ScriptEditorUtil
local v4 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-language-meta")
local DOCUMENTED_SCRIPT_INSTANCE_MEMBERS, DOCUMENTED_SCRIPT_INSTANCE_SIGNATURES, DOCUMENTED_SCRIPT_MEMBERS = v4.DOCUMENTED_SCRIPT_INSTANCE_MEMBERS, v4.DOCUMENTED_SCRIPT_INSTANCE_SIGNATURES, v4.DOCUMENTED_SCRIPT_MEMBERS
local v5 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "types", "script-diagnostic")
local ScriptDiagnosticCode, ScriptDiagnosticSeverity = v5.ScriptDiagnosticCode, v5.ScriptDiagnosticSeverity
local ScriptSyntaxError = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "types", "script-syntax-error").ScriptSyntaxError
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local registerScriptLanguage = RuntimeLib.import(script, script.Parent, "lib").registerScriptLanguage
local ScriptEditorComponent = RuntimeLib.import(script, script.Parent, "ui", "script-editor-component").ScriptEditorComponent
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 44
        return "ScriptEditorController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 50
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 54
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "ScriptEditorController"
    p1.clearScriptConsoleRemote = default.Client:Get("ClearScriptConsole")
    p1.executeScriptConsoleCommandRemote = default.Client:Get("ExecuteScriptConsoleCommand")
    p1.setScriptConsoleOpenRemote = default.Client:Get("SetScriptConsoleOpen")
    p1.deleteScriptRemote = default.Client:Get("DeleteScript")
    p1.scriptLanguageUpdateRemote = default.Client:Get("ScriptLanguageUpdate")
    p1.requestScriptLanguageRemote = default.Client:Get("RequestScriptLanguage")
    p1.getPreferencesRemote = default.Client:Get("GetScriptEditorPreferences")
    p1.updatePreferencesRemote = default.Client:Get("UpdateScriptEditorPreferences")
    p1.setScriptsRunningRemote = default.Client:Get("SetScriptsRunning")
    p1.requestScriptRunningStatusRemote = default.Client:Get("RequestScriptRunningStatus")
    p1.downloadScriptRemote = default.Client:Get("DownloadScript")
    p1.createScriptRemote = default.Client:Get("CreateScript")
    p1.requestSyntaxValidationRemote = default.Client:Get("RequestScriptSyntaxValidation")
    p1.renameScriptRemote = default.Client:Get("RenameScript")
    p1.renameScriptResultRemote = default.Client:Get("ScriptRenameResult")
    p1.downloadStatus = nil
    p1.documentRevisions = {}
    p1.latestValidationRequests = {}
    p1.pendingValidationRequests = {}
    p1.validationQueueRunning = false
    p1.validationSessionGeneration = 0
    p1.editorOpen = false
    p1.preferencesLoaded = false
    p1.preferencesDirty = false
    p1.preferencesUpdateGeneration = 0
    p1.consoleGeneration = -1
    p1.nextConsoleCommandRequestId = 0
    p1.nextRenameRequestId = 0
    p1.pendingRenameRequests = {}
    p1.latestRenameRequestByScript = {}
    p1.lastAccessDeniedNoticeAt = (-1e999)
end

function self.KnitStart(p2) -- line: 89
    -- upvalues: Flamework (copy), AudioManager (copy), KnitClient (copy), Players (copy), KnitController (copy), ClientStore (copy), BedwarsAppIds (copy), CustomMatchRole (copy), CustomMatchRoleAttribute (copy), default (copy), DOCUMENTED_SCRIPT_INSTANCE_MEMBERS (copy), DOCUMENTED_SCRIPT_INSTANCE_SIGNATURES (copy), DOCUMENTED_SCRIPT_MEMBERS (copy), ScriptDiagnosticSeverity (copy), GameSound (copy), registerScriptLanguage (copy), ScriptEditorComponent (copy)
    KnitController.KnitStart(p2)
    p2.scriptLanguageUpdateRemote:Connect(function(p3, p4, p5) -- line: 91
        -- upvalues: p2 (copy), ClientStore (copy), DOCUMENTED_SCRIPT_INSTANCE_MEMBERS (copy), DOCUMENTED_SCRIPT_INSTANCE_SIGNATURES (copy), DOCUMENTED_SCRIPT_MEMBERS (copy), registerScriptLanguage (copy), ScriptEditorComponent (copy)
        registerScriptLanguage(p3, p4, p5, DOCUMENTED_SCRIPT_MEMBERS, DOCUMENTED_SCRIPT_INSTANCE_SIGNATURES, DOCUMENTED_SCRIPT_INSTANCE_MEMBERS)
        ScriptEditorComponent:refreshScriptLanguage()
        ClientStore:dispatch({
            type = "GameRefreshScriptLanguage"
        })
        p2.downloadStatus = "complete"
    end)
    default.Client:Get("SendScriptConsoleMessage"):Connect(function(p6) -- line: 99
        -- upvalues: p2 (copy), ClientStore (copy)
        if p6.generation < p2.consoleGeneration then
            return nil
        end

        if p6.generation > p2.consoleGeneration then
            p2.consoleGeneration = p6.generation
            ClientStore:dispatch({
                type = "GameClearConsole"
            })
        end

        if #p6.lines ~= 0 then
            ClientStore:dispatch({
                type = "GameRegisterNewConsoleLines",
                newLines = p6.lines
            })
        end
    end)
    default.Client:Get("ScriptDeleted"):Connect(function(p7) -- line: 116
        -- upvalues: p2 (copy), KnitClient (copy), ClientStore (copy)
        p2:clearPendingRenamesForScript(p7.scriptId)
        p2.documentRevisions[p7.scriptId] = nil
        p2.latestValidationRequests[p7.scriptId] = nil
        p2.pendingValidationRequests[p7.scriptId] = nil

        if KnitClient.Controllers.ScriptCollaborationController:retainDeletedDraft(p7.scriptId) then
            return nil
        end

        ClientStore:dispatch({
            type = "GameDeleteScript",
            scriptId = p7.scriptId
        })
    end)
    p2.renameScriptResultRemote:Connect(function(p8) -- line: 135
        -- upvalues: p2 (copy)
        return p2:handleRenameResult(p8)
    end)
    default.Client:Get("ScriptRunStatusChanged"):Connect(function(p9) -- line: 138
        -- upvalues: AudioManager (copy), ClientStore (copy), GameSound (copy)
        local v8 = ClientStore:getState().Game.scriptsRunning ~= p9

        ClientStore:dispatch({
            type = "GameSetScriptsRunning",
            running = p9
        })

        if v8 then
            AudioManager:playAudio(if p9 then GameSound.TURRET_ON else GameSound.TURRET_OFF, {
                volumeMultiplier = 0.5
            })
        end
    end)
    default.Client:Get("ScriptSyntaxErrors"):Connect(function(p10) -- line: 150
        -- upvalues: p2 (copy), ClientStore (copy)
        if p2.latestValidationRequests[p10.scriptId] ~= p10.revision or p2:getDocumentRevision(p10.scriptId) ~= p10.revision then
            return nil
        end

        ClientStore:dispatch({
            type = "GameRegisterScriptDiagnostics",
            scriptId = p10.scriptId,
            revision = p10.revision,
            syntaxError = p10.syntaxError,
            diagnostics = p10.diagnostics
        })
    end)
    default.Client:Get("ScriptRunRejected"):Connect(function(p11) -- line: 168
        -- upvalues: p2 (copy), KnitClient (copy), ClientStore (copy), ScriptDiagnosticSeverity (copy)
        local t4 = {}

        for _, v10 in p11.diagnostics do
            local v11 = t4[v10.scriptId]

            if v11 == nil then
                v11 = {}
            end

            table.insert(v11, v10)
            t4[v10.scriptId] = v11
        end

        for v12, v13 in t4 do
            local v14 = p2:getSyntaxError(v13)
            local v15 = v13[1]

            if v15 ~= nil then
                v15 = v15.revision
            end

            if v15 == nil then
                v15 = p2:getDocumentRevision(v12)
            end

            p2.documentRevisions[v12] = math.max(p2:getDocumentRevision(v12), v15)
            ClientStore:dispatch({
                type = "GameRegisterScriptDiagnostics",
                scriptId = v12,
                revision = v15,
                syntaxError = v14,
                diagnostics = v13
            })
        end

        local diagnostics = p11.diagnostics

        local function v17(p12) -- line: 204
            -- upvalues: ScriptDiagnosticSeverity (copy)
            return p12.severity == ScriptDiagnosticSeverity.ERROR
        end

        local v18

        for v19, v20 in diagnostics do
            local _ = v19 - 1

            if v20.severity == ScriptDiagnosticSeverity.ERROR == true then
                v18 = v20
                break
            end

            v18 = nil
        end

        if not v18 then
            return
        end

        p2.pendingRunDiagnostic = v18

        if ClientStore:getState().Game.openScript ~= v18.scriptId then
            KnitClient.Controllers.ScriptCollaborationController:stopFollowing()
        end

        ClientStore:dispatch({
            type = "GameSetOpenScript",
            scriptId = v18.scriptId
        })
    end)
    default.Client:Get("ScriptUpdated"):Connect(function(p13) -- line: 228
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy), ClientStore (copy)
        local Game = ClientStore:getState().Game
        local v21 = KnitClient.Controllers.ScriptCollaborationController:getStatus() ~= "disabled"
        local t5 = {}

        for _, v22 in p13 do
            if v22.editedByUserId ~= Players.LocalPlayer.UserId then
                local v23 = Game.scripts[v22.scriptId]

                if v23 ~= nil then
                    v23 = v23.editInProgress
                end

                if not v23 then
                    local revision = v22.revision

                    if revision == nil then
                        revision = 0
                    end

                    local documentRevisions = p2.documentRevisions
                    local scriptId = v22.scriptId

                    if v21 then
                        revision = math.max(p2:getDocumentRevision(v22.scriptId), revision)
                    end

                    documentRevisions[scriptId] = revision
                    p2.latestValidationRequests[v22.scriptId] = nil
                end
            end
        end

        local function v25(p14) -- line: 259
            -- upvalues: Game (copy), t5 (copy), v21 (copy), p2 (copy), Players (copy)
            if v21 then
                return {
                    scriptId = p14.scriptId,
                    scriptName = p14.scriptName,
                    knownSyntaxError = p14.knownSyntaxError,
                    createdByUserId = p14.createdByUserId,
                    editedByUserId = p14.editedByUserId,
                    revision = p14.revision
                }
            end

            if p14.editedByUserId ~= Players.LocalPlayer.UserId or p14.revision == nil or p14.revision == p2:getDocumentRevision(p14.scriptId) then
                return p14
            end

            t5[p14.scriptId] = true

            local t6 = {}

            for v26, v27 in p14 do
                t6[v26] = v27
            end

            local v28 = Game.scripts[p14.scriptId]

            t6.knownSyntaxError = if v28 ~= nil then v28.knownSyntaxError else v28

            return t6
        end

        local v30 = table.create(#p13)

        for v31, v32 in p13 do
            v30[v31] = v25(v32, v31 - 1, p13)
        end

        ClientStore:dispatch({
            type = "GameUpdateScript",
            scriptUpdates = v30,
            updateFromServer = not v21
        })

        for v33 in t5 do
            ClientStore:dispatch({
                type = "GameSetScriptEditInProgress",
                editInProgress = true,
                scriptId = v33
            })
        end

        for _, v34 in p13 do
            if v34.createdByUserId == Players.LocalPlayer.UserId then
                if ClientStore:getState().Game.openScript ~= v34.scriptId then
                    KnitClient.Controllers.ScriptCollaborationController:stopFollowing()
                end

                ClientStore:dispatch({
                    type = "GameSetOpenScript",
                    scriptId = v34.scriptId
                })

                return
            end
        end
    end)
    ClientStore.changed:connect(function(p15, p16) -- line: 322
        -- upvalues: p2 (copy)
        if p16.Game.consoleOpen == p15.Game.consoleOpen then
            return nil
        end

        task.spawn(function() -- line: 326
            -- upvalues: p15 (copy), p2 (copy)
            p2.setScriptConsoleOpenRemote:SendToServer({
                open = p15.Game.consoleOpen
            })
        end)
    end)
    Players.LocalPlayer:GetAttributeChangedSignal(CustomMatchRoleAttribute):Connect(function() -- line: 332
        -- upvalues: p2 (copy), Flamework (copy), KnitClient (copy), Players (copy), BedwarsAppIds (copy), CustomMatchRole (copy), CustomMatchRoleAttribute (copy)
        local Attribute = Players.LocalPlayer:GetAttribute(CustomMatchRoleAttribute)

        if Attribute == CustomMatchRole.COHOST or Attribute == CustomMatchRole.HOST then
            p2:requestEditorHydration()

            return nil
        end

        if KnitClient.Controllers.PermissionController:hasAnyPermissions({ "admin" }) then
            return nil
        end

        local v35 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(BedwarsAppIds.SCRIPT_EDITOR)

        p2:closeScriptEditor()

        if v35 then
            p2:notifyScriptAccessDenied("no-permission", true)
        end
    end)
    p2:requestEditorHydration()
end

function self.isScriptAccessLocked(_) -- line: 350
    -- upvalues: Players (copy), ScriptEditorLockedAttribute (copy)
    return Players.LocalPlayer:GetAttribute(ScriptEditorLockedAttribute) == true
end

function self.getScriptAccessDeniedMessage(_, p19, p20) -- line: 353
    local v36 = p20 ~= nil and p20

    if p19 == "copylocked" then
        if v36 then
            return "This map's creator copylocked it, so you can no longer view or edit its scripts or console."
        end

        return "This map's creator has copylocked it, so you can't view or edit its scripts or console. Its scripts still run normally."
    end

    if p19 ~= "no-permission" then
        return "The script editor couldn't connect. Try opening it again."
    end

    if v36 then
        return "You no longer have permission to view or edit the scripts or console in this match."
    end

    return "You don't have permission to view or edit the scripts or console in this match."
end

function self.notifyScriptAccessDenied(p21, p22, p23) -- line: 367
    -- upvalues: Flamework (copy)
    local v37 = p23 ~= nil and p23
    local elapsed = os.clock()

    if elapsed - p21.lastAccessDeniedNoticeAt < 2 then
        return nil
    end

    p21.lastAccessDeniedNoticeAt = elapsed
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
        message = p21:getScriptAccessDeniedMessage(p22, v37)
    })
end

function self.deleteScript(p24, p25) -- line: 380
    p24.deleteScriptRemote:SendToServer({
        scriptId = p25
    })
end

function self.clearConsole(p26) -- line: 385
    p26.clearScriptConsoleRemote:SendToServer()
end

function self.executeConsoleCommand(p27, p28) -- line: 388
    local executeScriptConsoleCommandRemote = p27.executeScriptConsoleCommandRemote
    local t7 = {}

    p27.nextConsoleCommandRequestId += 1
    t7.requestId = p27.nextConsoleCommandRequestId
    t7.text = p28
    executeScriptConsoleCommandRemote:SendToServer(t7)
end

function self.downloadScriptLanguage(p29) -- line: 397
    if p29.downloadStatus ~= nil then
        return nil
    end

    p29.downloadStatus = "downloading"
    p29.requestScriptLanguageRemote:SendToServer()
    task.delay(10, function() -- line: 403
        -- upvalues: p29 (copy)
        if p29.downloadStatus == "downloading" then
            p29.downloadStatus = nil
        end
    end)
end

function self.requestEditorHydration(p30) -- line: 409
    p30.downloadScriptRemote:SendToServer({})
    p30.requestScriptRunningStatusRemote:SendToServer()
end

function self.loadScriptEditorPreferences(p31) -- line: 413
    -- upvalues: makeDefaultScriptEditorPreferences (copy), sanitizeScriptEditorPreferences (copy)
    if p31.preferencesLoaded then
        return nil
    end

    local function v38() -- line: 417
        -- upvalues: p31 (copy)
        return p31.getPreferencesRemote:CallServer()
    end

    local ok, result = pcall(v38)

    p31.scriptEditorPreferences = if ok then sanitizeScriptEditorPreferences(result) else makeDefaultScriptEditorPreferences()
    p31.preferencesLoaded = true
end

function self.getScriptEditorPreferences(p32) -- line: 423
    -- upvalues: makeDefaultScriptEditorPreferences (copy), sanitizeScriptEditorPreferences (copy)
    return sanitizeScriptEditorPreferences(p32.scriptEditorPreferences or makeDefaultScriptEditorPreferences())
end

function self.updateScriptEditorPreferences(p33, p34) -- line: 426
    -- upvalues: mergeScriptEditorPreferences (copy)
    p33.scriptEditorPreferences = mergeScriptEditorPreferences(p33:getScriptEditorPreferences(), p34)
    p33.preferencesDirty = true
    p33.preferencesUpdateGeneration += 1

    local preferencesUpdateGeneration = p33.preferencesUpdateGeneration

    task.delay(0.5, function() -- line: 431
        -- upvalues: p33 (copy), preferencesUpdateGeneration (copy)
        if preferencesUpdateGeneration ~= p33.preferencesUpdateGeneration then
            return nil
        end

        p33:flushScriptEditorPreferences()
    end)
end

function self.flushScriptEditorPreferences(p35) -- line: 438
    p35.preferencesUpdateGeneration += 1

    if not p35.preferencesDirty then
        return nil
    end

    p35.preferencesDirty = false
    p35.updatePreferencesRemote:SendToServer(p35:getScriptEditorPreferences())
end

function self.setScriptsRunning(p36, p37) -- line: 446
    -- upvalues: KnitClient (copy)
    if p37 then
        if not KnitClient.Controllers.ScriptCollaborationController:canEdit() then
            return false
        end

        KnitClient.Controllers.ScriptCollaborationController:requestRun()
    else
        KnitClient.Controllers.ScriptCollaborationController:cancelPendingRun()
        p36.setScriptsRunningRemote:SendToServer({
            running = false
        })
    end

    return true
end

function self.openScriptEditor(p38) -- line: 460
    -- upvalues: Flamework (copy), KnitClient (copy), BedwarsAppIds (copy)
    if p38:isScriptAccessLocked() then
        p38:notifyScriptAccessDenied("copylocked")

        return nil
    end

    if not p38.editorOpen then
        p38.editorOpen = true
        p38.validationSessionGeneration += 1
    end

    p38:requestEditorHydration()
    p38:downloadScriptLanguage()
    p38:loadScriptEditorPreferences()
    KnitClient.Controllers.ScriptCollaborationController:openEditor()
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.SCRIPT_EDITOR, {})
end

function self.closeScriptEditor(p39) -- line: 475
    -- upvalues: Flamework (copy), KnitClient (copy), BedwarsAppIds (copy)
    p39:endValidationSession()
    p39:flushScriptEditorPreferences()
    KnitClient.Controllers.ScriptCollaborationController:closeEditor()
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.SCRIPT_EDITOR)
end

function self.handleEditorUnmounted(p40) -- line: 481
    -- upvalues: KnitClient (copy)
    if not p40.editorOpen then
        return nil
    end

    p40:endValidationSession()
    KnitClient.Controllers.ScriptCollaborationController:closeEditor()
end

function self.endValidationSession(p41) -- line: 488
    if not p41.editorOpen and next(p41.pendingValidationRequests) == nil then
        return nil
    end

    p41.editorOpen = false
    p41.validationSessionGeneration += 1
    table.clear(p41.pendingValidationRequests)
    table.clear(p41.latestValidationRequests)
end

function self.createScript(p42, p43) -- line: 497
    -- upvalues: ScriptEditorUtil (copy)
    local v40 = ScriptEditorUtil:cleanScriptName(p43)

    if v40 == "" then
        return nil
    end

    p42.createScriptRemote:SendToServer({
        scriptName = v40
    })
end

function self.editScriptContents(p44, p45, p46, p47) -- line: 506
    -- upvalues: KnitClient (copy)
    if not p44:canSubmitText(p45, p46, if p47 == nil then p44:getDocumentRevision(p45) else p47) or not KnitClient.Controllers.ScriptCollaborationController:isActive() then
        return false
    end

    KnitClient.Controllers.ScriptCollaborationController:commitDrafts({
        p45
    })

    return true
end

function self.getDocumentRevision(p48, p49) -- line: 519
    local v41 = p48.documentRevisions[p49]

    if v41 == nil then
        v41 = 0
    end

    return v41
end

function self.revealCollaborationOffset(_, p51, p52, p53, p54) -- line: 528
    -- upvalues: ScriptEditorComponent (copy)
    ScriptEditorComponent:revealCollaborationOffset(p51, p52, p53 ~= nil and p53, if p54 == nil then 0 else p54)
end

function self.cancelCollaborationReveal(_) -- line: 537
    -- upvalues: ScriptEditorComponent (copy)
    ScriptEditorComponent:cancelCollaborationReveal()
end

function self.hydrateCollaborationDocument(p56, p57, p58) -- line: 540
    -- upvalues: ClientStore (copy)
    local Game = ClientStore:getState().Game

    if not Game.scripts[p57.scriptId] and p57.scriptName == nil then
        warn("[ScriptCollaboration] Missing metadata for script " .. tostring(p57.scriptId) .. "; requesting a new snapshot.")

        return nil
    end

    if p57.scriptRevision ~= nil then
        p56.documentRevisions[p57.scriptId] = math.max(p56:getDocumentRevision(p57.scriptId), p57.scriptRevision)
    end

    p56.latestValidationRequests[p57.scriptId] = nil
    ClientStore:dispatch({
        type = "GameUpdateScript",
        updateFromServer = false,
        scriptUpdates = {
            {
                scriptId = p57.scriptId,
                scriptName = p57.scriptName,
                scriptContents = p58,
                knownSyntaxError = p57.knownSyntaxError,
                revision = p57.scriptRevision
            }
        }
    })

    if p57.scriptName == nil and p57.scriptRevision == nil then
        return
    end

    local t8 = {
        type = "GameRegisterScriptDiagnostics",
        scriptId = p57.scriptId,
        revision = p56:getDocumentRevision(p57.scriptId)
    }
    local v45 = Game.scriptDiagnostics[p57.scriptId]

    t8.diagnostics = if v45 == nil then {} else v45
    t8.syntaxError = p57.knownSyntaxError
    ClientStore:dispatch(t8)
end

function self.nextDocumentRevision(p59, p60) -- line: 588
    local v46 = p59:getDocumentRevision(p60) + 1

    p59.documentRevisions[p60] = v46

    return v46
end

function self.requestScriptValidation(p61, p62, p63, p64) -- line: 595
    if not p61.editorOpen then
        return nil
    end

    p61.latestValidationRequests[p62] = p64
    p61.pendingValidationRequests[p62] = {
        text = p63,
        revision = p64
    }
    p61:startValidationQueue()
end

function self.startValidationQueue(p65) -- line: 612
    -- upvalues: ClientStore (copy)
    if p65.validationQueueRunning then
        return nil
    end

    p65.validationQueueRunning = true

    local validationSessionGeneration = p65.validationSessionGeneration

    task.spawn(function() -- line: 618
        -- upvalues: p65 (copy), validationSessionGeneration (copy), ClientStore (copy)
        while true do
            local v47 = p65.editorOpen and validationSessionGeneration == p65.validationSessionGeneration

            if v47 then
                local n1 = 0

                for _ in p65.pendingValidationRequests do
                    n1 += 1
                end

                v47 = n1 > 0
            end

            if not v47 then
                break
            end

            local openScript = ClientStore:getState().Game.openScript

            if openScript ~= nil and p65.pendingValidationRequests[openScript] == nil then
                openScript = nil
            end

            local v48 = openScript

            if openScript == nil then
                for v49 in p65.pendingValidationRequests do
                    v48 = v49
                    break
                end
            end

            if v48 == nil then
                break
            end

            local v50 = p65.pendingValidationRequests[v48]

            p65.pendingValidationRequests[v48] = nil

            if v50 then
                local requestSyntaxValidationRemote = p65.requestSyntaxValidationRemote
                local t9 = {
                    scriptId = v48
                }

                for v51, v52 in v50 do
                    t9[v51] = v52
                end

                requestSyntaxValidationRemote:SendToServer(t9)
                task.wait(0.2)
            end
        end

        p65.validationQueueRunning = false

        local editorOpen = p65.editorOpen

        if editorOpen then
            local n2 = 0

            for _ in p65.pendingValidationRequests do
                n2 += 1
            end

            editorOpen = n2 > 0
        end

        if editorOpen then
            p65:startValidationQueue()
        end
    end)
end

function self.consumeRunDiagnostic(p66, p67) -- line: 678
    local pendingRunDiagnostic = p66.pendingRunDiagnostic

    if pendingRunDiagnostic ~= nil then
        pendingRunDiagnostic = pendingRunDiagnostic.scriptId
    end

    if pendingRunDiagnostic ~= p67 then
        return nil
    end

    local pendingRunDiagnostic2 = p66.pendingRunDiagnostic

    p66.pendingRunDiagnostic = nil

    return pendingRunDiagnostic2
end

function self.canSubmitText(_, p69, p70, p71) -- line: 690
    -- upvalues: ClientStore (copy), ScriptEditorUtil (copy), ScriptDiagnosticCode (copy), ScriptDiagnosticSeverity (copy), ScriptSyntaxError (copy)
    if #p70 <= ScriptEditorUtil.MAX_SCRIPT_LENGTH then
        return true
    end

    local t10 = {
        startLine = 1,
        startColumn = 1,
        endLine = 1,
        endColumn = 1,
        severity = ScriptDiagnosticSeverity.ERROR,
        code = ScriptDiagnosticCode.SCRIPT_TOO_LONG,
        message = "Script is " .. tostring(#p70) .. " bytes; the maximum is " .. tostring(ScriptEditorUtil.MAX_SCRIPT_LENGTH) .. ".",
        scriptId = p69,
        revision = p71
    }

    ClientStore:dispatch({
        type = "GameRegisterScriptDiagnostics",
        scriptId = p69,
        revision = p71,
        syntaxError = ScriptSyntaxError.SCRIPT_TOO_LONG,
        diagnostics = { t10 }
    })

    return false
end

function self.getSyntaxError(_, p73) -- line: 714
    -- upvalues: ScriptDiagnosticCode (copy), ScriptSyntaxError (copy)
    local function v55(p74) -- line: 716
        -- upvalues: ScriptDiagnosticCode (copy)
        return p74.code == ScriptDiagnosticCode.SCRIPT_TOO_LONG
    end

    local v56 = false

    for v57, v58 in p73 do
        local _ = v57 - 1

        if v58.code == ScriptDiagnosticCode.SCRIPT_TOO_LONG then
            v56 = true
            break
        end
    end

    if v56 then
        return ScriptSyntaxError.SCRIPT_TOO_LONG
    end

    local function v59(p75) -- line: 732
        -- upvalues: ScriptDiagnosticCode (copy)
        return p75.code == ScriptDiagnosticCode.INVALID_LUA_SYNTAX
    end

    local v60 = false

    for v61, v62 in p73 do
        local _ = v61 - 1

        if v62.code == ScriptDiagnosticCode.INVALID_LUA_SYNTAX then
            v60 = true
            break
        end
    end

    if v60 then
        return ScriptSyntaxError.INVALID_LUA_SYNTAX
    end
end

function self.renameScript(p76, p77, p78) -- line: 748
    -- upvalues: ClientStore (copy), ScriptEditorUtil (copy)
    local v63 = ScriptEditorUtil:cleanScriptName(p78)

    if v63 == "" then
        return nil
    end

    local v64 = ClientStore:getState().Game.scripts[p77]

    if not v64 then
        return nil
    end

    local v65 = p76:getUniqueScriptName(v63, p77)

    p76.nextRenameRequestId += 1

    local nextRenameRequestId = p76.nextRenameRequestId

    p76.latestRenameRequestByScript[p77] = nextRenameRequestId
    p76.pendingRenameRequests[nextRenameRequestId] = {
        scriptId = p77,
        previousName = v64.scriptName
    }
    ClientStore:dispatch({
        type = "GameUpdateScript",
        updateFromServer = false,
        scriptUpdates = {
            {
                scriptId = p77,
                scriptName = v65
            }
        }
    })
    p76.renameScriptRemote:SendToServer({
        requestId = nextRenameRequestId,
        scriptId = p77,
        newName = v63
    })
    task.delay(5, function() -- line: 784
        -- upvalues: p76 (copy), nextRenameRequestId (copy)
        return p76:handleRenameTimeout(nextRenameRequestId)
    end)
end

function self.handleRenameResult(p79, p80) -- line: 788
    -- upvalues: ClientStore (copy)
    local v66 = p79.pendingRenameRequests[p80.requestId]

    if not v66 or v66.scriptId ~= p80.scriptId then
        return nil
    end

    p79.pendingRenameRequests[p80.requestId] = nil

    if p79.latestRenameRequestByScript[p80.scriptId] ~= p80.requestId then
        return nil
    end

    p79.latestRenameRequestByScript[p80.scriptId] = nil

    local canonicalName

    if p80.success then
        canonicalName = p80.canonicalName
    else
        canonicalName = p80.canonicalName

        if canonicalName == nil then
            canonicalName = v66.previousName
        end
    end

    if canonicalName ~= nil then
        ClientStore:dispatch({
            type = "GameUpdateScript",
            updateFromServer = false,
            scriptUpdates = {
                {
                    scriptId = p80.scriptId,
                    scriptName = canonicalName
                }
            }
        })
    else
        p79.downloadScriptRemote:SendToServer({
            scriptId = p80.scriptId
        })
    end

    if not p80.success then
        warn("[ScriptEditor] Rename rejected: " .. (p80.reason or "invalid-request") .. ".")
    end
end

function self.handleRenameTimeout(p81, p82) -- line: 835
    -- upvalues: ClientStore (copy)
    local v67 = p81.pendingRenameRequests[p82]

    if not v67 then
        return nil
    end

    p81.pendingRenameRequests[p82] = nil

    if p81.latestRenameRequestByScript[v67.scriptId] ~= p82 then
        return nil
    end

    p81.latestRenameRequestByScript[v67.scriptId] = nil
    ClientStore:dispatch({
        type = "GameUpdateScript",
        updateFromServer = false,
        scriptUpdates = {
            {
                scriptId = v67.scriptId,
                scriptName = v67.previousName
            }
        }
    })
    p81.downloadScriptRemote:SendToServer({
        scriptId = v67.scriptId
    })
end

function self.clearPendingRenamesForScript(p83, p84) -- line: 865
    p83.latestRenameRequestByScript[p84] = nil

    for v68, v69 in p83.pendingRenameRequests do
        if v69.scriptId == p84 then
            p83.pendingRenameRequests[v68] = nil
        end
    end
end

function self.getUniqueScriptName(_, p86, p87) -- line: 875
    -- upvalues: ClientStore (copy), ScriptEditorUtil (copy)
    local t11 = {}

    for v70, v71 in ClientStore:getState().Game.scripts do
        if v70 ~= p87 then
            table.insert(t11, v71.scriptName)
        end
    end

    return ScriptEditorUtil:getUniqueScriptName(p86, t11)
end

function self.getScriptNameColor(_, p89) -- line: 885
    -- upvalues: ColorUtil (copy), Theme (copy)
    if p89.knownSyntaxError ~= nil then
        return Theme.mcRed
    end

    if p89.editInProgress then
        return Color3.fromRGB(209, 152, 33)
    end

    return ColorUtil.WHITE
end

KnitClient.CreateController(self.new())

return nil
