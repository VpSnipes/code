RegisterTableGoal(GOAL_NPC_Forest_Keeper1, "GOAL_NPC_Forest_Keeper1")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_NPC_Forest_Keeper1, true)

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
    actor:GetHpRate(TARGET_SELF)
    local f2_local1 = actor:GetSp(TARGET_SELF)
    if f2_local1 <= 50 and distance <= 2 then
        probabilities[24] = 40
        probabilities[40] = 0
        probabilities[41] = 60
    elseif f2_local1 <= 50 then
        probabilities[40] = 100
        probabilities[41] = 0
    elseif distance >= 7 then
        probabilities[1] = 20
        probabilities[2] = 20
        probabilities[3] = 30
        probabilities[6] = 0
        probabilities[15] = 0
        probabilities[20] = 50
        probabilities[21] = 0
        probabilities[22] = 40
        probabilities[23] = 10
        probabilities[24] = 0
        probabilities[40] = 0
        probabilities[41] = 0
    elseif distance >= 3 then
        probabilities[1] = 20
        probabilities[2] = 20
        probabilities[3] = 40
        probabilities[6] = 20
        probabilities[15] = 20
        probabilities[20] = 30
        probabilities[21] = 10
        probabilities[22] = 30
        probabilities[23] = 30
        probabilities[24] = 10
        probabilities[40] = 10
        probabilities[41] = 0
    elseif distance >= 1 then
        probabilities[1] = 20
        probabilities[2] = 20
        probabilities[3] = 35
        probabilities[6] = 20
        probabilities[15] = 20
        probabilities[20] = 0
        probabilities[21] = 10
        probabilities[22] = 20
        probabilities[23] = 40
        probabilities[24] = 30
        probabilities[40] = 30
        probabilities[41] = 30
    else
        probabilities[1] = 20
        probabilities[2] = 20
        probabilities[3] = 35
        probabilities[6] = 20
        probabilities[15] = 20
        probabilities[20] = 0
        probabilities[21] = 20
        probabilities[22] = 10
        probabilities[23] = 60
        probabilities[24] = 40
        probabilities[40] = 30
        probabilities[41] = 50
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 5111) then
        probabilities[25] = 0
    end
    if actor:IsTargetGuard(TARGET_ENE_0) then
        probabilities[5] = probabilities[5] + 10
        probabilities[15] = probabilities[15] + 20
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
    acts[1] = REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_Act01)
    acts[2] = REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_Act02)
    acts[3] = REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_Act03)
    acts[4] = REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_Act04)
    acts[5] = REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_Act05)
    acts[6] = REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_Act06)
    acts[15] = REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_Act15)
    acts[19] = REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_Act19)
    acts[20] = REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_Act20)
    acts[21] = REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_Act21)
    acts[22] = REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_Act22)
    acts[23] = REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_Act23)
    acts[24] = REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_Act24)
    acts[25] = REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_Act25)
    acts[26] = REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_Act26)
    acts[40] = REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_Act40)
    acts[41] = REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_Act41)
    acts[42] = REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_Act42)
    acts[43] = REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_Act43)
    acts[44] = REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_Act44)
    acts[45] = REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_Act45)
    acts[46] = REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_Act46)
    acts[47] = REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_Act47)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, NPC_Forest_Keeper1_ActAfter_AdjustSpace), f2_local0)
end

