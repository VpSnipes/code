local f0_local0 = {f0_local1, f0_local2, f0_local3}
local f0_local1 = 10
local f0_local2 = 4
local f0_local3 = 15
f0_local3 = 0

function Select_ListIndex_For_EnemyCommonSubGoal(actor, arg1)
    for i = 0, table.getn(arg1), 1 - 1 do
        local i = i + arg1[random]
    end
    local random = actor:GetRandam_Int(0, i)
    for j = 0, table.getn(arg1), 1 - 1 do
        local j = arg1[f1_local2] + j
        if random < j and 0 < arg1[f1_local2] then
            return f1_local2
        end
    end
    return -1


end

function Get_AnimOffset_For_EnemyCommonSubGoal(arg0, arg1)
    if arg1 == -1 then
        return -1
    elseif arg0:HasSpecialEffectId(TARGET_SELF, 5404) then
        arg1 = arg1 - 1000000
    elseif arg0:HasSpecialEffectId(TARGET_SELF, 5405) then
        arg1 = arg1 - 2000000
    elseif arg0:HasSpecialEffectId(TARGET_SELF, 5406) then
        arg1 = arg1 - 3000000
    elseif arg0:HasSpecialEffectId(TARGET_SELF, 5407) then
        arg1 = arg1 - 4000000
    else
    end
    return arg1
end

RegisterTableGoal(GOAL_EnemyCommonSubGoal_Attack, "EnemyCommonSubGoal_Attack")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyCommonSubGoal_Attack, true)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyMultiAttack, 0, "?U??1", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyMultiAttack, 1, "?U??2", 1)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyMultiAttack, 2, "?U??3", 2)

Goal.Activate = function (_, arg1, goals)
    local action0 = Get_AnimOffset_For_EnemyCommonSubGoal(arg1, goals:GetParam(0))
    local action1 = Get_AnimOffset_For_EnemyCommonSubGoal(arg1, goals:GetParam(1))
    local f3_local0 = Get_AnimOffset_For_EnemyCommonSubGoal(arg1, goals:GetParam(2))
    local target = goals:GetParam(3)
    local f3_local1 = goals:GetParam(4)
    local f3_local2 = goals:GetParam(5)
    if target == -1 then
        target = TARGET_ENE_0
    end
    if f3_local1 == -1 then
        f3_local1 = 50
    end
    if f3_local2 == -1 then
        f3_local2 = 50
    end
    if -1 == attackIndex1 then
        print("?????? ?U??ID?????????????? ??????")
    elseif f3_local1 < arg1:GetRandam_Int(1, 100) or action1 == -1 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action0, target, GET_SUCCESS_DIST(action0), 0, 0)
    elseif f3_local2 < arg1:GetRandam_Int(1, 100) or f3_local0 == -1 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, target, GET_SUCCESS_DIST(action0), 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, target, GET_SUCCESS_DIST(action1), 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, target, GET_SUCCESS_DIST(action0), 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, target, GET_SUCCESS_DIST(f3_local0), 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local0, target, GET_SUCCESS_DIST(f3_local0), 0, 0)
    end
end

Goal.Update = function (_, _, arg2)
    if arg2:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    else
        return GOAL_RESULT_Continue
    end
end

RegisterTableGoal(GOAL_EnemyCommonSubGoal_AfterAttack, "EnemyCommonSubGoal_AfterAttack")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyCommonSubGoal_AfterAttack, true)

Goal.Activate = function (_, arg1, goals)
    local f5_local0 = nil
    if arg1:GetDist(TARGET_ENE_0) < 2.5 then
        f5_local0 = REG0
    else
        f5_local0 = f0_local0
    end
    local action = 9910
    local f5_local1 = Select_ListIndex_For_PriestSoldier_115000(arg1, f5_local0)
    if f5_local1 == 1 then
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 5, TARGET_ENE_0, distLeave, TARGET_ENE_0, true, action)
    elseif f5_local1 == 2 then
        goals:AddSubGoal(GOAL_EnemyCommonSubGoal_SideWalk, 10, arg1:GetRandam_Int(2, 3), action)
    end
end

Goal.Update = function (_, _, arg2)
    if arg2:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    else
        return GOAL_RESULT_Continue
    end
end

RegisterTableGoal(GOAL_EnemyCommonSubGoal_ApproachAct, "EnemyCommonSubGoal_ApproachAct")
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyMultiAttack, 5, "?K?[?h?m??", 5)

