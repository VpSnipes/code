RegisterTableGoal(GOAL_NPC_Heavy_Knight, "GOAL_NPC_Heavy_Knight")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_NPC_Heavy_Knight, true)

Goal.Initialize = function (_, _, _, _)
end

function NPC_Heavy_Knight_HasPoisn(actor)
    local f2_local0 = actor:HasSpecialEffectId(TARGET_SELF, 21000)
    local f2_local1 = nil
    if not f2_local0 then
        f2_local1 = f2_local0
    else
        f2_local0 = actor:HasSpecialEffectId(TARGET_SELF, 21001)
        if not f2_local0 then
            f2_local1 = f2_local0
        else
            f2_local0 = actor:HasSpecialEffectId(TARGET_SELF, 21002)
            if not f2_local0 then
                f2_local1 = f2_local0
            else
                f2_local0 = actor:HasSpecialEffectId(TARGET_SELF, 21003)
                if not f2_local0 then
                    f2_local1 = f2_local0
                else
                    f2_local0 = actor:HasSpecialEffectId(TARGET_SELF, 21004)
                    if not f2_local0 then
                        f2_local1 = f2_local0
                    else
                        f2_local0 = actor:HasSpecialEffectId(TARGET_SELF, 21005)
                        if not f2_local0 then
                            f2_local1 = f2_local0
                        else
                            f2_local0 = actor:HasSpecialEffectId(TARGET_SELF, 21006)
                            if not f2_local0 then
                                f2_local1 = f2_local0
                            else
                                f2_local0 = actor:HasSpecialEffectId(TARGET_SELF, 21007)
                                if not f2_local0 then
                                    f2_local1 = f2_local0
                                else
                                    f2_local0 = actor:HasSpecialEffectId(TARGET_SELF, 21008)
                                    if not f2_local0 then
                                        f2_local1 = f2_local0
                                    else
                                        f2_local0 = actor:HasSpecialEffectId(TARGET_SELF, 21009)
                                        if not f2_local0 then
                                            f2_local1 = f2_local0
                                        else
                                            f2_local0 = actor:HasSpecialEffectId(TARGET_SELF, 21010)
                                            if not f2_local0 then
                                                f2_local1 = f2_local0
                                            else
                                                f2_local0 = actor:HasSpecialEffectId(TARGET_SELF, 21011)
                                                if not f2_local0 then
                                                    f2_local1 = f2_local0
                                                else
                                                    f2_local0 = actor:HasSpecialEffectId(TARGET_SELF, 21012)
                                                    if not f2_local0 then
                                                        f2_local1 = f2_local0
                                                    else
                                                        f2_local0 = actor:HasSpecialEffectId(TARGET_SELF, 21013)
                                                        if not f2_local0 then
                                                            f2_local1 = f2_local0
                                                        else
                                                            f2_local0 = actor:HasSpecialEffectId(TARGET_SELF, 21014)
                                                            if not f2_local0 then
                                                                f2_local1 = f2_local0
                                                            else
                                                                f2_local0 = actor:HasSpecialEffectId(TARGET_SELF, 21015)
                                                                if not f2_local0 then
                                                                    f2_local1 = f2_local0
                                                                else
                                                                    f2_local0 = actor:HasSpecialEffectId(TARGET_SELF, 21016)
                                                                    if not f2_local0 then
                                                                        f2_local1 = f2_local0
                                                                    else
                                                                        f2_local0 = actor:HasSpecialEffectId(TARGET_SELF, 21017)
                                                                        if not f2_local0 then
                                                                            f2_local1 = f2_local0
                                                                        else
                                                                            f2_local0 = actor:HasSpecialEffectId(TARGET_SELF, 21018)
                                                                            if not f2_local0 then
                                                                                f2_local1 = f2_local0
                                                                            else
                                                                                f2_local1 = actor:HasSpecialEffectId(TARGET_SELF, 21019)
                                                                            end
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    return f2_local1
end

