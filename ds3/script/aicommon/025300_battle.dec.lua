RegisterTableGoal(GOAL_NPC_KingSeekerC, "GOAL_NPC_KingSeekerC")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_NPC_KingSeekerC, true)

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
    if actor:GetHpRate(TARGET_SELF) <= 0.4 and not actor:HasSpecialEffectId(TARGET_SELF, 5110) and not actor:HasSpecialEffectId(TARGET_SELF, 3150) then
        if distance >= 5 then
            probabilities[42] = 100
        elseif distance >= 1 then
            probabilities[1] = 1
            probabilities[2] = 1
            probabilities[21] = 10
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 40
            probabilities[41] = 40
            probabilities[42] = 10
        else
            probabilities[1] = 10
            probabilities[2] = 1
            probabilities[21] = 5
            probabilities[22] = 5
            probabilities[23] = 5
            probabilities[24] = 60
            probabilities[41] = 10
            probabilities[42] = 5
        end
    elseif f2_local1 < 20 then
        if distance >= 5 then
            probabilities[1] = 1
            probabilities[2] = 1
            probabilities[22] = 20
            probabilities[40] = 20
            probabilities[41] = 0
        else
            probabilities[1] = 1
            probabilities[2] = 1
            probabilities[23] = 10
            probabilities[24] = 10
            probabilities[40] = 0
            probabilities[41] = 20
        end
    elseif distance >= 7 then
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[3] = 0
        probabilities[4] = 20
        probabilities[5] = 120
        probabilities[20] = 20
        probabilities[21] = 0
        probabilities[22] = 20
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[40] = 20
        probabilities[41] = 0
        probabilities[46] = 20
        probabilities[47] = 240
    elseif distance >= 5 then
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[3] = 0
        probabilities[4] = 20
        probabilities[5] = 120
        probabilities[20] = 20
        probabilities[21] = 0
        probabilities[22] = 20
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[40] = 20
        probabilities[41] = 0
        probabilities[46] = 20
        probabilities[47] = 240
    elseif distance >= 3 then
        probabilities[1] = 25
        probabilities[2] = 10
        probabilities[3] = 0
        probabilities[4] = 10
        probabilities[5] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 15
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[40] = 10
        probabilities[41] = 5
        probabilities[46] = 15
        probabilities[47] = 130
    elseif distance >= 1 then
        probabilities[1] = 25
        probabilities[2] = 10
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[20] = 0
        probabilities[21] = 10
        probabilities[22] = 5
        probabilities[23] = 0
        probabilities[24] = 10
        probabilities[40] = 0
        probabilities[41] = 5
        probabilities[46] = 15
        probabilities[47] = 0
    else
        probabilities[1] = 30
        probabilities[2] = 10
        probabilities[3] = 10
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[20] = 0
        probabilities[21] = 5
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 20
        probabilities[40] = 0
        probabilities[41] = 10
        probabilities[46] = 15
        probabilities[47] = 0
    end
    if actor:IsTargetGuard(TARGET_ENE_0) then
    else
    end
    if actor:IsFinishTimer(3) == false then
        probabilities[46] = 0
    end
    if actor:IsFinishTimer(1) == false then
        probabilities[47] = 0
    end
    if actor:IsFinishTimer(2) == false then
        probabilities[5] = 0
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
    if f2_local1 < 40 then
        probabilities[5] = 0
    end
    acts[1] = REGIST_FUNC(actor, goals, NPC_KingSeekerC_Act01)
    acts[2] = REGIST_FUNC(actor, goals, NPC_KingSeekerC_Act02)
    acts[3] = REGIST_FUNC(actor, goals, NPC_KingSeekerC_Act03)
    acts[4] = REGIST_FUNC(actor, goals, NPC_KingSeekerC_Act04)
    acts[5] = REGIST_FUNC(actor, goals, NPC_KingSeekerC_Act05)
    acts[19] = REGIST_FUNC(actor, goals, NPC_KingSeekerC_Act19)
    acts[20] = REGIST_FUNC(actor, goals, NPC_KingSeekerC_Act20)
    acts[21] = REGIST_FUNC(actor, goals, NPC_KingSeekerC_Act21)
    acts[22] = REGIST_FUNC(actor, goals, NPC_KingSeekerC_Act22)
    acts[23] = REGIST_FUNC(actor, goals, NPC_KingSeekerC_Act23)
    acts[24] = REGIST_FUNC(actor, goals, NPC_KingSeekerC_Act24)
    acts[25] = REGIST_FUNC(actor, goals, NPC_KingSeekerC_Act25)
    acts[40] = REGIST_FUNC(actor, goals, NPC_KingSeekerC_Act40)
    acts[41] = REGIST_FUNC(actor, goals, NPC_KingSeekerC_Act41)
    acts[42] = REGIST_FUNC(actor, goals, NPC_KingSeekerC_Act42)
    acts[43] = REGIST_FUNC(actor, goals, NPC_KingSeekerC_Act43)
    acts[44] = REGIST_FUNC(actor, goals, NPC_KingSeekerC_Act44)
    acts[45] = REGIST_FUNC(actor, goals, NPC_KingSeekerC_Act45)
    acts[46] = REGIST_FUNC(actor, goals, NPC_KingSeekerC_Act46)
    acts[47] = REGIST_FUNC(actor, goals, NPC_KingSeekerC_Act47)
    acts[48] = REGIST_FUNC(actor, goals, NPC_KingSeekerC_Act48)
    acts[49] = REGIST_FUNC(actor, goals, NPC_KingSeekerC_Act49)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, NPC_KingSeekerC_ActAfter_AdjustSpace), f2_local0)
