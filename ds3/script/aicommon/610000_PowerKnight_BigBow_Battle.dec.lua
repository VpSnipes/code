RegisterTableGoal(GOAL_610000_PowerKnight_BigBow_Battle, "GOAL_610000_PowerKnight_BigBow_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_610000_PowerKnight_BigBow_Battle, true)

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
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkattr_doAdmirer)
    actor:GetEventRequest()
    actor:GetHpRate(TARGET_SELF)
    actor:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 4670)
    if actor:HasSpecialEffectId(TARGET_SELF, 5020) and actor:IsInsideTargetRegion(TARGET_ENE_0, 4502280) then
        if actor:GetNpcThinkParamID() == 610030 or actor:GetNpcThinkParamID() == 610032 or actor:GetNpcThinkParamID() == 610034 then
            probabilities[2] = 100
        else
            probabilities[3] = 100
        end
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) then
        probabilities[20] = 100
    elseif actor:HasSpecialEffectId(TARGET_ENE_0, 4670) then
        probabilities[23] = 100
    elseif distance >= 12 and not actor:HasSpecialEffectId(TARGET_SELF, 13069) then
        if not actor:HasSpecialEffectId(TARGET_SELF, 13063) then
            probabilities[1] = 100
        else
            probabilities[5] = 100
        end
    elseif actor:IsInsideTargetRegion(TARGET_ENE_0, 4502391) then
        goals:AddSubGoal(GOAL_COMMON_Wait, 1, TARGET_ENE_0, 0, 0, 0)
    elseif distance >= 8 then
        probabilities[4] = 100
    elseif actor:GetNpcThinkParamID() == 610030 or actor:GetNpcThinkParamID() == 610032 or actor:GetNpcThinkParamID() == 610034 then
        probabilities[2] = 100
    else
        probabilities[3] = 100
    end
    acts[1] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_BigBow_Battle_Act01)
    acts[2] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_BigBow_Battle_Act02)
    acts[3] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_BigBow_Battle_Act03)
    acts[4] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_BigBow_Battle_Act04)
    acts[5] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_BigBow_Battle_Act05)
    acts[20] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_BigBow_Battle_Act20)
    acts[21] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_BigBow_Battle_Act21)
    acts[22] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_BigBow_Battle_Act22)
    acts[23] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_BigBow_Battle_Act23)
    actor:DeleteObserve(0)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_BigBow_Battle_ActAfter_AdjustSpace), f2_local0)
end

function GOAL_610000_PowerKnight_BigBow_Battle_Act01(actor, goals, _)
    local f3_local0 = 3000
    local f3_local1 = 999
    local f3_local2 = 0
    local f3_local3 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_Wait, actor:GetRandam_Float(0, 0.4), TARGET_ENE_0, 0, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f3_local0, TARGET_ENE_0, f3_local1, f3_local2, f3_local3, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_Wait, actor:GetRandam_Float(0.6, 2.5), TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_BigBow_Battle_Act02(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 1500, TARGET_ENE_0, SuccessDist, TurnTime, FrontAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_BigBow_Battle_Act03(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 1600, TARGET_ENE_0, SuccessDist, TurnTime, FrontAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_BigBow_Battle_Act04(actor, goals, _)
    local action = 3001
    local f6_local0 = 3002
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_Wait, actor:GetRandam_Float(0, 0.4), TARGET_ENE_0, 0, 0, 0)
    local f6_local1 = goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 3, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    f6_local1:SetLifeEndSuccess(true)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f6_local0, TARGET_ENE_0, 999, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_Wait, actor:GetRandam_Float(0.6, 2.5), TARGET_ENE_0, 0, 0, 0)
    actor:AddObserveRegion(0, TARGET_ENE_0, 4502391)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_BigBow_Battle_Act05(actor, goals, _)
    local f7_local0 = 3005
    local f7_local1 = 999
    local f7_local2 = 0
    local f7_local3 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_Wait, actor:GetRandam_Float(0, 0.4), TARGET_ENE_0, 0, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f7_local0, TARGET_ENE_0, f7_local1, f7_local2, f7_local3, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_Wait, actor:GetRandam_Float(0.6, 2.5), TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_BigBow_Battle_Act20(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, 90)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_BigBow_Battle_Act21(arg0, goals, _)
    if arg0:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, 2.4, TARGET_ENE_0, 0, 60, true, true, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, 2.4, TARGET_ENE_0, 1, 60, true, true, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_BigBow_Battle_Act22(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 5, TARGET_ENE_0, 1.5, TARGET_ENE_0, true, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_BigBow_Battle_Act23(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, arg1, goals)
    if arg1:IsInterupt(INTERUPT_Inside_ObserveArea) and arg1:IsInsideObserve(0) then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3002, TARGET_ENE_0, 999, 0, 0)
        arg1:DeleteObserve(0)
    end
    if arg1:IsInterupt(INTERUPT_Damaged) and arg1:IsInsideTargetRegion(TARGET_ENE_0, 4502391) and arg1:HasSpecialEffectId(TARGET_SELF, 13069) then
        GOAL_610000_PowerKnight_BigBow_Battle_Act02(arg1, goals, paramTbl)
    end
end

function GOAL_610000_PowerKnight_BigBow_Battle_ActAfter_AdjustSpace(_, _, _)
end
