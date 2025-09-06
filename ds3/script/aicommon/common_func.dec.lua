function _COMMON_GetEzStateAnimId(arg0, arg1)
    for ret = {}, 30, 1 - 1 do
        ret[f1_local1] = arg0:GetEzStateAnimId(arg1, f1_local1 - 1)
    end
    return ret

end

function _COMMON_GetMinDist(arg0, arg1)
    for ret = {}, 30, 1 - 1 do
        ret[f2_local1] = arg0:GetMinDist(arg1, f2_local1 - 1)
    end
    return ret

end

function _COMMON_GetMaxDist(arg0, arg1)
    for ret = {}, 29, 0 - 1 do
        ret[f3_local1] = arg0:GetMaxDist(arg1, f3_local1 - 1)
    end
    return ret

end

function _COMMON_GetAtkDistType(arg0, arg1)
    for ret = {}, 30, 1 - 1 do
        ret[f4_local1] = arg0:GetAtkDistType(arg1, f4_local1 - 1)
        if ret[f4_local1] == 0 then
            ret[f4_local1] = DIST_Near
        elseif ret[f4_local1] == 1 then
            ret[f4_local1] = DIST_Middle
        elseif ret[f4_local1] == 2 then
            ret[f4_local1] = DIST_Far
        elseif ret[f4_local1] == 3 then
            ret[f4_local1] = DIST_Out
        elseif ret[f4_local1] == 4 then
            ret[f4_local1] = DIST_None
        end
    end
    return ret

end

function _COMMON_GetOddsParam(arg0, arg1)
    ret = {}
    for i = arg0:GetOddsParamIdOffset(100), 99, 0 - 1 do
        ret[f5_local2] = arg0:GetOddsParam(i + arg1, f5_local2)
    end
    return ret

end

function _COMMON_MulOddsXWeight(arg0, arg1)
    local f6_local0 = true
    if table.getn(arg1) == 0 then
        f6_local0 = false
    end
    for i = 0, 99, 0 - 1 do
        if f6_local0 == false then
            arg1[f6_local3] = 1
        end
        arg0[f6_local3] = arg0[f6_local3] * arg1[f6_local3]
        if arg0[f6_local3] < 0 then
            arg0[f6_local3] = 0
        end
        arg0[f6_local3] = arg0[f6_local3] + i
        local i = arg0[f6_local3]
        if REG5 < arg0[f6_local3] then
        end
    end
    return REG5

end

function _COMMON_MulWeightParam(arg0, arg1, arg2)
    local f7_local0 = false
    if table.getn(arg1) == 0 then
        f7_local0 = true
    end
    for i = arg0:GetOddsParamIdOffset(100), 99, 0 - 1 do
        if f7_local0 then
            arg1[f7_local3] = 1
        end
        arg1[f7_local3] = arg1[f7_local3] * arg0:GetOddsParam(i + arg2, f7_local3)
    end

end

function _COMMON_SetEnemyActRate(_, arg1, _, arg3)
    arg1:SetStringIndexedNumber("ActRate01", arg3)
    arg1:SetStringIndexedNumber("ActRate02", arg3)
    arg1:SetStringIndexedNumber("ActRate03", arg3)
    arg1:SetStringIndexedNumber("ActRate04", arg3)
    arg1:SetStringIndexedNumber("ActRate05", arg3)
    arg1:SetStringIndexedNumber("ActRate06", arg3)
    arg1:SetStringIndexedNumber("ActRate07", arg3)
    arg1:SetStringIndexedNumber("ActRate08", arg3)
    arg1:SetStringIndexedNumber("ActRate09", arg3)
    arg1:SetStringIndexedNumber("ActRate10", arg3)
    arg1:SetStringIndexedNumber("ActRate11", arg3)
    arg1:SetStringIndexedNumber("ActRate12", arg3)
    arg1:SetStringIndexedNumber("ActRate13", arg3)
    arg1:SetStringIndexedNumber("ActRate14", arg3)
    arg1:SetStringIndexedNumber("ActRate15", arg3)
    arg1:SetStringIndexedNumber("ActRate16", arg3)
    arg1:SetStringIndexedNumber("ActRate17", arg3)
    arg1:SetStringIndexedNumber("ActRate18", arg3)
    arg1:SetStringIndexedNumber("ActRate19", arg3)
    arg1:SetStringIndexedNumber("ActRate20", arg3)
end

function _COMMON_InitEnemyAct(arg0, arg1, arg2)
    for _COMMON_SetEnemyActRate(arg0, arg1, arg2, 1), 15, 1 - 1 do
        arg1:StartIdTimer(f9_local1 + 10000000)
    end
    for , 7008, 7000 - 1 do
        arg1:StartIdTimer(f9_local1 + 7100000)
    end


end

