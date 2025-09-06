RegisterTableGoal(GOAL_NPC_Yellow_Herald, "GOAL_NPC_Yellow_Herald")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_NPC_Yellow_Herald, true)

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
    local random = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetMp(TARGET_SELF)
    local f2_local1 = actor:GetSp(TARGET_SELF)
    local f2_local2 = actor:GetHpRate(TARGET_EVENT)
    if actor:GetHpRate(TARGET_SELF) <= 0.6 and actor:IsFinishTimer(0) and (not actor:HasSpecialEffectId(TARGET_SELF, 103581000) or random <= 25) then
        if distance >= 6 then
            probabilities[7] = 1000
        else
            probabilities[1] = 100
            probabilities[21] = 100
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 300
            probabilities[40] = 0
            probabilities[41] = 300
            probabilities[7] = 200
        end
    elseif f2_local1 <= 20 and distance <= 3.2 then
        probabilities[1] = 1
        probabilities[24] = 200
        probabilities[40] = 1
        probabilities[41] = 800
    elseif f2_local1 <= 60 and distance > 3.2 then
        probabilities[1] = 1
        probabilities[40] = 1000
        probabilities[41] = 1
    elseif f2_local2 > 0 and f2_local2 < 0.5 and distance >= 3.5 and actor:IsFinishTimer(0) and (not actor:HasSpecialEffectId(TARGET_SELF, 103581000) or random <= 25) then
        probabilities[1] = 1
        probabilities[6] = 1000
        probabilities[41] = 1
    elseif not actor:HasSpecialEffectId(TARGET_SELF, 150001051) and distance >= 5 and actor:IsFinishTimer(1) and not actor:HasSpecialEffectId(TARGET_SELF, 103581000) then
        probabilities[1] = 1
        probabilities[5] = 1000
        probabilities[41] = 1
    elseif actor:GetTeamOrder(ORDER_TYPE_Role) ~= ROLE_TYPE_Kankyaku and actor:GetTeamOrder(ORDER_TYPE_Role) ~= ROLE_TYPE_Torimaki then
        if distance >= 7.5 then
            probabilities[1] = 150
            probabilities[2] = 50
            probabilities[3] = 0
            probabilities[4] = 100
            probabilities[15] = 0
            probabilities[20] = 400
            probabilities[25] = 300
            probabilities[21] = 0
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 0
            probabilities[40] = 0
            probabilities[41] = 0
        elseif distance >= 5 then
            probabilities[1] = 150
            probabilities[2] = 50
            probabilities[3] = 0
            probabilities[4] = 100
            probabilities[15] = 0
            probabilities[20] = 200
            probabilities[25] = 500
            probabilities[21] = 0
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 0
            probabilities[40] = 0
            probabilities[41] = 0
        elseif distance >= 3 then
            probabilities[1] = 100
            probabilities[2] = 50
            probabilities[3] = 50
            probabilities[4] = 100
            probabilities[15] = 0
            probabilities[20] = 100
            probabilities[25] = 200
            probabilities[21] = 0
            probabilities[22] = 50
            probabilities[23] = 0
            probabilities[24] = 0
            probabilities[40] = 150
            probabilities[41] = 0
            if f2_local2 > 0 and f2_local2 < 0.5 and actor:IsFinishTimer(0) then
                probabilities[24] = probabilities[24] + 300
            end
        elseif distance >= 1 then
            probabilities[1] = 300
            probabilities[2] = 50
            probabilities[3] = 50
            probabilities[4] = 150
            probabilities[15] = 50
            probabilities[20] = 0
            probabilities[21] = 50
            probabilities[22] = 50
            probabilities[23] = 100
            probabilities[24] = 50
            probabilities[40] = 100
            probabilities[41] = 50
            if f2_local2 > 0 and f2_local2 < 0.5 and actor:IsFinishTimer(0) then
                probabilities[24] = probabilities[24] + 300
            end
        else
            probabilities[1] = 250
            probabilities[2] = 50
            probabilities[3] = 0
            probabilities[4] = 150
            probabilities[15] = 450
            probabilities[20] = 0
            probabilities[21] = 50
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 200
            probabilities[40] = 0
            probabilities[41] = 200
            if f2_local2 > 0 and f2_local2 < 0.5 and actor:IsFinishTimer(0) then
                probabilities[24] = probabilities[24] + 300
            end
        end
    elseif distance >= 7.5 then
        probabilities[1] = 150
        probabilities[2] = 50
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[25] = 400
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[40] = 350
        probabilities[41] = 0
    elseif distance >= 5 then
        probabilities[1] = 150
        probabilities[2] = 50
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[25] = 400
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[40] = 350
        probabilities[41] = 0
    elseif distance >= 3 then
        probabilities[1] = 50
        probabilities[2] = 50
        probabilities[3] = 0
        probabilities[4] = 100
        probabilities[15] = 0
        probabilities[20] = 50
        probabilities[25] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 50
        probabilities[24] = 50
        probabilities[40] = 500
        probabilities[41] = 0
        if f2_local2 > 0 and f2_local2 < 0.5 and actor:IsFinishTimer(0) then
            probabilities[24] = probabilities[24] + 300
        end
    elseif distance >= 1 then
        probabilities[1] = 200
        probabilities[2] = 50
        probabilities[3] = 50
        probabilities[4] = 150
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 50
        probabilities[23] = 100
        probabilities[24] = 100
        probabilities[40] = 100
        probabilities[41] = 100
        if f2_local2 > 0 and f2_local2 < 0.5 and actor:IsFinishTimer(0) then
            probabilities[24] = probabilities[24] + 300
        end
    else
        probabilities[1] = 100
        probabilities[2] = 50
        probabilities[3] = 0
        probabilities[4] = 50
        probabilities[15] = 450
        probabilities[20] = 0
        probabilities[21] = 50
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 300
        probabilities[40] = 0
        probabilities[41] = 250
        if f2_local2 > 0 and f2_local2 < 0.5 and actor:IsFinishTimer(0) then
            probabilities[24] = probabilities[24] + 300
        end
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 5111) then
        probabilities[25] = 0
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
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 103503009)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 103503209)
    acts[1] = REGIST_FUNC(actor, goals, NPC_Yellow_Herald_Act01)
    acts[2] = REGIST_FUNC(actor, goals, NPC_Yellow_Herald_Act02)
    acts[3] = REGIST_FUNC(actor, goals, NPC_Yellow_Herald_Act03)
    acts[4] = REGIST_FUNC(actor, goals, NPC_Yellow_Herald_Act04)
    acts[5] = REGIST_FUNC(actor, goals, NPC_Yellow_Herald_Act05)
    acts[6] = REGIST_FUNC(actor, goals, NPC_Yellow_Herald_Act06)
    acts[7] = REGIST_FUNC(actor, goals, NPC_Yellow_Herald_Act07)
    acts[15] = REGIST_FUNC(actor, goals, NPC_Yellow_Herald_Act15)
    acts[20] = REGIST_FUNC(actor, goals, NPC_Yellow_Herald_Act20)
    acts[21] = REGIST_FUNC(actor, goals, NPC_Yellow_Herald_Act21)
    acts[22] = REGIST_FUNC(actor, goals, NPC_Yellow_Herald_Act22)
    acts[23] = REGIST_FUNC(actor, goals, NPC_Yellow_Herald_Act23)
    acts[24] = REGIST_FUNC(actor, goals, NPC_Yellow_Herald_Act24)
    acts[25] = REGIST_FUNC(actor, goals, NPC_Yellow_Herald_Act25)
    acts[26] = REGIST_FUNC(actor, goals, NPC_Yellow_Herald_Act26)
    acts[40] = REGIST_FUNC(actor, goals, NPC_Yellow_Herald_Act40)
    acts[41] = REGIST_FUNC(actor, goals, NPC_Yellow_Herald_Act41)
    acts[44] = REGIST_FUNC(actor, goals, NPC_Yellow_Herald_Act44)
    acts[45] = REGIST_FUNC(actor, goals, NPC_Yellow_Herald_Act45)
    acts[46] = REGIST_FUNC(actor, goals, NPC_Yellow_Herald_Act46)
    acts[47] = REGIST_FUNC(actor, goals, NPC_Yellow_Herald_Act47)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, NPC_Yellow_Herald_ActAfter_AdjustSpace), f2_local0)
