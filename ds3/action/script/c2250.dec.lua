function Event20000_onUpdate()
    if env(1116, 10651) == TRUE and (env(202) == DAMAGE_TYPE_DEATH or env(1000) <= 0) then
        Fire("W_Event20004")
        return
    end
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE then
        Fire("W_Idle")
        return
    end
end

function Event20001_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE then
        Fire("W_Idle")
        return
    end
end

function Event20002_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE then
        Fire("W_Idle")
        return
    end
end

function Event20003_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE then
        Fire("W_Idle")
        return
    end
end

function Event20004_onUpdate()
    if env("アニメ終了か", 1) == TRUE then
        Fire("W_Event30001")
        return
    end
end

function Event20005_onUpdate()
    if env(1116, 10651) == TRUE and (env(202) == DAMAGE_TYPE_DEATH or env(1000) <= 0) then
        Fire("W_Event20004")
        return
    end
    if env(1116, 10650) == TRUE and env(256) == TRUE then
        Fire("W_Event20000")
        return
    end
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE then
        Fire("W_Event30000")
        return
    end
end

function Event20006_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE then
        Fire("W_Idle")
        return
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
        Fire("W_Idle")
        return
    end
end

function Event20009_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE then
        Fire("W_Idle")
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
    if env("アニメ終了か", 1) == TRUE then
        Fire("W_Idle")
        return
    end
end

function Event20012_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE then
        Fire("W_Idle")
        return
    end
end

function Event20013_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE then
        Fire("W_Idle")
        return
    end
end

function Event20014_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE then
        Fire("W_Idle")
        return
    end
end

function Event20015_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
    if env("アニメ終了か", 1) == TRUE then
        Fire("W_Idle")
        return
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
    if env(1116, 10651) == TRUE and (env(202) == DAMAGE_TYPE_DEATH or env(1000) <= 0) then
        Fire("W_Event20004")
        return
    end
    if env(1116, 10650) == TRUE and env(256) == TRUE then
        Fire("W_Event20000")
        return
    end
    if env(1116, 10652) == TRUE then
        Fire("W_Event20001")
        return
    end
    if EventCommonFunction() == TRUE then
        return
    end
end

function Event30002_onUpdate()
    if EventCommonFunction() == TRUE then
        return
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
