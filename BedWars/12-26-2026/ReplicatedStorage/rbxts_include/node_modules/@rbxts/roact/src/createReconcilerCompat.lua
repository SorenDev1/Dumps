-- https://lua.expert

local Logging = require(script.Parent.Logging)

local function createReconcilerCompat(p1) -- line: 23
    -- upvalues: Logging (copy)
    return {
        reify = function(...) -- reify | line: 26
            -- upvalues: p1 (copy), Logging (copy)
            Logging.warnOnce("Roact.reify has been renamed to Roact.mount and will be removed in a future release.\nCheck the call to Roact.reify at:\n")

            return p1.mountVirtualTree(...)
        end,
        teardown = function(...) -- teardown | line: 32
            -- upvalues: p1 (copy), Logging (copy)
            Logging.warnOnce("Roact.teardown has been renamed to Roact.unmount and will be removed in a future release.\nCheck the call to Roact.teardown at:\n")

            return p1.unmountVirtualTree(...)
        end,
        reconcile = function(...) -- reconcile | line: 38
            -- upvalues: p1 (copy), Logging (copy)
            Logging.warnOnce("Roact.reconcile has been renamed to Roact.update and will be removed in a future release.\nCheck the call to Roact.reconcile at:\n")

            return p1.updateVirtualTree(...)
        end
    }
end

return createReconcilerCompat
