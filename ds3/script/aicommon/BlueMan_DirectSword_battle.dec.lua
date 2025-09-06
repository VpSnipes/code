RegisterTableGoal(GOAL_BlueMan_DirectSword_battle, "BlueMan_DirectSword_battle")
REGISTER_GOAL_NO_UPDATE(GOAL_BlueMan_DirectSword_battle, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_SideStep", 3)
    actor:SetStringIndexedNumber("Dist_BackStep", 3)
    local probabilities = {}
    local acts = {}
    local f2_local0 = {}
    Common_Clear_Param(probabilities, acts, f2_local0)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    local f2_local1 = actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    actor:GetEventRequest()
    if f2_local1 == 1 and actor:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Kankyaku then
        probabilities[10] = 50
        probabilities[11] = 50
    elseif f2_local1 == 1 and actor:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Torimaki then
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[10] = 40
        probabilities[11] = 40
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) then
        probabilities[20] = 50
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) and distance <= 1 and random <= 40 then
        probabilities[10] = 40
    elseif distance >= 10 then
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[3] = 10
        probabilities[4] = 10
        probabilities[5] = 10
        probabilities[10] = 0
        probabilities[11] = 0
    elseif distance >= 6 then
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[3] = 10
        probabilities[4] = 10
        probabilities[5] = 10
        probabilities[10] = 0
        probabilities[11] = 0
    elseif distance >= 2 then
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[3] = 10
        probabilities[4] = 10
        probabilities[5] = 0
        probabilities[10] = 0
        probabilities[11] = 0
    else
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[3] = 10
        probabilities[4] = 10
        probabilities[5] = 0
        probabilities[10] = 0
        probabilities[11] = 0
    end
    acts[1] = REGIST_FUNC(actor, goals, BlueMan_DirectSword_Act01)
    acts[2] = REGIST_FUNC(actor, goals, BlueMan_DirectSword_Act02)
    acts[3] = REGIST_FUNC(actor, goals, BlueMan_DirectSword_Act03)
    acts[4] = REGIST_FUNC(actor, goals, BlueMan_DirectSword_Act04)
    acts[5] = REGIST_FUNC(actor, goals, BlueMan_DirectSword_Act05)
    acts[10] = REGIST_FUNC(actor, goals, BlueMan_DirectSword_Act10)
    acts[11] = REGIST_FUNC(actor, goals, BlueMan_DirectSword_Act11)
    acts[20] = REGIST_FUNC(actor, goals, BlueMan_DirectSword_Act20)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, BlueMan_DirectSword_ActAfter_AdjustSpace), f2_local0)
end

function BlueMan_DirectSword_Act01(arg0, goals, _)
    local f3_local0 = 6.5 - arg0:GetMapHitRadius(TARGET_SELF)
    local f3_local1 = 6.5 - arg0:GetMapHitRadius(TARGET_SELF) + 1.5
    local f3_local2 = 6.5 - arg0:GetMapHitRadius(TARGET_SELF) + 5
    local f3_local3 = 60
    local f3_local4 = 0
    local f3_local5 = 5
    local f3_local6 = 5
    Approach_Act_Flex(arg0, goals, f3_local0, f3_local1, f3_local2, f3_local3, f3_local4, f3_local5, f3_local6)
    local action = 3000
    local f3_local7 = 3001
    local success_distance = 5.5 - arg0:GetMapHitRadius(TARGET_SELF) + 1
    local f3_local8 = 2 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 1.5
    local front_decision_angle = 20
    if arg0:GetRandam_Int(1, 100) <= 30 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action, TARGET_ENE_0, f3_local8, turn_time_before, front_decision_angle, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local7, TARGET_ENE_0, f3_local8, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BlueMan_DirectSword_Act02(actor, goals, _)
    local f4_local0 = 4.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f4_local1 = 4.5 - actor:GetMapHitRadius(TARGET_SELF) + 1.5
    local f4_local2 = 4.5 - actor:GetMapHitRadius(TARGET_SELF) + 5
    local f4_local3 = 60
    local f4_local4 = 0
    local f4_local5 = 5
    local f4_local6 = 5
    Approach_Act_Flex(actor, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    local action0 = 3002
    local action1 = 3003
    local f4_local7 = 3004
    local success_distance0 = 5.5 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local success_distance1 = 4.5 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f4_local8 = 2 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 1.5
    local front_decision_angle = 20
    local random = actor:GetRandam_Int(1, 100)
    if random <= 10 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action0, TARGET_ENE_0, f4_local8, turn_time_before, front_decision_angle, 0, 0)
    elseif random <= 60 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, f4_local8, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f4_local7, TARGET_ENE_0, f4_local8, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BlueMan_DirectSword_Act03(actor, goals, _)
    local f5_local0 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f5_local1 = 5.5 - actor:GetMapHitRadius(TARGET_SELF) + 1.5
    local f5_local2 = 5.5 - actor:GetMapHitRadius(TARGET_SELF) + 5
    local f5_local3 = 60
    local f5_local4 = 0
    local f5_local5 = 5
    local f5_local6 = 5
    Approach_Act_Flex(actor, goals, f5_local0, f5_local1, f5_local2, f5_local3, f5_local4, f5_local5, f5_local6)
    local f5_local7 = 3005
    local f5_local8 = 2 - actor:GetMapHitRadius(TARGET_SELF)
    local f5_local9 = 1.5
    local f5_local10 = 20
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f5_local7, TARGET_ENE_0, f5_local8, f5_local9, f5_local10, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BlueMan_DirectSword_Act04(actor, goals, _)
    local f6_local0 = 2 - actor:GetMapHitRadius(TARGET_SELF)
    local f6_local1 = 2 - actor:GetMapHitRadius(TARGET_SELF) + 1.5
    local f6_local2 = 2 - actor:GetMapHitRadius(TARGET_SELF) + 5
    local f6_local3 = 60
    local f6_local4 = 0
    local f6_local5 = 5
    local f6_local6 = 5
    Approach_Act_Flex(actor, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    local f6_local7 = 3007
    local f6_local8 = 2 - actor:GetMapHitRadius(TARGET_SELF)
    local f6_local9 = 1.5
    local f6_local10 = 20
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f6_local7, TARGET_ENE_0, f6_local8, f6_local9, f6_local10, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BlueMan_DirectSword_Act05(actor, goals, _)
    local f7_local0 = 10.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f7_local1 = 10.5 - actor:GetMapHitRadius(TARGET_SELF) + 1.5
    local f7_local2 = 10.5 - actor:GetMapHitRadius(TARGET_SELF) + 5
    local f7_local3 = 60
    local f7_local4 = 0
    local f7_local5 = 5
    local f7_local6 = 5
    Approach_Act_Flex(actor, goals, f7_local0, f7_local1, f7_local2, f7_local3, f7_local4, f7_local5, f7_local6)
    local f7_local7 = 3008
    local f7_local8 = 2 - actor:GetMapHitRadius(TARGET_SELF)
    local f7_local9 = 1.5
    local f7_local10 = 20
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f7_local7, TARGET_ENE_0, f7_local8, f7_local9, f7_local10, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BlueMan_DirectSword_Act10(arg0, goals, _)
    local f8_local0 = 12
    if arg0:GetDist(TARGET_ENE_0) >= 10 then
        Approach_Act(arg0, goals, 10, f8_local0, Odds_Guard, 3)
    end
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 5, TARGET_ENE_0, 10, TARGET_ENE_0, true, -1)
end

