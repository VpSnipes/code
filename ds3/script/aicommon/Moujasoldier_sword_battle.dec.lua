RegisterTableGoal(GOAL_MoujaSoldier_bowsword_110020_Battle, "MoujaSoldierbowsword")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_MoujaSoldier_bowsword_110020_Battle, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    local probabilities = {}
    local acts = {}
    local f2_local0 = {}
    Common_Clear_Param(probabilities, acts, f2_local0)
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_SideStep", 2.7 + 1)
    actor:SetStringIndexedNumber("Dist_BackStep", 2.5 + 1)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetEventRequest()
    actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    if actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer) == 1 and actor:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Torimaki then
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 5, TARGET_ENE_0, actor:GetDistParam(DIST_Middle), TARGET_ENE_0, true, -1)
        goals:AddSubGoal(GOAL_COMMON_NonspinningAttack, 10, 1310, TARGET_ENE_0, DIST_None)
    elseif actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer) == 1 and actor:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Kankyaku then
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 5, TARGET_ENE_0, actor:GetDistParam(DIST_Middle), TARGET_ENE_0, true, -1)
        goals:AddSubGoal(GOAL_COMMON_NonspinningAttack, 10, 1310, TARGET_ENE_0, DIST_None)
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) then
        probabilities[7] = 100
    elseif actor:IsLadderAct(TARGET_ENE_0) then
        probabilities[5] = 100
    elseif actor:GetDistParam(DIST_Far) < distance then
        probabilities[5] = 5
        probabilities[6] = 100
    elseif actor:GetDistParam(DIST_Middle) < distance then
        probabilities[1] = 60
        probabilities[3] = 20
        probabilities[4] = 30
        probabilities[6] = 30
    elseif actor:GetDistParam(DIST_Near) < distance then
        probabilities[1] = 65
        probabilities[3] = 10
        probabilities[4] = 30
        probabilities[5] = 10
        probabilities[6] = 30
    else
        probabilities[1] = 65
        probabilities[3] = 10
        probabilities[4] = 30
        probabilities[5] = 10
    end
    acts[1] = REGIST_FUNC(actor, goals, MoujaSoldierBowSword_Act01)
    acts[3] = REGIST_FUNC(actor, goals, MoujaSoldierBowSword_Act03)
    acts[4] = REGIST_FUNC(actor, goals, MoujaSoldierBowSword_Act04)
    acts[5] = REGIST_FUNC(actor, goals, MoujaSoldierBowSword_Act05)
    acts[6] = REGIST_FUNC(actor, goals, MoujaSoldierBowSword_Act06)
    acts[7] = REGIST_FUNC(actor, goals, MoujaSoldierBowSword_Act07)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, MoujaSoldierBowSword_ActAfter_AdjustSpace), f2_local0)
end

