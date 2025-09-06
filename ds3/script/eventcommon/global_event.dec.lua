ClearBossId = -1
ClearBoss = false
isKill_host = false
deathState = 0
isDeathPenaltySkip = 0
DeadtextEffectId = TEXT_TYPE_Dead

function g_Initialize(arg0)
    print("g_Initialize global_event begin")
    arg0:AddBlockClearBonus()
    arg0:CheckPenalty()
    deathState = arg0:GetDeathState()
    isDeathPenaltySkip = 0
    arg0:InitDeathState()
    arg0:OnCharacterDead(99999, LOCAL_PLAYER, "OnEvent_4000", everytime)
    arg0:NotNetMessage_begin()
    arg0:OnCharacterHP(99999, LOCAL_PLAYER, "OnEvent_4000_Hp", 0, once)
    arg0:NotNetMessage_end()
    arg0:LuaCall(4090, INVADE_TYPE_None, "OnDeadEvent_HostDead", everytime)
    arg0:LuaCall(4090, INVADE_TYPE_NormalWhite, "OnDeadEvent_WhiteDead", everytime)
    arg0:LuaCall(4090, INVADE_TYPE_NormalBlack, "OnDeadEvent_NormalBlackDead", everytime)
    arg0:LuaCall(4090, INVADE_TYPE_ForceJoinBlack, "OnDeadEvent_ForceJoinBlackDead", everytime)
    arg0:LuaCall(4090, INVADE_TYPE_DetectBlack, "OnDeadEvent_dummy", everytime)
    arg0:LuaCall(4090, INVADE_TYPE_WhiteRescue, "OnDeadEvent_dummy", everytime)
    arg0:LuaCall(4090, INVADE_TYPE_BlackRescue, "OnDeadEvent_dummy", everytime)
    arg0:LuaCall(4090, INVADE_TYPE_Nito, "OnDeadEvent_InvadeNitoDead", everytime)
    arg0:LuaCall(4090, INVADE_TYPE_ThievesGuild, "OnDeadEvent_ThievesGuildDead", everytime)
    arg0:LuaCall(4090, INVADE_TYPE_OtoutoUmbasa, "OnDeadEvent_OtoutoUmbasaDead", everytime)
    arg0:LuaCall(4090, INVADE_TYPE_Dragonewt, "OnDeadEvent_DragonewtDead", everytime)
    arg0:LuaCall(4090, INVADE_TYPE_InvadeBounty, "OnDeadEvent_InvadeBounty", everytime)
    arg0:LuaCall(4091, 0, "OnNitoInvadeItemLot", everytime)
    arg0:LuaCall(4000, 1, "HostDead", everytime)
    arg0:OnCheckEzStateMessage(4001, LOCAL_PLAYER, "OnEvent_4001", LOCAL_PLAYER)
    arg0:OnActionCheckKey(4002, LOCAL_PLAYER, "OnEvent_4002", 1, 1)
    arg0:OnActionCheckKey(4003, LOCAL_PLAYER, "OnEvent_4003", 2, 1)
    arg0:OnCheckEzStateMessage(4004, LOCAL_PLAYER, "OnEvent_4004", 0)
    arg0:OnCheckEzStateMessage(4005, LOCAL_PLAYER, "OnEvent_4005", 1)
    arg0:LuaCall(4010, 1, "OnEvent_4010_1", everytime)
    arg0:LuaCall(4010, 2, "OnEvent_4010_2", everytime)
    arg0:LuaCall(4010, 11, "OnEvent_4010_11", everytime)
    arg0:LuaCall(4010, 12, "OnEvent_4010_12", everytime)
    arg0:LuaCall(4012, 1, "OnEvent_4012", everytime)
    arg0:LuaCall(4013, 1, "OnEvent_4013", everytime)
    arg0:LuaCall(4014, 1, "OnEvent_4014", everytime)
    arg0:CustomLuaCall(4013, "SynchroAnim_4013", everytime)
    arg0:CustomLuaCall(4014, "SynchroAnim_4014", everytime)
    arg0:LuaCall(4015, 1, "OnEvent_4015", everytime)
    arg0:LuaCall(4016, 1, "OnEvent_4016", everytime)
    arg0:LuaCall(4017, 1, "OnEvent_4017", everytime)
    arg0:LuaCall(4018, 1, "OnEvent_4018", everytime)
    arg0:LuaCall(4019, 1, "OnEvent_4019", everytime)
    arg0:NotNetMessage_begin()
    arg0:OnKeyTime2(4030, "g_second_Initialize", 0.1, 0, 1, once)
    arg0:OnSelfBloodMark(4032, "SelfBloodMark", ATTR_LIVE + ATTR_GREY, everytime)
    arg0:OnSelfHeroBloodMark(4077, "", ATTR_LIVE + ATTR_GREY, everytime)
    arg0:OnSessionJustIn(4034, "OnEvent_4034", everytime)
    arg0:OnSessionJustOut(4035, "OnEvent_4035", everytime)
    arg0:NotNetMessage_end()
    arg0:NotNetMessage_begin()
    arg0:OnSessionInfo(4038, "OnEvent_4038")
    arg0:NotNetMessage_end()
    arg0:CustomLuaCall(4050, "BlockClear2", everytime)
    arg0:LuaCall(4050, 20, "BlockClearSynchroAnime", everytime)
    arg0:LuaCall(4050, 30, "BlockClearSynchroInvalid", everytime)
    arg0:CustomLuaCall(4078, "MediumBossDestroy", everytime)
    arg0:LuaCall(4041, 1, "SummonInfoMsg_White", everytime)
    arg0:LuaCall(4041, 2, "SummonInfoMsg_Black", everytime)
    arg0:LuaCall(4041, 3, "SummonInfoMsg_ForceJoinBlack", everytime)
    arg0:LuaCall(4041, 4, "SummonInfoMsg_ForceSummonBlack", everytime)
    arg0:LuaCall(4041, 7, "SummonInfoMsg_InvadeNito", everytime)
    arg0:LuaCall(4041, 10, "SummonInfoMsg_Dragonewt", everytime)
    arg0:LuaCall(4041, 11, "SummonInfoMsg_InvadeBounty", everytime)
    arg0:LuaCall(4041, 12, "SummonInfoMsg_Coliseum", everytime)
    arg0:LuaCall(4042, 1, "DeadInfoMsg_White", everytime)
    arg0:LuaCall(4042, 2, "DeadInfoMsg_Black", everytime)
    arg0:LuaCall(4042, 3, "DeadInfoMsg_Host", everytime)
    arg0:LuaCall(4042, 4, "dummy", everytime)
    arg0:LuaCall(4042, 5, "dummy", everytime)
    arg0:LuaCall(4042, 6, "DeadInfoMsg_ForceJoinBlack", everytime)
    arg0:LuaCall(4042, 7, "DeadInfoMsg_InvadeNito", everytime)
    arg0:LuaCall(4042, 10, "DeadInfoMsg_Dragonewt", everytime)
    arg0:LuaCall(4042, 11, "DeadInfoMsg_InvadeBounty", everytime)
    arg0:NotNetMessage_begin()
    arg0:LuaCall(4043, 1, "OnLeavePlayer", everytime)
    arg0:LuaCall(4043, 2, "OnLeavePlayer", everytime)
    arg0:LuaCall(4043, 3, "OnLeavePlayer", everytime)
    arg0:LuaCall(4043, 4, "dummy", everytime)
    arg0:LuaCall(4043, 5, "dummy", everytime)
    arg0:NotNetMessage_end()
    arg0:LuaCall(4044, 1, "OnKickOut", everytime)
    arg0:LuaCall(4044, 2, "OnThxKickOut", everytime)
    arg0:LuaCall(4068, 1, "ReportBossArea", everytime)
    arg0:LuaCall(4046, 1, "LeaveMessage", everytime)
    arg0:LuaCall(4046, 2, "LeaveMessage", everytime)
    arg0:LuaCall(4046, 3, "dummy", everytime)
    arg0:LuaCall(4055, 1, "WhiteReviveCount", everytime)
    arg0:LuaCall(4058, 1, "Call_WhiteSos", everytime)
    arg0:LuaCall(4058, 2, "Call_BlackSos", everytime)
    arg0:LuaCall(4058, 3, "Call_Dragonewt", everytime)
    arg0:CustomLuaCall(4063, "OnGameLeave", everytime)
    arg0:LuaCall(4064, 1, "OnDisableInvincible", everytime)
    arg0:LuaCall(4064, 2, "OnEnableDraw", everytime)
    arg0:LuaCall(4064, 3, "OnMatchingCheck", everytime)
    arg0:LuaCall(4064, 4, "OnMatchingError", everytime)
    arg0:CustomLuaCall(4065, "OnEnterRideObj", everytime)
    arg0:CustomLuaCall(4066, "OnLeaveRideObj", everytime)
    arg0:NotNetMessage_begin()
    arg0:OnCheckEzStateMessage(4080, LOCAL_PLAYER, "OnEvent_BonfireFirstLvUp", 30)
    arg0:OnCheckEzStateMessage(4081, LOCAL_PLAYER, "OnEvent_BonfireLvUp", 10)
    arg0:OnCheckEzStateMessage(4082, LOCAL_PLAYER, "OnEvent_BonfireRespawn", 20)
    arg0:OnCheckEzStateMessage(4085, LOCAL_PLAYER, "Lua_Warp_1", 40)
    arg0:NotNetMessage_end()
    arg0:CustomLuaCall(10000, "AI_TadareBoss_SetNearEventPoint_CallByAi", everytime)
    arg0:SetPartyRestrictNum(4)
    print("g_Initialize global_event end")
end

function InGameStart(arg0, _)
    print("InGameStart begin")
    arg0:LuaCallStart(4064, 1)
    if arg0:IsAliveMotion() == true then
        print("Condition_AliveMotion Alive")
        arg0:SetTextEffect(TEXT_TYPE_Revival)
        arg0:PlayAnimation(LOCAL_PLAYER, 6950)
        arg0:SetAliveMotion(false)
    else
        print("Condition_AliveMotion Not Alive")
        if arg0:IsLivePlayer() == true then
            arg0:PlayAnimation(LOCAL_PLAYER, 6950)
            arg0:NotNetMessage_begin()
            arg0:OnChrAnimEnd(SYSTEM_WARP, LOCAL_PLAYER, 6950, "AliveMotion_End", once)
            arg0:NotNetMessage_end()
        elseif arg0:IsGreyGhost() == true then
            if arg0:IsReviveWait() == true then
                arg0:RevivePlayer()
            end
            arg0:PlayAnimation(LOCAL_PLAYER, 6950)
            arg0:NotNetMessage_begin()
            arg0:OnChrAnimEnd(SYSTEM_WARP, LOCAL_PLAYER, 6950, "AliveMotion_End", once)
            arg0:NotNetMessage_end()
        elseif arg0:IsWhiteGhost() == true then
            print("IsWhiteAnim")
            arg0:NotNetMessage_begin()
            arg0:OnKeyTime2(4013, "SummonMotion_wait", 0.1, 0, 0, once)
            arg0:NotNetMessage_end()
        elseif arg0:IsBlackGhost() == true then
            print("IsBlackAnim")
            arg0:NotNetMessage_begin()
            arg0:OnKeyTime2(4013, "SummonMotion_wait", 0.1, 0, 0, once)
            arg0:NotNetMessage_end()
            if arg0:GetTempSummonParam() > SUMMONPARAM_TYPE_None then
                arg0:SetEventSpecialEffect(LOCAL_PLAYER, 10180)
                REMO_FLAG = 2
                arg0:LuaCallStart(5500, 0)
                arg0:LuaCallStart(1030, 2)
            end
        elseif arg0:IsIntruder() == true then
            print("IsIntruder")
            arg0:NotNetMessage_begin()
            arg0:OnKeyTime2(4013, "SummonMotion_wait", 0.1, 0, 0, once)
            arg0:NotNetMessage_end()
        elseif arg0:IsColiseumGhost() == true then
            print("IsColiseum")
            arg0:NotNetMessage_begin()
            arg0:OnKeyTime2(4013, "SummonMotion_wait", 0.1, 0, 0, once)
            arg0:NotNetMessage_end()
        end
    end
    arg0:ParamInitialize()
    if arg0:IsGreyGhost() == true or arg0:IsWhiteGhost() == true then
        print("SetEventSpecialEffect LOCAL_PLAYER, 101")
        arg0:SetEventSpecialEffect(LOCAL_PLAYER, 101)
    elseif arg0:IsBlackGhost() == true or arg0:IsIntruder() == true or arg0:IsIntruder() == true then
        print("SetEventSpecialEffect LOCAL_PLAYER, 102")
        arg0:SetEventSpecialEffect(LOCAL_PLAYER, 102)
    end
    print("InGameStart end")
end

function OnDisableInvincible(arg0, arg1)
    print("OnDisableInvincible begin")
    if arg1:IsNetMessage() == false then
        arg0:EnableInvincible(LOCAL_PLAYER, false)
    else
        arg0:EnableInvincible(arg1:GetPlayID() + NET_PLAYER, false)
    end
    print("OnDisableInvincible end")
end

function OnEnableDraw(arg0, arg1)
    print("OnEnableDraw begin")
    if arg1:IsNetMessage() == false then
        arg0:SetDrawEnable(LOCAL_PLAYER, true)
    else
        arg0:SetDrawEnable(arg1:GetPlayID() + NET_PLAYER, true)
        if arg0:IsClient() == false then
            SummonSuccess(arg0, arg1:GetPlayID())
        end
    end
    print("OnEnableDraw end")
end

function OnMatchingCheck(arg0, arg1)
    print("OnMatchingCheck begin")
    if arg1:IsNetMessage() then
        if arg0:IsClient() == false and arg0:IsMatchingMultiPlay(arg0:GetHostPlayerNo(), arg1:GetPlayID()) == false then
            arg0:LuaCallStartPlus(4064, 4, arg1:GetPlayID())
        end
    elseif arg0:IsMatchingMultiPlay(arg0:GetHostPlayerNo(), arg1:GetPlayID()) == false then
        arg0:LeaveSession()
    end
    print("OnMatchingCheck end")
end

function OnMatchingError(arg0, arg1)
    print("OnMatchingError begin")
    if arg0:GetLocalPlayerId() == arg1:GetParam3() then
        print("OnMatchingError LeaveSession")
        arg0:LeaveSession()
    end
    print("OnMatchingError end")
end

function AliveMotion_wait(arg0, _)
    print("AliveMotion_wait begin")
    arg0:LuaCallStart(4064, 2)
    if arg0:IsClient() == true then
        arg0:LuaCallStart(4064, 3)
    end
    arg0:CustomLuaCallStartPlus(4013, LOCAL_PLAYER, 6950)
    arg0:NotNetMessage_begin()
    arg0:OnChrAnimEnd(SYSTEM_WARP, LOCAL_PLAYER, 6950, "AliveMotion_End", once)
    arg0:NotNetMessage_end()
    print("AliveMotion_wait end")
end

function SummonMotion_wait(arg0, _)
    print("SummonMotion_wait begin")
    arg0:LuaCallStart(4064, 2)
    if arg0:IsClient() == true then
        arg0:LuaCallStart(4064, 3)
    end
    local f8_local0 = arg0:GetSummonAnimId()
    arg0:CustomLuaCallStartPlus(4014, LOCAL_PLAYER, f8_local0)
    arg0:NotNetMessage_begin()
    arg0:OnChrAnimEnd(SYSTEM_WARP, LOCAL_PLAYER, f8_local0, "AliveMotion_End", once)
    arg0:NotNetMessage_end()
    print("SummonMotion_wait end")
end

function AliveMotion_End(arg0, _)
    if arg0:HavePartyMember() == true then
        print("AliveMotion_End begin")
        print("summnParam ", arg0:GetTempSummonParam())
        if arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_White then
            arg0:LuaCallStartPlus(4041, 1, arg0:GetLocalPlayerId())
        elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_Black then
            arg0:LuaCallStartPlus(4041, 2, arg0:GetLocalPlayerId())
        elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_FroceJoinBlack then
            arg0:LuaCallStartPlus(4041, 3, arg0:GetLocalPlayerId())
        elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_DetectBlack then
            arg0:LuaCallStartPlus(4041, 3, arg0:GetLocalPlayerId())
        elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_InvadeNito then
            arg0:LuaCallStartPlus(4041, 7, arg0:GetLocalPlayerId())
        elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_Dragonewt then
            arg0:LuaCallStartPlus(4041, 10, arg0:GetLocalPlayerId())
        elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_InvadeBounty then
            arg0:LuaCallStartPlus(4041, 11, arg0:GetLocalPlayerId())
        elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_Coliseum then
            arg0:LuaCallStartPlus(4041, 12, arg0:GetLocalPlayerId())
        elseif arg0:GetTempSummonParam() > SUMMONPARAM_TYPE_None then
            arg0:LuaCallStartPlus(4041, 4, arg0:GetLocalPlayerId())
        end
        print("AliveMotion_End end")
    else
        arg0:ResetSummonParam()
        arg0:WARN("AliveMotion_End ??????[????????")
    end
end

function g_second_Initialize(arg0, _)
    print("g_second_Initialize begin")
    print("PK??????")
    arg0:OnPlayerKill(4030, "PlayerKill_4030_sub", everytime)
    arg0:CustomLuaCall(4030, "PlayerKill_4030", everytime)
    arg0:CustomLuaCall(4071, "MoveTravelItem", everytime)
    print("g_second_Initialize end")
end

function OnEvent_4000_Hp(arg0, _)
    print("OnEvent_4000_Hp begin")
    arg0:SaveRequest_Profile()
    print("OnEvent_4000_Hp end")
