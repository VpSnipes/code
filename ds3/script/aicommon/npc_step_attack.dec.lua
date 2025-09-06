REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NPCStepAttack, 0, "?U?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NPCStepAttack, 1, "?X?e?b?vR1?U??????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NPCStepAttack, 2, "?X?e?b?vR2?U??????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NPCStepAttack, 3, "?????????????????AR1?U?????o???m??", 0)
REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_NPCStepAttack, true)

function NPCStepAttack_Activate(actor, goals)
    goals:GetParam(0)
    local f1_local0 = goals:GetParam(1)
    local f1_local1 = goals:GetParam(2)
    local f1_local2 = goals:GetParam(3)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if distance <= f1_local0 and distance <= f1_local1 then
        if random <= f1_local2 then
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
        end
    elseif distance <= f1_local0 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    elseif distance <= f1_local1 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    else
    end
end

function NPCStepAttack_Update(_, arg1)
    if arg1:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    else
        return GOAL_RESULT_Continue
    end
end

function NPCStepAttack_Terminate(_, _)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_NPCStepAttack, true)

function NPCStepAttack_Interupt(_, _)
    return false
end
