RegisterTableGoal(GOAL_Mimic_212000_Battle, "GOAL_Mimic_212000_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_Mimic_212000_Battle, true)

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
    actor:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 3152)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    local f2_local1 = actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    actor:GetEventRequest()
    if actor:HasSpecialEffectId(TARGET_SELF, 5405) == true then
        actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 3152)
        goals:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_NONE, 0, 0, 0)
    elseif f2_local1 == 1 and actor:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Kankyaku then
        probabilities[10] = 50
        probabilities[11] = 50
    elseif f2_local1 == 1 and actor:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Torimaki then
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[10] = 40
        probabilities[11] = 40
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 210) then
        probabilities[20] = 10
    elseif distance >= 6 then
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[3] = 30
        probabilities[4] = 0
        probabilities[20] = 1
    elseif distance >= 2 then
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[3] = 0
        probabilities[4] = 20
        probabilities[20] = 1
    else
        probabilities[1] = 20
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 30
        probabilities[20] = 1
    end
    probabilities[1] = SetCoolTime(actor, goals, 3000, 12, probabilities[1], 1)
    probabilities[2] = SetCoolTime(actor, goals, 3002, 12, probabilities[2], 1)
    probabilities[3] = SetCoolTime(actor, goals, 3003, 12, probabilities[3], 1)
    probabilities[4] = SetCoolTime(actor, goals, 3004, 18, probabilities[4], 1)
    acts[1] = REGIST_FUNC(actor, goals, Mimic_212000_Act01)
    acts[2] = REGIST_FUNC(actor, goals, Mimic_212000_Act02)
    acts[3] = REGIST_FUNC(actor, goals, Mimic_212000_Act03)
    acts[4] = REGIST_FUNC(actor, goals, Mimic_212000_Act04)
    acts[10] = REGIST_FUNC(actor, goals, Mimic_212000_Act10)
    acts[11] = REGIST_FUNC(actor, goals, Mimic_212000_Act11)
    acts[20] = REGIST_FUNC(actor, goals, Mimic_212000_Act20)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, Mimic_212000_ActAfter_AdjustSpace), f2_local0)
end

function Mimic_212000_Act01(actor, goals, _)
    local f3_local0 = 4.3 - actor:GetMapHitRadius(TARGET_SELF)
    local f3_local1 = 4.3 - actor:GetMapHitRadius(TARGET_SELF)
    local f3_local2 = 4.3 - actor:GetMapHitRadius(TARGET_SELF)
    local f3_local3 = 100
    local f3_local4 = 0
    local f3_local5 = 5
    local f3_local6 = 2
    Approach_Act_Flex(actor, goals, f3_local0, f3_local1, f3_local2, f3_local3, f3_local4, f3_local5, f3_local6)
    local action = 3000
    local f3_local7 = 3001
    local success_distance = 5 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f3_local8 = 5 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 1.5
    local front_decision_angle = 180
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local7, TARGET_ENE_0, f3_local8, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function Mimic_212000_Act02(actor, goals, _)
    local f4_local0 = 4 - actor:GetMapHitRadius(TARGET_SELF)
    local f4_local1 = 4 - actor:GetMapHitRadius(TARGET_SELF)
    local f4_local2 = 4 - actor:GetMapHitRadius(TARGET_SELF)
    local f4_local3 = 100
    local f4_local4 = 0
    local f4_local5 = 5
    local f4_local6 = 2
    Approach_Act_Flex(actor, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    local f4_local7 = 3002
    local f4_local8 = 5 - actor:GetMapHitRadius(TARGET_SELF)
    local f4_local9 = 1.5
    local f4_local10 = 180
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f4_local7, TARGET_ENE_0, f4_local8, f4_local9, f4_local10, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function Mimic_212000_Act03(actor, goals, _)
    local f5_local0 = 9 - actor:GetMapHitRadius(TARGET_SELF)
    local f5_local1 = 9 - actor:GetMapHitRadius(TARGET_SELF)
    local f5_local2 = 9 - actor:GetMapHitRadius(TARGET_SELF)
    local f5_local3 = 100
    local f5_local4 = 0
    local f5_local5 = 5
    local f5_local6 = 2
    Approach_Act_Flex(actor, goals, f5_local0, f5_local1, f5_local2, f5_local3, f5_local4, f5_local5, f5_local6)
    local f5_local7 = 3003
    local f5_local8 = 1.5
    local f5_local9 = 120
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f5_local7, TARGET_ENE_0, DistToAtt, f5_local8, f5_local9, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function Mimic_212000_Act04(actor, goals, _)
    local f6_local0 = 3 - actor:GetMapHitRadius(TARGET_SELF)
    local f6_local1 = 3 - actor:GetMapHitRadius(TARGET_SELF)
    local f6_local2 = 3 - actor:GetMapHitRadius(TARGET_SELF)
    local f6_local3 = 100
    local f6_local4 = 0
    local f6_local5 = 5
    local f6_local6 = 2
    Approach_Act_Flex(actor, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    local f6_local7 = 3004
    local f6_local8 = 1.5
    local f6_local9 = 120
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f6_local7, TARGET_ENE_0, DistToAtt, f6_local8, f6_local9, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function Mimic_212000_Act10(arg0, goals, _)
    local f7_local0 = 12
    if arg0:GetDist(TARGET_ENE_0) >= 10 then
        Approach_Act(arg0, goals, 10, f7_local0, Odds_Guard, 3)
    end
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 5, TARGET_ENE_0, 10, TARGET_ENE_0, true, -1)
end

function Mimic_212000_Act11(actor, goals, _)
    local random = actor:GetRandam_Int(0, 1)
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, 4, TARGET_ENE_0, random, actor:GetRandam_Int(30, 45), true, true, -1)
end

function Mimic_212000_Act20(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, 0, 0, 0)
end

function Mimic_212000_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, arg1, goals)
    if arg1:IsInterupt(INTERUPT_Damaged) and arg1:HasSpecialEffectId(TARGET_SELF, 11700) == true then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.1, 3010, TARGET_ENE_0, 999, 0, 0)
        return true
    else
        return false
    end
end

RegisterTableGoal(GOAL_Mimic_212000_AfterAttackAct, "Mimic_212000_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_Mimic_212000_AfterAttackAct, true)

Goal.Activate = function (_, actor, goals)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetToTargetAngle(TARGET_ENE_0)
    actor:SetStringIndexedNumber("DistMin_AAA", 2)
    actor:SetStringIndexedNumber("DistMax_AAA", 7)
    actor:SetStringIndexedNumber("BaseDir_AAA", AI_DIR_TYPE_F)
    actor:SetStringIndexedNumber("Angle_AAA", 180)
    actor:SetStringIndexedNumber("DistMin_Inter_AAA", 3)
    actor:SetStringIndexedNumber("DistMax_Inter_AAA", 8)
    actor:SetStringIndexedNumber("BaseAng_Inter_AAA", 0)
    actor:SetStringIndexedNumber("Ang_Inter_AAA", 180)
    if distance >= 5 then
        actor:SetStringIndexedNumber("Odds_NoAct_AAA", 10)
        actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 10)
    elseif distance >= 2 then
        actor:SetStringIndexedNumber("Odds_NoAct_AAA", 20)
        actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 10)
        actor:SetStringIndexedNumber("Odds_Back_AAA", 10)
    else
        actor:SetStringIndexedNumber("Odds_NoAct_AAA", 10)
        actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 0)
        actor:SetStringIndexedNumber("Odds_Back_AAA", 0)
    end
    goals:AddSubGoal(GOAL_COMMON_AfterAttackAct, 3)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end