end

function OnEvent_4000(arg0, arg1)
    if arg0:IsCompleteEvent(4000) == true then
        return
    elseif arg1:IsNetMessage() == true then
        return
    end
    print("OnEvent_4000 begin")
    if arg0:GetReturnState() > 0 then
        return
    end
    arg0:SetEventFlag(4000, true)
    local f12_local0 = arg0:IsLivePlayer()
    local f12_local1 = arg0:IsGreyGhost()
    local f12_local2 = arg0:IsWhiteGhost()
    local f12_local3 = arg0:IsBlackGhost()
    if arg0:IsIntruder() == true then
        f12_local3 = true
    end
    local f12_local4 = arg0:IsHost()
    local f12_local5 = arg0:HavePartyMember()
    deathState = arg0:GetDeathState()
    isDeathPenaltySkip = arg0:IsDeathPenaltySkip()
    DeadtextEffectId = TEXT_TYPE_Dead
    local f12_local6 = false
    if arg0:IsCompleteEvent(4067) == false then
        f12_local6 = true
        if deathState == DEATH_STATE_Normal then
            print("Normal")
            if f12_local0 == true or f12_local1 == true then
                DeadtextEffectId = TEXT_TYPE_Dead
                if isDeathPenaltySkip == false then
                    DeadtextEffectId = TEXT_TYPE_GhostDead
                end
            elseif arg0:IsPrevGreyGhost() == true then
                DeadtextEffectId = TEXT_TYPE_GhostDead
            else
                DeadtextEffectId = TEXT_TYPE_Dead
            end
        elseif deathState == DEATH_STATE_MagicResurrection then
            print("DEATH_STATE_MagicResurrection")
            DeadtextEffectId = TEXT_TYPE_MagicResurrection
        elseif deathState == DEATH_STATE_RingNormalResurrection then
            print("DEATH_STATE_RingNormalResurrection")
            DeadtextEffectId = TEXT_TYPE_RingNormalResurrection
        elseif deathState == DEATH_STATE_RingCurseResurrection then
            print("DEATH_STATE_RingCurseResurrection")
            DeadtextEffectId = TEXT_TYPE_RingCurseResurrection
        end
        arg0:SetTextEffect(DeadtextEffectId)
    end
    if (f12_local0 == true or f12_local1 == true) and f12_local5 == true and f12_local4 == true then
        arg0:AddDeathCount()
        arg0:NotNetMessage_begin()
        if f12_local6 then
            arg0:OnTextEffectEnd(4000, DeadtextEffectId, "SoloPlayDeath")
        else
            arg0:OnKeyTime2(4000, "SoloPlayDeath", 0, 0, 1, once)
        end
        arg0:NotNetMessage_end()
        arg0:LuaCallStart(4000, 1)
    end
    if f12_local3 == true or f12_local2 == true then
        arg0:NotNetMessage_begin()
        arg0:OnKeyTime2(4000, "PartyGhostDeath", 0, 0, 1, once)
        arg0:NotNetMessage_end()
    end
    if (f12_local0 == true or f12_local1 == true) and f12_local5 == false then
        arg0:AddDeathCount()
        arg0:NotNetMessage_begin()
        if f12_local6 then
            arg0:OnTextEffectEnd(4000, DeadtextEffectId, "SoloPlayDeath")
        else
            arg0:OnKeyTime2(4000, "SoloPlayDeath", 0, 0, 1, once)
        end
        arg0:NotNetMessage_end()
        local f12_local7 = true
    end
    if f12_local7 == false then
        print("Check ChrType!!")
        arg0:NotNetMessage_begin()
        if f12_local6 then
            arg0:OnTextEffectEnd(4000, DeadtextEffectId, "SoloPlayDeath")
        else
            arg0:OnKeyTime2(4000, "SoloPlayDeath", 0, 0, 1, once)
        end
        arg0:NotNetMessage_end()
        arg0:SetEventFlag(4020, true)
    end
    arg0:SetEventFlag(4000, true)
    print("OnEvent_4000 end")
end

function HostDead(arg0, arg1)
    if arg0:IsHost() == true or arg0:IsGreyGhost() == true then
        return
    elseif arg0:IsBlackGhost() == true then
        arg0:NotNetMessage_begin()
        arg0:SetEventFlag(4047, true)
        arg0:SetLoadWait()
        arg0:NotNetMessage_end()
        arg0:SetTextEffect(TEXT_TYPE_TargetClear)
        arg0:NotNetMessage_begin()
        arg0:OnTextEffectEnd(4059, TEXT_TYPE_TargetClear, "TextEffectEnd_PK_Success")
        arg0:NotNetMessage_end()
        return
    else
        arg0:SetEventFlag(4047, true)
        arg0:SetLoadWait()
        print("HostDead begin")
        if isKill_host == true then
            return
        else
            MissionFailed(arg0, arg1)
            arg0:NotNetMessage_begin()
            arg0:OnKeyTime2(4000, "HostDead_1", 5, 0, 0, once)
            arg0:OnKeyTime2(4000, "EventMenuBrake", 5, 1, 1, once)
            arg0:NotNetMessage_end()
            print("HostDead end")
        end
    end
end

function HostDead_1(arg0, _)
    print("HostDead_1 begin")
    arg0:SetFlagInitState(2)
    arg0:SetSosSignWarp()
    arg0:SetDefaultMapUid(-1)
    arg0:WarpNextStageKick()
    arg0:SetChrTypeDataGreyNext()
    print("HostDead_1 end")
end

function OnEvent_4000_3(arg0, _)
    print("?}???`???U")
    arg0:ReturnMapSelect()
end

function SoloPlayDeath(arg0, arg1)
    print("SoloPlayDeath SetRestart")
    arg0:LuaCallStartPlus(4090, arg0:GetLocalPlayerInvadeType(), arg0:GetLocalPlayerVowType())
    if arg0:GetBountyRankPoint() > 0 and arg0:GetPartyMemberNum_InvadeType(INVADE_TYPE_InvadeBounty) > 0 then
        arg0:SetBountyRankPoint(-1)
    end
    arg0:SetEventFlag(4047, true)
    arg0:NotNetMessage_begin()
    arg0:OnKeyTime2(4000, "SoloPlayDeath_TextWait", 1, 0, 3, once)
    arg0:NotNetMessage_end()
    if arg0:IsInParty_EnemyMember() then
        arg0:NotNetMessage_begin()
        arg0:RepeatMessage_begin()
        arg0:OnRevengeMenuClose(4000, "SoloPlayDeath_1", 0, false, once)
        arg0:RepeatMessage_end()
        arg0:NotNetMessage_end()
    else
        SoloPlayDeath_1(arg0, arg1)
    end
    print("SoloPlayDeath end")
end

function SoloPlayDeath_TextWait(arg0, arg1)
    print("SoloPlayDeath_TextWait begin")
    MissionDeadFailed(arg0, arg1)
    if arg0:IsCompleteEvent(4030) == false then
        arg0:LuaCallStartPlus(4042, 3, arg0:GetLocalPlayerId())
    end
    print("SoloPlayDeath_TextWait end")
end

function SoloPlayDeath_1(arg0, _)
    print("SoloPlayDeath_1 begin")
    arg0:NotNetMessage_begin()
    arg0:OnKeyTime2(4000, "SoloPlayDeath_2", 2.5, 0, 3, once)
    arg0:NotNetMessage_end()
    print("SoloPlayDeath_1 end")
end

function SoloPlayDeath_2(arg0, _)
    print("SoloPlayDeath_2 begin")
    arg0:SetFlagInitState(1)
    arg0:ClearMyWorldState()
    arg0:SetDefaultMapUid(999 - arg0:GetLastBlockId())
    arg0:WarpNextStageKick()
    arg0:SetEventFlag(4000, false)
    arg0:RequestFullRecover()
    if isDeathPenaltySkip == false then
        arg0:UpDateBloodMark()
    else
        print("DeathPenaltySkip")
    end
    arg0:SaveRequest_Profile()
    print("SoloPlayDeath_2 end")
end

function PartyGhostDeath(arg0, _)
    print("PartyGhostDeath begin")
    arg0:SetEventFlag(4047, true)
    arg0:SetEventFlag(4047, true)
    arg0:CustomLuaCallStart(4063, arg0:GetLocalPlayerId())
    arg0:SetFlagInitState(2)
    arg0:NotNetMessage_begin()
    arg0:OnTextEffectEnd(4059, DeadtextEffectId, "PartyGhostDeath_wait")
    arg0:NotNetMessage_end()
    arg0:SetEventFlag(4000, true)
    print("PartyGhostDeath end")
end

function PartyGhostDeath_wait(arg0, _)
    print("PartyGhostDeath_wait begin")
    arg0:LuaCallStartPlus(4090, arg0:GetLocalPlayerInvadeType(), arg0:GetLocalPlayerVowType())
    arg0:NotNetMessage_begin()
    arg0:OnKeyTime2(4000, "PartyGhostDeath_1", 2, 0, 3, once)
    arg0:NotNetMessage_end()
    print("PartyGhostDeath_wait end")
end

function PartyGhostDeath_1(arg0, arg1)
    print("PartyGhostDeath_1 begin")
    if arg0:GetTempSummonParam() > SUMMONPARAM_TYPE_None then
        arg0:LuaCallStartPlus(4042, 2, arg0:GetLocalPlayerId())
        arg0:LuaCallStartPlus(4042, 5, arg0:GetLocalPlayerId())
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_White then
        arg0:LuaCallStartPlus(4042, 1, arg0:GetLocalPlayerId())
        arg0:LuaCallStartPlus(4042, 4, arg0:GetLocalPlayerId())
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_Black then
        arg0:LuaCallStartPlus(4042, 2, arg0:GetLocalPlayerId())
        arg0:LuaCallStartPlus(4042, 4, arg0:GetLocalPlayerId())
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_FroceJoinBlack then
        arg0:LuaCallStartPlus(4042, 6, arg0:GetLocalPlayerId())
        arg0:LuaCallStartPlus(4042, 4, arg0:GetLocalPlayerId())
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_DetectBlack then
        arg0:LuaCallStartPlus(4042, 6, arg0:GetLocalPlayerId())
        arg0:LuaCallStartPlus(4042, 4, arg0:GetLocalPlayerId())
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_InvadeNito then
        arg0:LuaCallStartPlus(4042, 7, arg0:GetLocalPlayerId())
        arg0:LuaCallStartPlus(4042, 4, arg0:GetLocalPlayerId())
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_Dragonewt then
        arg0:LuaCallStartPlus(4042, 10, arg0:GetLocalPlayerId())
        arg0:LuaCallStartPlus(4042, 4, arg0:GetLocalPlayerId())
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_InvadeBounty then
        arg0:LuaCallStartPlus(4042, 11, arg0:GetLocalPlayerId())
        arg0:LuaCallStartPlus(4042, 4, arg0:GetLocalPlayerId())
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_Coliseum then
        arg0:LuaCallStartPlus(4042, 12, arg0:GetLocalPlayerId())
        arg0:LuaCallStartPlus(4042, 4, arg0:GetLocalPlayerId())
    end
    if ClearBoss == false then
        MissionDeadFailed(arg0, arg1)
        arg0:NotNetMessage_begin()
        arg0:OnRequestMenuEnd(4000, "PartyGhostDeath_2")
        arg0:NotNetMessage_end()
    else
    end
    print("PartyGhostDeath_1 end")
end

function PartyGhostDeath_2(arg0, _)
    print("PartyGhostDeath_2 begin")
    arg0:ClearMyWorldState()
    if ClearBoss == false then
        if isDeathPenaltySkip == false and (arg0:IsBlackGhost() == true or arg0:IsIntruder() == true) then
            local f23_local0 = arg0:GetLocalPlayerInvadeType()
            if f23_local0 == INVADE_TYPE_ForceJoinBlack or f23_local0 == INVADE_TYPE_NormalBlack then
                arg0:UpDateBloodMark()
                print("??N???@or?@?z???S?f?X?y?i???e?B?I?I")
            end
        end
        arg0:RequestFullRecover()
        arg0:SetDefaultMapUid(999 - arg0:GetLastBlockId())
        arg0:WarpNextStageKick()
        arg0:SetChrTypeDataGreyNext()
        arg0:SaveRequest_Profile()
    end
    print("PartyGhostDeath_2 end")
end

function DeadInfoMsg_White(arg0, arg1)
    print("DeadInfoMsg_White begin")
    if arg1:IsNetMessage() == true then
        if arg0:IsGreyGhost() == true or arg0:IsLivePlayer() == true then
            if arg0:EventTagInsertString_forPlayerNo(TAG_IDX_deadChara, arg1:GetParam3()) == true then
                arg0:RecallMenuEvent(0, 140181)
            end
        elseif arg0:EventTagInsertString_forPlayerNo(TAG_IDX_deadChara, arg1:GetParam3()) == true then
            arg0:RecallMenuEvent(0, 140181)
        else
            arg0:WARN("PCName??^?O??????????s")
        end
    end
    print("DeadInfoMsg_White end")
end

function DeadInfoMsg_Black(arg0, arg1)
    print("DeadInfoMsg_Black begin")
    if arg1:IsNetMessage() == true then
        if arg0:IsGreyGhost() == true or arg0:IsLivePlayer() == true then
            if arg0:EventTagInsertString_forPlayerNo(TAG_IDX_deadChara, arg1:GetParam3()) == true then
                arg0:RecallMenuEvent(0, 140192)
            end
        elseif arg0:EventTagInsertString_forPlayerNo(TAG_IDX_deadChara, arg1:GetParam3()) == true then
            arg0:RecallMenuEvent(0, 140192)
        else
            arg0:WARN("PCName??^?O??????????s")
        end
    end
    print("DeadInfoMsg_Black end")
end

function DeadInfoMsg_Host(_, arg1)
    print("DeadInfoMsg_Host begin")
    if arg1:IsNetMessage() == true then
    else
    end
    print("DeadInfoMsg_Host end")
end

function DeadInfoMsg_ForceJoinBlack(arg0, arg1)
    print("DeadInfoMsg_ForceJoinBlack begin")
    if arg1:IsNetMessage() == true then
        if arg0:IsGreyGhost() == true or arg0:IsLivePlayer() == true then
            if arg0:EventTagInsertString_forPlayerNo(TAG_IDX_deadChara, arg1:GetParam3()) == true then
                arg0:RecallMenuEvent(0, 140193)
            end
        elseif arg0:EventTagInsertString_forPlayerNo(TAG_IDX_deadChara, arg1:GetParam3()) == true then
            arg0:RecallMenuEvent(0, 140193)
        else
            arg0:WARN("PCName?^?O????????????s")
        end
    end
    print("DeadInfoMsg_ForceJoinBlack end")
end

function DeadInfoMsg_InvadeNito(arg0, arg1)
    print("DeadInfoMsg_InvadeNito begin")
    if arg1:IsNetMessage() == true then
        if arg0:IsGreyGhost() == true or arg0:IsLivePlayer() == true then
            if arg0:EventTagInsertString_forPlayerNo(TAG_IDX_deadChara, arg1:GetParam3()) == true then
                arg0:RecallMenuEvent(0, 140197)
            end
        elseif arg0:EventTagInsertString_forPlayerNo(TAG_IDX_deadChara, arg1:GetParam3()) == true then
            arg0:RecallMenuEvent(0, 140197)
        else
            arg0:WARN("PCName?^?O????????????s")
        end
    end
    print("DeadInfoMsg_InvadeNito end")
end

function DeadInfoMsg_Dragonewt(arg0, arg1)
    print("DeadInfoMsg_Dragonewt begin")
    if arg1:IsNetMessage() == true then
        if arg0:IsGreyGhost() == true or arg0:IsLivePlayer() == true then
            if arg0:EventTagInsertString_forPlayerNo(TAG_IDX_deadChara, arg1:GetParam3()) == true then
                arg0:RecallMenuEvent(0, 140198)
            end
        elseif arg0:EventTagInsertString_forPlayerNo(TAG_IDX_deadChara, arg1:GetParam3()) == true then
            arg0:RecallMenuEvent(0, 140198)
        else
            arg0:WARN("PCName?^?O????????????s")
        end
    end
    print("DeadInfoMsg_Dragonewt end")
end

function DeadInfoMsg_InvadeBounty(arg0, arg1)
    print("DeadInfoMsg_InvadeBounty begin")
    if arg1:IsNetMessage() == true then
        if arg0:IsGreyGhost() == true or arg0:IsLivePlayer() == true then
            if arg0:EventTagInsertString_forPlayerNo(TAG_IDX_deadChara, arg1:GetParam3()) == true then
                arg0:RecallMenuEvent(0, 140199)
            end
        elseif arg0:EventTagInsertString_forPlayerNo(TAG_IDX_deadChara, arg1:GetParam3()) == true then
            arg0:RecallMenuEvent(0, 140199)
        else
            arg0:WARN("PCName?^?O????????????s")
        end
    end
    print("DeadInfoMsg_InvadeBounty end")
end

function PlayerKill_4030_sub(arg0, arg1)
    local f31_local0 = arg0:VariableExpand_22_param1(arg1:GetParam2())
    local f31_local1 = arg1:GetParam3()
    local f31_local2 = arg0:GetTempSummonParam()
    if arg0:GetLocalPlayerId() == arg0:VariableExpand_22_param2(arg1:GetParam2()) then
        local f31_local3 = arg0:VariableOrder_22(f31_local1, f31_local2)
        arg0:CustomLuaCallStartPlus(4030, arg1:GetParam2(), f31_local3)
        if f31_local0 == arg0:GetHostPlayerNo() then
            isKill_host = true
        end
    end
