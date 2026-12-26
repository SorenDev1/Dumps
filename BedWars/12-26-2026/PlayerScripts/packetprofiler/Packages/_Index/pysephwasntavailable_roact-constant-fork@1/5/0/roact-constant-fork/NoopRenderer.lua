-- https://lua.expert

return {
    isHostObject = function(p1) -- isHostObject | line: 8
        return p1 == nil
    end,
    mountHostNode = function(_, _) -- mountHostNode | line: 14
    end,
    unmountHostNode = function(_, _) -- unmountHostNode | line: 16
    end,
    updateHostNode = function(_, p7, _) -- updateHostNode | line: 18
        return p7
    end
}
