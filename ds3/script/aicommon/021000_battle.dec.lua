RegisterTableGoal(GOAL_NPC_YUPASAMA, "GOAL_NPC_YUPASAMA")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_NPC_YUPASAMA, true)

Goal.Initialize = function (_, _, _, _)
end

function NPC_Yupa_HasPoisn(actor)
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
    if actor:GetNpcThinkParamID() == 21005 then
        if not actor:IsInsideTargetRegion(TARGET_SELF, 5002807) then
            actor:SetStringIndexedNumber("NPC_PointFrontWall", 5002805)
            goals:AddSubGoal(GOAL_NPC_WhiteGhost_Battle, 2)
        elseif f3_local0 then
        else
            actor:SetStringIndexedNumber("NPC_PointFrontWall", 5002805)
            goals:AddSubGoal(GOAL_NPC_WhiteGhost_Battle, 2)
        end
        f3_local1 = 999
    end
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_Rolling", 4.4)
    actor:SetStringIndexedNumber("Dist_BackStep", 2.6)
    actor:SetStringIndexedNumber("AddDistWalk", 0)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local probabilities = {}
    local acts = {}
    local f3_local2 = {}
    Common_Clear_Param(probabilities, acts, f3_local2)
    actor:GetRandam_Int(1, 100)
    local distance0 = actor:GetDist(TARGET_ENE_0)
    local f3_local3 = actor:GetSp(TARGET_SELF)
    local distance1 = actor:GetDist(TARGET_LOCALPLAYER)
    local f3_local4 = actor:IsSearchTarget(TARGET_ENE_0)
    actor:GetHpRate(TARGET_ENE_0)
    if actor:GetHpRate(TARGET_SELF) <= 0.65 and not actor:HasSpecialEffectId(TARGET_SELF, 5110) then
        if distance0 >= 5 then
            probabilities[42] = 1000
        else
            probabilities[1] = 1
            probabilities[2] = 0
            probabilities[21] = 100
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 400
            probabilities[41] = 400
            probabilities[42] = 100
        end
    elseif f3_local3 < 40 then
        if distance0 >= 5 then
            probabilities[1] = 1
            probabilities[2] = 0
            probabilities[40] = 200
            probabilities[41] = 800
        else
            probabilities[1] = 1
            probabilities[2] = 1
            probabilities[24] = 300
            probabilities[40] = 0
            probabilities[41] = 700
        end
    elseif actor:GetNpcThinkParamID() == 21005 and NPC_Yupa_HasPoisn(actor) then
        if distance0 >= 7 then
            probabilities[25] = 1000
        else
            probabilities[1] = 50
            probabilities[21] = 0
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 400
            probabilities[40] = 0
            probabilities[41] = 300
            probabilities[25] = 200
        end
    elseif actor:GetNpcThinkParamID() == 21005 and actor:HasSpecialEffectId(TARGET_ENE_0, 15207) then
        probabilities[9] = 1000
    elseif f3_local1 <= distance1 or f3_local4 == false or actor:HasSpecialEffectId(TARGET_SELF, 5034) then
        probabilities[9] = 1000
    elseif distance0 >= 5 then
        probabilities[1] = 400
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 200
        probabilities[5] = 0
        probabilities[6] = 0
        probabilities[7] = 400
        probabilities[8] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 0
        probabilities[40] = 0
        probabilities[41] = 0
    elseif distance0 >= 2 then
        probabilities[1] = 100
        probabilities[2] = 100
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 100
        probabilities[6] = 100
        probabilities[20] = 0
        probabilities[21] = 200
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 0
        probabilities[40] = 0
        probabilities[41] = 200
    else
        probabilities[1] = 200
        probabilities[2] = 200
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 100
        probabilities[6] = 100
        probabilities[20] = 0
        probabilities[21] = 200
        probabilities[22] = 200
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 0
        probabilities[40] = 0
        probabilities[41] = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 5111) then
        probabilities[25] = 0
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
    if actor:IsFinishTimer(1) == false then
        probabilities[5] = 0
        probabilities[6] = 0
    end
    if f3_local3 < 20 then
        probabilities[7] = 0
        probabilities[8] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
    end
    if f3_local3 <= 50 then
        probabilities[5] = 0
        probabilities[6] = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 103504000) then
        probabilities[8] = 0
    end
    probabilities[8] = 0
    acts[1] = REGIST_FUNC(actor, goals, NPC_Yupa_Act01)
    acts[2] = REGIST_FUNC(actor, goals, NPC_Yupa_Act02)
    acts[3] = REGIST_FUNC(actor, goals, NPC_Yupa_Act03)
    acts[4] = REGIST_FUNC(actor, goals, NPC_Yupa_Act04)
    acts[5] = REGIST_FUNC(actor, goals, NPC_Yupa_Act05)
    acts[6] = REGIST_FUNC(actor, goals, NPC_Yupa_Act06)
    acts[7] = REGIST_FUNC(actor, goals, NPC_Yupa_Act07)
    acts[8] = REGIST_FUNC(actor, goals, NPC_Yupa_Act08)
    acts[9] = REGIST_FUNC(actor, goals, NPC_Yupa_Act09)
    acts[20] = REGIST_FUNC(actor, goals, NPC_Yupa_Act20)
    acts[21] = REGIST_FUNC(actor, goals, NPC_Yupa_Act21)
    acts[22] = REGIST_FUNC(actor, goals, NPC_Yupa_Act22)
    acts[23] = REGIST_FUNC(actor, goals, NPC_Yupa_Act23)
    acts[24] = REGIST_FUNC(actor, goals, NPC_Yupa_Act24)
    acts[25] = REGIST_FUNC(actor, goals, NPC_Yupa_Act25)
    acts[40] = REGIST_FUNC(actor, goals, NPC_Yupa_Act40)
    acts[41] = REGIST_FUNC(actor, goals, NPC_Yupa_Act41)
    acts[42] = REGIST_FUNC(actor, goals, NPC_Yupa_Act42)
    acts[43] = REGIST_FUNC(actor, goals, NPC_Yupa_Act43)
    acts[44] = REGIST_FUNC(actor, goals, NPC_Yupa_Act44)
    acts[45] = REGIST_FUNC(actor, goals, NPC_Yupa_Act45)
    acts[46] = REGIST_FUNC(actor, goals, NPC_Yupa_Act46)
    acts[47] = REGIST_FUNC(actor, goals, NPC_Yupa_Act47)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, NPC_Yupa_ActAfter_AdjustSpace), f3_local2)
