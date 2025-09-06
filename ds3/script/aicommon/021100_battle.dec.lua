RegisterTableGoal(GOAL_NPC_Funeral_Knight, "GOAL_NPC_Funeral_Knight")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_NPC_Funeral_Knight, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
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
    local f2_local1 = actor:GetHpRate(TARGET_SELF)
    actor:GetMp(TARGET_SELF)
    local f2_local2 = actor:GetSp(TARGET_SELF)
    local f2_local3 = 2
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 103502000)
    if actor:HasSpecialEffectId(TARGET_SELF, 5020) and distance >= 10 and f2_local1 >= 0.99 then
        probabilities[10] = 1000
    elseif f2_local1 <= 0.6 and actor:GetNumber(0) < f2_local3 and not actor:HasSpecialEffectId(TARGET_SELF, 103581000) then
        if distance >= 6 then
            probabilities[17] = 1000
        else
            probabilities[1] = 125
            probabilities[2] = 125
            probabilities[21] = 100
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 250
            probabilities[40] = 0
            probabilities[41] = 250
            probabilities[17] = 150
        end
    elseif not actor:HasSpecialEffectId(TARGET_SELF, 130022401) and distance >= 6 then
        probabilities[4] = 1000
    elseif f2_local2 <= 40 and distance <= 3.2 then
        probabilities[1] = 1
        probabilities[24] = 200
        probabilities[40] = 1
        probabilities[41] = 800
    elseif f2_local2 <= 60 and distance > 3.2 then
        probabilities[1] = 1
        probabilities[40] = 1000
        probabilities[41] = 1
    elseif distance >= 4 then
        probabilities[1] = 250
        probabilities[2] = 250
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[15] = 0
        probabilities[20] = 500
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[40] = 0
        probabilities[41] = 0
    elseif distance >= 2.5 then
        probabilities[1] = 200
        probabilities[2] = 200
        probabilities[3] = 100
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[15] = 0
        probabilities[20] = 200
        probabilities[21] = 0
        probabilities[22] = 200
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[40] = 100
        probabilities[41] = 0
    elseif distance >= 1 then
        probabilities[1] = 200
        probabilities[2] = 150
        probabilities[3] = 100
        probabilities[4] = 0
        probabilities[5] = 200
        probabilities[15] = 100
        probabilities[20] = 0
        probabilities[21] = 100
        probabilities[22] = 0
        probabilities[23] = 150
        probabilities[24] = 0
        probabilities[40] = 0
        probabilities[41] = 0
    else
        probabilities[1] = 150
        probabilities[2] = 150
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 200
        probabilities[15] = 100
        probabilities[20] = 0
        probabilities[21] = 200
        probabilities[22] = 0
        probabilities[23] = 100
        probabilities[24] = 100
        probabilities[40] = 0
        probabilities[41] = 0
    end
    if not actor:HasSpecialEffectId(TARGET_SELF, 130022401) then
        probabilities[4] = probabilities[4] + 300
    end
    if actor:IsTargetGuard(TARGET_ENE_0) and distance <= 3 then
        probabilities[15] = probabilities[15] + 500
    end
    if (actor:GetWepCateRight(TARGET_ENE_0) == WEP_CATE_Wand or actor:GetWepCateLeft(TARGET_ENE_0) == WEP_CATE_Wand) and not actor:HasSpecialEffectId(TARGET_SELF, 103581000) and distance >= 3 and f2_local1 >= 0.4 then
        probabilities[16] = probabilities[16] + 500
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
    if f2_local2 <= 0 then
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
    end
    acts[1] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act01)
    acts[2] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act02)
    acts[3] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act03)
    acts[4] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act04)
    acts[5] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act05)
    acts[10] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act10)
    acts[15] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act15)
    acts[16] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act16)
    acts[17] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act17)
    acts[19] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act19)
    acts[20] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act20)
    acts[21] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act21)
    acts[22] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act22)
    acts[23] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act23)
    acts[24] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act24)
    acts[26] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act26)
    acts[40] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act40)
    acts[41] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act41)
    acts[42] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act42)
    acts[43] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act43)
    acts[44] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act44)
    acts[45] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act45)
    acts[46] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act46)
    acts[47] = REGIST_FUNC(actor, goals, NPC_Funeral_Knight_Act47)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, NPC_Aruba_ActAfter_AdjustSpace), f2_local0)
