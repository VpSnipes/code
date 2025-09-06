function Event20000_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE or env(2000) == TRUE then
        if env(1116, 5404) == TRUE then
            local random = env(1003, 1, 100)
            if env(1116, 11010) == TRUE then
                Fire("W_Event20009")
                return
            elseif env(1116, 11011) == TRUE then
                Fire("W_Event20008")
                return
            elseif env(1116, 11006) == TRUE then
                Fire("W_Event20015")
                return
            elseif env(1116, 11003) == TRUE then
                if random > 98 then
                    Fire("W_Event20004")
                    return
                elseif random > 96 then
                    Fire("W_Event20005")
                    return
                elseif random > 20 then
                    if env(1116, 11000) == TRUE then
                        Fire("W_Event30002")
                        return
                    else
                        Fire("W_Event20001")
                        return
                    end
                else
                    Fire("W_Event30002")
                    return
                end
            elseif env(1116, 11005) == TRUE then
                if random > 98 then
                    Fire("W_Event20004")
                    return
                elseif random > 96 then
                    Fire("W_Event20005")
                    return
                elseif random > 20 then
                    Fire("W_Event20002")
                    return
                else
                    Fire("W_Event30002")
                    return
                end
            elseif random > 95 then
                Fire("W_Event20004")
                return
            elseif random > 90 then
                Fire("W_Event20005")
                return
            elseif random > 70 then
                Fire("W_Event20000")
                return
            else
                Fire("W_Event30002")
                return
            end
        elseif env(1116, 5405) == TRUE then
            local random = env(1003, 1, 100)
            if env(1116, 11021) == TRUE then
                Fire("W_Event20002")
                return
            elseif env(1116, 11022) == TRUE then
                Fire("W_Event20003")
                return
            elseif random > 95 then
                Fire("W_Event20000")
                return
            elseif random > 90 then
                Fire("W_Event20001")
                return
            else
                Fire("W_Event30000")
                return
            end
        elseif env(1116, 5406) == TRUE then
            local random = env(1003, 1, 100)
            if env(1116, 11031) == TRUE then
                Fire("W_Event20002")
                return
            elseif random > 95 then
                Fire("W_Event20000")
                return
            elseif random > 90 then
                Fire("W_Event20001")
                return
            else
                Fire("W_Event30000")
                return
            end
        else
            Fire("W_Idle")
            return
        end
    end
end

function Event20001_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE or env(2000) == TRUE then
        if env(1116, 5404) == TRUE then
            local random = env(1003, 1, 100)
            if env(1116, 11010) == TRUE then
                Fire("W_Event20009")
                return
            elseif env(1116, 11011) == TRUE then
                Fire("W_Event20008")
                return
            elseif env(1116, 11006) == TRUE then
                Fire("W_Event20015")
                return
            elseif env(1116, 11003) == TRUE then
                if random > 65 then
                    Fire("W_Event20000")
                    return
                else
                    Fire("W_Event30002")
                    return
                end
            elseif env(1116, 11005) == TRUE then
                if random > 65 then
                    Fire("W_Event20000")
                    return
                else
                    Fire("W_Event30002")
                    return
                end
            elseif random > 60 then
                Fire("W_Event20000")
                return
            elseif random > 55 then
                Fire("W_Event20004")
                return
            elseif random > 50 then
                Fire("W_Event20005")
                return
            else
                Fire("W_Event30002")
                return
            end
        elseif env(1116, 5405) == TRUE then
            local random = env(1003, 1, 100)
            if env(1116, 11021) == TRUE then
                Fire("W_Event20002")
                return
            elseif env(1116, 11022) == TRUE then
                Fire("W_Event20003")
                return
            elseif random > 95 then
                Fire("W_Event20000")
                return
            elseif random > 90 then
                Fire("W_Event20001")
                return
            else
                Fire("W_Event30000")
                return
            end
        elseif env(1116, 5406) == TRUE then
            local random = env(1003, 1, 100)
            if env(1116, 11031) == TRUE then
                Fire("W_Event20002")
                return
            elseif random > 95 then
                Fire("W_Event20000")
                return
            elseif random > 90 then
                Fire("W_Event20001")
                return
            else
                Fire("W_Event30000")
                return
            end
        else
            Fire("W_Idle")
            return
        end
    end
end

