RegisterTableGoal(GOAL_NPC_Sand_Witch, "GOAL_NPC_Sand_Witch")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_NPC_Sand_Witch, true)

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
    actor:GetMp(TARGET_SELF)
    local f2_local1 = actor:GetSp(TARGET_SELF)
    if actor:GetHpRate(TARGET_SELF) <= 0.6 and not actor:HasSpecialEffectId(TARGET_SELF, 5110) and not actor:HasSpecialEffectId(TARGET_SELF, 3150) then
        if distance >= 5 then
            probabilities[42] = 1000
        else
            probabilities[1] = 100
            probabilities[21] = 100
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 300
            probabilities[40] = 0
            probabilities[41] = 300
            probabilities[42] = 200
        end
    elseif f2_local1 <= 45 and distance <= 3.2 then
        probabilities[1] = 1
        probabilities[24] = 200
        probabilities[40] = 1
        probabilities[41] = 800
    elseif f2_local1 <= 75 and distance > 3.2 then
        probabilities[1] = 1
        probabilities[40] = 1000
        probabilities[41] = 1
    elseif distance >= 8 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[8] = 0
        probabilities[9] = 800
        probabilities[10] = 0
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[40] = 200
        probabilities[41] = 0
    elseif distance >= 6 then
        probabilities[1] = 50
        probabilities[2] = 50
        probabilities[3] = 0
        probabilities[8] = 0
        probabilities[9] = 600
        probabilities[10] = 50
        probabilities[15] = 0
        probabilities[20] = 100
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[40] = 250
        probabilities[41] = 0
    elseif distance >= 3 then
        probabilities[1] = 150
        probabilities[2] = 100
        probabilities[3] = 0
        probabilities[8] = 0
        probabilities[9] = 0
        probabilities[10] = 500
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 150
        probabilities[40] = 100
        probabilities[41] = 0
    elseif distance >= 1.5 then
        probabilities[1] = 50
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[8] = 50
        probabilities[9] = 0
        probabilities[10] = 300
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 100
        probabilities[22] = 0
        probabilities[23] = 50
        probabilities[24] = 200
        probabilities[40] = 0
        probabilities[41] = 100
        if actor:IsTargetGuard(TARGET_ENE_0) then
            probabilities[15] = probabilities[15] + 300
        end
    else
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[8] = 150
        probabilities[9] = 0
        probabilities[10] = 300
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 50
        probabilities[40] = 0
        probabilities[41] = 50
        if actor:IsTargetGuard(TARGET_ENE_0) then
            probabilities[15] = probabilities[15] + 300
        end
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
    acts[1] = REGIST_FUNC(actor, goals, NPC_Sand_Witch_Act01)
    acts[2] = REGIST_FUNC(actor, goals, NPC_Sand_Witch_Act02)
    acts[3] = REGIST_FUNC(actor, goals, NPC_Sand_Witch_Act03)
    acts[8] = REGIST_FUNC(actor, goals, NPC_Sand_Witch_Act08)
    acts[9] = REGIST_FUNC(actor, goals, NPC_Sand_Witch_Act09)
    acts[10] = REGIST_FUNC(actor, goals, NPC_Sand_Witch_Act10)
    acts[15] = REGIST_FUNC(actor, goals, NPC_Sand_Witch_Act15)
    acts[20] = REGIST_FUNC(actor, goals, NPC_Sand_Witch_Act20)
    acts[21] = REGIST_FUNC(actor, goals, NPC_Sand_Witch_Act21)
    acts[22] = REGIST_FUNC(actor, goals, NPC_Sand_Witch_Act22)
    acts[23] = REGIST_FUNC(actor, goals, NPC_Sand_Witch_Act23)
    acts[24] = REGIST_FUNC(actor, goals, NPC_Sand_Witch_Act24)
    acts[26] = REGIST_FUNC(actor, goals, NPC_Sand_Witch_Act26)
    acts[40] = REGIST_FUNC(actor, goals, NPC_Sand_Witch_Act40)
    acts[41] = REGIST_FUNC(actor, goals, NPC_Sand_Witch_Act41)
    acts[42] = REGIST_FUNC(actor, goals, NPC_Sand_Witch_Act42)
    acts[43] = REGIST_FUNC(actor, goals, NPC_Sand_Witch_Act43)
    acts[44] = REGIST_FUNC(actor, goals, NPC_Sand_Witch_Act44)
    acts[45] = REGIST_FUNC(actor, goals, NPC_Sand_Witch_Act45)
    acts[46] = REGIST_FUNC(actor, goals, NPC_Sand_Witch_Act46)
    acts[47] = REGIST_FUNC(actor, goals, NPC_Sand_Witch_Act47)
    acts[50] = REGIST_FUNC(actor, goals, NPC_Sand_Witch_Act50)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, NPC_Sand_Witch_ActAfter_AdjustSpace), f2_local0)
end

