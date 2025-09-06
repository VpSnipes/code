RegisterTableGoal(GOAL_Golem_CautionState, "GOAL_Golem_CautionState")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_Golem_Common, true)

Goal.Activate = function (_, arg1, goals)
    if 3 < arg1:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 3, TARGET_SELF, true, -1)
    end
    goals:AddSubGoal(GOAL_Golem_CautionStateRandaomAttack, 10, TARGET_SELF, -180, 180, 0, 2.5, arg1:GetRandam_Int(3000, 3003))
end

Goal.Update = function (_, _, arg2)
    if arg2:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    else
        return GOAL_RESULT_Continue
    end
end

RegisterTableGoal(GOAL_Golem_CautionStateRandaomAttack, "GOAL_Golem_CautionStateRandaomAttack")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_Golem_CautionStateRandaomAttack, true)

Goal.Activate = function (_, arg1, goals)
    local f3_local0 = goals:GetParam(0)
    local f3_local1 = goals:GetParam(1)
    local f3_local2 = goals:GetParam(2)
    local f3_local3 = goals:GetParam(3)
    local f3_local4 = goals:GetParam(4)
    arg1:SetAIFixedMoveTargetSpecifyAngle(f3_local0, arg1:GetRandam_Float(f3_local1, f3_local2), arg1:GetRandam_Float(f3_local3, f3_local4), AI_SPA_DIR_TYPE_TargetF)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, goals:GetLife(), POINT_AI_FIXED_POS, 1, TARGET_SELF, true, -1)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, goals:GetParam(5), POINT_AI_FIXED_POS, DIST_None, 0, -1)
end

Goal.Update = function (_, _, arg2)
    if arg2:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    else
        return GOAL_RESULT_Continue
    end
end
