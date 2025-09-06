REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_AlwaysGuard, 0, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_AlwaysGuard, 1, "???B???•c??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_AlwaysGuard, 2, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_AlwaysGuard, 3, "?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_AlwaysGuard, 4, "?K?[?hEzState???", 0)
REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_ApproachTarget_AlwaysGuard, 0, 0)

function ApproachTarget_AlwaysGuard_Activate(arg0, goals)
    local f1_local0 = goals:GetLife()
    local f1_local1 = goals:GetParam(0)
    local f1_local2 = goals:GetParam(1)
    local f1_local3 = goals:GetParam(2)
    local f1_local4 = goals:GetParam(3)
    local f1_local5 = AI_DIR_TYPE_CENTER
    local f1_local6 = 0
    goals:GetParam(5)
    goals:GetParam(6)
    local f1_local7 = goals:GetParam(7)
    goals:AddSubGoal(GOAL_COMMON_MoveToSomewhere, f1_local0, f1_local1, f1_local5, f1_local2, f1_local3, f1_local4, f1_local5, f1_local6, f1_local7)
    GuardGoalSubFunc_Activate(arg0, f1_local0, goals:GetParam(4))
end

function ApproachTarget_AlwaysGuard_Update(arg0, arg1, _)
    return GuardGoalSubFunc_Update(arg0, arg1, arg1:GetParam(4), arg1:GetParam(5), arg1:GetParam(6))
end

function ApproachTarget_AlwaysGuard_Terminate(_, _)
end

function ApproachTarget_AlwaysGuard_Interupt(arg0, arg1)
    return GuardGoalSubFunc_Interrupt(arg0, arg1, arg1:GetParam(4), arg1:GetParam(5))
end