end

function PlayerKill_4030(arg0, arg1)
    print("PlayerKill_4030 begin")
    local f32_local0 = arg0:VariableExpand_22_param1(arg1:GetParam2())
    local f32_local1 = arg0:VariableExpand_22_param2(arg1:GetParam2())
    local f32_local2 = arg0:VariableExpand_22_param1(arg1:GetParam3())
    local f32_local3 = arg0:VariableExpand_22_param2(arg1:GetParam3())
    local f32_local4 = arg0:GetLocalPlayerId()
    local f32_local5 = arg0:GetHostPlayerNo()
    print("nDeadPlayerNo = ", f32_local0)
    print("nKillPlayerNo = ", f32_local1)
    print("nDeadPlayerSummonParam = ", f32_local2)
    print("nKillPlayerSummonParam = ", f32_local3)
    print("nThisPlayerNo = ", f32_local4)
    print("nHostNo = ", f32_local5)
    local f32_local6 = nil
    if f32_local5 == f32_local0 then
        f32_local6 = true
    else
        f32_local6 = false
    end
    local f32_local7 = arg0:IsWhiteGhost()
    local f32_local8 = arg0:IsBlackGhost()
    local f32_local9 = arg0:IsIntruder()
    local f32_local10 = false
    if f32_local4 == f32_local1 then
        f32_local10 = true
    end
    print("PlayerNo:<", f32_local0, "> ?? ", "PlayerNo:<", f32_local1, "> ?? ?E????")
    print("LocalPlayerNo:<", f32_local4, "> LocalPlayerType<", arg0:GetLocalPlayerChrType(), ">")
    print("HostNo<", f32_local5, ">?@IsHostDead<", f32_local6, ">?@IsWhite<", f32_local7, ">?@IsBlack<", f32_local8, ">?@IsMurder<", f32_local10, ">")
    if arg0:IsCompleteEvent(4047) == true then
        print("EventFlag4047 is true return")
        return
    elseif f32_local4 ~= f32_local0 then
        if f32_local6 and f32_local10 and f32_local8 == true then
            print("?z?X?gPK?@QWC?@black > host")
        end
        if f32_local6 and f32_local10 and f32_local7 == true then
        else
        end
        if f32_local6 and f32_local10 and f32_local9 == true then
            print("?z?X?gPK?@Intruder > host")
            isKill_host = true
        end
        if f32_local6 == true and f32_local10 == false then
        else
        end
        if f32_local6 == false and f32_local10 == false then
        else
        end
        if f32_local6 and f32_local10 then
            print("????????????O???E????")
            print("NetChrType = ", arg0:GetNetPlayerChrType(f32_local0))
            if arg0:IsWhiteGhost_NetPlayer(f32_local0) == true then
                print("?z???C?g?E??QWC")
            elseif arg0:IsBlackGhost_NetPlayer(f32_local0) == true then
                print("?u???b?N?E??QWC")
                if f32_local7 == false then
                    arg0:SetTextEffect(TEXT_TYPE_BlackClear)
                end
                arg0:AddKillBlackGhost()
            end
            print("NetChrSummonParam = ", f32_local2)
            print("nDeadPlayerNo = ", f32_local0)
            if f32_local2 == SUMMONPARAM_TYPE_White then
            elseif f32_local2 <= SUMMONPARAM_TYPE_Black or f32_local2 > SUMMONPARAM_TYPE_None then
                if not not arg0:IsLivePlayer() or arg0:IsGreyGhost() then
                    print("PKSuccess Live > Black")
                elseif arg0:IsWhiteGhost() then
                    print("PKSuccess White > Black")
                end
            end
        end
    else
        isDeathPenaltySkip = arg0:IsDeathPenaltySkip()
        if isDeathPenaltySkip == true then
            print("?y?i???e?B?X?L?b?v?????I")
            return
        end
        print("PlayerKill_4030 ThisDead")
        arg0:SetEventFlag(4030, true)
        if arg0:IsLivePlayer() == true or arg0:IsGreyGhost() == true then
            print("PlayerKill_4030 LiveDead")
            if f32_local3 == SUMMONPARAM_TYPE_Black then
            elseif f32_local3 == SUMMONPARAM_TYPE_FroceJoinBlack then
            elseif f32_local3 == SUMMONPARAM_TYPE_DetectBlack then
            else
            end
        end
        if arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_White then
            print("PlayerKill_4030 WhiteDead")
        elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_Black then
            print("PlayerKill_4030 BlackDead")
            if f32_local3 == SUMMONPARAM_TYPE_None or f32_local3 == SUMMONPARAM_TYPE_White then
                print("PKPenalty Live or White -> Black")
            end
        elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_FroceJoinBlack then
            print("PlayerKill_4030 ForceJoinDead")
            if f32_local3 == SUMMONPARAM_TYPE_None or f32_local3 == SUMMONPARAM_TYPE_White then
                print("PKPenalty Live or White -> ForceJoinBlack")
            end
        elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_DetectBlack then
            print("PlayerKill_4030 IntruderDead")
            if f32_local3 == SUMMONPARAM_TYPE_None or f32_local3 == SUMMONPARAM_TYPE_White then
                print("PKPenalty Live or White -> IntruderBlack")
            end
        elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_InvadeNito then
            print("PlayerKill_4030 InvadeNitoDead")
            if f32_local3 == SUMMONPARAM_TYPE_None or f32_local3 == SUMMONPARAM_TYPE_White then
                print("PKPenalty Live or White -> InvadeNito")
            end
        elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_Dragonewt then
            print("PlayerKill_4030 DragonewtDead")
            if f32_local3 == SUMMONPARAM_TYPE_None or f32_local3 == SUMMONPARAM_TYPE_White then
                print("PKPenalty Live or White -> Dragonewt")
            end
        elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_InvadeBounty then
            print("PlayerKill_4030 InvadeBountyDead")
            if f32_local3 == SUMMONPARAM_TYPE_None or f32_local3 == SUMMONPARAM_TYPE_White then
                print("PKPenalty Live or White -> InvadeBounty")
            end
        end
    end
    print("PlayerKill_4030 end")
end

function PlayerKill_4030_1(arg0, _)
    print("PlayerKill_4030_1 begin")
    arg0:SetFlagInitState(2)
    arg0:EraseEventSpecialEffect(LOCAL_PLAYER, 101)
    arg0:SetSosSignWarp()
    arg0:SetDefaultMapUid(-1)
    arg0:RequestFullRecover()
    arg0:WarpNextStageKick()
    print("PlayerKill_4030_1 end")
end

function MoveTravelItem(arg0, arg1)
    print("MoveTravelItem begin")
    local f34_local0 = arg1:GetParam2()
    arg0:NotNetMessage_begin()
    arg0:RepeatMessage_begin()
    arg0:OnKeyTime2(arg1:GetParam1(), "MoveTravelItem2", 1, 0, f34_local0, once)
    arg0:RepeatMessage_end()
    arg0:NotNetMessage_end()
    print("MoveTravelItem end")
end

function MoveTravelItem2(arg0, arg1)
    print("MoveTravelItem2 begin")
    if isKill_host == true then
        arg0:AddInventoryItem(arg1:GetParam3(), TYPE_GOODS, 1)
    end
    print("MoveTravelItem2 end")
end

function TextEffectEnd_PK_Success(arg0, _)
    print("TextEffectEnd_PK_Success begin")
    arg0:NotNetMessage_begin()
    arg0:RepeatMessage_begin()
    arg0:OnRevengeMenuClose(4059, "PK_Sucess_RevengeMenuWait", 0, true, once)
    arg0:RepeatMessage_end()
    arg0:NotNetMessage_end()
    if arg0:GetTempSummonParam() > SUMMONPARAM_TYPE_None then
        arg0:GetRateItem(16581)
    end
    arg0:NotNetMessage_begin()
    arg0:OnKeyTime2(4059, "MissionSuccessed", 2, 0, 3, once)
    arg0:NotNetMessage_end()
    print("TextEffectEnd_PK_Success end")
end

function TextEffectEnd_NPCPK_Success(arg0, _)
    print("TextEffectEnd_NPCPK_Success begin")
    arg0:GetRateItem_IgnoreMultiPlay(5020)
    arg0:NotNetMessage_begin()
    arg0:RepeatMessage_begin()
    arg0:OnRevengeMenuClose(4059, "PK_Sucess_RevengeMenuWait", 0, true, once)
    arg0:RepeatMessage_end()
    arg0:NotNetMessage_end()
    if arg0:GetTempSummonParam() > SUMMONPARAM_TYPE_None then
        arg0:GetRateItem(16581)
    end
    arg0:NotNetMessage_begin()
    arg0:OnKeyTime2(4059, "MissionSuccessed", 2, 0, 3, once)
    arg0:NotNetMessage_end()
    print("TextEffectEnd_NPCPK_Success end")
end

function PK_Sucess_RevengeMenuWait(arg0, _)
    print("PK_Sucess_RevengeMenuWait begin")
    if arg0:IsRevengeRequested() == true then
        local f38_local0 = arg0:GetLocalPlayerInvadeType()
        if f38_local0 == INVADE_TYPE_ForceJoinBlack or f38_local0 == INVADE_TYPE_ThievesGuild or f38_local0 == INVADE_TYPE_Dragonewt then
            arg0:SetBountyRankPoint(1)
            arg0:RecallMenuEvent(0, 100100)
        end
        arg0:NotNetMessage_begin()
        arg0:OnRequestMenuEnd(4059, "RequestMenuEnd_PK_Sucess")
        arg0:NotNetMessage_end()
    else
        arg0:NotNetMessage_begin()
        arg0:OnRequestMenuEnd(4059, "RequestMenuEnd_PK_Sucess")
        arg0:NotNetMessage_end()
    end
    print("PK_Sucess_RevengeMenuWait end")
end

function RequestMenuEnd_PK_Sucess(arg0, _)
    print("RequestMenuEnd_PK_Sucess begin")
    arg0:NotNetMessage_begin()
    arg0:OnKeyTime2(4030, "PlayerKill_4030_1", 2, 0, 3, once)
    arg0:NotNetMessage_end()
    print("RequestMenuEnd_PK_Sucess end")
end

function SelfBloodMark(arg0, arg1)
    print("SelfBloodMark begin")
    local f40_local0 = arg1:GetParam1()
    if arg1:GetParam2() > 0 then
        arg0:NotNetMessage_begin()
        arg0:RepeatMessage_begin()
        arg0:OnSelectMenu(f40_local0, "SelfBloodMark_1", 10010725, 0, 6, -1, 2, once)
        arg0:RepeatMessage_end()
        arg0:NotNetMessage_end()
    else
        arg0:SetTextEffect(TEXT_TYPE_SoulGet)
        arg0:InvalidMyBloodMarkInfo()
    end
    print("SelfBloodMark end")
end

function SelfBloodMark_1(_, _)
end

function SelfHeroBloodMark(arg0, arg1)
    print("SelfHeroBloodMark begin")
    local f42_local0 = arg1:GetParam1()
    if arg1:GetParam2() > 0 then
        arg0:NotNetMessage_begin()
        arg0:RepeatMessage_begin()
        arg0:OnSelectMenu(f42_local0, "SelfHeroBloodMark_1", 10010725, 0, 6, -1, 2, once)
        arg0:RepeatMessage_end()
        arg0:NotNetMessage_end()
    else
        if arg0:IsGreyGhost() then
        else
        end
        arg0:SetTextEffect(TEXT_TYPE_SoulGet)
        arg0:InvalidMyHeroBloodMarkInfo()
    end
    print("SelfHeroBloodMark end")
end

function SelfHeroBloodMark_1(_, _)
end

function OnIrregularLeaveSession(arg0, _)
    print("OnIrregularLeaveSession begin")
    arg0:NotNetMessage_begin()
    arg0:OnKeyTime2(4033, "OnIrregularLeaveSession_1", 0.1, 0, 1, once)
    arg0:NotNetMessage_end()
    print("OnIrregularLeaveSession end")
end

function OnIrregularLeaveSession_1(arg0, _)
    print("OnIrregularLeaveSession_1 begin")
    if arg0:IsLivePlayer() == true or arg0:IsGreyGhost() == true then
        return
    elseif arg0:IsCompleteEvent(4047) == true then
        print("EventFlag4047 is true return")
        return
    else
        arg0:SetEventFlag(4047, true)
        arg0:SetLoadWait()
        arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
        arg0:AddInfomationTosBuffer(20001001)
        arg0:SetFlagInitState(2)
        arg0:NotNetMessage_begin()
        arg0:OnKeyTime2(4046, "OnLeave_Limit", 5, 0, 2, once)
        arg0:NotNetMessage_end()
        print("OnIrregularLeaveSession_1 end")
    end
end

function OnServerError_Unavailable(arg0, arg1)
    if arg0:IsCompleteEvent(4093) == true then
        return
    else
        arg0:SetEventFlag(4093, true)
        print("OnServerError_Unavailable begin")
        arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
        arg0:AddInfomationTosBufferPlus(50524, MSG_CATEGORY_DIALOG)
        arg0:WARN("?T?[?o???g?p?s??.")
        RegistReturnTitle(arg0, arg1)
        print("OnServerError_Unavailable end")
    end
end

function OnServerError_Busy(arg0, arg1)
    if arg0:IsCompleteEvent(4093) == true then
        return
    else
        arg0:SetEventFlag(4093, true)
        print("OnServerError_Busy begin")
        arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
        arg0:AddInfomationTosBufferPlus(50523, MSG_CATEGORY_DIALOG)
        arg0:WARN("?T?[?o??Busy???")
        RegistReturnTitle(arg0, arg1)
        print("OnServerError_Busy end")
    end
end

function OnServerError_Maintenance(arg0, arg1)
    if arg0:IsCompleteEvent(4093) == true then
        return
    else
        arg0:SetEventFlag(4093, true)
        print("OnServerError_Maintenance begin")
        arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
        arg0:AddInfomationTosBufferPlus(50522, MSG_CATEGORY_DIALOG)
        arg0:WARN("?T?[?o?????e?i???X??")
        RegistReturnTitle(arg0, arg1)
        print("OnServerError_Maintenance end")
    end
end

function OnServerError_Unknown(arg0, arg1)
    if arg0:IsCompleteEvent(4093) == true then
        return
    else
        arg0:SetEventFlag(4093, true)
        print("OnServerError_Unknown begin")
        arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
        arg0:AddInfomationTosBufferPlus(50525, MSG_CATEGORY_DIALOG)
        arg0:WARN("?T?[?o???àË???s????G???[")
        RegistReturnTitle(arg0, arg1)
        print("OnServerError_Unknown end")
    end
end

function OnServerError_ServiceStop(arg0, arg1)
    if arg0:IsCompleteEvent(4093) == true then
        return
    else
        arg0:SetEventFlag(4093, true)
        print("OnServerError_ServiceStop begin")
        arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
        arg0:AddInfomationTosBufferPlus(51201, MSG_CATEGORY_DIALOG)
        arg0:WARN("?T?[?o??T?[?r?X????O")
        RegistReturnTitle(arg0, arg1)
        print("OnServerError_ServiceStop end")
    end
end

function OnServerError_TimeOut(arg0, arg1)
    if arg0:IsCompleteEvent(4093) == true then
        return
    else
        arg0:SetEventFlag(4093, true)
        print("OnServerError_TimeOut begin")
        arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
        arg0:AddInfomationTosBufferPlus(51300, MSG_CATEGORY_DIALOG)
        arg0:WARN("?T?[?o??????????????")
        RegistReturnTitle(arg0, arg1)
        print("OnServerError_TimeOut end")
    end
end

function OnSummonResult_Empty(arg0, _)
    print("OnResultEmpty begin")
    arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
    arg0:AddInfomationTosBuffer(20000105)
    print("OnResultEmpty end")
end

function OnSummonResult_Move(_, _)
    print("OnSummonResult_Move begin")
    print("OnSummonResult_Move end")
end

function OnSummonResult_TimeOut(_, _)
    print("OnSummonResult_TimeOut begin")
    print("OnSummonResult_TimeOut end")
end

function OnSummonResult_OtherError(_, _)
end

function OnEvent_4038(arg0, arg1)
    print("OnEvent_4038 begin")
    local f56_local0 = arg1:GetParam2()
    if f56_local0 == 20 then
        ForceSummonSuccess(arg0, arg1)
    elseif f56_local0 == 21 then
        ForceSummonFail(arg0, arg1)
    elseif f56_local0 == 22 then
        ForceSummonFail(arg0, arg1)
    elseif f56_local0 == 23 then
        ForceSummonFail(arg0, arg1)
    elseif f56_local0 == 24 then
        ForceSummonFail(arg0, arg1)
    end
    print("OnEvent_4038 end")
end

function ForceSummonFail(arg0, arg1)
    print("ForceSummonFail begin")
    if arg0:IsClient() == false then
        OnEvent_1090(arg0, arg1)
    end
    arg0:DeleteEvent(1090)
    arg0:SetEventFlag(1090, true)
    print("ForceSummonFail end")
end

function ForceSummonSuccess(_, _)
    print("ForceSummonSuccess begin")
    print("ForceSummonSuccess end")
end

