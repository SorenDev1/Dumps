-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local HttpService, Players = services.HttpService, services.Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local CustomMatchRoleAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "custom-match", "custom-match-role").CustomMatchRoleAttribute
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SCRIPT_COLLABORATION_MAX_OPERATION_COMPONENTS = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-collaboration-types").SCRIPT_COLLABORATION_MAX_OPERATION_COMPONENTS
local ScriptEditorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-editor-util").ScriptEditorUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-text-operation")
local applyScriptTextOperation, composeScriptTextOperations, createScriptTextOperation, invertScriptTextOperation = v1.applyScriptTextOperation, v1.composeScriptTextOperations, v1.createScriptTextOperation, v1.invertScriptTextOperation
local transformScriptTextOffset, transformScriptTextOperations = v1.transformScriptTextOffset, v1.transformScriptTextOperations
local isResolvedNativeScriptEditForTexts = RuntimeLib.import(script, script.Parent, "lib").isResolvedNativeScriptEditForTexts
local v2 = ScriptEditorUtil.MAX_SCRIPT_LENGTH * 2

local function v3(p1, p2) -- line: 33
    if #p1 ~= #p2 then
        return false
    end

    local n1 = 0
    local v4 = false

    while true do
        if v4 then
            n1 += 1
        else
            v4 = true
        end

        if not (n1 < #p1) then
            return true
        end

        local v5 = p1[n1 + 1]
        local v6 = p2[n1 + 1]

        if v5.kind == v6.kind then
            if v5.kind == "insert" then
                if v6.kind ~= "insert" or v5.text ~= v6.text then
                    return false
                end
            elseif v6.kind == "insert" or v5.count ~= v6.count then
                return false
            end

            continue
        end

        break
    end

    return false
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 69
        return "ScriptCollaborationController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 75
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p3, ...) -- line: 79
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p3, ...)
    p3.Name = "ScriptCollaborationController"
    p3.updateRemote = default.Client:Get("ScriptCollaborationUpdated")
    p3.joinRemote = default.Client:Get("JoinScriptCollaboration")
    p3.leaveRemote = default.Client:Get("LeaveScriptCollaboration")
    p3.readyForFlushRemote = default.Client:Get("ReadyForScriptCollaborationFlush")
    p3.submitOperationRemote = default.Client:Get("SubmitScriptCollaborationOperation")
    p3.updatePresenceRemote = default.Client:Get("UpdateScriptCollaborationPresence")
    p3.commitDraftsRemote = default.Client:Get("CommitScriptCollaborationDrafts")
    p3.setScriptsRunningRemote = default.Client:Get("SetScriptsRunning")
    p3.sessionEpoch = ""
    p3.status = "disabled"
    p3.sessionSequence = 0
    p3.editorOpen = false
    p3.leaveWhenFlushed = false
    p3.pendingRun = false
    p3.pendingCommitAll = false
    p3.pendingCommitIds = {}
    p3.pendingCommitRequests = {}
    p3.commitDispatchScheduled = false
    p3.operationId = 0
    p3.requestId = 0
    p3.joinRequestId = 0
    p3.joinInFlight = false
    p3.joinFailureCount = 0
    p3.bufferedJoinUpdates = {}
    p3.missedUpdateDuringJoin = false
    p3.presenceSequence = 0
    p3.presenceGeneration = 0
    p3.presenceFlushScheduled = false
    p3.lastPresenceSentAt = (-1e999)
    p3.followRevealGeneration = 0
    p3.preservedUnsyncedDrafts = {}
    p3.operationRetryAtByScript = {}
    p3.scheduledOperationRetries = {}
    p3.watchedOutstandingOperations = {}
    p3.outstandingWatchToken = 0
    p3.documents = {}
    p3.pendingDocumentPublishTokens = {}
    p3.documentPublishToken = 0
    p3.participants = {}
    p3.presences = {}
end

function self.KnitStart(p4) -- line: 123
    -- upvalues: Players (copy), CustomMatchRoleAttribute (copy)
    p4.updateRemote:Connect(function(p5) -- line: 124
        -- upvalues: p4 (copy)
        return p4:handleUpdate(p5)
    end)
    Players.LocalPlayer:GetAttributeChangedSignal(CustomMatchRoleAttribute):Connect(function() -- line: 127
        -- upvalues: p4 (copy)
        if p4.editorOpen and not p4:isActive() then
            p4:rejoin()
        end
    end)
end

function self.openEditor(p6) -- line: 133
    -- upvalues: HttpService (copy)
    if p6.editorOpen then
        if not p6.joinInFlight and not p6:isActive() then
            p6:rejoin()
        end

        return nil
    end

    p6.editorOpen = true
    p6.activeJoinNonce = HttpService:GenerateGUID(false)
    p6.leaveWhenFlushed = false
    p6.joinFailureCount = 0
    table.clear(p6.bufferedJoinUpdates)
    p6.missedUpdateDuringJoin = false
    p6.status = "starting"
    p6:publishSessionState()
    p6:rejoin()
end

function self.closeEditor(p7) -- line: 150
    if not p7.editorOpen and p7.connectionId == nil then
        return nil
    end

    p7.joinRequestId += 1
    p7.editorOpen = false
    p7:cancelPendingRun()

    if p7.connectionId == nil then
        p7:preserveExplicitUnsyncedDrafts(true)

        if not p7.joinInFlight then
            p7:sendLeaveForSession()
        end

        p7.status = "disabled"
        p7:clearConnectionState()
        p7:publishSessionState()

        return nil
    end

    if p7:hasUnsyncedLocalDraft() then
        p7:preserveExplicitUnsyncedDrafts()
        p7:sendLeaveForSession()
        p7.status = "disabled"
        p7:clearConnectionState()
        p7:publishSessionState()

        return nil
    end

    p7.leaveWhenFlushed = true
    p7:tryFinishPendingActions()
end

function self.isActive(p8) -- line: 178
    if p8.status == "disabled" then
        return false
    end

    return p8.connectionId ~= nil
end

function self.canEdit(p9) -- line: 181
    if p9.status == "live" then
        return p9.connectionId ~= nil
    end

    return false
end

function self.getStatus(p10) -- line: 184
    return p10.status
end

function self.discardRecoveryConflict(p11, p12) -- line: 187
    -- upvalues: ClientStore (copy), createScriptTextOperation (copy)
    local v9 = p11.documents[p12]
    local v10 = p11.preservedUnsyncedDrafts[p12]

    if not v9 and (if v10 == nil then v10 else v10.deletedOnServer) then
        p11.preservedUnsyncedDrafts[p12] = nil
        ClientStore:dispatch({
            type = "GameDeleteScript",
            scriptId = p12
        })
        p11:publishSessionState()

        return nil
    end

    if not (if v9 == nil then v9 else v9.unsyncedRecoveryConflict) then
        return nil
    end

    if v9.deletedOnServer then
        p11.documents[p12] = nil
        p11.preservedUnsyncedDrafts[p12] = nil
        p11:clearDocumentPresences(p12)
        ClientStore:dispatch({
            type = "GameDeleteScript",
            scriptId = p12
        })
        p11:publishSessionState()
        p11:tryFinishPendingActions()

        return nil
    end

    local text = v9.text

    v9.text = v9.serverText
    v9.unsyncedRecoveryConflict = false
    p11.preservedUnsyncedDrafts[p12] = nil
    p11:appendPendingRenderTransition(v9, text, createScriptTextOperation(text, v9.text), v9.text)
    p11:publishDocument(v9)
    p11:publishSessionState()
    p11:tryFinishPendingActions()
end

function self.retainDeletedDraft(p13, p14) -- line: 247
    -- upvalues: ClientStore (copy)
    local v11 = p13.documents[p14]

    if v11 and (v11.deletedOnServer or v11.outstanding ~= nil or v11.buffer ~= nil or v11.unsyncedRecoveryConflict or v11.text ~= v11.serverText) then
        p13:preserveDeletedDocument(v11)
        p13:publishDocument(v11)
        p13:publishSessionState()

        return true
    end

    local v12 = p13.preservedUnsyncedDrafts[p14]

    if not v12 then
        return false
    end

    v12.deletedOnServer = true
    ClientStore:dispatch({
        type = "GameUpdateScript",
        updateFromServer = false,
        scriptUpdates = {
            {
                scriptId = p14,
                scriptName = v12.scriptName,
                scriptContents = v12.text
            }
        }
    })
    p13:publishSessionState()

    return true
end

function self.preserveDeletedDocument(p15, p16) -- line: 276
    -- upvalues: ClientStore (copy)
    p16.outstanding = nil
    p16.buffer = nil
    p16.serverText = ""
    p16.canonicalDirty = false
    p16.unsyncedRecoveryConflict = true
    p16.deletedOnServer = true

    local preservedUnsyncedDrafts = p15.preservedUnsyncedDrafts
    local scriptId = p16.scriptId
    local t4 = {
        text = p16.text
    }
    local v13 = ClientStore:getState().Game.scripts[p16.scriptId]

    t4.scriptName = if v13 ~= nil then v13.scriptName else v13
    t4.deletedOnServer = true
    preservedUnsyncedDrafts[scriptId] = t4
end