function NPC_Forest_Keeper1_Act01(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
        local success_distance = 1.6 + 1
    end
    local f3_local0 = success_distance
    local f3_local1 = success_distance
    local f3_local2 = success_distance
    local f3_local3 = 0
    local f3_local4 = 0
    local f3_local5 = 1.8
    local f3_local6 = 2
    local f3_local7 = actor:GetSp(TARGET_SELF)
    if success_distance < distance then
        NPC_Approach_Act_Flex(actor, goals, f3_local0, f3_local1, f3_local2, f3_local3, f3_local4, f3_local5, f3_local6)
    end
    if f3_local7 <= 40 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    elseif f3_local7 <= 20 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Forest_Keeper1_Act02(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    local success_distance = 2.2
    if actor:IsBothHandMode(TARGET_SELF) then
        success_distance = 2.5
    end
    local f4_local0 = success_distance
    local f4_local1 = success_distance
    local f4_local2 = success_distance
    local f4_local3 = 0
    local f4_local4 = 0
    local f4_local5 = 1.8
    local f4_local6 = 2
    local f4_local7 = actor:GetSp(TARGET_SELF)
    if success_distance < distance then
        NPC_Approach_Act_Flex(actor, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    end
    if f4_local7 >= 35 and random0 > 60 then
        if random1 <= 50 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
        elseif random1 <= 75 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, 999, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, success_distance, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
        end
    elseif random1 <= 50 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Forest_Keeper1_Act03(actor, goals, _)
    local distance0 = 4.4
    actor:GetRandam_Int(1, 100)
    local distance1 = actor:GetDist(TARGET_ENE_0)
    if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    if not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    if distance0 < distance1 then
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_ENE_0, distance0, TARGET_SELF, false, -1)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpHold_L2Hold, TARGET_ENE_0, 999, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R2, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpHold_L2Hold, TARGET_ENE_0, 999, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R2, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Forest_Keeper1_Act06(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local success_distance = 1.7
    if actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f6_local0 = actor:GetSp(TARGET_SELF)
    NPC_Approach_Act_Flex(actor, goals, success_distance, success_distance, success_distance, 0, 0, 1.8, 2)
    if f6_local0 <= 40 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
    elseif f6_local0 <= 20 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L1, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Forest_Keeper1_Act15(arg0, goals, _)
    local f7_local0 = 2.2
    local f7_local1 = 2.2
    local f7_local2 = 2.2
    local f7_local3 = 0
    local f7_local4 = 0
    local f7_local5 = 1.8
    local f7_local6 = 2
    NPC_Approach_Act_Flex(arg0, goals, f7_local0, f7_local1, f7_local2, f7_local3, f7_local4, f7_local5, f7_local6)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Up_R1, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Forest_Keeper1_Act19(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f8_local0 = actor:GetSp(TARGET_SELF)
    local f8_local1 = 1.6
    if actor:IsBothHandMode(TARGET_SELF) then
        f8_local1 = 1.7
    end
    if not actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f8_local2 = f8_local1
    local f8_local3 = f8_local1 + 0
    local f8_local4 = f8_local1 + 2
    local f8_local5 = 100
    local f8_local6 = 1.8
    local f8_local7 = 2
    local distance = f8_local2 + 3
    if f8_local0 < 50 then
        local f8_local8 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f8_local2, f8_local3, f8_local4, f8_local5, f8_local8, f8_local6, f8_local7)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, f8_local1, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 3, TARGET_ENE_0, distance, TARGET_ENE_0, false, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Forest_Keeper1_Act20(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    local f9_local0 = 3
    local f9_local1 = 2.5
    if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
        f9_local0 = 4
        f9_local1 = 4.5
    end
    if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    if random <= 50 then
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f9_local0, TARGET_SELF, -1)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f9_local1, TARGET_SELF, -1)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Forest_Keeper1_Act21(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f10_local0 = actor:GetSp(TARGET_SELF)
    if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_BackStep")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    if random <= 80 and f10_local0 > 0 then
        local f10_local1 = 3
        local f10_local2 = 2.5
        local f10_local3 = 50
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f10_local1 = 4
            f10_local2 = 4.5
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f10_local1, f10_local2, f10_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Forest_Keeper1_Act22(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f11_local0 = actor:GetSp(TARGET_SELF)
    if actor:GetDist(TARGET_ENE_0) >= 5 and SpaceCheck(actor, goals, 0, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 5, NPC_ATK_Up_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, -45, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        if SpaceCheck(actor, goals, 45, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            if random0 <= 50 then
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 5, NPC_ATK_UpLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 5, NPC_ATK_UpRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            end
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 5, NPC_ATK_UpLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
        end
    elseif SpaceCheck(actor, goals, 45, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 5, NPC_ATK_UpRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
    end
    if random1 <= 80 and f11_local0 > 0 then
        local f11_local1 = 1.2
        local f11_local2 = 1.5
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f11_local1 = 1.2
            f11_local2 = 1.5
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f11_local1, f11_local2, R1Fate)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Forest_Keeper1_Act23(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f12_local0 = actor:GetSp(TARGET_SELF)
    if SpaceCheck(actor, goals, -90, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        if SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            if random0 <= 50 then
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 5, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 5, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            end
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 5, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
        end
    elseif SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 5, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
    end
    if random1 <= 80 and f12_local0 > 0 then
        local f12_local1 = 1.2
        local f12_local2 = 1.5
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f12_local1 = 1.2
            f12_local2 = 1.5
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f12_local1, f12_local2, R1Fate)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Forest_Keeper1_Act24(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f13_local0 = actor:GetSp(TARGET_SELF)
    if actor:GetDist(TARGET_ENE_0) <= 1 and SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 5, NPC_ATK_Down_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, -135, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        if SpaceCheck(actor, goals, 135, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            if random0 <= 50 then
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 5, NPC_ATK_DownLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 5, NPC_ATK_DownRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            end
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 5, NPC_ATK_DownLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
        end
    elseif SpaceCheck(actor, goals, 135, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 5, NPC_ATK_DownRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
    end
    if random1 <= 80 and f13_local0 > 0 then
        local f13_local1 = 1.2
        local f13_local2 = 1.5
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f13_local1 = 1.2
            f13_local2 = 1.5
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f13_local1, f13_local2, R1Fate)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Forest_Keeper1_Act25(actor, goals, _)
    local random = actor:GetRandam_Int(1, 3)
    actor:ChangeEquipItem(2)
    for actor:SetStringIndexedNumber("item_Knife", actor:GetStringIndexedNumber("item_Knife") - 1), random, 1 - 1 do
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds

end

function NPC_Forest_Keeper1_Act40(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f15_local0 = actor:GetSp(TARGET_SELF)
    local f15_local1 = 20
    local f15_local2 = 1.8
    local f15_local3 = 0
    if actor:IsBothHandMode(TARGET_SELF) then
        if f15_local1 <= f15_local0 and random <= 0 then
            f15_local3 = NPC_ATK_L1Hold
        end
    elseif f15_local1 <= f15_local0 and random <= 0 then
        f15_local3 = NPC_ATK_L1Hold
    end
    local f15_local4 = nil
    if SpaceCheck(actor, goals, -90, 1) == true then
        if SpaceCheck(actor, goals, 90, 1) == true then
            if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                f15_local4 = 0
            else
                f15_local4 = 1
            end
        else
            f15_local4 = 0
        end
    elseif SpaceCheck(actor, goals, 90, 1) == true then
        f15_local4 = 1
    else
        GetWellSpace_Odds = 100
        return GetWellSpace_Odds
    end
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, f15_local2, TARGET_ENE_0, f15_local4, actor:GetRandam_Int(75, 90), false, true, f15_local3)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Forest_Keeper1_Act41(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f16_local0 = actor:GetSp(TARGET_SELF)
    local f16_local1 = 20
    local f16_local2 = 1.8
    local distance = 4
    local action = 0
    if actor:IsBothHandMode(TARGET_SELF) then
        if f16_local1 <= f16_local0 and random <= 0 then
            action = NPC_ATK_L1Hold
        end
    elseif f16_local1 <= f16_local0 and random <= 0 then
        action = NPC_ATK_L1Hold
    end
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, f16_local2, TARGET_ENE_0, distance, TARGET_ENE_0, false, action)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Forest_Keeper1_Act42(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 3020)
    actor:ChangeEquipItem(0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Forest_Keeper1_Act43(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Forest_Keeper1_Act44(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Forest_Keeper1_Act45(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Forest_Keeper1_Act46(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture00, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Forest_Keeper1_Act47(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture03, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Forest_Keeper1_ActAfter_AdjustSpace(_, _, _)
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
    local f26_local1 = 3.5
    local f26_local2 = 100
    if GuardBreak_Act(actor, goals, f26_local1, f26_local2) then
        goals:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_ENE_0, 0, 0, 0)
        local f26_local3 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_ENE_0, 0.4, TARGET_SELF, false, 0)
        f26_local3:SetLifeEndSuccess(true)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, -1)
        return true
    elseif actor:IsInterupt(INTERUPT_FindAttack) then
        if random0 <= 30 and distance <= 3 and not actor:IsBothHandMode(TARGET_SELF) and actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary and actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2, TARGET_ENE_0, 999, 0, -1)
            return true
        end
    elseif actor:IsInterupt(INTERUPT_SuccessParry) then
        local f26_local3 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_ENE_0, 0.4, TARGET_SELF, false, 0)
        f26_local3:SetLifeEndSuccess(true)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, -1)
    end
    local f26_local4 = 4.5
    local f26_local5 = 33
    if distance < 2.5 and f26_local0 >= 1 and random0 <= f26_local5 and actor:IsInterupt(INTERUPT_FindAttack) and actor:IsFinishTimer(0) then
        if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_Rolling")) == true and SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == true and SpaceCheck(actor, goals, 270, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            if random1 <= 20 and SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Down_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            elseif random1 <= 40 then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
                if f26_local0 > 0 and distance <= 2.5 then
                    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, DistToR1, 0, 0)
                end
            elseif random1 <= 60 then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
                if f26_local0 > 0 and distance <= 2.5 then
                    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, DistToR1, 0, 0)
                end
            else
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Up_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
                if f26_local0 > 0 and distance <= 2.5 then
                    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, DistToR1, 0, 0)
                end
            end
        elseif SpaceCheck(actor, goals, -180, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Down_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            if f26_local0 > 0 and distance <= 2.5 then
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, DistToR1, 0, 0)
            end
        elseif SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            if f26_local0 > 0 and distance <= 2.5 then
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, DistToR1, 0, 0)
            end
        elseif SpaceCheck(actor, goals, 270, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            if f26_local0 > 0 and distance <= 2.5 then
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, DistToR1, 0, 0)
            end
        else
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Up_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            if f26_local0 > 0 and distance <= 2.5 then
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, DistToR1, 0, 0)
            end
        end
        actor:SetTimer(0, 2)
        return true
    elseif distance < f26_local4 and random0 <= f26_local5 and actor:IsInterupt(INTERUPT_FindAttack) and SpaceCheck(actor, goals, -180, actor:GetStringIndexedNumber("Dist_BackStep")) == true and actor:IsFinishTimer(0) then
        if f26_local0 >= 12 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
        elseif f26_local0 >= 1 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
        end
        actor:SetTimer(0, 2)
        return true
    elseif actor:IsInterupt(INTERUPT_Shoot) and random0 <= 33 and f26_local0 >= 20 then
        goals:ClearSubGoal()
        NPC_Forest_Keeper1_Act23(actor, goals)
        return true
    else
        return false
    end
end
