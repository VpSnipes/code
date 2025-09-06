function COMMON_EasySetup3(arg0)
    COMMON_EzSetup(arg0)
end

function COMMON_EzSetup(arg0)
    if arg0:GetTimer(15) <= 0 then
        arg0:SetNumber(15, 0)
    end
    _COMMON_SetBattleActLogic(arg0)
    if arg0:IsLadderAct(TARGET_SELF) and not arg0:HasGoal(GOAL_COMMON_LadderAct) then
        local f2_local0 = arg0:GetTopGoal()
        if f2_local0 ~= nil then
            f2_local0:AddSubGoal_Front(GOAL_COMMON_LadderAct, -1, 3000, TARGET_SELF, arg0:GetLadderDirMove(TARGET_SELF))
        else
            arg0:AddTopGoal(GOAL_COMMON_LadderAct, -1, 3000, TARGET_SELF, arg0:GetLadderDirMove(TARGET_SELF))
        end
    end
end

function _COMMON_SetBattleActLogic(actor)
    local f3_local0 = actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__maxBackhomeDist)
    local f3_local1 = actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__backhomeDist)
    local f3_local2 = actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__backhomeBattleDist)
    local f3_local3 = actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__nonBattleActLife)
    local f3_local4 = actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__callHelp_ForgetTimeByArrival)
    local f3_local5 = actor:IsSearchTarget(TARGET_ENE_0)
    local f3_local6 = actor:GetMovePointEffectRange()
    local distance = actor:GetDist(TARGET_ENE_0)
    if actor:TeamHelp_IsValidReply() then
        actor:AddTopGoal(GOAL_COMMON_TeamReplyHelp, f3_local4)
        return true
    elseif actor:IsForceBattleGoal() then
        actor:ClearForceBattleGoal()
        actor:ReqPlatoonState(PLATOON_STATE_Battle)
        _COMMON_AddBattleGoal(actor)
        return false
    elseif f3_local5 == true then
        if actor:HasSpecialEffectId(TARGET_SELF, 12043) and not actor:HasSpecialEffectId(TARGET_ENE_0, 4300) and not actor:HasSpecialEffectId(TARGET_ENE_0, 4310) and actor:GetHpRate(TARGET_SELF) >= 0.75 then
            _COMMON_AddNonBattleGoal(actor, 1, -1, false)
            return true
        elseif f3_local0 < f3_local6 then
            _COMMON_AddNonBattleGoal(actor, f3_local3, -1, false)
            return true
        elseif f3_local1 < f3_local6 then
            if distance < f3_local2 then
                actor:ReqPlatoonState(PLATOON_STATE_Battle)
                _COMMON_AddBattleGoal(actor)
                return true
            else
                _COMMON_AddNonBattleGoal(actor, f3_local3, f3_local2, false)
                return true
            end
        else
            _COMMON_AddBattleGoal(actor)
            return true
        end
    else
        _COMMON_AddNonBattleGoal(actor, f3_local3, -1, true)
        return true
    end
end

function _COMMON_AddBattleGoal(arg0)
    local f4_local0 = arg0:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__battleGoalID)
    arg0:GetPrevTargetState()
    local f4_local1 = arg0:GetCurrTargetType()
    if arg0:IsBattleState() then
        arg0:ReqPlatoonState(PLATOON_STATE_Battle)
        arg0:AddTopGoal(f4_local0, -1)
    elseif arg0:IsFindState() then
        arg0:ReqPlatoonState(PLATOON_STATE_Find)
        _COMMON_AddCautionAndFindGoal(arg0, 2)
    elseif arg0:IsCautionState() then
        if f4_local1 == AI_TARGET_TYPE__MEMORY_ENEMY then
            _COMMON_AddCautionAndFindGoal(arg0, 0)
        else
            arg0:ReqPlatoonState(PLATOON_STATE_Caution)
            _COMMON_AddCautionAndFindGoal(arg0, 1)
        end
    else
        _COMMON_AddNonBattleGoal(arg0, -1, -1, true)
    end
end

function _COMMON_AddChangeStateActionGoal(actor, arg1)
    local f5_local0 = actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__changeStateAction_ToNormal)
    local f5_local1 = 1
    local f5_local2 = 2
    local f5_local3 = 1810
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f5_local4 = nil
    local f5_local5 = nil
    if arg1 == 0 then
        f5_local4 = f5_local0
        f5_local5 = POINT_INITIAL
    else
        f5_local4 = 0
        f5_local5 = TARGET_ENE_0
    end
    if f5_local4 == f5_local1 then
        if distance >= 10 or distance == -1 then
            actor:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, f5_local3, f5_local5, DIST_NONE, 0, -1)
        else
            actor:AddTopGoal(GOAL_COMMON_Stay, 1, 0, f5_local5)
        end
    elseif f5_local4 == f5_local2 then
        if distance >= 10 or distance == -1 then
            actor:AddTopGoal(GOAL_COMMON_Turn, 3, f5_local5)
            actor:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, f5_local3, f5_local5, DIST_NONE, 0, -1)
        else
            actor:AddTopGoal(GOAL_COMMON_Stay, 1, 0, f5_local5)
        end
    end
