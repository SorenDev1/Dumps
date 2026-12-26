-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local registerScriptLanguage = RuntimeLib.import(script, script.Parent.Parent.Parent, "controllers", "game", "script-editor", "lib").registerScriptLanguage
local ScriptEditorApp = RuntimeLib.import(script, script.Parent.Parent.Parent, "controllers", "game", "script-editor", "ui", "script-editor-app").ScriptEditorApp
local GameReducer = RuntimeLib.import(script, script.Parent.Parent, "rodux", "reducers", "games", "game-reducer").GameReducer
local ScriptEditorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-editor-util").ScriptEditorUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-editor-preferences")
local makeDefaultScriptEditorPreferences, mergeScriptEditorPreferences = v1.makeDefaultScriptEditorPreferences, v1.mergeScriptEditorPreferences
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-language-meta")
local DOCUMENTED_SCRIPT_GLOBALS, DOCUMENTED_SCRIPT_INSTANCE_MEMBERS, DOCUMENTED_SCRIPT_INSTANCE_SIGNATURES, DOCUMENTED_SCRIPT_LIBRARIES = v2.DOCUMENTED_SCRIPT_GLOBALS, v2.DOCUMENTED_SCRIPT_INSTANCE_MEMBERS, v2.DOCUMENTED_SCRIPT_INSTANCE_SIGNATURES, v2.DOCUMENTED_SCRIPT_LIBRARIES
local DOCUMENTED_SCRIPT_MEMBERS, DOCUMENTED_SCRIPT_SIGNATURES = v2.DOCUMENTED_SCRIPT_MEMBERS, v2.DOCUMENTED_SCRIPT_SIGNATURES
local ScriptConsoleLinetype = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "types", "script-console-line-type").ScriptConsoleLinetype
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "types", "script-diagnostic")
local ScriptDiagnosticCode, ScriptDiagnosticSeverity = v3.ScriptDiagnosticCode, v3.ScriptDiagnosticSeverity
local ScriptSyntaxError = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "types", "script-syntax-error").ScriptSyntaxError

registerScriptLanguage(DOCUMENTED_SCRIPT_GLOBALS, DOCUMENTED_SCRIPT_LIBRARIES, DOCUMENTED_SCRIPT_SIGNATURES, DOCUMENTED_SCRIPT_MEMBERS, DOCUMENTED_SCRIPT_INSTANCE_SIGNATURES, DOCUMENTED_SCRIPT_INSTANCE_MEMBERS)

local v4 = table.concat({ "local players = PlayerService.getPlayers()", "", "for _, player in players do", "    local entity = player:getEntity()", "    print(entity:getPosition())", "end" }, "\n")

local function v5() -- line: 29
    local t1 = {}
    local n1 = 1
    local v6 = false

    while true do
        if v6 then
            n1 += 1
        else
            v6 = true
        end

        if n1 <= 1000 then
            table.insert(t1, "local value" .. tostring(n1) .. " = " .. tostring(n1))
            continue
        end

        break
    end

    return table.concat(t1, "\n")
end

local t2 = {
    {
        data = {
            scriptId = 1,
            scriptName = "Example",
            editInProgress = false,
            knownSyntaxError = nil,
            loaded = true
        },
        source = v4
    },
    {
        source = "local broken =\nprint(broken)",
        data = {
            scriptId = 2,
            scriptName = "Diagnostics",
            editInProgress = false,
            loaded = true,
            knownSyntaxError = ScriptSyntaxError.INVALID_LUA_SYNTAX
        }
    },
    {
        data = {
            scriptId = 3,
            scriptName = "LargeDocument",
            editInProgress = false,
            knownSyntaxError = nil,
            loaded = true
        },
        source = v5()
    }
}