Goal.Activate = function (_, actor, goals)
    actor:GetDist(TARGET_LOCALPLAYER)
    actor:GetDist(TARGET_ENE_0)
    local f3_local0 = actor:IsSearchTarget(TARGET_ENE_0)
    local f3_local1 = 15
    if actor:GetNpcThinkParamID() == 21420 then
        if not actor:IsInsideTargetRegion(TARGET_SELF, 5002807) then
            actor:SetStringIndexedNumber("NPC_PointFrontWall", 5002805)
            goals:AddSubGoal(GOAL_NPC_WhiteGhost_Battle, 2)
        elseif f3_local0 then
        else
            actor:SetStringIndexedNumber("NPC_PointFrontWall", 5002805)
            goals:AddSubGoal(GOAL_NPC_WhiteGhost_Battle, 2)
        end
        f3_local1 = 999
    elseif actor:GetNpcThinkParamID() == 21421 then
        actor:SetStringIndexedNumber("NPC_PointFrontWall", 5102805)
        goals:AddSubGoal(GOAL_NPC_WhiteGhost_Battle, 2)
        f3_local1 = 999
    end
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_Rolling", 4.4)
    actor:SetStringIndexedNumber("Dist_BackStep", 2.5)
    actor:SetStringIndexedNumber("AddDistWalk", 0)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local probabilities = {}
    local acts = {}
    local f3_local2 = {}
    Common_Clear_Param(probabilities, acts, f3_local2)
    actor:GetRandam_Int(1, 100)
    local distance0 = actor:GetDist(TARGET_ENE_0)
    actor:GetMp(TARGET_SELF)
    local f3_local3 = actor:GetSp(TARGET_SELF)
    local distance1 = actor:GetDist(TARGET_LOCALPLAYER)
    local f3_local4 = actor:IsSearchTarget(TARGET_ENE_0)
    actor:GetHpRate(TARGET_ENE_0)
    if actor:GetHpRate(TARGET_SELF) <= 0.6 and not actor:HasSpecialEffectId(TARGET_SELF, 5110) and not actor:HasSpecialEffectId(TARGET_SELF, 3150) then
        if distance0 >= 5 then
            probabilities[42] = 1000
        else
            probabilities[1] = 100
            probabilities[21] = 0
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 300
            probabilities[40] = 0
            probabilities[41] = 300
            probabilities[42] = 200
        end
    elseif f3_local3 <= 40 and distance0 <= 3.2 then
        probabilities[1] = 1
        probabilities[24] = 1
        probabilities[40] = 1
        probabilities[41] = 900
    elseif f3_local3 <= 40 and distance0 > 3.2 then
        probabilities[1] = 1
        probabilities[40] = 1000
        probabilities[41] = 1
    elseif actor:GetNpcThinkParamID() == 21420 and NPC_Heavy_Knight_HasPoisn(actor) then
        if distance0 >= 7 then
            probabilities[25] = 1000
        else
            probabilities[1] = 50
            probabilities[21] = 0
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 100
            probabilities[40] = 0
            probabilities[41] = 600
            probabilities[25] = 200
        end
    elseif actor:GetNpcThinkParamID() == 21420 and actor:HasSpecialEffectId(TARGET_ENE_0, 15207) then
        probabilities[9] = 1000
    elseif actor:GetNpcThinkParamID() == 21420 and (f3_local1 <= distance1 or f3_local4 == false or actor:HasSpecialEffectId(TARGET_SELF, 5034)) then
        probabilities[9] = 1000
    elseif distance0 >= 7.5 then
        probabilities[1] = 200
        probabilities[2] = 100
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[15] = 0
        probabilities[20] = 100
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[40] = 0
        probabilities[41] = 0
    elseif distance0 >= 5 then
        probabilities[1] = 150
        probabilities[2] = 250
        probabilities[3] = 150
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[40] = 0
        probabilities[41] = 0
    elseif distance0 >= 3 then
        probabilities[1] = 100
        probabilities[2] = 50
        probabilities[3] = 50
        probabilities[4] = 0
        probabilities[5] = 300
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[40] = 200
        probabilities[41] = 0
    elseif distance0 >= 1 then
        probabilities[1] = 100
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 100
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[40] = 300
        probabilities[41] = 100
    else
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        if SpaceCheck(actor, goals, 180, 1) == true then
            probabilities[1] = 25
            probabilities[15] = 50
            probabilities[41] = 950
        else
            probabilities[1] = 75
            probabilities[5] = 50
            probabilities[23] = 25
            probabilities[40] = 850
        end
        if actor:IsTargetGuard(TARGET_ENE_0) then
            probabilities[15] = 500
            probabilities[21] = 0
            probabilities[41] = 0
        end
        if actor:GetSp(TARGET_ENE_0) < 19 then
            probabilities[1] = 300
            probabilities[15] = 100
            probabilities[41] = 0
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
    if f3_local3 <= 0 then
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
    end
    if f3_local3 < 70 then
        probabilities[4] = 0
        probabilities[5] = 0
    end
    if actor:GetNpcThinkParamID() == 21420 then
        probabilities[15] = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 5111) then
        probabilities[25] = 0
    end
    if not actor:IsFinishTimer(0) then
        probabilities[4] = 0
        probabilities[5] = 0
    end
    acts[1] = REGIST_FUNC(actor, goals, NPC_Heavy_Knight_Act01)
    acts[2] = REGIST_FUNC(actor, goals, NPC_Heavy_Knight_Act02)
    acts[3] = REGIST_FUNC(actor, goals, NPC_Heavy_Knight_Act03)
    acts[4] = REGIST_FUNC(actor, goals, NPC_Heavy_Knight_Act04)
    acts[5] = REGIST_FUNC(actor, goals, NPC_Heavy_Knight_Act05)
    acts[15] = REGIST_FUNC(actor, goals, NPC_Heavy_Knight_Act15)
    acts[9] = REGIST_FUNC(actor, goals, NPC_Heavy_Knight_Act09)
    acts[20] = REGIST_FUNC(actor, goals, NPC_Heavy_Knight_Act20)
    acts[21] = REGIST_FUNC(actor, goals, NPC_Heavy_Knight_Act21)
    acts[22] = REGIST_FUNC(actor, goals, NPC_Heavy_Knight_Act22)
    acts[23] = REGIST_FUNC(actor, goals, NPC_Heavy_Knight_Act23)
    acts[24] = REGIST_FUNC(actor, goals, NPC_Heavy_Knight_Act24)
    acts[25] = REGIST_FUNC(actor, goals, NPC_Heavy_Knight_Act25)
    acts[40] = REGIST_FUNC(actor, goals, NPC_Heavy_Knight_Act40)
    acts[41] = REGIST_FUNC(actor, goals, NPC_Heavy_Knight_Act41)
    acts[42] = REGIST_FUNC(actor, goals, NPC_Heavy_Knight_Act42)
    acts[43] = REGIST_FUNC(actor, goals, NPC_Heavy_Knight_Act43)
    acts[44] = REGIST_FUNC(actor, goals, NPC_Heavy_Knight_Act44)
    acts[45] = REGIST_FUNC(actor, goals, NPC_Heavy_Knight_Act45)
    acts[46] = REGIST_FUNC(actor, goals, NPC_Heavy_Knight_Act46)
    acts[47] = REGIST_FUNC(actor, goals, NPC_Heavy_Knight_Act47)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, NPC_Heavy_Knight_ActAfter_AdjustSpace), f3_local2)