function NPC_Sand_Witch_Act01(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f3_local0 = actor:GetSp(TARGET_SELF)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if distance >= 3 then
        if not actor:IsBothHandMode(TARGET_SELF) then
        elseif actor:IsBothHandMode(TARGET_SELF) and random <= 100 then
            local success_distance = 4.5
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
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
    if f3_local0 >= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Sand_Witch_Act02(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f4_local0 = actor:GetSp(TARGET_SELF)
    local success_distance = 4.5
    if actor:IsBothHandMode(TARGET_SELF) then
        success_distance = 5.8
    end
    if distance >= 3 then
        if not actor:IsBothHandMode(TARGET_SELF) then
        elseif actor:IsBothHandMode(TARGET_SELF) and random <= 100 then
            DistToR1 = 4.5
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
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
    NPC_Approach_Act_Flex(actor, goals, f4_local1, f4_local2, f4_local3, f4_local4, f4_local7, f4_local5, f4_local6)
    if f4_local0 >= 35 and random > 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Sand_Witch_Act03(arg0, goals, _)
    local f5_local0 = 5.2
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

function NPC_Sand_Witch_Act08(arg0, goals, _)
    local f6_local0 = 1.2 + 0
    local f6_local1 = f6_local0
    local f6_local2 = f6_local0 + 2
    local f6_local3 = 70
    local f6_local4 = 0
    local f6_local5 = 1.8
    local f6_local6 = 2
    arg0:GetSp(TARGET_SELF)
    if arg0:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    NPC_Approach_Act_Flex(arg0, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 2, NPC_ATK_L2, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Sand_Witch_Act09(arg0, goals, _)
    local f7_local0 = 12 + 0.5
    local f7_local1 = f7_local0
    local f7_local2 = f7_local0 + 999
    local f7_local3 = 0
    local f7_local4 = 0
    local f7_local5 = 1.8
    local f7_local6 = 2
    arg0:GetSp(TARGET_SELF)
    arg0:ChangeEquipMagic(0)
    if arg0:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    NPC_Approach_Act_Flex(arg0, goals, f7_local0, f7_local1, f7_local2, f7_local3, f7_local4, f7_local5, f7_local6)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 2, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Sand_Witch_Act10(actor, goals, _)
    local f8_local0 = 3 + 0.5
    local f8_local1 = f8_local0
    local f8_local2 = f8_local0 + 4
    local f8_local3 = 70
    local f8_local4 = 0
    local f8_local5 = 1.8
    local f8_local6 = 2
    local f8_local7 = actor:GetSp(TARGET_SELF)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:ChangeEquipMagic(1)
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    if distance < 2.5 then
        local f8_local8 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Down_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
        f8_local8:SetTargetRange(0, 0, 3 + 1.7)
    else
        NPC_Approach_Act_Flex(actor, goals, f8_local0, f8_local1, f8_local2, f8_local3, f8_local4, f8_local5, f8_local6)
    end
    if f8_local7 > 40 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L1, TARGET_ENE_0, 3 + 2.5, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L1, TARGET_ENE_0, 3 + 1, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L1, TARGET_ENE_0, 3 + 1, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Sand_Witch_Act15(arg0, goals, _)
    local f9_local0 = 1.4
    local f9_local1 = f9_local0
    local f9_local2 = f9_local0 + 2
    local f9_local3 = 70
    local f9_local4 = 0
    local f9_local5 = 1.8
    local f9_local6 = 2
    if arg0:IsBothHandMode(TARGET_SELF) then
        f9_local4 = 0
    end
    NPC_Approach_Act_Flex(arg0, goals, f9_local0, f9_local1, f9_local2, f9_local3, f9_local4, f9_local5, f9_local6)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Up_R1, TARGET_ENE_0, 999, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Sand_Witch_Act20(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    local f10_local0 = 5.2
    local f10_local1 = 5.2
    if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
        f10_local0 = 5.3
        f10_local1 = 5.2
    end
    if distance <= f10_local0 then
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, 3, TARGET_SELF, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    elseif random <= 70 then
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f10_local0, TARGET_SELF, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f10_local1, TARGET_SELF, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Sand_Witch_Act21(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    local f11_local0 = actor:GetSp(TARGET_SELF)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    if actor:GetRandam_Int(1, 100) <= 80 and f11_local0 > 0 then
        local f11_local1 = 5.2
        local f11_local2 = 4.5
        local f11_local3 = 70
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f11_local1 = 5.3
            f11_local2 = 5.8
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f11_local1, f11_local2, f11_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Sand_Witch_Act22(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f12_local0 = actor:GetSp(TARGET_SELF)
    actor:GetMp(TARGET_SELF)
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
    if random1 <= 80 and f12_local0 > 0 then
        local f12_local1 = 4.7
        local f12_local2 = 3.3
        local f12_local3 = 70
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f12_local1 = 4.9
            f12_local2 = 4.6
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f12_local1, f12_local2, f12_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Sand_Witch_Act23(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f13_local0 = actor:GetSp(TARGET_SELF)
    actor:GetMp(TARGET_SELF)
    if SpaceCheck(actor, goals, -90, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif random0 <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    if random1 <= 80 and f13_local0 > 0 then
        local f13_local1 = 4.7
        local f13_local2 = 3.3
        local f13_local3 = 70
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f13_local1 = 4.9
            f13_local2 = 4.6
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f13_local1, f13_local2, f13_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Sand_Witch_Act24(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f14_local0 = actor:GetSp(TARGET_SELF)
    actor:GetMp(TARGET_SELF)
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
    if random1 <= 80 and f14_local0 > 0 then
        local f14_local1 = 4.7
        local f14_local2 = 3.3
        local f14_local3 = 70
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f14_local1 = 4.9
            f14_local2 = 4.6
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 2, TARGET_ENE_0, f14_local1, f14_local2, f14_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Sand_Witch_Act25(arg0, goals, _)
    arg0:ChangeEquipItem(2)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Sand_Witch_Act40(actor, goals, _)
    local random0 = actor:GetRandam_Float(1, 1.5)
    local random1 = actor:GetRandam_Int(0, 1)
    local random2 = actor:GetRandam_Int(45, 60)
    local f16_local0 = 0
    local f16_local1 = 0
    local random3 = actor:GetRandam_Int(1, 100)
    local random4 = actor:GetRandam_Int(1, 100)
    local f16_local2 = actor:GetSp(TARGET_SELF)
    local f16_local3 = -1
    if actor:GetRandam_Int(1, 100) <= 100 then
        f16_local3 = 1
    end
    if random3 <= f16_local0 then
    end
    if random4 <= f16_local1 and f16_local2 > 0 then
        local f16_local4 = NPC_ATK_L2Hold
        random0 = random0 + 0.5
        if not actor:IsBothHandMode(TARGET_SELF) then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
        end
    end
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, random0, TARGET_ENE_0, random1, random2, f16_local3, true, f16_local4)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Sand_Witch_Act41(actor, goals, _)
    local random0 = actor:GetRandam_Float(1, 1.5)
    local distance = actor:GetDist(TARGET_ENE_0) + 2
    local f17_local0 = 0
    local f17_local1 = 0
    local random1 = actor:GetRandam_Int(1, 100)
    local random2 = actor:GetRandam_Int(1, 100)
    local f17_local2 = actor:GetSp(TARGET_SELF)
    local is_walking = -1
    if actor:GetRandam_Int(1, 100) <= 0 then
        is_walking = 1
    end
    if random1 <= f17_local0 then
    end
    if random2 <= f17_local1 and f17_local2 > 0 then
        local action = NPC_ATK_L2Hold
        if not actor:IsBothHandMode(TARGET_SELF) then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
        end
    end
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, random0, TARGET_ENE_0, distance, TARGET_ENE_0, is_walking, action)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Sand_Witch_Act42(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 3020)
    actor:ChangeEquipItem(0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Sand_Witch_Act43(arg0, goals, _)
    arg0:ChangeEquipItem(1)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Sand_Witch_Act44(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Sand_Witch_Act45(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Sand_Witch_Act46(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture00, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Sand_Witch_Act47(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture03, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Sand_Witch_Act50(arg0, goals, _)
    local f24_local0 = 1.4
    local f24_local1 = f24_local0
    local f24_local2 = f24_local0 + 2
    local f24_local3 = 70
    local f24_local4 = 0
    local f24_local5 = 1.8
    local f24_local6 = 2
    if arg0:IsBothHandMode(TARGET_SELF) then
        f24_local4 = 0
    end
    NPC_Approach_Act_Flex(arg0, goals, f24_local0, f24_local1, f24_local2, f24_local3, f24_local4, f24_local5, f24_local6)
    arg0:ChangeEquipMagic(1)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L1, TARGET_ENE_0, 0, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 131, TARGET_ENE_0, 0, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Sand_Witch_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    local f28_local0 = actor:GetSp(TARGET_SELF)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_GuardBreak) and distance < 1.5 then
        goals:ClearSubGoal()
        NPC_Sand_Witch_Act10(actor, goals, paramTbl)
        return true
    elseif actor:IsInterupt(INTERUPT_FindAttack) and distance < 1.8 and f28_local0 >= 80 then
        goals:ClearSubGoal()
        if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_Rolling")) then
            if random <= 70 then
                NPC_Sand_Witch_Act10(actor, goals)
            else
                NPC_Sand_Witch_Act24(actor, goals)
            end
        else
            NPC_Sand_Witch_Act23(actor, goals)
        end
        return true
    elseif actor:IsInterupt(INTERUPT_TargetOutOfRange) and actor:IsTargetOutOfRangeInterruptSlot(0) then
        goals:ClearSubGoal()
        actor:Replaning()
    end
    if actor:IsInterupt(INTERUPT_Shoot) then
        goals:ClearSubGoal()
        if random <= 50 then
            NPC_Sand_Witch_Act23(actor, goals, paramTbl)
        elseif random <= 75 then
            NPC_Sand_Witch_Act22(actor, goals, paramTbl)
        end
        return true
    else
        return false
    end
end
