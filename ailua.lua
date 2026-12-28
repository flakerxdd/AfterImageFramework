AfterImageLUA = {
    version = 3
}

function AfterImageLUA.CSNE(body)
    local chunk, err = load(body, "=tempCSNEChunk", "t")
    assert(chunk, "PROGRESS DETECTED!! FUCK YOU. Err: " .. tostring(err))
    return chunk()
end

function AfterImageLUA.GenChunk(ChBody, ChName, ChArgs) -- fcking reminder. this thing made for callbacks!!
    ChArgs = ChArgs or ""

    local src = string.format(
        '_G[%q] = function(%s)\n%s\nend',
        ChName, ChArgs, ChBody
    )

    local chunk, err = load(src, "=" .. ChName, "t")
    if not chunk then
        return nil, err
    end

    chunk()
    return _G[ChName]
end

function AfterImageLUA.CS(body) -- Oh my copied functionzz
    local chunk, err = load(body, "=tempCSNEChunk", "t")
    assert(chunk, "PROGRESS DETECTED!! FUCK YOU. Err: " .. tostring(err))
    return chunk
end

function AfterImageLUA.COMPOSITE(C1, C2)
    local old1 = _G[C1]
    local old2 = _G[C2]
    if not old1 or not old2 then
        return nil, "missing chunk(s): " .. tostring(C1) .. ", " .. tostring(C2)
    end

    local temp = function(...)
        old1(...)
        old2(...)
    end

    _G[C1] = temp
    return temp
end

function AfterImageLUA.ISREAL(elementou)
    return _G[elementou] ~= nil
end

Lua = AfterImageLUA