function BlockClear2(arg0, arg1)
    if arg1:IsNetMessage() == true then
        return
    elseif arg0:GetTempSummonParam() > SUMMONPARAM_TYPE_None then
        return
    end
    print("BlockClear2 begin")
    ClearBossId = -1
    ClearBossId = arg1:GetParam2()
    if arg0:IsWhiteGhost() == true then
        arg0:LuaCallStart(4055, 1)
    end
    arg0:ClearSosSign()
    arg0:SetClearSesiionCount()
    arg0:ClearBossGauge()
    arg0:LockSession()
    arg0:SetClearBonus(ClearBossId)
    if arg0:IsLivePlayer() == true then
        arg0:SetTextEffect(TEXT_TYPE_KillDemon)
        if arg0:IsAlive(LOCAL_PLAYER) == true then
            arg0:SetEventFlag(4047, true)
            arg0:SetEventFlag(4000, true)
            arg0:SetEventFlag(4092, true)
        end
    elseif arg0:IsGreyGhost() == true then
        arg0:SetTextEffect(TEXT_TYPE_KillDemon)
        if arg0:IsAlive(LOCAL_PLAYER) == true then
            arg0:SetEventFlag(4047, true)
            arg0:SetEventFlag(4000, true)
            arg0:SetEventFlag(4092, true)
        end
    elseif arg0:IsWhiteGhost() == true then
        ClearBoss = true
        arg0:SetTextEffect(TEXT_TYPE_KillDemon)
        arg0:SetLoadWait()
        if arg0:IsAlive(LOCAL_PLAYER) == true then
            arg0:SetEventFlag(4047, true)
            arg0:SetEventFlag(4000, true)
            arg0:SetEventFlag(4092, true)
        end
        arg0:IncrementCoopPlaySuccessCount()
        arg0:CalcExcuteMultiBonus(arg0:GetLocalPlayerId(), 0, 1)
    elseif arg0:IsBlackGhost() == true or arg0:IsIntruder() == true then
        arg0:CustomLuaCallStart(4063, arg0:GetLocalPlayerId())
        MissionFailed(arg0, arg1)
        arg0:SetLoadWait()
        if arg0:IsAlive(LOCAL_PLAYER) == true then
            arg0:SetEventFlag(4047, true)
            arg0:SetEventFlag(4000, true)
            arg0:SetEventFlag(4092, true)
        end
        arg0:LeaveSession()
    end
    if arg0:IsInParty_FriendMember() == true then
        arg0:SetSubMenuBrake(true)
    end
    arg0:NotNetMessage_begin()
    arg0:OnKeyTime2(4050, "BlockClear2_1", 5, 0, 2, once)
    arg0:NotNetMessage_end()
    if arg0:IsWhiteGhost() == true or arg0:IsBlackGhost() == true or arg0:IsIntruder() == true then
        arg0:RepeatMessage_begin()
        arg0:NotNetMessage_begin()
        arg0:OnRegistFunc(4050, "Check_BlockClearAnim", "BlockClearAnim", 20, once)
        arg0:NotNetMessage_end()
        arg0:RepeatMessage_end()
    end
    print("BlockClear2 end")
end

function BlockClear2_1(arg0, _)
    print("BlockClear2_1 begin")
    arg0:SetEventFlag(4200, true)
    if arg0:IsInParty_FriendMember() == true then
        if arg0:IsLivePlayer() == true or arg0:IsWhiteGhost() == true or arg0:IsGreyGhost() == true then
            if arg0:GetPartyMemberNum_VowType(3, true) > 0 then
                print("?N???A??????z?A???o?T??????????????V")
                arg0:GetRateItem_IgnoreMultiPlay(5030)
            end
            arg0:NotNetMessage_begin()
            arg0:RepeatMessage_begin()
            arg0:OnKeyTime2(4050, "BlockClear2_2", CLEAR_GETSOUL_DELAYTIME, 0, 0, once)
            arg0:RepeatMessage_end()
            arg0:NotNetMessage_end()
        elseif arg0:IsBlackGhost() == true or arg0:IsIntruder() == true then
            arg0:SetFlagInitState(2)
            arg0:SetSosSignWarp()
            arg0:SetDefaultMapUid(-1)
            arg0:WarpNextStageKick()
            arg0:SetChrTypeDataGreyNext()
        end
    elseif arg0:IsLivePlayer() == true then
        arg0:NotNetMessage_begin()
        arg0:OnKeyTime2(4050, "SoloBlockClear", 3, 0, 6, once)
        arg0:NotNetMessage_end()
    elseif arg0:IsGreyGhost() == true then
        arg0:NotNetMessage_begin()
        arg0:OnKeyTime2(4050, "SoloBlockClear", 6, 0, 6, once)
        arg0:NotNetMessage_end()
    elseif arg0:IsWhiteGhost() == true then
        arg0:GetClearBonus(ClearBossId)
        arg0:NotNetMessage_begin()
        arg0:OnKeyTime2(4050, "BlockClear2_3", CLEAR_LEAVE_DELAYTIME, 0, 0, once)
        arg0:NotNetMessage_end()
    elseif arg0:IsBlackGhost() == true or arg0:IsIntruder() == true then
        arg0:SetFlagInitState(2)
        arg0:SetSosSignWarp()
        arg0:SetDefaultMapUid(-1)
        arg0:WarpNextStageKick()
        arg0:SetChrTypeDataGreyNext()
    end
    print("BlockClear2_1 end")
end

function BlockClear2_2(arg0, arg1)
    print("BlockClear2_2 begin")
    if arg0:IsWhiteGhost() == true then
        arg0:CustomLuaCallStart(4063, arg0:GetLocalPlayerId())
    end
    arg0:GetClearBonus(ClearBossId)
    arg0:NotNetMessage_begin()
    arg0:OnKeyTime2(4050, "BlockClear2_3", CLEAR_LEAVE_DELAYTIME, 0, 0, once)
    arg0:OnKeyTime2(4050, "BlockClear2_3Leave", 2, 0, 3, once)
    arg0:NotNetMessage_end()
    MissionSuccessed(arg0, arg1)
    print("BlockClear2_2 end")
end

function BlockClear2_3Leave(arg0, _)
    print("BlockClear2_3Leave begin")
    arg0:LeaveSession()
    print("BlockClear2_3Leave end")
end

function BlockClear2_3(arg0, _)
    arg0:SetSubMenuBrake(false)
    if arg0:IsLivePlayer() == true or arg0:IsGreyGhost() == true then
        arg0:SetEventFlag(4047, false)
        arg0:SetEventFlag(4000, false)
    end
    if arg0:IsWhiteGhost() == true then
        arg0:SetFlagInitState(2)
        arg0:RequestFullRecover()
        arg0:SetSosSignWarp()
        arg0:SetDefaultMapUid(-1)
        arg0:WarpNextStageKick()
    end
end

function SoloBlockClear(arg0, _)
    print("SoloBlockClear begin")
    arg0:SetSubMenuBrake(false)
    arg0:GetSoloClearBonus(ClearBossId)
    if arg0:IsCompleteEvent(4092) == true then
        arg0:SetEventFlag(4047, false)
        arg0:SetEventFlag(4000, false)
        arg0:SetEventFlag(4092, false)
    end
    arg0:LeaveSession()
    print("SoloBlockClear end")
end

function Check_BlockClearAnim(arg0, _)
    arg0:ChrFadeOut(LOCAL_PLAYER, 2, 1)
    return true
end

function BlockClearAnim(arg0, _)
    print("BlockClearAnim begin")
    arg0:LuaCallStart(4050, 20)
    arg0:StopPlayer()
    print("BlockClearAnim end")
end

function BlockClearSynchroAnime(arg0, arg1)
    if arg1:IsNetMessage() == true then
        print("BlockClearSynchroAnime Net begin")
        arg0:ChrFadeOut(arg1:GetPlayID() + NET_PLAYER, 1.5, 1)
        arg0:EnableLogic(arg1:GetPlayID() + NET_PLAYER, false)
        print("BlockClearSynchroAnime Net end")
        return
    else
        print("BlockClearSynchroAnime begin")
        arg0:NotNetMessage_begin()
        arg0:RepeatMessage_begin()
        arg0:OnKeyTime2(4050, "BlockClearAnim_1", 2, 0, 0, once)
        arg0:RepeatMessage_end()
        arg0:NotNetMessage_end()
        print("BlockClearSynchroAnime end")
    end
end

function BlockClearAnim_1(arg0, _)
    print("BlockClearAnim_1 begin")
    arg0:LuaCallStart(4050, 30)
    print("BlockClearAnim_1 end")
end

function BlockClearSynchroInvalid(arg0, arg1)
    if arg1:IsNetMessage() == true then
        print("BlockClearSynchroInvalid Net begin")
        InvalidCharactor(arg0, arg1:GetPlayID() + NET_PLAYER)
        print("BlockClearSynchroInvalid Net end")
        return
    else
        print("BlockClearSynchroInvalid begin")
        arg0:SetDrawEnable(LOCAL_PLAYER, false)
        print("BlockClearSynchroInvalid end")
    end
end

function MediumBossDestroy(arg0, arg1)
    print("MediumBossDestroy begin")
    if arg1:IsNetMessage() == true then
        return
    elseif arg0:GetTempSummonParam() > SUMMONPARAM_TYPE_None then
        return
    end
    arg0:ClearBossGauge()
    if arg0:IsLivePlayer() == true then
        arg0:SetTextEffect(TEXT_TYPE_KillDemon)
    elseif arg0:IsGreyGhost() == true then
        arg0:SetTextEffect(TEXT_TYPE_KillDemon)
    elseif arg0:IsWhiteGhost() == true then
        arg0:SetTextEffect(TEXT_TYPE_KillDemon)
    elseif arg0:IsBlackGhost() == true or arg0:IsIntruder() == true then
        arg0:SetTextEffect(TEXT_TYPE_KillDemon)
    end
    print("MediumBossDestroy end")
end

function OnEvent_4001(arg0, arg1)
    if arg1:IsNetMessage() == true then
        return
    else
        arg0:ActionEnd(LOCAL_PLAYER)
    end
end

function OnEvent_4002(arg0, arg1)
    if arg1:IsNetMessage() == true then
        return
    elseif arg0:IsAction(LOCAL_PLAYER, 0) == false then
        arg0:SetEventCommand(LOCAL_PLAYER, 2)
    else
        arg0:SetEventCommand(LOCAL_PLAYER, 4)
    end
end

function OnEvent_4003(arg0, arg1)
    if arg1:IsNetMessage() == true then
        return
    elseif arg0:IsAction(LOCAL_PLAYER, 1) == false then
        arg0:SetEventCommand(LOCAL_PLAYER, 3)
    else
        arg0:SetEventCommand(LOCAL_PLAYER, 5)
    end
end

function OnEvent_4004(arg0, arg1)
    if arg1:IsNetMessage() == true then
        return
    else
        print("OnEvent_4004 begin")
        arg0:AddActionCount(LOCAL_PLAYER, 4)
        print("OnEvent_4004 end")
    end
end

function OnEvent_4005(arg0, arg1)
    if arg1:IsNetMessage() == true then
        return
    else
        print("OnEvent_4005 begin")
        arg0:SubActionCount(LOCAL_PLAYER, 5)
        print("OnEvent_4005 end")
    end
end

function EventMenuBrake(arg0, arg1)
    if arg1:IsNetMessage() == true then
        return
    else
        arg0:CloseMenu()
        arg0:SetMenuBrake()
    end
end

function EventMenuClose(arg0, arg1)
    if arg1:IsNetMessage() == true then
        return
    else
        arg0:CloseMenu()
    end
end

function LadderDown(arg0, _)
    arg0:CloseMenu()
    arg0:SetMenuBrake()
end

function Luafunc_PlaySynchroAnimation(arg0, arg1, arg2)
    print("Luafunc_PlaySynchroAnimation begin")
    if arg1:IsNetMessage() == true then
        arg0:PlayAnimation(arg1:GetPlayID() + NET_PLAYER, arg2)
        print("Luafunc_PlaySynchroAnimation return true")
        return true
    else
        arg0:PlayAnimation(LOCAL_PLAYER, arg2)
        print("Luafunc_PlaySynchroAnimation return false")
        return false
    end
end

function Luafunc_PlaySynchroAnimation_forSummon(arg0, arg1, arg2)
    print("Luafunc_PlaySynchroAnimation_forSummon begin")
    if arg1:IsNetMessage() == true then
        if arg0:IsAppearancePlayer(arg1:GetPlayID() + NET_PLAYER) == false then
            arg0:PlayAnimation(arg1:GetPlayID() + NET_PLAYER, arg2)
            print("Luafunc_PlaySynchroAnimation_forSummon return true")
        end
        return true
    else
        arg0:PlayAnimation(LOCAL_PLAYER, arg2)
        print("Luafunc_PlaySynchroAnimation_forSummon return false")
        return false
    end
end

function Luafunc_ForcePlaySynchroAnimation(arg0, arg1, arg2)
    print("Luafunc_ForcePlaySynchroAnimation begin")
    if arg1:IsNetMessage() == true then
        arg0:ForcePlayAnimation(arg1:GetPlayID() + NET_PLAYER, arg2)
        print("Luafunc_ForcePlaySynchroAnimation return true")
        return true
    else
        arg0:ForcePlayAnimation(LOCAL_PLAYER, arg2)
        print("Luafunc_ForcePlaySynchroAnimation return false")
        return false
    end
end

function OnEvent_4010_1(arg0, arg1)
    print("OnEvent_4010_1 begin")
    if Luafunc_PlaySynchroAnimation(arg0, arg1, ANIMEID_PICK) == true then
        print("return true ")
        print("OnEvent_4010_1 end")
        return true
    else
        print("return false ")
        print("OnEvent_4010_1 end")
        return false
    end
end

function OnEvent_4010_2(arg0, arg1)
    print("OnEvent_4010_2 begin")
    if Luafunc_ForcePlaySynchroAnimation(arg0, arg1, ANIMEID_PICK) == true then
        print("return true ")
        print("OnEvent_4010_2 end")
        return true
    else
        print("return false ")
        print("OnEvent_4010_2 end")
        return false
    end
end

function OnEvent_4010_11(arg0, arg1)
    print("OnEvent_4010_11 begin")
    if Luafunc_PlaySynchroAnimation(arg0, arg1, ANIMEID_COFFER_PICK) == true then
        print("return true ")
        print("OnEvent_4010_11 end")
        return true
    else
        print("return false ")
        print("OnEvent_4010_11 end")
        return false
    end
end

function OnEvent_4010_12(arg0, arg1)
    print("OnEvent_4010_12 begin")
    if Luafunc_ForcePlaySynchroAnimation(arg0, arg1, ANIMEID_COFFER_PICK) == true then
        print("return true ")
        print("OnEvent_4010_12 end")
        return true
    else
        print("return false ")
        print("OnEvent_4010_12 end")
        return false
    end
end

function OnEvent_4012(arg0, arg1)
    print("OnEvent_4012 begin")
    if Luafunc_PlaySynchroAnimation(arg0, arg1, ANIMEID_WALK) == true then
        return
    else
        print("OnEvent_4012 end")
    end
end

function OnEvent_4013(arg0, arg1)
    print("OnEvent_4013 begin")
    if Luafunc_PlaySynchroAnimation(arg0, arg1, arg1:GetParam3()) == true then
        print("return true ")
        print("OnEvent_4013 end")
        return true
    else
        print("return false ")
        print("OnEvent_4013 end")
        return false
    end
end

function OnEvent_4014(arg0, arg1)
    print("OnEvent_4014 begin")
    if Luafunc_PlaySynchroAnimation_forSummon(arg0, arg1, arg1:GetParam3()) == true then
        print("return true ")
        print("OnEvent_4014 end")
        return true
    else
        print("return false ")
        print("OnEvent_4014 end")
    end
end

function SynchroAnim_4013(arg0, arg1)
    print("SynchroAnim_4013 begin")
    local f89_local0 = arg1:GetParam2()
    local f89_local1 = arg1:GetParam3()
    print("Target :", f89_local0, " animId :", f89_local1)
    if f89_local0 >= LOCAL_PLAYER then
        Luafunc_PlaySynchroAnimation(arg0, arg1, f89_local1)
    else
        arg0:PlayAnimation(f89_local0, f89_local1)
    end
end

function SynchroAnim_4014(arg0, arg1)
    print("SynchroAnim_4014 begin")
    local f90_local0 = arg1:GetParam2()
    local f90_local1 = arg1:GetParam3()
    print("Target :", f90_local0, " animId :", f90_local1)
    if f90_local0 >= LOCAL_PLAYER then
        Luafunc_PlaySynchroAnimation_forSummon(arg0, arg1, f90_local1)
    else
        arg0:PlayAnimation(f90_local0, f90_local1)
    end
end

function OnEvent_4015(arg0, arg1)
    local f91_local0 = LOCAL_PLAYER
    if arg1:IsNetMessage() == true then
        f91_local0 = NET_PLAYER + arg1:GetPlayID()
    end
    arg0:SetSuperArmor(f91_local0, true)
end

function OnEvent_4016(arg0, arg1)
    local f92_local0 = LOCAL_PLAYER
    if arg1:IsNetMessage() == true then
        f92_local0 = NET_PLAYER + arg1:GetPlayID()
    end
    arg0:SetSuperArmor(f92_local0, false)
end

function OnEvent_4017(arg0, arg1)
    local f93_local0 = LOCAL_PLAYER
    if arg1:IsNetMessage() == true then
        f93_local0 = NET_PLAYER + arg1:GetPlayID()
    end
    arg0:EnableInvincible(f93_local0, true)
end

function OnEvent_4018(arg0, arg1)
    local f94_local0 = LOCAL_PLAYER
    if arg1:IsNetMessage() == true then
        f94_local0 = NET_PLAYER + arg1:GetPlayID()
    end
    arg0:EnableInvincible(f94_local0, false)
end

