REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_LiftOff, true)

function LiftOff_Activate(_, goals)
    goals:AddSubGoal(GOAL_COMMON_Attack, 10, 9520, TARGET_NONE, DIST_None)
end

function LiftOff_Update(arg0, goals)
    local f2_local0 = 5
    local f2_local1 = arg0:GetDistY(TARGET_ENE_0)
    local f2_local2 = goals:GetLastSubGoalResult()
    if (f2_local2 == GOAL_RESULT_Success or f2_local2 == GOAL_RESULT_Failed) and (not not arg0:IsLanding() or f2_local1 < f2_local0) then
        goals:AddSubGoal(GOAL_COMMON_Attack, 10, 9520, TARGET_NONE, DIST_None)
    end
    if not arg0:IsLanding() and f2_local0 <= f2_local1 then
        return GOAL_RESULT_Success
    else
        return GOAL_RESULT_Continue
    end
end

function LiftOff_Terminate(_, _)
end

function LiftOff_Interupt(_, _)
    return false
end

REGISTER_GOAL_NO_UPDATE(GOAL_COMMON_Landing, true)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_Landing, true)

function Landing_Activate(arg0, goals)
    local f5_local0 = goals:GetParam(0)
    arg0:SetAIFixedMoveTarget(f5_local0, TARGET_SELF, 0)
    local f5_local1 = goals:GetParam(1)
    goals:AddSubGoal(GOAL_COMMON_Landing_Move, 10, f5_local1)
    if arg0:GetDistYSigned(TARGET_ENE_0) > 0 then
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, POINT_AI_FIXED_POS, 0.1, TARGET_SELF, false, -1)
    else
        goals:AddSubGoal(GOAL_COMMON_Landing_Landing, 10)
    end
end

function Landing_Update(_, _)
    return GOAL_RESULT_Continue
end

function Landing_Terminate(_, _)
end

function Landing_Interupt(_, _)
    return false
end

REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_Landing_Move, 0.5, 0.5)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_Landing_Move, true)

function Landing_Move_Activate(_, goals)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, POINT_AI_FIXED_POS, goals:GetParam(0), TARGET_SELF, false, -1)
end

function Landing_Move_Update(arg0, _)
    if arg0:GetDistXZ(POINT_AI_FIXED_POS) < 1 then
        return GOAL_RESULT_Success
    elseif arg0:IsLanding() then
        return GOAL_RESULT_Failed
    else
        return GOAL_RESULT_Continue
    end
end

function Landing_Move_Terminate(_, _)
end

function Landing_Move_Interupt(_, _)
    return false
end

REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_Landing_Landing, 0.5, 0.5)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_Landing_Landing, true)

function Landing_Landing_Activate(_, goals)
    goals:AddSubGoal(GOAL_COMMON_Attack, goals:GetLife(), 9510, TARGET_NONE, DIST_None)
end

function Landing_Landing_Update(arg0, goals)
    if arg0:IsLanding() then
        local f14_local0 = goals:GetNumber(0)
        if f14_local0 > 10 then
            return GOAL_RESULT_Success
        end
        goals:SetNumber(0, f14_local0 + 1)
    end
    local f14_local0 = goals:GetLastSubGoalResult()
    if (f14_local0 == GOAL_RESULT_Success or f14_local0 == GOAL_RESULT_Failed) and not arg0:IsLanding() then
        goals:AddSubGoal(GOAL_COMMON_Attack, goals:GetLife(), 9510, TARGET_NONE, DIST_None)
    end
    if arg0:GetDistYSigned(POINT_AI_FIXED_POS) > 1 then
        arg0:PrintText("[Landing_Landing_Update]?^?[?Q?b?g??????????????????B???s????????B")
        return GOAL_RESULT_Failed
    else
        return GOAL_RESULT_Continue
    end
end

function Landing_Landing_Terminate(_, _)
end

function Landing_Landing_Interupt(_, _)
    return false
end
