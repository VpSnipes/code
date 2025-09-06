RegisterTableGoal(GOAL_NPC_Maid, "GOAL_NPC_Maid")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_NPC_Maid, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    actor:GetDist(TARGET_LOCALPLAYER)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f2_local0 = actor:IsSearchTarget(TARGET_ENE_0)
    if actor:GetNpcThinkParamID() == 21520 then
        if not actor:IsInsideTargetRegion(TARGET_SELF, 5102857) then
            actor:SetStringIndexedNumber("NPC_PointFrontWall", 5102855)
            goals:AddSubGoal(GOAL_NPC_WhiteGhost_Battle, 2)
        elseif f2_local0 then
        else
            actor:SetStringIndexedNumber("NPC_PointFrontWall", 5102855)
            goals:AddSubGoal(GOAL_NPC_WhiteGhost_Battle, 2)
        end
    end
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_Rolling", 4.4)
    actor:SetStringIndexedNumber("Dist_BackStep", 2.5)
    actor:SetStringIndexedNumber("AddDistWalk", 0)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local probabilities = {}
    local acts = {}
    local f2_local1 = {}
    Common_Clear_Param(probabilities, acts, f2_local1)
    actor:GetRandam_Int(1, 100)
    local f2_local2 = actor:GetHpRate(TARGET_SELF)
    actor:GetMp(TARGET_SELF)
    local f2_local3 = actor:GetSp(TARGET_SELF)
    if actor:GetNpcThinkParamID() == 21520 then
        if f2_local2 <= 0.6 and not actor:HasSpecialEffectId(TARGET_SELF, 5110) and not actor:HasSpecialEffectId(TARGET_SELF, 3150) then
            if distance >= 7 then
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
        elseif f2_local3 <= 20 and distance <= 5.2 then
            probabilities[1] = 1
            probabilities[24] = 200
            probabilities[40] = 1
            probabilities[41] = 800
        elseif f2_local3 <= 60 and distance > 5.2 then
            probabilities[1] = 1
            probabilities[40] = 1000
            probabilities[41] = 1
        elseif actor:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 20, 999) then
            if distance >= 7.5 then
                probabilities[1] = 0
                probabilities[2] = 0
                probabilities[3] = 0
                probabilities[5] = 0
                probabilities[6] = 300
                probabilities[15] = 0
                probabilities[20] = 0
                probabilities[21] = 0
                probabilities[22] = 0
                probabilities[23] = 0
                probabilities[24] = 0
                probabilities[40] = 200
                probabilities[41] = 0
            elseif distance >= 5 then
                probabilities[1] = 50
                probabilities[2] = 50
                probabilities[3] = 0
                probabilities[5] = 0
                probabilities[6] = 300
                probabilities[15] = 0
                probabilities[20] = 100
                probabilities[21] = 0
                probabilities[22] = 0
                probabilities[23] = 0
                probabilities[24] = 0
                probabilities[40] = 350
                probabilities[41] = 0
            elseif distance >= 3 then
                probabilities[1] = 250
                probabilities[2] = 250
                probabilities[3] = 150
                probabilities[5] = 0
                probabilities[15] = 0
                probabilities[20] = 50
                probabilities[21] = 0
                probabilities[22] = 0
                probabilities[23] = 0
                probabilities[24] = 0
                probabilities[40] = 50
                probabilities[41] = 0
            elseif distance >= 1 then
                probabilities[1] = 50
                probabilities[2] = 0
                probabilities[3] = 0
                probabilities[5] = 0
                probabilities[15] = 0
                probabilities[20] = 0
                probabilities[21] = 0
                probabilities[22] = 0
                probabilities[23] = 250
                probabilities[24] = 200
                probabilities[40] = 0
                probabilities[41] = 100
            else
                probabilities[1] = 50
                probabilities[2] = 0
                probabilities[3] = 0
                probabilities[5] = 0
                probabilities[15] = 0
                probabilities[20] = 0
                probabilities[21] = 0
                probabilities[22] = 0
                probabilities[23] = 100
                probabilities[24] = 350
                probabilities[40] = 50
                probabilities[41] = 100
            end
        elseif distance >= 7.5 then
            probabilities[1] = 0
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[5] = 0
            probabilities[6] = 400
            probabilities[15] = 0
            probabilities[20] = 0
            probabilities[21] = 0
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 0
            probabilities[40] = 100
            probabilities[41] = 0
        elseif distance >= 5 then
            probabilities[1] = 0
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[5] = 0
            probabilities[6] = 300
            probabilities[15] = 0
            probabilities[20] = 0
            probabilities[21] = 0
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 100
            probabilities[40] = 150
            probabilities[41] = 0
        elseif distance >= 3 then
            probabilities[1] = 0
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[5] = 0
            probabilities[15] = 0
            probabilities[20] = 0
            probabilities[21] = 0
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 100
            probabilities[40] = 100
            probabilities[41] = 250
        elseif distance >= 1 then
            probabilities[1] = 0
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[5] = 0
            probabilities[15] = 0
            probabilities[20] = 0
            probabilities[21] = 0
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 300
            probabilities[40] = 0
            probabilities[41] = 100
        else
            probabilities[1] = 0
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[5] = 0
            probabilities[15] = 0
            probabilities[20] = 0
            probabilities[21] = 0
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 300
            probabilities[40] = 0
            probabilities[41] = 100
        end
    elseif f2_local2 <= 0.6 and not actor:HasSpecialEffectId(TARGET_SELF, 5110) and not actor:HasSpecialEffectId(TARGET_SELF, 3150) then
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
    elseif f2_local3 <= 50 and distance <= 3.2 then
        probabilities[1] = 1
        probabilities[24] = 650
        probabilities[40] = 1
        probabilities[41] = 350
        if f2_local3 <= 20 then
            probabilities[24] = 1
        end
    elseif f2_local3 <= 70 and distance > 3.2 then
        probabilities[1] = 1
        probabilities[40] = 1000
        probabilities[41] = 1
    elseif distance >= 7.5 then
        probabilities[1] = 0
        probabilities[2] = 50
        probabilities[3] = 0
        probabilities[5] = 0
        probabilities[6] = 250
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[40] = 200
        probabilities[41] = 0
    elseif distance >= 5 then
        probabilities[1] = 0
        probabilities[2] = 50
        probabilities[3] = 0
        probabilities[5] = 0
        probabilities[6] = 400
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[40] = 150
        probabilities[41] = 0
    elseif distance >= 3 then
        probabilities[1] = 50
        probabilities[2] = 100
        probabilities[3] = 0
        probabilities[5] = 50
        probabilities[6] = 150
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[40] = 150
        probabilities[41] = 0
        if actor:IsTargetGuard(TARGET_ENE_0) then
            probabilities[40] = 0
        end
        if actor:GetNpcThinkParamID() ~= 21520 and actor:HasSpecialEffectId(TARGET_SELF, 130092600) and f2_local3 > 60 then
            probabilities[5] = probabilities[5] + 50
        end
    elseif distance >= 1 then
        probabilities[1] = 100
        probabilities[2] = 50
        probabilities[3] = 0
        probabilities[5] = 150
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 100
        probabilities[22] = 0
        probabilities[23] = 50
        probabilities[24] = 0
        probabilities[40] = 10
        probabilities[41] = 50
        if actor:IsTargetGuard(TARGET_ENE_0) then
            probabilities[21] = 0
            probabilities[41] = 0
        end
        if actor:HasSpecialEffectId(TARGET_SELF, 130092600) and f2_local3 > 60 and actor:IsFinishTimer(0) then
            probabilities[5] = probabilities[5] + 50
        end
    else
        probabilities[1] = 50
        probabilities[2] = 50
        probabilities[3] = 0
        probabilities[5] = 200
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 200
        probabilities[40] = 0
        probabilities[41] = 50
        if actor:IsTargetGuard(TARGET_ENE_0) then
            probabilities[21] = 50
            probabilities[41] = 50
        end
        if actor:HasSpecialEffectId(TARGET_SELF, 130092600) and f2_local3 > 70 and actor:IsFinishTimer(0) then
            probabilities[5] = probabilities[5] + 300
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
    if f2_local3 <= 0 then
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
    end
    if actor:GetNpcThinkParamID() ~= 21520 and actor:HasSpecialEffectId(TARGET_SELF, 130092600) then
        probabilities[22] = probabilities[23]
        probabilities[6] = 0
        probabilities[21] = 0
        probabilities[23] = 0
        probabilities[24] = 0
    end
    if actor:GetNpcThinkParamID() ~= 21520 and actor:HasSpecialEffectId(TARGET_SELF, 130092600) and f2_local3 > 60 then
        probabilities[1] = probabilities[1] + 100
        probabilities[2] = probabilities[2] + 150
        probabilities[3] = probabilities[3] + 100
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[40] = 0
    end
    acts[1] = REGIST_FUNC(actor, goals, NPC_Maid_Act01)
    acts[2] = REGIST_FUNC(actor, goals, NPC_Maid_Act02)
    acts[3] = REGIST_FUNC(actor, goals, NPC_Maid_Act03)
    acts[5] = REGIST_FUNC(actor, goals, NPC_Maid_Act05)
    acts[6] = REGIST_FUNC(actor, goals, NPC_Maid_Act06)
    acts[15] = REGIST_FUNC(actor, goals, NPC_Maid_Act15)
    acts[20] = REGIST_FUNC(actor, goals, NPC_Maid_Act20)
    acts[21] = REGIST_FUNC(actor, goals, NPC_Maid_Act21)
    acts[22] = REGIST_FUNC(actor, goals, NPC_Maid_Act22)
    acts[23] = REGIST_FUNC(actor, goals, NPC_Maid_Act23)
    acts[24] = REGIST_FUNC(actor, goals, NPC_Maid_Act24)
    acts[26] = REGIST_FUNC(actor, goals, NPC_Maid_Act26)
    acts[40] = REGIST_FUNC(actor, goals, NPC_Maid_Act40)
    acts[41] = REGIST_FUNC(actor, goals, NPC_Maid_Act41)
    acts[42] = REGIST_FUNC(actor, goals, NPC_Maid_Act42)
    acts[43] = REGIST_FUNC(actor, goals, NPC_Maid_Act43)
    acts[44] = REGIST_FUNC(actor, goals, NPC_Maid_Act44)
    acts[45] = REGIST_FUNC(actor, goals, NPC_Maid_Act45)
    acts[46] = REGIST_FUNC(actor, goals, NPC_Maid_Act46)
    acts[47] = REGIST_FUNC(actor, goals, NPC_Maid_Act47)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, NPC_Maid_ActAfter_AdjustSpace), f2_local1)