function OnEvent_4019(arg0, arg1)
    local f95_local0 = LOCAL_PLAYER
    if arg1:IsNetMessage() == true then
        f95_local0 = NET_PLAYER + arg1:GetPlayID()
    end
    arg0:DisableMapHit(f95_local0, false)
    arg0:SetDisableGravity(f95_local0, false)
    arg0:DisableMove(f95_local0, false)
end

function InvalidCharactor(arg0, arg1)
    arg0:SetDisable(arg1, true)
    arg0:CharacterAllAttachSys(arg1)
end

function ValidCharactor(arg0, arg1)
    arg0:SetDisable(arg1, false)
end

function SummonSuccess_White(_, _)
    print("SummonSuccess_White begin")
    print("SummonSuccess_White end")
end

function SummonSuccess_Black(_, _)
    print("SummonSuccess_Black begin")
    print("SummonSuccess_Black end")
end

function MissionSuccessed(arg0, _)
    print("MissionSuccessed begin")
    print("summonParam ", arg0:GetTempSummonParam())
    if arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_White then
        arg0:RecallMenuEvent(0, 140133)
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_Black then
        if arg0:IsPrevGreyGhost() == true then
            arg0:RecallMenuEvent(0, 140134)
        else
            arg0:RecallMenuEvent(0, 140135)
        end
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_FroceJoinBlack then
        local f100_local0 = arg0:GetLocalPlayerInvadeType()
        if f100_local0 == INVADE_TYPE_ForceJoinBlack then
            arg0:RecallMenuEvent(0, 140135)
        elseif f100_local0 == INVADE_TYPE_ThievesGuild then
            arg0:RecallMenuEvent(0, 141130)
        elseif f100_local0 == INVADE_TYPE_OtoutoUmbasa then
            arg0:RecallMenuEvent(0, 140139)
        end
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_DetectBlack then
        arg0:RecallMenuEvent(0, 140135)
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_InvadeNito then
        arg0:RecallMenuEvent(0, 140137)
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_Dragonewt then
        arg0:RecallMenuEvent(0, 140138)
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_InvadeBounty then
        arg0:RecallMenuEvent(0, 140139)
    elseif arg0:GetTempSummonParam() > SUMMONPARAM_TYPE_None then
        arg0:RecallMenuEvent(0, 140135)
    end
    arg0:SaveRequest_Profile()
    print("MissionSuccessed end")
end

function MissionFailed(arg0, _)
    print("MissionFailed begin")
    if arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_White then
        arg0:RecallMenuEvent(0, 140143)
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_Black then
        arg0:RecallMenuEvent(0, 140144)
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_FroceJoinBlack then
        local f101_local0 = arg0:GetLocalPlayerInvadeType()
        if f101_local0 == INVADE_TYPE_ForceJoinBlack then
            arg0:RecallMenuEvent(0, 140145)
        elseif f101_local0 == INVADE_TYPE_ThievesGuild then
            arg0:RecallMenuEvent(0, 140145)
        elseif f101_local0 == INVADE_TYPE_OtoutoUmbasa then
            arg0:RecallMenuEvent(0, 140145)
        end
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_DetectBlack then
        arg0:RecallMenuEvent(0, 140145)
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_InvadeNito then
        arg0:RecallMenuEvent(0, 140147)
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_Dragonewt then
        arg0:RecallMenuEvent(0, 140148)
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_InvadeBounty then
        arg0:RecallMenuEvent(0, 140149)
    elseif arg0:GetTempSummonParam() > SUMMONPARAM_TYPE_None then
        arg0:RecallMenuEvent(0, 140146)
    end
    arg0:RequestFullRecover()
    arg0:SaveRequest_Profile()
    print("MissionFailed end")
end

function MissionDeadFailed(arg0, _)
    print("MissionDeadFailed begin")
    if arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_White then
        arg0:RecallMenuEvent(0, 140153)
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_Black then
        arg0:RecallMenuEvent(0, 140154)
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_FroceJoinBlack then
        local f102_local0 = arg0:GetLocalPlayerInvadeType()
        if f102_local0 == INVADE_TYPE_ForceJoinBlack then
            arg0:RecallMenuEvent(0, 140155)
        elseif f102_local0 == INVADE_TYPE_ThievesGuild then
            arg0:RecallMenuEvent(0, 140155)
        elseif f102_local0 == INVADE_TYPE_OtoutoUmbasa then
            arg0:RecallMenuEvent(0, 140155)
        end
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_DetectBlack then
        arg0:RecallMenuEvent(0, 140155)
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_InvadeNito then
        arg0:RecallMenuEvent(0, 140157)
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_Dragonewt then
        arg0:RecallMenuEvent(0, 140158)
    elseif arg0:GetTempSummonParam() == SUMMONPARAM_TYPE_InvadeBounty then
        arg0:RecallMenuEvent(0, 140159)
    elseif arg0:GetTempSummonParam() > SUMMONPARAM_TYPE_None then
        arg0:RecallMenuEvent(0, 140156)
    end
    print("MissionDeadFailed end")
end

function OnEvent_Delete_SOS(arg0, _)
    print("OnEvent_Delete_SOS begin")
    arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
    arg0:AddInfomationTosBuffer(20000000)
    print("OnEvent_Delete_SOS end")
end

function OnEvent_Delete_WhiteSOS(arg0, _)
    print("OnEvent_Delete_WhiteSOS begin")
    arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
    arg0:AddInfomationTosBuffer(20000000)
    arg0:SetInfomationPriority(USER_ID_Event_SosLost_White)
    print("OnEvent_Delete_WhiteSOS end")
end

function OnEvent_Delete_BlackSOS(arg0, _)
    print("OnEvent_Delete_BlackSOS begin")
    arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
    arg0:AddInfomationTosBuffer(20000001)
    arg0:SetInfomationPriority(USER_ID_Event_SosLost_Red)
    print("OnEvent_Delete_BlackSOS end")
end

function OnEvent_Delete_ForceJoinSOS(arg0, _)
    print("OnEvent_Delete_ForceJoinSOS begin")
    arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
    arg0:AddInfomationTosBuffer(20000002)
    arg0:SetInfomationPriority(USER_ID_Event_SosLost_Black)
    print("OnEvent_Delete_ForceJoinSOS end")
end

function OnLanCutError(arg0, arg1)
    if arg0:IsCompleteEvent(4093) == true then
        return
    else
        arg0:SetEventFlag(4093, true)
        print("OnLanCutError begin")
        arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
        arg0:AddInfomationTosBuffer(20001005)
        arg0:NotNetMessage_begin()
        RegistReturnTitle(arg0, arg1)
        arg0:WARN("OnLanCutError!")
        arg0:NotNetMessage_end()
        print("OnLanCutError end")
    end
end

function OnPartyChatError(arg0, arg1)
    if arg0:IsCompleteEvent(4093) == true then
        return
    else
        arg0:SetEventFlag(4093, true)
        print("OnPartyCatError begin")
        arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
        arg0:AddInfomationTosBuffer(20001011)
        arg0:NotNetMessage_begin()
        RegistReturnTitle(arg0, arg1)
        arg0:WARN("OnPartyCatError!")
        arg0:NotNetMessage_end()
        print("OnPartyCatError end")
    end
end

function OnNpServerSignOut(arg0, arg1)
    if arg0:IsCompleteEvent(4093) == true then
        return
    else
        arg0:SetEventFlag(4093, true)
        print("OnNpServerSignOut begin")
        arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
        arg0:AddInfomationTosBuffer(20001010)
        arg0:WARN("NpSignOut Error")
        RegistReturnTitle(arg0, arg1)
        print("OnNpServerSignOut end")
    end
end

function OnP2PTimeOut(arg0, _)
    print("OnP2PTimeOut begin")
    if arg0:IsCompleteEvent(4047) == true then
        return
    end
    arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
    arg0:AddInfomationTosBuffer(20001015)
    if arg0:IsLivePlayer() == false and arg0:IsGreyGhost() == false then
        arg0:NotNetMessage_begin()
        arg0:OnKeyTime2(4046, "OnLeave_Limit", 5, 0, 1, once)
        arg0:SetEventFlag(4047, true)
        arg0:SetLoadWait()
        arg0:NotNetMessage_end()
    end
    print("OnP2PTimeOut end")
end

function OnFailedGetBlockNum(arg0, arg1)
    if arg0:IsCompleteEvent(4093) == true then
        return
    else
        arg0:SetEventFlag(4093, true)
        print("OnFailedGetBlockNum begin")
        arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
        arg0:AddInfomationTosBuffer(20001002)
        arg0:WARN("OnFailedGetBlockNum Error")
        RegistReturnTitle(arg0, arg1)
        print("OnFailedGetBlockNum end")
    end
end

function OnLeavePlayer(arg0, arg1)
    print("OnLeavePlayer begin")
    if arg0:IsCompleteEvent(4047) == true then
        return
    elseif arg0:IsCompleteEvent(4044) == true then
        arg0:SetEventFlag(4044, false)
        return
    end
    arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
    arg0:AddInfomationTimeMsgTag(20001020, TAG_IDX_leaveChara, arg1:GetParam3())
    if arg1:GetParam3() == arg0:GetLocalPlayerId() then
        arg0:NotNetMessage_begin()
        arg0:OnKeyTime2(4046, "OnLeave_Limit", 5, 0, 1, once)
        arg0:SetEventFlag(4047, true)
        arg0:SetLoadWait()
        arg0:NotNetMessage_end()
    end
    print("OnLeavePlayer end")
end

function OnGameLeave(arg0, arg1)
    if arg1:GetParam2() ~= arg0:GetLocalPlayerId() then
        print("OnGameLeave begin")
        local f113_local0 = arg1:GetParam2()
        print("LeavePlayer :", f113_local0)
        arg0:ReqularLeavePlayer(f113_local0)
        print("OnGameLeave begin")
    end
end

function OnBeKickOut(arg0, _)
    print("OnBeKickOut begin")
    if arg0:IsCompleteEvent(4047) == true then
        return
    else
        arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
        arg0:AddInfomationTosBuffer(20000420)
        arg0:OnKeyTime2(4046, "OnLeave_Limit", 5, 0, 1, once)
        arg0:SetEventFlag(4047, true)
        arg0:SetLoadWait()
        print("OnBeKickOut end")
    end
end

function OnBeThxKickOut(arg0, _)
    print("OnBeThxKickOut begin")
    if arg0:IsCompleteEvent(4047) == true then
        return
    else
        arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
        arg0:AddInfomationTosBuffer(20000421)
        arg0:OnKeyTime2(4046, "OnLeave_Limit", 5, 0, 1, once)
        arg0:SetEventFlag(4047, true)
        arg0:SetLoadWait()
        print("OnBeThxKickOut end")
    end
end

function OnKickOut(arg0, arg1)
    print("OnKickOut begin")
    if arg0:IsHost() == true then
        arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
        arg0:AddInfomationTosBuffer(20000415)
        arg0:SetEventFlag(4044, true)
    elseif arg0:GetLocalPlayerId() ~= arg1:GetParam3() then
        arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
        arg0:AddInfomationTimeMsgTag(20000425, TAG_IDX_leaveChara, arg1:GetParam3())
    end
    print("OnKickOut end")
end

function OnThxKickOut(arg0, arg1)
    print("OnThxKickOut begin")
    if arg0:IsHost() == true then
        arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
        arg0:AddInfomationTosBuffer(20000416)
        arg0:SetEventFlag(4044, true)
    elseif arg0:GetLocalPlayerId() ~= arg1:GetParam3() then
        arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
        arg0:AddInfomationTimeMsgTag(20000425, TAG_IDX_leaveChara, arg1:GetParam3())
    end
    print("OnThxKickOut end")
end

function OnLeaveMagic(arg0, arg1)
    print("OnLeaveMagic begin")
    if arg0:IsCompleteEvent(4047) == true then
        return
    else
        arg0:CustomLuaCallStart(4063, arg0:GetLocalPlayerId())
        OnLeaveMenu_Yes(arg0, arg1)
        print("OnLeaveMagic end")
    end
end

function OnForceJoinBlack(arg0, _)
    print("OnForceJoinBlack begin")
    if arg0:IsCompleteEvent(4047) == true then
        return
    else
        arg0:SetForceJoinBlackRequest()
        print("OnForceJoinBlack end")
    end
end

function OnCancelForceJoinBlack(arg0, _)
    print("OnCancelForceJoinBlack begin")
    arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
    arg0:AddInfomationTosBuffer(20000002)
    print("OnCancelForceJoinBlack end")
end

function OnFailedCreateSession(arg0, _)
    print("OnFailedCreateSession begin")
    arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
    arg0:AddInfomationTosBuffer(20001003)
    print("OnFailedCreateSession end")
end

function OnFailedJoinSession(arg0, _)
    print("OnFailedJoinSession begin")
    arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
    arg0:AddInfomationTosBuffer(20001004)
    print("OnFailedJoinSession end")
end

function OnJoinClearedRoom(arg0, _)
    print("OnJoinClearedRoom begin")
    arg0:RecallMenuEvent(0, 140070)
    print("OnJoinClearedRoom end")
end

function OnBeBlackKickOut(arg0, _)
    print("OnBeBlackKickOut begin")
    if arg0:IsWhiteGhost() == true then
        return
    else
        arg0:CustomLuaCallStart(4063, arg0:GetLocalPlayerId())
        arg0:LeaveSession()
        arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
        arg0:AddInfomationTosBuffer(20000450)
        arg0:NotNetMessage_begin()
        arg0:OnKeyTime2(4046, "OnLeave_Limit", 5, 0, 1, once)
        arg0:SetEventFlag(4047, true)
        arg0:SetLoadWait()
        arg0:NotNetMessage_end()
        print("OnBeBlackKickOut end")
    end
end

function OnRoomTimeOut(_, _)
    print("OnRoomTimeOut begin")
    print("OnRoomTimeOut end")
end

function OnSummonTimeOut(_, _)
    print("OnSummonTimeOut begin")
    print("OnSummonTimeOut end")
end

function OnBeJoinStart_White(arg0, _)
    if arg0:IsAlive(LOCAL_PLAYER) == true then
        print("OnBeJoinStart_White begin")
        arg0:RecallMenuEvent(0, 140023)
        arg0:NotNetMessage_begin()
        arg0:OnRequestMenuEnd(4059, "SummonReloadStart")
        arg0:NotNetMessage_end()
        print("OnBeJoinStart_White end")
    else
        arg0:LeaveSession()
        arg0:ResetSummonParam()
        arg0:WARN("OnBeJoinStart_White ?????????")
    end
end

function OnBeJoinStart_Black(arg0, _)
    if arg0:IsAlive(LOCAL_PLAYER) == true then
        print("OnBeJoinStart_Black begin")
        arg0:RecallMenuEvent(0, 140024)
        arg0:NotNetMessage_begin()
        arg0:OnRequestMenuEnd(4059, "SummonReloadStart")
        arg0:NotNetMessage_end()
        print("OnBeJoinStart_Black end")
    else
        arg0:LeaveSession()
        arg0:ResetSummonParam()
        arg0:WARN("OnBeJoinStart_Black ?????????")
    end
end

function OnBeJoinStart_ForceJoin(arg0, _)
    if arg0:IsAlive(LOCAL_PLAYER) == true then
        print("OnBeJoinStart_ForceJoin begin")
        arg0:RecallMenuEvent(0, 140025)
        arg0:NotNetMessage_begin()
        arg0:OnRequestMenuEnd(4059, "SummonReloadStart")
        arg0:NotNetMessage_end()
        print("OnBeJoinStart_ForceJoin end")
    else
        arg0:LeaveSession()
        arg0:ResetSummonParam()
        arg0:WARN("OnBeJoinStart_ForceJoin ?????????")
    end
end

function OnBeJoinStart_InvadeNito(arg0, _)
    if arg0:IsAlive(LOCAL_PLAYER) == true then
        print("OnBeJoinStart_InvadeNito begin")
        arg0:RecallMenuEvent(0, 140027)
        arg0:NotNetMessage_begin()
        arg0:OnRequestMenuEnd(4059, "SummonReloadStart")
        arg0:NotNetMessage_end()
        print("OnBeJoinStart_InvadeNito end")
    else
        arg0:LeaveSession()
        arg0:ResetSummonParam()
        arg0:WARN("OnBeJoinStart_InvadeNito ?????????")
    end
end

function OnBeJoinStart_Dragonewt(arg0, _)
    if arg0:IsAlive(LOCAL_PLAYER) == true then
        print("OnBeJoinStart_Dragonewt begin")
        arg0:RecallMenuEvent(0, 140028)
        arg0:NotNetMessage_begin()
        arg0:OnRequestMenuEnd(4059, "SummonReloadStart")
        arg0:NotNetMessage_end()
        print("OnBeJoinStart_Dragonewt end")
    else
        arg0:LeaveSession()
        arg0:ResetSummonParam()
        arg0:WARN("OnBeJoinStart_Dragonewt ?????????")
    end
end

function OnBeJoinStart_InvadeBounty(arg0, _)
    if arg0:IsAlive(LOCAL_PLAYER) == true then
        print("OnBeJoinStart_InvadeBounty begin")
        arg0:RecallMenuEvent(0, 140029)
        arg0:NotNetMessage_begin()
        arg0:OnRequestMenuEnd(4059, "SummonReloadStart")
        arg0:NotNetMessage_end()
        print("OnBeJoinStart_InvadeBounty end")
    else
        arg0:LeaveSession()
        arg0:ResetSummonParam()
        arg0:WARN("OnBeJoinStart_InvadeBounty ?????????")
    end
end

