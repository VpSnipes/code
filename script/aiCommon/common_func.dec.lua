REGISTER_GOAL(GOAL_COMMON_Wait, "Wait")
REGISTER_GOAL(GOAL_COMMON_Stay, "Stay")
REGISTER_GOAL(GOAL_COMMON_MoveToSomewhere, "MoveToSomewhere")
REGISTER_GOAL(GOAL_COMMON_Guard, "Guard")
REGISTER_GOAL(GOAL_COMMON_SidewayMove, "SidewayMove")
REGISTER_GOAL(GOAL_COMMON_KeepDist, "KeepDist")
REGISTER_GOAL(GOAL_COMMON_BackToHome, "BackToHome")
REGISTER_GOAL(GOAL_COMMON_SpinStep, "SpinStep")
REGISTER_GOAL(GOAL_COMMON_LeaveTarget, "LeaveTarget")
REGISTER_GOAL(GOAL_COMMON_ApproachStep, "ApproachStep")
REGISTER_GOAL(GOAL_COMMON_Parry, "Parry")

function _COMMON_GetEzStateAnimId(ai, animTblParamId)
    ret = {}
    local i = 1
    for f1_local1 = 1, 30, 1 do
        ret[f1_local1] = ai:GetEzStateAnimId(animTblParamId, f1_local1 - 1)
    end
    return ret

end

function _COMMON_GetMinDist(ai, animTblParamId)
    ret = {}
    local i = 1
    for f2_local1 = 1, 30, 1 do
        ret[f2_local1] = ai:GetMinDist(animTblParamId, f2_local1 - 1)
    end
    return ret

end

function _COMMON_GetMaxDist(ai, animTblParamId)
    ret = {}
    local i = 0
    for f3_local1 = 0, 29, 1 do
        ret[f3_local1] = ai:GetMaxDist(animTblParamId, f3_local1 - 1)
    end
    return ret

end

function _COMMON_GetAtkDistType(ai, animTblParamId)
    ret = {}
    local i = 1
    for f4_local1 = 1, 30, 1 do
        ret[f4_local1] = ai:GetAtkDistType(animTblParamId, f4_local1 - 1)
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

function _COMMON_GetOddsParam(ai, oddsParamId)
    ret = {}
    local oddsParamOffset = ai:GetOddsParamIdOffset(100)
    local i = 0
    for f5_local2 = 0, 99, 1 do
        ret[f5_local2] = ai:GetOddsParam(oddsParamOffset + oddsParamId, f5_local2)
    end
    return ret

end

function _COMMON_MulOddsXWeight(inoutAct, inFinal)
    local i = 0
    local bInitFinal = true
    if table.getn(inFinal) == 0 then
        bInitFinal = false
    end
    local totalActVal = 0
    local maxActVal = 0
    for f6_local4 = 0, 99, 1 do
        if bInitFinal == false then
            inFinal[f6_local4] = 1
        end
        inoutAct[f6_local4] = inoutAct[f6_local4] * inFinal[f6_local4]
        if inoutAct[f6_local4] < 0 then
            inoutAct[f6_local4] = 0
        end
        inoutAct[f6_local4] = inoutAct[f6_local4] + totalActVal
        totalActVal = inoutAct[f6_local4]
        if maxActVal < inoutAct[f6_local4] then
            maxActVal = inoutAct[f6_local4]
        end
    end
    return maxActVal

end

function _COMMON_MulWeightParam(ai, final, oddsParamId)
    local zeroTbl = false
    if table.getn(final) == 0 then
        zeroTbl = true
    end
    local oddsParamOffset = ai:GetOddsParamIdOffset(100)
    local i = 0
    for f7_local3 = 0, 99, 1 do
        if zeroTbl then
            final[f7_local3] = 1
        end
        final[f7_local3] = final[f7_local3] * ai:GetOddsParam(oddsParamOffset + oddsParamId, f7_local3)
    end

end

