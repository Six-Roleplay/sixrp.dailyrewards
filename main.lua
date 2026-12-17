-- https://github.com/Six-Roleplay/sixrp.dailyrewards

C = msix.config;

function GetCharacter(s)
    local o,i = pcall(msix.session.character,{session = s});
    if o then
        return i;
    end;
    return nil;
end;

function GetToday()
    return os.time()//86400;
end;

function TimeLeft()
    local s = 86400 - (os.time()%86400);
    local h = s//3600;
    local m = (s%3600)//60;
    return h.."h "..m.."m";
end;

function GetNewStreak(l,s,t)
    if l == t then
        return nil;
    end;
    if l ~= nil and l == t - 1 then
        return (s or 0)+1;
    end;
    return 1;
end;

function GetRewardCents(s)
    local b = s - 1;
    if b > C.max_streak_bonus_days then
        b = C.max_streak_bonus_days;
    end;
    return (C.base_dollars + b * C.streak_bonus_dollars) * 100;
end;

function DailyCommand(a,v)
    if v.console then
        return "Players only: type /daily in the game.";
    end;
    local c = GetCharacter(a[1]);
    if not c then
        return "Choose a character first.";
    end;
    local t = GetToday();
    local l = msix.store.get("daily-day:"..c);
    local s = msix.store.get("daily-streak:"..c);
    local n = GetNewStreak(l,s,t);
    if not n then
        return "You already claimed today's reward. Next one in "..TimeLeft()..".";
    end;
    local x = GetRewardCents(n);
    msix.economy.grant({
        character_id = c,
        currency = "USD",
        kind = "cash",
        amount = x,
        reason = "daily reward",
        request_key = "daily:"..c..":"..t
    });
    msix.store.set("daily-day:"..c,t);
    msix.store.set("daily-streak:"..c,n);
    return "Daily reward: $"..(x//100).." (day "..n.." streak). Come back tomorrow for more!";
end;

msix.commands.register("daily","daily: claim your daily reward",DailyCommand);