function MoujaSoldierBowSword_Act01(actor, goals, _)
    local action0 = 3000
    local action1 = 3001
    local f3_local0 = 3002
    local f3_local1 = 50
    local f3_local2 = 50
    local random0 = actor:GetRandam_Int(0, 99)
    local random1 = actor:GetRandam_Int(0, 99)
    local success_distance0 = 2.9 - actor:GetMapHitRadius(TARGET_SELF)
    local success_distance1 = 2.9 - actor:GetMapHitRadius(TARGET_SELF)
    local f3_local3 = 3.4 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 90
    local f3_local4 = 2.1 - actor:GetMapHitRadius(TARGET_SELF)
    local f3_local5 = 2.1 - actor:GetMapHitRadius(TARGET_SELF)
    local f3_local6 = 0
    if f3_local4 <= actor:GetDist(TARGET_ENE_0) then
        Approach_Act(actor, goals, f3_local4, f3_local5, f3_local6, 3)
    end
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
    if random0 < f3_local1 then
        if random1 < f3_local2 then
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local0, TARGET_ENE_0, f3_local3, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, success_distance1, 0, 0)
        end
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function MoujaSoldierBowSword_Act03(arg0, goals, _)
    local f4_local0 = 3005
    local f4_local1 = 3.4 - arg0:GetMapHitRadius(TARGET_SELF)
    local f4_local2 = 0
    local f4_local3 = 90
    local f4_local4 = 2.2 - arg0:GetMapHitRadius(TARGET_SELF)
    local f4_local5 = 2.2 - arg0:GetMapHitRadius(TARGET_SELF)
    local f4_local6 = 0
    if f4_local4 <= arg0:GetDist(TARGET_ENE_0) then
        Approach_Act(arg0, goals, f4_local4, f4_local5, f4_local6, 3)
    end
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f4_local0, TARGET_ENE_0, f4_local1, f4_local2, f4_local3)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function MoujaSoldierBowSword_Act04(arg0, goals, _)
    local f5_local0 = 3006
    local f5_local1 = 3.4 - arg0:GetMapHitRadius(TARGET_SELF)
    local f5_local2 = 0
    local f5_local3 = 90
    local f5_local4 = 2.2 - arg0:GetMapHitRadius(TARGET_SELF)
    local f5_local5 = 2.2 - arg0:GetMapHitRadius(TARGET_SELF)
    local f5_local6 = 0
    if f5_local4 <= arg0:GetDist(TARGET_ENE_0) then
        Approach_Act(arg0, goals, f5_local4, f5_local5, f5_local6, 3)
    end
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f5_local0, TARGET_ENE_0, f5_local1, f5_local2, f5_local3)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function MoujaSoldierBowSword_Act05(actor, goals, _)
    local f6_local0 = 3006
    local f6_local1 = 3005
    local f6_local2 = 100
    local random = actor:GetRandam_Int(0, 99)
    local f6_local3 = 2.2 - actor:GetMapHitRadius(TARGET_SELF)
    local f6_local4 = 3.4 - actor:GetMapHitRadius(TARGET_SELF)
    local f6_local5 = 0
    local f6_local6 = 90
    local f6_local7 = 0
    local f6_local8 = 90
    local f6_local9 = 2.2 - actor:GetMapHitRadius(TARGET_SELF)
    local f6_local10 = 2.2 - actor:GetMapHitRadius(TARGET_SELF)
    local f6_local11 = 0
    if f6_local9 <= actor:GetDist(TARGET_ENE_0) then
        Approach_Act(actor, goals, f6_local9, f6_local10, f6_local11, 3)
    end
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f6_local0, TARGET_ENE_0, f6_local3, f6_local5, f6_local6, 0, 0)
    if random < f6_local2 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f6_local1, TARGET_ENE_0, f6_local4, f6_local7, f6_local8, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function MoujaSoldierBowSword_Act06(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_NonspinningAttack, 10, 1310, TARGET_ENE_0, DIST_None)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function MoujaSoldierBowSword_Act07(_, goals, _)
    local font_decision_angle = 30
    goals:AddSubGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, font_decision_angle)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function MoujaSoldierBowSword_ActAfter_AdjustSpace(_, goals, _)
    goals:AddSubGoal(GOAL_MoujaSoldier_bowsword_110020_AfterAttackAct, 10)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.MoujaSoldier_bowSword_110020_InterAct = function (arg0, goals, arg2, arg3, arg4, arg5, arg6, success_if_impossible)
    if arg0:GetDist(target) < arg4 and arg0:GetRandam_Int(0, 99) < arg3 then
        local f11_local0 = {arg5, arg6}
        goals:ClearSubGoal()
        if SelectOddsIndex(arg0, f11_local0) == 1 then
            goals:AddSubGoal(GOAL_COMMON_StepSafety, arg2, -1, arg0:GetRandam_Int(0, 99), arg0:GetRandam_Int(0, 99), arg0:GetRandam_Int(0, 99), TARGET_ENE_0, 4, 0, success_if_impossible)
        else
            goals:AddSubGoal(GOAL_COMMON_Guard, arg2, 9910, TARGET_ENE_0, true, 1)
        end
    end
end