function OnBeJoinStart_Coliseum(arg0, _)
    if arg0:IsAlive(LOCAL_PLAYER) == true then
        print("OnBeJoinStart_Coliseum begin")
        arg0:RecallMenuEvent(0, 150021)
        arg0:NotNetMessage_begin()
        arg0:OnRequestMenuEnd(4059, "SummonReloadStart")
        arg0:NotNetMessage_end()
        print("OnBeJoinStart_Coliseum end")
    else
        arg0:LeaveSession()
        arg0:ResetSummonParam()
        arg0:WARN("OnBeJoinStart_Coliseum ?????????")
    end
end

function OnBeJoinStart_Detect(arg0, _)
    if arg0:IsAlive(LOCAL_PLAYER) == true then
        print("OnBeJoinStart_Detect begin")
        arg0:RecallMenuEvent(0, 140025)
        arg0:NotNetMessage_begin()
        arg0:OnRequestMenuEnd(4059, "SummonReloadStart")
        arg0:NotNetMessage_end()
        print("OnBeJoinStart_Detect end")
    else
        arg0:LeaveSession()
        arg0:ResetSummonParam()
        arg0:WARN("OnBeJoinStart_Detect ?????????")
    end
end

function OnBeJoinStart_WhiteRescue(arg0, _)
    if arg0:IsAlive(LOCAL_PLAYER) == true then
        print("OnBeJoinStart_WhiteRescue begin")
        arg0:RecallMenuEvent(0, 140023)
        arg0:NotNetMessage_begin()
        arg0:OnRequestMenuEnd(4059, "SummonReloadStart")
        arg0:NotNetMessage_end()
        print("OnBeJoinStart_WhiteRescue end")
    else
        arg0:LeaveSession()
        arg0:ResetSummonParam()
        arg0:WARN("OnBeJoinStart_WhiteRescue ?????????")
    end
end

function OnBeJoinStart_BlackRescue(arg0, _)
    if arg0:IsAlive(LOCAL_PLAYER) == true then
        print("OnBeJoinStart_BlackRescue begin")
        arg0:RecallMenuEvent(0, 140025)
        arg0:NotNetMessage_begin()
        arg0:OnRequestMenuEnd(4059, "SummonReloadStart")
        arg0:NotNetMessage_end()
        print("OnBeJoinStart_BlackRescue end")
    else
        arg0:LeaveSession()
        arg0:ResetSummonParam()
        arg0:WARN("OnBeJoinStart_BlackRescue ?????????")
    end
end

function OnBeJoinStart_ForceSummon(arg0, _)
    if arg0:IsAlive(LOCAL_PLAYER) == true then
        print("OnBeJoinStart_ForceSummon begin")
        arg0:RecallMenuEvent(0, 140026)
        arg0:NotNetMessage_begin()
        arg0:OnRequestMenuEnd(4059, "ForceSummonReloadStart")
        arg0:NotNetMessage_end()
        print("OnBeJoinStart_ForceSummon end")
    else
        arg0:LeaveSession()
        arg0:ResetSummonParam()
        arg0:WARN("OnBeJoinStart_ForceSummon ?????????")
    end
end

function SummonReloadStart(arg0, _)
    print("SummonReloadStart begin")
    if arg0:HavePartyMember() == true then
        if arg0:IsAlive(LOCAL_PLAYER) == true then
            arg0:SummonedMapReload()
        else
            arg0:LeaveSession()
            arg0:ResetSummonParam()
            arg0:WARN("SummonReloadStart ???[???L??????")
        end
    elseif arg0:IsAlive(LOCAL_PLAYER) == false then
        arg0:ResetSummonParam()
        arg0:WARN("SummonReloadStart ???[????????????")
    end
    print("SummonReloadStart end")
end

function ForceSummonReloadStart(arg0, _)
    print("ForceSummonReloadStart begin")
    if arg0:HavePartyMember() == true then
        if arg0:IsAlive(LOCAL_PLAYER) == true then
            arg0:RequestFullRecover()
            arg0:SummonedMapReload()
        else
            arg0:LeaveSession()
            arg0:ResetSummonParam()
            arg0:WARN("ForceSummonReloadStart ???[???L??????")
        end
    elseif arg0:IsAlive(LOCAL_PLAYER) == false then
        arg0:ResetSummonParam()
        arg0:WARN("ForceSummonReloadStart ???[????????????")
    end
    print("ForceSummonReloadStart end")
end

function OnJoinMutiplay(_, _)
    print("OnJoinMutiplay begin")
    print("OnJoinMutiplay end")
end

function JoinSession_White(arg0, _)
    print("JoinSession_White begin")
    arg0:RecallMenuEvent(0, 140013)
    print("JoinSession_White end")
end

function JoinSession_Black(arg0, _)
    print("JoinSession_Black begin")
    arg0:RecallMenuEvent(0, 140014)
    print("JoinSession_Black end")
end

function JoinSession_ForceJoin(arg0, _)
    print("JoinSession_ForceJoin begin")
    arg0:RecallMenuEvent(0, 140015)
    print("JoinSession_ForceJoin end")
end

function JoinSession_Detect(arg0, _)
    print("JoinSession_Detect begin")
    arg0:RecallMenuEvent(0, 9602)
    print("JoinSession_Detect end")
end

function JoinSession_InvadeNito(arg0, _)
    print("JoinSession_InvadeNito begin")
    arg0:RecallMenuEvent(0, 140017)
    print("JoinSession_InvadeNito end")
end

function JoinSession_Dragonewt(arg0, _)
    print("JoinSession_Dragonewt begin")
    arg0:RecallMenuEvent(0, 140018)
    print("JoinSession_Dragonewt end")
end

function JoinSession_InvadeBounty(arg0, _)
    print("JoinSession_InvadeBounty begin")
    arg0:RecallMenuEvent(0, 140019)
    print("JoinSession_InvadeBounty end")
end

function JoinSession_Coliseum(arg0, _)
    print("JoinSession_Coliseum begin")
    arg0:RecallMenuEvent(0, 150020)
    print("JoinSession_Coliseum end")
end

function JoinSession_ForceSummon(arg0, _)
    print("JoinSession_ForceSummon begin")
    arg0:RecallMenuEvent(0, 140016)
    print("JoinSession_ForceSummon end")
end

function OnEvent_Call_SOS(arg0, _)
    print("OnEvent_Call_SOS begin")
    arg0:LuaCallStartPlus(4058, 1, arg0:GetLocalPlayerId())
    print("OnEvent_Call_SOS end")
end

function OnEvent_Call_BlackSOS(arg0, _)
    print("OnEvent_Call_BlackSOS begin")
    arg0:LuaCallStartPlus(4058, 2, arg0:GetLocalPlayerId())
    print("OnEvent_Call_BlackSOS end")
end

function OnEvent_Call_DragonewtSOS(arg0, _)
    print("OnEvent_Call_DragonewtSOS begin")
    arg0:LuaCallStartPlus(4058, 3, arg0:GetLocalPlayerId())
    print("OnEvent_Call_DragonewtSOS end")
end

function Call_WhiteSos(arg0, _)
    print("Call_WhiteSos begin")
    arg0:RecallMenuEvent(0, 140010)
    print("Call_WhiteSos end")
end

function Call_BlackSos(arg0, _)
    print("Call_BlackSos begin")
    arg0:RecallMenuEvent(0, 140011)
    print("Call_BlackSos end")
end

function Call_Dragonewt(arg0, _)
    print("Call_Dragonewt begin")
    arg0:RecallMenuEvent(0, 140012)
    print("Call_Dragonewt end")
end

function OnEvent_SendSosSign_Dummy(_, _)
end

function OnEvent_SendSoulSign_ForceJoin(arg0, _)
    print("OnEvent_SendSoulSign_ForceJoin begin")
    arg0:RecallMenuEvent(0, 140005)
    print("OnEvent_SendSoulSign_ForceJoin end")
end

function OnEvent_SendSoulSign_InvaderNito(arg0, _)
    print("OnEvent_SendSoulSign_InvaderNito begin")
    arg0:RecallMenuEvent(0, 140006)
    arg0:SetMiniBlockIndex()
    arg0:SetSosSignPos()
    print("OnEvent_SendSoulSign_InvaderNito end")
end

function OnEvent_SendSosSign_InvadeBounty(arg0, _)
    print("OnEvent_SendSosSign_InvadeBounty begin")
    arg0:RecallMenuEvent(0, 141005)
    print("OnEvent_SendSosSign_InvadeBounty end")
end

function OnEvent_SendSosSign_Coliseum(arg0, _)
    print("OnEvent_SendSosSign_Coliseum begin")
    arg0:RecallMenuEvent(0, 141005)
    print("OnEvent_SendSosSign_Coliseum end")
end

function OnReviveMagic(arg0, _)
    print("OnReviveMagic begin")
    if arg0:IsBlackGhost() == true then
        return
    elseif arg0:IsWhiteGhost() == true then
        arg0:LuaCallStart(4055, 1)
    end
    arg0:CustomLuaCallStart(4063, arg0:GetLocalPlayerId())
    arg0:LeaveSession()
    arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
    arg0:AddInfomationTosBuffer(20000445)
    arg0:NotNetMessage_begin()
    arg0:OnKeyTime2(4046, "OnReviveMagic_1", 5, 0, 1, once)
    arg0:SetEventFlag(4047, true)
    arg0:SetLoadWait()
    arg0:NotNetMessage_end()
    print("OnReviveMagic end")
end

function OnReviveMagic_1(arg0, _)
    print("OnReviveMagic_1 begin")
    arg0:SetAliveMotion(true)
    arg0:RequestFullRecover()
    arg0:SetFlagInitState(2)
    arg0:EraseEventSpecialEffect(LOCAL_PLAYER, 101)
    arg0:SetSosSignWarp()
    arg0:SetDefaultMapUid(-1)
    arg0:RevivePlayerNext()
    arg0:WarpNextStageKick()
    print("OnReviveMagic_1 end")
end

function OnSpEffectRevive(arg0, _)
    print("OnSpEffectRevive begin")
    arg0:RevivePlayer()
    arg0:SetTextEffect(TEXT_TYPE_Revival)
    print("OnSpEffectRevive end")
end

function OnLeaveMenu_Yes(arg0, _)
    print("OnLeaveMenu_Yes begin")
    if arg0:IsCompleteEvent(4047) == true then
        return
    end
    arg0:SetLoadWait()
    if arg0:IsWhiteGhost() == true then
        arg0:LuaCallStartPlus(4046, 1, arg0:GetLocalPlayerId())
    elseif arg0:IsBlackGhost() == true or arg0:IsIntruder() == true then
        arg0:LuaCallStartPlus(4046, 2, arg0:GetLocalPlayerId())
        if arg0:GetTempSummonParam() > SUMMONPARAM_TYPE_None then
            arg0:LuaCallStartPlus(4046, 3, arg0:GetLocalPlayerId())
        else
        end
    end
    arg0:LeaveSession()
    if arg0:IsLivePlayer() == true then
        print("OnLeaveMenu_Yes return end")
        return
    else
        arg0:SetEventFlag(4047, true)
        arg0:NotNetMessage_begin()
        arg0:OnKeyTime2(4046, "OnLeave_Limit", 5, 0, 1, once)
        arg0:NotNetMessage_end()
        print("OnLeaveMenu_Yes end")
    end
end

function LeaveMessage(arg0, arg1)
    print("LeaveMessage begin")
    if arg0:GetLocalPlayerId() == arg1:GetParam3() then
        arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
        arg0:AddInfomationTosBuffer(20000430)
    else
        arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
        arg0:AddInfomationTimeMsgTag(20000435, TAG_IDX_leaveChara, arg1:GetParam3())
    end
    print("LeaveMessage end")
end

function OnLeave_Limit(arg0, _)
    print("OnLeave_Limit begin")
    if arg0:IsAlive(LOCAL_PLAYER) == true then
        arg0:SetFlagInitState(2)
        arg0:SetSosSignWarp()
        arg0:SetDefaultMapUid(-1)
        arg0:WarpNextStageKick()
        arg0:SetChrTypeDataGreyNext()
    end
    print("OnLeave_Limit end")
end

function OnRoomDisappeared(arg0, _)
    print("OnRoomDisappeared begin")
    if arg0:IsCompleteEvent(4047) == true then
        return
    end
    arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
    arg0:AddInfomationTosBuffer(20001000)
    if arg0:IsLivePlayer() == false and arg0:IsGreyGhost() == false then
        arg0:NotNetMessage_begin()
        arg0:OnKeyTime2(4046, "OnLeave_Limit", 5, 0, 1, once)
        arg0:SetEventFlag(4047, true)
        arg0:SetLoadWait()
        arg0:SetFlagInitState(2)
        arg0:NotNetMessage_end()
    end
    print("OnRoomDisappeared end")
end

function SummonInfoMsg_White(arg0, arg1)
    if arg1:IsNetMessage() == true then
        if arg0:IsClient() == false then
            if arg0:EventTagInsertString_forPlayerNo(TAG_IDX_joinChara, arg1:GetParam3()) == true then
                arg0:RecallMenuEvent(0, 140030)
            else
                arg0:WARN("?S?[?X?g???ï??????????")
            end
        elseif arg0:EventTagInsertString_forPlayerNo(TAG_IDX_joinChara, arg1:GetParam3()) == true then
            arg0:RecallMenuEvent(0, 140043)
        else
            arg0:WARN("?z?X?g???ï??????????")
        end
    elseif arg0:EventTagInsertString_forPlayerNo(TAG_IDX_liveChara, arg0:GetHostPlayerNo()) == true then
        arg0:RecallMenuEvent(0, 140033)
    end
end

function SummonInfoMsg_Black(arg0, arg1)
    if arg1:IsNetMessage() == true then
        if arg0:IsClient() == false then
            if arg0:EventTagInsertString_forPlayerNo(TAG_IDX_joinChara, arg1:GetParam3()) == true then
                arg0:RecallMenuEvent(0, 140031)
            end
        elseif arg0:EventTagInsertString_forPlayerNo(TAG_IDX_joinChara, arg1:GetParam3()) == true then
            arg0:RecallMenuEvent(0, 140044)
        end
    elseif arg0:EventTagInsertString_forPlayerNo(TAG_IDX_liveChara, arg0:GetHostPlayerNo()) == true then
        arg0:RecallMenuEvent(0, 140034)
    end
end

function SummonInfoMsg_ForceJoinBlack(arg0, arg1)
    if arg1:IsNetMessage() == true then
        if arg0:IsGameClient() == false then
            if arg0:EventTagInsertString_forPlayerNo(TAG_IDX_joinChara, arg1:GetParam3()) == true then
                arg0:RecallMenuEvent(1, 140032)
            end
        elseif arg0:EventTagInsertString_forPlayerNo(TAG_IDX_joinChara, arg1:GetParam3()) == true then
            arg0:RecallMenuEvent(1, 140045)
        end
    elseif arg0:EventTagInsertString_forPlayerNo(TAG_IDX_liveChara, arg0:GetHostPlayerNo()) == true then
        arg0:RecallMenuEvent(1, 140035)
    else
        arg0:RecallMenuEvent(1, 140035)
    end
end

function SummonInfoMsg_ForceSummonBlack(arg0, arg1)
    if arg1:IsNetMessage() == true then
        if arg0:IsClient() == false then
            if arg0:EventTagInsertString_forPlayerNo(TAG_IDX_joinChara, arg1:GetParam3()) == true then
                arg0:RecallMenuEvent(1, 140046)
            end
        elseif arg0:EventTagInsertString_forPlayerNo(TAG_IDX_joinChara, arg1:GetParam3()) == true then
            arg0:RecallMenuEvent(1, 140046)
        end
    elseif arg0:EventTagInsertString_forPlayerNo(TAG_IDX_liveChara, arg0:GetHostPlayerNo()) == true then
        arg0:RecallMenuEvent(1, 140036)
    end
end

function SummonInfoMsg_InvadeNito(arg0, arg1)
    if arg1:IsNetMessage() == true then
        if arg0:IsClient() == false then
            if arg0:EventTagInsertString_forPlayerNo(TAG_IDX_joinChara, arg1:GetParam3()) == true then
                arg0:RecallMenuEvent(1, 140047)
            end
        elseif arg0:EventTagInsertString_forPlayerNo(TAG_IDX_joinChara, arg1:GetParam3()) == true then
            arg0:RecallMenuEvent(1, 140047)
        end
    elseif arg0:EventTagInsertString_forPlayerNo(TAG_IDX_liveChara, arg0:GetHostPlayerNo()) == true then
        arg0:RecallMenuEvent(1, 140037)
    end
end

function SummonInfoMsg_Dragonewt(arg0, arg1)
    if arg1:IsNetMessage() == true then
        if arg0:IsClient() == false then
            if arg0:EventTagInsertString_forPlayerNo(TAG_IDX_joinChara, arg1:GetParam3()) == true then
                arg0:RecallMenuEvent(1, 140048)
            end
        elseif arg0:EventTagInsertString_forPlayerNo(TAG_IDX_joinChara, arg1:GetParam3()) == true then
            arg0:RecallMenuEvent(1, 140048)
        end
    elseif arg0:EventTagInsertString_forPlayerNo(TAG_IDX_liveChara, arg0:GetHostPlayerNo()) == true then
        arg0:RecallMenuEvent(1, 140038)
    end
end