end

function NPC_Funeral_Knight_Act01(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f3_local0 = actor:GetSp(TARGET_SELF)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if actor:GetEquipWeaponIndex(ARM_L) == WEP_Secondary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    local success_distance = nil
    if distance >= 3 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            local f3_local1 = 10
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f3_local1 = f3_local1 + 10
            end
            if random <= f3_local1 then
                success_distance = 3.3
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        elseif actor:IsBothHandMode(TARGET_SELF) then
            local f3_local1 = 100
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f3_local1 = f3_local1 - 0
            end
            if random <= f3_local1 then
                success_distance = 3
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        end
    end
    local f3_local1 = success_distance
    local f3_local2 = success_distance + 2
    local f3_local3 = success_distance + 4
    local f3_local4 = 100
    local f3_local5 = 2
    local f3_local6 = 4
    if f3_local0 < 30 then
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

function NPC_Funeral_Knight_Act02(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f4_local0 = actor:GetSp(TARGET_SELF)
    local success_distance = 4
    if actor:IsBothHandMode(TARGET_SELF) then
        success_distance = 3.6
    end
    if actor:GetEquipWeaponIndex(ARM_L) == WEP_Secondary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    if distance >= 3 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            local f4_local1 = 10
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f4_local1 = f4_local1 + 10
            end
            if random0 <= f4_local1 then
                DistToR1 = 3.6
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        elseif actor:IsBothHandMode(TARGET_SELF) then
            local f4_local1 = 100
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f4_local1 = f4_local1 - 0
            end
            if random0 <= f4_local1 then
                DistToR1 = 4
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
    if f4_local0 < 30 then
        local f4_local7 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f4_local1, f4_local2, f4_local3, f4_local4, f4_local7, f4_local5, f4_local6)
    if f4_local0 >= 35 and random1 > 60 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Funeral_Knight_Act03(arg0, goals, _)
    local f5_local0 = 4.5
    local f5_local1 = f5_local0 + 2
    local f5_local2 = f5_local0 + 2
    local f5_local3 = 0
    local f5_local4 = 0
    local f5_local5 = 1.8
    local f5_local6 = 2
    arg0:GetSp(TARGET_SELF)
    NPC_Approach_Act_Flex(arg0, goals, f5_local0, f5_local1, f5_local2, f5_local3, f5_local4, f5_local5, f5_local6)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 2, NPC_ATK_Up_R2, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Funeral_Knight_Act04(actor, goals, _)
    local success_distance0 = 3.3
    local success_distance1 = 3.6
    local random = actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    if actor:GetEquipWeaponIndex(ARM_L) == WEP_Secondary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    if not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    if random <= 40 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 2, NPC_ATK_L2, TARGET_ENE_0, success_distance0, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 2, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 2, NPC_ATK_L2, TARGET_ENE_0, success_distance1, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 2, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Funeral_Knight_Act05(arg0, goals, _)
    local f7_local0 = 1 + 1.5
    local f7_local1 = f7_local0 + 2
    local f7_local2 = f7_local0 + 2
    local f7_local3 = 0
    local f7_local4 = 0
    local f7_local5 = 1.8
    local f7_local6 = 2
    arg0:GetSp(TARGET_SELF)
    if arg0:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    if arg0:GetEquipWeaponIndex(ARM_L) == WEP_Secondary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    NPC_Approach_Act_Flex(arg0, goals, f7_local0, f7_local1, f7_local2, f7_local3, f7_local4, f7_local5, f7_local6)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 2, NPC_ATK_L2, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Funeral_Knight_Act10(arg0, arg1, _)
    local f8_local0 = 5
    local f8_local1 = 999
    local f8_local2 = 999
    local f8_local3 = 0
    local f8_local4 = 0
    local f8_local5 = 15
    local f8_local6 = 0
    NPC_Approach_Act_Flex(arg0, arg1, f8_local0, f8_local1, f8_local2, f8_local3, f8_local4, f8_local5, f8_local6)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function NPC_Funeral_Knight_Act15(arg0, goals, _)
    local f9_local0 = 1.4
    local f9_local1 = 1.4 + 2
    local f9_local2 = 1.4 + 2
    local f9_local3 = 0
    local f9_local4 = 50
    local f9_local5 = 1.8
    local f9_local6 = 2
    if arg0:IsBothHandMode(TARGET_SELF) then
        f9_local4 = 50
    end
    NPC_Approach_Act_Flex(arg0, goals, f9_local0, f9_local1, f9_local2, f9_local3, f9_local4, f9_local5, f9_local6)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Up_R1, TARGET_ENE_0, 999, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Funeral_Knight_Act16(arg0, goals, _)
    arg0:ChangeEquipMagic(0)
    if arg0:GetEquipWeaponIndex(ARM_L) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    elseif arg0:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f10_local0 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_L2, TARGET_ENE_0, 999, 0, 0)
    f10_local0:SetLifeEndSuccess(true)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Funeral_Knight_Act17(arg0, goals, _)
    arg0:ChangeEquipMagic(1)
    if arg0:GetEquipWeaponIndex(ARM_L) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    elseif arg0:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f11_local0 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_L2, TARGET_ENE_0, 999, 0, 0)
    f11_local0:SetLifeEndSuccess(true)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Funeral_Knight_Act19(arg0, goals, _)
    local f12_local0 = 3
    local f12_local1 = f12_local0 + 2
    local f12_local2 = f12_local0 + 4
    local f12_local3 = 75
    local f12_local4 = 0
    local f12_local5 = 2
    local f12_local6 = 4
    NPC_Approach_Act_Flex(arg0, goals, f12_local0, f12_local1, f12_local2, f12_local3, f12_local4, f12_local5, f12_local6)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Funeral_Knight_Act20(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    local f13_local0 = 3.5
    local f13_local1 = 4.5
    if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
        f13_local0 = 3.5
        f13_local1 = 4.5
    end
    if distance <= f13_local0 then
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, 1.5, TARGET_SELF, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    elseif random <= 70 then
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f13_local0, TARGET_SELF, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f13_local1, TARGET_SELF, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Funeral_Knight_Act21(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    local f14_local0 = actor:GetSp(TARGET_SELF)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    if actor:GetRandam_Int(1, 100) <= 80 and f14_local0 > 0 then
        local f14_local1 = 3.5 + 1.5
        local f14_local2 = 4.5 + 1.5
        local f14_local3 = 75
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f14_local1 = 3.5 + 1.5
            f14_local2 = 4.5 + 1.5
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f14_local1, f14_local2, f14_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Funeral_Knight_Act22(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f15_local0 = actor:GetSp(TARGET_SELF)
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
    if random1 <= 80 and f15_local0 > 0 then
        local f15_local1 = 3
        local f15_local2 = 2.7
        local f15_local3 = 60
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f15_local1 = 4
            f15_local2 = 3.6
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f15_local1, f15_local2, f15_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Funeral_Knight_Act23(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f16_local0 = actor:GetSp(TARGET_SELF)
    local f16_local1 = actor:GetMp(TARGET_SELF)
    if SpaceCheck(actor, goals, -90, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif random0 <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    if random1 <= 80 and f16_local0 > 0 and f16_local1 >= 0 then
        local f16_local2 = 3
        local f16_local3 = 2.7
        local f16_local4 = 60
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f16_local2 = 4
            f16_local3 = 3.6
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f16_local2, f16_local3, f16_local4)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Funeral_Knight_Act24(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f17_local0 = actor:GetSp(TARGET_SELF)
    local f17_local1 = actor:GetMp(TARGET_SELF)
    if actor:GetDist(TARGET_ENE_0) <= 1 then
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
    if random1 <= 80 and f17_local0 > 0 and f17_local1 >= 0 then
        local f17_local2 = 3
        local f17_local3 = 2.7
        local f17_local4 = 60
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f17_local2 = 4
            f17_local3 = 3.6
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 2, TARGET_ENE_0, f17_local2, f17_local3, f17_local4)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Funeral_Knight_Act25(arg0, goals, _)
    arg0:ChangeEquipItem(2)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Funeral_Knight_Act40(actor, goals, _)
    local random0 = actor:GetRandam_Float(1.5, 2)
    local random1 = actor:GetRandam_Int(0, 1)
    local random2 = actor:GetRandam_Int(45, 60)
    local random3 = actor:GetRandam_Int(1, 100)
    local f19_local0 = actor:GetSp(TARGET_SELF)
    local f19_local1 = -1
    if actor:GetRandam_Int(1, 100) <= 50 then
        f19_local1 = 1
    end
    local f19_local2 = 75
    if actor:IsBothHandMode(TARGET_SELF) then
        f19_local2 = 20
    end
    local f19_local3 = -1
    if random3 <= f19_local2 and f19_local0 >= 30 then
        f19_local3 = NPC_ATK_L1Hold
    end
    if actor:GetEquipWeaponIndex(ARM_L) == WEP_Secondary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, random0, TARGET_ENE_0, random1, random2, f19_local1, true, f19_local3)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Funeral_Knight_Act41(actor, goals, _)
    local random0 = actor:GetRandam_Float(1, 1.5)
    local distance = actor:GetDist(TARGET_ENE_0) + 2
    local random1 = actor:GetRandam_Int(1, 100)
    local f20_local0 = actor:GetSp(TARGET_SELF)
    local is_walking = -1
    if actor:GetRandam_Int(1, 100) <= 50 then
        is_walking = 1
    end
    local f20_local1 = 75
    if actor:IsBothHandMode(TARGET_SELF) then
        f20_local1 = 10
    end
    local action = -1
    if random1 <= f20_local1 and f20_local0 >= 30 then
        action = NPC_ATK_L1Hold
    end
    if actor:GetEquipWeaponIndex(ARM_L) == WEP_Secondary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, random0, TARGET_ENE_0, distance, TARGET_ENE_0, is_walking, action)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Funeral_Knight_Act42(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 3020)
    actor:ChangeEquipItem(0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Funeral_Knight_Act43(arg0, goals, _)
    arg0:ChangeEquipItem(1)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Funeral_Knight_Act44(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Funeral_Knight_Act45(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Funeral_Knight_Act46(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture00, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Funeral_Knight_Act47(_, goals, _)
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
    local f30_local0 = actor:GetSp(TARGET_SELF)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_TargetOutOfRange) and actor:IsTargetOutOfRangeInterruptSlot(0) then
        goals:ClearSubGoal()
        actor:Replaning()
        return true
    elseif actor:IsInterupt(INTERUPT_GuardBreak) and distance < 1 then
        goals:ClearSubGoal()
        local f30_local1 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 1, TARGET_ENE_0, -1, TARGET_SELF, false, 0)
        f30_local1:SetLifeEndSuccess(true)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
        return true
    elseif actor:IsInterupt(INTERUPT_Shoot) and f30_local0 >= 20 then
        NPC_Funeral_Knight_Act23(actor, goals, paramTbl)
    end
    if actor:IsInterupt(INTERUPT_FindAttack) and distance <= 6 and random1 <= 60 then
        goals:ClearSubGoal()
        if distance >= 3 then
            if random0 <= 70 then
                NPC_Funeral_Knight_Act21(actor, goals, paramTbl)
            else
                NPC_Funeral_Knight_Act22(actor, goals, paramTbl)
            end
        else
            NPC_Funeral_Knight_Act22(actor, goals, paramTbl)
        end
        return true
    elseif actor:IsInterupt(INTERUPT_FindAttack) then
        if distance < 1.8 and random0 <= 60 then
            goals:ClearSubGoal()
            NPC_Funeral_Knight_Act22(actor, goals)
            return true
        elseif distance <= 3 and f30_local0 >= 20 and random0 <= 40 then
            if random0 <= 20 then
                goals:ClearSubGoal()
                NPC_Funeral_Knight_Act21(actor, goals, paramTbl)
                return true
            else
                goals:ClearSubGoal()
                NPC_Funeral_Knight_Act22(actor, goals, paramTbl)
                return true
            end
        end
    end
    if actor:IsInterupt(INTERUPT_ActivateSpecialEffect) and actor:GetSpecialEffectActivateInterruptType(0) == 103502000 then
        actor:SetNumber(0, actor:GetNumber(0) + 1)
        return true
    else
        return false
    end
end
