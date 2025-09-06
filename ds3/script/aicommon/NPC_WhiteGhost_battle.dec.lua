RegisterTableGoal(GOAL_NPC_WhiteGhost_Battle, "GOAL_NPC_WhiteGhost_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_NPC_WhiteGhost_Battle, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    local probabilities = {}
    local acts = {}
    local f2_local0 = {}
    Common_Clear_Param(probabilities, acts, f2_local0)
    actor:GetRandam_Int(1, 100)
    actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    local f2_local1 = actor:IsSearchTarget(TARGET_ENE_0)
    local f2_local2 = actor:GetEventRequest()
    actor:GetEventRequest(3)
    local distance0 = actor:GetDist(TARGET_ENE_0)
    local distance1 = actor:GetDist(TARGET_LOCALPLAYER)
    actor:GetHpRate(TARGET_SELF)
    if actor:GetNpcThinkParamID() == 25121 then
        actor:SetEventMoveTarget(3202931)
        homeDist = actor:GetDist(POINT_EVENT)
        if f2_local1 == false or distance0 >= 30 then
            if not not actor:IsInsideTargetRegion(TARGET_SELF, 3202922) or actor:IsInsideTargetRegion(TARGET_SELF, 3202923) then
                actor:SetStringIndexedNumber("NPC_PointFrontWall", 3202920)
                probabilities[6] = 100
            elseif distance1 >= 12 then
                probabilities[1] = 100
            else
                actor:SetStringIndexedNumber("NPC_PointFrontWall", 3202930)
                probabilities[6] = 100
            end
        else
            probabilities[4] = 100
        end
    elseif f2_local2 == 10 then
        if distance1 <= 5 then
            probabilities[2] = 100
        else
            probabilities[3] = 100
        end
    elseif distance1 >= 15 then
        if f2_local1 == false then
            probabilities[1] = 100
        elseif distance0 >= 10 then
            probabilities[1] = 100
        else
            probabilities[1] = 100
        end
    elseif distance1 >= 5 then
        if f2_local1 == false then
            probabilities[1] = 100
        elseif distance0 >= 15 then
            probabilities[1] = 100
        else
            probabilities[4] = 100
        end
    elseif distance1 >= 2 then
        if f2_local1 == false then
            probabilities[5] = 100
        elseif distance0 >= 15 then
            probabilities[5] = 100
        else
            probabilities[4] = 100
        end
    elseif f2_local1 == false then
        probabilities[2] = 100
    elseif distance0 >= 15 then
        probabilities[2] = 100
    else
        probabilities[4] = 100
    end
    acts[1] = REGIST_FUNC(actor, goals, GOAL_NPC_WhiteGhost_Battle_Act01)
    acts[2] = REGIST_FUNC(actor, goals, GOAL_NPC_WhiteGhost_Battle_Act02)
    acts[3] = REGIST_FUNC(actor, goals, GOAL_NPC_WhiteGhost_Battle_Act03)
    acts[4] = REGIST_FUNC(actor, goals, GOAL_NPC_WhiteGhost_Battle_Act04)
    acts[5] = REGIST_FUNC(actor, goals, GOAL_NPC_WhiteGhost_Battle_Act05)
    acts[6] = REGIST_FUNC(actor, goals, GOAL_NPC_WhiteGhost_Battle_Act06)
    acts[7] = REGIST_FUNC(actor, goals, GOAL_NPC_WhiteGhost_Battle_Act07)
    acts[8] = REGIST_FUNC(actor, goals, GOAL_NPC_WhiteGhost_Battle_Act08)
    acts[9] = REGIST_FUNC(actor, goals, GOAL_NPC_WhiteGhost_Battle_Act09)
    acts[10] = REGIST_FUNC(actor, goals, GOAL_NPC_WhiteGhost_Battle_Act10)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, WhiteGhost_ActAfter_AdjustSpace), f2_local0)
end

function GOAL_NPC_WhiteGhost_Battle_Act01(arg0, goals, _)
    if arg0:GetDist(TARGET_LOCALPLAYER) <= 4 then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_LOCALPLAYER, 2, TARGET_SELF, true, -1)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.1, 141, TARGET_LOCALPLAYER, -1, 0, 0)
    else
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_LOCALPLAYER, 2, TARGET_SELF, false, -1)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.1, 141, TARGET_LOCALPLAYER, -1, 0, 0)
    end
    return 0
end

function GOAL_NPC_WhiteGhost_Battle_Act02(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 2, TARGET_LOCALPLAYER, 999, TARGET_SELF, true, -1)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.1, 141, TARGET_SELF, -1, 0, 0)
    return 0
end

function GOAL_NPC_WhiteGhost_Battle_Act03(arg0, goals, _)
    arg0:SetEventMoveTarget(arg0:GetStringIndexedNumber("NPC_PointFrontWall"))
    if POINT_EVENT <= 0.3 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.3, 141, TARGET_SELF, -1, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, POINT_EVENT, 0.3, TARGET_SELF, false, -1)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.1, 141, TARGET_SELF, -1, 0, 0)
    end
    return 0
end

function GOAL_NPC_WhiteGhost_Battle_Act04(_, _, _)
    return 0
end

function GOAL_NPC_WhiteGhost_Battle_Act05(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.3, 141, TARGET_SELF, -1, 0, 0)
    return 0
end

function GOAL_NPC_WhiteGhost_Battle_Act06(arg0, goals, _)
    arg0:SetEventMoveTarget(arg0:GetStringIndexedNumber("NPC_PointFrontWall"))
    if POINT_EVENT <= 0.3 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.3, 141, TARGET_SELF, -1, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, POINT_EVENT, 0.3, TARGET_SELF, false, -1)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.1, 141, TARGET_SELF, -1, 0, 0)
    end
    return 0
end

function GOAL_NPC_WhiteGhost_Battle_Act07(_, _, _)
    return 0
end

function GOAL_NPC_WhiteGhost_Battle_Act08(_, _, _)
    return 0
end

function GOAL_NPC_WhiteGhost_Battle_Act09(_, _, _)
    return 0
end

function GOAL_NPC_WhiteGhost_Battle_Act10(_, _, _)
    return 0
end

function WhiteGhost_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, _, _)
    return false
end
