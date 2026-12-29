AfterImageLUA = {
    version = 4,
    luaspace = {}
}

function AfterImageLUA.CSNE(body)
    local chunk, err = load(body, "=tempCSNEChunk", "t")
    assert(chunk, "PROGRESS DETECTED!! FUCK YOU. Err: " .. tostring(err))
    return chunk()
end

function AfterImageLUA.GenChunk(ChBody, ChName, ChArgs)
    ChArgs = ChArgs or ""

    local src = string.format(
        'return function(%s)\n%s\nend',
        ChArgs, ChBody
    )

    local chunk, err = load(src, "=" .. ChName, "t")
    if not chunk then
        return nil, err
    end

    local fn = chunk()
    AfterImageLUA.luaspace[ChName] = fn
    return fn
end

function AfterImageLUA.CS(body)
    local chunk, err = load(body, "=tempCSChunk", "t")
    assert(chunk, "PROGRESS DETECTED!! FUCK YOU. Err: " .. tostring(err))
    return chunk
end

function AfterImageLUA.COMPOSITE(C1, C2)
    local old1 = AfterImageLUA.luaspace[C1]
    local old2 = AfterImageLUA.luaspace[C2]
    if not old1 or not old2 then
        return nil, "missing chunk(s): " .. tostring(C1) .. ", " .. tostring(C2)
    end

    local temp = function(...)
        old1(...)
        return old2(...)
    end

    AfterImageLUA.luaspace[C1] = temp
    return temp
end

function AfterImageLUA.ISREAL(elementou)
    return AfterImageLUA.luaspace[elementou] ~= nil
end

Lua = AfterImageLUA
