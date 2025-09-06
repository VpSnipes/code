RegisterTableGoal(GOAL_626000_CapitalKnight_Spear_Battle, "GOAL_626000_CapitalKnight_Spear_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_626000_CapitalKnight_Spear_Battle, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_SideStep", 5)
    actor:SetStringIndexedNumber("Dist_BackStep", 5)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local probabilities = {}
    local acts = {}
    local f2_local0 = {}
    Common_Clear_Param(probabilities, acts, f2_local0)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetDistYSigned(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkattr_doAdmirer)
    actor:GetEventRequest()
    actor:GetHpRate(TARGET_SELF)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5028)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5029)
    actor:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5034)
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 240) then
        if distance <= 2 then
            if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                probabilities[6] = 700
                probabilities[20] = 300
            else
                probabilities[7] = 700
                probabilities[20] = 300
            end
        else
            probabilities[20] = 900
            probabilities[21] = 100
        end
    elseif actor:HasSpecialEffectId(TARGET_SELF, 16269) then
        if distance > 6 then
            probabilities[1] = 50
            probabilities[2] = 150
            probabilities[3] = 400
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[12] = 400
            probabilities[13] = 0
            probabilities[15] = 0
            probabilities[16] = 0
            probabilities[21] = 0
            probabilities[24] = 0
        elseif distance > 4 then
            probabilities[1] = 50
            probabilities[2] = 200
            probabilities[3] = 500
            probabilities[4] = 250
            probabilities[5] = 0
            probabilities[12] = 0
            probabilities[13] = 0
            probabilities[15] = 0
            probabilities[16] = 0
            probabilities[21] = 0
            probabilities[24] = 0
        elseif distance > 2.5 then
            probabilities[1] = 50
            probabilities[2] = 550
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[12] = 0
            probabilities[13] = 300
            probabilities[15] = 0
            probabilities[16] = 0
            probabilities[21] = 0
            probabilities[24] = 0
        else
            probabilities[1] = 50
            probabilities[2] = 400
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[12] = 0
            probabilities[13] = 350
            probabilities[15] = 0
            probabilities[16] = 0
            probabilities[21] = 0
            probabilities[24] = 200
        end
    elseif distance > 6 then
        if actor:HasSpecialEffectId(TARGET_SELF, 5023) then
            probabilities[1] = 300
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[10] = 500
            probabilities[11] = 0
            probabilities[15] = 0
            probabilities[16] = 200
            probabilities[21] = 0
            probabilities[24] = 0
        else
            probabilities[1] = 300
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[10] = 0
            probabilities[11] = 0
            probabilities[15] = 0
            probabilities[16] = 200
            probabilities[17] = 500
            probabilities[21] = 0
            probabilities[24] = 0
        end
    elseif distance > 4.5 then
        if actor:HasSpecialEffectId(TARGET_SELF, 5023) then
            probabilities[1] = 300
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[10] = 500
            probabilities[11] = 0
            probabilities[15] = 0
            probabilities[16] = 200
            probabilities[21] = 0
            probabilities[24] = 0
        else
            probabilities[1] = 300
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[10] = 0
            probabilities[11] = 0
            probabilities[15] = 0
            probabilities[16] = 200
            probabilities[17] = 500
            probabilities[21] = 0
            probabilities[24] = 0
        end
    elseif distance > 3 then
        if actor:HasSpecialEffectId(TARGET_SELF, 5023) then
            probabilities[1] = 300
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[10] = 0
            probabilities[11] = 500
            probabilities[15] = 0
            probabilities[16] = 200
            probabilities[21] = 0
            probabilities[24] = 0
        else
            probabilities[1] = 300
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[10] = 0
            probabilities[11] = 0
            probabilities[15] = 0
            probabilities[16] = 200
            probabilities[17] = 500
            probabilities[21] = 0
            probabilities[24] = 0
        end
    elseif distance > 2 then
        if actor:HasSpecialEffectId(TARGET_SELF, 5023) then
            probabilities[1] = 300
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[10] = 0
            probabilities[11] = 500
            probabilities[15] = 0
            probabilities[16] = 200
            probabilities[21] = 0
            probabilities[24] = 0
        else
            probabilities[1] = 300
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[10] = 0
            probabilities[11] = 0
            probabilities[15] = 0
            probabilities[16] = 200
            probabilities[17] = 500
            probabilities[21] = 0
            probabilities[24] = 0
        end
    elseif actor:HasSpecialEffectId(TARGET_SELF, 5023) then
        probabilities[1] = 50
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[10] = 0
        probabilities[11] = 700
        probabilities[15] = 100
        probabilities[16] = 50
        probabilities[21] = 0
        probabilities[24] = 100
    else
        probabilities[1] = 50
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 100
        probabilities[10] = 0
        probabilities[11] = 0
        probabilities[15] = 50
        probabilities[16] = 50
        probabilities[17] = 700
        probabilities[21] = 0
        probabilities[24] = 50
    end
    if not actor:HasSpecialEffectId(TARGET_SELF, 5020) then
        if actor:HasSpecialEffectId(TARGET_SELF, 16507) then
            probabilities[1] = 0
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[10] = 1000
            probabilities[11] = 0
            probabilities[15] = 0
            probabilities[16] = 0
            probabilities[21] = 0
            probabilities[24] = 0
        else
            probabilities[3] = 0
            probabilities[10] = 0
            probabilities[11] = 0
        end
    end
    if actor:HasSpecialEffectAttribute(TARGET_ENE_0, SP_EFFECT_TYPE_TARGET_DOWN) and distance >= 3 then
        if not actor:HasSpecialEffectId(TARGET_SELF, 16506) then
            probabilities[10] = probabilities[10] + 500
        end
        probabilities[12] = probabilities[12] * 2
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 16262) then
        probabilities[1] = probabilities[1] * 0.5
        probabilities[2] = probabilities[2] * 0
        probabilities[3] = probabilities[3] * 1.5
        probabilities[4] = probabilities[4] * 1.5
        probabilities[5] = probabilities[5] * 0
        probabilities[10] = probabilities[10] * 1.5
        probabilities[11] = probabilities[11] * 0.5
        probabilities[12] = probabilities[12] * 1.5
        probabilities[13] = probabilities[13] * 0.5
        probabilities[21] = probabilities[21] * 0
        probabilities[24] = probabilities[21] * 0
    end
    probabilities[1] = SetCoolTime(actor, goals, 3000, 10, probabilities[1], 1)
    probabilities[2] = SetCoolTime(actor, goals, 3006, 10, probabilities[2], 1)
    probabilities[3] = SetCoolTime(actor, goals, 3012, 10, probabilities[3], 0)
    probabilities[4] = SetCoolTime(actor, goals, 3016, 20, probabilities[4], 0)
    probabilities[5] = SetCoolTime(actor, goals, 3017, 10, probabilities[5], 0)
    probabilities[5] = SetCoolTime(actor, goals, 3009, 10, probabilities[5], 0)
    probabilities[5] = SetCoolTime(actor, goals, 3021, 10, probabilities[5], 0)
    probabilities[6] = SetCoolTime(actor, goals, 3020, 10, probabilities[6], 0)
    probabilities[7] = SetCoolTime(actor, goals, 3021, 10, probabilities[7], 0)
    probabilities[7] = SetCoolTime(actor, goals, 3017, 10, probabilities[7], 0)
    probabilities[7] = SetCoolTime(actor, goals, 3009, 10, probabilities[7], 0)
    probabilities[12] = SetCoolTime(actor, goals, 3024, 20, probabilities[12], 0)
    probabilities[13] = SetCoolTime(actor, goals, 3028, 20, probabilities[13], 0)
    probabilities[16] = SetCoolTime(actor, goals, 3030, 10, probabilities[16], 0)
    probabilities[31] = SetCoolTime(actor, goals, 3031, 10, probabilities[31], 1)
    probabilities[32] = SetCoolTime(actor, goals, 3032, 10, probabilities[32], 0)
    if actor:HasSpecialEffectId(TARGET_SELF, 16502) then
        probabilities[3] = 0
        probabilities[12] = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 16503) then
        probabilities[3] = 0
        probabilities[13] = 0
    end
    if not not actor:HasSpecialEffectId(TARGET_SELF, 5032) or actor:HasSpecialEffectId(TARGET_ENE_0, 30) then
        probabilities[21] = 0
    end
    if not not actor:HasSpecialEffectId(TARGET_SELF, 16260) or actor:HasSpecialEffectId(TARGET_ENE_0, 30) then
        probabilities[15] = 0
        probabilities[24] = 0
    end
    if (not not actor:HasSpecialEffectId(TARGET_SELF, 16512) or actor:HasSpecialEffectId(TARGET_SELF, 16505) and actor:HasSpecialEffectId(TARGET_SELF, 5023)) and not actor:HasSpecialEffectId(TARGET_SELF, 16506) and not actor:HasSpecialEffectId(TARGET_SELF, 16269) and distance <= 10.4 then
        if actor:HasSpecialEffectId(TARGET_SELF, 5023) then
            if distance >= 4.5 then
                probabilities[1] = 0
                probabilities[2] = 0
                probabilities[3] = 0
                probabilities[4] = 0
                probabilities[5] = 0
                probabilities[10] = 1000
                probabilities[11] = 0
                probabilities[15] = 0
                probabilities[16] = 0
                probabilities[17] = 0
                probabilities[21] = 0
                probabilities[24] = 0
            else
                probabilities[1] = 0
                probabilities[2] = 0
                probabilities[3] = 0
                probabilities[4] = 0
                probabilities[5] = 0
                probabilities[10] = 0
                probabilities[11] = 1000
                probabilities[15] = 0
                probabilities[16] = 0
                probabilities[17] = 0
                probabilities[21] = 0
                probabilities[24] = 0
            end
        else
            probabilities[1] = 0
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[10] = 0
            probabilities[11] = 0
            probabilities[15] = 0
            probabilities[16] = 0
            probabilities[17] = 1000
            probabilities[21] = 0
            probabilities[24] = 0
        end
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 16506) then
        probabilities[10] = 0
        probabilities[11] = 0
        probabilities[17] = 0
    else
        probabilities[5] = 0
        probabilities[7] = 0
    end
    if not actor:HasSpecialEffectId(TARGET_SELF, 5021) then
        probabilities[5] = 0
        probabilities[7] = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 16505) then
        probabilities[5] = 0
        probabilities[7] = 0
        probabilities[17] = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 16269) then
        probabilities[7] = 0
    else
        probabilities[6] = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 5023) then
        probabilities[5] = 0
        probabilities[7] = 0
        probabilities[17] = 0
    end
    if SpaceCheck(actor, goals, 180, 5) == false then
        probabilities[15] = 0
        probabilities[24] = 0
    end
    probabilities[4] = 0
    acts[1] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act01)
    acts[2] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act02)
    acts[3] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act03)
    acts[4] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act04)
    acts[5] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act05)
    acts[6] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act06)
    acts[7] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act07)
    acts[10] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act10)
    acts[11] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act11)
    acts[12] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act12)
    acts[13] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act13)
    acts[15] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act15)
    acts[16] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act16)
    acts[17] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act17)
    acts[19] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act19)
    acts[20] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act20)
    acts[21] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act21)
    acts[22] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act22)
    acts[23] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act23)
    acts[24] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act24)
    acts[25] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act25)
    acts[31] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act31)
    acts[32] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act32)
    acts[40] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_Act40)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_Spear_ActAfter_AdjustSpace), f2_local0)