function self.getPendingTextTransition(p17, p18, p19, p20) -- line: 299
    -- upvalues: applyScriptTextOperation (copy), createScriptTextOperation (copy)
    local v14 = p17.documents[p18]

    if not v14 or v14.pendingRenderTransitionUnavailable then
        return nil
    end

    if p19 == p20 then
        return createScriptTextOperation(p19, p20)
    end

    if v14.pendingRenderBaseText ~= p19 or v14.text ~= p20 then
        return nil
    end

    local pendingRenderOperation = v14.pendingRenderOperation

    return if pendingRenderOperation and applyScriptTextOperation(p19, pendingRenderOperation) == p20 then pendingRenderOperation else nil
end

function self.acknowledgeRenderedText(p21, p22, p23) -- line: 318
    local v15 = p21.documents[p22]

    if not v15 or v15.text ~= p23 then
        return nil
    end

    p21:clearPendingRenderTransition(v15)
end

function self.localTextChanged(p24, p25, p26, p27, p28) -- line: 327
    -- upvalues: ScriptEditorUtil (copy), applyScriptTextOperation (copy), composeScriptTextOperations (copy), createScriptTextOperation (copy), transformScriptTextOperations (copy), isResolvedNativeScriptEditForTexts (copy)
    if p26 == p27 then
        return {
            text = p27
        }
    end

    p24:stopFollowing()

    if not p24:canEdit() then
        return nil
    end

    local v16 = p24.documents[p25]

    if not v16 then
        return nil
    end

    if v16.unsyncedRecoveryConflict then
        warn("[ScriptCollaboration] Resolve the recovered draft conflict before editing this script.")
        p24:publishDocument(v16)

        return nil
    end

    local v17 = if isResolvedNativeScriptEditForTexts(p28, p26, p27) then p28.operation else createScriptTextOperation(p26, p27)
    local v18, text, v19, v20

    if v16.text == p26 then
        v20 = p27
    else
        v18 = p24:getPendingTextTransition(p25, p26, v16.text)

        if not v18 then
            p24:rejoin()

            return nil
        end

        text = v16.text

        local v21 = transformScriptTextOperations(v18, v17)

        if not v21 then
            p24:rejoin()

            return nil
        end

        v17 = v21[2]
        v19 = v21[1]
        v20 = applyScriptTextOperation(v16.text, v17)

        if v20 == nil then
            p24:rejoin()

            return nil
        end
    end

    if #v20 > ScriptEditorUtil.MAX_SCRIPT_LENGTH then
        warn("[ScriptCollaboration] Script is " .. tostring(#v20) .. " bytes; the maximum is " .. tostring(ScriptEditorUtil.MAX_SCRIPT_LENGTH) .. ".")
        p24:publishDocument(v16)

        return nil
    end

    if v20 == v16.text then
        p24:clearPendingRenderTransition(v16)
    else
        v16.text = v20
        p24:clearPendingRenderTransition(v16)

        local v24 = p24:transformStoredPresences(p25, v17)

        if v16.outstanding then
            if v16.buffer then
                local v25 = composeScriptTextOperations(v16.buffer, v17)

                if not v25 then
                    p24:rejoin()

                    return nil
                end

                v16.buffer = v25
            else
                v16.buffer = v17
            end
        elseif v16.buffer then
            local v26 = composeScriptTextOperations(v16.buffer, v17)

            if not v26 then
                p24:rejoin()

                return nil
            end

            v16.buffer = v26
            p24:sendBufferedOperation(v16)
        else
            p24:sendOperation(v16, v17)
        end

        if text ~= nil then
            p24:publishDocument(v16)
        else
            p24:scheduleDocumentPublish(v16)
        end

        if v24 then
            p24:publishSessionState()
        end
    end

    return {
        text = v16.text,
        currentTextBeforeLocal = text,
        interveningOperation = v18,
        submittedToMergedOperation = v19
    }
end

function self.updatePresence(p29, p30, p31, p32, p33, p34) -- line: 428
    if not p29:isActive() then
        return nil
    end

    p29.pendingPresence = {
        scriptId = p30,
        cursorOffset = p31,
        selectionStartOffset = p32,
        viewportAnchorOffset = p33,
        viewportAnchorLineFraction = p34
    }

    if p29.presenceFlushScheduled then
        return nil
    end

    local v27 = 0.05 - (os.clock() - p29.lastPresenceSentAt)

    if v27 <= 0 then
        p29:flushPresence()

        return nil
    end

    p29.presenceFlushScheduled = true

    local presenceGeneration = p29.presenceGeneration

    task.delay(v27, function() -- line: 449
        -- upvalues: p29 (copy), presenceGeneration (copy)
        if presenceGeneration ~= p29.presenceGeneration then
            return nil
        end

        p29.presenceFlushScheduled = false
        p29:flushPresence()
    end)
end

function self.commitDrafts(p35, p36) -- line: 457
    -- upvalues: ScriptEditorUtil (copy)
    if not p35:canEdit() then
        return nil
    end

    if p36 ~= nil then
        for _, v28 in p36 do
            local v29 = p35.documents[v28]

            if v29 ~= nil then
                v29 = v29.deletedOnServer
            end

            if not v29 then
                p35.pendingCommitIds[v28] = true
            end
        end

        local n2 = 0

        for _ in p35.pendingCommitIds do
            n2 += 1
        end

        if ScriptEditorUtil.MAX_SCRIPTS < n2 then
            p35.pendingCommitAll = true
            table.clear(p35.pendingCommitIds)
        end
    else
        p35.pendingCommitAll = true
    end

    if p35.commitDispatchScheduled then
        return nil
    end

    p35.commitDispatchScheduled = true
    task.defer(function() -- line: 488
        -- upvalues: p35 (copy)
        p35.commitDispatchScheduled = false
        p35:tryFinishPendingActions()
    end)
end

function self.requestRun(p37) -- line: 493
    local v30 = not p37:canEdit()

    if not v30 then
        local activeJoinNonce = p37.activeJoinNonce

        if activeJoinNonce == "" then
            activeJoinNonce = false
        end

        v30 = not activeJoinNonce
    end

    if v30 then
        return nil
    end

    p37.pendingRun = true
    p37.pendingRunJoinNonce = p37.activeJoinNonce
    p37:tryFinishPendingActions()
end

function self.cancelPendingRun(p38) -- line: 506
    p38.pendingRun = false
    p38.pendingRunJoinNonce = nil
end

function self.follow(p39, p40) -- line: 510
    -- upvalues: KnitClient (copy)
    local v31 = if p40 == nil or p40 == p39.connectionId or p40 == p39.followConnectionId or p39.participants[p40] == nil then nil else p40

    if v31 == p39.followConnectionId then
        return nil
    end

    p39.followRevealGeneration += 1
    p39.followConnectionId = v31
    p39:publishSessionState()

    local followConnectionId = p39.followConnectionId

    if followConnectionId == "" or not followConnectionId then
        KnitClient.Controllers.ScriptEditorController:cancelCollaborationReveal()
    else
        p39:followPresence(p39.presences[p39.followConnectionId])
    end
end

function self.stopFollowing(p41) -- line: 534
    -- upvalues: KnitClient (copy)
    if p41.followConnectionId == nil then
        return false
    end

    p41.followRevealGeneration += 1
    p41.followConnectionId = nil
    KnitClient.Controllers.ScriptEditorController:cancelCollaborationReveal()
    p41:publishSessionState()

    return true
end

function self.applySnapshot(p42, p43) -- line: 544
    -- upvalues: KnitClient (copy), ClientStore (copy), applyScriptTextOperation (copy)
    if p43.sessionEpoch == p42.sessionEpoch and p43.sessionSequence < p42.sessionSequence then
        p42:rejoin()

        return nil
    end

    local v32 = p42.sessionEpoch ~= "" and p43.sessionEpoch ~= p42.sessionEpoch
    local v33 = p42:captureLocalDocuments()
    local v34 = v33

    if v32 then
        v34 = {}

        local v35 = next(v33) ~= nil or next(p42.preservedUnsyncedDrafts) ~= nil

        table.clear(p42.preservedUnsyncedDrafts)

        if v35 then
            warn("[ScriptCollaboration] Discarded drafts from the previous map instead of applying them to a new map.")
        end
    end

    p42.sessionEpoch = p43.sessionEpoch
    p42.sessionSequence = p43.sessionSequence
    p42.status = p43.status
    p42.connectionId = p43.connectionId
    p42.pendingFlushId = p43.flushId
    table.clear(p42.participants)
    table.clear(p42.presences)

    for _, v36 in p43.participants do
        p42.participants[v36.connectionId] = v36
    end

    table.clear(p42.documents)
    table.clear(p42.watchedOutstandingOperations)

    for _, v37 in p43.documents do
        local v38 = p42:resetDocument(v37, false)
        local v39 = v34[v38.scriptId]

        if v39 then
            local v40 = if p42:hasCapturedLocalIntent(v39) then p42:recoverLocalDocument(v38, v37, v39) elseif v37.interveningOperation and applyScriptTextOperation(v39.text, v37.interveningOperation) == v38.text then v37.interveningOperation else nil

            p42:inheritPendingRenderTransition(v38, v39, v40)

            if not v38.unsyncedRecoveryConflict then
                p42.preservedUnsyncedDrafts[v38.scriptId] = nil
            end
        end

        local v41 = p42.preservedUnsyncedDrafts[v38.scriptId]

        if v41 and not v39 then
            if v41.text == v38.serverText then
                p42.preservedUnsyncedDrafts[v38.scriptId] = nil
            else
                p42:preserveRecoveryConflict(v38, v41.text)
            end
        end

        p42:publishSnapshotDocument(v38, v37)
    end

    for v42, v43 in v34 do
        if p42.documents[v42] == nil and p42:hasCapturedLocalIntent(v43) then
            local v44 = p42.preservedUnsyncedDrafts[v42]
            local preservedUnsyncedDrafts = p42.preservedUnsyncedDrafts
            local t5 = {
                text = v43.text
            }

            if v44 ~= nil then
                v44 = v44.scriptName
            end

            if v44 == nil then
                v44 = ClientStore:getState().Game.scripts[v42]

                if v44 ~= nil then
                    v44 = v44.scriptName
                end
            end

            t5.scriptName = v44
            t5.deletedOnServer = true
            preservedUnsyncedDrafts[v42] = t5
            p42:retainDeletedDraft(v42)
            warn("[ScriptCollaboration] Script " .. tostring(v42) .. " was missing from the snapshot; its local draft was preserved.")
        end
    end

    for v45, v46 in p42.preservedUnsyncedDrafts do
        if p42.documents[v45] == nil then
            v46.deletedOnServer = true

            if v46.scriptName == nil then
                local v47 = ClientStore:getState().Game.scripts[v45]

                v46.scriptName = if v47 ~= nil then v47.scriptName else v47
            end

            p42:retainDeletedDraft(v45)
        end
    end

    for _, v48 in p43.presences do
        local v49 = p42:transformPresenceToLocal(v48)

        p42.presences[v49.connectionId] = v49
    end

    if p42.followConnectionId ~= nil and (p42.followConnectionId == p42.connectionId or p42.participants[p42.followConnectionId] == nil) then
        p42.followRevealGeneration += 1
        p42.followConnectionId = nil
        KnitClient.Controllers.ScriptEditorController:cancelCollaborationReveal()
    end

    p42:publishSessionState()

    local followConnectionId = p42.followConnectionId

    if followConnectionId ~= "" and followConnectionId then
        p42:followPresence(p42.presences[p42.followConnectionId])
    end

    p42:tryFinishPendingActions()
end

function self.captureLocalDocuments(p44) -- line: 678
    local t6 = {}

    for v50, v51 in p44.documents do
        if v51.outstanding or v51.buffer then
            local t7 = {}

            t7.generation = v51.generation
            t7.serverRevision = v51.serverRevision
            t7.serverText = v51.serverText
            t7.text = v51.text
            t7.pendingRenderBaseText = v51.pendingRenderBaseText
            t7.pendingRenderOperation = v51.pendingRenderOperation
            t7.pendingRenderTransitionUnavailable = v51.pendingRenderTransitionUnavailable

            local t8

            if v51.outstanding then
                t8 = {}
                t8.operationId = v51.outstanding.operationId
                t8.components = v51.outstanding.components
            end

            t7.outstanding = t8
            t7.buffer = v51.buffer
            t6[v50] = t7
        elseif v51.text ~= v51.serverText or v51.pendingRenderOperation or v51.pendingRenderTransitionUnavailable then
            local t11 = {}

            t11.generation = v51.generation
            t11.serverRevision = v51.serverRevision
            t11.serverText = v51.serverText
            t11.text = v51.text
            t11.pendingRenderBaseText = v51.pendingRenderBaseText
            t11.pendingRenderOperation = v51.pendingRenderOperation
            t11.pendingRenderTransitionUnavailable = v51.pendingRenderTransitionUnavailable

            local t12

            if v51.outstanding then
                t12 = {}
                t12.operationId = v51.outstanding.operationId
                t12.components = v51.outstanding.components
            end

            t11.outstanding = t12
            t11.buffer = v51.buffer
            t6[v50] = t11
        end
    end

    return t6
end

function self.hasCapturedLocalIntent(_, p46) -- line: 702
    if p46.outstanding == nil and p46.buffer == nil then
        return p46.text ~= p46.serverText
    end

    return true
end

function self.recoverLocalDocument(p47, p48, p49, p50) -- line: 705
    -- upvalues: ScriptEditorUtil (copy), applyScriptTextOperation (copy), composeScriptTextOperations (copy), createScriptTextOperation (copy), invertScriptTextOperation (copy), transformScriptTextOperations (copy)
    if p49.text == p50.text then
        return createScriptTextOperation(p50.text, p49.text)
    end

    local interveningOperation = p49.interveningOperation

    if interveningOperation and applyScriptTextOperation(p50.serverText, interveningOperation) == p49.text then
        local outstanding, buffer = p50.outstanding, p50.buffer
        local v52 = outstanding ~= nil and p49.acknowledgedOperationId ~= nil and p49.acknowledgedOperationId >= outstanding.operationId
        local v53, v54, v55, serverText, text

        if v52 and outstanding then
            local v56 = invertScriptTextOperation(p50.serverText, outstanding.components)
            local v57 = applyScriptTextOperation(p50.serverText, outstanding.components)
            local v58 = if v56 then composeScriptTextOperations(v56, interveningOperation) else nil

            if v57 ~= "" and v57 and v58 then
                local v59

                if buffer then
                    v53 = transformScriptTextOperations(v58, buffer)

                    if not v53 then
                        p47:preserveRecoveryConflict(p48, p50.text)

                        return nil
                    end

                    v54 = v53[1]
                    v55 = v53[2]
                else
                    serverText = p50.serverText

                    if p50.outstanding then
                        serverText = applyScriptTextOperation(serverText, p50.outstanding.components)

                        if serverText == nil then
                            p47:preserveRecoveryConflict(p48, p50.text)

                            return nil
                        end
                    end

                    v59 = serverText == p50.text
                end

                if not buffer and v59 or buffer then
                    if not buffer then
                        v54 = v58
                        v55 = nil
                    end

                    text = p49.text

                    if v55 then
                        text = applyScriptTextOperation(text, v55)

                        if text == nil then
                            p47:preserveRecoveryConflict(p48, p50.text)

                            return nil
                        end
                    end

                    if not (#text > ScriptEditorUtil.MAX_SCRIPT_LENGTH) and applyScriptTextOperation(p50.text, v54) == text then
                        p48.text = text

                        if v55 then
                            p47:queueRecoveredOperation(p48, v55, false)
                        end

                        return v54
                    end
                end

                p47:preserveRecoveryConflict(p48, p50.text)

                return nil
            end

            p47:preserveRecoveryConflict(p48, p50.text)

            return nil
        end

        local v60

        if outstanding then
            local v61 = transformScriptTextOperations(interveningOperation, outstanding.components)

            if not v61 then
                p47:preserveRecoveryConflict(p48, p50.text)

                return nil
            end

            interveningOperation = v61[1]
            v60 = v61[2]
        end

        if buffer then
            v53 = transformScriptTextOperations(interveningOperation, buffer)

            if not v53 then
                p47:preserveRecoveryConflict(p48, p50.text)

                return nil
            end

            v54 = v53[1]
            v55 = v53[2]
        else
            serverText = p50.serverText

            if p50.outstanding then
                serverText = applyScriptTextOperation(serverText, p50.outstanding.components)

                if serverText == nil then
                    p47:preserveRecoveryConflict(p48, p50.text)

                    return nil
                end
            end

            if serverText ~= p50.text then
                p47:preserveRecoveryConflict(p48, p50.text)

                return nil
            end

            v54 = interveningOperation
            v55 = nil
        end

        text = p49.text

        if v60 then
            text = applyScriptTextOperation(text, v60)

            if text == nil then
                p47:preserveRecoveryConflict(p48, p50.text)

                return nil
            end
        end

        if v55 then
            text = applyScriptTextOperation(text, v55)

            if text == nil then
                p47:preserveRecoveryConflict(p48, p50.text)

                return nil
            end
        end

        if not (#text > ScriptEditorUtil.MAX_SCRIPT_LENGTH) and applyScriptTextOperation(p50.text, v54) == text then
            p48.text = text

            if v60 and outstanding and p48.generation == p50.generation and not v52 then
                p48.outstanding = {
                    operationId = outstanding.operationId,
                    components = v60
                }
                p48.buffer = v55
                p47:sendExistingOperation(p48)

                return v54
            end

            if v60 and v55 then
                v55 = composeScriptTextOperations(v60, v55)

                if v55 then
                    p47:queueRecoveredOperation(p48, v55, false)

                    return v54
                end

                p47:preserveRecoveryConflict(p48, p50.text)

                return nil
            end

            v55 = v60 or v55

            if v55 then
                p47:queueRecoveredOperation(p48, v55, false)
            end

            return v54
        end

        p47:preserveRecoveryConflict(p48, p50.text)

        return nil
    end

    p47:preserveRecoveryConflict(p48, p50.text)

    return nil
end

function self.preserveRecoveryConflict(_, p52, p53) -- line: 814
    p52.text = p53
    p52.outstanding = nil
    p52.buffer = nil
    p52.unsyncedRecoveryConflict = true
    warn("[ScriptCollaboration] Canonical edit history was unavailable; the local draft was kept as an unsynced recovery conflict.")
end

function self.queueRecoveredOperation(p54, p55, p56, p57) -- line: 821
    -- upvalues: ScriptEditorUtil (copy), applyScriptTextOperation (copy)
    if p57 == nil or p57 then
        local v62 = applyScriptTextOperation(p55.text, p56)

        if v62 == nil or #v62 > ScriptEditorUtil.MAX_SCRIPT_LENGTH then
            return nil
        end

        p55.text = v62
    end

    p55.buffer = p56
    p54:sendBufferedOperation(p55)
end

function self.inheritPendingRenderTransition(p58, p59, p60, p61) -- line: 835
    -- upvalues: applyScriptTextOperation (copy)
    p59.pendingRenderBaseText = p60.pendingRenderBaseText
    p59.pendingRenderOperation = p60.pendingRenderOperation
    p59.pendingRenderTransitionUnavailable = p60.pendingRenderTransitionUnavailable

    if p60.text == p59.text then
        return nil
    end

    if not p61 or applyScriptTextOperation(p60.text, p61) ~= p59.text then
        p59.pendingRenderTransitionUnavailable = true
        p59.pendingRenderOperation = nil

        return nil
    end

    p58:appendPendingRenderTransition(p59, p60.text, p61, p59.text)
end

function self.appendPendingRenderTransition(p62, p63, p64, p65, p66) -- line: 849
    -- upvalues: applyScriptTextOperation (copy), composeScriptTextOperations (copy), v2 (copy)
    if p64 == p66 or p63.pendingRenderTransitionUnavailable then
        return nil
    end

    if applyScriptTextOperation(p64, p65) == p66 then
        local v63

        if p63.pendingRenderOperation then
            if applyScriptTextOperation(p63.pendingRenderBaseText, p63.pendingRenderOperation) ~= p64 then
                p63.pendingRenderTransitionUnavailable = true
                p63.pendingRenderOperation = nil

                return nil
            end

            v63 = composeScriptTextOperations(p63.pendingRenderOperation, p65)

            if not v63 then
                p63.pendingRenderTransitionUnavailable = true
                p63.pendingRenderOperation = nil

                return nil
            end
        else
            p63.pendingRenderBaseText = p64
            v63 = p65
        end

        if p62:getPendingRenderOperationBytes(v63) > v2 then
            p63.pendingRenderTransitionUnavailable = true
            p63.pendingRenderOperation = nil

            return nil
        end

        p63.pendingRenderOperation = v63

        return
    end

    p63.pendingRenderTransitionUnavailable = true
    p63.pendingRenderOperation = nil

    return nil
end

function self.clearPendingRenderTransition(_, p68) -- line: 883
    p68.pendingRenderBaseText = p68.text
    p68.pendingRenderOperation = nil
    p68.pendingRenderTransitionUnavailable = false
end

function self.getPendingRenderOperationBytes(_, p70) -- line: 888
    local n3 = 0

    for _, v64 in p70 do
        n3 += 16

        if v64.kind == "insert" then
            n3 += #v64.text
        end
    end

    return n3
end

function self.handleUpdate(p71, p72) -- line: 898
    -- upvalues: KnitClient (copy), applyScriptTextOperation (copy)
    if not p71.editorOpen and not p71.leaveWhenFlushed then
        return nil
    end

    if p71.joinInFlight then
        if #p71.bufferedJoinUpdates < 512 then
            table.insert(p71.bufferedJoinUpdates, p72)
        else
            p71.missedUpdateDuringJoin = true
        end
    elseif p72.kind == "session-state" then
        if p72.sessionEpoch ~= p71.sessionEpoch or not (p72.sessionSequence <= p71.sessionSequence) then
            if p72.sessionEpoch == p71.sessionEpoch or p71.connectionId == nil then
                if not p71.joinInFlight or p72.status ~= "live" then
                    p71.status = p72.status
                else
                    p71.status = "starting"
                end

                p71.sessionEpoch = p72.sessionEpoch
                p71.sessionSequence = math.max(p71.sessionSequence, p72.sessionSequence)

                if p72.status == "disabled" then
                    local editorOpen = p71.editorOpen

                    p71.joinRequestId += 1

                    if p71.editorOpen then
                        p71:suspendConnectionState()
                    else
                        p71:preserveExplicitUnsyncedDrafts(true)
                        p71:clearConnectionState()
                    end

                    p71:publishSessionState()

                    if editorOpen then
                        local disabledReason = p72.disabledReason

                        task.defer(function() -- line: 935
                            -- upvalues: disabledReason (copy), KnitClient (copy)
                            KnitClient.Controllers.ScriptEditorController:closeScriptEditor()

                            if disabledReason ~= nil then
                                KnitClient.Controllers.ScriptEditorController:notifyScriptAccessDenied(disabledReason, true)
                            end
                        end)
                    end
                else
                    p71:publishSessionState()

                    if p72.status == "live" and p71.editorOpen and p71.connectionId == nil then
                        p71:rejoin()
                    end
                end
            else
                p71:rejoin()
            end
        end
    else
        if p72.sessionEpoch == p71.sessionEpoch then
            if p72.sessionSequence <= p71.sessionSequence then
                return nil
            end

            p71.sessionSequence = p72.sessionSequence

            local kind = p72.kind

            if kind == "participant-joined" then
                p71.participants[p72.participant.connectionId] = p72.participant
                p71:publishSessionState()
            elseif kind == "participant-left" then
                p71.participants[p72.connectionId] = nil
                p71.presences[p72.connectionId] = nil

                if p71.followConnectionId == p72.connectionId then
                    p71.followRevealGeneration += 1
                    p71.followConnectionId = nil
                    KnitClient.Controllers.ScriptEditorController:cancelCollaborationReveal()
                end

                if p72.connectionId ~= p71.connectionId then
                    p71:publishSessionState()

                    return
                end

                p71.status = p71.editorOpen and "starting" or "disabled"

                if p71.editorOpen then
                    p71:suspendConnectionState()
                else
                    p71:preserveExplicitUnsyncedDrafts(true)
                    p71:clearConnectionState()
                end

                p71:publishSessionState()

                if p71.editorOpen then
                    p71:rejoin()

                    return
                end
            elseif kind == "presence" then
                local v65 = p71:transformPresenceToLocal(p72.presence)
                local v66 = p71.presences[v65.connectionId]

                p71.presences[v65.connectionId] = v65
                p71:publishSessionState()

                if p71.followConnectionId == v65.connectionId then
                    p71:followPresence(v65, v66)

                    return
                end
            else
                if kind == "operation" then
                    p71:acceptOperation(p72.operation)

                    return
                end

                if kind == "document-reset" then
                    p71.watchedOutstandingOperations[p72.document.scriptId] = nil

                    if p72.reason == "rate-limit" then
                        p71:delayDocumentOperations(p72.document.scriptId, p72.retryAfterSeconds)
                    end

                    local v67 = p71.documents[p72.document.scriptId]
                    local t14

                    if v67 then
                        t14 = {
                            generation = v67.generation,
                            serverRevision = v67.serverRevision,
                            serverText = v67.serverText,
                            text = v67.text,
                            pendingRenderBaseText = v67.pendingRenderBaseText,
                            pendingRenderOperation = v67.pendingRenderOperation,
                            pendingRenderTransitionUnavailable = v67.pendingRenderTransitionUnavailable
                        }

                        if v67.outstanding then
                            t14.outstanding = {
                                operationId = v67.outstanding.operationId,
                                components = v67.outstanding.components
                            }
                        else
                            t14.outstanding = nil
                        end

                        t14.buffer = v67.buffer
                    end

                    local v68 = p71:resetDocument(p72.document, false)

                    if t14 then
                        local v69 = if p71:hasCapturedLocalIntent(t14) then p71:recoverLocalDocument(v68, p72.document, t14) elseif p72.document.interveningOperation and applyScriptTextOperation(t14.text, p72.document.interveningOperation) == v68.text then p72.document.interveningOperation else nil

                        p71:inheritPendingRenderTransition(v68, t14, v69)
                    end

                    p71:publishSnapshotDocument(v68, p72.document)
                    p71:clearDocumentPresences(p72.document.scriptId)
                    p71:publishSessionState()
                    p71:tryFinishPendingActions()

                    return
                end

                if kind == "document-deleted" then
                    local v70 = p71.documents[p72.scriptId]

                    if v70 and p71:retainDeletedDraft(p72.scriptId) then
                        p71:publishDocument(v70)
                    elseif p71.preservedUnsyncedDrafts[p72.scriptId] ~= nil then
                        p71:retainDeletedDraft(p72.scriptId)
                    else
                        p71.documents[p72.scriptId] = nil
                        p71.preservedUnsyncedDrafts[p72.scriptId] = nil
                    end

                    p71.operationRetryAtByScript[p72.scriptId] = nil
                    p71.watchedOutstandingOperations[p72.scriptId] = nil
                    p71:clearDocumentPresences(p72.scriptId)
                    p71:publishSessionState()
                    p71:tryFinishPendingActions()

                    return
                end

                if kind == "document-committed" then
                    local v71 = p71.documents[p72.scriptId]

                    if v71 then
                        v71.canonicalDirty = p72.dirty or p72.draftRevision < v71.serverRevision
                        p71:publishDocument(v71)

                        return
                    end
                else
                    if kind == "flush-request" then
                        p71.status = "starting"
                        p71.pendingFlushId = p72.flushId
                        p71:publishSessionState()
                        p71:tryFinishPendingActions()

                        return
                    end

                    if kind == "request-failed" then
                        warn("[ScriptCollaboration] " .. p72.message)

                        if p72.requestId ~= nil then
                            p71:finishCommitRequest(p72.requestId, false)

                            return
                        end
                    elseif kind == "commit-complete" then
                        if not p72.success then
                            warn("[ScriptCollaboration] The shared scripts could not be saved.")
                        end

                        p71:finishCommitRequest(p72.requestId, p72.success)

                        return
                    end
                end
            end

            return
        end

        if p71.editorOpen then
            p71:rejoin()
        end
    end

    return nil
end

function self.acceptOperation(p73, p74) -- line: 1124
    -- upvalues: Players (copy), applyScriptTextOperation (copy), transformScriptTextOperations (copy), v3 (copy)
    local v72 = p73.documents[p74.scriptId]

    if v72 and p74.documentGeneration == v72.generation then
        local unsyncedRecoveryConflict = v72.unsyncedRecoveryConflict
        local v73 = p74.userId == Players.LocalPlayer.UserId

        if p74.revision <= v72.serverRevision then
            if v73 then
                local outstanding = v72.outstanding

                if outstanding ~= nil then
                    outstanding = outstanding.operationId
                end

                v73 = outstanding == p74.operationId
            end

            if v73 then
                p73.watchedOutstandingOperations[v72.scriptId] = nil
                v72.outstanding = nil
                p73:sendBufferedOperation(v72)
                p73:publishDocumentEditState(v72)
                p73:tryFinishPendingActions()
            end
        elseif p74.baseRevision == v72.serverRevision then
            if v72.unsyncedRecoveryConflict then
                local v74 = applyScriptTextOperation(v72.serverText, p74.components)

                if v74 ~= nil then
                    v72.serverText = v74
                    v72.serverRevision = p74.revision
                    v72.canonicalDirty = p74.dirty

                    local v75 = p73:transformStoredPresences(v72.scriptId, p74.components)

                    p73:publishDocumentEditState(v72)

                    if v75 then
                        p73:publishSessionState()
                    end

                    p73:tryFinishPendingActions()
                else
                    p73:rejoin()
                end
            else
                local v76

                if v73 then
                    local outstanding = v72.outstanding

                    if outstanding ~= nil then
                        outstanding = outstanding.operationId
                    end

                    v76 = outstanding == p74.operationId
                else
                    v76 = v73
                end

                local outstanding = if v76 then v72.outstanding else nil
                local v77 = if outstanding then applyScriptTextOperation(v72.serverText, outstanding.components) else nil

                if not outstanding or v77 ~= nil then
                    local v78 = if outstanding then v3(outstanding.components, p74.components) else nil
                    local v79 = if not outstanding or not v78 then applyScriptTextOperation(v72.serverText, p74.components) else v77

                    if v79 == nil then
                        p73:rejoin()

                        return nil
                    end

                    v72.serverText = v79
                    v72.serverRevision = p74.revision
                    v72.canonicalDirty = p74.dirty

                    local v80

                    if outstanding then
                        p73.watchedOutstandingOperations[v72.scriptId] = nil

                        if v77 == v79 then
                            v72.outstanding = nil
                            p73:sendBufferedOperation(v72)
                        else
                            local text = v72.text

                            v72.outstanding = nil
                            v72.buffer = nil
                            p73:preserveRecoveryConflict(v72, text)
                        end

                        v80 = false
                    else
                        if v73 then
                            p73:rejoin()

                            return nil
                        end

                        local components = p74.components

                        if v72.outstanding then
                            local v81 = transformScriptTextOperations(components, v72.outstanding.components)

                            if not v81 then
                                p73:rejoin()

                                return nil
                            end

                            components = v81[1]
                            v72.outstanding.components = v81[2]
                        end

                        if v72.buffer then
                            local v82 = transformScriptTextOperations(components, v72.buffer)

                            if not v82 then
                                p73:rejoin()

                                return nil
                            end

                            components = v82[1]
                            v72.buffer = v82[2]
                        end

                        local text = v72.text
                        local v83 = applyScriptTextOperation(text, components)

                        if v83 == nil then
                            p73:rejoin()

                            return nil
                        end

                        v72.text = v83
                        p73:appendPendingRenderTransition(v72, text, components, v83)
                        v80 = p73:transformStoredPresences(v72.scriptId, components)
                    end

                    if outstanding then
                        p73:publishDocumentEditState(v72)
                    else
                        p73:publishDocument(v72)
                    end

                    if v80 or v72.unsyncedRecoveryConflict ~= unsyncedRecoveryConflict then
                        p73:publishSessionState()
                    end

                    p73:tryFinishPendingActions()

                    return
                end

                p73:rejoin()
            end
        else
            p73:rejoin()
        end

        return nil
    end

    p73:rejoin()

    return nil
end

function self.resetDocument(p75, p76, p77) -- line: 1259
    local v84 = p77 == nil or p77

    p75.pendingDocumentPublishTokens[p76.scriptId] = nil

    local t15 = {
        unsyncedRecoveryConflict = false,
        deletedOnServer = false,
        pendingRenderTransitionUnavailable = false,
        scriptId = p76.scriptId,
        generation = p76.generation,
        serverRevision = p76.draftRevision,
        serverText = p76.text,
        text = p76.text,
        canonicalDirty = p76.dirty,
        pendingRenderBaseText = p76.text
    }

    p75.documents[p76.scriptId] = t15

    if v84 then
        p75:publishDocument(t15)
    end

    return t15
end

function self.sendOperation(p78, p79, p80) -- line: 1288
    local connectionId = p78.connectionId

    if connectionId == "" or not connectionId then
        return nil
    end

    p78.operationId += 1
    p79.outstanding = {
        operationId = p78.operationId,
        components = p80
    }
    p78:sendExistingOperation(p79)
end

function self.sendExistingOperation(p81, p82) -- line: 1301
    -- upvalues: ClientStore (copy), SCRIPT_COLLABORATION_MAX_OPERATION_COMPONENTS (copy)
    local outstanding = p82.outstanding
    local connectionId, activeJoinNonce = p81.connectionId, p81.activeJoinNonce

    if connectionId == "" or not connectionId or activeJoinNonce == "" or not activeJoinNonce or not outstanding then
        return nil
    end

    if #outstanding.components > SCRIPT_COLLABORATION_MAX_OPERATION_COMPONENTS then
        p81:preserveRecoveryConflict(p82, p82.text)

        local preservedUnsyncedDrafts = p81.preservedUnsyncedDrafts
        local scriptId = p82.scriptId
        local t16 = {
            text = p82.text
        }
        local v85 = ClientStore:getState().Game.scripts[p82.scriptId]

        t16.scriptName = if v85 ~= nil then v85.scriptName else v85
        t16.deletedOnServer = p82.deletedOnServer
        preservedUnsyncedDrafts[scriptId] = t16
        p81:publishDocument(p82)
        p81:publishSessionState()
        p81:tryFinishPendingActions()

        return nil
    end

    local v86 = p81.operationRetryAtByScript[p82.scriptId]

    if v86 ~= nil then
        if os.clock() < v86 then
            p81:scheduleDocumentOperationRetry(p82.scriptId)

            return nil
        end

        p81.operationRetryAtByScript[p82.scriptId] = nil
    end

    p81.submitOperationRemote:SendToServer({
        sessionEpoch = p81.sessionEpoch,
        connectionId = connectionId,
        operationId = outstanding.operationId,
        scriptId = p82.scriptId,
        documentGeneration = p82.generation,
        baseRevision = p82.serverRevision,
        components = outstanding.components
    })
    p81:watchOutstandingOperation(p82.scriptId, outstanding.operationId, activeJoinNonce, connectionId)
end

function self.watchOutstandingOperation(p83, p84, p85, p86, p87) -- line: 1353
    local v87 = p83.watchedOutstandingOperations[p84]

    if v87 ~= nil then
        v87 = v87.operationId
    end

    if v87 == p85 then
        return nil
    end

    p83.outstandingWatchToken += 1

    local outstandingWatchToken = p83.outstandingWatchToken

    p83.watchedOutstandingOperations[p84] = {
        operationId = p85,
        token = outstandingWatchToken
    }
    task.delay(4, function() -- line: 1372
        -- upvalues: p83 (copy), p84 (copy), p85 (copy), p86 (copy), p87 (copy), outstandingWatchToken (copy)
        local v88 = p83.watchedOutstandingOperations[p84]

        if not v88 or v88.operationId ~= p85 or v88.token ~= outstandingWatchToken then
            return nil
        end

        local v89 = p83.documents[p84]
        local v90 = not v89

        if not v90 then
            local outstanding = v89.outstanding

            if outstanding ~= nil then
                outstanding = outstanding.operationId
            end

            v90 = outstanding ~= p85 or p83.activeJoinNonce ~= p86 or p83.connectionId ~= p87
        end

        if v90 then
            return nil
        end

        p83.watchedOutstandingOperations[p84] = nil
        warn("[ScriptCollaboration] An edit acknowledgement timed out; refreshing the shared session.")

        if p83.editorOpen then
            p83:rejoin()

            return nil
        end

        p83:preserveExplicitUnsyncedDrafts(true)
        p83:sendLeaveForSession(p86, p87)
        p83.status = "disabled"
        p83:clearConnectionState()
        p83:publishSessionState()
    end)
end

function self.sendBufferedOperation(p88, p89) -- line: 1411
    local v91 = p89.outstanding or not p89.buffer

    if not v91 then
        local connectionId = p88.connectionId

        if connectionId == "" then
            connectionId = false
        end

        v91 = not connectionId
    end

    if v91 then
        return nil
    end

    local buffer = p89.buffer

    p89.buffer = nil
    p88:sendOperation(p89, buffer)
end

function self.delayDocumentOperations(p90, p91, p92) -- line: 1424
    local v92 = if p92 == nil or p92 ~= p92 then 1 else p92
    local v93 = os.clock() + math.clamp(v92, 0, 5)
    local operationRetryAtByScript = p90.operationRetryAtByScript
    local _math = math
    local v94 = p90.operationRetryAtByScript[p91]

    if v94 == nil then
        v94 = 0
    end

    operationRetryAtByScript[p91] = _math.max(v94, v93)
    p90:scheduleDocumentOperationRetry(p91)
end

function self.scheduleDocumentOperationRetry(p93, p94) -- line: 1440
    if p93.scheduledOperationRetries[p94] ~= nil then
        return nil
    end

    local v95 = p93.operationRetryAtByScript[p94]

    if v95 == nil then
        return nil
    end

    p93.scheduledOperationRetries[p94] = true
    task.delay(math.max(0, v95 - os.clock()), function() -- line: 1455
        -- upvalues: p93 (copy), p94 (copy)
        p93.scheduledOperationRetries[p94] = nil

        local v97 = p93.operationRetryAtByScript[p94]

        if v97 == nil then
            return nil
        end

        if os.clock() < v97 then
            p93:scheduleDocumentOperationRetry(p94)

            return nil
        end

        p93.operationRetryAtByScript[p94] = nil

        local v98 = p93.documents[p94]

        if not v98 then
            return nil
        end

        if v98.outstanding then
            p93:sendExistingOperation(v98)
        else
            p93:sendBufferedOperation(v98)
        end

        p93:tryFinishPendingActions()
    end)
end

function self.flushPresence(p95) -- line: 1486
    local pendingPresence = p95.pendingPresence

    p95.pendingPresence = nil

    local v99 = not pendingPresence

    if not v99 then
        local connectionId = p95.connectionId

        if connectionId == "" then
            connectionId = false
        end

        v99 = not connectionId or not p95:isActive()
    end

    if v99 then
        return nil
    end

    local t17 = {
        connectionId = p95.connectionId
    }

    p95.presenceSequence += 1
    t17.sequence = p95.presenceSequence

    if pendingPresence.scriptId ~= nil then
        local v100 = p95.documents[pendingPresence.scriptId]

        if not v100 then
            return nil
        end

        t17.scriptId = pendingPresence.scriptId
        t17.documentGeneration = v100.generation
        t17.baseRevision = v100.serverRevision
        t17.cursorOffset = p95:offsetFromLocalToServer(v100, pendingPresence.cursorOffset)
        t17.selectionStartOffset = p95:offsetFromLocalToServer(v100, pendingPresence.selectionStartOffset)
        t17.viewportAnchorOffset = p95:offsetFromLocalToServer(v100, pendingPresence.viewportAnchorOffset)
        t17.viewportAnchorLineFraction = pendingPresence.viewportAnchorLineFraction
    end

    p95.updatePresenceRemote:SendToServer(t17)
    p95.lastPresenceSentAt = os.clock()
end

function self.offsetFromLocalToServer(_, p97, p98) -- line: 1525
    -- upvalues: composeScriptTextOperations (copy), invertScriptTextOperation (copy), transformScriptTextOffset (copy)
    if p98 == nil then
        return nil
    end

    local outstanding = p97.outstanding

    if outstanding ~= nil then
        outstanding = outstanding.components
    end

    local v101 = if not (outstanding and p97.buffer) then outstanding or p97.buffer else composeScriptTextOperations(outstanding, p97.buffer)

    if v101 then
        local v102 = invertScriptTextOperation(p97.serverText, v101)

        if v102 then
            return (transformScriptTextOffset(p98, v102, "before"))
        end

        return (math.clamp(p98, 0, #p97.serverText))
    end

    return (math.clamp(p98, 0, #p97.serverText))
end

function self.transformPresenceToLocal(p99, p100) -- line: 1545
    -- upvalues: transformScriptTextOffset (copy)
    if p100.scriptId == nil then
        return p100
    end

    local v105 = p99.documents[p100.scriptId]

    if not v105 then
        return p100
    end

    local cursorOffset, selectionStartOffset, viewportAnchorOffset = p100.cursorOffset, p100.selectionStartOffset, p100.viewportAnchorOffset
    local outstanding = v105.outstanding

    if outstanding ~= nil then
        outstanding = outstanding.components
    end

    for _, v106 in {
            outstanding,
            v105.buffer
        } do
        if v106 then
            if cursorOffset ~= nil then
                cursorOffset = transformScriptTextOffset(cursorOffset, v106)
            end

            if selectionStartOffset ~= nil then
                selectionStartOffset = transformScriptTextOffset(selectionStartOffset, v106)
            end

            if viewportAnchorOffset ~= nil then
                viewportAnchorOffset = transformScriptTextOffset(viewportAnchorOffset, v106)
            end
        end
    end

    local t18 = {}

    for v107, v108 in p100 do
        t18[v107] = v108
    end

    t18.cursorOffset = cursorOffset
    t18.selectionStartOffset = selectionStartOffset
    t18.viewportAnchorOffset = viewportAnchorOffset

    return t18
end

function self.transformStoredPresences(p101, p102, p103) -- line: 1586
    -- upvalues: transformScriptTextOffset (copy)
    local v109 = false

    for v110, v111 in p101.presences do
        if v110 ~= p101.connectionId and v111.scriptId == p102 then
            local presences = p101.presences
            local t19 = {}

            for v112, v113 in v111 do
                t19[v112] = v113
            end

            t19.cursorOffset = if v111.cursorOffset == nil then nil else transformScriptTextOffset(v111.cursorOffset, p103)
            t19.selectionStartOffset = if v111.selectionStartOffset == nil then nil else transformScriptTextOffset(v111.selectionStartOffset, p103)
            t19.viewportAnchorOffset = if v111.viewportAnchorOffset == nil then nil else transformScriptTextOffset(v111.viewportAnchorOffset, p103)
            v109 = true
            presences[v110] = t19
        end
    end

    return v109
end

function self.clearDocumentPresences(p104, p105) -- line: 1605
    local t20 = {}

    for v114, v115 in p104.presences do
        if v115.scriptId == p105 then
            table.insert(t20, v114)
        end
    end

    for _, v116 in t20 do
        p104.presences[v116] = nil
    end
end

function self.tryFinishPendingActions(p106) -- line: 1616
    if not p106:allDocumentsFlushed() then
        return nil
    end

    if p106.pendingFlushId ~= nil then
        local t21 = {}

        for _, v117 in p106.documents do
            if not v117.deletedOnServer then
                table.insert(t21, {
                    scriptId = v117.scriptId,
                    generation = v117.generation,
                    draftRevision = v117.serverRevision
                })
            end
        end

        p106.readyForFlushRemote:SendToServer({
            flushId = p106.pendingFlushId,
            documents = t21
        })
        p106.pendingFlushId = nil
    end

    local pendingCommitAll = p106.pendingCommitAll

    if not pendingCommitAll then
        local n4 = 0

        for _ in p106.pendingCommitIds do
            n4 += 1
        end

        pendingCommitAll = n4 > 0
    end

    if pendingCommitAll then
        local t23

        if not p106.pendingCommitAll then
            t23 = {}

            local v118 = #t23

            for v119 in p106.pendingCommitIds do
                v118 += 1
                t23[v118] = v119
            end
        end

        p106.pendingCommitAll = false
        table.clear(p106.pendingCommitIds)
        p106:sendCommitRequest(t23)
    end

    local n5 = 0

    for _ in p106.pendingCommitRequests do
        n5 += 1
    end

    if n5 > 0 then
        return nil
    end

    if p106.pendingRun then
        local v120 = p106.pendingRunJoinNonce == p106.activeJoinNonce and p106.editorOpen

        p106.pendingRun = false
        p106.pendingRunJoinNonce = nil

        if v120 then
            p106.setScriptsRunningRemote:SendToServer({
                running = true
            })
        end
    end

    if p106.leaveWhenFlushed then
        p106:preserveExplicitUnsyncedDrafts()
        p106:sendLeaveForSession()
        p106.status = "disabled"
        p106:clearConnectionState()
        p106:publishSessionState()
    end
end

function self.sendCommitRequest(p107, p108) -- line: 1695
    local activeJoinNonce, connectionId = p107.activeJoinNonce, p107.connectionId

    if activeJoinNonce == "" or not activeJoinNonce or connectionId == "" or not connectionId then
        return nil
    end

    p107.requestId += 1

    local requestId = p107.requestId

    p107.pendingCommitRequests[requestId] = {
        joinNonce = activeJoinNonce,
        connectionId = connectionId
    }
    p107.commitDraftsRemote:SendToServer({
        requestId = requestId,
        scriptIds = p108
    })
    task.delay(6, function() -- line: 1713
        -- upvalues: p107 (copy), activeJoinNonce (copy), connectionId (copy), requestId (copy)
        local v121 = p107.pendingCommitRequests[requestId]

        if not v121 or v121.joinNonce ~= activeJoinNonce or v121.connectionId ~= connectionId then
            return nil
        end

        p107.pendingCommitRequests[requestId] = nil
        warn("[ScriptCollaboration] Saving the shared scripts timed out; the save was not confirmed.")

        if p107.editorOpen and p107.activeJoinNonce == activeJoinNonce then
            p107:rejoin()
            p107:tryFinishPendingActions()

            return nil
        end

        if p107.activeJoinNonce ~= activeJoinNonce or p107.connectionId ~= connectionId then
            return
        end

        p107:preserveUnconfirmedSaveDrafts()
        p107:sendLeaveForSession(activeJoinNonce, connectionId)
        p107.status = "disabled"
        p107:clearConnectionState()
        p107:publishSessionState()
    end)
end

function self.finishCommitRequest(p109, p110, p111) -- line: 1734
    local pendingCommitRequests = p109.pendingCommitRequests
    local v122 = pendingCommitRequests[p110] ~= nil

    pendingCommitRequests[p110] = nil

    if v122 then
        if p111 or not p109.leaveWhenFlushed then
            p109:tryFinishPendingActions()

            return
        end

        p109:preserveUnconfirmedSaveDrafts()
        p109:sendLeaveForSession()
        p109.status = "disabled"
        p109:clearConnectionState()
        p109:publishSessionState()
    end

    return nil
end

function self.clearConnectionState(p112) -- line: 1754
    p112:suspendConnectionState()
    table.clear(p112.pendingDocumentPublishTokens)
    table.clear(p112.documents)
    p112.activeJoinNonce = nil
end

function self.suspendConnectionState(p113) -- line: 1760
    -- upvalues: KnitClient (copy)
    p113.connectionId = nil
    table.clear(p113.participants)
    table.clear(p113.presences)
    p113.followRevealGeneration += 1
    p113.followConnectionId = nil
    KnitClient.Controllers.ScriptEditorController:cancelCollaborationReveal()
    p113.pendingFlushId = nil
    p113:cancelPendingRun()
    p113.pendingCommitAll = false
    table.clear(p113.pendingCommitIds)
    table.clear(p113.pendingCommitRequests)
    p113.pendingPresence = nil
    p113.presenceFlushScheduled = false
    p113.lastPresenceSentAt = (-1e999)
    p113.presenceGeneration += 1
    p113.leaveWhenFlushed = false
    table.clear(p113.operationRetryAtByScript)
    table.clear(p113.watchedOutstandingOperations)
end

function self.allDocumentsFlushed(p114) -- line: 1780
    for _, v123 in p114.documents do
        if not v123.deletedOnServer and not v123.unsyncedRecoveryConflict and (v123.outstanding or v123.buffer) then
            return false
        end
    end

    return true
end

function self.hasUnsyncedLocalDraft(p115) -- line: 1792
    for _, v124 in p115.documents do
        if v124.unsyncedRecoveryConflict then
            return true
        end
    end

    return false
end

function self.preserveExplicitUnsyncedDrafts(p116, p117) -- line: 1800
    -- upvalues: ClientStore (copy)
    local v125 = p117 ~= nil and p117

    for v126, v127 in p116.documents do
        if v127.unsyncedRecoveryConflict or v125 and (v127.outstanding or v127.buffer) then
            local preservedUnsyncedDrafts = p116.preservedUnsyncedDrafts
            local t24 = {
                text = v127.text
            }
            local v128 = ClientStore:getState().Game.scripts[v126]

            t24.scriptName = if v128 ~= nil then v128.scriptName else v128
            t24.deletedOnServer = v127.deletedOnServer
            preservedUnsyncedDrafts[v126] = t24
        end
    end
end

function self.preserveUnconfirmedSaveDrafts(p118) -- line: 1834
    -- upvalues: ClientStore (copy)
    for v130, v131 in p118.documents do
        if v131.canonicalDirty or v131.unsyncedRecoveryConflict then
            local preservedUnsyncedDrafts = p118.preservedUnsyncedDrafts
            local t26 = {
                text = v131.text
            }
            local v132 = ClientStore:getState().Game.scripts[v130]

            t26.scriptName = if v132 ~= nil then v132.scriptName else v132
            t26.deletedOnServer = v131.deletedOnServer
            preservedUnsyncedDrafts[v130] = t26
        end
    end
end

function self.sendLeaveForSession(p119, p120, p121) -- line: 1853
    local v133 = if p120 == nil then p119.activeJoinNonce else p120
    local v134 = if p121 == nil then p119.connectionId else p121

    if v133 == "" or not v133 then
        return nil
    end

    p119.leaveRemote:SendToServer({
        joinNonce = v133,
        connectionId = v134
    })
end

function self.scheduleDocumentPublish(p122, p123) -- line: 1868
    if p122.pendingDocumentPublishTokens[p123.scriptId] ~= nil then
        return nil
    end

    p122.documentPublishToken += 1

    local documentPublishToken = p122.documentPublishToken

    p122.pendingDocumentPublishTokens[p123.scriptId] = documentPublishToken
    task.delay(0.25, function() -- line: 1879
        -- upvalues: p122 (copy), p123 (copy), documentPublishToken (copy)
        if p122.pendingDocumentPublishTokens[p123.scriptId] ~= documentPublishToken then
            return nil
        end

        p122.pendingDocumentPublishTokens[p123.scriptId] = nil

        if p122.documents[p123.scriptId] == p123 then
            p122:publishDocument(p123)
        end
    end)
end

function self.publishDocument(p124, p125) -- line: 1895
    -- upvalues: ClientStore (copy)
    p124.pendingDocumentPublishTokens[p125.scriptId] = nil

    if ClientStore:getState().Game.scriptContents[p125.scriptId] ~= p125.text then
        ClientStore:dispatch({
            type = "GameUpdateScript",
            updateFromServer = false,
            scriptUpdates = {
                {
                    scriptId = p125.scriptId,
                    scriptContents = p125.text
                }
            }
        })
    end

    p124:publishDocumentEditState(p125)
end

function self.publishDocumentEditState(_, p127) -- line: 1914
    -- upvalues: ClientStore (copy)
    local canonicalDirty = p127.canonicalDirty

    if not canonicalDirty then
        canonicalDirty = p127.unsyncedRecoveryConflict

        if not canonicalDirty then
            canonicalDirty = p127.outstanding ~= nil or p127.buffer ~= nil
        end
    end

    local v135 = ClientStore:getState().Game.scripts[p127.scriptId]

    if v135 and v135.editInProgress ~= canonicalDirty then
        ClientStore:dispatch({
            type = "GameSetScriptEditInProgress",
            scriptId = p127.scriptId,
            editInProgress = canonicalDirty
        })
    end
end

function self.publishSnapshotDocument(p128, p129, p130) -- line: 1927
    -- upvalues: KnitClient (copy), ClientStore (copy)
    p128.pendingDocumentPublishTokens[p129.scriptId] = nil
    KnitClient.Controllers.ScriptEditorController:hydrateCollaborationDocument(p130, p129.text)

    local t27 = {
        type = "GameSetScriptEditInProgress",
        scriptId = p129.scriptId
    }
    local canonicalDirty = p129.canonicalDirty

    if not canonicalDirty then
        canonicalDirty = p129.unsyncedRecoveryConflict

        if not canonicalDirty then
            canonicalDirty = p129.outstanding ~= nil or p129.buffer ~= nil
        end
    end

    t27.editInProgress = canonicalDirty
    ClientStore:dispatch(t27)
end

function self.publishSessionState(p131) -- line: 1938
    -- upvalues: ClientStore (copy)
    local t28 = {}
    local t29 = {}
    local t30 = {}
    local t31 = {}
    local t32 = {}

    for v136, v137 in p131.participants do
        t28[v136] = v137
    end

    for v138, v139 in p131.presences do
        t29[v138] = v139
    end

    for v140, v141 in p131.documents do
        t30[v140] = v141.generation

        if v141.unsyncedRecoveryConflict then
            t31[v140] = true
        end

        if v141.deletedOnServer then
            t32[v140] = true
        end
    end

    for v142, v143 in p131.preservedUnsyncedDrafts do
        if v143.deletedOnServer then
            t31[v142] = true
            t32[v142] = true
        end
    end

    ClientStore:dispatch({
        type = "GameSetScriptCollaborationState",
        data = {
            scriptCollaborationStatus = p131.status,
            scriptCollaborationConnectionId = p131.connectionId,
            scriptCollaborationParticipants = t28,
            scriptCollaborationPresences = t29,
            scriptCollaborationDocumentGenerations = t30,
            scriptCollaborationRecoveryConflicts = t31,
            scriptCollaborationDeletedDrafts = t32,
            scriptCollaborationFollowConnectionId = p131.followConnectionId
        }
    })
end

function self.followPresence(p132, p133, p134) -- line: 1981
    -- upvalues: KnitClient (copy), ClientStore (copy)
    if (if p133 == nil then p133 else p133.scriptId) == nil then
        p132.followRevealGeneration += 1
        KnitClient.Controllers.ScriptEditorController:cancelCollaborationReveal()

        return nil
    end

    if ClientStore:getState().Game.openScript ~= p133.scriptId then
        ClientStore:dispatch({
            type = "GameSetOpenScript",
            scriptId = p133.scriptId
        })
    end

    if p133.viewportAnchorOffset == nil and p133.cursorOffset == nil then
        p132.followRevealGeneration += 1
        KnitClient.Controllers.ScriptEditorController:cancelCollaborationReveal()

        return nil
    end

    local v144 = p134 == nil
    local v145 = p134 ~= nil and p134.scriptId ~= p133.scriptId
    local v146 = p134 ~= nil and (p134.viewportAnchorOffset ~= p133.viewportAnchorOffset or p134.viewportAnchorLineFraction ~= p133.viewportAnchorLineFraction)
    local v147 = p134 ~= nil and p134.cursorOffset ~= p133.cursorOffset

    if not v144 and not v145 and not v146 and not v147 then
        return nil
    end

    local v148 = p133.viewportAnchorOffset ~= nil and (v144 or v145 or v146 or p133.cursorOffset == nil)

    if (if v148 then p133.viewportAnchorOffset else p133.cursorOffset) == nil then
        return nil
    end

    local connectionId = p133.connectionId

    p132.followRevealGeneration += 1

    local followRevealGeneration = p132.followRevealGeneration

    task.defer(function() -- line: 2017
        -- upvalues: p132 (copy), p133 (copy), v148 (copy), connectionId (copy), followRevealGeneration (copy), KnitClient (copy)
        local v149 = p132.presences[connectionId]
        local cursorOffset, v150

        if followRevealGeneration ~= p132.followRevealGeneration or p132.followConnectionId ~= connectionId or v149 == nil then
            v150 = true
        elseif v149.scriptId == p133.scriptId then
            if not v148 or v149.viewportAnchorOffset == nil then
                cursorOffset = v149.cursorOffset

                if cursorOffset == nil then
                    cursorOffset = v149.viewportAnchorOffset
                end
            else
                cursorOffset = v149.viewportAnchorOffset
            end

            v150 = false
        else
            v150 = true
        end

        if v150 then
            return nil
        end

        if cursorOffset == nil then
            KnitClient.Controllers.ScriptEditorController:cancelCollaborationReveal()

            return nil
        end

        local ScriptEditorController = KnitClient.Controllers.ScriptEditorController
        local scriptId = p133.scriptId
        local v151 = v148 and v149.viewportAnchorOffset ~= nil
        local viewportAnchorLineFraction

        if v148 then
            viewportAnchorLineFraction = v149.viewportAnchorLineFraction

            if viewportAnchorLineFraction == nil then
                viewportAnchorLineFraction = 0
            end
        else
            viewportAnchorLineFraction = 0
        end

        ScriptEditorController:revealCollaborationOffset(scriptId, cursorOffset, v151, viewportAnchorLineFraction)
    end)
end

function self.rejoin(p135) -- line: 2053
    -- upvalues: KnitClient (copy), HttpService (copy)
    local activeJoinNonce

    if not p135.editorOpen or p135.joinInFlight then
        return nil
    else
        activeJoinNonce = p135.activeJoinNonce

        if activeJoinNonce == nil then
            activeJoinNonce = HttpService:GenerateGUID(false)
        end
    end

    p135.activeJoinNonce = activeJoinNonce
    p135.joinInFlight = true
    p135.status = "starting"
    p135:publishSessionState()
    p135.joinRequestId += 1

    local joinRequestId = p135.joinRequestId
    local t33 = {}

    for v153, v154 in p135:captureLocalDocuments() do
        if p135:hasCapturedLocalIntent(v154) and not (#t33 >= 32) then
            table.insert(t33, {
                scriptId = v153,
                generation = v154.generation,
                draftRevision = v154.serverRevision
            })
        end
    end

    task.spawn(function() -- line: 2080
        -- upvalues: p135 (copy), activeJoinNonce (ref), joinRequestId (copy), t33 (copy), KnitClient (copy)
        local function v155() -- line: 2081
            -- upvalues: p135 (copy), activeJoinNonce (ref), t33 (copy)
            local v156 = p135.joinRemote:CallServer({
                joinNonce = activeJoinNonce,
                documents = t33
            })

            if v156 == nil then
                error("No response to the script collaboration join")
            end

            return v156
        end

        local ok, result = pcall(v155)

        p135.joinInFlight = false

        if p135.editorOpen and joinRequestId == p135.joinRequestId and activeJoinNonce == p135.activeJoinNonce then
            if ok and result.status == "starting" and result.retryAfterSeconds ~= nil then
                p135.joinFailureCount = 0
                p135.status = "starting"
                p135:publishSessionState()

                local joinRequestId = p135.joinRequestId

                task.delay(math.max(0.5, result.retryAfterSeconds), function() -- line: 2124
                    -- upvalues: joinRequestId (copy), p135 (copy), activeJoinNonce (ref)
                    if p135.editorOpen and joinRequestId == p135.joinRequestId and activeJoinNonce == p135.activeJoinNonce then
                        p135:rejoin()
                    end
                end)

                return nil
            end

            local v157 = if ok then result.status == "disabled" else nil

            if not ok or not v157 then
                if ok and (result.status == "starting" or result.connectionId ~= nil) then
                    p135.joinFailureCount = 0
                    p135:applySnapshot(result)
                    p135:replayBufferedJoinUpdates()

                    return nil
                end

                p135.joinFailureCount += 1
                warn(if ok then "[ScriptCollaboration] The shared editor did not accept the join request." else "[ScriptCollaboration] Could not join the shared editor: " .. tostring(result))

                if p135.joinFailureCount >= 3 then
                    table.clear(p135.bufferedJoinUpdates)
                    p135.missedUpdateDuringJoin = false
                    p135:preserveExplicitUnsyncedDrafts(true)
                    p135:sendLeaveForSession(activeJoinNonce, p135.connectionId)
                    p135.status = "disabled"
                    p135:suspendConnectionState()
                    p135:publishSessionState()

                    return nil
                end

                p135.status = "starting"
                p135:publishSessionState()

                local joinRequestId = p135.joinRequestId
                local v158 = 0.5 * 2 ^ (p135.joinFailureCount - 1)

                task.delay(v158, function() -- line: 2167
                    -- upvalues: joinRequestId (copy), p135 (copy)
                    if p135.editorOpen and joinRequestId == p135.joinRequestId then
                        p135:rejoin()
                    end
                end)

                return
            end

            table.clear(p135.bufferedJoinUpdates)
            p135.missedUpdateDuringJoin = false
            p135:preserveExplicitUnsyncedDrafts(true)
            p135.status = "disabled"
            p135:suspendConnectionState()
            p135:publishSessionState()

            local disabledReason = result.disabledReason

            task.defer(function() -- line: 2139
                -- upvalues: disabledReason (copy), KnitClient (copy)
                KnitClient.Controllers.ScriptEditorController:closeScriptEditor()
                KnitClient.Controllers.ScriptEditorController:notifyScriptAccessDenied(disabledReason)
            end)

            return nil
        end

        if not p135.editorOpen and activeJoinNonce == p135.activeJoinNonce and p135.leaveWhenFlushed and ok and result.status ~= "disabled" and result.connectionId ~= nil then
            p135:applySnapshot(result)
            p135:replayBufferedJoinUpdates()

            return nil
        end

        if activeJoinNonce ~= p135.activeJoinNonce then
            local connectionId = if ok and result.status ~= "disabled" then result.connectionId else nil

            p135:sendLeaveForSession(activeJoinNonce, connectionId)
        end

        if not p135.editorOpen then
            if activeJoinNonce == p135.activeJoinNonce then
                local connectionId = if ok then result.connectionId else nil

                p135:sendLeaveForSession(activeJoinNonce, connectionId)
            end

            if activeJoinNonce == p135.activeJoinNonce then
                p135:preserveExplicitUnsyncedDrafts(true)
                p135.status = "disabled"
                p135:clearConnectionState()
                p135:publishSessionState()
            end
        end

        table.clear(p135.bufferedJoinUpdates)
        p135.missedUpdateDuringJoin = false

        if p135.editorOpen then
            p135:rejoin()
        end

        return nil
    end)
end

function self.replayBufferedJoinUpdates(p136) -- line: 2174
    if p136.joinInFlight then
        return nil
    end

    local missedUpdateDuringJoin = p136.missedUpdateDuringJoin
    local t35 = {}
    local v159 = #t35
    local bufferedJoinUpdates = p136.bufferedJoinUpdates

    table.move(bufferedJoinUpdates, 1, #bufferedJoinUpdates, v159 + 1, t35)
    table.clear(p136.bufferedJoinUpdates)
    p136.missedUpdateDuringJoin = false

    if missedUpdateDuringJoin then
        p136:rejoin()

        return nil
    end

    for _, v160 in t35 do
        p136:handleUpdate(v160)
    end
end

KnitClient.CreateController(self.new())

return nil
