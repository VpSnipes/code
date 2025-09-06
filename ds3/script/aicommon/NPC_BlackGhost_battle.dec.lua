RegisterTableGoal(GOAL_NPC_BlackGhost_Battle, "GOAL_NPC_BlackGhost_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_NPC_BlackGhost_Battle, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    local probabilities = {}
    local acts = {}
    local f2_local0 = {}
    Common_Clear_Param(probabilities, acts, f2_local0)
    actor:GetRandam_Int(1, 100)
    actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    actor:GetEventRequest()
    actor:GetHpRate(TARGET_SELF)
    if actor:GetDist(TARGET_LOCALPLAYER) >= 15 then
        probabilities[1] = 100
    else
        probabilities[4] = 100
    end
    acts[1] = REGIST_FUNC(actor, goals, GOAL_NPC_BlackGhost_Battle_Act01)
    acts[2] = REGIST_FUNC(actor, goals, GOAL_NPC_BlackGhost_Battle_Act02)
    acts[3] = REGIST_FUNC(actor, goals, GOAL_NPC_BlackGhost_Battle_Act03)
    acts[4] = REGIST_FUNC(actor, goals, GOAL_NPC_BlackGhost_Battle_Act04)
    acts[5] = REGIST_FUNC(actor, goals, GOAL_NPC_BlackGhost_Battle_Act05)
    acts[6] = REGIST_FUNC(actor, goals, GOAL_NPC_BlackGhost_Battle_Act06)
    acts[7] = REGIST_FUNC(actor, goals, GOAL_NPC_BlackGhost_Battle_Act07)
    acts[8] = REGIST_FUNC(actor, goals, GOAL_NPC_BlackGhost_Battle_Act08)
    acts[9] = REGIST_FUNC(actor, goals, GOAL_NPC_BlackGhost_Battle_Act09)
    acts[10] = REGIST_FUNC(actor, goals, GOAL_NPC_BlackGhost_Battle_Act10)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, BlackGhost_ActAfter_AdjustSpace), f2_local0)
end

function GOAL_NPC_BlackGhost_Battle_Act01(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_LOCALPLAYER, 10, TARGET_SELF, false, -1)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.1, 141, TARGET_LOCALPLAYER, -1, 0, 0)
    return 0
end

function GOAL_NPC_BlackGhost_Battle_Act02(_, _, _)
    return 0
end

function GOAL_NPC_BlackGhost_Battle_Act03(_, _, _)
    return 0
end

function GOAL_NPC_BlackGhost_Battle_Act04(_, _, _)
    return 0
end

function GOAL_NPC_BlackGhost_Battle_Act05(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.5, 141, TARGET_SELF, 0, 0, 0)
    return 0
end

function GOAL_NPC_BlackGhost_Battle_Act06(_, _, _)
    return 0
end

function GOAL_NPC_BlackGhost_Battle_Act07(_, _, _)
    return 0
end

function GOAL_NPC_BlackGhost_Battle_Act08(_, _, _)
    return 0
end

function GOAL_NPC_BlackGhost_Battle_Act09(_, _, _)
    return 0
end

function GOAL_NPC_BlackGhost_Battle_Act10(_, _, _)
    return 0
end

function BlackGhost_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, _, _)
    return false
end
