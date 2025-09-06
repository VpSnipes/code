RegisterTableGoal(GOAL_NPC_Lothric_Secret_MessengerC_2, "GOAL_NPC_Lothric_Secret_MessengerC_2")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_NPC_Lothric_Secret_MessengerC_2, true)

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
            probabilities[1] = 5
            probabilities[2] = 5
            probabilities[21] = 10
            probabilities[22] = 0
            probabilities[23] = 5
            probabilities[24] = 20
            probabilities[40] = 15
            probabilities[41] = 40
        else
            probabilities[42] = 100
        end
    elseif distance >= 6 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[10] = 30
        probabilities[11] = 150 * float
        probabilities[12] = 0
        probabilities[13] = 40
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[40] = 30
        probabilities[41] = 0
    elseif distance >= 3 then
        probabilities[1] = 15
        probabilities[2] = 5
        probabilities[3] = 5
        probabilities[10] = 5
        probabilities[11] = 50 * float
        probabilities[12] = 0
        probabilities[13] = 5
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 10
        probabilities[24] = 10
        probabilities[40] = 5
        probabilities[41] = 40
    elseif distance >= 1 then
        probabilities[1] = 25
        probabilities[2] = 10
        probabilities[3] = 10
        probabilities[10] = 0
        probabilities[11] = 5
        probabilities[12] = 0
        probabilities[13] = 0
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 10
        probabilities[22] = 0
        probabilities[23] = 5
        probabilities[24] = 5
        probabilities[40] = 0
        probabilities[41] = 20
    else
        probabilities[1] = 30
        probabilities[2] = 15
        probabilities[3] = 10
        probabilities[10] = 0
        probabilities[11] = 0
        probabilities[10] = 0
        probabilities[13] = 0
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 5
        probabilities[22] = 5
        probabilities[23] = 5
        probabilities[24] = 10
        probabilities[40] = 0
        probabilities[41] = 20
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 5111) then
        probabilities[25] = 0
    end
    if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        probabilities[3] = 0
    elseif actor:IsTargetGuard(TARGET_ENE_0) then
        probabilities[3] = probabilities[3] + 10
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
    acts[1] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act01)
    acts[2] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act02)
    acts[3] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act03)
    acts[4] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act04)
    acts[5] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act05)
    acts[6] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act06)
    acts[10] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act10)
    acts[11] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act11)
    acts[12] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act12)
    acts[13] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act13)
    acts[15] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act15)
    acts[20] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act20)
    acts[21] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act21)
    acts[22] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act22)
    acts[23] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act23)
    acts[24] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act24)
    acts[25] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act25)
    acts[26] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act26)
    acts[40] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act40)
    acts[41] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act41)
    acts[42] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act42)
    acts[43] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act43)
    acts[44] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act44)
    acts[45] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act45)
    acts[46] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act46)
    acts[47] = REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_Act47)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, NPC_Lothric_Secret_MessengerC_2_ActAfter_AdjustSpace), f2_local0)
end

function NPC_Lothric_Secret_MessengerC_2_Act01(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    elseif actor:IsTargetGuard(TARGET_ENE_0) and random < 80 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local success_distance = 2.4
    if not actor:IsBothHandMode(TARGET_SELF) then
        success_distance = 2.2
    end
    local f3_local0 = success_distance
    local f3_local1 = success_distance + 2
    local f3_local2 = success_distance + 2
    local f3_local3 = 0
    local f3_local4 = 0
    local f3_local5 = 1.8
    local f3_local6 = 2
    local f3_local7 = actor:GetSp(TARGET_SELF)
    if success_distance < distance then
        NPC_Approach_Act_Flex(actor, goals, f3_local0, f3_local1, f3_local2, f3_local3, f3_local4, f3_local5, f3_local6)
    end
    if f3_local7 <= 44 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    elseif f3_local7 <= 22 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_2_Act02(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    elseif actor:IsTargetGuard(TARGET_ENE_0) and random0 < 80 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local success_distance = 2.8
    if not actor:IsBothHandMode(TARGET_SELF) then
        success_distance = 2.8
    end
    local f4_local0 = success_distance
    local f4_local1 = success_distance + 2
    local f4_local2 = success_distance + 2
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

function NPC_Lothric_Secret_MessengerC_2_Act03(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local distance0 = actor:GetDist(TARGET_ENE_0)
    actor:GetSp(TARGET_SELF)
    local distance1 = 2.6
    local distance2 = 4.4
    local random1 = actor:GetRandam_Float(1.5, 4.5)
    local random2 = actor:GetRandam_Float(3, 4.5)
    if not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, random1, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L2Hold)
    else
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, random1, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L2Hold)
    end
    if random0 <= 30 then
        if distance1 < distance0 then
            goals:AddSubGoal(GOAL_COMMON_ApproachTarget, random2, TARGET_ENE_0, distance1, TARGET_SELF, false, NPC_ATK_L2Hold)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, NPC_ATK_L2Hold_R1, TARGET_ENE_0, 999, 0, 0)
        end
    elseif distance2 < distance0 then
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, random2, TARGET_ENE_0, distance2, TARGET_SELF, false, NPC_ATK_L2Hold)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R2, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_2_Act06(actor, goals, _)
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