end

function NPC_Heavy_Knight_Act01(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    local random = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f4_local0 = actor:GetSp(TARGET_SELF)
    local success_distance = 2.8
    if actor:IsBothHandMode(TARGET_SELF) then
        success_distance = 2.8
    end
    local f4_local1 = success_distance
    local f4_local2 = success_distance + 2
    local f4_local3 = success_distance + 5
    local f4_local4 = 0
    local f4_local5 = 1.8
    local f4_local6 = 2
    if f4_local0 < 20 then
        local f4_local7 = 0
    end
    local action = NPC_ATK_R1
    NPC_Approach_Act_Flex(actor, goals, f4_local1, f4_local2, f4_local3, f4_local4, f4_local7, f4_local5, f4_local6)
    if random <= 50 and f4_local7 > 0 and success_distance <= distance then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        end
    end
    if f4_local0 >= 20 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Heavy_Knight_Act02(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    local random = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f5_local0 = actor:GetSp(TARGET_SELF)
    local success_distance = 2.8
    if actor:IsBothHandMode(TARGET_SELF) then
        success_distance = 2.8
    end
    local f5_local1 = success_distance
    local f5_local2 = success_distance + 2
    local f5_local3 = success_distance + 5
    local f5_local4 = 0
    local f5_local5 = 1.8
    local f5_local6 = 2
    if f5_local0 < 20 then
        local f5_local7 = 0
    end
    local action = NPC_ATK_R2
    NPC_Approach_Act_Flex(actor, goals, f5_local1, f5_local2, f5_local3, f5_local4, f5_local7, f5_local5, f5_local6)
    if random <= 50 and f5_local7 > 0 and distance >= DistToR1 then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        end
    end
    if f5_local0 >= 35 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Heavy_Knight_Act03(arg0, goals, _)
    local f6_local0 = 2.8
    local f6_local1 = f6_local0 + 4
    local f6_local2 = f6_local0 + 4
    local f6_local3 = 0
    local f6_local4 = 100
    local f6_local5 = 1.8
    local f6_local6 = 2
    arg0:GetSp(TARGET_SELF)
    NPC_Approach_Act_Flex(arg0, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    if fate2 <= 50 and f6_local4 > 0 and targetDist >= DistToR1 then
        if arg0:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 0, arg0:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 1, arg0:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        end
    end
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 2, NPC_ATK_Up_R2, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Heavy_Knight_Act04(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f7_local0 = 1.8
    local f7_local1 = 2
    if actor:GetSp(TARGET_SELF) < 20 then
    end
    NPC_Approach_Act_Flex(actor, goals, 2.5 + 2, 0, 0, 100, 0, f7_local0, f7_local1)
    local f7_local2 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 3, 58, TARGET_ENE_0, 999, 0, 0)
    f7_local2:SetLifeEndSuccess(true)
    f7_local2 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 3, 58, TARGET_ENE_0, 999, 0, 0)
    f7_local2:SetLifeEndSuccess(true)
    f7_local2 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 4, TARGET_ENE_0, -0.5, TARGET_SELF, false, NPC_ATK_L2Hold)
    f7_local2 = f7_local2:SetLifeEndSuccess(true)
    f7_local2:SetTargetRange(0, 1.5, 3.8)
    f7_local2 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L2Hold_R1, TARGET_ENE_0, 999, 0, 0)
    f7_local2:SetLifeEndSuccess(true)
    actor:SetTimer(0, 9)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Heavy_Knight_Act05(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f8_local0 = 1.8
    local f8_local1 = 2
    if actor:GetSp(TARGET_SELF) < 20 then
    end
    NPC_Approach_Act_Flex(actor, goals, 4 + 2, 0, 0, 100, 0, f8_local0, f8_local1)
    local f8_local2 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 2, 58, TARGET_ENE_0, 999, 0, 0)
    f8_local2:SetLifeEndSuccess(true)
    f8_local2 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 2, 58, TARGET_ENE_0, 999, 0, 0)
    f8_local2:SetLifeEndSuccess(true)
    f8_local2 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 2, 58, TARGET_ENE_0, 999, 0, 0)
    f8_local2:SetLifeEndSuccess(true)
    f8_local2 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_ENE_0, -0.5, TARGET_SELF, false, NPC_ATK_L2Hold)
    f8_local2 = f8_local2:SetLifeEndSuccess(true)
    f8_local2:SetTargetRange(0, 1.5, 3.8)
    f8_local2 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R2, TARGET_ENE_0, 999, 0, 0)
    f8_local2:SetLifeEndSuccess(true)
    actor:SetTimer(0, 9)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Heavy_Knight_Act09(arg0, goals, _)
    if not not arg0:HasSpecialEffectId(TARGET_SELF, 5034) or isFindTarget == false then
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_LOCALPLAYER, 4, TARGET_SELF, false, -1)
    else
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_LOCALPLAYER, 8, TARGET_SELF, false, -1)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Heavy_Knight_Act15(arg0, goals, _)
    local f10_local0 = 1.6
    local f10_local1 = f10_local0
    local f10_local2 = f10_local0 + 3
    local f10_local3 = 70
    local f10_local4 = 100
    local f10_local5 = 1.8
    local f10_local6 = 2
    if arg0:IsBothHandMode(TARGET_SELF) then
        f10_local4 = 50
    end
    NPC_Approach_Act_Flex(arg0, goals, f10_local0, f10_local1, f10_local2, f10_local3, f10_local4, f10_local5, f10_local6)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Up_R1, TARGET_ENE_0, 999, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Heavy_Knight_Act20(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    local f11_local0 = 2.8
    local f11_local1 = 2.8
    if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
        f11_local0 = 2.8
        f11_local1 = 2.8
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

function NPC_Heavy_Knight_Act21(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    local f12_local0 = actor:GetSp(TARGET_SELF)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    if actor:GetRandam_Int(1, 100) <= 80 and f12_local0 > 0 then
        local f12_local1 = 2.8
        local f12_local2 = 2.8
        local f12_local3 = 50
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f12_local1 = 2.8
            f12_local2 = 2.8
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f12_local1, f12_local2, f12_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Heavy_Knight_Act22(actor, goals, _)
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
        local f13_local1 = 2.8
        local f13_local2 = 2.8
        local f13_local3 = 60
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f13_local1 = 2.8
            f13_local2 = 2.8
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f13_local1, f13_local2, f13_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Heavy_Knight_Act23(actor, goals, _)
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
        local f14_local2 = 2.8
        local f14_local3 = 2.8
        local f14_local4 = 60
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f14_local2 = 2.8
            f14_local3 = 2.8
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f14_local2, f14_local3, f14_local4)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Heavy_Knight_Act24(actor, goals, _)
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
        local f15_local2 = 2.8
        local f15_local3 = 2.8
        local f15_local4 = 60
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f15_local2 = 2.8
            f15_local3 = 2.8
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 2, TARGET_ENE_0, f15_local2, f15_local3, f15_local4)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Heavy_Knight_Act25(arg0, goals, _)
    arg0:ChangeEquipItem(2)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Heavy_Knight_Act40(actor, goals, _)
    local random0 = actor:GetRandam_Float(1, 1.5)
    local random1 = actor:GetRandam_Int(0, 1)
    local random2 = actor:GetRandam_Int(45, 60)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetSp(TARGET_SELF)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f17_local0 = -1
    if actor:GetRandam_Int(1, 100) <= 100 then
        f17_local0 = 1
    end
    local f17_local1 = -1
    if distance < 4 then
        f17_local1 = NPC_ATK_L1Hold
    end
    if actor:IsBothHandMode(TARGET_SELF) and distance > 2.5 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, random0, TARGET_ENE_0, random1, random2, f17_local0, true, f17_local1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Heavy_Knight_Act41(actor, goals, _)
    local random = actor:GetRandam_Float(0.8, 1.2)
    local distance0 = actor:GetDist(TARGET_ENE_0) + 2
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetSp(TARGET_SELF)
    local distance1 = actor:GetDist(TARGET_ENE_0)
    local is_walking = -1
    if actor:GetRandam_Int(1, 100) <= 100 then
        is_walking = 1
    end
    local action = -1
    if distance1 < 6 then
        action = NPC_ATK_L1Hold
    end
    if actor:IsBothHandMode(TARGET_SELF) and distance1 > 2.5 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, random, TARGET_ENE_0, distance0, TARGET_ENE_0, is_walking, action)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Heavy_Knight_Act42(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 3020)
    actor:ChangeEquipItem(0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Heavy_Knight_Act43(arg0, goals, _)
    arg0:ChangeEquipItem(1)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Heavy_Knight_Act44(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Heavy_Knight_Act45(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Heavy_Knight_Act46(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture00, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Heavy_Knight_Act47(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture03, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Heavy_Knight_ActAfter_AdjustSpace(_, _, _)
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
    if actor:IsInterupt(INTERUPT_GuardBreak) and distance < 1.5 then
        goals:ClearSubGoal()
        local f28_local1 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 1, TARGET_ENE_0, -1, TARGET_SELF, false, 0)
        f28_local1:SetLifeEndSuccess(true)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, -1)
        return true
    elseif actor:IsInterupt(INTERUPT_FindAttack) and distance < 1.8 and f28_local0 >= 0 then
        goals:ClearSubGoal()
        actor:Replaning()
        return true
    elseif actor:IsInterupt(INTERUPT_TargetOutOfRange) and actor:IsTargetOutOfRangeInterruptSlot(0) then
        if distance < 3 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_L2Hold_R1, TARGET_ENE_0, 999, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_L2Hold_R1, TARGET_ENE_0, 999, 0, 0)
            return true
        else
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_L2Hold_R2, TARGET_ENE_0, 999, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_L2Hold_R2, TARGET_ENE_0, 999, 0, 0)
            return true
        end
    elseif actor:IsInterupt(INTERUPT_Shoot) and actor:GetNpcThinkParamID() ~= 21420 then
        goals:ClearSubGoal()
        if random <= 70 then
            NPC_Heavy_Knight_Act01(actor, goals, paramTbl)
        elseif random <= 100 then
            NPC_Heavy_Knight_Act02(actor, goals, paramTbl)
        end
        return true
    else
        return false
    end
end
