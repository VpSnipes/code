REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_ComeDown, 0.5, 0.5)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_ComeDown, true)

function ComeDown_Activate(_, goals)
    goals:AddSubGoal(GOAL_COMMON_Attack, goals:GetLife(), 9510, TARGET_NONE, DIST_None)
end

function ComeDown_Update(arg0, goals)
    arg0:SetNumber(0, 0)
    local f2_local0 = goals:GetParam(0)
    if arg0:IsLanding() then
        return GOAL_RESULT_Failed
    end
    local f2_local1 = goals:GetLastSubGoalResult()
    if (f2_local1 == GOAL_RESULT_Success or f2_local1 == GOAL_RESULT_Failed) and arg0:GetDistY(TARGET_ENE_0) < f2_local0 then
        goals:AddSubGoal(GOAL_COMMON_Attack, goals:GetLife(), 9510, TARGET_NONE, DIST_None)
    end
    if arg0:GetDistY(TARGET_ENE_0) <= f2_local0 then
        arg0:SetNumber(0, 1)
        return GOAL_RESULT_Success
    else
        return GOAL_RESULT_Continue
    end
end

function ComeDown_Terminate(_, _)
end

function ComeDown_Interupt(_, _)
    return false
end