end

function NPC_Yellow_Herald_Act01(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f3_local0 = actor:GetSp(TARGET_SELF)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if distance >= 3 then
        if not actor:IsBothHandMode(TARGET_SELF) then
        elseif actor:IsBothHandMode(TARGET_SELF) and random <= 100 then
            local success_distance = 1.8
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
    if f3_local0 >= 20 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Herald_Act02(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f4_local0 = actor:GetSp(TARGET_SELF)
    local success_distance = 3
    if actor:IsBothHandMode(TARGET_SELF) then
        success_distance = 2.8
    end
    if distance >= 3 then
        if not actor:IsBothHandMode(TARGET_SELF) then
        elseif actor:IsBothHandMode(TARGET_SELF) and random <= 100 then
            DistToR1 = 3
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
    if f4_local0 >= 35 and random > 60 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Herald_Act03(arg0, goals, _)
    local f5_local0 = 3.2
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

function NPC_Yellow_Herald_Act04(arg0, goals, _)
    local f6_local0 = 2.1
    local f6_local1 = f6_local0 + 2
    local f6_local2 = f6_local0 + 2
    local f6_local3 = 0
    local f6_local4 = 0
    local f6_local5 = 1.8
    local f6_local6 = 2
    arg0:GetSp(TARGET_SELF)
    if not arg0:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    NPC_Approach_Act_Flex(arg0, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 2, NPC_ATK_L2, TARGET_ENE_0, DistToR2, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 2, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Herald_Act05(arg0, goals, _)
    arg0:GetSp(TARGET_SELF)
    arg0:SetTimer(1, 8)
    if arg0:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 2, NPC_ATK_L2, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Herald_Act06(arg0, goals, _)
    local distance = 13 - 7
    local f8_local0 = 4
    arg0:GetSp(TARGET_SELF)
    local f8_local1 = 8
    if arg0:HasSpecialEffectId(TARGET_EVENT, 9150) then
        f8_local1 = 12
    end
    if arg0:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, f8_local0, TARGET_EVENT, distance, TARGET_SELF, false, -1)
    local f8_local2 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 2, NPC_ATK_L1, TARGET_EVENT, 999, 0, 0)
    f8_local2:TimingSetTimer(0, f8_local1, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Herald_Act07(arg0, goals, _)
    arg0:GetSp(TARGET_SELF)
    local f9_local0 = 8
    if arg0:HasSpecialEffectId(TARGET_EVENT, 9150) then
        f9_local0 = 12
    end
    if arg0:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f9_local1 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 2, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
    f9_local1:TimingSetTimer(0, f9_local0, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Herald_Act15(arg0, goals, _)
    local f10_local0 = 1.3
    local f10_local1 = f10_local0
    local f10_local2 = f10_local0 + 2
    local f10_local3 = 70
    local f10_local4 = 0
    local f10_local5 = 1.8
    local f10_local6 = 2
    arg0:ChangeEquipItem(2)
    if arg0:IsBothHandMode(TARGET_SELF) then
        f10_local4 = 0
    end
    NPC_Approach_Act_Flex(arg0, goals, f10_local0, f10_local1, f10_local2, f10_local3, f10_local4, f10_local5, f10_local6)
    if not arg0:HasSpecialEffectId(TARGET_SELF, 5111) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Up_R1, TARGET_ENE_0, 999, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Up_R1, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Herald_Act20(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    local f11_local0 = 2.5
    local f11_local1 = 3.2
    if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
        f11_local0 = 2.3
        f11_local1 = 3.2
    end
    if distance <= f11_local0 then
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, 3, TARGET_SELF, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    elseif random <= 70 then
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f11_local0, TARGET_SELF, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f11_local1, TARGET_SELF, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Herald_Act21(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    local f12_local0 = actor:GetSp(TARGET_SELF)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    if actor:GetRandam_Int(1, 100) <= 80 and f12_local0 > 0 then
        local f12_local1 = 2.5
        local f12_local2 = 3
        local f12_local3 = 50
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f12_local1 = 2.3
            f12_local2 = 2.8
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f12_local1, f12_local2, f12_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Herald_Act22(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f13_local0 = actor:GetSp(TARGET_SELF)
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
    if random1 <= 80 and f13_local0 > 0 then
        local f13_local1 = 1.5
        local f13_local2 = 2.1
        local f13_local3 = 60
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f13_local1 = 1.2
            f13_local2 = 1.5
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f13_local1, f13_local2, f13_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Herald_Act23(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f14_local0 = actor:GetSp(TARGET_SELF)
    local f14_local1 = actor:GetMp(TARGET_SELF)
    if SpaceCheck(actor, goals, -90, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif random0 <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    if random1 <= 80 and f14_local0 > 0 and f14_local1 >= 0 then
        local f14_local2 = 1.5
        local f14_local3 = 2.1
        local f14_local4 = 60
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f14_local2 = 1.2
            f14_local3 = 1.5
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f14_local2, f14_local3, f14_local4)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Herald_Act24(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f15_local0 = actor:GetSp(TARGET_SELF)
    local f15_local1 = actor:GetMp(TARGET_SELF)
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
    if random1 <= 80 and f15_local0 > 0 and f15_local1 >= 0 then
        local f15_local2 = 1.5
        local f15_local3 = 2.1
        local f15_local4 = 60
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f15_local2 = 1.2
            f15_local3 = 1.5
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 2, TARGET_ENE_0, f15_local2, f15_local3, f15_local4)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Herald_Act25(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f16_local0 = 10
    local f16_local1 = f16_local0
    local f16_local2 = f16_local0 + 2
    local f16_local3 = 100
    local f16_local4 = 0
    local f16_local5 = 1.8
    local f16_local6 = 2
    if distance > 10 then
        NPC_Approach_Act_Flex(actor, goals, f16_local0, f16_local1, f16_local2, f16_local3, f16_local4, f16_local5, f16_local6)
    elseif distance < 5 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Down_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    actor:ChangeEquipItem(2)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5111)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Herald_Act40(actor, goals, _)
    local random0 = actor:GetRandam_Float(1, 1.5)
    local random1 = actor:GetRandam_Int(0, 1)
    local random2 = actor:GetRandam_Int(45, 60)
    local f17_local0 = 0
    local f17_local1 = 0
    local random3 = actor:GetRandam_Int(1, 100)
    local random4 = actor:GetRandam_Int(1, 100)
    local f17_local2 = actor:GetSp(TARGET_SELF)
    local f17_local3 = -1
    if actor:GetRandam_Int(1, 100) <= 30 then
        f17_local3 = 1
    end
    if random3 <= f17_local0 then
    end
    if random4 <= f17_local1 and f17_local2 > 0 then
        local f17_local4 = NPC_ATK_L2Hold
        random0 = random0 + 0.5
        if not actor:IsBothHandMode(TARGET_SELF) then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
        end
    end
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, random0, TARGET_ENE_0, random1, random2, f17_local3, true, f17_local4)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Herald_Act41(actor, goals, _)
    local random0 = actor:GetRandam_Float(1, 1.5)
    local distance = actor:GetDist(TARGET_ENE_0) + 2
    local f18_local0 = 0
    local f18_local1 = 0
    local random1 = actor:GetRandam_Int(1, 100)
    local random2 = actor:GetRandam_Int(1, 100)
    local f18_local2 = actor:GetSp(TARGET_SELF)
    local is_walking = -1
    if actor:GetRandam_Int(1, 100) <= 30 then
        is_walking = 1
    end
    if random1 <= f18_local0 then
    end
    if random2 <= f18_local1 and f18_local2 > 0 then
        local action = NPC_ATK_L2Hold
        if not actor:IsBothHandMode(TARGET_SELF) then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
        end
    end
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, random0, TARGET_ENE_0, distance, TARGET_ENE_0, is_walking, action)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Herald_Act42(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 3020)
    actor:ChangeEquipItem(0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Herald_Act43(arg0, goals, _)
    arg0:ChangeEquipItem(1)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Herald_Act44(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Herald_Act45(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Herald_Act46(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture00, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Herald_Act47(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture03, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Herald_ActAfter_AdjustSpace(_, _, _)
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
    if actor:IsInterupt(INTERUPT_SuccessParry) then
        goals:ClearSubGoal()
        local f28_local1 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 1, TARGET_ENE_0, -1, TARGET_SELF, false, 0)
        f28_local1:SetLifeEndSuccess(true)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, -1)
        return true
    elseif actor:IsInterupt(INTERUPT_GuardBreak) and distance < 1.5 then
        goals:ClearSubGoal()
        local f28_local1 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 1, TARGET_ENE_0, -1, TARGET_SELF, false, 0)
        f28_local1:SetLifeEndSuccess(true)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, -1)
        return true
    elseif actor:IsInterupt(INTERUPT_FindAttack) then
        if distance < 1.8 and random0 <= 40 then
            goals:ClearSubGoal()
            NPC_Yellow_Herald_Act22(actor, goals)
            return true
        elseif distance <= 3 and f28_local0 >= 20 and random0 <= 20 then
            if random1 <= 35 then
                goals:ClearSubGoal()
                NPC_GenericB_Act21(actor, goals, paramTbl)
                return true
            else
                goals:ClearSubGoal()
                NPC_Yellow_Herald_Act22(actor, goals, paramTbl)
                return true
            end
        end
    end
    if actor:IsInterupt(INTERUPT_TargetOutOfRange) then
    else
    end
    if actor:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if actor:GetSpecialEffectActivateInterruptType(0) == 103503009 then
            local f28_local1 = actor:GetNumber(0) + 1
            actor:SetNumber(0, f28_local1)
            if actor:GetNumber(0) < 2 then
                actor:SetTimer(0, 25)
            else
                actor:SetTimer(0, 90)
            end
            return true
        elseif actor:GetSpecialEffectActivateInterruptType(0) == 103503209 then
            if actor:GetNumber(0) < 2 then
                actor:SetTimer(0, 25 + 10)
            else
                actor:SetTimer(0, 90 + 10)
            end
            al:ClearSubGoal()
            actor:Replaning()
            return true
        elseif actor:GetSpecialEffectActivateInterruptType(0) == 5111 then
            goals:ClearSubGoal()
            actor:Replaning()
            return true
        end
    end
    if actor:IsInterupt(INTERUPT_Shoot) then
        goals:ClearSubGoal()
        if random0 <= 15 then
            NPC_Sand_Witch_Act22(actor, goals, paramTbl)
        elseif random0 <= 25 then
            NPC_Sand_Witch_Act23(actor, goals, paramTbl)
        end
        return true
    else
        return false
    end
end