function _COMMON_SelectEnemyAct(arg0, actor, arg2, arg3, arg4, arg5)
    local f10_local0 = 30
    local f10_local1 = {}
    local f10_local2 = 0
    local f10_local3 = 0
    local f10_local4 = {f10_local5, f10_local6, target, distance, f10_local7, f10_local8, f10_local9, max, f10_local10, random, f10_local11, f10_local12, f10_local13, f10_local14, f10_local15, f10_local16, f10_local17, f10_local18, f10_local19, f10_local20, f10_local21, f10_local22, f10_local23, f10_local24, f10_local25, f10_local26, f10_local27, f10_local28, f10_local29, f10_local30}
    local f10_local5 = arg0.Act01
    local f10_local6 = arg0.Act02
    local target = arg0.Act03
    local distance = arg0.Act04
    local f10_local7 = arg0.Act05
    local f10_local8 = arg0.Act06
    local f10_local9 = arg0.Act07
    local max = arg0.Act08
    local f10_local10 = arg0.Act09
    local random = arg0.Act10
    local f10_local11 = arg0.Act11
    local f10_local12 = arg0.Act12
    local f10_local13 = arg0.Act13
    local f10_local14 = arg0.Act14
    local f10_local15 = arg0.Act15
    local f10_local16 = arg0.Act16
    local f10_local17 = arg0.Act17
    local f10_local18 = arg0.Act18
    local f10_local19 = arg0.Act19
    local f10_local20 = arg0.Act20
    local f10_local21 = arg0.Act21
    local f10_local22 = arg0.Act22
    local f10_local23 = arg0.Act23
    local f10_local24 = arg0.Act24
    local f10_local25 = arg0.Act25
    local f10_local26 = arg0.Act26
    local f10_local27 = arg0.Act27
    local f10_local28 = arg0.Act28
    local f10_local29 = arg0.Act29
    local f10_local30 = arg0.Act30
    f10_local5 = {f10_local6, target, distance, f10_local7, f10_local8, f10_local9, max, f10_local10, random, f10_local11, f10_local12, f10_local13, f10_local14, f10_local15, f10_local16, f10_local17, f10_local18, f10_local19, f10_local20, f10_local21, f10_local22, f10_local23, f10_local24, f10_local25, f10_local26, f10_local27, f10_local28, f10_local29, f10_local30, f10_local31}
    f10_local6 = actor:GetStringIndexedNumber("ActRate01")
    target = actor:GetStringIndexedNumber("ActRate02")
    distance = actor:GetStringIndexedNumber("ActRate03")
    f10_local7 = actor:GetStringIndexedNumber("ActRate04")
    f10_local8 = actor:GetStringIndexedNumber("ActRate05")
    f10_local9 = actor:GetStringIndexedNumber("ActRate06")
    max = actor:GetStringIndexedNumber("ActRate07")
    f10_local10 = actor:GetStringIndexedNumber("ActRate08")
    random = actor:GetStringIndexedNumber("ActRate09")
    f10_local11 = actor:GetStringIndexedNumber("ActRate10")
    f10_local12 = actor:GetStringIndexedNumber("ActRate11")
    f10_local13 = actor:GetStringIndexedNumber("ActRate12")
    f10_local14 = actor:GetStringIndexedNumber("ActRate13")
    f10_local15 = actor:GetStringIndexedNumber("ActRate14")
    f10_local16 = actor:GetStringIndexedNumber("ActRate15")
    f10_local17 = actor:GetStringIndexedNumber("ActRate16")
    f10_local18 = actor:GetStringIndexedNumber("ActRate17")
    f10_local19 = actor:GetStringIndexedNumber("ActRate18")
    f10_local20 = actor:GetStringIndexedNumber("ActRate19")
    f10_local21 = actor:GetStringIndexedNumber("ActRate20")
    f10_local22 = actor:GetStringIndexedNumber("ActRate21")
    f10_local23 = actor:GetStringIndexedNumber("ActRate22")
    f10_local24 = actor:GetStringIndexedNumber("ActRate23")
    f10_local25 = actor:GetStringIndexedNumber("ActRate24")
    f10_local26 = actor:GetStringIndexedNumber("ActRate25")
    f10_local27 = actor:GetStringIndexedNumber("ActRate26")
    f10_local28 = actor:GetStringIndexedNumber("ActRate27")
    f10_local29 = actor:GetStringIndexedNumber("ActRate28")
    f10_local30 = actor:GetStringIndexedNumber("ActRate29")
    local f10_local31 = actor:GetStringIndexedNumber("ActRate30")
    f10_local6 = {target, distance, f10_local7, f10_local8, f10_local9, max, f10_local10, random, f10_local11, f10_local12, f10_local13, f10_local14, f10_local15, f10_local16, f10_local17, f10_local18, f10_local19, f10_local20, f10_local21, f10_local22, f10_local23, f10_local24, f10_local25, f10_local26, f10_local27, f10_local28, f10_local29, f10_local30, f10_local31, f10_local32}
    target = arg0.ActBase01
    distance = arg0.ActBase02
    f10_local7 = arg0.ActBase03
    f10_local8 = arg0.ActBase04
    f10_local9 = arg0.ActBase05
    max = arg0.ActBase06
    f10_local10 = arg0.ActBase07
    random = arg0.ActBase08
    f10_local11 = arg0.ActBase09
    f10_local12 = arg0.ActBase10
    f10_local13 = arg0.ActBase11
    f10_local14 = arg0.ActBase12
    f10_local15 = arg0.ActBase13
    f10_local16 = arg0.ActBase14
    f10_local17 = arg0.ActBase15
    f10_local18 = arg0.ActBase16
    f10_local19 = arg0.ActBase17
    f10_local20 = arg0.ActBase18
    f10_local21 = arg0.ActBase19
    f10_local22 = arg0.ActBase20
    f10_local23 = arg0.ActBase21
    f10_local24 = arg0.ActBase22
    f10_local25 = arg0.ActBase23
    f10_local26 = arg0.ActBase24
    f10_local27 = arg0.ActBase25
    f10_local28 = arg0.ActBase26
    f10_local29 = arg0.ActBase27
    f10_local30 = arg0.ActBase28
    f10_local31 = arg0.ActBase29
    local f10_local32 = arg0.ActBase30
    target = arg3
    if target == nil then
        target = TARGET_ENE_0
    end
    if arg4 == nil or arg4 <= 0 then
        distance = actor:GetDist(target)
    else
        if arg5 == nil then
            arg5 = 1
        end
        actor:SetAIPredictionMoveTargetSpecifyTargetDir(arg4, AI_DIR_TYPE_L, 0, arg5)
        distance = actor:GetDist(POINT_AIPredictionTargetPos)
    end
    for f10_local8 = GetDistPos(arg0, actor, arg2, distance), 1, 1 - 1 do
        if f10_local9 == 2 and f10_local2 > 0 then
            break
        end
        for , f10_local0, 1 - 1 do
            local f10_local33 = f10_local6[random]
            if f10_local33 ~= nil and f10_local33 ~= 9999999 then
                f10_local33, f10_local3 = GetAttackIdOffset(arg0, actor, arg2, f10_local33)
            end
        end
    end
    f10_local9 = {}
    max = 0
    f10_local10 = 0
    if f10_local2 == 0 then
        print("[SELECT ENEMY]" .. "<<????>> ???I????[???]")
        return nil
    elseif f10_local2 > 1 then
        for , f10_local2, 1 - 1 do
            local f10_local33 = f10_local6[f10_local1[random]] - f10_local3
            f10_local13 = 1
            if f10_local5[f10_local1[random]] ~= nil then
                f10_local13 = f10_local5[f10_local1[random]]
            end
            f10_local14 = actor:GetAttackPassedTime(f10_local33)
            if f10_local14 <= 0 then
            else
            end
            f10_local14 = f10_local14 - 0
            if f10_local14 < 0 then
                f10_local14 = 1
                print("[SELECT ENEMY]" .. "*****?@?o??????")
            end
            f10_local15 = actor:GetIdTimer(f10_local1[random] + 10000000)
            if f10_local15 <= 0 then
                actor:StartIdTimer(f10_local1[random] + 10000000)
            end
            f10_local9[random] = 0 * f10_local13 * GetAttackRateByDist(arg0, actor, arg2, f10_local33, f10_local8)
            print("[SELECT ENEMY]" .. "?@?@?@?@?@?@?@?@?@?@?@?I?????U??[" .. f10_local33 .. "][" .. f10_local1[random] .. "]?@?U?????[?g[" .. f10_local9[random] .. "]    ACT???[?g[" .. f10_local15 .. "]?@?o?????[" .. f10_local14 .. "]?@?X?N???v?g???[?g[" .. f10_local13 .. "]?@?v?l???[?g?F" .. GetAttackRateByDist(arg0, actor, arg2, f10_local33, f10_local8) .. "?@???????[?g?F" .. f10_local10)
            max = f10_local9[random] + max
        end
        if max > 0 then
            random = actor:GetRandam_Float(0, max)
            for f10_local11 = 0, f10_local2, 1 - 1 do
                f10_local11 = f10_local11 + f10_local9[f10_local12]
                if random <= f10_local11 then
                    print("[SELECT ENEMY]" .. "<<????>> ???I????[" .. f10_local1[f10_local12] .. "]" .. f10_local6[f10_local1[f10_local12]])
                    actor:StartIdTimer(f10_local1[f10_local12] + 10000000)
                    return f10_local4[f10_local1[f10_local12]]
                end
            end
        end
        return nil

    else
        print("[SELECT ENEMY]" .. "<<????>> ???I????[" .. f10_local1[1] .. "]" .. f10_local6[f10_local1[1]])
        actor:StartIdTimer(f10_local1[1] + 10000000)
        return f10_local4[f10_local1[1]]
    end

end
