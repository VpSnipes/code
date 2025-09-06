RegisterTableGoal(GOAL_EnemyHandyAttack, "GOAL_EnemyHandyAttack")
ENABLE_COMBO_ATK_CANCEL(GOAL_EnemyHandyAttack)
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyHandyAttack, true)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 0, "???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 1, "?`?F?C????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 2, "?U??1", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 3, "?U??2", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 4, "?U??3", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 5, "?U??4", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 6, "?U??5", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 7, "?U??6", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 8, "?m??1", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 9, "?m??2", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 10, "?m??3", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 11, "?m??4", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 12, "?m??5", 0)

Goal.Activate = function (_, actor, goals)
    local f1_local0 = goals:GetParam(2)
    if f1_local0 == nil or f1_local0 <= 0 then
        print("[HANDY ATTACK]" .. "?I??")
        return
    end
    local f1_local1 = goals:GetParam(3)
    local target = goals:GetParam(0)
    actor:GetDist(target)
    local f1_local2 = 0
    if actor:GetRandam_Float(0.1, 100) < goals:GetParam(8) then
        f1_local2 = 1
    else
        print("[HANDY ATTACK]" .. f1_local0 .. "?F???I????????U?????q?????")
    end
    if f1_local0 == 7008 then
        goals:AddSubGoal(GOAL_EnemyStepFront, goals:GetLife(), target, 0)
    elseif f1_local0 == 7003 then
        goals:AddSubGoal(GOAL_EnemyStepLR, goals:GetLife(), target, 0)
    elseif f1_local0 == 7004 then
        goals:AddSubGoal(GOAL_EnemyStepBack, goals:GetLife(), target, 0)
    elseif 0 == 1 then
        if f1_local1 == nil or f1_local1 <= 0 or f1_local2 == 0 then
            goals:AddSubGoal(GOAL_EnemyTunableAttack, goals:GetLife(), target, f1_local0)
        else
            goals:AddSubGoal(GOAL_EnemyTunableComboAttack, goals:GetLife(), target, f1_local0)
        end
    elseif f1_local1 == nil or f1_local1 <= 0 or f1_local2 == 0 then
        goals:AddSubGoal(GOAL_EnemyComboFinal, goals:GetLife(), target, f1_local0)
    else
        goals:AddSubGoal(GOAL_EnemyComboRepeat, goals:GetLife(), target, f1_local0)
    end
    goals:SetNumber(1, 0)
    if f1_local1 ~= nil and f1_local1 > 0 and f1_local2 == 1 then
        goals:SetNumber(1, 1)
    end
end

Goal.Update = function (_, actor, goals)
    if goals:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    elseif goals:GetNumber(1) == 1 then
        local f2_local0 = goals:GetParam(1)
        if actor:IsEnableComboAttack() then
            goals:SetNumber(1, 0)
            if actor:IsHitAttack() then
                local target = goals:GetParam(0)
                goals:GetParam(3)
                goals:AddSubGoal(GOAL_EnemyHandyAttack, goals:GetLife(), target, goals:GetParam(1), goals:GetParam(3), goals:GetParam(4), goals:GetParam(5), goals:GetParam(6), goals:GetParam(7), nil, goals:GetParam(8), goals:GetParam(9), goals:GetParam(10), goals:GetParam(11), nil)
            elseif f2_local0 == 0 then
                local target = goals:GetParam(0)
                local distance = actor:GetDist(target)
                local f2_local1 = goals:GetParam(3)
                local f2_local2 = 0
                local f2_local3 = 0
                if actor:IsFinishAttackCoolTime(f2_local1) and distance <= f2_local2 and actor:IsInsideTarget(target, AI_DIR_CENTER, f2_local3) then
                    goals:AddSubGoal(GOAL_EnemyHandyAttack, goals:GetLife(), target, goals:GetParam(1), goals:GetParam(3), goals:GetParam(4), goals:GetParam(5), goals:GetParam(6), goals:GetParam(7), nil, goals:GetParam(8), goals:GetParam(9), goals:GetParam(10), goals:GetParam(11), nil)
                end
            end
        end
    end
    return GOAL_RESULT_Continue
end
