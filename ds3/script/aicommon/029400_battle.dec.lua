RegisterTableGoal(GOAL_NPC_Aruba, "GOAL_NPC_Aruba")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_NPC_Aruba, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    goals:AddSubGoal(GOAL_NPC_BlackGhost_Battle, 2)
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_Rolling", 4.4)
    actor:SetStringIndexedNumber("Dist_BackStep", 2.5)
    actor:SetStringIndexedNumber("AddDistWalk", 0)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local probabilities = {}
    local acts = {}
    local f2_local0 = {}
    Common_Clear_Param(probabilities, acts, f2_local0)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetHpRate(TARGET_SELF)
    actor:GetMp(TARGET_SELF)
    local f2_local1 = actor:GetSp(TARGET_SELF)
    if f2_local1 <= 20 and distance <= 3.2 then
        probabilities[1] = 1
        probabilities[24] = 20
        probabilities[40] = 1
        probabilities[41] = 80
    elseif f2_local1 <= 20 then
        probabilities[1] = 1
        probabilities[4] = 60
        probabilities[40] = 40
        probabilities[41] = 1
    elseif distance >= 4 then
        probabilities[1] = 20
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 40
        probabilities[15] = 0
        probabilities[20] = 20
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 20
        probabilities[24] = 0
        probabilities[40] = 0
        probabilities[41] = 0
    elseif distance >= 2.5 then
        probabilities[1] = 0
        probabilities[2] = 40
        probabilities[3] = 20
        probabilities[4] = 0
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 20
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[40] = 20
        probabilities[41] = 0
    elseif distance >= 1 then
        probabilities[1] = 40
        probabilities[2] = 10
        probabilities[3] = 20
        probabilities[4] = 0
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 20
        probabilities[23] = 10
        probabilities[24] = 0
        probabilities[40] = 0
        probabilities[41] = 0
    else
        probabilities[1] = 10
        probabilities[2] = 0
        probabilities[3] = 40
        probabilities[4] = 0
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 20
        probabilities[23] = 0
        probabilities[24] = 30
        probabilities[40] = 0
        probabilities[41] = 0
    end
    if actor:IsTargetGuard(TARGET_ENE_0) then
        probabilities[3] = probabilities[3] + 10
        probabilities[15] = probabilities[15] + 10
    end
    if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_BackStep")) == false then
        probabilities[21] = 0
    end
    if SpaceCheck(actor, goals, -45, actor:GetStringIndexedNumber("Dist_Rolling")) == false or SpaceCheck(actor, goals, 45, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        probabilities[22] = 0
    end
    if SpaceCheck(actor, goals, -90, actor:GetStringIndexedNumber("Dist_Rolling")) == false or SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        probabilities[23] = 0
    end
    if SpaceCheck(actor, goals, -135, actor:GetStringIndexedNumber("Dist_Rolling")) == false or SpaceCheck(actor, goals, 135, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        probabilities[24] = 0
    end
    if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        probabilities[24] = 0
    end
    if f2_local1 <= 0 then
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
    end
    acts[1] = REGIST_FUNC(actor, goals, NPC_Aruba_Act01)
    acts[2] = REGIST_FUNC(actor, goals, NPC_Aruba_Act02)
    acts[3] = REGIST_FUNC(actor, goals, NPC_Aruba_Act03)
    acts[4] = REGIST_FUNC(actor, goals, NPC_Aruba_Act04)
    acts[15] = REGIST_FUNC(actor, goals, NPC_Aruba_Act15)
    acts[20] = REGIST_FUNC(actor, goals, NPC_Aruba_Act20)
    acts[21] = REGIST_FUNC(actor, goals, NPC_Aruba_Act21)
    acts[22] = REGIST_FUNC(actor, goals, NPC_Aruba_Act22)
    acts[23] = REGIST_FUNC(actor, goals, NPC_Aruba_Act23)
    acts[24] = REGIST_FUNC(actor, goals, NPC_Aruba_Act24)
    acts[26] = REGIST_FUNC(actor, goals, NPC_Aruba_Act26)
    acts[40] = REGIST_FUNC(actor, goals, NPC_Aruba_Act40)
    acts[41] = REGIST_FUNC(actor, goals, NPC_Aruba_Act41)
    acts[42] = REGIST_FUNC(actor, goals, NPC_Aruba_Act42)
    acts[43] = REGIST_FUNC(actor, goals, NPC_Aruba_Act43)
    acts[44] = REGIST_FUNC(actor, goals, NPC_Aruba_Act44)
    acts[45] = REGIST_FUNC(actor, goals, NPC_Aruba_Act45)
    acts[46] = REGIST_FUNC(actor, goals, NPC_Aruba_Act46)
    acts[47] = REGIST_FUNC(actor, goals, NPC_Aruba_Act47)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, NPC_Aruba_ActAfter_AdjustSpace), f2_local0)
