RegisterTableGoal(GOAL_NPC_KingSeekerA_2, "GOAL_NPC_KingSeekerA_2")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_NPC_KingSeekerA_2, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_Rolling", 4.4)
    actor:SetStringIndexedNumber("Dist_BackStep", 2.6)
    actor:SetStringIndexedNumber("AddDistWalk", 0)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local probabilities = {}
    local acts = {}
    local f2_local0 = {}
    Common_Clear_Param(probabilities, acts, f2_local0)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f2_local1 = actor:GetSp(TARGET_SELF)
    if actor:GetHpRate(TARGET_SELF) <= 0.5 and not actor:HasSpecialEffectId(TARGET_SELF, 5110) and not actor:HasSpecialEffectId(TARGET_SELF, 3150) then
        if distance >= 5 then
            probabilities[42] = 100
        else
            probabilities[1] = 10
            probabilities[2] = 1
            probabilities[21] = 15
            probabilities[22] = 0
            probabilities[23] = 5
            probabilities[24] = 40
            probabilities[41] = 20
            probabilities[42] = 10
        end
    elseif f2_local1 < 30 then
        if distance >= 5 then
            probabilities[1] = 1
            probabilities[2] = 1
            probabilities[22] = 20
            probabilities[40] = 40
            probabilities[41] = 0
        else
            probabilities[1] = 1
            probabilities[2] = 1
            probabilities[23] = 20
            probabilities[24] = 0
            probabilities[40] = 0
            probabilities[41] = 40
        end
    elseif distance >= 4 then
        probabilities[1] = 30
        probabilities[2] = 10
        probabilities[3] = 0
        probabilities[4] = 10
        probabilities[5] = 20
        probabilities[20] = 30
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 0
        probabilities[40] = 0
        probabilities[41] = 0
    elseif distance >= 1.8 then
        probabilities[1] = 25
        probabilities[2] = 10
        probabilities[3] = 0
        probabilities[4] = 5
        probabilities[5] = 10
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 20
        probabilities[23] = 10
        probabilities[24] = 0
        probabilities[25] = 0
        probabilities[40] = 20
        probabilities[41] = 0
    else
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[20] = 0
        probabilities[21] = 20
        probabilities[22] = 20
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 0
        probabilities[40] = 0
        probabilities[41] = 0
        if actor:IsTargetGuard(TARGET_ENE_0) then
            probabilities[3] = 40
        end
    end
    if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_BackStep")) == false then
        probabilities[21] = 0
    end
    if SpaceCheck(actor, goals, -45, actor:GetStringIndexedNumber("Dist_Rolling")) == false and SpaceCheck(actor, goals, 45, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        probabilities[22] = 0
    end
    if SpaceCheck(actor, goals, -90, actor:GetStringIndexedNumber("Dist_Rolling")) == false and SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        probabilities[23] = 0
    end
    if SpaceCheck(actor, goals, -135, actor:GetStringIndexedNumber("Dist_Rolling")) == false and SpaceCheck(actor, goals, 135, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        probabilities[24] = 0
    end
    if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        probabilities[24] = 0
    end
    if SpaceCheck(actor, goals, 180, 1) == false then
        probabilities[41] = 0
    end
    if SpaceCheck(actor, goals, -90, 1) == false and SpaceCheck(actor, goals, 90, 1) == false then
        probabilities[40] = 0
    end
    if f2_local1 < 20 then
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
    end
    acts[1] = REGIST_FUNC(actor, goals, NPC_KingSeekerA_2_Act01)
    acts[2] = REGIST_FUNC(actor, goals, NPC_KingSeekerA_2_Act02)
    acts[3] = REGIST_FUNC(actor, goals, NPC_KingSeekerA_2_Act03)
    acts[4] = REGIST_FUNC(actor, goals, NPC_KingSeekerA_2_Act04)
    acts[5] = REGIST_FUNC(actor, goals, NPC_KingSeekerA_2_Act05)
    acts[19] = REGIST_FUNC(actor, goals, NPC_KingSeekerA_2_Act19)
    acts[20] = REGIST_FUNC(actor, goals, NPC_KingSeekerA_2_Act20)
    acts[21] = REGIST_FUNC(actor, goals, NPC_KingSeekerA_2_Act21)
    acts[22] = REGIST_FUNC(actor, goals, NPC_KingSeekerA_2_Act22)
    acts[23] = REGIST_FUNC(actor, goals, NPC_KingSeekerA_2_Act23)
    acts[24] = REGIST_FUNC(actor, goals, NPC_KingSeekerA_2_Act24)
    acts[25] = REGIST_FUNC(actor, goals, NPC_KingSeekerA_2_Act25)
    acts[40] = REGIST_FUNC(actor, goals, NPC_KingSeekerA_2_Act40)
    acts[41] = REGIST_FUNC(actor, goals, NPC_KingSeekerA_2_Act41)
    acts[42] = REGIST_FUNC(actor, goals, NPC_KingSeekerA_2_Act42)
    acts[43] = REGIST_FUNC(actor, goals, NPC_KingSeekerA_2_Act43)
    acts[44] = REGIST_FUNC(actor, goals, NPC_KingSeekerA_2_Act44)
    acts[45] = REGIST_FUNC(actor, goals, NPC_KingSeekerA_2_Act45)
    acts[46] = REGIST_FUNC(actor, goals, NPC_KingSeekerA_2_Act46)
    acts[47] = REGIST_FUNC(actor, goals, NPC_KingSeekerA_2_Act47)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, NPC_KingSeekerA_2_ActAfter_AdjustSpace), f2_local0)
