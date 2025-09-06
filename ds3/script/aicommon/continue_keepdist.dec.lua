RegisterTableGoal(GOAL_COMMON_ContinueKeepDist, "GOAL_COMMON_ContinueKeepDist")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_ContinueKeepDist, true)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ContinueKeepDist, 0, "?^?[?Q?b?g", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ContinueKeepDist, 1, "?????", 1)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ContinueKeepDist, 2, "??™¦??", 2)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ContinueKeepDist, 3, "???????s????", 3)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ContinueKeepDist, 4, "???K?[?h?m??", 4)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ContinueKeepDist, 5, "??????K?[?h?m??", 5)

Goal.Activate = function (arg0, arg1, arg2)
    arg0:ContinueKeepDist(arg1, arg2)
end

Goal.Update = function (arg0, actor, goals)
    local f2_local0 = goals:GetParam(1)
    local f2_local1 = goals:GetParam(2)
    local distance = actor:GetDist(Target)
    if goals:GetLife() <= 0 then
        return GOAL_RESULT_Success
    elseif goals:GetSubGoalNum() <= 0 then
        arg0:ContinueKeepDist(actor, goals)
        return GOAL_RESULT_Continue
    elseif actor:IsActiveGoal(GOAL_COMMON_SidewayMove) and (f2_local1 <= distance or f2_local0 <= distance) then
        goals:ClearSubGoal()
        arg0:ContinueKeepDist(actor, goals)
        return GOAL_RESULT_Continue
    else
        return GOAL_RESULT_Continue
    end
end

Goal.ContinueKeepDist = function (_, actor, goals)
    local target = goals:GetParam(0)
    local f3_local0 = goals:GetParam(1)
    local f3_local1 = goals:GetParam(2)
    goals:GetParam(3)
    local f3_local2 = goals:GetParam(4)
    local f3_local3 = goals:GetParam(5)
    local distance = actor:GetDist(target)
    if f3_local1 <= distance then
        local action = -1
        if actor:GetRandam_Int(1, 100) <= f3_local2 then
            action = 9910
        end
        if f3_local1 <= target then
            local f3_local4 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, goals:GetLife(), TARGET_ENE_0, (f3_local1 + f3_local0) / 2, TARGET_SELF, false, action)
            f3_local4:SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
        else
            local f3_local4 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, goals:GetLife(), TARGET_ENE_0, (f3_local1 + f3_local0) / 2, TARGET_SELF, true, action)
            f3_local4:SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
        end
    elseif distance <= f3_local0 then
        local action = -1
        if actor:GetRandam_Int(1, 100) <= f3_local3 then
            action = 9910
        end
        local f3_local4 = goals:AddSubGoal(GOAL_COMMON_LeaveTarget, goals:GetLife(), TARGET_ENE_0, (f3_local1 + f3_local0) / 2, TARGET_ENE_0, true, action)
        f3_local4:SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
    end
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(3, 5), TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(30, 45), true, true, Guard)
end
