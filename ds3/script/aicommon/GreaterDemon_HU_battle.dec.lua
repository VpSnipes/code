RegisterTableGoal(GOAL_GreaterDemon_HU_Battle, "GOAL_GreaterDemon_HU_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_GreaterDemon_HU_Battle, true)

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
    actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    actor:GetEventRequest()
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetHpRate(TARGET_SELF)
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 220) then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) then
            probabilities[20] = 100
        elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
            if distance <= 4 then
                probabilities[5] = 40
                probabilities[3] = 40
                probabilities[20] = 20
            else
                probabilities[20] = 100
            end
        elseif distance <= 4 then
            probabilities[1] = 40
            probabilities[6] = 40
            probabilities[20] = 20
        else
            probabilities[1] = 40
            probabilities[20] = 60
        end
    elseif distance >= 14 then
        probabilities[7] = 40
        probabilities[8] = 30
        probabilities[9] = 0
    elseif distance >= 3.3 then
        probabilities[2] = 30
        probabilities[3] = 30
        probabilities[8] = 0
        probabilities[9] = 20
    else
        probabilities[2] = 20
        probabilities[3] = 10
        probabilities[4] = 50
        probabilities[8] = 0
        probabilities[9] = 0
    end
    probabilities[1] = SetCoolTime(actor, goals, 3000, 8, probabilities[1], 1)
    probabilities[2] = SetCoolTime(actor, goals, 3001, 8, probabilities[2], 1)
    probabilities[3] = SetCoolTime(actor, goals, 3005, 8, probabilities[3], 1)
    probabilities[4] = SetCoolTime(actor, goals, 3006, 8, probabilities[4], 1)
    probabilities[5] = SetCoolTime(actor, goals, 3007, 8, probabilities[5], 1)
    probabilities[6] = SetCoolTime(actor, goals, 3008, 8, probabilities[6], 1)
    probabilities[7] = SetCoolTime(actor, goals, 3019, 8, probabilities[7], 1)
    probabilities[8] = SetCoolTime(actor, goals, 3011, 15, probabilities[8], 1)
    probabilities[9] = SetCoolTime(actor, goals, 3012, 15, probabilities[9], 1)
    acts[1] = REGIST_FUNC(actor, goals, GreaterDemon_HU_Battle_Act01)
    acts[2] = REGIST_FUNC(actor, goals, GreaterDemon_HU_Battle_Act02)
    acts[3] = REGIST_FUNC(actor, goals, GreaterDemon_HU_Battle_Act03)
    acts[4] = REGIST_FUNC(actor, goals, GreaterDemon_HU_Battle_Act04)
    acts[5] = REGIST_FUNC(actor, goals, GreaterDemon_HU_Battle_Act05)
    acts[6] = REGIST_FUNC(actor, goals, GreaterDemon_HU_Battle_Act06)
    acts[7] = REGIST_FUNC(actor, goals, GreaterDemon_HU_Battle_Act07)
    acts[8] = REGIST_FUNC(actor, goals, GreaterDemon_HU_Battle_Act08)
    acts[9] = REGIST_FUNC(actor, goals, GreaterDemon_HU_Battle_Act09)
    acts[20] = REGIST_FUNC(actor, goals, GreaterDemon_HU_Battle_Act20)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, GreaterDemon_HU_ActAfter_AdjustSpace), f2_local0)
end

function GreaterDemon_HU_Battle_Act01(_, goals, _)
    local f3_local0 = 3000
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f3_local0, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GreaterDemon_HU_Battle_Act02(arg0, goals, _)
    local action = 3001
    local f4_local0 = 3002
    local f4_local1 = 3003
    if arg0:GetRandam_Int(1, 100) <= 60 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, 999, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f4_local0, TARGET_ENE_0, 999, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f4_local1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, 999, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f4_local0, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GreaterDemon_HU_Battle_Act03(_, goals, _)
    local f5_local0 = 3005
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f5_local0, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GreaterDemon_HU_Battle_Act04(_, goals, _)
    local f6_local0 = 3006
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f6_local0, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GreaterDemon_HU_Battle_Act05(_, goals, _)
    local f7_local0 = 3007
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f7_local0, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GreaterDemon_HU_Battle_Act06(_, goals, _)
    local f8_local0 = 3008
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f8_local0, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GreaterDemon_HU_Battle_Act07(arg0, goals, _)
    local f9_local0 = 14.72
    local f9_local1 = 14.72
    local f9_local2 = 14.72
    local f9_local3 = 0
    local f9_local4 = 0
    local f9_local5 = 2
    local f9_local6 = 2
    Approach_Act_Flex(arg0, goals, f9_local0, f9_local1, f9_local2, f9_local3, f9_local4, f9_local5, f9_local6)
    local f9_local7 = 3009
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f9_local7, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GreaterDemon_HU_Battle_Act08(_, goals, _)
    local f10_local0 = 3011
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f10_local0, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GreaterDemon_HU_Battle_Act09(_, goals, _)
    local f11_local0 = 3012
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f11_local0, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GreaterDemon_HU_Battle_Act20(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, 45)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GreaterDemon_HU_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, _, _)
    return false
end
