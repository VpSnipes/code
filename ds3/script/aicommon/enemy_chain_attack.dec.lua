RegisterTableGoal(GOAL_EnemyChainAttack, "GOAL_EnemyChainAttack")
ENABLE_COMBO_ATK_CANCEL(GOAL_EnemyChainAttack)
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyChainAttack, true)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyChainAttack, 0, "???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyChainAttack, 1, "?R???{?m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyChainAttack, 2, "?U??1", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyChainAttack, 3, "?U??2", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyChainAttack, 4, "?U??3", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyChainAttack, 5, "?U??4", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyChainAttack, 6, "?U??5", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyChainAttack, 7, "?U??6", 0)

Goal.Activate = function (_, _, goals)
    local f1_local0 = goals:GetParam(1)
    goals:AddSubGoal(GOAL_EnemyHandyAttack, goals:GetLife(), goals:GetParam(0), 1, goals:GetParam(2), goals:GetParam(3), goals:GetParam(4), goals:GetParam(5), goals:GetParam(6), goals:GetParam(7), f1_local0, f1_local0, f1_local0, f1_local0, f1_local0)
end

Goal.Update = function (_, _, arg2)
    if arg2:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    else
        return GOAL_RESULT_Continue
    end
end
