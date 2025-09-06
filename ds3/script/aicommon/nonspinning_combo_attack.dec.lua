REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NonspinningComboAttack, 0, "EzState???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NonspinningComboAttack, 1, "?U?????yType?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NonspinningComboAttack, 2, "?????????yType?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NonspinningComboAttack, 3, "??U???p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NonspinningComboAttack, 4, "???U???p?x", 0)

function NonspinningComboAttack_Activate(_, goals)
    goals:AddSubGoal(GOAL_COMMON_CommonAttack, goals:GetLife(), goals:GetParam(0), goals:GetParam(1), goals:GetParam(2), 180, 0, 180, true, true, false, true, goals:GetParam(3), goals:GetParam(4))
end

function NonspinningComboAttack_Update(_, _)
    return GOAL_RESULT_Continue
end

function NonspinningComboAttack_Terminate(_, _)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_NonspinningComboAttack, true)

function NonspinningComboAttack_Interupt(_, _)
    return false
end