end

function NPC_KingSeekerC_Act19(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f3_local0 = actor:GetSp(TARGET_SELF)
    local f3_local1 = 1.8
    if actor:IsBothHandMode(TARGET_SELF) then
        f3_local1 = 1.4
    end
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    if not actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    local f3_local2 = f3_local1
    local f3_local3 = f3_local1 + 0
    local f3_local4 = f3_local1 + 2
    local f3_local5 = 100
    local f3_local6 = 1.8
    local f3_local7 = 2
    local distance = f3_local2 + 3
    if f3_local0 < 20 then
        local f3_local8 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f3_local2, f3_local3, f3_local4, f3_local5, f3_local8, f3_local6, f3_local7)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, f3_local1, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 3, TARGET_ENE_0, distance, TARGET_ENE_0, false, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerC_Act01(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f4_local0 = actor:GetSp(TARGET_SELF)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    local success_distance = nil
    if distance >= 1 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            local f4_local1 = 0
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f4_local1 = f4_local1 + 100
            end
            if random <= f4_local1 then
                success_distance = 1.4
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        elseif actor:IsBothHandMode(TARGET_SELF) then
            local f4_local1 = 100
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f4_local1 = f4_local1 - 100
            end
            if random <= f4_local1 then
                success_distance = 1.8
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        end
    end
    local f4_local1 = success_distance
    local f4_local2 = success_distance
    local f4_local3 = success_distance + 6
    local f4_local4 = 0
    local f4_local5 = 1.8
    local f4_local6 = 2
    if f4_local0 < 30 then
        local f4_local7 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f4_local1, f4_local2, f4_local3, f4_local4, f4_local7, f4_local5, f4_local6)
    if f4_local0 >= 60 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    elseif f4_local0 >= 30 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerC_Act02(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f5_local0 = actor:GetSp(TARGET_SELF)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    local success_distance = nil
    if distance >= 1 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            local f5_local1 = 0
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f5_local1 = f5_local1 + 100
            end
            if random0 <= f5_local1 then
                success_distance = 1.4
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        elseif actor:IsBothHandMode(TARGET_SELF) then
            local f5_local1 = 100
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f5_local1 = f5_local1 - 100
            end
            if random0 <= f5_local1 then
                success_distance = 1.8
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        end
    end
    local f5_local1 = success_distance
    local f5_local2 = success_distance
    local f5_local3 = success_distance + 6
    local f5_local4 = 0
    local f5_local5 = 1.8
    local f5_local6 = 2
    if f5_local0 < 30 then
        local f5_local7 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f5_local1, f5_local2, f5_local3, f5_local4, f5_local7, f5_local5, f5_local6)
    if f5_local0 >= 45 and random0 > 67 then
        if random1 <= 80 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
        elseif random1 <= 90 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, 999, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, success_distance, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
        end
    elseif random1 <= 80 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerC_Act03(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f6_local0 = actor:GetSp(TARGET_SELF)
    local f6_local1 = 2
    if actor:IsBothHandMode(TARGET_SELF) then
        f6_local1 = 2
    end
    if actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    local f6_local2 = f6_local1
    local f6_local3 = f6_local1
    local f6_local4 = f6_local1 + 6
    local f6_local5 = 0
    local f6_local6 = 1.8
    local f6_local7 = 2
    if f6_local0 < 30 then
        local f6_local8 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f6_local2, f6_local3, f6_local4, f6_local5, f6_local8, f6_local6, f6_local7)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Up_R1, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerC_Act04(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f7_local0 = actor:GetSp(TARGET_SELF)
    local f7_local1 = 3.8
    if actor:IsBothHandMode(TARGET_SELF) then
        f7_local1 = 3.8
    end
    if actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    local f7_local2 = f7_local1
    local f7_local3 = f7_local1
    local f7_local4 = f7_local1 + 6
    local f7_local5 = 50
    local f7_local6 = 1.8
    local f7_local7 = 2
    if f7_local0 < 30 then
        local f7_local8 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f7_local2, f7_local3, f7_local4, f7_local5, f7_local8, f7_local6, f7_local7)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Up_R2, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerC_Act05(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f8_local0 = actor:GetSp(TARGET_SELF)
    local f8_local1 = 10
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f8_local2 = f8_local1
    local f8_local3 = f8_local1
    local f8_local4 = f8_local1 + 4
    local f8_local5 = 50
    local f8_local6 = 1.8
    local f8_local7 = 2
    if f8_local0 < 30 then
        local f8_local8 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f8_local2, f8_local3, f8_local4, f8_local5, f8_local8, f8_local6, f8_local7)
    local f8_local9 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2, TARGET_ENE_0, 999, 0, 0)
    f8_local9:TimingSetTimer(2, actor:GetRandam_Float(2.5, 3.5), UPDATE_SUCCESS)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerC_Act20(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f9_local0 = actor:GetSp(TARGET_SELF)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    local f9_local1 = nil
    if distance >= 1 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            local f9_local2 = 50
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f9_local2 = f9_local2 + 50
            end
            if random <= f9_local2 then
                f9_local1 = 4
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        elseif actor:IsBothHandMode(TARGET_SELF) then
            local f9_local2 = 50
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f9_local2 = f9_local2 - 50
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
    if random <= 65 then
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f9_local2, TARGET_SELF, f9_local3)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f9_local2, TARGET_SELF, f9_local3)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerC_Act21(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f10_local0 = actor:GetSp(TARGET_SELF)
    if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_BackStep")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    if random <= 80 and f10_local0 > 0 then
        local f10_local1 = 4
        local f10_local2 = 4
        local f10_local3 = 70
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f10_local1 = 4
            f10_local2 = 4
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f10_local1, f10_local2, f10_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerC_Act22(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f11_local0 = actor:GetSp(TARGET_SELF)
    if actor:GetDist(TARGET_ENE_0) >= 5 and SpaceCheck(actor, goals, 0, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Up_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, -45, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        if SpaceCheck(actor, goals, 45, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            if random0 <= 50 then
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
    if random1 <= 80 and f11_local0 > 20 then
        local f11_local1 = 2
        local f11_local2 = 2
        local f11_local3 = 70
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f11_local1 = 2
            f11_local2 = 2
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f11_local1, f11_local2, f11_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerC_Act23(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f12_local0 = actor:GetSp(TARGET_SELF)
    if SpaceCheck(actor, goals, -90, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        if SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            if random0 <= 50 then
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
    if random1 <= 80 and f12_local0 > 20 then
        local f12_local1 = 2 - 1
        local f12_local2 = 2 - 1
        local f12_local3 = 70
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f12_local1 = 2
            f12_local2 = 2
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f12_local1, f12_local2, f12_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerC_Act24(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f13_local0 = actor:GetSp(TARGET_SELF)
    if actor:GetDist(TARGET_ENE_0) <= 1 and SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Down_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, -135, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        if SpaceCheck(actor, goals, 135, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            if random0 <= 50 then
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
    if random1 <= 60 and f13_local0 > 20 then
        local f13_local1 = 2 - 1
        local f13_local2 = 2 - 1
        local f13_local3 = 70
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f13_local1 = 2
            f13_local2 = 2
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f13_local1, f13_local2, f13_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerC_Act25(arg0, goals, _)
    arg0:ChangeEquipItem(2)
    arg0:SetStringIndexedNumber("item_Knife", arg0:GetStringIndexedNumber("item_Knife") - 1)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerC_Act40(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f15_local0 = actor:GetSp(TARGET_SELF)
    local f15_local1 = 30
    local f15_local2 = 0
    local f15_local3 = 1.8
    local f15_local4 = 0
    if actor:IsBothHandMode(TARGET_SELF) then
        if f15_local1 <= f15_local0 and random <= 100 then
            f15_local4 = NPC_ATK_L1Hold
        end
    elseif f15_local1 <= f15_local0 and actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary and random <= 100 then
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

function NPC_KingSeekerC_Act41(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    local distance0 = actor:GetDist(TARGET_ENE_0)
    local f16_local0 = actor:GetSp(TARGET_SELF)
    local f16_local1 = 30
    local f16_local2 = 2
    local f16_local3 = 1.8
    local distance1 = 4
    local action = 0
    if actor:IsBothHandMode(TARGET_SELF) then
        if f16_local1 <= f16_local0 and random <= 100 then
            action = NPC_ATK_L1Hold
        end
    elseif f16_local1 <= f16_local0 and actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary and random <= 100 then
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

function NPC_KingSeekerC_Act42(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 3020)
    actor:ChangeEquipItem(0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerC_Act43(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerC_Act44(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerC_Act45(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerC_Act46(actor, goals, _)
    actor:ChangeEquipMagic(0)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f21_local0 = actor:GetSp(TARGET_SELF)
    local f21_local1 = 4
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    if actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    local f21_local2 = f21_local1
    local f21_local3 = f21_local1
    local f21_local4 = f21_local1 + 6
    local f21_local5 = 0
    local f21_local6 = 1.8
    local f21_local7 = 2
    if f21_local0 < 30 then
        local f21_local8 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f21_local2, f21_local3, f21_local4, f21_local5, f21_local8, f21_local6, f21_local7)
    local f21_local9 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
    f21_local9:SetLifeEndSuccess(true)
    goals:AddSubGoal(GOAL_COMMON_Wait, 1.2, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerC_Act47(actor, goals, _)
    actor:ChangeEquipMagic(1)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    actor:GetSp(TARGET_SELF)
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    if actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    local f22_local0 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
    f22_local0 = f22_local0:TimingSetTimer(1, actor:GetRandam_Int(10, 20), UPDATE_SUCCESS)
    f22_local0:SetLifeEndSuccess(true)
    goals:AddSubGoal(GOAL_COMMON_Wait, 1.5, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerC_Act48(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture00, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerC_Act49(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture03, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_KingSeekerC_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    local f28_local0 = actor:GetSp(TARGET_SELF)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_GuardBreak) and distance < 4 then
        goals:ClearSubGoal()
        local f28_local1 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 1.1, TARGET_ENE_0, -1, TARGET_SELF, false, 0)
        f28_local1:SetLifeEndSuccess(true)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, -1)
    end
    if actor:IsInterupt(INTERUPT_Damaged) then
        if actor:IsBothHandMode(TARGET_SELF) then
            if distance < 4 and random0 <= 33 and f28_local0 >= 20 then
                goals:ClearSubGoal()
                NPC_KingSeekerC_Act24(actor, goals)
                return true
            end
        elseif actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary then
            if distance < 2 and random0 <= 33 and f28_local0 >= 20 then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1, TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
                return true
            end
        elseif distance < 2 and random0 <= 33 and f28_local0 >= 20 then
            goals:ClearSubGoal()
            NPC_KingSeekerC_Act24(actor, goals)
            return true
        end
    end
    local f28_local2 = 4
    local f28_local3 = 40
    local f28_local4 = 100
    if distance < 2.5 and f28_local0 >= 1 and random0 <= f28_local3 and actor:IsInterupt(INTERUPT_ParryTiming) and actor:IsFinishTimer(0) then
        if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_Rolling")) == true and SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == true and SpaceCheck(actor, goals, 270, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            if random1 <= 30 and SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
                goals:ClearSubGoal()
                NPC_KingSeekerC_Act24(actor, goals)
            elseif random1 <= 70 then
                goals:ClearSubGoal()
                NPC_KingSeekerC_Act23(actor, goals)
            else
                goals:ClearSubGoal()
                NPC_KingSeekerC_Act22(actor, goals)
            end
        elseif SpaceCheck(actor, goals, -180, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            goals:ClearSubGoal()
            NPC_KingSeekerC_Act24(actor, goals)
        elseif SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == true or SpaceCheck(actor, goals, 270, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            goals:ClearSubGoal()
            NPC_KingSeekerC_Act23(actor, goals)
        else
            goals:ClearSubGoal()
            NPC_KingSeekerC_Act22(actor, goals)
        end
        actor:SetTimer(0, 2)
        return true
    elseif distance < f28_local2 and distance > 2.5 and random0 <= f28_local3 and actor:IsInterupt(INTERUPT_FindAttack) and SpaceCheck(actor, goals, -180, actor:GetStringIndexedNumber("Dist_BackStep")) == true and actor:IsFinishTimer(0) then
        if f28_local0 >= 12 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
        elseif f28_local0 >= 1 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
        end
        actor:SetTimer(0, 2)
        return true
    elseif distance < f28_local2 and f28_local0 >= 25 and random0 <= f28_local4 and actor:IsInterupt(INTERUPT_ParryTiming) and actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary and actor:IsFinishTimer(0) then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 0.5, TARGET_ENE_0, 6, TARGET_ENE_0, true, NPC_ATK_L1Hold)
        actor:SetTimer(0, 2)
    end
    if actor:IsInterupt(INTERUPT_Shoot) and random0 <= 65 and f28_local0 >= 20 then
        goals:ClearSubGoal()
        NPC_KingSeekerC_Act23(actor, goals)
        return true
    elseif actor:IsInterupt(INTERUPT_UseItem) then
        if distance < 6 then
            if random0 <= 100 and f28_local0 >= 20 then
                goals:ClearSubGoal()
                NPC_KingSeekerC_Act05(actor, goals)
                return true
            end
        elseif random0 <= 100 and f28_local0 >= 20 then
            goals:ClearSubGoal()
            NPC_KingSeekerC_Act20(actor, goals)
            return true
        end
        return true
    else
        return false
    end
end