function BlueMan_DirectSword_Act11(actor, goals, _)
    local random = actor:GetRandam_Int(0, 1)
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, 4, TARGET_ENE_0, random, actor:GetRandam_Int(30, 45), true, true, -1)
end

function BlueMan_DirectSword_Act20(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BlueMan_DirectSword_ActAfter_AdjustSpace(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AfterAttackAct, 3)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, arg1, goals)
    if arg1:IsLadderAct(TARGET_SELF) then
        return false
    else
        local f14_local0 = 2.6
        local f14_local1 = 75
        if GuardBreak_Act(arg1, goals, f14_local0, f14_local1) then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3003, TARGET_ENE_0, DIST_Middle, 0, -1)
            return true
        else
            local f14_local2 = 4.5
            local f14_local3 = 40
            if Damaged_Act(arg1, goals, f14_local2, f14_local3) then
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 5)
                return true
            else
                return false
            end
        end
    end
end

RegisterTableGoal(GOAL_BlueMan_DirectSword_AfterAttackAct, "BlueMan_DirectSword_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_BlueMan_DirectSword_AfterAttackAct, true)

Goal.Activate = function (_, actor, goals)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetToTargetAngle(TARGET_ENE_0)
    actor:SetStringIndexedNumber("DistMin_AAA", 2)
    actor:SetStringIndexedNumber("DistMax_AAA", 7)
    actor:SetStringIndexedNumber("BaseDir_AAA", AI_DIR_TYPE_F)
    actor:SetStringIndexedNumber("Angle_AAA", 360)
    actor:SetStringIndexedNumber("DistMin_Inter_AAA", 1)
    actor:SetStringIndexedNumber("DistMax_Inter_AAA", 10)
    actor:SetStringIndexedNumber("BaseAng_Inter_AAA", 0)
    actor:SetStringIndexedNumber("Ang_Inter_AAA", 180)
    if distance >= 5 then
        actor:SetStringIndexedNumber("Odds_NoAct_AAA", 30)
        actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 30)
        actor:SetStringIndexedNumber("Odds_Back_AAA", 20)
        actor:SetStringIndexedNumber("Odds_Backstep_AAA", 13)
        actor:SetStringIndexedNumber("Odds_Sidestep_AAA", 7)
    elseif distance >= 2 then
        actor:SetStringIndexedNumber("Odds_NoAct_AAA", 30)
        actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 30)
        actor:SetStringIndexedNumber("Odds_Back_AAA", 20)
        actor:SetStringIndexedNumber("Odds_Backstep_AAA", 13)
        actor:SetStringIndexedNumber("Odds_Sidestep_AAA", 7)
    else
        actor:SetStringIndexedNumber("Odds_NoAct_AAA", 30)
        actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 30)
        actor:SetStringIndexedNumber("Odds_Back_AAA", 20)
        actor:SetStringIndexedNumber("Odds_Backstep_AAA", 13)
        actor:SetStringIndexedNumber("Odds_Sidestep_AAA", 7)
    end
    goals:AddSubGoal(GOAL_COMMON_AfterAttackAct, 10)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end
