g_TeamAiTable = {}
TeamAi = nil
State = nil

function RegisterTeamAi(arg0, _)
    TeamAi = {}
    g_TeamAiTable[arg0] = TeamAi
end

function RegisterTeamState(arg0, _)
    State = {}
    TeamAi[arg0] = State
end

function CheckTeamAiExist(arg0)
    return g_TeamAiTable[arg0] ~= nil
end

function ActivateTeamAi(arg0, arg1)
    local f4_local0 = _GetTeamAiExecState(arg0, arg1)
    if f4_local0 ~= nil then
        local f4_local1 = f4_local0.Activate
        if f4_local1 ~= nil then
            f4_local1(f4_local0, arg0)
        end
    end
end

function UpdateTeamAi(arg0, arg1)
    local f5_local0 = _GetTeamAiExecState(arg0, arg1)
    if f5_local0 ~= nil then
        local f5_local1 = f5_local0.Update
        if f5_local1 ~= nil then
            f5_local1(f5_local0, arg0)
        end
    end
end

function TerminateTeamAi(arg0, arg1)
    local f6_local0 = _GetTeamAiExecState(arg0, arg1)
    if f6_local0 ~= nil then
        local f6_local1 = f6_local0.Terminate
        if f6_local1 ~= nil then
            f6_local1(f6_local0, arg0)
        end
    end
end

function _GetTeamAiExecState(arg0, arg1)
    local f7_local0 = g_TeamAiTable[arg0:GetTeamAiId()]
    if f7_local0 ~= nil then
        return f7_local0[arg1]
    else
        return nil
    end
end
