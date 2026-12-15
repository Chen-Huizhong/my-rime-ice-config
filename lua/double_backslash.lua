-- In Flypy, two consecutive backslashes produce one enumeration comma (、).
local function double_backslash(key, env)
    if key:release() or key:repr() ~= "backslash" then return 2 end

    local context = env.engine.context
    local input = context.input
    if context:get_option("ascii_mode") or context.caret_pos ~= #input or input:sub(-1) ~= "\\" then
        return 2
    end

    local segment = context.composition:back()
    if not segment or not segment:has_tag("latex") then return 2 end

    -- Commit any text before the prefix through Rime to preserve the selection.
    context:pop_input(1)
    if context:is_composing() then context:commit() end
    env.engine:commit_text("、")
    return 1
end

return double_backslash
