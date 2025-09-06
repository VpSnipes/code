RegisterTableGoal(GOAL_NPC_Lothric_Secret_MessengerC, "GOAL_NPC_Lothric_Secret_MessengerC")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_NPC_Lothric_Secret_MessengerC, true)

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
    local f2_local1 = actor:GetHpRate(TARGET_SELF)
    local f2_local2 = actor:GetSp(TARGET_SELF)
    if actor:IsFinishTimer(0) then
        float = 1
    else
        float = 0
    end
    if f2_local2 <= 50 and distance <= 2 then
        probabilities[24] = 20
        probabilities[40] = 20
        probabilities[41] = 60
    elseif f2_local2 <= 50 then
        probabilities[40] = 100
        probabilities[41] = 0
    elseif f2_local1 <= 0.5 and not actor:HasSpecialEffectId(TARGET_SELF, 5110) and not actor:HasSpecialEffectId(TARGET_SELF, 3150) then
        if distance <= 5 then
            probabilities[10] = 5
            probabilities[13] = 5
            probabilities[21] = 20
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 30
            probabilities[40] = 30
            probabilities[41] = 50
        else
            probabilities[42] = 100
        end
    elseif distance >= 7 then
        probabilities[10] = 50
        probabilities[11] = 150 * float
        probabilities[12] = 50
        probabilities[13] = 50
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 0
        probabilities[40] = 50
        probabilities[41] = 0
    elseif distance >= 3 then
        probabilities[10] = 20
        probabilities[11] = 50 * float
        probabilities[12] = 50
        probabilities[13] = 50
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 10
        probabilities[24] = 30
        probabilities[25] = 0
        probabilities[40] = 20
        probabilities[41] = 20
    elseif distance >= 1 then
        probabilities[10] = 0
        probabilities[11] = 30
        probabilities[12] = 0
        probabilities[13] = 50
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 20
        probabilities[22] = 0
        probabilities[23] = 10
        probabilities[24] = 50
        probabilities[25] = 0
        probabilities[40] = 0
        probabilities[41] = 30
    else
        probabilities[10] = 0
        probabilities[11] = 0
        probabilities[10] = 0
        probabilities[13] = 0
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 30
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 50
        probabilities[25] = 0
        probabilities[40] = 0
        probabilities[41] = 20
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 5111) then
        probabilities[25] = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 130131601) == true then
        probabilities[12] = 0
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
    probabilities[4] = 0
    probabilities[5] = 0
    acts[1] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act01)
    acts[2] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act02)
    acts[3] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act03)
    acts[4] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act04)
    acts[5] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act05)
    acts[6] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act06)
    acts[10] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act10)
    acts[11] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act11)
    acts[12] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act12)
    acts[13] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act13)
    acts[15] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act15)
    acts[20] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act20)
    acts[21] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act21)
    acts[22] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act22)
    acts[23] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act23)
    acts[24] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act24)
    acts[25] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act25)
    acts[26] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act26)
    acts[40] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act40)
    acts[41] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act41)
    acts[42] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act42)
    acts[43] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act43)
    acts[44] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act44)
    acts[45] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act45)
    acts[46] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act46)
    acts[47] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_Act47)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_ActAfter_AdjustSpace), f2_local0)
end