Goal.Activate = function (_, arg1, goals)
    Get_AnimOffset_For_EnemyCommonSubGoal(arg1, goals:GetParam(0))
    local movement_target = goals:GetParam(1)
    local distance = goals:GetParam(2)
    local f7_local0 = goals:GetParam(3)
    local f7_local1 = goals:GetParam(4)
    local f7_local2 = goals:GetParam(5)
    local f7_local3 = goals:GetParam(6)
    if movement_target == -1 then
        movement_target = TARGET_ENE_0
    end
    if -1 == turnTarget then
        turnTarget = TARGET_ENE_0
    end
    if distance == -1 then
        distance = 0
    end
    if f7_local0 == -1 then
        f7_local0 = 4
    end
    if f7_local1 == -1 then
    end
    if f7_local2 == -1 then
        f7_local2 = 80
    end
    if f7_local3 == -1 then
        f7_local3 = 0
    end
    local is_walking = true
    if distance + f7_local0 < arg1:GetDist(TARGET_ENE_0) and arg1:GetRandam_Int(1, 100) < f7_local2 then
        is_walking = false
    end
    local action = -1
    if is_walking == true and arg1:GetRandam_Int(1, 100) <= f7_local3 then
        action = 9910
    end
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, movement_target, distance, TARGET_SELF, is_walking, action)
end

RegisterTableGoal(GOAL_EnemyCommonSubGoal_LeaveTarget, "EnemyCommonSubGoal_LeaveTarget")

Goal.Activate = function (_, actor, goals)
    local f8_local0 = goals:GetParam(0)
    local distance0 = goals:GetParam(1)
    local distance1 = actor:GetDist(TARGET_ENE_0)
    local action = -1
    if actor:GetRandam_Int(1, 100) < goals:GetParam(2) then
        action = 9910
    end
    if f8_local0 == 0 then
        local f8_local1 = goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 5, TARGET_ENE_0, distance0, TARGET_ENE_0, true, action)
        f8_local1:SetTargetRange(0, distance1 / 2, distance1 + 20)
    else
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 5, TARGET_ENE_0, distance0, TARGET_SELF, false, -1)
    end
end

RegisterTableGoal(GOAL_EnemyCommonSubGoal_SideWalk, "EnemyCommonSubGoal_SideWalk")
REGISTER_GOAL_NO_SUB_GOAL(EnemyCommonSubGoal_SideWalk, true)

Goal.Activate = function (_, actor, goals)
    local f9_local0 = goals:GetParam(0)
    actor:GetDist(TARGET_ENE_0)
    local f9_local1 = false
    local f9_local2 = actor:GetTeamRecordCount(COORDINATE_TYPE_SideWalk_L, TARGET_ENE_0, 5)
    local f9_local3 = actor:GetTeamRecordCount(COORDINATE_TYPE_SideWalk_R, TARGET_ENE_0, 5)
    local f9_local4 = -1
    if actor:GetRandam_Int(1, 100) < goals:GetParam(1) then
        f9_local4 = 9910
    end
    if f9_local0 == 2 then
        if f9_local2 < 1 or f9_local1 == true then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(2, 3), TARGET_ENE_0, SIDEWAY_MOVE_LEFT, actor:GetRandam_Int(30, 60), true, true, f9_local4)
            local f9_local5 = goals:GetLatestAddGoalFunc()
            f9_local5:AddGoalScopedTeamRecord(COORDINATE_TYPE_SideWalk_L, TARGET_ENE_0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(2, 3), TARGET_ENE_0, SIDEWAY_MOVE_RIGHT, actor:GetRandam_Int(30, 60), true, true, f9_local4)
            local f9_local5 = goals:GetLatestAddGoalFunc()
            f9_local5:AddGoalScopedTeamRecord(COORDINATE_TYPE_SideWalk_R, TARGET_ENE_0, 0)
        end
    elseif f9_local0 == 3 then
        if f9_local3 < 1 or f9_local1 == true then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(2, 3), TARGET_ENE_0, SIDEAY_MOVE_RIGHT, actor:GetRandam_Int(30, 60), true, true, f9_local4)
            local f9_local5 = goals:GetLatestAddGoalFunc()
            f9_local5:AddGoalScopedTeamRecord(COORDINATE_TYPE_SideWalk_R, TARGET_ENE_0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(2, 3), TARGET_ENE_0, SIDEWAY_MOVE_LEFT, actor:GetRandam_Int(30, 60), true, true, f9_local4)
            local f9_local5 = goals:GetLatestAddGoalFunc()
            f9_local5:AddGoalScopedTeamRecord(COORDINATE_TYPE_SideWalk_L, TARGET_ENE_0, 0)
        end
    end
end

Goal.Update = function (_, _, arg2)
    if arg2:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    else
        return GOAL_RESULT_Continue
    end
end