end

function NPC_Maid_Act01(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f3_local0 = actor:GetSp(TARGET_SELF)
    local success_distance = 3
    local f3_local1 = 0
    if actor:GetDist(TARGET_ENE_0) >= 2.5 and not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
        success_distance = 2.6
    end
    local f3_local2 = success_distance
    local f3_local3 = success_distance + 2
    local f3_local4 = success_distance + 4
    local f3_local5 = 100
    local f3_local6 = 1.8
    local f3_local7 = 2
    if f3_local0 < 20 then
        f3_local1 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f3_local2, f3_local3, f3_local4, f3_local5, f3_local1, f3_local6, f3_local7)
    if f3_local0 >= 20 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Maid_Act02(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f4_local0 = actor:GetSp(TARGET_SELF)
    local success_distance = 3.1
    local f4_local1 = 0
    if distance >= 2.5 and not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
        success_distance = 2.6
    end
    local f4_local2 = success_distance
    local f4_local3 = success_distance + 2
    local f4_local4 = success_distance + 4
    local f4_local5 = 100
    local f4_local6 = 1.8
    local f4_local7 = 2
    if f4_local0 < 20 then
        f4_local1 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f4_local2, f4_local3, f4_local4, f4_local5, f4_local1, f4_local6, f4_local7)
    if actor:GetNpcThinkParamID() ~= 21520 and (not not actor:HasSpecialEffectId(TARGET_SELF, 130092600) or distance > 3) then
        if random1 < 30 then
            if f4_local0 >= 50 and random0 > 60 then
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, success_distance, 0, 0)
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, success_distance, 0, 0)
            end
        elseif f4_local0 >= 50 and random0 > 60 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
        end
    elseif f4_local0 >= 50 and random0 > 60 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Maid_Act03(arg0, goals, _)
    local f5_local0 = 5.1
    local f5_local1 = f5_local0 + 2
    local f5_local2 = f5_local0 + 4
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

