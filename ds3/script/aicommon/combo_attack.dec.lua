REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttack, 0, "EzStateID", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttack, 1, "?U?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttack, 2, "????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttack, 3, "??U???p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttack, 4, "???U???p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttack, 5, "?????p?x", 0)

function ComboAttack_Activate(_, goals)
    local f1_local0 = goals:GetLife()
    local f1_local1 = goals:GetParam(0)
    local f1_local2 = goals:GetParam(1)
    local f1_local3 = goals:GetParam(2)
    local f1_local4 = goals:GetParam(5)
    if f1_local4 == nil then
        f1_local4 = 90
    end
    goals:AddSubGoal(GOAL_COMMON_CommonAttack, f1_local0, f1_local1, f1_local2, f1_local3, f1_local4, 1.5, 20, true, true, false, false, goals:GetParam(3), goals:GetParam(4))
end

function ComboAttack_Update(_, _)
    return GOAL_RESULT_Continue
end

function ComboAttack_Terminate(_, _)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_ComboAttack, true)

function ComboAttack_Interupt(_, _)
    return false
end