end

function NPC_Yupa_Act01(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f4_local0 = actor:GetSp(TARGET_SELF)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if not actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    local success_distance = nil
    if distance >= 1 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            local f4_local1 = 67
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f4_local1 = f4_local1 + 33
            end
            if random0 <= f4_local1 then
                success_distance = 1.8
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        elseif actor:IsBothHandMode(TARGET_SELF) then
            local f4_local1 = 25
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f4_local1 = f4_local1 - 25
            end
            if random0 <= f4_local1 then
                success_distance = 1.6
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        end
    end
    local f4_local1 = success_distance
    local f4_local2 = success_distance + 2
    local f4_local3 = success_distance + 8
    local f4_local4 = 50
    local f4_local5 = 1.8
    local f4_local6 = 2
    if f4_local0 < 50 then
        local f4_local7 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f4_local1, f4_local2, f4_local3, f4_local4, f4_local7, f4_local5, f4_local6)
    if random1 <= 50 and f4_local7 > 0 and success_distance <= distance then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        end
    end
    if f4_local0 >= 61 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    elseif f4_local0 >= 31 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yupa_Act02(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f5_local0 = actor:GetSp(TARGET_SELF)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if not actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    local success_distance = nil
    if distance >= 1 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            local f5_local1 = 67
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f5_local1 = f5_local1 + 33
            end
            if random0 <= f5_local1 then
                success_distance = 1.9
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        elseif actor:IsBothHandMode(TARGET_SELF) then
            local f5_local1 = 25
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f5_local1 = f5_local1 - 25
            end
            if random0 <= f5_local1 then
                success_distance = 2
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        end
    end
    local f5_local1 = success_distance
    local f5_local2 = success_distance + 2
    local f5_local3 = success_distance + 8
    local f5_local4 = 50
    local f5_local5 = 1.8
    local f5_local6 = 2
    if f5_local0 < 50 then
        local f5_local7 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f5_local1, f5_local2, f5_local3, f5_local4, f5_local7, f5_local5, f5_local6)
    if random1 <= 50 and f5_local7 > 0 and success_distance <= distance then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        end
    end
    if f5_local0 >= 60 and random0 > 67 then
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
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, success_distance, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yupa_Act03(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f6_local0 = actor:GetSp(TARGET_SELF)
    local f6_local1 = 2
    if actor:IsBothHandMode(TARGET_SELF) then
        f6_local1 = 2
    end
    if not actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    local f6_local2 = f6_local1
    local f6_local3 = f6_local1 + 2
    local f6_local4 = f6_local1 + 4
    local f6_local5 = 50
    local f6_local6 = 1.8
    local f6_local7 = 2
    if f6_local0 < 50 then
        local f6_local8 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f6_local2, f6_local3, f6_local4, f6_local5, f6_local8, f6_local6, f6_local7)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Up_R1, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yupa_Act04(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f7_local0 = actor:GetSp(TARGET_SELF)
    local f7_local1 = 3.5
    if actor:IsBothHandMode(TARGET_SELF) then
        f7_local1 = 3.5
    end
    if not actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    local f7_local2 = f7_local1
    local f7_local3 = f7_local1 + 2
    local f7_local4 = f7_local1 + 4
    local f7_local5 = 50
    local f7_local6 = 1.8
    local f7_local7 = 2
    if f7_local0 < 50 then
        local f7_local8 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f7_local2, f7_local3, f7_local4, f7_local5, f7_local8, f7_local6, f7_local7)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Up_R2, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yupa_Act05(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    actor:GetSp(TARGET_SELF)
    local f8_local0 = 2.7
    if not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local distance = f8_local0
    actor:SetTimer(1, 10)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_ENE_0, distance, TARGET_SELF, false, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L2Hold, TARGET_ENE_0, 999, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L2Hold_R1, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yupa_Act06(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    actor:GetSp(TARGET_SELF)
    local f9_local0 = 3.4
    if not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local distance = f9_local0
    actor:SetTimer(1, 10)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_ENE_0, distance, TARGET_SELF, false, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L2Hold, TARGET_ENE_0, 999, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L2Hold_R2, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yupa_Act07(actor, goals, _)
    actor:ChangeEquipMagic(0)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f10_local0 = actor:GetSp(TARGET_SELF)
    local f10_local1 = 10
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    if actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    local f10_local2 = f10_local1
    local f10_local3 = f10_local1
    local f10_local4 = f10_local1 + 6
    local f10_local5 = 0
    local f10_local6 = 1.8
    local f10_local7 = 2
    if f10_local0 < 30 then
        local f10_local8 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f10_local2, f10_local3, f10_local4, f10_local5, f10_local8, f10_local6, f10_local7)
    local f10_local9 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
    f10_local9:SetLifeEndSuccess(true)
    goals:AddSubGoal(GOAL_COMMON_Wait, 1.2, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yupa_Act08(actor, goals, _)
    actor:ChangeEquipMagic(1)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    actor:GetSp(TARGET_SELF)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    if actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    local f11_local0 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
    f11_local0:SetLifeEndSuccess(true)
    goals:AddSubGoal(GOAL_COMMON_Wait, 1.2, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yupa_Act09(arg0, goals, _)
    if not not arg0:HasSpecialEffectId(TARGET_SELF, 5034) or isFindTarget == false then
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_LOCALPLAYER, 4, TARGET_SELF, false, -1)
    else
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_LOCALPLAYER, 8, TARGET_SELF, false, -1)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yupa_Act20(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f13_local0 = actor:GetSp(TARGET_SELF)
    local f13_local1 = 2.6
    if actor:IsBothHandMode(TARGET_SELF) then
        f13_local1 = 2.6
    end
    local f13_local2 = f13_local1
    if f13_local0 < 50 then
        local f13_local3 = -1
    end
    if random <= 50 then
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f13_local2, TARGET_SELF, f13_local3)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f13_local2, TARGET_SELF, f13_local3)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yupa_Act21(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f14_local0 = actor:GetSp(TARGET_SELF)
    if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_BackStep")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    if random <= 80 and f14_local0 > 0 then
        local f14_local1 = 2.6
        local f14_local2 = 1
        local f14_local3 = 50
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f14_local1 = 2.6
            f14_local2 = 0.2
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f14_local1, f14_local2, f14_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yupa_Act22(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f15_local0 = actor:GetSp(TARGET_SELF)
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
    if random1 <= 80 and f15_local0 > 0 then
        local f15_local1 = 5.4
        local f15_local2 = 6
        local f15_local3 = 50
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f15_local1 = 5.6
            f15_local2 = 5.6
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f15_local1, f15_local2, f15_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yupa_Act23(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f16_local0 = actor:GetSp(TARGET_SELF)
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
    if random1 <= 80 and f16_local0 > 0 then
        local f16_local1 = 5.4 - 2
        local f16_local2 = 6 - 2
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f16_local1 = 5.6 - 2
            f16_local2 = 5.6 - 2
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f16_local1, f16_local2, R1Fate)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yupa_Act24(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f17_local0 = actor:GetSp(TARGET_SELF)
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
    if random1 <= 80 and f17_local0 > 0 then
        local f17_local1 = 5.4 - 4
        local f17_local2 = 6 - 4
        local f17_local3 = 50
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f17_local1 = 5.6 - 4
            f17_local2 = 5.6 - 4
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f17_local1, f17_local2, f17_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yupa_Act25(arg0, goals, _)
    arg0:ChangeEquipItem(2)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yupa_Act40(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    actor:GetSp(TARGET_SELF)
    if not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.2, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, false, NPC_ATK_L1Hold)
    else
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.2, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, false, NPC_ATK_L1Hold)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yupa_Act41(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    actor:GetSp(TARGET_SELF)
    if not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 1.8, TARGET_ENE_0, 4, TARGET_ENE_0, true, NPC_ATK_L1Hold)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yupa_Act42(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 3020)
    actor:ChangeEquipItem(0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yupa_Act43(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yupa_Act44(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yupa_Act45(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yupa_Act46(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture00, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yupa_Act47(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture03, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yupa_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    local f30_local0 = actor:GetSp(TARGET_SELF)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_FindAttack) then
        if distance < 1.8 and f30_local0 >= 20 and random <= 20 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 2, NPC_ATK_L2, TARGET_ENE_0, 999, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 2, NPC_ATK_L2Hold_R1, TARGET_ENE_0, 999, 0, 0)
            return true
        elseif distance < 1.8 and f30_local0 >= 20 and random <= 60 then
            goals:ClearSubGoal()
            if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
                goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.2, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, false, NPC_ATK_L1Hold)
            else
                goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.2, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, false, NPC_ATK_L1Hold)
            end
            return true
        elseif random <= 20 and f30_local0 >= 20 then
            goals:ClearSubGoal()
            NPC_Yupa_Act21(actor, goals, paramTbl)
            return true
        elseif random <= 60 and f30_local0 >= 60 then
            goals:ClearSubGoal()
            NPC_Yupa_Act06(actor, goals, paramTbl)
        end
    end
    if actor:IsInterupt(INTERUPT_Shoot) and actor:GetNpcThinkParamID() ~= 21005 and random <= 33 and f30_local0 >= 20 and actor:GetEventRequest(3) ~= 50 then
        goals:ClearSubGoal()
        NPC_Yupa_Act23(actor, goals)
        return true
    elseif actor:IsInterupt(INTERUPT_SuccessParry) then
        goals:ClearSubGoal()
        local f30_local1 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 1, TARGET_ENE_0, -1, TARGET_SELF, false, 0)
        f30_local1:SetLifeEndSuccess(true)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, -1)
        return true
    else
        return false
    end
end
