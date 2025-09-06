RegisterTableGoal(GOAL_GreaterDemon_Battle, "GOAL_GreaterDemon_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_GreaterDemon_Battle, true)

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
    if distance >= 11 then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) then
            probabilities[21] = 100
        elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 60) then
            probabilities[6] = 20
            probabilities[7] = 20
            probabilities[11] = 60
            probabilities[21] = 1
        else
            probabilities[6] = 50
            probabilities[7] = 50
            probabilities[21] = 1
        end
    elseif distance >= 5.5 then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 60) then
            if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
                probabilities[2] = 50
                probabilities[11] = 50
                probabilities[21] = 1
            else
                probabilities[1] = 50
                probabilities[11] = 50
                probabilities[21] = 1
            end
        elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
            probabilities[6] = 40
            probabilities[2] = 40
            probabilities[21] = 20
        else
            probabilities[6] = 40
            probabilities[1] = 40
            probabilities[21] = 20
        end
    elseif distance >= 1.5 then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 60) then
            if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
                probabilities[4] = 20
                probabilities[5] = 40
                probabilities[11] = 40
                probabilities[21] = 1
            else
                probabilities[3] = 20
                probabilities[5] = 40
                probabilities[11] = 40
                probabilities[21] = 1
            end
        elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
            probabilities[2] = 50
            probabilities[4] = 50
            probabilities[21] = 1
        else
            probabilities[1] = 50
            probabilities[3] = 50
            probabilities[21] = 1
        end
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
            probabilities[4] = 50
            probabilities[10] = 50
            probabilities[21] = 1
        else
            probabilities[3] = 50
            probabilities[10] = 50
            probabilities[21] = 1
        end
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) then
        probabilities[8] = 40
        probabilities[9] = 60
        probabilities[21] = 1
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
        probabilities[4] = 50
        probabilities[8] = 50
        probabilities[21] = 1
    else
        probabilities[3] = 50
        probabilities[8] = 50
        probabilities[21] = 1
    end
    probabilities[1] = SetCoolTime(actor, goals, 3000, 8, probabilities[1], 1)
    probabilities[2] = SetCoolTime(actor, goals, 3001, 8, probabilities[2], 1)
    probabilities[3] = SetCoolTime(actor, goals, 3002, 8, probabilities[3], 1)
    probabilities[4] = SetCoolTime(actor, goals, 3004, 8, probabilities[4], 1)
    probabilities[5] = SetCoolTime(actor, goals, 3005, 8, probabilities[5], 1)
    probabilities[6] = SetCoolTime(actor, goals, 3006, 8, probabilities[6], 1)
    probabilities[7] = SetCoolTime(actor, goals, 3007, 8, probabilities[7], 1)
    probabilities[8] = SetCoolTime(actor, goals, 3008, 8, probabilities[8], 1)
    probabilities[9] = SetCoolTime(actor, goals, 3009, 8, probabilities[9], 1)
    probabilities[10] = SetCoolTime(actor, goals, 3010, 8, probabilities[10], 1)
    probabilities[11] = SetCoolTime(actor, goals, 3011, 8, probabilities[11], 1)
    acts[1] = REGIST_FUNC(actor, goals, GreaterDemon_Battle_Act01)
    acts[2] = REGIST_FUNC(actor, goals, GreaterDemon_Battle_Act02)
    acts[3] = REGIST_FUNC(actor, goals, GreaterDemon_Battle_Act03)
    acts[4] = REGIST_FUNC(actor, goals, GreaterDemon_Battle_Act04)
    acts[5] = REGIST_FUNC(actor, goals, GreaterDemon_Battle_Act05)
    acts[6] = REGIST_FUNC(actor, goals, GreaterDemon_Battle_Act06)
    acts[7] = REGIST_FUNC(actor, goals, GreaterDemon_Battle_Act07)
    acts[8] = REGIST_FUNC(actor, goals, GreaterDemon_Battle_Act08)
    acts[9] = REGIST_FUNC(actor, goals, GreaterDemon_Battle_Act09)
    acts[10] = REGIST_FUNC(actor, goals, GreaterDemon_Battle_Act10)
    acts[11] = REGIST_FUNC(actor, goals, GreaterDemon_Battle_Act11)
    acts[20] = REGIST_FUNC(actor, goals, GreaterDemon_Battle_Act20)
    acts[21] = REGIST_FUNC(actor, goals, GreaterDemon_Battle_Act21)
    acts[22] = REGIST_FUNC(actor, goals, GreaterDemon_Battle_Act22)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, GreaterDemon_ActAfter_AdjustSpace), f2_local0)