function Event20002_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE or env(2000) == TRUE then
        if env(1116, 5404) == TRUE then
            local random = env(1003, 1, 100)
            if env(1116, 11010) == TRUE then
                Fire("W_Event20009")
                return
            elseif env(1116, 11011) == TRUE then
                Fire("W_Event20008")
                return
            elseif env(1116, 11006) == TRUE then
                Fire("W_Event20015")
                return
            elseif env(1116, 11003) == TRUE then
                if random > 65 then
                    Fire("W_Event20000")
                    return
                else
                    Fire("W_Event30002")
                    return
                end
            elseif env(1116, 11005) == TRUE then
                if random > 65 then
                    Fire("W_Event20000")
                    return
                else
                    Fire("W_Event30002")
                    return
                end
            elseif random > 60 then
                Fire("W_Event20000")
                return
            elseif random > 55 then
                Fire("W_Event20004")
                return
            elseif random > 50 then
                Fire("W_Event20005")
                return
            else
                Fire("W_Event30002")
                return
            end
        elseif env(1116, 5405) == TRUE then
            local random = env(1003, 1, 100)
            if env(1116, 11021) == TRUE then
                Fire("W_Event20002")
                return
            elseif env(1116, 11022) == TRUE then
                Fire("W_Event20003")
                return
            elseif random > 95 then
                Fire("W_Event20000")
                return
            elseif random > 90 then
                Fire("W_Event20001")
                return
            else
                Fire("W_Event30000")
                return
            end
        elseif env(1116, 5406) == TRUE then
            local random = env(1003, 1, 100)
            if env(1116, 11031) == TRUE then
                Fire("W_Event20002")
                return
            elseif random > 95 then
                Fire("W_Event20000")
                return
            elseif random > 90 then
                Fire("W_Event20001")
                return
            else
                Fire("W_Event30000")
                return
            end
        else
            Fire("W_Idle")
            return
        end
    end
end

function Event20003_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE or env(2000) == TRUE then
        if env(1116, 5404) == TRUE then
            Fire("W_Event30002")
            return
        elseif env(1116, 5405) == TRUE then
            local random = env(1003, 1, 100)
            if env(1116, 11021) == TRUE then
                Fire("W_Event20002")
                return
            elseif env(1116, 11022) == TRUE then
                Fire("W_Event20003")
                return
            elseif random > 95 then
                Fire("W_Event20000")
                return
            elseif random > 90 then
                Fire("W_Event20001")
                return
            else
                Fire("W_Event30000")
                return
            end
        elseif env(1116, 5406) == TRUE then
            Fire("W_Event30000")
            return
        else
            Fire("W_Idle")
            return
        end
    end
end

function Event20004_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE or env(2000) == TRUE then
        if env(1116, 5404) == TRUE then
            local random = env(1003, 1, 100)
            if env(1116, 11010) == TRUE then
                Fire("W_Event20009")
                return
            elseif env(1116, 11011) == TRUE then
                Fire("W_Event20008")
                return
            elseif env(1116, 11006) == TRUE then
                Fire("W_Event20015")
                return
            elseif env(1116, 11003) == TRUE then
                if random > 95 then
                    Fire("W_Event20000")
                    return
                elseif random > 94 then
                    Fire("W_Event20005")
                    return
                elseif random > 15 then
                    if env(1116, 11000) == TRUE then
                        Fire("W_Event30002")
                        return
                    else
                        Fire("W_Event20001")
                        return
                    end
                else
                    Fire("W_Event30002")
                    return
                end
            elseif env(1116, 11005) == TRUE then
                if random > 95 then
                    Fire("W_Event20000")
                    return
                elseif random > 94 then
                    Fire("W_Event20005")
                    return
                elseif random > 15 then
                    Fire("W_Event20002")
                    return
                else
                    Fire("W_Event30002")
                    return
                end
            elseif random > 65 then
                Fire("W_Event20000")
                return
            elseif random > 60 then
                Fire("W_Event20005")
                return
            else
                Fire("W_Event30002")
                return
            end
        elseif env(1116, 5406) == TRUE then
            Fire("W_Event20003")
            return
        else
            Fire("W_Idle")
            return
        end
    end
end

function Event20005_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE or env(2000) == TRUE then
        if env(1116, 5404) == TRUE then
            local random = env(1003, 1, 100)
            if env(1116, 11010) == TRUE then
                Fire("W_Event20009")
                return
            elseif env(1116, 11011) == TRUE then
                Fire("W_Event20008")
                return
            elseif env(1116, 11006) == TRUE then
                Fire("W_Event20015")
                return
            elseif env(1116, 11003) == TRUE then
                if random > 95 then
                    Fire("W_Event20000")
                    return
                elseif random > 94 then
                    Fire("W_Event20004")
                    return
                elseif random > 15 then
                    if env(1116, 11000) == TRUE then
                        Fire("W_Event30002")
                        return
                    else
                        Fire("W_Event20001")
                        return
                    end
                else
                    Fire("W_Event30002")
                    return
                end
            elseif env(1116, 11005) == TRUE then
                if random > 95 then
                    Fire("W_Event20000")
                    return
                elseif random > 94 then
                    Fire("W_Event20004")
                    return
                elseif random > 15 then
                    Fire("W_Event20002")
                    return
                else
                    Fire("W_Event30002")
                    return
                end
            elseif random > 65 then
                Fire("W_Event20000")
                return
            elseif random > 60 then
                Fire("W_Event20004")
                return
            else
                Fire("W_Event30002")
                return
            end
        elseif env(1116, 5405) == TRUE then
            Fire("W_Event30002")
            return
        elseif env(1116, 5406) == TRUE then
            Fire("W_Event30002")
            return
        else
            Fire("W_Idle")
            return
        end
    end