end

function GOAL_626000_CapitalKnight_Spear_Act01(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f3_local0 = 4 + 0.5
    local f3_local1 = f3_local0 + 1
    local f3_local2 = f3_local0 + 6
    local f3_local3 = 0
    local f3_local4 = 100
    local f3_local5 = 3
    local f3_local6 = 6
    if not actor:HasSpecialEffectId(TARGET_SELF, 16269) then
        f3_local1 = 998
        f3_local2 = 999
        if actor:IsTargetGuard(TARGET_SELF) then
            f3_local4 = 100
        end
    else
        f3_local4 = 0
        f3_local3 = 70
    end
    Approach_Act_Flex(actor, goals, f3_local0, f3_local1, f3_local2, f3_local3, f3_local4, f3_local5, f3_local6)
    local action0 = 3000
    local action1 = 3001
    local f3_local7 = 3003
    local f3_local8 = 3009
    local success_distance0 = 4.6 + 1
    local success_distance1 = 4.7 + 1
    local f3_local9 = 1.5 + 1
    local success_distance2 = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if actor:HasSpecialEffectId(TARGET_SELF, 16269) then
        if random <= 20 then
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, action1, TARGET_ENE_0, success_distance2, 0, 0)
        end
    elseif distance >= 3.5 then
        if actor:GetAttackPassedTime(3003) >= 10 then
            if random <= 30 then
                goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, success_distance2, 0, 0)
            elseif random <= 80 and not actor:HasSpecialEffectId(TARGET_SELF, 16505) and actor:HasSpecialEffectId(TARGET_SELF, 16506) and not actor:HasSpecialEffectId(TARGET_SELF, 5023) then
                goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
                goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f3_local7, TARGET_ENE_0, f3_local9, 0, 0)
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local8, TARGET_ENE_0, success_distance2, 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
                goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1, 0, 0)
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local7, TARGET_ENE_0, success_distance2, 0, 0)
            end
        else
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, success_distance2, 0, 0)
        end
    elseif actor:GetAttackPassedTime(3003) >= 10 then
        if random <= 50 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action0, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle, 0, 0)
        elseif not actor:HasSpecialEffectId(TARGET_SELF, 16505) and actor:HasSpecialEffectId(TARGET_SELF, 16506) and not actor:HasSpecialEffectId(TARGET_SELF, 5023) then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f3_local7, TARGET_ENE_0, f3_local9, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local8, TARGET_ENE_0, success_distance2, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local7, TARGET_ENE_0, success_distance2, 0, 0)
        end
    elseif random <= 70 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action0, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, success_distance2, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_Spear_Act02(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f4_local0 = 4.7
    local f4_local1 = f4_local0 + 1
    local f4_local2 = f4_local0 + 8
    local f4_local3 = 0
    local f4_local4 = 100
    local f4_local5 = 3
    local f4_local6 = 6
    if not actor:HasSpecialEffectId(TARGET_SELF, 16269) then
        f4_local1 = 998
        f4_local2 = 999
        if actor:IsTargetGuard(TARGET_SELF) then
            f4_local4 = 100
        end
    else
        f4_local4 = 0
        f4_local3 = 70
    end
    Approach_Act_Flex(actor, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    local action = 3006
    local f4_local7 = 3007
    local success_distance = 4.9 + 1
    local f4_local8 = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if actor:HasSpecialEffectId(TARGET_SELF, 16269) then
        if random <= 0 then
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action, TARGET_ENE_0, f4_local8, turn_time_before, front_decision_angle, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f4_local7, TARGET_ENE_0, f4_local8, 0, 0)
        end
    elseif random <= 50 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action, TARGET_ENE_0, f4_local8, turn_time_before, front_decision_angle, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f4_local7, TARGET_ENE_0, f4_local8, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_Spear_Act03(actor, goals, arg2)
    local f5_local0 = 4.5
    if actor:GetDist(TARGET_ENE_0) <= f5_local0 - 5 and not actor:HasSpecialEffectId(TARGET_SELF, 16262) then
        GOAL_626000_CapitalKnight_Spear_Act24(actor, goals, arg2)
    else
        local action = f5_local0 + 1
        local f5_local1 = f5_local0 + 8
        local success_distance = 0
        local turn_time_before = 100
        local front_decision_angle = 3
        local f5_local2 = 6
        if not actor:HasSpecialEffectId(TARGET_SELF, 16269) then
            action = 998
            f5_local1 = 999
            if actor:IsTargetGuard(TARGET_SELF) then
                turn_time_before = 100
            end
        else
            turn_time_before = 0
            success_distance = 70
        end
        Approach_Act_Flex(actor, goals, f5_local0, action, f5_local1, success_distance, turn_time_before, front_decision_angle, f5_local2)
    end
    local action = 3012
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_Spear_Act04(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f6_local0 = 10
    local f6_local1 = f6_local0 + 2
    local f6_local2 = f6_local0 + 8
    local f6_local3 = 0
    local f6_local4 = 100
    local f6_local5 = 3
    local f6_local6 = 6
    if not actor:HasSpecialEffectId(TARGET_SELF, 5020) then
        f6_local1 = 998
        f6_local2 = 999
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 16269) then
        f6_local4 = 0
        f6_local3 = f6_local3 + 70
    elseif actor:IsTargetGuard(TARGET_SELF) then
        f6_local4 = 100
    end
    Approach_Act_Flex(actor, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    local action = 3016
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_Spear_Act05(actor, goals, _)
    local f7_local0 = 1.5
    local f7_local1 = f7_local0 + 1
    local f7_local2 = f7_local0 + 8
    local f7_local3 = 0
    local f7_local4 = 100
    local f7_local5 = 3
    local f7_local6 = 6
    if not actor:HasSpecialEffectId(TARGET_SELF, 16269) then
        f7_local1 = 998
        f7_local2 = 999
        if actor:IsTargetGuard(TARGET_SELF) then
            f7_local4 = 100
        end
    else
        f7_local4 = 0
        f7_local3 = 70
    end
    Approach_Act_Flex(actor, goals, f7_local0, f7_local1, f7_local2, f7_local3, f7_local4, f7_local5, f7_local6)
    local action = 3017
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_Spear_Act06(actor, goals, _)
    local f8_local0 = 3020
    local f8_local1 = 999
    local f8_local2 = 0
    local f8_local3 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f8_local0, TARGET_ENE_0, f8_local1, f8_local2, f8_local3, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_Spear_Act07(actor, goals, _)
    local f9_local0 = 3021
    local f9_local1 = 999
    local f9_local2 = 0
    local f9_local3 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f9_local0, TARGET_ENE_0, f9_local1, f9_local2, f9_local3, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_Spear_Act10(actor, goals, arg2)
    local f10_local0 = 10.4
    if actor:GetDist(TARGET_ENE_0) <= f10_local0 - 7.5 then
        GOAL_626000_CapitalKnight_Spear_Act24(actor, goals, arg2)
    else
        local action = f10_local0 + 1
        local success_distance = f10_local0 + 8
        local turn_time_before = 0
        local front_decision_angle = 70
        local f10_local1 = 3
        local f10_local2 = 6
        if not actor:HasSpecialEffectId(TARGET_SELF, 16269) then
            action = 998
            success_distance = 999
            if actor:IsTargetGuard(TARGET_SELF) then
                front_decision_angle = 100
            end
        else
            front_decision_angle = 0
            turn_time_before = 70
        end
        if not not actor:HasSpecialEffectId(TARGET_SELF, 5020) or not actor:HasSpecialEffectId(TARGET_SELF, 16507) then
            Approach_Act_Flex(actor, goals, f10_local0, action, success_distance, turn_time_before, front_decision_angle, f10_local1, f10_local2)
        end
    end
    local action = 3024
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_Spear_Act11(actor, goals, _)
    local f11_local0 = 4.5
    local f11_local1 = f11_local0 + 1
    local f11_local2 = f11_local0 + 8
    local f11_local3 = 0
    local f11_local4 = 70
    local f11_local5 = 3
    local f11_local6 = 6
    if not actor:HasSpecialEffectId(TARGET_SELF, 16269) then
        f11_local1 = 998
        f11_local2 = 999
        if actor:IsTargetGuard(TARGET_SELF) then
            f11_local4 = 100
        end
    else
        f11_local4 = 0
        f11_local3 = 70
    end
    Approach_Act_Flex(actor, goals, f11_local0, f11_local1, f11_local2, f11_local3, f11_local4, f11_local5, f11_local6)
    local f11_local7 = 3028
    local f11_local8 = 999
    local f11_local9 = 0
    local f11_local10 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f11_local7, TARGET_ENE_0, f11_local8, f11_local9, f11_local10, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_Spear_Act12(actor, goals, arg2)
    local f12_local0 = 10.4
    if actor:GetDist(TARGET_ENE_0) <= f12_local0 - 7.5 then
        GOAL_626000_CapitalKnight_Spear_Act24(actor, goals, arg2)
    else
        local action = f12_local0 + 1
        local success_distance = f12_local0 + 8
        local turn_time_before = 0
        local front_decision_angle = 70
        local f12_local1 = 3
        local f12_local2 = 6
        if not actor:HasSpecialEffectId(TARGET_SELF, 16269) then
            action = 998
            success_distance = 999
            if actor:IsTargetGuard(TARGET_SELF) then
                front_decision_angle = 100
            end
        else
            front_decision_angle = 0
            turn_time_before = 70
        end
        Approach_Act_Flex(actor, goals, f12_local0, action, success_distance, turn_time_before, front_decision_angle, f12_local1, f12_local2)
    end
    local action = 3024
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_Spear_Act13(actor, goals, _)
    local f13_local0 = 4.5
    local f13_local1 = f13_local0 + 1
    local f13_local2 = f13_local0 + 8
    local f13_local3 = 0
    local f13_local4 = 70
    local f13_local5 = 3
    local f13_local6 = 6
    if not actor:HasSpecialEffectId(TARGET_SELF, 16269) then
        f13_local1 = 998
        f13_local2 = 999
        if actor:IsTargetGuard(TARGET_SELF) then
            f13_local4 = 100
        end
    else
        f13_local4 = 0
        f13_local3 = 70
    end
    Approach_Act_Flex(actor, goals, f13_local0, f13_local1, f13_local2, f13_local3, f13_local4, f13_local5, f13_local6)
    local f13_local7 = 3028
    local f13_local8 = 999
    local f13_local9 = 0
    local f13_local10 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f13_local7, TARGET_ENE_0, f13_local8, f13_local9, f13_local10, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_Spear_Act15(actor, goals, _)
    local f14_local0 = 6001
    local action = 3031
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    if SpaceCheck(actor, goals, 180, 5) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, f14_local0, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 5)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_Spear_Act16(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f15_local0 = 4.8 + 0.5
    local f15_local1 = f15_local0 + 1
    local f15_local2 = f15_local0 + 8
    local f15_local3 = 0
    local f15_local4 = 100
    local f15_local5 = 3
    local f15_local6 = 6
    if not actor:HasSpecialEffectId(TARGET_SELF, 16269) then
        f15_local1 = 998
        f15_local2 = 999
        if actor:IsTargetGuard(TARGET_SELF) then
            f15_local4 = 100
        end
    else
        f15_local4 = 0
        f15_local3 = 70
    end
    Approach_Act_Flex(actor, goals, f15_local0, f15_local1, f15_local2, f15_local3, f15_local4, f15_local5, f15_local6)
    local action = 3030
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_Spear_Act17(actor, goals, _)
    local action = 3017
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5034)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_Spear_Act19(actor, goals, _)
    local f17_local0 = 4
    local f17_local1 = f17_local0 + 5
    local f17_local2 = f17_local0 + 10
    local f17_local3 = 40
    local f17_local4 = 100
    local f17_local5 = 3
    local f17_local6 = 6
    if not actor:HasSpecialEffectId(TARGET_SELF, 5020) then
        f17_local1 = 998
        f17_local2 = 999
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 16269) then
        f17_local4 = 0
    elseif actor:IsTargetGuard(TARGET_SELF) then
        f17_local4 = 100
    end
    Approach_Act_Flex(actor, goals, f17_local0, f17_local1, f17_local2, f17_local3, f17_local4, f17_local5, f17_local6)
    local action0 = 3017
    local action1 = 3028
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_Spear_Act20(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    local f18_local0 = 100
    local action = -1
    if actor:HasSpecialEffectId(TARGET_SELF, 16269) then
        f18_local0 = 100
    elseif actor:IsTargetGuard(TARGET_SELF) then
        f18_local0 = 100
    end
    if random <= f18_local0 then
        action = 9910
    end
    goals:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, 60, action, GOAL_RESULT_Success, true)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_Spear_Act21(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local f19_local0 = actor:GetSp(TARGET_SELF)
    local f19_local1 = 100
    local random1 = actor:GetRandam_Float(2, 2.5)
    local f19_local2 = 0
    local f19_local3 = 180
    local f19_local4 = -1
    actor:GetRandam_Float(1.5, 2)
    actor:GetDist(TARGET_ENE_0)
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
        f19_local2 = 1
    end
    if random0 <= f19_local1 and f19_local0 > 50 then
        f19_local4 = 9910
    end
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, random1, TARGET_ENE_0, f19_local2, f19_local3, true, true, f19_local4)
end