end

function _COMMON_AddCautionAndFindGoal(actor, arg1)
    local f6_local0 = actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__goalAction_ToCaution)
    local f6_local1 = actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__goalAction_ToCautionImportant)
    local f6_local2 = actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__goalAction_ToFind)
    local f6_local3 = actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__goalAction_ToDisappear)
    local f6_local4 = 1
    local f6_local5 = 2
    local f6_local6 = 3
    local f6_local7 = 4
    local f6_local8 = 5
    local f6_local9 = 0
    local f6_local10 = -1
    local distance = actor:GetDist(TARGET_ENE_0)
    local f6_local11 = 1
    local f6_local12 = actor:GetLatestSoundTargetRank()
    if arg1 == 0 then
        f6_local9 = f6_local3
    elseif arg1 == 1 and f6_local12 == AI_SOUND_RANK__IMPORTANT then
        f6_local9 = f6_local1
    elseif arg1 == 1 then
        f6_local9 = f6_local0
    elseif arg1 == 2 then
        f6_local9 = f6_local2
    end
    if f6_local9 == f6_local4 then
        actor:AddTopGoal(GOAL_COMMON_Stay, 1, 0, TARGET_ENE_0)
    elseif f6_local9 == f6_local5 then
        if f6_local11 + 0.5 < distance then
            actor:AddTopGoal(GOAL_COMMON_MoveToSomewhere, f6_local10, TARGET_ENE_0, AI_DIR_TYPE_CENTER, f6_local11, TARGET_SELF, true)
        else
            actor:AddTopGoal(GOAL_COMMON_Stay, 1, 0, TARGET_ENE_0)
        end
    elseif f6_local9 == f6_local6 then
        if f6_local11 + 0.5 < distance then
            actor:AddTopGoal(GOAL_COMMON_MoveToSomewhere, f6_local10, TARGET_ENE_0, AI_DIR_TYPE_CENTER, f6_local11, TARGET_SELF, false)
        else
            actor:AddTopGoal(GOAL_COMMON_Stay, 1, 0, TARGET_ENE_0)
        end
    elseif f6_local9 == f6_local7 then
        actor:AddTopGoal(GOAL_COMMON_Stay, 1, 0, TARGET_ENE_0)
    elseif f6_local9 == f6_local8 then
        if f6_local11 <= distance then
            actor:AddTopGoal(GOAL_COMMON_Stay, 1, 0, TARGET_ENE_0)
        elseif f6_local11 / 2 <= distance then
            actor:AddTopGoal(GOAL_COMMON_LeaveTarget, f6_local10, TARGET_ENE_0, f6_local11, TARGET_ENE_0, true, -1)
        else
            actor:AddTopGoal(GOAL_COMMON_LeaveTarget, f6_local10, TARGET_ENE_0, f6_local11, TARGET_SELF, false, -1)
        end
    else
        _COMMON_AddNonBattleGoal(actor, 1, -1, false)
    end
end

function _COMMON_AddNonBattleGoal(arg0, arg1, arg2, arg3)
    arg0:TeamHelp_ValidateCall()
    arg0:TeamHelp_ValidateReply()
    if arg0:IsChangeState() and not arg0:IsBattleState() and not arg0:IsFindState() and not arg0:IsCautionState() then
        _COMMON_AddChangeStateActionGoal(arg0, 0)
    end
    arg0:AddTopGoal(GOAL_COMMON_NonBattleAct, arg1, arg2, arg3, false, POINT_INIT_POSE, 0, 0)
end

function COMMON_Interrupt(arg0, goals)
    local f8_local0 = false
    if arg0:IsInterupt(INTERUPT_MovedEnd_OnFailedPath) then
        arg0:DecideWalkAroundPos()
        local f8_local1 = arg0:GetActTypeOnFailedPathEnd()
        if f8_local1 == 0 then
            f8_local0 = true
        elseif f8_local1 == 1 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_Wait_On_FailedPath, -1, 1)
            f8_local0 = true
        elseif f8_local1 == 2 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_Wait_On_FailedPath, 2, 1)
            f8_local0 = true
        elseif f8_local1 == 3 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_WalkAround_On_FailedPath, -1, 1)
            f8_local0 = true
        elseif f8_local1 == 4 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_BackToHome_On_FailedPath, 100, 1, 2)
            f8_local0 = true
        end
    end
    return f8_local0
end