function SummonInfoMsg_InvadeBounty(arg0, arg1)
    if arg1:IsNetMessage() == true then
        if arg0:IsClient() == false then
            if arg0:EventTagInsertString_forPlayerNo(TAG_IDX_joinChara, arg1:GetParam3()) == true then
                arg0:RecallMenuEvent(1, 140049)
            end
        elseif arg0:EventTagInsertString_forPlayerNo(TAG_IDX_joinChara, arg1:GetParam3()) == true then
            arg0:RecallMenuEvent(1, 140049)
        end
    elseif arg0:EventTagInsertString_forPlayerNo(TAG_IDX_liveChara, arg0:GetHostPlayerNo()) == true then
        arg0:RecallMenuEvent(1, 140039)
    else
        arg0:RecallMenuEvent(1, 140039)
    end
end

function SummonInfoMsg_Coliseum(arg0, arg1)
    if arg1:IsNetMessage() == true then
        if arg0:IsGameClient() == false then
            if arg0:EventTagInsertString_forPlayerNo(TAG_IDX_joinChara, arg1:GetParam3()) == true then
                arg0:RecallMenuEvent(1, 150011)
            end
        elseif arg0:EventTagInsertString_forPlayerNo(TAG_IDX_joinChara, arg1:GetParam3()) == true then
            arg0:RecallMenuEvent(1, 150011)
        end
    elseif arg0:EventTagInsertString_forPlayerNo(TAG_IDX_liveChara, arg0:GetHostPlayerNo()) == true then
        arg0:RecallMenuEvent(1, 150022)
    else
        arg0:RecallMenuEvent(1, 150022)
    end
end

function SummonSuccess(arg0, arg1)
    arg0:SummonSuccess(arg1)
end

function LiveSide_SummonTimeOut(arg0, _)
    print("LiveSide_SummonTimeOut begin")
    arg0:InfomationMenu(INFOMENU_TYPE_LIST, -1, 0, -1, 1)
    arg0:AddInfomationTosBuffer(20000100)
    print("LiveSide_SummonTimeOut end")
end

function ReportBossArea(arg0, arg1)
    print("ReportBossArea begin")
    if arg1:IsNetMessage() == true then
        local f178_local0 = arg0:GetTempSummonParam()
        if f178_local0 == SUMMONPARAM_TYPE_White then
            arg0:NotNetMessage_begin()
            arg0:RepeatMessage_begin()
            arg0:OnSelectMenu(4061, "MenuClose", 9500, 1, 6, -1, 3, once)
            arg0:RepeatMessage_end()
            arg0:NotNetMessage_end()
        elseif f178_local0 == SUMMONPARAM_TYPE_Black then
            Failed_BossAreaMission(arg0, arg1)
        elseif f178_local0 == SUMMONPARAM_TYPE_FroceJoinBlack then
            Failed_BossAreaMission(arg0, arg1)
        elseif f178_local0 == SUMMONPARAM_TYPE_DetectBlack then
            Failed_BossAreaMission(arg0, arg1)
        elseif f178_local0 == SUMMONPARAM_TYPE_InvadeNito then
            Failed_BossAreaMission(arg0, arg1)
        elseif f178_local0 == SUMMONPARAM_TYPE_Dragonewt then
            Failed_BossAreaMission(arg0, arg1)
        elseif f178_local0 == SUMMONPARAM_TYPE_InvadeBounty then
            Failed_BossAreaMission(arg0, arg1)
        end
    else
        print("?{?X?????N?????m???????")
    end
    print("ReportBossArea end")
end

function Failed_BossAreaMission(arg0, arg1)
    print("Failed_BossAreaMission begin")
    if arg0:IsCompleteEvent(4047) == false then
        arg0:ClearBossGauge()
        MissionFailed(arg0, arg1)
        arg0:SetEventFlag(4047, true)
        arg0:SetLoadWait()
        arg0:SetEventFlag(4000, true)
        arg0:LeaveSession()
        arg0:NotNetMessage_begin()
        arg0:OnKeyTime2(4045, "Failed_BossAreaMission_LeaveMap", 5, 0, 0, once)
        arg0:NotNetMessage_end()
        if arg0:IsBlackGhost() == true then
            arg0:RepeatMessage_begin()
            arg0:NotNetMessage_begin()
            arg0:OnRegistFunc(4050, "Check_BlockClearAnim", "BlockClearAnim", 20, once)
            arg0:NotNetMessage_end()
            arg0:RepeatMessage_end()
        end
    end
    print("Failed_BossAreaMission end")
end

function Failed_BossAreaMission_LeaveMap(arg0, _)
    print("Failed_BossAreaMission_LeaveMap begin")
    arg0:SetFlagInitState(2)
    arg0:SetSosSignWarp()
    arg0:SetDefaultMapUid(-1)
    arg0:WarpNextStageKick()
    arg0:SetChrTypeDataGreyNext()
    print("Failed_BossAreaMission_LeaveMap end")
end

function OnEvent_4034(arg0, _)
    print("OnEvent_4034 begin")
    if arg0:IsClient() == false then
        arg0:SaveRequest_Profile()
        if arg0:GetCurrentMapAreaNo() == 99 then
            print("?e?X?g?}?b?v????}???`?????????")
        else
            arg0:SetMultiWallMapUid()
            local f181_local0 = arg0:GetMultiWallNum()
            print("wallNum ", f181_local0)
            if f181_local0 > 0 then
                for , f181_local0, 1 - 1 do
                    local f181_local3 = {f181_local4, f181_local5, f181_local6, f181_local7, f181_local8, f181_local9, f181_local10, f181_local11, f181_local12, f181_local13, f181_local14}
                    local f181_local4 = 1994
                    local f181_local5 = 1996
                    local f181_local6 = 1998
                    local f181_local7 = 1988
                    local f181_local8 = 1986
                    local f181_local9 = 1984
                    local f181_local10 = 1982
                    local f181_local11 = 1980
                    local f181_local12 = 1978
                    local f181_local13 = 1976
                    local f181_local14 = 1974
                    Lua_MultiWall(arg0, arg0:CalcGetMultiWallEntityId(f181_local3[f181_local2]))
                end
            end
        end
    end
    print("OnEvent_4034 end")
end

function Lua_MultiWall(arg0, arg1)
    print("?}???`?????@??ON")
    local f182_local0 = arg1 + 1
    print("?}???`??ID: ", arg1)
    print("?}???`??SFX?@ID:", f182_local0)
    arg0:SetColiEnable(arg1, true)
    arg0:SetDrawEnable(arg1, true)
    arg0:ValidSfx(f182_local0)
end

function OnEvent_4035(arg0, _)
    print("OnEvent_4035 begin")
    if arg0:IsClient() == false then
        arg0:SaveRequest_Profile()
        if arg0:GetCurrentMapAreaNo() == 99 then
            print("?e?X?g?}?b?v????}???`?????????")
        else
            local f183_local0 = arg0:GetMultiWallNum()
            print("wallNum ", f183_local0)
            if f183_local0 > 0 and arg0:CalcGetMultiWallEntityId(0) > 0 then
                for , f183_local0, 1 - 1 do
                    local f183_local3 = {f183_local4, f183_local5, f183_local6, f183_local7, f183_local8, f183_local9, f183_local10, f183_local11, f183_local12, f183_local13, f183_local14}
                    local f183_local4 = 1994
                    local f183_local5 = 1996
                    local f183_local6 = 1998
                    local f183_local7 = 1988
                    local f183_local8 = 1986
                    local f183_local9 = 1984
                    local f183_local10 = 1982
                    local f183_local11 = 1980
                    local f183_local12 = 1978
                    local f183_local13 = 1976
                    local f183_local14 = 1974
                    Lua_InvalidMultiWall(arg0, arg0:CalcGetMultiWallEntityId(f183_local3[f183_local2]))
                end
            end
        end
    end
    print("OnEvent_4035 end")
end

function Lua_InvalidMultiWall(arg0, arg1)
    print("?}???`?????@??OFF")
    local f184_local0 = arg1 + 1
    print("?}???`??ID: ", arg1)
    print("?}???`??SFX?@ID:", f184_local0)
    arg0:SetColiEnable(arg1, false)
    arg0:SetDrawEnable(arg1, false)
    arg0:InvalidSfx(f184_local0, true)
end

function WhiteReviveCount(arg0, _)
    print("WhiteReviveCount begin")
    if arg0:IsClient() == false then
        print("WhiteReviveCount AddQWC AddHelpWhiteCount")
        arg0:AddHelpWhiteGhost()
    end
    print("WhiteReviveCount end")
end

function dummy(_, _)
end

function MenuClose(arg0, _)
    print("MenuClose begin")
    arg0:CloseGenDialog()
    print("MenuClose end")
end

function RegistReturnTitle(arg0, _)
    print("RegistReturnTitle begin")
    arg0:SaveRequest()
    arg0:StopPlayer()
    arg0:SetEventFlag(4047, true)
    arg0:SetLoadWait()
    arg0:NotNetMessage_begin()
    arg0:RepeatMessage_begin()
    arg0:OnKeyTime2(4062, "ReturnTitle_wait", 0.5, 0, 20, once)
    arg0:RepeatMessage_end()
    arg0:NotNetMessage_end()
    print("RegistReturnTitle end")
end

function ReturnTitle_wait(arg0, _)
    arg0:NotNetMessage_begin()
    arg0:RepeatMessage_begin()
    arg0:OnRegistFunc(4062, "Check_ReturnTitle", "OnReturnTitle", 1, once)
    arg0:RepeatMessage_end()
    arg0:NotNetMessage_end()
end

function Check_ReturnTitle(arg0)
    if arg0:IsShowMenu_InfoMenu() == true then
        return false
    else
        return true
    end
end

function OnReturnTitle(arg0, _)
    print("OnReturnTitle begin")
    arg0:ReturnMapSelect()
    print("OnReturnTitle end")
end

function OnEnterRideObj(arg0, arg1)
    if arg1:IsNetMessage() == true then
        print("OnEnterRideObj begin")
        local f192_local0 = arg1:GetParam2()
        local f192_local1 = arg1:GetParam3()
        print("obj :", f192_local0, " sysidx :", f192_local1)
        arg0:SetSyncRideObjInfo(arg1:GetPlayID() + NET_PLAYER, f192_local0, f192_local1)
        print("OnEnterRideObj end")
    end
end

function OnLeaveRideObj(arg0, arg1)
    if arg1:IsNetMessage() == true then
        print("OnLeaveRideObj begin")
        arg0:ResetSyncRideObjInfo(arg1:GetPlayID() + NET_PLAYER)
        print("OnLeaveRideObj end")
    end
end

function Lua_MultiDoping(arg0, arg1)
    local f194_local0 = arg0:GetWhiteGhostCount()
    if f194_local0 == 0 then
        print("No Doping")
    end
    if f194_local0 == 1 then
        print("Doping Lv 1 ", arg1)
        arg0:SetEventSpecialEffect_2(arg1, 7500)
    end
    if f194_local0 == 2 then
        print("Doping Lv 2 ", arg1)
        arg0:SetEventSpecialEffect_2(arg1, 7501)
    end
    arg0:NotNetMessage_begin()
    arg0:OnKeyTime2(4070, "ForceUpdate", 0.1, 0, arg1, once)
    arg0:NotNetMessage_end()
end

function ForceUpdate(arg0, arg1)
    arg0:MultiDoping_AllEventBody()
    arg0:ForceUpdateNextFrame(arg1:GetParam3())
end

function Regist_LadderAction(arg0, arg1, arg2, arg3)
    arg0:OnDistanceActionDmyPoly(arg1, LOCAL_PLAYER, arg3, 194, "OnEvent_LadderDawn", LadderDist_A, LadderAngle_A, HELPID_DOWN, everytime)
    arg0:OnDistanceActionDmyPoly(arg2, LOCAL_PLAYER, arg3, 195, "OnEvent_LadderUp", LadderDist_A, LadderAngle_A, HELPID_UP, everytime)
end

function OnEvent_LadderDawn(arg0, arg1)
    print("OnEvent_LadderDawn begin")
    if arg1:IsNetMessage() == true then
        print("IsNetMessage true")
        print("OnEvent_LadderDawn end")
        return
    else
        local f197_local0 = arg1:GetParam1()
        local f197_local1 = arg1:GetParam2()
        arg0:BeginAction(LOCAL_PLAYER, 2, 2, 2)
        arg0:HoverMoveValDmy(LOCAL_PLAYER, f197_local1, 192, LadderTime_A)
        arg0:SetEventCommand(LOCAL_PLAYER, 1)
        arg0:SetKeepCommandIndex(LOCAL_PLAYER, 0, 1, 3)
        arg0:DisableMove(LOCAL_PLAYER, 1)
        arg0:NotNetMessage_begin()
        arg0:OnKeyTime2(f197_local0, "OnEvent_LadderDawn_1", LadderTime_A, 0, f197_local1, once)
        arg0:NotNetMessage_end()
        print("OnEvent_LadderDawn end")
    end
end

function OnEvent_LadderDawn_1(arg0, arg1)
    print("OnEvent_LadderDawn_1 begin")
    if arg0:GetEventMode(LOCAL_PLAYER) == 0 then
        print("Local Player GetEventMode 0")
        print("OnEvent_LadderDawn_1 end")
        return
    else
        local f198_local0 = arg0:GetLadderCount(arg1:GetParam3(), 193, 194)
        arg0:BeginAction(LOCAL_PLAYER, 1, f198_local0 + 1, f198_local0)
        arg0:DisableMove(LOCAL_PLAYER, 0)
        print("OnEvent_LadderDawn_1 end")
    end
end

function OnEvent_LadderUp(arg0, arg1)
    print("OnEvent_LadderUp begin")
    if arg1:IsNetMessage() == true then
        print("IsNetMessage true")
        print("OnEvent_LadderUp end")
        return
    else
        local f199_local0 = arg1:GetParam1()
        local f199_local1 = arg1:GetParam2()
        arg0:BeginAction(LOCAL_PLAYER, 2, -1, 1)
        arg0:HoverMoveValDmy(LOCAL_PLAYER, f199_local1, 191, LadderTime_A)
        arg0:SetEventCommand(LOCAL_PLAYER, 0)
        arg0:SetKeepCommandIndex(LOCAL_PLAYER, 0, 1, 3)
        arg0:DisableMove(LOCAL_PLAYER, 1)
        arg0:NotNetMessage_begin()
        arg0:OnKeyTime2(f199_local0, "OnEvent_LadderUp_1", LadderTime_A, 0, f199_local1, once)
        arg0:NotNetMessage_end()
        print("OnEvent_LadderUp end")
    end
end

function OnEvent_LadderUp_1(arg0, arg1)
    print("OnEvent_LadderUp_1 begin")
    if arg0:GetEventMode(LOCAL_PLAYER) == 0 then
        print("Local Player GetEventMode 0")
        print("OnEvent_LadderUp_1 end")
        return
    else
        local f200_local0 = arg0:GetLadderCount(arg1:GetParam3(), 193, 194)
        arg0:BeginAction(LOCAL_PLAYER, 1, -1, f200_local0)
        arg0:DisableMove(LOCAL_PLAYER, 0)
        print("OnEvent_LadderUp_1 end")
    end
end

function AI_TadareBoss_SetNearEventPoint_CallByAi(arg0, arg1)
    local f201_local0 = 1410600
    local f201_local1 = arg1:GetParam2()
    local f201_local2 = 1
    local f201_local3 = arg1:GetParam3()
    local f201_local4 = {f201_local5, f201_local6, f201_local7, f201_local8}
    local f201_local5 = {f201_local6, f201_local7, f201_local8, f201_local9, f201_local10, f201_local11, f201_local12, f201_local13, f201_local14, f201_local15, f201_local16, f201_local17, f201_local18}
    local f201_local6 = 1412700
    local f201_local7 = 1412701
    local f201_local8 = 1412702
    local f201_local9 = 1412703
    local f201_local10 = 1412704
    local f201_local11 = 1412705
    local f201_local12 = 1412706
    local f201_local13 = 1412710
    local f201_local14 = 1412711
    local f201_local15 = 1412712
    local f201_local16 = 1412713
    local f201_local17 = 1412714
    local f201_local18 = 1412720
    f201_local6 = {f201_local7}
    f201_local7 = 1412730
    f201_local7 = {f201_local8}
    f201_local8 = 1412730
    f201_local8 = {f201_local9}
    f201_local9 = 1412730
    f201_local5 = 1
    f201_local6 = 1
    if f201_local3 == 1 then
    end
    for , f201_local1, f201_local2 - 1 do
        for f201_local11 = table.getn(f201_local4[f201_local8]), f201_local11, 1 - 1 do
            f201_local15 = f201_local4[f201_local8][f201_local12]
            f201_local16 = arg0:GetDistance(LOCAL_PLAYER, f201_local15)
            if f201_local3 == 0 then
                if f201_local16 < f201_local7 then
                    f201_local7 = f201_local16
                end
            elseif f201_local3 == 1 and f201_local7 < f201_local16 then
                f201_local7 = f201_local16
            end
        end
    end
    TadareBoss_EntityId = f201_local0
    f201_local8 = f201_local4[f201_local5][f201_local6]
    arg0:SetMovePoint(TadareBoss_EntityId, f201_local8, 0.05)
    return true

end

warpPointEntityId = -1

function Lua_Warp(arg0, arg1, arg2)
    print("Lua_Warp begin")
    print("bonfire=" .. arg1 .. " target=" .. arg2)
    warpPointEntityId = arg2 - 980
    arg0:NoAnimeTurnCharactor(LOCAL_PLAYER, arg1, TURNSKIP_ANGLE)
    arg0:ForcePlayAnimation(LOCAL_PLAYER, 7725)
    arg0:SetEventFlag(4079, true)
    print("Lua_Warp end")
end