function GOAL_626000_CapitalKnight_Spear_Act22(actor, goals, _)
    local f20_local0 = actor:GetSp(TARGET_SELF)
    local random0 = actor:GetRandam_Float(2, 2.5)
    local random1 = actor:GetRandam_Float(5, 7)
    local action = -1
    actor:GetRandam_Float(1.5, 2)
    actor:GetDist(TARGET_ENE_0)
    if actor:GetRandam_Int(1, 100) <= 100 and f20_local0 > 50 then
        action = 9910
    end
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, random0, TARGET_ENE_0, random1, TARGET_ENE_0, true, action)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_Spear_Act23(actor, goals, _)
    local f21_local0 = 6003
    local f21_local1 = 6002
    local random = actor:GetRandam_Int(1, 100)
    if SpaceCheck(actor, goals, -90, 5) == true then
        if SpaceCheck(actor, goals, 90, 5) == true then
            if random <= 50 then
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, f21_local1, TARGET_ENE_0, 0, AI_DIR_TYPE_L, 5)
            else
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, f21_local0, TARGET_ENE_0, 0, AI_DIR_TYPE_R, 5)
            end
        else
            goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, f21_local1, TARGET_ENE_0, 0, AI_DIR_TYPE_L, 5)
        end
    elseif SpaceCheck(actor, goals, 90, 5) == true then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, f21_local0, TARGET_ENE_0, 0, AI_DIR_TYPE_R, 5)
    else
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_Spear_Act24(actor, goals, _)
    local f22_local0 = 6001
    actor:GetRandam_Int(1, 100)
    if SpaceCheck(actor, goals, 180, 5) == true then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, f22_local0, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 5)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_Spear_Act25(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    local random = actor:GetRandam_Float(1, 1.5)
    local f23_local0 = 0
    local f23_local1 = 180
    local f23_local2 = 9910
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
        f23_local0 = 1
    end
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, random, TARGET_ENE_0, f23_local0, f23_local1, true, true, f23_local2)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_Spear_Act31(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f24_local0 = 4 + 0.5
    local f24_local1 = f24_local0 + 1
    local f24_local2 = f24_local0 + 8
    local f24_local3 = 0
    local f24_local4 = 100
    local f24_local5 = 3
    local f24_local6 = 6
    if not actor:HasSpecialEffectId(TARGET_SELF, 16269) then
        f24_local1 = 998
        f24_local2 = 999
        if actor:IsTargetGuard(TARGET_SELF) then
            f24_local4 = 100
        end
    else
        f24_local4 = 0
        f24_local3 = 70
    end
    Approach_Act_Flex(actor, goals, f24_local0, f24_local1, f24_local2, f24_local3, f24_local4, f24_local5, f24_local6)
    local action = 3031
    local f24_local7 = 3001
    local success_distance0 = 4.6 + 1
    local success_distance1 = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if actor:HasSpecialEffectId(TARGET_SELF, 16269) then
        if random <= 20 then
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f24_local7, TARGET_ENE_0, success_distance1, 0, 0)
        end
    elseif distance >= 3.5 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f24_local7, TARGET_ENE_0, success_distance1, 0, 0)
    elseif random <= 70 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f24_local7, TARGET_ENE_0, success_distance1, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_Spear_Act32(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f25_local0 = 4.8 + 0.5
    local f25_local1 = f25_local0 + 1
    local f25_local2 = f25_local0 + 8
    local f25_local3 = 0
    local f25_local4 = 100
    local f25_local5 = 3
    local f25_local6 = 6
    if not actor:HasSpecialEffectId(TARGET_SELF, 16269) then
        f25_local1 = 998
        f25_local2 = 999
        if actor:IsTargetGuard(TARGET_SELF) then
            f25_local4 = 100
        end
    else
        f25_local4 = 0
        f25_local3 = 70
    end
    Approach_Act_Flex(actor, goals, f25_local0, f25_local1, f25_local2, f25_local3, f25_local4, f25_local5, f25_local6)
    local action = 3032
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_Spear_Act40(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 4, TARGET_SELF, false, 9910)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetDistYSigned(TARGET_ENE_0)
    local f29_local0 = actor:GetSp(TARGET_SELF)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local random2 = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_TargetOutOfRange) then
        if actor:IsTargetOutOfRangeInterruptSlot(0) and not actor:IsTargetGuard(TARGET_SELF) then
            goals:ClearSubGoal()
            actor:Replaning()
            return true
        elseif actor:IsTargetOutOfRangeInterruptSlot(1) then
            goals:ClearSubGoal()
            actor:Replaning()
            return true
        end
    end
    if actor:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if actor:GetSpecialEffectActivateInterruptType(0) == 5025 and actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 360) and actor:HasSpecialEffectId(TARGET_SELF, 16269) and distance <= 4.8 + 1 then
            local f29_local1 = 3003
            if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 240) then
                f29_local1 = 3003
            end
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f29_local1, TARGET_ENE_0, 999, 0, 0)
            goals:AddSubGoal(GOAL_626000_CapitalKnight_Spear_AfterAttackAct, 10)
            return true
        elseif (actor:GetSpecialEffectActivateInterruptType(0) == 5026 or actor:GetSpecialEffectActivateInterruptType(0) == 5029 and actor:HasSpecialEffectId(TARGET_SELF, 16269)) and not actor:HasSpecialEffectId(TARGET_SELF, 16511) then
            local f29_local1 = 3008
            if actor:HasSpecialEffectId(TARGET_SELF, 16269) then
                if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 210) then
                    f29_local1 = 3008
                end
            elseif not (actor:GetAttackPassedTime(3009) > 10 or actor:GetAttackPassedTime(3017) > 10 or actor:GetAttackPassedTime(3021) > 10) or distance >= 1.5 + 0.5 then
                goals:AddSubGoal(GOAL_626000_CapitalKnight_Spear_AfterAttackAct, 10)
                return true
            end
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f29_local1, TARGET_ENE_0, 999, 0, 0)
            goals:AddSubGoal(GOAL_626000_CapitalKnight_Spear_AfterAttackAct, 10)
            return true
        elseif actor:GetSpecialEffectActivateInterruptType(0) == 5027 and actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 360) and distance <= 4.4 + 1 then
            local f29_local1 = 3013
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f29_local1, TARGET_ENE_0, 999, 0, 0)
            goals:AddSubGoal(GOAL_626000_CapitalKnight_Spear_AfterAttackAct, 10)
            return true
        elseif actor:GetSpecialEffectActivateInterruptType(0) == 5028 and distance <= 7.1 + 1 then
            local f29_local1 = 3025
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f29_local1, TARGET_ENE_0, 999, 0, 0)
            goals:AddSubGoal(GOAL_626000_CapitalKnight_Spear_AfterAttackAct, 10)
            return true
        elseif actor:GetSpecialEffectActivateInterruptType(0) == 5034 then
            if distance >= 4.5 then
                if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 180) then
                    goals:ClearSubGoal()
                    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3024, TARGET_ENE_0, 999, 0, 0)
                    return true
                end
            else
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3028, TARGET_ENE_0, 999, 0, 0)
                return true
            end
        end
    end
    if actor:IsInterupt(INTERUPT_Damaged) and distance <= 5 and not actor:HasSpecialEffectId(TARGET_SELF, 5030) and random0 <= 80 then
        goals:ClearSubGoal()
        if actor:HasSpecialEffectId(TARGET_SELF, 16269) then
            if f29_local0 >= 50 and random1 <= 50 then
                GOAL_626000_CapitalKnight_Spear_Act25(actor, goals, paramTbl)
            else
                GOAL_626000_CapitalKnight_Spear_Act24(actor, goals, paramTbl)
            end
        elseif f29_local0 >= 50 then
            GOAL_626000_CapitalKnight_Spear_Act25(actor, goals, paramTbl)
        else
            GOAL_626000_CapitalKnight_Spear_Act24(actor, goals, paramTbl)
        end
        return true
    elseif actor:IsInterupt(INTERUPT_SuccessGuard) and random0 <= 80 and targertDist <= 3 then
        goals:ClearSubGoal()
        if random1 <= 20 and actor:GetAttackPassedTime(3009) >= 10 and actor:GetAttackPassedTime(3017) >= 10 and actor:GetAttackPassedTime(3021) >= 10 then
            GOAL_626000_CapitalKnight_Spear_Act05(actor, goals, paramTbl)
        elseif random1 <= 40 then
            GOAL_626000_CapitalKnight_Spear_Act24(actor, goals, paramTbl)
        elseif f29_local0 >= 50 then
            GOAL_626000_CapitalKnight_Spear_Act25(actor, goals, paramTbl)
        elseif random2 <= 50 then
            GOAL_626000_CapitalKnight_Spear_Act05(actor, goals, paramTbl)
        else
            GOAL_626000_CapitalKnight_Spear_Act24(actor, goals, paramTbl)
        end
        return true
    elseif actor:IsTargetGuard(TARGET_SELF) and actor:IsInterupt(INTERUPT_FindAttack) and targertDist <= 3 and f29_local0 >= 50 then
        goals:ClearSubGoal()
        GOAL_626000_CapitalKnight_Spear_Act25(actor, goals, paramTbl)
        return true
    elseif actor:IsInterupt(INTERUPT_Damaged) and distance >= 6 then
        goals:ClearSubGoal()
        GOAL_626000_CapitalKnight_Spear_Act40(actor, goals, paramTbl)
        return true
    elseif actor:IsInterupt(INTERUPT_SuccessGuard) and targertDist >= 6 then
        goals:ClearSubGoal()
        GOAL_626000_CapitalKnight_Spear_Act40(actor, goals, paramTbl)
        return true
    else
        return false
    end
