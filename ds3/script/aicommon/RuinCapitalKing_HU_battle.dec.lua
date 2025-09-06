RegisterTableGoal(GOAL_RuinCapitalKing_HU_Battle, "GOAL_RuinCapitalKing_HU_Battle")
REGISTER_GOAL_NO_UPDATE(GOAL_RuinCapitalKing_HU_Battle, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_SideStep", 5)
    actor:SetStringIndexedNumber("Dist_BackStep", 5)
    local probabilities = {}
    local acts = {}
    local f2_local0 = {}
    Common_Clear_Param(probabilities, acts, f2_local0)
    actor:AddObserveChrDmySphere(0, TARGET_ENE_0, 103, 1.5)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    actor:GetEventRequest()
    if actor:IsInsideObserve(0) then
        probabilities[5] = 100
    else
        if distance >= 30 then
            probabilities[1] = 25
            probabilities[2] = 25
            probabilities[3] = 100
            probabilities[5] = 100
        elseif distance >= 10 then
            probabilities[1] = 50
            probabilities[2] = 50
            probabilities[3] = 100
            probabilities[5] = 100
        elseif distance >= 5 then
            probabilities[1] = 100
            probabilities[2] = 100
            probabilities[3] = 100
            probabilities[5] = 100
            probabilities[6] = 100
            probabilities[7] = 100
        elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 90) then
            probabilities[6] = 100
        elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 90) then
            probabilities[7] = 100
        elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) then
            probabilities[6] = 100
            probabilities[7] = 100
        else
            probabilities[2] = 100
            probabilities[4] = 100
        end
        if actor:GetAttackPassedTime(3006) <= 30 then
            probabilities[5] = 0
        else
            probabilities[5] = 100
        end
    end
    acts[1] = REGIST_FUNC(actor, goals, RuinCapitalKing_HU_Act01)
    acts[2] = REGIST_FUNC(actor, goals, RuinCapitalKing_HU_Act02)
    acts[3] = REGIST_FUNC(actor, goals, RuinCapitalKing_HU_Act03)
    acts[4] = REGIST_FUNC(actor, goals, RuinCapitalKing_HU_Act04)
    acts[5] = REGIST_FUNC(actor, goals, RuinCapitalKing_HU_Act05)
    acts[6] = REGIST_FUNC(actor, goals, RuinCapitalKing_HU_Act06)
    acts[7] = REGIST_FUNC(actor, goals, RuinCapitalKing_HU_Act07)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, RuinCapitalKing_HU_ActAfter_AdjustSpace), f2_local0)
end

function RuinCapitalKing_HU_Act01(actor, goals, _)
    local f3_local0 = 0
    local f3_local1 = 15.2 - actor:GetMapHitRadius(TARGET_SELF)
    local f3_local2 = 15.2 - actor:GetMapHitRadius(TARGET_SELF)
    Approach_Act(actor, goals, f3_local1, f3_local2, f3_local0, 3)
    local action = 3000
    local f3_local3 = 3001
    local success_distance = 15.2 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f3_local4 = 10 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = -1
    local front_decision_angle = 60
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 20, f3_local3, TARGET_ENE_0, f3_local4, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function RuinCapitalKing_HU_Act02(actor, goals, _)
    local f4_local0 = 0
    local f4_local1 = 12.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f4_local2 = 12.5 - actor:GetMapHitRadius(TARGET_SELF)
    Approach_Act(actor, goals, f4_local1, f4_local2, f4_local0, 3)
    local action = 3002
    local f4_local3 = 3003
    local success_distance = 12.5 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f4_local4 = 10 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = -1
    local front_decision_angle = 60
    actor:GetRandam_Int(1, 100)
    actor:AddObserveChrDmySphere(1, TARGET_ENE_0, 124, 3)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    if actor:IsInsideObserve(1) then
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 20, f4_local3, TARGET_ENE_0, f4_local4, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function RuinCapitalKing_HU_Act03(arg0, goals, _)
    local f5_local0 = 0
    local f5_local1 = 12.5 - arg0:GetMapHitRadius(TARGET_SELF)
    local f5_local2 = 12.5 - arg0:GetMapHitRadius(TARGET_SELF)
    Approach_Act(arg0, goals, f5_local1, f5_local2, f5_local0, 3)
    local f5_local3 = 3004
    local f5_local4 = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local f5_local5 = -1
    local f5_local6 = 60
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, f5_local3, TARGET_ENE_0, f5_local4, f5_local5, f5_local6, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function RuinCapitalKing_HU_Act04(arg0, goals, _)
    local f6_local0 = 0
    local f6_local1 = 15.2 - arg0:GetMapHitRadius(TARGET_SELF)
    local f6_local2 = 15.2 - arg0:GetMapHitRadius(TARGET_SELF)
    Approach_Act(arg0, goals, f6_local1, f6_local2, f6_local0, 3)
    local f6_local3 = 3005
    local f6_local4 = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local f6_local5 = -1
    local f6_local6 = 60
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, f6_local3, TARGET_ENE_0, f6_local4, f6_local5, f6_local6, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function RuinCapitalKing_HU_Act05(arg0, goals, _)
    local f7_local0 = 0
    local f7_local1 = 20 - arg0:GetMapHitRadius(TARGET_SELF)
    local f7_local2 = 20 - arg0:GetMapHitRadius(TARGET_SELF)
    Approach_Act(arg0, goals, f7_local1, f7_local2, f7_local0, 3)
    local f7_local3 = 3006
    local f7_local4 = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local f7_local5 = 0
    local f7_local6 = 60
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, f7_local3, TARGET_ENE_0, f7_local4, f7_local5, f7_local6, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function RuinCapitalKing_HU_Act06(arg0, goals, _)
    local f8_local0 = 0
    local f8_local1 = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local f8_local2 = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    Approach_Act(arg0, goals, f8_local1, f8_local2, f8_local0, 3)
    local f8_local3 = 3007
    local f8_local4 = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local f8_local5 = 0
    local f8_local6 = 60
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, f8_local3, TARGET_ENE_0, f8_local4, f8_local5, f8_local6, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function RuinCapitalKing_HU_Act07(arg0, goals, _)
    local f9_local0 = 0
    local f9_local1 = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local f9_local2 = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    Approach_Act(arg0, goals, f9_local1, f9_local2, f9_local0, 3)
    local f9_local3 = 3008
    local f9_local4 = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local f9_local5 = 0
    local f9_local6 = 60
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, f9_local3, TARGET_ENE_0, f9_local4, f9_local5, f9_local6, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function RuinCapitalKing_HU_ActAfter_AdjustSpace(_, goals, _)
    goals:AddSubGoal(GOAL_RuinCapitalKing_HU_AfterAttackAct, 10)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interupt = function (_, _, _)
end

RegisterTableGoal(GOAL_RuinCapitalKing_HU_AfterAttackAct, "GOAL_RuinCapitalKing_HU_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_RuinCapitalKing_HU_AfterAttackAct, true)

Goal.Activate = function (_, actor, goals)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f14_local0 = actor:GetToTargetAngle(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if distance <= 1.5 and random <= 0 then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(2, 4), TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(35, 60), true, true, -1)
    elseif distance <= 3.5 and f14_local0 >= -90 and f14_local0 <= 90 and random <= 20 then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(2, 3), TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(35, 60), true, true, -1)
    elseif distance <= 6.5 and f14_local0 >= -90 and f14_local0 <= 90 and random <= 25 then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(2, 3), TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(35, 60), true, true, -1)
    else
        goals:AddSubGoal(GOAL_COMMON_Wait, 0.1, 0, 0, 0, 0)
    end
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end