local function v8(p1, p2) -- line: 77
    return {
        id = p1,
        latestLine = p2[#p2 - 1 + 1],
        totalCount = #p2,
        occurrences = p2
    }
end

local t3 = {
    {
        text = "Script editor ready",
        time = 0.02,
        lineType = ScriptConsoleLinetype.LOG
    }
}
local t4 = {
    id = "ready",
    latestLine = t3[#t3 - 1 + 1],
    totalCount = #t3,
    occurrences = t3
}
local t5 = {
    {
        text = "Repeated output",
        time = 1,
        lineType = ScriptConsoleLinetype.LOG
    },
    {
        text = "Repeated output",
        time = 2,
        lineType = ScriptConsoleLinetype.LOG
    }
}
local t6 = {
    id = "repeated",
    latestLine = t5[#t5 - 1 + 1],
    totalCount = #t5,
    occurrences = t5
}
local t7 = {
    {
        text = "Example error output",
        time = 3,
        lineType = ScriptConsoleLinetype.ERROR
    }
}
local t8 = {
    id = "error",
    latestLine = t7[#t7 - 1 + 1],
    totalCount = #t7,
    occurrences = t7
}
local t9 = {
    {
        text = "Player {\n  displayName = \"Builderman\",\n  name = \"builderman\",\n  userId = 156,\n}",
        time = 4,
        lineType = ScriptConsoleLinetype.LOG
    }
}
local t10 = {
    t4,
    t6,
    t8,
    {
        id = "multiline",
        latestLine = t9[#t9 - 1 + 1],
        totalCount = #t9,
        occurrences = t9
    }
}

local function v9() -- line: 106
    -- upvalues: src3 (copy), GameReducer (copy), ScriptDiagnosticCode (copy), ScriptDiagnosticSeverity (copy), t2 (copy), t10 (copy)
    local t11 = {}
    local t12 = {}

    for _, v10 in t2 do
        t11[v10.data.scriptId] = v10.data
        t12[v10.data.scriptId] = v10.source
    end

    local v11 = src3.combineReducers({
        Game = GameReducer
    })
    local t13 = {}
    local t14 = {
        scripts = t11,
        scriptContents = t12,
        scriptDiagnostics = {
            [2] = {
                {
                    message = "Expected an expression after '='.",
                    startLine = 1,
                    startColumn = 15,
                    endLine = 1,
                    endColumn = 15,
                    scriptId = 2,
                    revision = 0,
                    severity = ScriptDiagnosticSeverity.ERROR,
                    code = ScriptDiagnosticCode.INVALID_LUA_SYNTAX
                }
            }
        },
        scriptDiagnosticRevisions = {
            [2] = 0
        },
        consoleGroups = t10
    }

    local function v12(p3, p4) -- line: 144
        return p3 + #p4.occurrences
    end

    local n2 = 0

    for i = 1, #t10 do
        local v14 = t10[i]
        local _ = i - 1

        n2 += #v14.occurrences
    end

    t14.consoleOccurrenceCount = n2
    t14.consoleOpen = false
    t14.syncOpen = false
    t14.infoOpen = false
    t14.openScript = 1
    t14.scriptUpdateId = 0
    t14.scriptAnalysisUpdateId = 0
    t14.scriptsRunning = false
    t14.scriptCollaborationStatus = "live"
    t14.scriptCollaborationConnectionId = "local-editor"
    t14.scriptCollaborationParticipants = {
        ["local-editor"] = {
            connectionId = "local-editor",
            userId = 1,
            name = "LocalEditor",
            displayName = "Local Editor",
            colorIndex = 0
        },
        ["remote-editor"] = {
            connectionId = "remote-editor",
            userId = 2,
            name = "RemoteEditor",
            displayName = "Remote Editor",
            colorIndex = 3
        }
    }
    t14.scriptCollaborationPresences = {
        ["remote-editor"] = {
            connectionId = "remote-editor",
            sequence = 1,
            scriptId = 1,
            documentGeneration = 1,
            baseRevision = 0,
            cursorOffset = 56,
            selectionStartOffset = 50,
            viewportAnchorOffset = 0
        }
    }
    t14.scriptCollaborationDocumentGenerations = {
        1, 1, 1
    }
    t14.scriptCollaborationRecoveryConflicts = {}
    t14.scriptCollaborationDeletedDrafts = {}
    t14.scriptCollaborationFollowConnectionId = nil
    t13.Game = t14

    return src3.Store.new(v11, t13)
end

local function v15(_, p6) -- line: 203
    -- upvalues: src (copy), StoreProvider (copy), ScriptEditorApp (copy), ScriptEditorUtil (copy), makeDefaultScriptEditorPreferences (copy), mergeScriptEditorPreferences (copy), t2 (copy), v9 (copy)
    local useValue = p6.useValue
    local v16 = useValue(v9())
    local v17 = useValue({})
    local v18 = useValue(makeDefaultScriptEditorPreferences())
    local v19 = useValue(#t2 + 1)

    local function v20(p7) -- line: 209
        -- upvalues: v16 (copy)
        return v16.value:dispatch(p7)
    end

    local function v21(p8, p9) -- line: 212
        -- upvalues: v16 (copy), ScriptEditorUtil (copy)
        local t15 = {}

        for v22, v23 in v16.value:getState().Game.scripts do
            if v22 ~= p9 then
                table.insert(t15, v23.scriptName)
            end
        end

        return ScriptEditorUtil:getUniqueScriptName(p8, t15)
    end

    local t16 = {
        syncToken = "LOCAL-STORY-TOKEN",
        getDocumentRevision = function(p10) -- getDocumentRevision | line: 223
            -- upvalues: v17 (copy)
            local v24 = v17.value[p10]

            if v24 == nil then
                v24 = 0
            end

            return v24
        end,
        nextDocumentRevision = function(p11) -- nextDocumentRevision | line: 232
            -- upvalues: v17 (copy)
            local v25 = v17.value[p11]

            if v25 == nil then
                v25 = 0
            end

            local v26 = v25 + 1

            v17.value[p11] = v26

            return v26
        end,
        updateScriptContents = function(p12, p13) -- updateScriptContents | line: 245
            -- upvalues: v20 (copy)
            return v20({
                type = "GameUpdateScript",
                updateFromServer = false,
                scriptUpdates = {
                    {
                        scriptId = p12,
                        scriptContents = p13
                    }
                }
            })
        end,
        setEditInProgress = function(p14, p15) -- setEditInProgress | line: 255
            -- upvalues: v20 (copy)
            return v20({
                type = "GameSetScriptEditInProgress",
                scriptId = p14,
                editInProgress = p15
            })
        end,
        requestValidation = function() -- requestValidation | line: 262
        end,
        editScriptContents = function(p16, p17) -- editScriptContents | line: 263
            -- upvalues: v16 (copy)
            local t17 = {
                type = "GameUpdateScript",
                updateFromServer = false,
                scriptUpdates = {
                    {
                        scriptId = p16,
                        scriptContents = p17
                    }
                }
            }

            v16.value:dispatch(t17)

            local t18 = {
                type = "GameSetScriptEditInProgress",
                editInProgress = false,
                scriptId = p16
            }

            v16.value:dispatch(t18)

            return true
        end,
        setScriptsRunning = function(p18) -- setScriptsRunning | line: 279
            -- upvalues: v16 (copy)
            local t19 = {
                type = "GameSetScriptsRunning",
                running = p18
            }

            v16.value:dispatch(t19)

            return true
        end,
        setConsoleOpen = function(p19) -- setConsoleOpen | line: 286
            -- upvalues: v20 (copy)
            return v20({
                type = "GameSetConsoleOpen",
                open = p19
            })
        end,
        clearConsole = function() -- clearConsole | line: 292
            -- upvalues: v20 (copy)
            return v20({
                type = "GameClearConsole"
            })
        end,
        executeConsoleCommand = function() -- executeConsoleCommand | line: 297
        end,
        consumeRunDiagnostic = function() -- consumeRunDiagnostic | line: 298
            return nil
        end,
        getScriptEditorPreferences = function() -- getScriptEditorPreferences | line: 301
            -- upvalues: v18 (copy)
            return v18.value
        end,
        updateScriptEditorPreferences = function(p20) -- updateScriptEditorPreferences | line: 304
            -- upvalues: v18 (copy), mergeScriptEditorPreferences (copy)
            v18.value = mergeScriptEditorPreferences(v18.value, p20)
        end,
        flushScriptEditorPreferences = function() -- flushScriptEditorPreferences | line: 307
        end,
        closeEditor = function() -- closeEditor | line: 308
        end,
        collaboration = {
            localTextChanged = function(p21, _, p23) -- localTextChanged | line: 310
                -- upvalues: v16 (copy)
                local t21 = {
                    type = "GameUpdateScript",
                    updateFromServer = false,
                    scriptUpdates = {
                        {
                            scriptId = p21,
                            scriptContents = p23
                        }
                    }
                }

                v16.value:dispatch(t21)

                local t22 = {
                    type = "GameSetScriptEditInProgress",
                    editInProgress = true,
                    scriptId = p21
                }

                v16.value:dispatch(t22)

                return {
                    text = p23
                }
            end,
            getPendingTextTransition = function() -- getPendingTextTransition | line: 328
                return nil
            end,
            acknowledgeRenderedText = function() -- acknowledgeRenderedText | line: 331
            end,
            discardRecoveryConflict = function() -- discardRecoveryConflict | line: 332
            end,
            updatePresence = function() -- updatePresence | line: 333
            end,
            follow = function(p24) -- follow | line: 334
                -- upvalues: v16 (copy)
                local t23 = {
                    type = "GameSetScriptCollaborationState"
                }
                local t24 = {}

                for v27, v28 in v16.value:getState().Game do
                    t24[v27] = v28
                end

                t24.scriptCollaborationFollowConnectionId = p24
                t23.data = t24
                v16.value:dispatch(t23)
            end,
            stopFollowing = function() -- stopFollowing | line: 348
                -- upvalues: v16 (copy)
                if v16.value:getState().Game.scriptCollaborationFollowConnectionId == nil then
                    return false
                end

                local t25 = {
                    type = "GameSetScriptCollaborationState"
                }
                local t26 = {}

                for v29, v30 in v16.value:getState().Game do
                    t26[v29] = v30
                end

                t26.scriptCollaborationFollowConnectionId = nil
                t25.data = t26
                v16.value:dispatch(t25)

                return true
            end
        },
        openScript = function(p25) -- openScript | line: 367
            -- upvalues: v20 (copy)
            return v20({
                type = "GameSetOpenScript",
                scriptId = p25
            })
        end,
        setScriptLoaded = function(p26, p27) -- setScriptLoaded | line: 373
            -- upvalues: v20 (copy)
            return v20({
                type = "GameSetScriptLoaded",
                scriptId = p26,
                loaded = p27
            })
        end,
        createScript = function(p28) -- createScript | line: 380
            -- upvalues: v16 (copy), v19 (copy), v21 (copy)
            local v31 = v21(p28)

            if v31 == "" then
                return nil
            end

            local value = v19.value

            v19.value += 1

            local t27 = {
                type = "GameUpdateScript",
                updateFromServer = false,
                scriptUpdates = {
                    {
                        scriptContents = "",
                        scriptId = value,
                        scriptName = v31
                    }
                }
            }

            v16.value:dispatch(t27)

            local t28 = {
                type = "GameSetOpenScript",
                scriptId = value
            }

            v16.value:dispatch(t28)
        end,
        renameScript = function(p29, p30) -- renameScript | line: 402
            -- upvalues: v16 (copy), v21 (copy)
            local v32 = v21(p30, p29)

            if v32 == "" then
                return nil
            end

            local t29 = {
                type = "GameUpdateScript",
                updateFromServer = false,
                scriptUpdates = {
                    {
                        scriptId = p29,
                        scriptName = v32
                    }
                }
            }

            v16.value:dispatch(t29)
        end,
        deleteScript = function(p31) -- deleteScript | line: 416
            -- upvalues: v20 (copy)
            return v20({
                type = "GameDeleteScript",
                scriptId = p31
            })
        end,
        openInfo = function() -- openInfo | line: 422
            -- upvalues: v20 (copy)
            return v20({
                type = "GameSetScriptInfoOpen",
                open = true
            })
        end,
        openSync = function() -- openSync | line: 428
            -- upvalues: v20 (copy)
            return v20({
                type = "GameSetScriptSyncOpen",
                open = true
            })
        end,
        getScriptNameColor = function(p32) -- getScriptNameColor | line: 434
            if p32.editInProgress then
                return (Color3.fromRGB(209, 152, 33))
            end

            return (Color3.fromRGB(235, 235, 235))
        end
    }

    return src.createElement(StoreProvider, {
        store = v16.value
    }, {
        src.createElement(ScriptEditorApp, {
            AppId = "ScriptEditorStory",
            runtime = t16
        })
    })
end

local v33 = src2.new(src)(v15)

return function(p33) -- line: 449
    -- upvalues: src (copy), v33 (copy)
    local v34 = src.mount(src.createElement(v33), p33)

    return function() -- line: 451
        -- upvalues: v34 (copy), src (copy)
        return src.unmount(v34)
    end
end
