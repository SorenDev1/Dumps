-- https://lua.expert

return {
    sanitizeScriptEditorUiScale = function(p1) -- sanitizeScriptEditorUiScale | line: 2
        if p1 > 0 and p1 < 1e999 then
            return p1
        end

        return 1
    end,
    scaleScriptEditorText = function(p2, p3) -- scaleScriptEditorText | line: 5
        return (math.max(1, (math.round(p2 * (if not (p3 > 0 and p3 < 1e999) then 1 else p3)))))
    end,
    scaleScriptEditorUi = function(p4, p5) -- scaleScriptEditorUi | line: 8
        return (math.max(p4, (math.round(p4 * (if not (p5 > 0 and p5 < 1e999) then 1 else p5)))))
    end
}
