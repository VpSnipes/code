REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttackTunableSpin, 0, "StateID", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttackTunableSpin, 1, "???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttackTunableSpin, 2, "????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttackTunableSpin, 3, "?U???O??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttackTunableSpin, 4, "???????p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttackTunableSpin, 5, "??U???p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttackTunableSpin, 6, "???U???p?x", 0)

function ComboAttackTunableSpin_Activate(_, goals)
    local f1_local0 = goals:GetLife()
    local f1_local1 = goals:GetParam(0)
    local f1_local2 = goals:GetParam(1)
    local f1_local3 = goals:GetParam(2)
    local f1_local4 = goals:GetParam(3)
    local f1_local5 = goals:GetParam(4)
    if f1_local4 < 0 then
        f1_local4 = 1.5
    end
    if f1_local5 < 0 then
        f1_local5 = 20
    end
    goals:AddSubGoal(GOAL_COMMON_CommonAttack, f1_local0, f1_local1, f1_local2, f1_local3, 90, f1_local4, f1_local5, true, true, false, false, goals:GetParam(5), goals:GetParam(6))
end

function ComboAttackTunableSpin_Update(_, _)
    return GOAL_RESULT_Continue
end

function ComboAttackTunableSpin_Terminate(_, _)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_ComboAttackTunableSpin, true)

function ComboAttackTunableSpin_Interupt(_, _)
    return false
end
