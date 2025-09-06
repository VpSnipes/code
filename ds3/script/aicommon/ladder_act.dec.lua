REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_LadderAct, true)

function _GetId(arg0, arg1)
    local f1_local0 = false
    if not not arg1:IsNpcPlayer() or arg1:IsLocalPlayer() then
        f1_local0 = true
    end
    local f1_local1 = arg0
    if f1_local0 == true then
        if arg0 == 7210 then
            f1_local1 = NPC_ATK_LadderUp
        elseif arg0 == 7220 then
            f1_local1 = NPC_ATK_LadderDown
        end
    end
    return f1_local1
end

local f0_local0 = -1
local f0_local1 = 8
local f0_local2 = 9
local f0_local3 = 23
local f0_local4 = 7210
local f0_local5 = 7220

function LadderAct_Activate(arg0, arg1)
    arg1:GetParam(0)
    arg1:GetParam(1)
    arg1:GetParam(2)
    local f2_local0 = arg0:GetLadderActState(TARGET_SELF)
    local f2_local1 = arg0:CalcGetNearestLadderActDmyIdByLadderObj()
    local f2_local2 = nil
    if f2_local1 == 191 then
        f2_local2 = _GetId(7210, arg0)
    else
        f2_local2 = _GetId(7220, arg0)
    end
    if f2_local0 == f0_local0 then
        if arg0:IsChrAroundLadderEdge(2, f2_local1) == false then
            arg0:SetPosAngBy1stNearObjDmyId(f2_local1)
            arg0:SetAttackRequest(f2_local2)
        elseif f2_local1 == 192 then
        elseif f2_local1 == 191 then
            return GOAL_RESULT_Failed
        end
    end
    arg0:OnStartLadderGoal()
end

function LadderAct_Update(actor, arg1)
    arg1:GetParam(0)
    local f3_local0 = arg1:GetParam(1)
    if actor:LastPathFindingIsFailed() == false and actor:HasPathResult() == false then
        actor:FollowPath(f3_local0, AI_DIR_TYPE_CENTER, 1.5, true, 0)
    end
    actor:OnUpdateLadderGoal()
    local f3_local1 = actor:GetLadderDirMove(TARGET_ENE_0)
    actor:DoEzAction(0, -1)
    local f3_local2 = actor:GetLadderActState(TARGET_SELF)
    local f3_local3 = false
    if f3_local2 == f0_local1 or f3_local2 == f0_local2 then
        f3_local3 = true
    elseif not not actor:IsFinishAttack() or actor:IsEnableComboAttack() then
        f3_local3 = true
    end
    if f3_local3 then
        if f3_local2 == f0_local0 then
            return GOAL_RESULT_Success
        elseif f3_local1 == 0 then
        elseif f3_local1 == 1 then
            actor:SetAttackRequest(_GetId(f0_local4, actor))
        elseif f3_local1 == -1 then
            actor:SetAttackRequest(_GetId(f0_local5, actor))
        end
    end
    arg1:AddLifeParentSubGoal(0.3)
    local f3_local4 = actor:GetLadderActState(TARGET_SELF)
    if actor:CanLadderGoalEnd() then
        return GOAL_RESULT_Success
    elseif f3_local4 == f0_local3 then
        return GOAL_RESULT_Failed
    else
        return GOAL_RESULT_Continue
    end
end

function LadderAct_Terminate(arg0, _)
    arg0:OnEndLadderGoal()
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_LadderAct, true)

function LadderAct_Interupt(arg0, _)
    if arg0:IsInterupt(INTERUPT_Damaged) then
        return false
    else
        return false
    end
end