end

function GreaterDemon_Battle_Act01(_, goals, _)
    local f3_local0 = 3000
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f3_local0, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GreaterDemon_Battle_Act02(_, goals, _)
    local f4_local0 = 3001
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f4_local0, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GreaterDemon_Battle_Act03(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3002, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GreaterDemon_Battle_Act04(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3004, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GreaterDemon_Battle_Act05(_, goals, _)
    local f7_local0 = 3005
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f7_local0, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GreaterDemon_Battle_Act06(arg0, goals, _)
    local f8_local0 = 20.6
    local f8_local1 = 20.6
    local f8_local2 = 20.6
    local f8_local3 = 0
    local f8_local4 = 0
    local f8_local5 = 2
    local f8_local6 = 2
    Approach_Act_Flex(arg0, goals, f8_local0, f8_local1, f8_local2, f8_local3, f8_local4, f8_local5, f8_local6)
    local f8_local7 = 3006
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f8_local7, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GreaterDemon_Battle_Act07(arg0, goals, _)
    local f9_local0 = 27.8
    local f9_local1 = 27.8
    local f9_local2 = 27.8
    local f9_local3 = 0
    local f9_local4 = 0
    local f9_local5 = 2
    local f9_local6 = 2
    Approach_Act_Flex(arg0, goals, f9_local0, f9_local1, f9_local2, f9_local3, f9_local4, f9_local5, f9_local6)
    local f9_local7 = 3007
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f9_local7, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GreaterDemon_Battle_Act08(_, goals, _)
    local f10_local0 = 3008
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f10_local0, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GreaterDemon_Battle_Act09(_, goals, _)
    local f11_local0 = 3009
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f11_local0, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GreaterDemon_Battle_Act10(_, goals, _)
    local f12_local0 = 3010
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f12_local0, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GreaterDemon_Battle_Act11(arg0, goals, _)
    local f13_local0 = 15
    local f13_local1 = 15
    local f13_local2 = 15
    local f13_local3 = 0
    local f13_local4 = 0
    local f13_local5 = 2
    local f13_local6 = 2
    Approach_Act_Flex(arg0, goals, f13_local0, f13_local1, f13_local2, f13_local3, f13_local4, f13_local5, f13_local6)
    local f13_local7 = 3011
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f13_local7, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GreaterDemon_Battle_Act20(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, 90)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function DragonGuardianKnight_316000_Act21(arg0, goals, _)
    if arg0:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.8, TARGET_ENE_0, 0, 60, true, true, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.8, TARGET_ENE_0, 1, 60, true, true, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GreaterDemon_Battle_Act22(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Wait, 0.1, TARGET_NONE, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GreaterDemon_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if actor:GetSpecialEffectActivateInterruptType(0) == 5025 and distance <= 5 and actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 120) and random <= 80 then
        local f20_local0 = 3003
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f20_local0, TARGET_ENE_0, 999, 0, 0)
        return true
    elseif actor:GetSpecialEffectActivateInterruptType(0) == 5026 and distance <= 5 and actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 120) and random <= 80 then
        local f20_local0 = 3005
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f20_local0, TARGET_ENE_0, 999, 0, 0)
        return true
    else
        return false
    end
end
