RegisterTableGoal(GOAL_EnemyFlexibleApproach, "GOAL_EnemyFlexibleApproach")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyFlexibleApproach, true)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 0, "???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 1, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 2, "???B???????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 3, "???B??™¦??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 4, "???????s????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 5, "???????s????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 6, "???s?m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 7, "?h??m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 8, "??X?e?b?v?m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 9, "?O?X?e?b?v?m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 10, "?X?e?b?v??u", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 11, "??????", 0)

Goal.Activate = function (_, actor, goals)
    local target = goals:GetParam(0)
    goals:GetParam(1)
    local distance0 = goals:GetParam(2)
    local distance1 = goals:GetParam(3)
    local f1_local0 = goals:GetParam(4)
    local f1_local1 = goals:GetParam(5)
    local f1_local2 = goals:GetParam(6)
    local f1_local3 = goals:GetParam(7)
    goals:GetParam(8)
    local f1_local4 = goals:GetParam(9)
    local f1_local5 = goals:GetParam(10)
    local f1_local6 = goals:GetParam(11)
    if f1_local6 == nil then
        f1_local6 = 0
    end
    if distance0 < 0 then
        distance0 = 0
    end
    local distance2 = actor:GetDist(target)
    local action = -1
    local is_walking = true
    if actor:GetIdTimer(7110005) <= 0 then
        actor:StartIdTimerSpecifyTime(7110005, f1_local5)
    end
    if actor:GetRandam_Float(0.1, 100) < f1_local3 then
        action = 9910
    end
    if distance2 < distance0 then
        if f1_local6 == 0 then
            return
        else
            local f1_local7 = goals:AddSubGoal(GOAL_COMMON_LeaveTarget, goals:GetLife(), target, distance0, TARGET_ENE_0, is_walking, action)
            f1_local7:SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
            return
        end
    elseif distance1 < distance2 then
        if f1_local1 < distance2 or f1_local0 < distance2 and actor:GetRandam_Float(0.1, 100) < f1_local2 then
            is_walking = false
        end
        if actor:GetRandam_Float(0.1, 100) < f1_local4 then
        else
        end
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, goals:GetLife(), target, distance1, TARGET_SELF, is_walking, action)
        if is_walking then
            goals:SetNumber(4, 1)
        end
    end
end

Goal.Update = function (_, actor, arg2)
    if arg2:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    end
    local target = arg2:GetParam(0)
    arg2:GetParam(1)
    arg2:GetParam(2)
    arg2:GetParam(3)
    arg2:GetParam(5)
    arg2:GetParam(8)
    arg2:GetParam(9)
    arg2:GetParam(10)
    actor:GetDist(target)
    if actor:GetRandam_Float(0.1, 100) < arg2:GetParam(7) then
    end
    if actor:IsActiveGoal(GOAL_COMMON_ApproachTarget) then
    else
    end
    if actor:IsActiveGoal(GOAL_COMMON_LeaveTarget) then
    else
    end
    return GOAL_RESULT_Continue
end
