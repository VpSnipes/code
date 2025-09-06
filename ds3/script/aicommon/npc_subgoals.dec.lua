REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashAttack, 0, "??????yType?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashAttack, 1, "?U???J?n?????ym?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashAttack, 2, "?U??EzState???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashAttack, 3, "?K?[?hEzState???", 0)
REGISTER_GOAL_NO_UPDATE(GOAL_COMMON_DashAttack, true)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_DashAttack, true)

function DashAttack_Activate(arg0, goals)
    arg0:StartDash()
    local movement_target = goals:GetParam(0)
    local distance = goals:GetParam(1)
    local action = goals:GetParam(3)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, movement_target, distance, TARGET_SELF, false, action)
    goals:AddSubGoal(GOAL_COMMON_DashAttack_Attack, 10, movement_target, goals:GetParam(2))
end

function DashAttack_Terminate(arg0, _)
    arg0:EndDash()
end

function DashAttack_Update(_, _, _)
    return GOAL_RESULT_Continue
end

function DashAttack_Interupt(_, _)
    return false
end

REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashAttack_Attack, 0, "??????yType?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashAttack_Attack, 1, "?U??EzState???", 0)
REGISTER_GOAL_NO_UPDATE(GOAL_COMMON_DashAttack_Attack, true)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_DashAttack_Attack, true)

function DashAttack_Attack_Activate(arg0, goals)
    local f5_local0 = goals:GetParam(0)
    arg0:MoveTo(f5_local0, AI_DIR_TYPE_CENTER, 0, false)
    goals:AddSubGoal(GOAL_COMMON_Attack, 10, goals:GetParam(1), f5_local0, DIST_None)
end

function DashAttack_Attack_Update(_, _)
    return GOAL_RESULT_Continue
end

function DashAttack_Attack_Terminate(_, _)
end

function DashAttack_Attack_Interupt(_, _)
    return false
end

REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashTarget, 0, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashTarget, 1, "???B???•c??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashTarget, 2, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashTarget, 3, "?K?[?hEzState???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashTarget, 4, "?K?[?h?S?[???I???^?C?v", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashTarget, 5, "?K?[?h???????s?????????????", 0)
REGISTER_GOAL_NO_UPDATE(GOAL_COMMON_DashTarget, true)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_DashTarget, true)

function DashTarget_Activate(arg0, goals)
    arg0:StartDash()
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, goals:GetLife(), goals:GetParam(0), goals:GetParam(1), goals:GetParam(2), false, goals:GetParam(3), goals:GetParam(4), goals:GetParam(5))
end

function DashTarget_Terminate(arg0, _)
    arg0:EndDash()
end

function DashTarget_Update(_, _, _)
    return GOAL_RESULT_Continue
end

function DashTarget_Interupt(_, _)
    return false
end
