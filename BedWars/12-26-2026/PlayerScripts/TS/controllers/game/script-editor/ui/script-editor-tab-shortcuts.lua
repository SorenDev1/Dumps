-- https://lua.expert

return {
    TAB_SHORTCUT_CHORD_TIMEOUT_SECONDS = 2,
    resolveScriptEditorTabShortcut = function(p1, p2, p3, p4) -- resolveScriptEditorTabShortcut | line: 3
        if p4 == nil or not (p3 <= p4) then
            if p1 == Enum.KeyCode.K and p2 then
                return {
                    handled = true,
                    chordExpiresAt = p3 + 2
                }
            end

            if p1 == Enum.KeyCode.F4 and p2 then
                return {
                    handled = true,
                    command = "close-active"
                }
            end

            if p1 ~= Enum.KeyCode.F2 or p2 then
                return {
                    handled = false
                }
            end

            return {
                handled = true,
                command = "rename-active"
            }
        end

        if p1 == Enum.KeyCode.W then
            return {
                handled = true,
                command = "close-all"
            }
        end

        if p1 == Enum.KeyCode.U then
            return {
                handled = true,
                command = "close-saved"
            }
        end

        if p1 ~= Enum.KeyCode.K or not p2 then
            return {
                handled = false
            }
        end

        return {
            handled = true,
            chordExpiresAt = p3 + 2
        }
    end
}