end

function Event20006_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE or env(2000) == TRUE then
        if env(1116, 5405) == TRUE then
            Fire("W_Event20002")
            return
        else
            Fire("W_Idle")
            return
        end
    end
end

function Event20007_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE then
        Fire("W_Idle")
        return
    end
end

function Event20008_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE then
        Fire("W_Event30002")
        return
    end
end

function Event20009_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE then
        Fire("W_Event30002")
        return
    end
end

function Event20010_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE then
        Fire("W_Idle")
        return
    end
end

function Event20011_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE or env(2000) == TRUE then
        if env(1116, 5404) == TRUE then
            Fire("W_Event20012")
            return
        else
            Fire("W_Idle")
            return
        end
    end
end

function Event20012_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE or env(2000) == TRUE then
        if env(1116, 5404) == TRUE then
            Fire("W_Event30002")
            return
        else
            Fire("W_Idle")
            return
        end
    end
end

function Event20013_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE or env(2000) == TRUE then
        if env(1116, 5404) == TRUE then
            Fire("W_Event20014")
            return
        else
            Fire("W_Idle")
            return
        end
    end
end

function Event20014_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE or env(2000) == TRUE then
        if env(1116, 5404) == TRUE then
            Fire("W_Event30002")
            return
        else
            Fire("W_Idle")
            return
        end
    end
end

function Event20015_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE or env(2000) == TRUE then
        if env(1116, 5404) == TRUE then
            Fire("W_Event30002")
            return
        else
            Fire("W_Idle")
            return
        end
    end
end

function Event20016_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE then
        Fire("W_Idle")
        return
    end
end

function Event20017_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE then
        Fire("W_Idle")
        return
    end
end

function Event20018_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE then
        Fire("W_Idle")
        return
    end
end

function Event20019_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE then
        Fire("W_Idle")
        return
    end
end

function Event30000_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env(1116, 11020) == TRUE then
        if env(1116, 5405) == TRUE then
            local random = env(1003, 1, 100)
            if env(1116, 11021) == TRUE then
                Fire("W_Event20002")
                return
            elseif env(1116, 11022) == TRUE then
                Fire("W_Event20003")
                return
            elseif random > 90 then
                Fire("W_Event20000")
                return
            elseif random > 80 then
                Fire("W_Event20001")
                return
            else
                Fire("W_Event30000")
                return
            end
        else
            Fire("W_Idle")
            return
        end
    end
    if env(1116, 11030) == TRUE then
        if env(1116, 5406) == TRUE then
            local random = env(1003, 1, 100)
            if env(1116, 11031) == TRUE then
                Fire("W_Event20002")
                return
            elseif random > 90 then
                Fire("W_Event20000")
                return
            elseif random > 80 then
                Fire("W_Event20001")
                return
            else
                Fire("W_Event30000")
                return
            end
        else
            Fire("W_Idle")
            return
        end
    end
end

function Event30001_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
end

function Event30002_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env(1116, 11002) == TRUE then
        if env(1116, 5404) == TRUE then
            local random = env(1003, 1, 100)
            if env(1116, 11010) == TRUE then
                Fire("W_Event20009")
                return
            elseif env(1116, 11011) == TRUE then
                Fire("W_Event20008")
                return
            elseif env(1116, 11006) == TRUE then
                Fire("W_Event20015")
                return
            elseif env(1116, 11003) == TRUE then
                if random > 85 then
                    Fire("W_Event20000")
                    return
                elseif random > 84 then
                    Fire("W_Event20004")
                    return
                elseif random > 83 then
                    Fire("W_Event20005")
                    return
                elseif random > 10 then
                    if env(1116, 11000) == TRUE then
                        Fire("W_Event30002")
                        return
                    else
                        Fire("W_Event20001")
                        return
                    end
                else
                    Fire("W_Event30002")
                    return
                end
            elseif env(1116, 11005) == TRUE then
                if random > 85 then
                    Fire("W_Event20000")
                    return
                elseif random > 84 then
                    Fire("W_Event20004")
                    return
                elseif random > 83 then
                    Fire("W_Event20005")
                    return
                elseif random > 10 then
                    Fire("W_Event20002")
                    return
                else
                    Fire("W_Event30002")
                    return
                end
            elseif random > 70 then
                Fire("W_Event20000")
                return
            elseif random > 65 then
                Fire("W_Event20004")
                return
            elseif random > 60 then
                Fire("W_Event20005")
                return
            else
                Fire("W_Event30002")
                return
            end
        else
            Fire("W_Idle")
            return
        end
    end
end

function Event30003_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
end

function Event30004_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
end

function Event30005_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
end

global = {}

function dummy()
end

global.__index = function (table, element)
    return dummy
end

setmetatable(_G, global)