function NPC_Maid_Act05(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f6_local0 = actor:GetSp(TARGET_SELF)
    local f6_local1 = 2.2
    local f6_local2 = 0
    if not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f6_local3 = f6_local1
    local f6_local4 = f6_local1 + 2
    local f6_local5 = f6_local1 + 4
    local f6_local6 = 100
    local f6_local7 = 1.8
    local f6_local8 = 2
    if f6_local0 < 20 then
        f6_local2 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f6_local3, f6_local4, f6_local5, f6_local6, f6_local2, f6_local7, f6_local8)
    if f6_local0 >= 50 then
        local f6_local9 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L2, TARGET_ENE_0, 3 + 3, 0, 0)
        f6_local9:TimingSetTimer(0, 4, AI_TIMING_SET__ACTIVATE)
        f6_local9 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R2, TARGET_ENE_0, 999, 0, 0)
        f6_local9:SetTargetAngle(0, 0, 180)
    else
        local f6_local9 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L2, TARGET_ENE_0, 3 + 3, 0, 0)
        f6_local9:TimingSetTimer(0, 2, AI_TIMING_SET__ACTIVATE)
    end
    NPC_Approach_Act_Flex(actor, goals, 0.5, 999, 999, 0, 0, 1, 1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Maid_Act06(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f7_local0 = actor:GetSp(TARGET_SELF)
    local f7_local1 = 7
    local f7_local2 = 0
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f7_local3 = f7_local1
    local f7_local4 = f7_local1 + 2
    local f7_local5 = f7_local1 + 4
    local f7_local6 = 100
    local f7_local7 = 1.8
    local f7_local8 = 2
    actor:GetRandam_Float(1.5, 3)
    local random1 = actor:GetRandam_Int(0, 1)
    local random2 = actor:GetRandam_Int(45, 60)
    if f7_local0 < 20 then
        f7_local2 = 0
    end
    if distance < 5 then
        if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_BackStep")) then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Down_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
        elseif random0 <= 50 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
        end
    else
        NPC_Approach_Act_Flex(actor, goals, f7_local3, f7_local4, f7_local5, f7_local6, f7_local2, f7_local7, f7_local8)
    end
    if f7_local0 > 60 then
        if random0 < 50 then
            local f7_local9 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, random1, random2, true, true, NPC_ATK_L1Hold)
            f7_local9:SetTargetRange(0, 1.8, 999)
            f7_local9 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1, TARGET_ENE_0, random1, random2, true, true, -1)
            f7_local9:SetTargetRange(0, 2.5, 999)
            f7_local9 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
            f7_local9:SetTargetRange(0, 2.5, 999)
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1, TARGET_ENE_0, random1, random2, true, true, -1)
        else
            local f7_local9 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
            f7_local9:SetTargetRange(0, 2.5, 999)
            f7_local9 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1, TARGET_ENE_0, random1, random2, true, true, -1)
            f7_local9:SetTargetRange(0, 2.5, 999)
            f7_local9 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, 2.5, TARGET_ENE_0, random1, random2, true, true, NPC_ATK_L1Hold)
            f7_local9:SetTargetRange(0, 1.8, 999)
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1, TARGET_ENE_0, random1, random2, true, true, -1)
        end
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
    end
    goals:AddSubGoal(GOAL_COMMON_Wait, 0.1, TARGET_NONE, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Maid_Act15(arg0, goals, _)
    local f8_local0 = 3
    local f8_local1 = f8_local0
    local f8_local2 = f8_local0 + 2
    local f8_local3 = 70
    local f8_local4 = 0
    local f8_local5 = 1.8
    local f8_local6 = 2
    if arg0:IsBothHandMode(TARGET_SELF) then
        f8_local4 = 50
    end
    NPC_Approach_Act_Flex(arg0, goals, f8_local0, f8_local1, f8_local2, f8_local3, f8_local4, f8_local5, f8_local6)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Up_R1, TARGET_ENE_0, 999, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Maid_Act20(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    local f9_local0 = 3
    local f9_local1 = 3
    if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
        f9_local0 = 3
        f9_local1 = 3
    end
    if distance <= f9_local0 then
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, 3, TARGET_SELF, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    elseif random <= 70 then
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f9_local0, TARGET_SELF, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f9_local1, TARGET_SELF, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Maid_Act21(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    local f10_local0 = actor:GetSp(TARGET_SELF)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    if actor:GetRandam_Int(1, 100) <= 80 and f10_local0 > 30 then
        local f10_local1 = 3
        local f10_local2 = 3
        local f10_local3 = 50
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f10_local1 = 3
            f10_local2 = 3
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f10_local1, f10_local2, f10_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Maid_Act22(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f11_local0 = actor:GetSp(TARGET_SELF)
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
    if random1 <= 80 and f11_local0 > 30 then
        local f11_local1 = 3
        local f11_local2 = 3
        local f11_local3 = 60
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f11_local1 = 3
            f11_local2 = 3
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f11_local1, f11_local2, f11_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Maid_Act23(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f12_local0 = actor:GetSp(TARGET_SELF)
    local f12_local1 = actor:GetMp(TARGET_SELF)
    if SpaceCheck(actor, goals, -90, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif random0 <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    if random1 <= 80 and f12_local0 > 30 and f12_local1 >= 0 then
        local f12_local2 = 3
        local f12_local3 = 3
        local f12_local4 = 60
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f12_local2 = 3
            f12_local3 = 3
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f12_local2, f12_local3, f12_local4)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Maid_Act24(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f13_local0 = actor:GetSp(TARGET_SELF)
    local f13_local1 = actor:GetMp(TARGET_SELF)
    if actor:GetDist(TARGET_ENE_0) <= 1 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_Down_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, -135, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_DownRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, 135, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_DownLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif random0 <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_DownRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_DownLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    if random1 <= 80 and f13_local0 > 30 and f13_local1 >= 0 then
        local f13_local2 = 3
        local f13_local3 = 3
        local f13_local4 = 60
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f13_local2 = 3
            f13_local3 = 3
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 2, TARGET_ENE_0, f13_local2, f13_local3, f13_local4)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Maid_Act25(arg0, goals, _)
    arg0:ChangeEquipItem(2)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Maid_Act40(actor, goals, _)
    local random0 = actor:GetRandam_Float(1, 1.5)
    local random1 = actor:GetRandam_Int(0, 1)
    local random2 = actor:GetRandam_Int(45, 60)
    local f15_local0 = 0
    local f15_local1 = 0
    local random3 = actor:GetRandam_Int(1, 100)
    local random4 = actor:GetRandam_Int(1, 100)
    local f15_local2 = actor:GetSp(TARGET_SELF)
    if actor:GetRandam_Int(1, 100) <= 100 then
    end
    if actor:GetNpcThinkParamID() == 21520 then
        local f15_local3 = 0
    end
    if random3 <= f15_local0 then
    end
    if random4 <= f15_local1 and f15_local2 > 0 then
        local f15_local4 = NPC_ATK_L2Hold
        random0 = random0 + 0.5
        if not actor:IsBothHandMode(TARGET_SELF) then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
        end
    end
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, random0, TARGET_ENE_0, random1, random2, f15_local3, true, f15_local4)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Maid_Act41(actor, goals, _)
    local random0 = actor:GetRandam_Float(1, 1.5)
    local distance0 = actor:GetDist(TARGET_ENE_0) + 2
    local f16_local0 = 0
    actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f16_local1 = actor:GetSp(TARGET_SELF)
    local distance1 = actor:GetDist(TARGET_ENE_0)
    if actor:GetRandam_Int(1, 100) <= 100 then
    end
    if actor:GetNpcThinkParamID() == 21520 then
        local is_walking = 0
    end
    if distance1 < 2 and actor:IsBothHandMode(TARGET_SELF) and f16_local1 > 60 then
    end
    if random1 <= f16_local0 and f16_local1 > 0 then
        local action = NPC_ATK_L2Hold
        if not actor:IsBothHandMode(TARGET_SELF) then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
        end
    end
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, random0, TARGET_ENE_0, distance0, TARGET_ENE_0, is_walking, action)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Maid_Act42(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 3020)
    actor:ChangeEquipItem(0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Maid_Act43(arg0, goals, _)
    arg0:ChangeEquipItem(1)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Maid_Act44(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Maid_Act45(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Maid_Act46(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture00, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Maid_Act47(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture03, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Maid_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    local f26_local0 = actor:GetSp(TARGET_SELF)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_GuardBreak) and distance < 1.5 then
        goals:ClearSubGoal()
        local f26_local1 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 1, TARGET_ENE_0, -1, TARGET_SELF, false, 0)
        f26_local1:SetLifeEndSuccess(true)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, -1)
        return true
    elseif actor:IsInterupt(INTERUPT_FindAttack) and distance < 1.6 and f26_local0 > 90 then
        if actor:IsFinishTimer(0) and not actor:HasSpecialEffectId(TARGET_SELF, 130092600) then
            if actor:IsBothHandMode(TARGET_SELF) and random < 40 then
                goals:ClearSubGoal()
                NPC_Maid_Act05(actor, goals)
                actor:SetTimer(0, 2)
                return true
            elseif random < 80 then
                goals:ClearSubGoal()
                NPC_Maid_Act24(actor, goals)
                return true
            else
                goals:ClearSubGoal()
                NPC_Maid_Act23(actor, goals)
                return true
            end
        elseif random < 50 then
            goals:ClearSubGoal()
            NPC_Maid_Act24(actor, goals)
            return true
        else
            goals:ClearSubGoal()
            NPC_Maid_Act23(actor, goals)
            return true
        end
    elseif actor:IsInterupt(INTERUPT_TargetOutOfRange) and actor:IsTargetOutOfRangeInterruptSlot(0) then
        goals:ClearSubGoal()
        if random < 60 and f26_local0 > 0 then
            NPC_Maid_Act23(actor, goals, paramTbl)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1, TARGET_ENE_0, actor:GetRandam_Int(0, 1), 0, true, true, -1)
        end
        return true
    elseif actor:IsInterupt(INTERUPT_TargetOutOfAngle) and actor:IsTargetOutOfAngleInterruptSlot(0) and f26_local0 > 0 then
        goals:ClearSubGoal()
        NPC_Maid_Act23(actor, goals, paramTbl)
        return true
    elseif actor:IsInterupt(INTERUPT_Shoot) and f26_local0 > 0 and not actor:HasSpecialEffectId(TARGET_SELF, 130092600) and actor:GetNpcThinkParamID() ~= 21520 then
        if not actor:HasSpecialEffectId(TARGET_SELF, 100130) then
            if distance > 5 then
                goals:ClearSubGoal()
                NPC_Maid_Act22(actor, goals, paramTbl)
                return true
            elseif random <= 20 then
                goals:ClearSubGoal()
                NPC_Maid_Act23(actor, goals, paramTbl)
                return true
            elseif random <= 50 then
                goals:ClearSubGoal()
                NPC_Maid_Act22(actor, goals, paramTbl)
                return true
            end
        else
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1, TARGET_ENE_0, actor:GetRandam_Int(0, 1), 0, true, true, -1)
            return true
        end
    end
    return false
end