function NPC_Lothric_Secret_MessengerC_Act01(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    if distance >= 1 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            local f3_local0 = 30
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f3_local0 = f3_local0 + 30
            end
            if random <= f3_local0 then
                Odds_Guard = 100
                DistToR1 = 1.7 + 3
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        elseif actor:IsBothHandMode(TARGET_SELF) and random <= 30 then
            local f3_local0 = 30
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f3_local0 = f3_local0 - 10
            end
            if random <= f3_local0 then
                Odds_Guard = 100
                DistToR1 = 1.6 + 3
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        end
    end
    local f3_local0 = DistToR1
    local f3_local1 = DistToR1 + 2
    local f3_local2 = DistToR1 + 2
    local f3_local3 = 0
    local f3_local4 = 0
    local f3_local5 = 1.8
    local f3_local6 = 2
    local f3_local7 = actor:GetSp(TARGET_SELF)
    if distance > DistToR1 then
        NPC_Approach_Act_Flex(actor, goals, f3_local0, f3_local1, f3_local2, f3_local3, f3_local4, f3_local5, f3_local6)
    end
    if f3_local7 <= 44 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, DistToR1, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, DistToR1, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    elseif f3_local7 <= 22 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, DistToR1, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, DistToR1, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_Act02(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    if distance >= 1 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            local f4_local0 = 30
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f4_local0 = f4_local0 + 30
            end
            if random0 <= f4_local0 then
                Odds_Guard = 100
                DistToR2 = 2.5 + 2
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        elseif actor:IsBothHandMode(TARGET_SELF) and random0 <= 30 then
            local f4_local0 = 30
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f4_local0 = f4_local0 - 10
            end
            if random0 <= f4_local0 then
                Odds_Guard = 100
                DistToR2 = 2.2 + 2
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        end
    end
    local f4_local0 = DistToR2
    local f4_local1 = DistToR2 + 2
    local f4_local2 = DistToR2 + 2
    local f4_local3 = 0
    local f4_local4 = 0
    local f4_local5 = 1.8
    local f4_local6 = 2
    local f4_local7 = actor:GetSp(TARGET_SELF)
    if distance > DistToR2 then
        NPC_Approach_Act_Flex(actor, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    end
    if f4_local7 >= 35 and random0 > 60 then
        if random1 <= 50 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, DistToR2, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
        elseif random1 <= 75 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, DistToR2, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, 999, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, DistToR2, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
        end
    elseif random1 <= 50 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, DistToR2, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_Act03(actor, goals, _)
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

function NPC_Lothric_Secret_MessengerC_Act04(actor, goals, _)
    if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    local f6_local0 = 20
    local f6_local1 = 20 + 2
    local f6_local2 = 20 + 2
    local f6_local3 = 0
    local f6_local4 = 100
    local f6_local5 = 1.8
    local f6_local6 = 2
    NPC_Approach_Act_Flex(actor, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary and not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 2, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 2, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_Act05(actor, goals, _)
    if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    local f7_local0 = 20
    local f7_local1 = 20 + 2
    local f7_local2 = 20 + 2
    local f7_local3 = 0
    local f7_local4 = 100
    local f7_local5 = 1.8
    local f7_local6 = 2
    local f7_local7 = actor:GetSp(TARGET_SELF)
    NPC_Approach_Act_Flex(actor, goals, f7_local0, f7_local1, f7_local2, f7_local3, f7_local4, f7_local5, f7_local6)
    if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary and not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 100130) then
        local f7_local8 = goals:AddSubGoal(GOAL_COMMON_Wait, 1.3, TARGET_ENE_0, 0, 0, 0)
        f7_local8:SetLifeEndSuccess(true)
        f7_local8 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L2, TARGET_ENE_0, 999, 0, 0)
        f7_local8:SetLifeEndSuccess(true)
    end
    actor:GetRandam_Int(1, 100)
    if f7_local7 > 60 then
        local f7_local9 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 3, NPC_ATK_L2Hold_R1, TARGET_ENE_0, 999, 0, 0)
        f7_local9:SetLifeEndSuccess(true)
        f7_local9 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.5, NPC_ATK_L2Hold_R1, TARGET_ENE_0, 999, 0, 0)
        f7_local9:SetLifeEndSuccess(true)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.5, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 3, NPC_ATK_L2Hold_R1, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_Act06(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    actor:GetSp(TARGET_SELF)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_Act10(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f9_local0 = 18
    if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f9_local1 = 15
    local f9_local2 = 18
    local f9_local3 = 999
    local f9_local4 = 0
    local f9_local5 = 0
    local f9_local6 = 1.8
    local f9_local7 = 2
    actor:GetSp(TARGET_SELF)
    if f9_local0 < distance then
        NPC_Approach_Act_Flex(actor, goals, f9_local1, f9_local2, f9_local3, f9_local4, f9_local5, f9_local6, f9_local7)
    end
    actor:ChangeEquipMagic(0)
    local f9_local8 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    f9_local8:SetLifeEndSuccess(true)
    goals:AddSubGoal(GOAL_COMMON_Wait, 0.1, TARGET_ENE_0, 0, 0, 0)
    if random <= 50 then
        if SpaceCheck(actor, goals, 90, 2) == true and SpaceCheck(actor, goals, 270, 2) == true then
            if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
                goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, 0)
            end
        elseif SpaceCheck(actor, goals, 270, 2) == true then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, 0)
        elseif SpaceCheck(actor, goals, 90, 2) == true then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, 0)
        elseif SpaceCheck(actor, goals, 180, 2) == true then
            goals:AddSubGoal(GOAL_COMMON_LeaveTarget, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 999, TARGET_ENE_0, false, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_Wait, 3.5, TARGET_ENE_0, 0, 0, 0)
        end
    else
        goals:AddSubGoal(GOAL_COMMON_Wait, 3.5, TARGET_ENE_0, 0, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_Act11(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f10_local0 = 11.5
    if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f10_local1 = 10
    local f10_local2 = 14
    local f10_local3 = 999
    local f10_local4 = 0
    local f10_local5 = 0
    local f10_local6 = 1.8
    local f10_local7 = 2
    actor:GetSp(TARGET_SELF)
    if f10_local0 < distance then
        NPC_Approach_Act_Flex(actor, goals, f10_local1, f10_local2, f10_local3, f10_local4, f10_local5, f10_local6, f10_local7)
    end
    actor:ChangeEquipMagic(1)
    local f10_local8 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    f10_local8:SetLifeEndSuccess(true)
    goals:AddSubGoal(GOAL_COMMON_Wait, 0.1, TARGET_ENE_0, 0, 0, 0)
    if random <= 50 then
        if SpaceCheck(actor, goals, 90, 2) == true and SpaceCheck(actor, goals, 270, 2) == true then
            if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
                goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, 0)
            end
        elseif SpaceCheck(actor, goals, 270, 2) == true then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, 0)
        elseif SpaceCheck(actor, goals, 90, 2) == true then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, 0)
        elseif SpaceCheck(actor, goals, 180, 2) == true then
            goals:AddSubGoal(GOAL_COMMON_LeaveTarget, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 999, TARGET_ENE_0, false, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_Wait, 4, TARGET_ENE_0, 0, 0, 0)
        end
    else
        goals:AddSubGoal(GOAL_COMMON_Wait, 4, TARGET_ENE_0, 0, 0, 0)
    end
    actor:SetTimer(0, 6)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_Act12(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    if actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    if not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    actor:GetSp(TARGET_SELF)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L2, TARGET_ENE_0, 999, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_Act13(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f12_local0 = 14
    if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f12_local1 = 7
    local f12_local2 = 12
    local f12_local3 = 999
    local f12_local4 = 0
    local f12_local5 = 0
    local f12_local6 = 1.8
    local f12_local7 = 2
    actor:GetSp(TARGET_SELF)
    if f12_local0 < distance then
        NPC_Approach_Act_Flex(actor, goals, f12_local1, f12_local2, f12_local3, f12_local4, f12_local5, f12_local6, f12_local7)
    end
    actor:ChangeEquipMagic(2)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_Wait, 0.1, TARGET_ENE_0, 0, 0, 0)
    if random <= 50 then
        if SpaceCheck(actor, goals, 90, 2) == true and SpaceCheck(actor, goals, 270, 2) == true then
            if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
                goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, 0)
            end
        elseif SpaceCheck(actor, goals, 270, 2) == true then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, 0)
        elseif SpaceCheck(actor, goals, 90, 2) == true then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, 0)
        elseif SpaceCheck(actor, goals, 180, 2) == true then
            goals:AddSubGoal(GOAL_COMMON_LeaveTarget, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 999, TARGET_ENE_0, false, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_Wait, 3, TARGET_ENE_0, 0, 0, 0)
        end
    else
        goals:AddSubGoal(GOAL_COMMON_Wait, 3, TARGET_ENE_0, 0, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_Act15(arg0, goals, _)
    local f13_local0 = 2
    local f13_local1 = 2 + 2
    local f13_local2 = 2 + 2
    local f13_local3 = 0
    local f13_local4 = 0
    local f13_local5 = 1.8
    local f13_local6 = 2
    NPC_Approach_Act_Flex(arg0, goals, f13_local0, f13_local1, f13_local2, f13_local3, f13_local4, f13_local5, f13_local6)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Up_R1, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_Act20(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    local f14_local0 = 3
    local f14_local1 = 2.5
    if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
        f14_local0 = 4
        f14_local1 = 4.5
    end
    if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    if random <= 50 then
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f14_local0, TARGET_SELF, -1)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f14_local1, TARGET_SELF, -1)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_Act21(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetSp(TARGET_SELF)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_Act22(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    if actor:GetSp(TARGET_SELF) <= 0 then
        return false
    elseif distance >= 3.5 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Up_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, -45, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, 45, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif random <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_Act23(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    if actor:GetSp(TARGET_SELF) <= 0 then
        return false
    elseif SpaceCheck(actor, goals, -90, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif random <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_Act24(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    if actor:GetSp(TARGET_SELF) <= 0 then
        return false
    elseif distance <= 1 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Down_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, -135, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, 135, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif random <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_Act25(actor, goals, _)
    local random = actor:GetRandam_Int(1, 3)
    actor:ChangeEquipItem(2)
    for actor:SetStringIndexedNumber("item_Knife", actor:GetStringIndexedNumber("item_Knife") - 1), random, 1 - 1 do
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds

end

function NPC_Lothric_Secret_MessengerC_Act40(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    actor:GetSp(TARGET_SELF)
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.7, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.7, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_Act41(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    actor:GetSp(TARGET_SELF)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 1.8, TARGET_ENE_0, 10, TARGET_ENE_0, false, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_Act42(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 3020)
    actor:ChangeEquipItem(0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_Act43(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_Act44(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_Act45(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_Act46(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture00, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_Act47(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture03, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    local f31_local0 = actor:GetSp(TARGET_SELF)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    local f31_local1 = 3.5
    local f31_local2 = 100
    if GuardBreak_Act(actor, goals, f31_local1, f31_local2) then
        goals:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_ENE_0, 0, 0, 0)
        local f31_local3 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_ENE_0, 0.4, TARGET_SELF, false, 0)
        f31_local3:SetLifeEndSuccess(true)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, -1)
        return true
    else
        local f31_local3 = 2.5
        local f31_local4 = 100
        if actor:IsInterupt(INTERUPT_ParryTiming) and distance < f31_local3 and random <= f31_local4 and f31_local0 >= 16 and not actor:IsBothHandMode(TARGET_SELF) and actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.1, NPC_ATK_L2, TARGET_ENE_0, 999, 0, 0)
            return true
        elseif actor:IsInterupt(INTERUPT_SuccessParry) then
            goals:ClearSubGoal()
            local f31_local5 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.5, TARGET_ENE_0, -1, TARGET_SELF, false, 0)
            f31_local5:SetLifeEndSuccess(true)
            actor:ChangeEquipMagic(0)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, -1)
            return true
        else
            return false
        end
    end
end
