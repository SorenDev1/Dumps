-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.ERROR = "error"
t1.error = "ERROR"
self.WARNING = "warning"
t1.warning = "WARNING"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.SCRIPT_TOO_LONG = "script-too-long"
t4["script-too-long"] = "SCRIPT_TOO_LONG"
self2.INVALID_LUA_SYNTAX = "invalid-lua-syntax"
t4["invalid-lua-syntax"] = "INVALID_LUA_SYNTAX"
self2.NON_YIELDING_LOOP = "non-yielding-loop"
t4["non-yielding-loop"] = "NON_YIELDING_LOOP"
self2.UNKNOWN_GLOBAL = "unknown-global"
t4["unknown-global"] = "UNKNOWN_GLOBAL"
self2.UNKNOWN_MEMBER = "unknown-member"
t4["unknown-member"] = "UNKNOWN_MEMBER"
self2.UNUSED_LOCAL = "unused-local"
t4["unused-local"] = "UNUSED_LOCAL"
self2.UNUSED_PARAMETER = "unused-parameter"
t4["unused-parameter"] = "UNUSED_PARAMETER"
self2.DUPLICATE_LOCAL = "duplicate-local"
t4["duplicate-local"] = "DUPLICATE_LOCAL"
self2.DUPLICATE_GLOBAL = "duplicate-global"
t4["duplicate-global"] = "DUPLICATE_GLOBAL"
self2.SHADOWED_LOCAL = "shadowed-local"
t4["shadowed-local"] = "SHADOWED_LOCAL"
self2.UNREACHABLE_CODE = "unreachable-code"
t4["unreachable-code"] = "UNREACHABLE_CODE"
self2.ARGUMENT_COUNT_MISMATCH = "argument-count-mismatch"
t4["argument-count-mismatch"] = "ARGUMENT_COUNT_MISMATCH"
self2.ARGUMENT_TYPE_MISMATCH = "argument-type-mismatch"
t4["argument-type-mismatch"] = "ARGUMENT_TYPE_MISMATCH"
self2.OPERATOR_TYPE_MISMATCH = "operator-type-mismatch"
t4["operator-type-mismatch"] = "OPERATOR_TYPE_MISMATCH"
self2.DEPRECATED_SYMBOL = "deprecated-symbol"
t4["deprecated-symbol"] = "DEPRECATED_SYMBOL"
self2.IGNORED_RETURN_VALUE = "ignored-return-value"
t4["ignored-return-value"] = "IGNORED_RETURN_VALUE"
self2.INACCESSIBLE_MEMBER = "inaccessible-member"
t4["inaccessible-member"] = "INACCESSIBLE_MEMBER"

return {
    ScriptDiagnosticSeverity = self,
    ScriptDiagnosticCode = self2
}