end

function GOAL_626000_CapitalKnight_Spear_ActAfter_AdjustSpace(_, goals, _)
    goals:AddSubGoal(GOAL_626000_CapitalKnight_Spear_AfterAttackAct, 10)
end

RegisterTableGoal(GOAL_626000_CapitalKnight_Spear_AfterAttackAct, "GOAL_626000_CapitalKnight_Spear_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_626000_CapitalKnight_Spear_AfterAttackAct, true)

Goal.Activate = function (_, actor, arg2)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetHpRate(TARGET_SELF)
    local f31_local0 = {}
    if actor:HasSpecialEffectId(TARGET_SELF, 16269) then
        if distance >= 7 then
            f31_local0[1] = 100
            f31_local0[2] = 0
            f31_local0[3] = 0
            f31_local0[4] = 0
            f31_local0[5] = 0
        elseif distance >= 5 then
            f31_local0[1] = 100
            f31_local0[2] = 0
            f31_local0[3] = 0
            f31_local0[4] = 0
            f31_local0[5] = 0
        elseif distance >= 2.5 then
            f31_local0[1] = 100
            f31_local0[2] = 0
            f31_local0[3] = 0
            f31_local0[4] = 0
            f31_local0[5] = 0
        else
            f31_local0[1] = 100
            f31_local0[2] = 0
            f31_local0[3] = 0
            f31_local0[4] = 0
            f31_local0[5] = 0
        end
    elseif distance >= 7 then
        f31_local0[1] = 100
        f31_local0[2] = 0
        f31_local0[3] = 0
        f31_local0[4] = 0
        f31_local0[5] = 0
    elseif distance >= 5 then
        f31_local0[1] = 20
        f31_local0[2] = 80
        f31_local0[3] = 0
        f31_local0[4] = 0
        f31_local0[5] = 0
    elseif distance >= 2.5 then
        f31_local0[1] = 0
        f31_local0[2] = 40
        f31_local0[3] = 60
        f31_local0[4] = 0
        f31_local0[5] = 0
    else
        f31_local0[1] = 0
        f31_local0[2] = 0
        f31_local0[3] = 100
        f31_local0[4] = 0
        f31_local0[5] = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 16260) then
        f31_local0[4] = 0
        f31_local0[5] = 0
    end
    if not not actor:HasSpecialEffectId(TARGET_ENE_0, 30) or actor:HasSpecialEffectAttribute(TARGET_ENE_0, SP_EFFECT_TYPE_TARGET_DOWN) then
        f31_local0[1] = 100
        f31_local0[2] = 0
        f31_local0[3] = 0
        f31_local0[4] = 0
        f31_local0[5] = 0
    end
    local f31_local1 = SelectOddsIndex(actor, f31_local0)
    if f31_local1 == 1 then
    elseif f31_local1 == 2 then
        GOAL_626000_CapitalKnight_Spear_Act21(actor, arg2, paramTbl)
    elseif f31_local1 == 3 then
        GOAL_626000_CapitalKnight_Spear_Act22(actor, arg2, paramTbl)
    elseif f31_local1 == 4 then
        GOAL_626000_CapitalKnight_Spear_Act23(actor, arg2, paramTbl)
    else
        GOAL_626000_CapitalKnight_Spear_Act24(actor, arg2, paramTbl)
    end
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end
