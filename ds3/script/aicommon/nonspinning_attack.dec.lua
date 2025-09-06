REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NonspinningAttack, 0, "EzState???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NonspinningAttack, 1, "?U?????yType?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NonspinningAttack, 2, "?????????yType?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NonspinningAttack, 3, "??U???p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NonspinningAttack, 4, "???U???p?x", 0)

function NonspinningAttack_Activate(_, goals)
    goals:AddSubGoal(GOAL_COMMON_CommonAttack, goals:GetLife(), goals:GetParam(0), goals:GetParam(1), goals:GetParam(2), 180, 0, 180, false, true, false, true, goals:GetParam(3), goals:GetParam(4))
end

function NonspinningAttack_Update(_, _)
    return GOAL_RESULT_Continue
end

function NonspinningAttack_Terminate(_, _)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_NonspinningAttack, true)

function NonspinningAttack_Interupt(_, _)
    return false
end
