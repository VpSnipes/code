RegisterTableGoal(GOAL_EnemyTunableAttack, "GOAL_EnemyTunableAttack")
ENABLE_COMBO_ATK_CANCEL(GOAL_EnemyTunableAttack)
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyTunableAttack, true)

Goal.Activate = function (_, _, goals)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, goals:GetLife(), goals:GetParam(1), goals:GetParam(0), 0, 0, 0, 0, 0)
end

RegisterTableGoal(GOAL_EnemyTunableComboAttack, "GOAL_EnemyTunableComboAttack")
ENABLE_COMBO_ATK_CANCEL(GOAL_EnemyTunableComboAttack)
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyTunableComboAttack, true)

Goal.Activate = function (_, _, goals)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, goals:GetLife(), goals:GetParam(1), goals:GetParam(0), 0, 0, 0, 0, 0, 0)
end

RegisterTableGoal(GOAL_EnemyComboRepeat, "GOAL_EnemyComboRepeat")
ENABLE_COMBO_ATK_CANCEL(GOAL_EnemyComboRepeat)
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyComboRepeat, true)

Goal.Activate = function (_, _, goals)
    goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, goals:GetLife(), goals:GetParam(1), goals:GetParam(0), 0, 0, 0)
end

RegisterTableGoal(GOAL_EnemyComboFinal, "GOAL_EnemyComboFinal")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyComboFinal, true)

Goal.Activate = function (_, _, goals)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, goals:GetLife(), goals:GetParam(1), goals:GetParam(0), 0, 0, 0)
end