end

function NPC_KingSeekerA_2_Act19(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f3_local0 = actor:GetSp(TARGET_SELF)
    local f3_local1 = 2
    if actor:IsBothHandMode(TARGET_SELF) then
        f3_local1 = 2.8
    end
    if not actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f3_local2 = f3_local1
    local f3_local3 = f3_local1 + 0
    local f3_local4 = f3_local1 + 2
    local f3_local5 = 100
    local f3_local6 = 1.8
    local f3_local7 = 2
    local distance = f3_local2 + 3
    if f3_local0 < 50 then
        local f3_local8 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f3_local2, f3_local3, f3_local4, f3_local5, f3_local8, f3_local6, f3_local7)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, f3_local1, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 3, TARGET_ENE_0, distance, TARGET_ENE_0, false, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerA_2_Act01(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f4_local0 = actor:GetSp(TARGET_SELF)
    local success_distance = 2
    if actor:IsBothHandMode(TARGET_SELF) then
        success_distance = 2.8
    end
    if not actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    if not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f4_local1 = success_distance
    local f4_local2 = success_distance + 2
    local f4_local3 = success_distance + 2
    local f4_local4 = 50
    local f4_local5 = 1.8
    local f4_local6 = 2
    if f4_local0 < 20 then
        local f4_local7 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f4_local1, f4_local2, f4_local3, f4_local4, f4_local7, f4_local5, f4_local6)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
    if f4_local0 >= 42 and random < 40 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        if f4_local0 >= 83 and random < 40 then
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
        elseif f4_local0 >= 83 then
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
        end
    elseif f4_local0 >= 42 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L1, TARGET_ENE_0, success_distance, 0, 0)
        if f4_local0 >= 84 and random < 40 then
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
        elseif f4_local0 >= 84 then
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
        end
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerA_2_Act02(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f5_local0 = actor:GetSp(TARGET_SELF)
    local success_distance = 2.4
    if actor:IsBothHandMode(TARGET_SELF) then
        success_distance = 3.2
    end
    if not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f5_local1 = success_distance
    local f5_local2 = success_distance + 2
    local f5_local3 = success_distance + 2
    local f5_local4 = 50
    local f5_local5 = 1.8
    local f5_local6 = 2
    if f5_local0 < 20 then
        local f5_local7 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f5_local1, f5_local2, f5_local3, f5_local4, f5_local7, f5_local5, f5_local6)
    if random1 <= 50 and f5_local7 > 0 and success_distance <= distance then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.4, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.4, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        end
    end
    if f5_local0 >= 58 and random0 > 60 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    elseif f5_local0 >= 58 and random0 > 70 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, 999, 0, 0)
    elseif random1 <= 80 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerA_2_Act03(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f6_local0 = actor:GetSp(TARGET_SELF)
    local f6_local1 = 0.9
    if actor:IsBothHandMode(TARGET_SELF) then
        f6_local1 = 0.9
    end
    local f6_local2 = f6_local1
    local f6_local3 = f6_local1 + 2
    local f6_local4 = f6_local1 + 2
    local f6_local5 = 50
    local f6_local6 = 3.8
    local f6_local7 = 4
    if f6_local0 < 20 then
        local f6_local8 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f6_local2, f6_local3, f6_local4, f6_local5, f6_local8, f6_local6, f6_local7)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Up_R1, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerA_2_Act04(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f7_local0 = actor:GetSp(TARGET_SELF)
    local f7_local1 = 4
    if actor:IsBothHandMode(TARGET_SELF) then
        f7_local1 = 4
    end
    local f7_local2 = f7_local1
    local f7_local3 = f7_local1 + 2
    local f7_local4 = f7_local1 + 2
    local f7_local5 = 50
    local f7_local6 = 1.8
    local f7_local7 = 2
    if f7_local0 < 20 then
        local f7_local8 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f7_local2, f7_local3, f7_local4, f7_local5, f7_local8, f7_local6, f7_local7)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Up_R2, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerA_2_Act05(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f8_local0 = actor:GetSp(TARGET_SELF)
    local success_distance = 4.2
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f8_local1 = success_distance
    local f8_local2 = success_distance + 2
    local f8_local3 = success_distance + 2
    local f8_local4 = 50
    local f8_local5 = 1.8
    local f8_local6 = 2
    if f8_local0 < 20 then
        local f8_local7 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f8_local1, f8_local2, f8_local3, f8_local4, f8_local7, f8_local5, f8_local6)
    if f8_local0 >= 86 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
    elseif f8_local0 >= 43 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L1, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerA_2_Act20(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f9_local0 = actor:GetSp(TARGET_SELF)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    local f9_local1 = nil
    if distance >= 1 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            local f9_local2 = 100
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f9_local2 = f9_local2 + 0
            end
            if random <= f9_local2 then
                f9_local1 = 4
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        elseif actor:IsBothHandMode(TARGET_SELF) then
            local f9_local2 = 0
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f9_local2 = f9_local2 - 0
            end
            if random <= f9_local2 then
                f9_local1 = 4
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        end
    end
    local f9_local2 = f9_local1
    if f9_local0 < 20 then
        local f9_local3 = -1
    end
    if random <= 60 then
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f9_local2, TARGET_SELF, f9_local3)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f9_local2, TARGET_SELF, f9_local3)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerA_2_Act21(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f10_local0 = actor:GetSp(TARGET_SELF)
    if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_BackStep")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
        if random0 <= 55 and f10_local0 > 20 and distance <= 4.2 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
            if f10_local0 >= 63 then
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
            elseif f10_local0 >= 106 then
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L1, TARGET_ENE_0, AttDist, 0, 0)
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
            end
        elseif random0 <= 80 and f10_local0 > 20 and distance <= 4.2 then
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
        elseif random0 <= 90 and f10_local0 > 20 and distance <= 4 then
            if random1 <= 60 then
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, AttDist, 0, 0)
            end
        end
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerA_2_Act22(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f11_local0 = actor:GetSp(TARGET_SELF)
    if distance >= 5 and SpaceCheck(actor, goals, 0, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Up_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, -45, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        if SpaceCheck(actor, goals, 45, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            if random <= 50 then
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            end
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
        end
    elseif SpaceCheck(actor, goals, 45, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
    end
    if random <= 55 and f11_local0 > 20 and distance <= 2.7 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
    elseif random <= 90 and f11_local0 > 20 and distance <= 2.7 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerA_2_Act23(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f12_local0 = actor:GetSp(TARGET_SELF)
    if SpaceCheck(actor, goals, -90, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        if SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            if random <= 50 then
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            end
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
        end
    elseif SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
    end
    if random <= 55 and f12_local0 > 20 and distance <= 2.3 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
    elseif random <= 90 and f12_local0 > 20 and distance <= 2.3 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerA_2_Act24(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f13_local0 = actor:GetSp(TARGET_SELF)
    if distance <= 1 and SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Down_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, -135, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        if SpaceCheck(actor, goals, 135, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            if random <= 50 then
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            end
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
        end
    elseif SpaceCheck(actor, goals, 135, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
    end
    if random <= 55 and f13_local0 > 20 and distance <= 1.3 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
    elseif random <= 90 and f13_local0 > 20 and distance <= 1.3 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerA_2_Act25(arg0, goals, _)
    arg0:ChangeEquipItem(2)
    arg0:SetStringIndexedNumber("item_Knife", arg0:GetStringIndexedNumber("item_Knife") - 1)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerA_2_Act40(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f15_local0 = actor:GetSp(TARGET_SELF)
    local f15_local1 = 20
    local f15_local2 = 7
    local f15_local3 = 1.8
    local f15_local4 = 0
    if actor:IsBothHandMode(TARGET_SELF) then
        if f15_local1 <= f15_local0 and random <= 0 then
            f15_local4 = NPC_ATK_L1Hold
        end
    elseif f15_local1 <= f15_local0 and random <= 0 then
        f15_local4 = NPC_ATK_L1Hold
    end
    local f15_local5 = nil
    if SpaceCheck(actor, goals, -90, 1) == true then
        if SpaceCheck(actor, goals, 90, 1) == true then
            if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                f15_local5 = 0
            else
                f15_local5 = 1
            end
        else
            f15_local5 = 0
        end
    elseif SpaceCheck(actor, goals, 90, 1) == true then
        f15_local5 = 1
    else
        GetWellSpace_Odds = 100
        return GetWellSpace_Odds
    end
    if distance < f15_local2 then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, f15_local3, TARGET_ENE_0, f15_local5, actor:GetRandam_Int(75, 90), false, true, f15_local4)
    else
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, f15_local3, TARGET_ENE_0, f15_local5, actor:GetRandam_Int(75, 90), true, true, f15_local4)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerA_2_Act41(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    local distance0 = actor:GetDist(TARGET_ENE_0)
    local f16_local0 = actor:GetSp(TARGET_SELF)
    local f16_local1 = 20
    local f16_local2 = 7
    local f16_local3 = 1.8
    local distance1 = 3.2
    local action = 0
    if actor:IsBothHandMode(TARGET_SELF) then
        if f16_local1 <= f16_local0 and random <= 0 then
            action = NPC_ATK_L1Hold
        end
    elseif f16_local1 <= f16_local0 and random <= 0 then
        action = NPC_ATK_L1Hold
    end
    if distance0 < f16_local2 then
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, f16_local3, TARGET_ENE_0, distance1, TARGET_ENE_0, false, action)
    else
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, f16_local3, TARGET_ENE_0, distance1, TARGET_ENE_0, true, action)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerA_2_Act42(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 3020)
    actor:ChangeEquipItem(0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerA_2_Act43(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerA_2_Act44(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerA_2_Act45(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerA_2_Act46(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture00, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerA_2_Act47(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture03, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerA_2_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    local f26_local0 = actor:GetSp(TARGET_SELF)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_GuardBreak) and distance < 1.2 then
        goals:ClearSubGoal()
        local f26_local1 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 1.15, TARGET_ENE_0, -1, TARGET_SELF, false, 0)
        f26_local1:SetLifeEndSuccess(true)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, -1)
        return true
    elseif actor:IsInterupt(INTERUPT_Damaged) then
        if actor:IsBothHandMode(TARGET_SELF) then
            if distance < 4 and random0 <= 90 and f26_local0 >= 20 then
                goals:ClearSubGoal()
                NPC_KingSeekerA_2_Act22(actor, goals, paramTbl)
                return true
            end
        elseif distance < 4 and random0 <= 25 and f26_local0 >= 20 then
            goals:ClearSubGoal()
            NPC_KingSeekerA_2_Act23(actor, goals)
            return true
        end
    end
    local f26_local2 = 4.2
    local f26_local3 = 65
    if distance < 2.5 and f26_local0 >= 1 and random0 <= f26_local3 and actor:IsInterupt(INTERUPT_ParryTiming) and actor:IsFinishTimer(0) then
        if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_Rolling")) == true and SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == true and SpaceCheck(actor, goals, 270, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            if random1 <= 35 and SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
                goals:ClearSubGoal()
                NPC_KingSeekerA_2_Act24(actor, goals)
            elseif random1 <= 70 then
                goals:ClearSubGoal()
                NPC_KingSeekerA_2_Act23(actor, goals)
            else
                goals:ClearSubGoal()
                NPC_KingSeekerA_2_Act22(actor, goals)
            end
        elseif SpaceCheck(actor, goals, -180, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            goals:ClearSubGoal()
            NPC_KingSeekerA_2_Act24(actor, goals)
        elseif SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == true or SpaceCheck(actor, goals, 270, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            goals:ClearSubGoal()
            NPC_KingSeekerA_2_Act23(actor, goals)
        else
            goals:ClearSubGoal()
            NPC_KingSeekerA_2_Act22(actor, goals)
        end
        actor:SetTimer(0, 2)
        return true
    elseif distance < f26_local2 and distance > 2.5 and random0 <= f26_local3 and actor:IsInterupt(INTERUPT_FindAttack) and SpaceCheck(actor, goals, -180, actor:GetStringIndexedNumber("Dist_BackStep")) == true and actor:IsFinishTimer(0) then
        if f26_local0 >= 1 then
            goals:ClearSubGoal()
            NPC_KingSeekerA_2_Act21(actor, goals)
        end
        actor:SetTimer(0, 2)
        return true
    elseif actor:IsInterupt(INTERUPT_Shoot) and random0 <= 65 and f26_local0 >= 20 then
        goals:ClearSubGoal()
        NPC_KingSeekerA_2_Act23(actor, goals)
        return true
    elseif actor:IsInterupt(INTERUPT_ParryTiming) and actor:IsBothHandMode(TARGET_SELF) and distance < 1 and random0 <= 10 and f26_local0 >= 60 then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.1, NPC_ATK_L2, TARGET_ENE_0, 999, 0, 0)
        return true
    elseif actor:IsInterupt(INTERUPT_SuccessParry) then
        goals:ClearSubGoal()
        local f26_local4 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 1, TARGET_ENE_0, -1, TARGET_SELF, false, 0)
        f26_local4:SetLifeEndSuccess(true)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, -1)
        return true
    elseif actor:IsInterupt(INTERUPT_UseItem) then
        if distance < 6 then
            if random0 <= 100 and f26_local0 >= 20 then
                goals:ClearSubGoal()
                NPC_KingSeekerA_2_Act05(actor, goals)
            end
        elseif random0 <= 100 and f26_local0 >= 20 then
            goals:ClearSubGoal()
            NPC_KingSeekerA_2_Act20(actor, goals)
        end
        return true
    else
        return false
    end
end