end

function NPC_Aruba_Act01(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f3_local0 = actor:GetSp(TARGET_SELF)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    local success_distance = nil
    if distance >= 3 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            local f3_local1 = 30
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f3_local1 = f3_local1 + 30
            end
            if random <= f3_local1 then
                success_distance = 1.2
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        elseif actor:IsBothHandMode(TARGET_SELF) then
            local f3_local1 = 70
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f3_local1 = f3_local1 - 10
            end
            if random <= f3_local1 then
                success_distance = 1.93
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        end
    end
    local f3_local1 = success_distance
    local f3_local2 = success_distance + 2
    local f3_local3 = success_distance + 4
    local f3_local4 = 100
    local f3_local5 = 1.8
    local f3_local6 = 2
    if f3_local0 < 20 then
        local f3_local7 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f3_local1, f3_local2, f3_local3, f3_local4, f3_local7, f3_local5, f3_local6)
    if f3_local0 >= 20 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Aruba_Act02(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f4_local0 = actor:GetSp(TARGET_SELF)
    local success_distance = 1.86
    if actor:IsBothHandMode(TARGET_SELF) then
        success_distance = 1.5
    end
    if distance >= 3 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            local f4_local1 = 30
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f4_local1 = f4_local1 + 30
            end
            if random <= f4_local1 then
                DistToR1 = 1.5
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        elseif actor:IsBothHandMode(TARGET_SELF) then
            local f4_local1 = 30
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f4_local1 = f4_local1 - 10
            end
            if random <= f4_local1 then
                DistToR1 = 1.86
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        end
    end
    local f4_local1 = DistToR1
    local f4_local2 = DistToR1 + 2
    local f4_local3 = DistToR1 + 4
    local f4_local4 = 100
    local f4_local5 = 1.8
    local f4_local6 = 2
    if f4_local0 < 20 then
        local f4_local7 = 0
    end
    if distance >= 2.5 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 11, TARGET_ENE_0, success_distance, 0, 0)
    else
        NPC_Approach_Act_Flex(actor, goals, f4_local1, f4_local2, f4_local3, f4_local4, f4_local7, f4_local5, f4_local6)
        if f4_local0 >= 35 and random > 60 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
        end
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Aruba_Act03(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    if not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_ENE_0, 1.5, TARGET_SELF, false, 0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 2, NPC_ATK_L2, TARGET_ENE_0, 999, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 2, NPC_ATK_L2Hold_R2, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Aruba_Act04(actor, goals, _)
    local f6_local0 = 20
    local f6_local1 = 20 + 2
    local f6_local2 = 20 + 2
    local f6_local3 = 0
    local f6_local4 = 0
    local f6_local5 = 1.8
    local f6_local6 = 2
    local f6_local7 = actor:GetSp(TARGET_SELF)
    NPC_Approach_Act_Flex(actor, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local random = actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 2, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
    if f6_local7 >= 1 and SpaceCheck(actor, goals, -45, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_UpRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif f6_local7 >= 1 and SpaceCheck(actor, goals, 45, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_UpLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif f6_local7 >= 1 then
        if random <= 50 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_UpRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_UpLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
        end
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Aruba_Act15(arg0, goals, _)
    local f7_local0 = 1.4
    local f7_local1 = 1.4 + 2
    local f7_local2 = 1.4 + 2
    local f7_local3 = 0
    local f7_local4 = 0
    local f7_local5 = 1.8
    local f7_local6 = 2
    if arg0:IsBothHandMode(TARGET_SELF) then
        f7_local4 = 100
    end
    NPC_Approach_Act_Flex(arg0, goals, f7_local0, f7_local1, f7_local2, f7_local3, f7_local4, f7_local5, f7_local6)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Up_R1, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Aruba_Act20(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    local f8_local0 = 3.5
    local f8_local1 = 3.1
    if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
        f8_local0 = 2.18
        f8_local1 = 3.67
    end
    if random <= 50 then
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f8_local0, TARGET_SELF, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f8_local1, TARGET_SELF, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Aruba_Act21(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    local f9_local0 = actor:GetSp(TARGET_SELF)
    local f9_local1 = actor:GetMp(TARGET_SELF)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    if actor:GetRandam_Int(1, 100) <= 80 and f9_local0 > 0 and f9_local1 >= 0 then
        local f9_local2 = 50
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
        end
        if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            local f9_local3 = 2.18
            local f9_local4 = 2.18
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f9_local3, f9_local4, f9_local2)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Aruba_Act22(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f10_local0 = actor:GetSp(TARGET_SELF)
    local f10_local1 = actor:GetMp(TARGET_SELF)
    if actor:GetDist(TARGET_ENE_0) >= 3.5 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Up_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, -45, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, 45, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif random0 <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    if random1 <= 80 and f10_local0 > 0 and f10_local1 >= 0 then
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
        end
        if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            local f10_local2 = 20
            local f10_local3 = 20
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f10_local2, f10_local3, 100)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Aruba_Act23(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f11_local0 = actor:GetSp(TARGET_SELF)
    local f11_local1 = actor:GetMp(TARGET_SELF)
    if SpaceCheck(actor, goals, -90, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif random0 <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    if distance >= 4 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 2, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
        end
    elseif random1 <= 80 and f11_local0 > 0 and f11_local1 >= 0 then
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
        end
        if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            local f11_local2 = 20
            local f11_local3 = 20
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f11_local2, f11_local3, R1Fate)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Aruba_Act24(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f12_local0 = actor:GetSp(TARGET_SELF)
    local f12_local1 = actor:GetMp(TARGET_SELF)
    if distance <= 1 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Down_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, -135, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, 135, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif random0 <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    if distance >= 4 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 2, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
        end
    elseif random1 <= 80 and f12_local0 > 0 and f12_local1 >= 0 then
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
        end
        if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            local f12_local2 = 20
            local f12_local3 = 20
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f12_local2, f12_local3, R1Fate)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Aruba_Act25(arg0, goals, _)
    arg0:ChangeEquipItem(2)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Aruba_Act40(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    actor:GetSp(TARGET_SELF)
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.2, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, false, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.2, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, false, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Aruba_Act41(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    actor:GetSp(TARGET_SELF)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 1.8, TARGET_ENE_0, 4, TARGET_ENE_0, true, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Aruba_Act42(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 3020)
    actor:ChangeEquipItem(0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Aruba_Act43(arg0, goals, _)
    arg0:ChangeEquipItem(1)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Aruba_Act44(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Aruba_Act45(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Aruba_Act46(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture00, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Aruba_Act47(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture03, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Aruba_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    local f25_local0 = actor:GetSp(TARGET_SELF)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_GuardBreak) and distance < 1 then
        goals:ClearSubGoal()
        local f25_local1 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 1, TARGET_ENE_0, -1, TARGET_SELF, false, 0)
        f25_local1:SetLifeEndSuccess(true)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, -1)
        return true
    elseif actor:IsInterupt(INTERUPT_FindAttack) then
        if distance < 1.8 and random <= 60 then
            goals:ClearSubGoal()
            NPC_Aruba_Act22(actor, goals)
            return true
        elseif distance <= 3 and f25_local0 >= 20 and random <= 40 then
            if random <= 20 then
                goals:ClearSubGoal()
                NPC_GenericB_Act21(actor, goals, paramTbl)
                return true
            else
                goals:ClearSubGoal()
                NPC_Aruba_Act22(actor, goals, paramTbl)
                return true
            end
        end
    end
    return false
end
