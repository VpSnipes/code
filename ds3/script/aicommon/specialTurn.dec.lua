REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_SpecialTurn, 0, "EzState???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_SpecialTurn, 1, "?U?????yType?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_SpecialTurn, 2, "????p?x", 0)
REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_SpecialTurn, 0, 0)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_SpecialTurn, true)

function SpecialTurn_Activate(arg0, goals)
    local f1_local0 = goals:GetParam(0)
    local f1_local1 = goals:GetParam(1)
    local f1_local2 = goals:GetParam(2)
    if arg0:IsLookToTarget(f1_local1, f1_local2) then
        goals:SetNumber(0, 1)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, goals:GetLife(), f1_local0, f1_local1, DIST_None, 0, -1)
    end
end

function SpecialTurn_Update(_, arg1)
    if arg1:GetNumber(0) == 1 then
        return GOAL_RESULT_Success
    else
        return GOAL_RESULT_Continue
    end
end

function SpecialTurn_Terminate(_, _)
end

function SpecialTurn_Interupt(_, _)
    return false
end