function NPC_Lothric_Secret_MessengerC_2_Act10(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f7_local0 = 18
    if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f7_local1 = 15
    local f7_local2 = 18
    local f7_local3 = 999
    local f7_local4 = 0
    local f7_local5 = 0
    local f7_local6 = 1.8
    local f7_local7 = 2
    actor:GetSp(TARGET_SELF)
    if f7_local0 < distance then
        NPC_Approach_Act_Flex(actor, goals, f7_local1, f7_local2, f7_local3, f7_local4, f7_local5, f7_local6, f7_local7)
    end
    actor:ChangeEquipMagic(0)
    local f7_local8 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    f7_local8:SetLifeEndSuccess(true)
    goals:AddSubGoal(GOAL_COMMON_Wait, 0.1, TARGET_ENE_0, 0, 0, 0)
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
        goals:AddSubGoal(GOAL_COMMON_Wait, 2, TARGET_ENE_0, 0, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_2_Act11(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f8_local0 = 11.5
    if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f8_local1 = 10
    local f8_local2 = 14
    local f8_local3 = 999
    local f8_local4 = 0
    local f8_local5 = 0
    local f8_local6 = 1.8
    local f8_local7 = 2
    actor:GetSp(TARGET_SELF)
    if f8_local0 < distance then
        NPC_Approach_Act_Flex(actor, goals, f8_local1, f8_local2, f8_local3, f8_local4, f8_local5, f8_local6, f8_local7)
    end
    actor:ChangeEquipMagic(1)
    local f8_local8 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    f8_local8:SetLifeEndSuccess(true)
    goals:AddSubGoal(GOAL_COMMON_Wait, 0.1, TARGET_ENE_0, 0, 0, 0)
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
        goals:AddSubGoal(GOAL_COMMON_Wait, 2, TARGET_ENE_0, 0, 0, 0)
    end
    actor:SetTimer(0, 12)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_2_Act12(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    if actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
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

function NPC_Lothric_Secret_MessengerC_2_Act13(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f10_local0 = 14
    if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f10_local1 = 7
    local f10_local2 = 12
    local f10_local3 = 999
    local f10_local4 = 0
    local f10_local5 = 0
    local f10_local6 = 1.8
    local f10_local7 = 2
    actor:GetSp(TARGET_SELF)
    if f10_local0 < distance then
        NPC_Approach_Act_Flex(actor, goals, f10_local1, f10_local2, f10_local3, f10_local4, f10_local5, f10_local6, f10_local7)
    end
    actor:ChangeEquipMagic(2)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_Wait, 0.1, TARGET_ENE_0, 0, 0, 0)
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
        goals:AddSubGoal(GOAL_COMMON_Wait, 2, TARGET_ENE_0, 0, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_2_Act15(arg0, goals, _)
    local f11_local0 = 2.2
    local f11_local1 = 2.2 + 2
    local f11_local2 = 2.2 + 2
    local f11_local3 = 0
    local f11_local4 = 0
    local f11_local5 = 1.8
    local f11_local6 = 2
    NPC_Approach_Act_Flex(arg0, goals, f11_local0, f11_local1, f11_local2, f11_local3, f11_local4, f11_local5, f11_local6)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Up_R1, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_2_Act20(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    local f12_local0 = 3
    local f12_local1 = 2.4
    if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
        f12_local0 = 4
        f12_local1 = 4.4
    end
    if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    if random <= 50 then
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f12_local0, TARGET_SELF, -1)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f12_local1, TARGET_SELF, -1)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_2_Act21(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetSp(TARGET_SELF)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_2_Act22(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    if actor:GetSp(TARGET_SELF) <= 0 then
        return false
    elseif distance >= 3.5 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Up_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif random <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_2_Act23(actor, goals, _)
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

function NPC_Lothric_Secret_MessengerC_2_Act24(actor, goals, _)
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

function NPC_Lothric_Secret_MessengerC_2_Act40(actor, goals, _)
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

function NPC_Lothric_Secret_MessengerC_2_Act41(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    actor:GetSp(TARGET_SELF)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 2.5, TARGET_ENE_0, 10, TARGET_ENE_0, false, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_2_Act42(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 3020)
    actor:ChangeEquipItem(0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_2_Act43(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_2_Act44(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_2_Act45(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_2_Act46(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture00, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_2_Act47(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture03, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Lothric_Secret_MessengerC_2_ActAfter_AdjustSpace(_, _, _)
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
    local random2 = actor:GetRandam_Int(1, 100)
    local f28_local1 = 0
    if actor:HasSpecialEffectId(TARGET_SELF, 100150) == true then
        f28_local1 = 30
    end
    local f28_local2 = 3.5
    local f28_local3 = 100
    if GuardBreak_Act(actor, goals, f28_local2, f28_local3) then
        goals:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_ENE_0, 0, 0, 0)
        local f28_local4 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_ENE_0, 0.4, TARGET_SELF, false, 0)
        f28_local4:SetLifeEndSuccess(true)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, -1)
        return true
    else
        local f28_local5 = 4.3
        local f28_local6 = 60 + f28_local1
        if distance < 2.5 and f28_local0 >= 1 and random0 <= f28_local6 and actor:IsInterupt(INTERUPT_FindAttack) and actor:IsFinishTimer(0) then
            if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_Rolling")) == true and SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == true and SpaceCheck(actor, goals, 270, actor:GetStringIndexedNumber("Dist_Rolling")) == true and SpaceCheck(actor, goals, -45, actor:GetStringIndexedNumber("Dist_Rolling")) == true and SpaceCheck(actor, goals, 45, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
                if random1 <= 30 and SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
                    goals:ClearSubGoal()
                    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, DistToR1, 0, 0)
                elseif random1 <= 60 then
                    goals:ClearSubGoal()
                    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
                    if f28_local0 > 20 and distance <= 2.5 and actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
                        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, DistToR1, 0, 0)
                    end
                elseif random1 <= 90 then
                    goals:ClearSubGoal()
                    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
                    if f28_local0 > 20 and distance <= 2.5 and actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
                        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, DistToR1, 0, 0)
                    end
                else
                    goals:ClearSubGoal()
                    if random2 <= 50 then
                        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
                        if f28_local0 > 20 and distance <= 2.5 and actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
                            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, DistToR1, 0, 0)
                        end
                    else
                        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
                        if f28_local0 > 20 and distance <= 2.5 and actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
                            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, DistToR1, 0, 0)
                        end
                    end
                end
            elseif SpaceCheck(actor, goals, -180, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Down_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
                if f28_local0 > 20 and distance <= 2.5 and actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
                    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, DistToR1, 0, 0)
                end
            elseif SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
                if f28_local0 > 20 and distance <= 2.5 and actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
                    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, DistToR1, 0, 0)
                end
            elseif SpaceCheck(actor, goals, 270, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
                if f28_local0 > 20 and distance <= 2.5 and actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
                    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, DistToR1, 0, 0)
                end
            else
                goals:ClearSubGoal()
                if random2 <= 50 then
                    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
                    if f28_local0 > 20 and distance <= 2.5 and actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
                        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, DistToR1, 0, 0)
                    end
                else
                    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
                    if f28_local0 > 20 and distance <= 2.5 and actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
                        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, DistToR1, 0, 0)
                    end
                end
            end
            actor:SetTimer(0, 2)
            return true
        elseif distance < f28_local5 and random0 <= f28_local6 and actor:IsInterupt(INTERUPT_FindAttack) and SpaceCheck(actor, goals, -180, actor:GetStringIndexedNumber("Dist_BackStep")) == true and actor:IsFinishTimer(0) then
            if f28_local0 >= 1 and actor:HasSpecialEffectId(TARGET_SELF, 100150) == true then
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, NPC_ATK_L2Hold_R1, TARGET_ENE_0, 999, 0, 0)
            elseif f28_local0 >= 15 and actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
            elseif f28_local0 >= 1 then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            end
            actor:SetTimer(0, 2)
            return true
        else
            local f28_local7 = 3
            local f28_local8 = 20
            if actor:IsInterupt(INTERUPT_ParryTiming) and distance < f28_local7 and random0 <= f28_local8 and f28_local0 >= 16 and not actor:IsBothHandMode(TARGET_SELF) and actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.1, NPC_ATK_L2, TARGET_ENE_0, 999, 0, 0)
                return true
            elseif actor:IsInterupt(INTERUPT_SuccessParry) then
                goals:ClearSubGoal()
                if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
                    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
                end
                local f28_local9 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 1, TARGET_ENE_0, -1, TARGET_SELF, false, 0)
                f28_local9:SetLifeEndSuccess(true)
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, -1)
                return true
            else
                return false
            end
        end
    end
end
