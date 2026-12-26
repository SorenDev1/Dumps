-- https://lua.expert

return {
    getScriptDisplayName = function(p1) -- getScriptDisplayName | line: 2
        if string.sub(string.lower(p1), -4) == ".lua" then
            return p1
        end

        return p1 .. ".lua"
    end
}