Goal.Interrupt_GuardBreak = function (_, arg1, goals)
    local f12_local0 = 10
    local f12_local1 = 100
    local f12_local2 = 0
    local f12_local3 = 0
    local f12_local4 = 0
    local f12_local5 = 0
    local f12_local6 = false
    if arg1:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Attack and arg1:GetRandam_Int(0, 99) < 25 then
        if arg1:GetTeamRecordCount(110000 + 2500 + 3000, TARGET_ENE_0, 0) > 0 and arg1:GetTeamRecordCount(110000 + 2500 + 3001, TARGET_ENE_0, 0) > 0 then
        else
            goals:ClearSubGoal()
            if arg1:GetRandam_Int(0, 99) < 50 then
                local f12_local7 = 0 + 1.5
                local f12_local8 = goals:AddSubGoal(GOAL_EnemyBeforeAttack, 5, TARGET_ENE_0, TARGET_SELF, 3000, f12_local7, f12_local0, f12_local1, f12_local2, f12_local3, f12_local4, f12_local5, f12_local6)
                f12_local8:AddGoalScopedTeamRecord(110000 + 2500 + 3001, TARGET_ENE_0, 0)
                f12_local8 = goals:AddSubGoal(GOAL_EnemyMultiAttack, 20, TARGET_ENE_0, 0, 3000)
                f12_local8:AddGoalScopedTeamRecord(110000 + 2500 + 3000, TARGET_ENE_0, 0)
            else
                local f12_local7 = 0 + 1.5
                local f12_local8 = goals:AddSubGoal(GOAL_EnemyBeforeAttack, 5, TARGET_ENE_0, TARGET_SELF, 3000, f12_local7, f12_local0, f12_local1, f12_local2, f12_local3, f12_local4, f12_local5, f12_local6)
                f12_local8:AddGoalScopedTeamRecord(110000 + 2500 + 3001, TARGET_ENE_0, 0)
                f12_local8 = goals:AddSubGoal(GOAL_MoujaSoldierCommon_ApproachAndAttack, 10, 3006, 9999999, 9999999, 0, 0, true, true)
                f12_local8:AddGoalScopedTeamRecord(110000 + 2500 + 3000, TARGET_ENE_0, 0)
            end
        end
    end
end

Goal.Interrupt_FindAttack = function (arg0, arg1, arg2)
    arg1:GetHpRate(TARGET_SELF)
    arg0.MoujaSoldier_bowSword_110020_InterAct(arg1, arg2, 2, 30, 2.5, 100, 0, true)
end

Goal.Interrupt_Damaged = function (arg0, arg1, arg2)
    arg1:GetHpRate(TARGET_SELF)
    arg0.MoujaSoldier_bowSword_110020_InterAct(arg1, arg2, 2, 50, 3.5, 100, 0, true)
end

Goal.Interrupt_Shoot = function (arg0, arg1, arg2)
    arg0.MoujaSoldier_bowSword_110020_InterAct(arg1, arg2, 2, 30, 3.5, 100, 0, true)
end

Goal.Interrupt_ReboundByOpponentGuard = function (arg0, arg1, arg2)
    arg0.MoujaSoldier_bowSword_110020_InterAct(arg1, arg2, 2, 30, 3.5, 100, 0, true)
end

RegisterTableGoal(GOAL_MoujaSoldier_bowsword_110020_AfterAttackAct, "GOAL_MoujaSoldier_bowsword_110020_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_MoujaSoldier_bowsword_110020_AfterAttackAct, true)

Goal.Activate = function (_, actor, goals)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetToTargetAngle(TARGET_ENE_0)
    actor:SetStringIndexedNumber("DistMin_AAA", -999)
    actor:SetStringIndexedNumber("DistMax_AAA", 10)
    actor:SetStringIndexedNumber("BaseDir_AAA", AI_DIR_TYPE_F)
    actor:SetStringIndexedNumber("Angle_AAA", 180)
    actor:SetStringIndexedNumber("DistMin_Inter_AAA", 0)
    actor:SetStringIndexedNumber("DistMax_Inter_AAA", 10)
    actor:SetStringIndexedNumber("BaseAng_Inter_AAA", 0)
    actor:SetStringIndexedNumber("Ang_Inter_AAA", 180)
    if distance >= 6 then
        actor:SetStringIndexedNumber("Odds_NoAct_AAA", 20)
        actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 20)
    elseif distance >= 3 then
        actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 80)
        actor:SetStringIndexedNumber("Odds_Sidestep_AAA", 20)
    else
        actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 100)
        actor:SetStringIndexedNumber("Odds_Backstep_AAA", 15)
        actor:SetStringIndexedNumber("Odds_Sidestep_AAA", 20)
        actor:SetStringIndexedNumber("Odds_BsAndSide_AAA", 30)
    end
    goals:AddSubGoal(GOAL_COMMON_AfterAttackAct, 10)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end