function Lua_Warp_1(arg0, _)
    print("Lua_Warp_1 begin")
    arg0:ForcePlayAnimation(10000, 8284)
    arg0:WarpNextStage_Bonfire(warpPointEntityId)
    print("Lua_Warp_1 end")
end

randomAnimOffset = 0
luaTempBonfireEntityId = 0

function Lua_BonfireLoopAnimBegin(arg0, arg1)
    print("Lua_BonfireLoopAnimBegin begin")
    luaTempBonfireEntityId = arg1
    arg0:SetEventFlag(4079, false)
    arg0:SetEventFlag(4083, false)
    arg0:SetEventFlag(4084, false)
    arg0:NoAnimeTurnCharactor(LOCAL_PLAYER, arg1, TURNSKIP_ANGLE)
    randomAnimOffset = 0
    randomAnimOffset = arg0:GetRandom(0, 2)
    local f204_local0 = 7700 + 10 * randomAnimOffset
    arg0:SetFootIKInterpolateType(LOCAL_PLAYER, f204_local0, 2)
    arg0:PlayAnimation(LOCAL_PLAYER, f204_local0)
    arg0:NotNetMessage_begin()
    arg0:OnChrAnimEnd(SYSTEM_WARP, LOCAL_PLAYER, 7595, "Lua_BonfireLoopAnimBegin_1", once)
    arg0:NotNetMessage_end()
    print("Lua_BonfireLoopAnimBegin end")
end

function Lua_BonfireLoopAnimBegin_1(arg0, _)
    if arg0:IsCompleteEvent(4079) == false then
        print("Lua_BonfireLoopAnimBegin_1 begin")
        arg0:SetFootIKInterpolateType(LOCAL_PLAYER, -1, 3)
        if arg0:IsCompleteEvent(4083) == false then
            arg0:SetEventFlag(4084, true)
            arg0:PlayLoopAnimation(LOCAL_PLAYER, 7701 + 10 * randomAnimOffset)
        else
            arg0:SetEventFlag(4084, true)
            Lua_BonfireLoopAnimEnd(arg0)
        end
        print("Lua_BonfireLoopAnimBegin_1 end")
    end
end

function Lua_BonfireLoopAnimEnd(arg0)
    print("Lua_BonfireLoopAnimEnd begin")
    if arg0:IsCompleteEvent(4084) == true then
        arg0:SetEventFlag(4079, true)
        arg0:StopLoopAnimation(LOCAL_PLAYER)
        local f206_local0 = 7702 + 10 * randomAnimOffset
        arg0:SetFootIKInterpolateType(LOCAL_PLAYER, f206_local0, 1)
        arg0:ForcePlayAnimation(LOCAL_PLAYER, f206_local0)
        arg0:NotNetMessage_begin()
        arg0:OnChrAnimEnd(SYSTEM_WARP, LOCAL_PLAYER, f206_local0, "Lua_BonfireLoopAnimEnd_1", once)
        arg0:NotNetMessage_end()
    else
        arg0:SetEventFlag(4083, true)
    end
    print("Lua_BonfireLoopAnimEnd end")
end

function Lua_BonfireLoopAnimEnd_1(arg0)
    print("Lua_BonfireLoopAnimEnd_1 begin")
    arg0:SetFootIKInterpolateType(LOCAL_PLAYER, -1, 0)
    print("Lua_BonfireLoopAnimEnd_1 end")
end

function Lua_BonfireFirstInjectAnim(arg0, arg1)
    print("Lua_BonfireFirstInjectAnim begin")
    luaTempBonfireEntityId = arg1
    arg0:NoAnimeTurnCharactor(LOCAL_PLAYER, arg1, 10)
    arg0:PlayAnimation(LOCAL_PLAYER, 7698)
    print("Lua_BonfireFirstInjectAnim end")
end

function Lua_BonfireInjectAnim(arg0, _)
    print("Lua_BonfireInjectAnim begin")
    arg0:ForcePlayAnimation(LOCAL_PLAYER, 7699)
    randomAnimOffset = 0
    arg0:NotNetMessage_begin()
    arg0:OnChrAnimEnd(SYSTEM_WARP, LOCAL_PLAYER, 7595, "Lua_BonfireLoopAnimBegin_1", once)
    arg0:NotNetMessage_end()
    print("Lua_BonfireInjectAnim end")
end

function OnEvent_BonfireFirstLvUp(arg0, _)
    print("OnEvent_BonfireFirstLvUp begin")
    arg0:Util_RequestLevelUpFirst(luaTempBonfireEntityId)
    local f210_local0 = 0.6
    arg0:NotNetMessage_begin()
    arg0:RepeatMessage_begin()
    arg0:OnKeyTime2(4080, "OnEvent_BonfireFirstLvUp_TextEffect", f210_local0, 0, 0, once)
    arg0:RepeatMessage_end()
    arg0:NotNetMessage_end()
    print("OnEvent_BonfireFirstLvUp end")
end

function OnEvent_BonfireFirstLvUp_TextEffect(arg0, _)
    print("OnEvent_BonfireFirstLvUp_TextEffect begin")
    arg0:SetTextEffect(TEXT_TYPE_Bonfire)
    print("OnEvent_BonfireFirstLvUp_TextEffect end")
end

function OnEvent_BonfireLvUp(arg0, _)
    print("OnEvent_BonfireLvUp begin")
    arg0:Util_RequestLevelUp(luaTempBonfireEntityId)
    print("OnEvent_BonfireLvUp end")
end

function OnEvent_BonfireRespawn(arg0, _)
    print("OnEvent_BonfireRespawn begin")
    arg0:Util_RequestRegene(luaTempBonfireEntityId)
    arg0:Util_RequestRespawn(luaTempBonfireEntityId)
    print("OnEvent_BonfireRespawn end")
end

function OnDeadEvent_dummy(_, arg1)
    if arg1:IsNetMessage() then
        print("OnDeadEvent_dummy begin")
        print("??????O??N????????")
        print("OnDeadEvent_dummy end")
    else
        print("OnDeadEvent_dummy begin")
        print("???????????????V?????")
        print("OnDeadEvent_dummy end")
    end
end

function OnDeadEvent_HostDead(arg0, arg1)
    local f215_local0 = false
    if arg1:GetParam3() == 6 and arg0:GetPartyMemberNum_InvadeType(INVADE_TYPE_Nito) > 0 then
        f215_local0 = true
    end
    if arg1:IsNetMessage() then
        print("OnDeadEvent_HostDead begin")
        local f215_local1 = arg0:GetLocalPlayerInvadeType()
        local f215_local2 = nil
        if f215_local0 then
            print("?z?X?g(?j?g)???S ????:", f215_local1)
            f215_local2 = SOUL_RATE_S
        else
            print("?z?X?g???S ????:", f215_local1)
            f215_local2 = SOUL_RATE_S
        end
        if f215_local1 == INVADE_TYPE_NormalBlack then
            print("????:??N????{?[?i?XSOUL?{??*", f215_local2, "??l???+1???Q?b?g")
            arg0:CalcExcuteMultiBonus(arg1:GetPlayID(), f215_local2, 1)
        elseif f215_local1 == INVADE_TYPE_ForceJoinBlack then
            print("????:?z???S??{?[?i?XSOUL?{??*", f215_local2, "?l???+1???Q?b?g")
            arg0:CalcExcuteMultiBonus(arg1:GetPlayID(), f215_local2, 1)
        elseif f215_local1 == INVADE_TYPE_DetectBlack then
            print("????:?T?m?S?[?X?g????")
        elseif f215_local1 == INVADE_TYPE_WhiteRescue then
            print("????:???~??????")
        elseif f215_local1 == INVADE_TYPE_BlackRescue then
            print("????:???~??????")
        elseif f215_local1 == INVADE_TYPE_Nito then
            print("????:?j?g?N????{?[?i?XSOUL?{??*", f215_local2, "???Q?b?g")
            arg0:CalcExcuteMultiBonus(arg1:GetPlayID(), f215_local2, 0)
        elseif f215_local1 == INVADE_TYPE_ThievesGuild then
            print("????:?????c?N????{?[?i?XSOUL?{??*", f215_local2, "????i?A?C?e?????Q?b?g")
            arg0:CalcExcuteMultiBonus(arg1:GetPlayID(), f215_local2, 0)
            arg0:GetRateItem_IgnoreMultiPlay(5000)
            arg0:IncrementThiefInvadePlaySuccessCount()
            arg0:AddCurrentVowRankPoint()
        elseif f215_local1 == INVADE_TYPE_OtoutoUmbasa then
            print("????:??A???o?T?N????{?[?i?XSOUL?{??*", f215_local2, "????Q?????Q?b?g")
            arg0:CalcExcuteMultiBonus(arg1:GetPlayID(), f215_local2, 0)
            arg0:GetRateItem_IgnoreMultiPlay(5020)
        elseif f215_local1 == INVADE_TYPE_Dragonewt then
            print("????:?h???S???j???[?g??{?[?i?XSOUL?{??*", f215_local2, "???????????Q?b?g")
            arg0:CalcExcuteMultiBonus(arg1:GetPlayID(), f215_local2, 0)
            arg0:GetRateItem_IgnoreMultiPlay(5040)
        elseif f215_local1 == INVADE_TYPE_InvadeBounty then
            print("????:?????N????{?[?i?XSOUL?{??*", f215_local2, "????Q?????Q?b?g")
            arg0:CalcExcuteMultiBonus(arg1:GetPlayID(), f215_local2, 0)
            arg0:GetRateItem_IgnoreMultiPlay(5020)
        end
        print("OnDeadEvent_HostDead end")
    elseif f215_local0 then
        print("OnDeadEvent_HostDead begin")
        print("?j?g?N???}???`??E???????A?C?e?????I???J?n")
        arg0:LuaCallStartPlus(4091, 0, arg0:GetPlayerNo_LotNitoMultiItem())
        print("OnDeadEvent_HostDead end")
    end
end

function OnNitoInvadeItemLot(arg0, arg1)
    if arg0:GetLocalPlayerId() == arg1:GetParam3() then
        print("OnNitoInvadeItemLot begin")
        arg0:GetRateItem_IgnoreMultiPlay(5010)
        print("OnNitoInvadeItemLot end")
    end
end

function OnDeadEvent_WhiteDead(arg0, arg1)
    if arg1:IsNetMessage() then
        print("OnDeadEvent_WhiteDead begin")
        local f217_local0 = arg0:GetLocalPlayerInvadeType()
        print("????????S ????:", f217_local0)
        if f217_local0 ~= INVADE_TYPE_None and f217_local0 ~= INVADE_TYPE_NormalWhite then
            if f217_local0 == INVADE_TYPE_Nito then
                print("????:?j?g?N????z?X?g??O????V????")
            else
                print("?N???C?A???g?v???C???[?????S????????V?{?[?i?XSOUL?{??*", SOUL_RATE_S, "????")
                arg0:CalcExcuteMultiBonus(arg1:GetPlayID(), SOUL_RATE_S, 0)
            end
        end
        print("OnDeadEvent_WhiteDead end")
    end
end

function OnDeadEvent_NormalBlackDead(arg0, arg1)
    if arg1:IsNetMessage() then
        print("OnDeadEvent_NormalBlackDead begin")
        local f218_local0 = arg0:GetLocalPlayerInvadeType()
        print("??N?????S ????:", f218_local0)
        if arg0:IsGameClient() == false then
            print("?????F?z?X?g??V?{?[?i?XSOUL?{??*", SOUL_RATE_L, "????")
            arg0:CalcExcuteMultiBonus(arg1:GetPlayID(), SOUL_RATE_L, 0)
            print("??N??????l???????????????")
            arg0:CreateHeroBloodStain(arg1:GetPlayID())
        else
            print("?????F?N???C?A???g??V?{?[?i?XSOUL?{??*", SOUL_RATE_L * 0.5, "????")
            arg0:CalcExcuteMultiBonus(arg1:GetPlayID(), SOUL_RATE_L * 0.5, 0)
        end
        print("OnDeadEvent_NormalBlackDead end")
    end
end

function OnDeadEvent_ForceJoinBlackDead(arg0, arg1)
    if arg1:IsNetMessage() then
        print("OnDeadEvent_ForceJoinBlackDead begin")
        local f219_local0 = arg0:GetLocalPlayerInvadeType()
        print("?z???S???S ????:", f219_local0)
        if arg0:IsGameClient() == false then
            print("?????F?z?X?g??V?{?[?i?XSOUL?{??*", SOUL_RATE_L, "????")
            arg0:CalcExcuteMultiBonus(arg1:GetPlayID(), SOUL_RATE_L, 0)
            print("?z???S???l???????????????")
            arg0:CreateHeroBloodStain(arg1:GetPlayID())
        else
            print("?????F?N???C?A???g??V?{?[?i?XSOUL?{??*", SOUL_RATE_L * 0.5, "????")
            arg0:CalcExcuteMultiBonus(arg1:GetPlayID(), SOUL_RATE_L * 0.5, 0)
        end
        print("OnDeadEvent_ForceJoinBlackDead end")
    end
end

function OnDeadEvent_InvadeNitoDead(arg0, arg1)
    if arg1:IsNetMessage() then
        print("OnDeadEvent_InvadeNitoDead begin")
        local f220_local0 = arg0:GetLocalPlayerInvadeType()
        print("?j?g?N?????S ????:", f220_local0)
        if arg0:IsGameClient() == false then
            print("?????F?z?X?g??V?{?[?i?XSOUL?{??*", SOUL_RATE_L, "??????????")
            arg0:CalcExcuteMultiBonus(arg1:GetPlayID(), SOUL_RATE_S, 0)
            arg0:GetRateItem_IgnoreMultiPlay(5010)
        else
        end
        print("OnDeadEvent_InvadeNitoDead end")
    end
end

function OnDeadEvent_ThievesGuildDead(arg0, arg1)
    if arg1:IsNetMessage() then
        print("OnDeadEvent_ThievesGuildDead begin")
        local f221_local0 = arg0:GetLocalPlayerInvadeType()
        print("?????c?N?????S ????:", f221_local0)
        if arg0:IsGameClient() == false then
            print("?????F?z?X?g??V?{?[?i?XSOUL?{??*", SOUL_RATE_L, "????")
            arg0:CalcExcuteMultiBonus(arg1:GetPlayID(), SOUL_RATE_L, 0)
        elseif f221_local0 ~= INVADE_TYPE_ThievesGuild then
            print("?????F?N???C?A???g??V?{?[?i?XSOUL?{??*", SOUL_RATE_L * 0.5, "????")
            arg0:CalcExcuteMultiBonus(arg1:GetPlayID(), SOUL_RATE_L * 0.5, 0)
        end
        print("OnDeadEvent_ThievesGuildDead end")
    end
end

function OnDeadEvent_OtoutoUmbasaDead(arg0, arg1)
    if arg1:IsNetMessage() then
        print("OnDeadEvent_OtoutoUmbasaDead begin")
        local f222_local0 = arg0:GetLocalPlayerInvadeType()
        print("??A???o?T?N?????S ????:", f222_local0)
        if arg0:IsGameClient() == false then
            print("?????F?z?X?g??V?{?[?i?XSOUL?{??*", SOUL_RATE_L, "????")
            arg0:CalcExcuteMultiBonus(arg1:GetPlayID(), SOUL_RATE_L, 0)
        elseif f222_local0 ~= INVADE_TYPE_OtoutoUmbasa then
            print("?????F?N???C?A???g??V?{?[?i?XSOUL?{??*", SOUL_RATE_L * 0.5, "????")
            arg0:CalcExcuteMultiBonus(arg1:GetPlayID(), SOUL_RATE_L * 0.5, 0)
        end
        print("OnDeadEvent_OtoutoUmbasaDead end")
    end
end

function OnDeadEvent_DragonewtDead(arg0, arg1)
    if arg1:IsNetMessage() then
        print("OnDeadEvent_DragonewtDead begin")
        local f223_local0 = arg0:GetLocalPlayerInvadeType()
        print("?h???S???j???[?g?N?????S ????:", f223_local0)
        if arg0:IsGameClient() == false then
            print("?????F?z?X?g??V?{?[?i?XSOUL?{??*", SOUL_RATE_L, "????????????")
            arg0:CalcExcuteMultiBonus(arg1:GetPlayID(), SOUL_RATE_L, 0)
            arg0:GetRateItem_IgnoreMultiPlay(5040)
        elseif f223_local0 ~= INVADE_TYPE_Dragonewt then
            print("?????F?N???C?A???g??V?{?[?i?XSOUL?{??*", SOUL_RATE_L * 0.5, "????")
            arg0:CalcExcuteMultiBonus(arg1:GetPlayID(), SOUL_RATE_L * 0.5, 0)
        end
        print("OnDeadEvent_DragonewtDead end")
    end
end

function OnDeadEvent_InvadeBounty(arg0, arg1)
    if arg1:IsNetMessage() then
        print("OnDeadEvent_InvadeBounty begin")
        local f224_local0 = arg0:GetLocalPlayerInvadeType()
        print("?????N?????S ????:", f224_local0)
        if arg0:IsGameClient() == false then
            print("?????F?z?X?g??V?{?[?i?XSOUL?{??*", SOUL_RATE_L, "????")
            arg0:CalcExcuteMultiBonus(arg1:GetPlayID(), SOUL_RATE_L, 0)
        elseif f224_local0 ~= INVADE_TYPE_InvadeBounty then
            print("?????F?N???C?A???g??V?{?[?i?XSOUL?{??*", SOUL_RATE_L * 0.5, "????")
            arg0:CalcExcuteMultiBonus(arg1:GetPlayID(), SOUL_RATE_L * 0.5, 0)
        end
        print("OnDeadEvent_InvadeBounty end")
    end
end
