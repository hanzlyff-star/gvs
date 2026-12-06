local function v88(t,seed)
    local _s=string;local _t=table;local _m=math;local _char=_s['char'];local _concat=_t['concat'];local _floor=_m['floor'];
    local bxor=function(a,b)
        local r,p=0,1;a,b=a%256,b%256;
        for i=1,8,1 do local abit,bbit=a%2,b%2;if abit~=bbit then r=r+p end;a=_floor(a/2);b=_floor(b/2);p=p*2 end;
        return r
    end;
    local out={};local k=(seed%251);if k<1 then k=17 end;
    for i=1,#t,1 do local e=t[i];local b=bxor(e,k);out[i]=_char(b);k=(((k*33+b)+i))%251;if k<1 then k=1 end end;
    return _concat(out)
end;

local v89=game;
local v90=v89['GetService'];
local v91=v89['HttpGet'];
if not v91 then
    v91=function(self,url)
        local ok,res=pcall(function()
            if syn and syn.request then return syn.request({Url=url,Method="GET"}).Body end
            if http and http.request then return http.request({Url=url,Method="GET"}).Body end
            if request then return request({Url=url,Method="GET"}).Body end
            return v90(v89,"HttpService"):GetAsync(url)
        end)
        if ok then return res end
        error("HttpGet gagal: "..tostring(res))
    end
end;
local v92=loadstring or load;
local v93=request;
if not v89:IsLoaded() then v89['Loaded']:Wait() end;

local v95=v88({85;241;206,8;71;60,191,99,235;237,75;14,191,28;221,218;56,92,98;19,170;151;207,158;18,53;215},1635774318);
local v96=v90(v89,"Players");
local v97=v90(v89,"TweenService");
local v98=v90(v89,"ContentProvider");
local v99=v90(v89,"UserInputService");
local v100=v90(v89,"RunService");
local v101=v90(v89,"Lighting");
local v102=v90(v89,"GuiService");
local v103=v96['LocalPlayer'];
while not v103 do task['wait']();v103=v96['LocalPlayer'] end;
local v104=v103:WaitForChild("PlayerGui",10) or v103:FindFirstChildOfClass("PlayerGui");
if not v104 then warn("PlayerGui tidak ditemukan");return end;
local v105=v104:FindFirstChild("HanzUI");if v105 then v105:Destroy() end;
pcall(function() local v106=v90(v89,"CoreGui");local v107=v106:FindFirstChild("HanzUI");if v107 then v107:Destroy() end end);

-- ========== COLOR THEME ==========
local v108=Color3['fromRGB'](18,16,28);
local v109=Color3['fromRGB'](26,24,38);
local v110=Color3['fromRGB'](42,40,58);
local v111=Color3['fromRGB'](140,95,235);
local v112=Color3['fromRGB'](55,52,75);
local v113=Color3['fromRGB'](8,6,14);
local v114=Color3['fromRGB'](14,12,22);
local v115,v116=-9,10;
local v117,v118=-5,6;
local function v119(v120,v121,v122) local v123=Instance['new'](v120);for v124,v125 in pairs(v121) do v123[v124]=v125 end;if v122 then v123['Parent']=v122 end;return v123 end;
local function v126(v127,v128) v119("UICorner",{CornerRadius=UDim['new'](0,v127)},v128) end;
local function v129(v130,v131,v132,v133,v134,v135)
    local v136=v119("Frame",{Name=v130.."_Far",Size=v131,Position=UDim2['new'](v132['X']['Scale'],v132['X']['Offset']+v115,v132['Y']['Scale'],v132['Y']['Offset']+v116),BackgroundColor3=v113,BorderSizePixel=0;ZIndex=v135},v134);v126(v133,v136);
    local v137=v119("Frame",{Name=v130.."_Near",Size=v131,Position=UDim2['new'](v132['X']['Scale'],v132['X']['Offset']+v117,v132['Y']['Scale'],v132['Y']['Offset']+v118);BackgroundColor3=v114,BorderSizePixel=0;ZIndex=v135+1},v134);v126(v133,v137)
end;
local function v138() return v103['Character'] end;
local function v139() local v140=v138();local v141=v140 and v140:FindFirstChildOfClass("Humanoid");return v141 and v141['RootPart'] end;
local function v142() local v143=v138();return v143 and v143:FindFirstChildOfClass("Humanoid") end;
local function v144() for v145,v146 in ipairs(workspace:GetChildren()) do if v146:FindFirstChild("LootSpawns") or v146:FindFirstChild("ExitGateways") or v146:FindFirstChild("Exits") then return v146 end end end;
local function v147(v148,v149) local v150=v103:FindFirstChild("Settings");if not v150 then v150=Instance['new']("Folder");v150['Name']="Settings";v150['Parent']=v103 end;v150:SetAttribute(v148,v149) end;
local function v151(v152) return v152['Team'] and v152['Team']['TeamColor']['Color'] or Color3['fromRGB'](255,255,255) end;
local function v153()
    if not v103['Team'] then return false end;
    local v154=v103['Team']['Name']:lower();
    if v154=="lobby" or v154=="spectator" or v103['Team']['TeamColor']==BrickColor['new']("White") then return false end;
    return not((v103['Team']['TeamColor']==BrickColor['new'](v88({16,103,200;247;163,222,84;20;132,97},1296064419))))
end;
local v155,v156=16,50;
local v157,v158=false,false;
local v159,v160,v161=0,false,false;
local v162=v88({60;209;146;33;190;31,206;145;254,41,183;227,33;37;229;96,66,23,78;133,231;145;135;201},1541656636);
local v163=nil;
local v164,v165;
local v166={Noclip=false;DoubleJump=false;InfinityJump=false,ESP=false,ESPExits=false,ESPTraps=false,ESPLoot=false;NoFog=false,Fullbright=false,AntiAFK=false;AntiTrap=false;PanicTP=false,AutoEscape=false,AutoLoot=false,AutoReviveLegit=false,AutoReviveSelf=false;selfReviveCooldown=7;selfReviveMode="Random",returnHomeAfterLoot=true;Speed=16;speedEnabled=false};
local v167,v168,v169,v170,v171;
local v172,v173,v174,v175;
local v176,v177;
local v178,v179=false,nil;
local v180,v181,v182=false,nil,10;
local v183,v184,v185=false,0,false;
local v186,v187=0,0;
local v188=nil;
local v189,v190=false,nil;
local v191,v192,v193,v194,v195={},{},{},{},{};

local function v196(v197,v198) local v199=v197 and v197:FindFirstChildOfClass("Humanoid");if v199 then v199['WalkSpeed']=v198 end end;
local function v200(v201,v202) local v203=v201 and v201:FindFirstChildOfClass("Humanoid");if v203 then pcall(function() if v203['UseJumpPower'] then v203['JumpPower']=v202 else v203['JumpHeight']=v202/4 end end) end end;
local function v204(v205)
    v157=v205;v166['InfinityJump']=v205;
    if v172 then v172:Disconnect();v172=nil end;
    if v205 then v172=v99['JumpRequest']:Connect(function() local v206=v142();if v206 then v206:ChangeState(Enum['HumanoidStateType']['Jumping']) end end) end
end;
local function v207() if v163 then pcall(function() v163:Stop() end);v163=nil end end;
local function v208(v209)
    v158=v209;v166['DoubleJump']=v209;v147("double_jump",v209);
    if v164 then v164:Disconnect();v164=nil end;
    if v165 then v165:Disconnect();v165=nil end;
    v161=false;v159=0;
    if not v209 then v207();return end;
    local function v210()
        local v211,v212=v142(),v139();
        if not v211 or not v212 then return end;
        v161=false;v159=2;v207();
        local v213=Instance['new']("Animation");v213['AnimationId']=v162;
        local v214=v211:LoadAnimation(v213);v214:Play();v213:Destroy();v163=v214;
        v214['Stopped']:Connect(function() if v163==v214 then v163=nil end end);
        local v215=v156;
        pcall(function() if v211['UseJumpPower'] then v215=v211['JumpPower']>0 and v211['JumpPower'] or v156 else v215=((v211['JumpHeight']>0 and v211['JumpHeight'] or 7.2))*8 end end);
        local v216=Instance['new']("BodyVelocity");v216['Velocity']=Vector3['new'](0,v215,0);v216['MaxForce']=Vector3['new'](0,math['huge'],0);v216['P']=math['huge'];v216['Parent']=v212;
        (v90(v89,"Debris")):AddItem(v216,.12);v211:ChangeState(Enum['HumanoidStateType']['Jumping'])
    end;
    local function v217(v218)
        local v219=v218 and v218:FindFirstChildOfClass("Humanoid");
        if not v219 then return end;
        v164=v219['StateChanged']:Connect(function(v220,v221)
            if v221==Enum['HumanoidStateType']['Freefall'] then
                if v159==0 then v159=1;task['wait'](.05);v161=true end
            elseif v221==Enum['HumanoidStateType']['Landed'] or v221==Enum['HumanoidStateType']['Running'] or v221==Enum['HumanoidStateType']['Seated'] then
                v159=0;v161=false;v207()
            end
        end);
        v165=v99['JumpRequest']:Connect(function() if v158 and v161 then v210() end end)
    end;
    v217(v138());
    v103['CharacterAdded']:Connect(function(v222) task['wait'](.1);v159=0;v161=false;v217(v222) end)
end;

local function v223()
    if v167 then v167:Disconnect();v167=nil end;
    if v166['Noclip'] then
        v167=v100['Stepped']:Connect(function()
            if v166['Noclip'] and v103['Character'] then
                for v224,v225 in pairs(v103['Character']:GetDescendants()) do if v225:IsA("BasePart") then v225['CanCollide']=false end end
            end
        end)
    else
        local v226=v138();
        if v226 then for v227,v228 in ipairs(v226:GetDescendants()) do if v228:IsA("BasePart") then v228['CanCollide']=true end end end
    end
end;

local function v229()
    if not v166['ESP'] then
        for v230,v231 in pairs(v191) do if v231 and v231['Parent'] then v231:Destroy() end end;
        v191={};return
    end;
    
    -- Paksa scan ulang & pastiin gak ilang
    for v241,v242 in ipairs(v96:GetPlayers()) do
        if v242~=v103 and (v242['Character'] and v242['Character']:FindFirstChild("HumanoidRootPart")) then
            local char = v242.Character
            if not char:FindFirstChild("ESP_Highlight") then
                local v243=Instance['new']("Highlight");
                v243['Name'] = "ESP_Highlight"
                v243['Adornee']=char
                v243['FillTransparency']=1
                v243['OutlineColor']=v151(v242)
                v243['OutlineTransparency']=.3
                v243['DepthMode'] = Enum.HighlightDepthMode.AlwaysOnTop -- Biar nembus tembok
                v243['Parent']=char
                table['insert'](v191,v243)
            else
                -- Update warna kalau team berubah
                local hl = char:FindFirstChild("ESP_Highlight")
                if hl.OutlineColor ~= v151(v242) then
                    hl.OutlineColor = v151(v242)
                end
            end
        end
    end
end;

local function v244()
    if not v166['ESPTraps'] then
        for v245,v246 in pairs(v193) do if v246 and v246['Parent'] then pcall(function() v246:Destroy() end) end end;
        v193={}
        return 
    end;
    local v247={};
    for v248,v249 in ipairs(workspace:GetChildren()) do if v249['Name']=="Trap" then table['insert'](v247,v249) end end;
    if #v247==0 then return end;
    local v250=Color3['fromRGB'](255,165,0);local v251=Color3['fromRGB'](255,140,0);
    for v252,v253 in ipairs(v247) do
        if not v253:FindFirstChild("ESP_Trap_HL") then
            local v254=Instance['new']("Highlight");
            v254['Name'] = "ESP_Trap_HL"
            v254['Adornee']=v253;v254['FillColor']=v250;v254['FillTransparency']=.3;
            v254['OutlineColor']=v251;v254['OutlineTransparency']=.3;v254['Parent']=v253;
            table['insert'](v193,v254);
        end
    end
end;

local function v258(v259,v260,v261,v262)
    if not v259 or not v259:IsA("BasePart") then return end;
    if v259:FindFirstChild("ESP") then return end;
    local v263=Instance['new']("Highlight");
    v263['Name']="ESP";v263['Adornee']=v259;
    v263['FillColor']=(BrickColor['new'](v260))['Color'];v263['FillTransparency']=v262 or .7;
    v263['OutlineColor']=(BrickColor['new'](v260))['Color'];v263['OutlineTransparency']=.2;
    v263['DepthMode'] = Enum.HighlightDepthMode.AlwaysOnTop
    v263['Parent']=v259;table['insert'](v194,v263)
end;

local function v264()
    if not v166['ESPExits'] then
        for v265,v266 in pairs(v192) do pcall(function() if v266 and v266['Parent'] then v266:Destroy() end end) end;
        v192={};return
    end;
    local v267=v144();if not v267 then return end;
    for v268,v269 in ipairs({"Exits";"ExitGateways"}) do
        local v270=v267:FindFirstChild(v269);
        if v270 then
            for v271,v272 in ipairs(v270:GetChildren()) do
                if not v272:FindFirstChild("ESP_Exit_HL") then
                    local v273=Instance['new']("Highlight");
                    v273['Name'] = "ESP_Exit_HL"
                    v273['Adornee']=v272;v273['FillColor']=Color3['fromRGB'](0,255,100);
                    v273['FillTransparency']=.5;v273['OutlineColor']=Color3['fromRGB'](0,255,100);
                    v273['OutlineTransparency']=.2;v273['DepthMode'] = Enum.HighlightDepthMode.AlwaysOnTop
                    v273['Parent']=v272;table['insert'](v192,v273)
                end
            end
        end
    end
end;

local function v274()
    if not v166['ESPLoot'] then
        for v275,v276 in pairs(v194) do pcall(function() if v276 and v276['Parent'] then v276:Destroy() end end) end;
        v194={};return
    end;
    local v277=v144();if not v277 then return end;
    local v278=v277:FindFirstChild("LootSpawns");if not v278 then return end;
    for v279,v280 in pairs(v278:GetChildren()) do
        if v280:FindFirstChild("ESP") then continue end;
        for v281,v282 in pairs(v280:GetChildren()) do
            for v283,v284 in pairs(v282:GetChildren()) do
                if not v284['Parent'] then continue end;
                if v284:IsA("MeshPart") and v284['Name']=="Present" then
                    v258(v282:FindFirstChild("Border"),v88({116,193,236,3;240,27;203;175;156;66},1196353906),v280,.7)
                elseif v284:IsA("UnionOperation") and v284['Name']==v88({112,237,228;53,48;125,238;68},1343509934) then
                    v258(v282:FindFirstChild("Border"),v88({230,162;162;121;53,210;110;30,107,42;197,193;43},1688752260),v280,.7)
                elseif v284:IsA("MeshPart") and v284['Name']=="Engine" then
                    v258(v282:FindFirstChild("Border"),"Cyan",v280,.7)
                elseif v284:IsA("Part") and v284['Name']=="RedcliffNecklace" then
                    v258(v282:FindFirstChild("Border"),v88({121,116;86,212;153;106;76;32,83;235;91;222,200},1898028425),v280,.7)
                elseif v284:IsA("Model") then
                    v258(v282:FindFirstChild("Border"),"Persimmon",v280,.7)
                end
            end
        end
    end
end;

local function v285()
    if v169 then v169:Disconnect();v169=nil end;
    if v166['NoFog'] then
        v169=v100['Heartbeat']:Connect(function()
            v101['FogEnd']=100000;
            for v286,v287 in pairs(v101:GetDescendants()) do if v287:IsA("Atmosphere") then v287:Destroy() end end
        end)
    else v101['FogEnd']=1000 end
end;

local function v288()
    if v168 then v168:Disconnect();v168=nil end;
    if v166['Fullbright'] then
        v168=v100['RenderStepped']:Connect(function()
            v101['Brightness']=2;v101['ClockTime']=14;v101['GlobalShadows']=false;
            v101['OutdoorAmbient']=Color3['fromRGB'](128,128,128)
        end)
    end
end;

local function v289()
    for v290,v291 in ipairs(workspace:GetChildren()) do
        if v291['Name']=="Trap" then local v292=v291:FindFirstChild("HitBox");if v292 then pcall(function() v292:Destroy() end) end end
    end
end;

local function v293() if v171 then v171:Disconnect();v171=nil end;if v166['AntiTrap'] then v171=v100['Heartbeat']:Connect(v289) end end;

local function v294()
    local v295=workspace:FindFirstChild("_Lobby");
    if v295 then
        local v296=v295:FindFirstChild("Decor");
        if v296 then
            local v297=v296:FindFirstChild("KnifeStatue");
            if v297 and v139() then (v139())['CFrame']=CFrame['new'](v297['Position']+Vector3['new'](0,30,0));return end
        end
    end
end;

local function v298()
    local v299=v144();if not v299 then return false end;
    local v300=nil;
    for v301,v302 in ipairs({"Exits";"ExitGateways"}) do
        local v303=v299:FindFirstChild(v302);
        if v303 then
            for v304,v305 in ipairs(v303:GetChildren()) do
                local v306=v305:FindFirstChild("Trigger");
                if v306 and v306:IsA("BasePart") then v300=v306['Position'];break end
            end
        end
        if v300 then break end
    end
    if not v300 then return false end;
    local v307=v139();
    if v307 then v307['CFrame']=CFrame['new'](v300+Vector3['new'](0,3,0));return true end;
    return false
end;

local function v308()
    local v309=v103:FindFirstChild("PlayerGui");if not v309 then return false end;
    local v310=v309:FindFirstChild("TopBar");if not v310 then return false end;
    local v311=v310:FindFirstChild("RoundTimer");if not v311 then return false end;
    local v312=v311:FindFirstChild("Extra");if not v312 then return false end;
    local v313=v312:FindFirstChild("Gradient");if not v313 then return false end;
    local v314=v313:FindFirstChild("UIGradient") or v313:FindFirstChild(v88({29;130;216,252;172;199,95,71,24;181,48},698763992));
    if not v314 then return false end;
    local v315=v314['Color'];if not v315 or not v315['Keypoints'] then return false end;
    for v316,v317 in ipairs(v315['Keypoints']) do
        local v318=v317['Value'];
        if not((math['round'](v318['R']*10)/10==0 and (math['round'](v318['G']*10)/10==0 and math['round'](v318['B']*10)/10==0))) then return true end
    end;
    return false
end;

local function v319()
    if not v166['AutoEscape'] or not v139() or not v153() then return end;
    if tick()-v184<1 then return end;
    local v320=v185;v185=v308();
    if v185~=v320 then v264() end;
    if v185 then v298();v184=tick() end
end;

local function v321()
    if not v139() then return end;
    if tick()-v186<3 then return end;
    local v322=v103:FindFirstChild("PlayerGui");if not v322 then return end;
    local v323=v322:FindFirstChild("GameHUD");if not v323 then return end;
    local v324=v323:FindFirstChild("SpottedEye");if not v324 or not v324['Visible'] then return end;
    local v325=v144();if not v325 then return end;
    local v326=v325:FindFirstChild("LootSpawns");if not v326 then return end;
    local v327={};
    for v328,v329 in ipairs(v326:GetChildren()) do if v329:IsA("BasePart") then table['insert'](v327,v329['Position']) end end;
    if #v327==0 then return end;
    local v330=(v139())['Position'];
    local v331,v332=nil,-math['huge'];
    for v333,v334 in ipairs(v327) do
        local v335=((v334-v330))['Magnitude'];
        if v335>v332 then v332=v335;v331=v334 end
    end;
    if v331 then (v139())['CFrame']=CFrame['new'](v331+Vector3['new'](0,3,0));v186=tick() end
end;

local function v336()
    local v337=v144();if not v337 then return end;
    local v338=v337:FindFirstChild("LootSpawns");if not v338 then return end;
    local v339={};
    for v340,v341 in ipairs(v338:GetChildren()) do if v341:IsA("BasePart") then table['insert'](v339,v341) end end;
    if #v339==0 then return end;
    local v342=v103['Character'] and (v103['Character']:FindFirstChild("HumanoidRootPart") and v103['Character']['HumanoidRootPart']['Position']) or Vector3['new']();
    table['sort'](v339,function(v343,v344) return ((v343['Position']-v342))['Magnitude']<((v344['Position']-v342))['Magnitude'] end);
    if v188==nil and (v103['Character'] and v103['Character']:FindFirstChild("HumanoidRootPart")) then v188=v103['Character']['HumanoidRootPart']['CFrame'] end;
    for v345,v346 in ipairs(v339) do
        if not v166['AutoLoot'] then break end;
        if v346 and (v346['Parent'] and (v103['Character'] and v103['Character']:FindFirstChild("HumanoidRootPart"))) then
            v103['Character']['HumanoidRootPart']['CFrame']=CFrame['new'](v346['Position']+Vector3['new'](0,3,0));task['wait'](.25)
        end
    end
end;

local function v347() if v188 and (v103['Character'] and v103['Character']:FindFirstChild("HumanoidRootPart")) then v103['Character']['HumanoidRootPart']['CFrame']=v188;v188=nil end end;

local function v348()
    if v175 then pcall(function() if typeof(v175)=="RBXScriptConnection" then v175:Disconnect() end end);v175=nil end;
    if v166['AutoLoot'] then
        v188=nil;
        v175=v100['Heartbeat']:Connect(function() if v166['AutoLoot'] and (v103['Character'] and v103['Character']:FindFirstChild("HumanoidRootPart")) then v336() end end)
    else
        if v166['returnHomeAfterLoot'] then v347() else v188=nil end
    end
end;

local function v349()
    if not v166['AutoReviveLegit'] or v183 then return end;
    local v350=v139();if not v350 then return end;
    local v351=v350:FindFirstChild("BleedOutHealth");
    if v351 and v351['Enabled'] then return end;
    if not v153() then return end;
    local v352,v353=nil,math['huge'];
    for v354,v355 in ipairs(v96:GetPlayers()) do
        if v355~=v103 and v355['Character'] then
            local v356=v355['Character']:FindFirstChild("HumanoidRootPart");
            if v356 then
                local v357=v356:FindFirstChild("BleedOutHealth");
                if v357 and v357['Enabled'] then
                    local v358=((v356['Position']-v350['Position']))['Magnitude'];
                    if v358<v353 then v353=v358;v352={rootPart=v356;bleedOut=v357} end
                end
            end
        end
    end;
    if not v352 then return end;
    v183=true;
    local v359=v350['CFrame'];
    v350['CFrame']=v352['rootPart']['CFrame']+(v352['rootPart']['CFrame']['LookVector']*2);
    task['wait'](.1);
    local v360=tick();
    while v352['bleedOut'] and (v352['bleedOut']['Enabled'] and (tick()-v360)<=15) do task['wait'](.5) end;
    local v361=v139();if v361 then v361['CFrame']=v359 end;
    v183=false
end;

local function v362(v363)
    if not v363 or not v363['Character'] then return false end;
    local v364=v363['Character']:FindFirstChild("HumanoidRootPart");if not v364 then return false end;
    local v365=v364:FindFirstChild("BleedOutHealth");return v365 and v365['Enabled']
end;

local function v366(v367)
    if not v367 or not v367['Team'] then return false end;
    return v367['Team']['Name']:lower()=="lobby" or v367['Team']['TeamColor']==BrickColor['new']("White")
end;

local function v368()
    if not v166['AutoReviveSelf'] then return end;
    if not v103['Character'] or not v103['Character']:FindFirstChild("HumanoidRootPart") then return end;
    if tick()-v187<((v166['selfReviveCooldown'] or 7)) then return end;
    local v369=v103['Character']['HumanoidRootPart']['Position'];
    local v370=v103['Character']['HumanoidRootPart']:FindFirstChild("BleedOutHealth");
    if v370 and v370['Enabled'] then
        local v371=nil;
        if v166['selfReviveMode']=="Farthest" then
            local v372=-math['huge'];
            for v373,v374 in ipairs(v96:GetPlayers()) do
                if v374~=v103 and (v374['Character'] and v374['Character']:FindFirstChild("HumanoidRootPart")) then
                    local v375=(v374['Team'] and v374['Team']['TeamColor']==BrickColor['new'](v88({47,165;197,157,77;191;167,145;54,60},595289797))) or false;
                    if not v375 and (not v366(v374) and not v362(v374)) then
                        local v376=((v374['Character']['HumanoidRootPart']['Position']-v369))['Magnitude'];
                        if v376>v372 then v372=v376;v371=v374['Character']['HumanoidRootPart'] end
                    end
                end
            end
        else
            local v377={};
            for v378,v379 in ipairs(v96:GetPlayers()) do
                if v379~=v103 and (v379['Character'] and v379['Character']:FindFirstChild("HumanoidRootPart")) then
                    local v380=(v379['Team'] and v379['Team']['TeamColor']==BrickColor['new'](v88({242,57,30,116;251;53;93,230;136,242},315383668))) or false;
                    if not v380 and (not v366(v379) and not v362(v379)) then table['insert'](v377,v379['Character']['HumanoidRootPart']) end
                end
            end;
            if #v377>0 then v371=v377[math['random'](1,#v377)] end
        end;
        if v371 then v103['Character']['HumanoidRootPart']['CFrame']=v371['CFrame']+Vector3['new'](0,0,5);v187=tick()
        elseif v188 then v103['Character']['HumanoidRootPart']['CFrame']=v188;v187=tick() end
    end
end;

local function v381()
    local v382=(v103['Team'] and v103['Team']['TeamColor']==BrickColor['new'](v88({194,39,119;37;103;152,54,126;117;236},1376716319))) or false;
    if not v382 then return end;
    for v383,v384 in ipairs(v96:GetPlayers()) do
        if v384~=v103 and (v384['Character'] and v384['Character']:FindFirstChild("HumanoidRootPart")) then
            local v385=v384['Character']['HumanoidRootPart']:FindFirstChild("BleedOutHealth");
            if not v385 or not v385['Enabled'] then
                local v386=v103['Character']['HumanoidRootPart']['CFrame']['LookVector'];
                v384['Character']['HumanoidRootPart']['CFrame']=v103['Character']['HumanoidRootPart']['CFrame']+(v386*3);
                task['wait'](.05);
                local v387=v90(v89,"VirtualInputManager");
                v387:SendMouseButtonEvent(0,0,0,true,Enum['UserInputType']['MouseButton1'],0);
                task['wait']();
                v387:SendMouseButtonEvent(0,0,0,false,Enum['UserInputType']['MouseButton1'],0)
            end
        end
    end
end;

local function v388()
    local v389=(v103['Team'] and v103['Team']['TeamColor']==BrickColor['new'](v88({55;252,229,209,38;84;74,101,229,39},1257471949))) or false;
    if not v389 then return end;
    if not v103['Character'] or not v103['Character']:FindFirstChild("HumanoidRootPart") then return end;
    local v390,v391=nil,math['huge'];
    for v392,v393 in ipairs(v96:GetPlayers()) do
        if v393~=v103 and (v393['Character'] and v393['Character']:FindFirstChild("HumanoidRootPart")) then
            local v394=v393['Character']:FindFirstChildOfClass("Humanoid");
            if v394 and v394['Health']>0 then
                local v395=v393['Character']['HumanoidRootPart']:FindFirstChild("BleedOutHealth");
                if not v395 or not v395['Enabled'] then
                    local v396=((v393['Character']['HumanoidRootPart']['Position']-v103['Character']['HumanoidRootPart']['Position']))['Magnitude'];
                    if v396<v391 and v396<=v182 then v391=v396;v390=v393 end
                end
            end
        end
    end;
    if v390 then
        local v397=v103['Character']['HumanoidRootPart']['CFrame']['LookVector'];
        v390['Character']['HumanoidRootPart']['CFrame']=v103['Character']['HumanoidRootPart']['CFrame']+(v397*3);
        task['wait'](.05);
        local v398=v90(v89,"VirtualInputManager");
        v398:SendMouseButtonEvent(0,0,0,true,Enum['UserInputType']['MouseButton1'],0);
        task['wait']();
        v398:SendMouseButtonEvent(0,0,0,false,Enum['UserInputType']['MouseButton1'],0)
    end
end;

-- ============================================================
-- GUI CREATION
-- ============================================================
local v399 = v119("ScreenGui", {
    Name = "HanzUI",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 999
}, v104)

local v400, v401, v405 = 280, 65, 340 -- Lebar, Tinggi Header, Tinggi Total
local v403, v404 = 30, 6 -- Tinggi Tab, Spasi Tab

local v408 = v119("Frame", {
    Name = "Root",
    Size = UDim2.new(0, v400, 0, v405),
    Position = UDim2.new(.5, -v400/2, .5, -v405/2),
    BackgroundColor3 = v108,
    BorderSizePixel = 0,
    ClipsDescendants = true
}, v399)
v126(12, v408)
v119("UIStroke", { Color = v111, Thickness = 1.2, Transparency = .4 }, v408)

-- Header
local v411 = v119("Frame", {
    Name = "Header",
    Size = UDim2.new(1, 0, 0, v401),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundColor3 = Color3.fromRGB(48, 26, 90),
    BorderSizePixel = 0,
    ClipsDescendants = true,
    ZIndex = 3
}, v408)
v126(12, v411)

local headerGrad = v119("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(88, 46, 168)),
        ColorSequenceKeypoint.new(.5, Color3.fromRGB(62, 32, 126)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(36, 18, 72))
    }),
    Rotation = 90
}, v411)

v119("TextLabel", {
    Name = "Title",
    Size = UDim2.new(1, 0, .6, 0),
    Position = UDim2.new(0, 0, 0, 6),
    BackgroundTransparency = 1,
    Text = "HANZ HUB",
    Font = Enum.Font.GothamBlack,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 20,
    TextXAlignment = Enum.TextXAlignment.Center,
    ZIndex = 5
}, v411)

v119("TextLabel", {
    Name = "Subtitle",
    Size = UDim2.new(1, 0, .25, 0),
    Position = UDim2.new(0, 0, .65, 0),
    BackgroundTransparency = 1,
    Text = "SCRIPT HUB - PREMIUM EDITION",
    Font = Enum.Font.GothamBold,
    TextColor3 = Color3.fromRGB(210, 190, 255),
    TextSize = 8,
    TextXAlignment = Enum.TextXAlignment.Center,
    ZIndex = 5
}, v411)

local v413 = v119("TextButton", {
    Name = "Close",
    Size = UDim2.new(0, 22, 0, 22),
    Position = UDim2.new(1, -28, 0, 8),
    BackgroundColor3 = Color3.fromRGB(60, 45, 90),
    Text = "X",
    Font = Enum.Font.GothamBold,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 12,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    ZIndex = 6
}, v411)
v126(6, v413)
v413.MouseEnter:Connect(function()
    v97:Create(v413, TweenInfo.new(.15), { BackgroundColor3 = Color3.fromRGB(240, 90, 100) }):Play()
end)
v413.MouseLeave:Connect(function()
    v97:Create(v413, TweenInfo.new(.15), { BackgroundColor3 = Color3.fromRGB(60, 45, 90) }):Play()
end)

-- Tab Bar
local TabBar = v119("Frame", {
    Name = "TabBar",
    Size = UDim2.new(1, -20, 0, v403),
    Position = UDim2.new(0, 10, 0, v401 + 5),
    BackgroundColor3 = v109,
    BorderSizePixel = 0,
    ZIndex = 4
}, v408)
v126(8, TabBar)

local TabList = v119("Frame", {
    Name = "TabList",
    Size = UDim2.new(1, -8, 1, -8),
    Position = UDim2.new(0, 4, 0, 4),
    BackgroundTransparency = 1,
    ZIndex = 5
}, TabBar)

local tabNames = {"Combat", "Movement", "Visuals", "Info"}
local tabButtons = {}
local currentTab = 1

local pageContainer = v119("Frame", {
    Name = "Pages",
    Size = UDim2.new(1, -16, 1, -v401 - 48),
    Position = UDim2.new(0, 8, 0, v401 + 42),
    BackgroundTransparency = 1,
    ZIndex = 4
}, v408)

local v414 = {}
for i = 1, 4 do
    local page = v119("ScrollingFrame", {
        Name = "Page" .. i,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = v111,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        ScrollingDirection = Enum.ScrollingDirection.Y,
        Visible = (i == 1),
        ZIndex = 5
    }, pageContainer)
    local layout = v119("UIListLayout", {
        Padding = UDim.new(0, 5),
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder
    }, page)
    v119("UIPadding", {
        PaddingTop = UDim.new(0, 4),
        PaddingBottom = UDim.new(0, 6)
    }, page)
    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 12)
    end)
    v414[i] = page
end

local function switchTab(i)
    currentTab = i
    for idx, btn in ipairs(tabButtons) do
        local active = (idx == i)
        v97:Create(btn, TweenInfo.new(.15), {
            BackgroundColor3 = active and v111 or v110,
            TextColor3 = active and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(160, 155, 180)
        }):Play()
    end
    for idx, pg in ipairs(v414) do
        pg.Visible = (idx == i)
    end
end

for i, name in ipairs(tabNames) do
    local btn = v119("TextButton", {
        Name = "Tab" .. i,
        Size = UDim2.new(1/4, -2, 1, 0),
        Position = UDim2.new((i-1)/4, i == 1 and 0 or 1, 0, 0),
        BackgroundColor3 = v110,
        Text = name,
        Font = Enum.Font.GothamBold,
        TextColor3 = Color3.fromRGB(160, 155, 180),
        TextSize = 10,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        ZIndex = 6
    }, TabList)
    v126(6, btn)
    btn.MouseButton1Click:Connect(function() switchTab(i) end)
    btn.MouseEnter:Connect(function()
        if currentTab ~= i then
            v97:Create(btn, TweenInfo.new(.1), { BackgroundColor3 = v112 }):Play()
        end
    end)
    btn.MouseLeave:Connect(function()
        if currentTab ~= i then
            v97:Create(btn, TweenInfo.new(.1), { BackgroundColor3 = v110 }):Play()
        end
    end)
    tabButtons[i] = btn
end
switchTab(1)

-- Toggle Factory
local function v418(parent, label, default, callback)
    local state = default or false
    local row = v119("Frame", {
        Size = UDim2.new(1, 0, 0, 32),
        BackgroundColor3 = v109,
        BackgroundTransparency = .15,
        BorderSizePixel = 0,
        ZIndex = 9
    }, parent)
    v126(8, row)
    v119("UIStroke", { Color = v112, Thickness = 1, Transparency = .4 }, row)
    v119("TextLabel", {
        Size = UDim2.new(1, -60, 1, 0),
        Position = UDim2.new(0, 10, 0, 0),
        BackgroundTransparency = 1,
        Text = label,
        Font = Enum.Font.GothamBold,
        TextColor3 = Color3.fromRGB(245, 245, 245),
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 10
    }, row)
    local track = v119("Frame", {
        Size = UDim2.new(0, 36, 0, 18),
        Position = UDim2.new(1, -46, .5, 0),
        AnchorPoint = Vector2.new(0, .5),
        BackgroundColor3 = state and v111 or v112,
        BorderSizePixel = 0,
        ZIndex = 10
    }, row)
    v126(9, track)
    local dot = v119("Frame", {
        Size = UDim2.new(0, 14, 0, 14),
        Position = state and UDim2.new(1, -16, .5, 0) or UDim2.new(0, 2, .5, 0),
        AnchorPoint = Vector2.new(0, .5),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
        ZIndex = 11
    }, track)
    v126(7, dot)
    local hitbox = v119("TextButton", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
        ZIndex = 12
    }, row)
    local function setState(s, instant)
        state = s
        local info = TweenInfo.new(instant and 0 or .16)
        v97:Create(track, info, { BackgroundColor3 = s and v111 or v112 }):Play()
        v97:Create(dot, info, { Position = s and UDim2.new(1, -16, .5, 0) or UDim2.new(0, 2, .5, 0) }):Play()
        if callback then callback(s) end
    end
    hitbox.MouseButton1Click:Connect(function() setState(not state, false) end)
    setState(state, true)
    return {Set = setState, Get = function() return state end}
end

-- Slider Factory
local function v435(parent, label, minVal, maxVal, default, callback)
    local val = default
    local row = v119("Frame", {
        Size = UDim2.new(1, 0, 0, 46),
        BackgroundColor3 = v109,
        BackgroundTransparency = .15,
        BorderSizePixel = 0,
        ZIndex = 9
    }, parent)
    v126(8, row)
    v119("UIStroke", { Color = v112, Thickness = 1, Transparency = .4 }, row)
    v119("TextLabel", {
        Size = UDim2.new(1, -70, 0, 16),
        Position = UDim2.new(0, 10, 0, 6),
        BackgroundTransparency = 1,
        Text = label,
        Font = Enum.Font.GothamBold,
        TextColor3 = Color3.fromRGB(245, 245, 245),
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 10
    }, row)
    local valLabel = v119("TextLabel", {
        Size = UDim2.new(0, 50, 0, 16),
        Position = UDim2.new(1, -60, 0, 6),
        BackgroundTransparency = 1,
        Text = tostring(val),
        Font = Enum.Font.GothamBold,
        TextColor3 = Color3.fromRGB(200, 200, 200),
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Right,
        ZIndex = 10
    }, row)
    local bar = v119("Frame", {
        Size = UDim2.new(1, -20, 0, 5),
        Position = UDim2.new(0, 10, 0, 30),
        BackgroundColor3 = v112,
        BorderSizePixel = 0,
        ZIndex = 10
    }, row)
    v126(2, bar)
    local fill = v119("Frame", {
        Size = UDim2.new((val - minVal) / (maxVal - minVal), 0, 1, 0),
        BackgroundColor3 = v111,
        BorderSizePixel = 0,
        ZIndex = 11
    }, bar)
    v126(2, fill)
    local dragging = false
    local function update(input)
        local x = math.clamp((input.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        val = math.floor(minVal + x * (maxVal - minVal) + .5)
        fill.Size = UDim2.new(x, 0, 1, 0)
        valLabel.Text = tostring(val)
        if callback then callback(val) end
    end
    bar.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            update(i)
        end
    end)
    v99.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            update(i)
        end
    end)
    v99.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    return {Get = function() return val end}
end

-- Button Factory
local function v454(parent, label, callback)
    local btn = v119("TextButton", {
        Size = UDim2.new(1, 0, 0, 32),
        BackgroundColor3 = v110,
        BackgroundTransparency = .15,
        Text = label,
        Font = Enum.Font.GothamBold,
        TextColor3 = Color3.fromRGB(240, 240, 240),
        TextSize = 11,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        ZIndex = 9
    }, parent)
    v126(8, btn)
    v119("UIStroke", { Color = v112, Thickness = 1, Transparency = .5 }, btn)
    btn.MouseEnter:Connect(function()
        v97:Create(btn, TweenInfo.new(.12), { BackgroundColor3 = v112 }):Play()
    end)
    btn.MouseLeave:Connect(function()
        v97:Create(btn, TweenInfo.new(.12), { BackgroundColor3 = v110 }):Play()
    end)
    btn.MouseButton1Click:Connect(function()
        v97:Create(btn, TweenInfo.new(.08), { BackgroundColor3 = v111 }):Play()
        task.delay(.2, function()
            v97:Create(btn, TweenInfo.new(.15), { BackgroundColor3 = v110 }):Play()
        end)
        if callback then callback() end
    end)
    return btn
end

-- Dropdown Factory
local function v459(v460,v461,v462,v463,v464,v465,v466)
    local v467=(v462 and v462[v463]) or (v462 and v462[1]) or nil;
    local v468=false;local v469={};local v470=v466 and 50 or 46;
    local v471=v119("Frame",{Size=UDim2['new'](1,0,0,v470),BackgroundColor3=v109,BackgroundTransparency=.15;BorderSizePixel=0,ClipsDescendants=false,ZIndex=9},v460);
    v126(8,v471);
    v119("TextLabel",{Text=v461,Font=Enum['Font']['GothamBold'],TextColor3=Color3['fromRGB'](255,255,255);TextSize=10,BackgroundTransparency=1;Size=UDim2['new'](1,-12,0,16),Position=UDim2['new'](0,6,0,2),TextXAlignment=Enum['TextXAlignment']['Left'],TextTruncate=Enum['TextTruncate']['AtEnd'],ZIndex=10},v471);
    local v472=v466 and -64 or -16;
    local v473=v119("Frame",{Size=UDim2['new'](1,v472,0,22),Position=UDim2['new'](0,4,0,20),BackgroundColor3=Color3['fromRGB'](36,32,50);BackgroundTransparency=.1;BorderSizePixel=0,ZIndex=10},v471);
    v126(6,v473);
    v119("UIStroke",{Color=v111,Thickness=1,Transparency=.6},v473);
    local v474=v119("TextLabel",{Text=v467 and ((v465 and ((typeof(v467)=="Instance" and (v467['DisplayName'].." ("..(v467['Name']..")")) or tostring(v467))) or tostring(v467))) or ("Pilih "..(v461.."...")),Font=Enum['Font']['Gotham'];TextColor3=v467 and Color3['fromRGB'](255,255,255) or Color3['fromRGB'](180,180,180),TextSize=9;BackgroundTransparency=1;Size=UDim2['new'](.85,0,1,0);Position=UDim2['new'](.04,0,0,0);TextXAlignment=Enum['TextXAlignment']['Left'],TextTruncate=Enum['TextTruncate']['AtEnd'],ZIndex=11},v473);
    local v475=v119("TextLabel",{Text="v";Font=Enum['Font']['GothamBold'];TextColor3=Color3['fromRGB'](180,180,180);TextSize=10;BackgroundTransparency=1,Size=UDim2['new'](0,20,1,0);Position=UDim2['new'](1,-22,0,0),TextXAlignment=Enum['TextXAlignment']['Center'],ZIndex=11},v473);
    local v476=v119("TextButton",{Size=UDim2['new'](1,0,1,0);BackgroundTransparency=1,Text="";AutoButtonColor=false;ZIndex=12},v473);
    local v477=nil;
    if v466 then
        v477=v119("TextButton",{Size=UDim2['new'](0,48,0,22);Position=UDim2['new'](1,-52,0,20),BackgroundColor3=v111;Text="GO";TextColor3=Color3['fromRGB'](255,255,255);Font=Enum['Font']['GothamBold'];TextSize=9;BorderSizePixel=0;AutoButtonColor=false,ZIndex=10},v471);
        v126(6,v477);
        v477['MouseEnter']:Connect(function() (v97:Create(v477,TweenInfo['new'](.15),{BackgroundColor3=Color3['fromRGB'](170,120,250)})):Play() end);
        v477['MouseLeave']:Connect(function() (v97:Create(v477,TweenInfo['new'](.15),{BackgroundColor3=v111})):Play() end)
    end;
    local v478=v119("Frame",{Size=UDim2['new'](0,0,0,0);Position=UDim2['new'](0,0,0,0),BackgroundColor3=Color3['fromRGB'](22,19,34),BorderSizePixel=0;Visible=false,ZIndex=50,ClipsDescendants=true},v399);
    v126(6,v478);
    v119("UIStroke",{Color=v111,Thickness=1,Transparency=.5},v478);
    local v479=v119("ScrollingFrame",{Size=UDim2['new'](1,0,1,0);BackgroundTransparency=1;BorderSizePixel=0;ScrollBarThickness=2,ScrollBarImageColor3=v111;CanvasSize=UDim2['new'](0,0,0,0),ScrollingDirection=Enum['ScrollingDirection']['Y'];ZIndex=51},v478);
    local v480=v119("UIListLayout",{Padding=UDim['new'](0,2);HorizontalAlignment=Enum['HorizontalAlignment']['Center'],SortOrder=Enum['SortOrder']['LayoutOrder']},v479);
    v119("UIPadding",{PaddingTop=UDim['new'](0,4);PaddingBottom=UDim['new'](0,4)},v479);
    (v480:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function() v479['CanvasSize']=UDim2['new'](0,0,0,v480['AbsoluteContentSize']['Y']+8) end);
    local v481,v482=24,5;
    local function v483(v484) v484=math['max'](v484,1);return(math['min'](v484,v482)*v481+((math['min'](v484,v482)-1))*2)+10 end;
    local function v485() v468=false;(v97:Create(v475,TweenInfo['new'](.18),{Rotation=0})):Play();local v486=v473['AbsoluteSize']['X'];(v97:Create(v478,TweenInfo['new'](.18,Enum['EasingStyle']['Quad'],Enum['EasingDirection']['In']),{Size=UDim2['new'](0,v486,0,0)})):Play();task['delay'](.19,function() v478['Visible']=false end) end;
    local function v487(v488) if v465 and typeof(v488)=="Instance" then return v488['DisplayName'].." ("..(v488['Name']..")") end;return tostring(v488) end;
    local function v489(v490)
        for v491,v492 in ipairs(v469) do v492:Destroy() end;
        v469={};v462=v490 or v462 or{};
        for v493,v494 in ipairs(v462) do
            local v495=v494;local v496=v487(v494);local v497=(v494==v467);
            local v498=v119("TextButton",{Size=UDim2['new'](.96,0,0,v481),BackgroundColor3=v497 and v111 or Color3['fromRGB'](42,38,56);Text=v496;TextColor3=Color3['fromRGB'](220,220,220);Font=Enum['Font']['Gotham'],TextSize=9,BorderSizePixel=0;TextXAlignment=Enum['TextXAlignment']['Left'],TextTruncate=Enum['TextTruncate']['AtEnd'],ZIndex=52,LayoutOrder=v493},v479);
            v126(4,v498);
            v119("UIPadding",{PaddingLeft=UDim['new'](0,6),PaddingRight=UDim['new'](0,4)},v498);
            v498['MouseEnter']:Connect(function() if v495~=v467 then (v97:Create(v498,TweenInfo['new'](.15),{BackgroundColor3=Color3['fromRGB'](60,54,84)})):Play() end end);
            v498['MouseLeave']:Connect(function() local v499=(v495==v467) and v111 or Color3['fromRGB'](42,38,56);(v97:Create(v498,TweenInfo['new'](.15),{BackgroundColor3=v499})):Play() end);
            v498['MouseButton1Click']:Connect(function()
                v467=v495;v474['Text']=v487(v495);v474['TextColor3']=Color3['fromRGB'](255,255,255);
                for v500,v501 in ipairs(v469) do (v97:Create(v501,TweenInfo['new'](.15),{BackgroundColor3=Color3['fromRGB'](42,38,56)})):Play() end;
                (v97:Create(v498,TweenInfo['new'](.15),{BackgroundColor3=v111})):Play();
                v485();if v464 then v464(v495) end
            end);
            table['insert'](v469,v498)
        end
    end;
    v489(v462);
    v476['MouseButton1Click']:Connect(function()
        v468=not v468;
        if v468 then
            if v465 then
                local v502={};for v503,v504 in ipairs(v96:GetPlayers()) do if v504~=v103 then table['insert'](v502,v504) end end;
                v489(v502);
                if #v502==0 then v474['Text']="No Players";v474['TextColor3']=Color3['fromRGB'](180,180,180);v485();return end
            end;
            local v505=v473['AbsolutePosition'];local v506=v473['AbsoluteSize'];
            v478['Position']=UDim2['new'](0,v505['X'],0,(v505['Y']+v506['Y'])+2);
            v478['Size']=UDim2['new'](0,v506['X'],0,0);v478['Visible']=true;
            (v97:Create(v475,TweenInfo['new'](.2),{Rotation=180})):Play();
            (v97:Create(v478,TweenInfo['new'](.25,Enum['EasingStyle']['Quad'],Enum['EasingDirection']['Out']),{Size=UDim2['new'](0,v506['X'],0,v483(#v469))})):Play()
        else v485() end
    end);
    v100['Heartbeat']:Connect(function()
        if v468 and v478['Visible'] then
            local v507=v473['AbsolutePosition'];local v508=v473['AbsoluteSize'];
            v478['Position']=UDim2['new'](0,v507['X'],0,(v507['Y']+v508['Y'])+2);
            v478['Size']=UDim2['new'](0,v508['X'],0,v478['Size']['Y']['Offset'])
        end
    end);
    return{Get=function() return v467 end,Set=function(v509,v510,v511) v467=v510;v474['Text']=v487(v510);v474['TextColor3']=Color3['fromRGB'](255,255,255);if not v511 and v464 then v464(v510) end end,Refresh=function() if v465 then local v512={};for v513,v514 in ipairs(v96:GetPlayers()) do if v514~=v103 then table['insert'](v512,v514) end end;v489(v512) end end;GoButton=v477,Container=v471}
end;

-- Sound + server hop
local function v515(v516,v517)
    local v518=Instance['new']("Sound",workspace['CurrentCamera']);
    v518['SoundId']="rbxassetid://"..v516;v518['Volume']=v517;v518['Looped']=false;v518:Play();
    (v90(v89,"Debris")):AddItem(v518,5)
end;
local function v519()
    local v520=v89['PlaceId'];
    local v521={};local v522="";local v523=(os['date']("*t"))['hour'];
    if not pcall(function() v521=(v90(v89,"HttpService")):JSONDecode(readfile("hanz_hop.json")) end) then
        table['insert'](v521,v523);writefile("hanz_hop.json",(v90(v89,"HttpService")):JSONEncode(v521))
    end;
    local function v524()
        local v525="https://games.roblox.com/v1/games/"..(v520.."/servers/Public?sortOrder=Asc&limit=100");
        if v522~="" then v525=v525..("&cursor="..v522) end;
        local v526=(v90(v89,"HttpService")):JSONDecode(v91(v89,v525));
        if v526['nextPageCursor'] and (v526['nextPageCursor']~="null" and v526['nextPageCursor']~=nil) then v522=v526['nextPageCursor'] end;
        local v527=0;
        for v528,v529 in pairs(v526['data']) do
            local v530=tostring(v529['id']);local v531=true;
            if tonumber(v529['maxPlayers'])>tonumber(v529['playing']) then
                for v532,v533 in pairs(v521) do
                    if v527==0 then
                        if tonumber(v523)~=tonumber(v533) then pcall(function() delfile("hanz_hop.json");v521={};table['insert'](v521,v523) end) end
                    elseif v530==tostring(v533) then v531=false end;
                    v527=v527+1
                end;
                if v531 then
                    table['insert'](v521,v530);
                    pcall(function()
                        writefile("hanz_hop.json",(v90(v89,"HttpService")):JSONEncode(v521));
                        task['wait']();
                        (v90(v89,"TeleportService")):TeleportToPlaceInstance(v520,v530,v103)
                    end);
                    task['wait'](4)
                end
            end
        end
    end;
    task['spawn'](function() while true do pcall(function() v524();if v522~="" then v524() end end);task['wait']() end end)
end;
local v534=5470076;
local v535={[232]=true,[233]=true;[253]=true;[254]=true;[255]=true};
local function v536(v537)
    if not v189 then return end;
    pcall(function()
        local v538=v537:GetRankInGroup(v534);
        if v535[v538] then v515("9118823106",3);task['wait'](3);v519() end
    end)
end;

-- Spoof knife system
local v539={enabled=false,selected=nil,injected={},viewData={};knivesDB=nil,constants=nil;rarityNames=nil;eventOffsets=nil;colors=nil;previewCF=CFrame['new'](0,0,0,5.58793545e-08,-0.707106829,-0.707106829,0,.707106769,-0.707106769,1,3.7252903e-08,3.7252903e-08);charConn=nil};
local function v540() if v539['knivesDB'] then return v539['knivesDB'] end;local v541=v90(v89,"ReplicatedStorage");local v542,v543=pcall(function() return require((v541:WaitForChild("ItemDatabases")):WaitForChild("Knives")) end);if v542 and type(v543)=="table" then v539['knivesDB']=v543;return v543 end;v542,v543=pcall(function() return((require(v541:WaitForChild("Load")))("Databases")):Get("Knives") end);if v542 and type(v543)=="table" then v539['knivesDB']=v543;return v543 end;return nil end;
local function v544() if v539['constants'] then return v539['constants'] end;local v545=v90(v89,"ReplicatedStorage");local v546,v547=pcall(function() return require((v545:WaitForChild("Modules")):WaitForChild("Constants")) end);if v546 and type(v547)=="table" then v539['constants']=v547;return v547 end;v546,v547=pcall(function() return(require(v545:WaitForChild("Load")))("Constants") end);if v546 and type(v547)=="table" then v539['constants']=v547;return v547 end;return nil end;
local function v548(v549)
    local v550=v540();if v550 and v550[v549] then return v550[v549] end;
    local v551=v90(v89,"ReplicatedStorage");
    local v552=v551:FindFirstChild("Assets") and (v551['Assets']:FindFirstChild("Game") and v551['Assets']['Game']:FindFirstChild("Knives"));
    local v553=v552 and v552:FindFirstChild(v549);
    if v553 then
        local v554=v553:GetAttribute("DisplayName") or v553:GetAttribute("ItemName");
        if not v554 then v554=(v549:gsub("_"," ")):gsub("(%a)([%w_']*)",function(v555,v556) return v555:upper()..v556:lower() end) end;
        return{Name=v554,Rarity=v553:GetAttribute("Rarity") or 1;Particles=v553:GetAttribute("Particles") or v553:FindFirstChildOfClass("ParticleEmitter")~=nil}
    end;
    return nil
end;
local function v557(v558) local v559=v548(v558);if v559 and v559['Name'] then return v559['Name'] end;return(v558:gsub("_"," ")):gsub("(%a)([%w_']*)",function(v560,v561) return v560:upper()..v561:lower() end) end;
local function v562() local v563=v103:FindFirstChild("PlayerGui");if not v563 then return nil end;local v564=v563:FindFirstChild("Menus");if not v564 then return nil end;local v565=v564:FindFirstChild("Inventory");if not v565 then return nil end;local v566=v565:FindFirstChild("Content");if not v566 then return nil end;return v566:FindFirstChild("Knives") end;
local function v567() local v568=v90(v89,"ReplicatedStorage");local v569=v568:FindFirstChild("Assets");if not v569 then return nil end;local v570=v569:FindFirstChild("Game");if not v570 then return nil end;return v570:FindFirstChild("Knives") end;
local function v571(v572) for v573,v574 in ipairs(v572:GetChildren()) do if v574:IsA("ImageButton") or v574:IsA("GuiButton") then local v575=v574:FindFirstChild("Item");if v575 and v575:FindFirstChild("Weapon") then return v574 end end end;return nil end;
local function v576(v577,v578)
    local v579=v577:FindFirstChildWhichIsA("Camera");if v579 then v579:Destroy() end;
    local v580=Instance['new']("Camera");v580['Name']="PreviewCamera";v580['HeadScale']=0;
    local v581=v578['Size'];
    v580['FieldOfView']=(v581['Y']/3.051)*.79+math['clamp'](v581['Z']*.375-.8,0,10);
    v580['CFrame']=CFrame['new'](0,.07,0)*CFrame['lookAt'](Vector3['new'](0,0,175),Vector3['new'](0,0,0));
    v580['Parent']=v577;v577['CurrentCamera']=v580;
    (v580:GetPropertyChangedSignal("HeadScale")):Connect(function()
        local v582=v580['HeadScale'];
        v580['CFrame']=CFrame['new'](0,.07,0)*CFrame['lookAt'](Vector3['new'](math['sin'](v582)*175,0,math['cos'](v582)*175),Vector3['new'](0,0,0))
    end);
    local v583=v97:Create(v580,TweenInfo['new'](3,Enum['EasingStyle']['Linear'],Enum['EasingDirection']['Out'],-1),{HeadScale=6.34});
    local v584=v97:Create(v580,TweenInfo['new'](.5,Enum['EasingStyle']['Quint'],Enum['EasingDirection']['Out']),{HeadScale=6.35});
    return v580,v583,v584
end;
local function v585(v586,v587)
    local v588=v586:FindFirstChild("Item");if not v588 then v588=Instance['new']("Folder");v588['Name']="Item";v588['Parent']=v586 end;
    local v589=v588:FindFirstChild("Weapon");if not v589 or not v589:IsA("ViewportFrame") then return end;
    local v590=v589:FindFirstChild("Object");if v590 then v590:Destroy() end;
    local v591=v587:Clone();v591['Name']="Object";v591['Parent']=v589;
    local v592={};
    for v593,v594 in ipairs(v591:GetChildren()) do if v594:IsA("BasePart") then v592[v594]=v591['CFrame']:ToObjectSpace(v594['CFrame']) end end;
    for v595,v596 in ipairs(v591:GetDescendants()) do if v596:IsA("ParticleEmitter") or v596:IsA("Beam") or v596:IsA("Trail") or v596:IsA("Fire") or v596:IsA("Smoke") or v596:IsA("Sparkles") then v596:Destroy() end end;
    v591:PivotTo(v539['previewCF']);
    for v597,v598 in pairs(v592) do v597['CFrame']=v591['CFrame']:ToWorldSpace(v598) end;
    local v599,v600,v601=v576(v589,v591);
    v539['viewData'][v586]={camera=v599,rotationTween=v600;restingTween=v601;object=v591}
end;
local function v602(v603,v604)
    local v605=v548(v604);if not v605 then return end;
    local v606=v544();
    local v607=(v606 and v606['RARITY_NAME']) or{[0]="Default";[1]="Legacy",[2]="Limited",[3]="Common";[4]="Uncommon",[5]="Rare";[6]="Epic",[7]="Legendary",[8]="Spectrum",[9]="Reaper";[10]="Artifact"};
    local v608=(v606 and v606['COLOR']) or{WHITE=Color3['fromRGB'](240,240,240);LIGHT_BLUE=Color3['fromRGB'](0,215,255),LIME_GREEN=Color3['fromRGB'](0,255,0),RED=Color3['fromRGB'](255,70,70)};
    v539['colors']=v608;
    local v609=v603:FindFirstChild("ItemInfo",true);
    if v609 then
        local v610=v609:FindFirstChild("ItemName");if v610 and v610:IsA("TextLabel") then v610['Text']=v605['Name'] or v604 end;
        local v611=v609:FindFirstChild("Rarity");
        if v611 then
            for v612,v613 in ipairs(v611:GetChildren()) do if v613:IsA("UIGradient") then v613:Destroy() end end;
            local v614=v607[v605['Rarity']] or"None";
            local v615=v90(v89,"ReplicatedStorage");
            local v616=v615:FindFirstChild("Assets") and v615['Assets']:FindFirstChild("UIGradients");
            local v617=v616 and v616:FindFirstChild(v614);
            if v617 then (v617:Clone())['Parent']=v611 end
        end;
        local v618=v609:FindFirstChild("Year");
        if v618 then if v605['Year'] then v618['Text']=tostring(v605['Year']);v618['Visible']=true else v618:Destroy() end end;
        local v619=v609:FindFirstChild("Serial");
        if v619 then if v605['Stock'] then v619['Text']="#"..tostring(v605['Stock']);v619['Visible']=true else v619:Destroy() end end
    end;
    v603['Name']=v605['Name'] or v604;
    if v605['Rarity']==9 then
        local v620=v603:FindFirstChild("ReaperGradient");if v620 and v620:IsA("UIGradient") then v620['Enabled']=true end;
        local v621=v603:FindFirstChild("Sunburst");if v621 then v621['Visible']=true end
    end;
    local v622=v603:FindFirstChild("Icons");
    if v622 then
        local v623=v622:FindFirstChild("Particles");if v623 then v623['Visible']=v605['Particles']==true end;
        local v624=v622:FindFirstChild("Craftable");if v624 then v624['Visible']=v605['Craftable']==true end;
        local v625=v622:FindFirstChild("Gamepass");if v625 then v625['Visible']=not(not v605['Gamepass']) end;
        local v626=v622:FindFirstChild("Premium");if v626 then v626['Visible']=v605['PremiumOnly'] or false end;
        local v627=v622:FindFirstChild("Promo");if v627 then v627['Visible']=v605['PromoItem'] or false end;
        local v628=v622:FindFirstChild("Tradable");if v628 then v628['Visible']=v605['TradingDisabled'] or false;if v605['TradingDisabled'] then v628['ImageColor3']=v608['RED'] end end;
        local v629=v622:FindFirstChild("Event");
        if v629 then
            if v605['Event'] then
                local v630=(v606 and v606['EVENT_SPRITE_IMAGE_OFFSET']) or{};
                local v631=v630[v605['Event']];if v631 then v629['ImageRectOffset']=v631 end;
                v629['Visible']=true
            else v629['Visible']=false end
        end
    end
end;
local function v632(v633)
    local v634=v103['Character'];if not v634 then return end;
    local v635=v567();if not v635 then return end;
    local v636=v635:FindFirstChild(v633);if not v636 or not v636:IsA("BasePart") then return end;
    local v637=v634:FindFirstChild("SpoofedItem");if v637 then v637:Destroy() end;
    local v638=v634:FindFirstChild("KnifeAttachment");if v638 then v638:Destroy() end;
    local v639=v636:Clone();v639['Name']="SpoofedItem";v639['Anchored']=false;v639['CanCollide']=false;v639['Parent']=v634;
    local v640=tostring(v103['Team'])=="Killer";local v641;
    if v640 then v641=v634:FindFirstChild("RightHand") or v634:FindFirstChild("LeftHand") else v641=v634:FindFirstChild("UpperTorso") or v634:FindFirstChild("Torso") or v634:FindFirstChild("HumanoidRootPart") end;
    if not v641 then return end;
    local v642=Instance['new']("Weld");v642['Name']="SpoofWeld";v642['Part0']=v641;v642['Part1']=v639;v642['Parent']=v641;
    if v640 then
        local v643=v639:FindFirstChild("Grip");
        if v643 and v643:IsA("Attachment") then v642['C0']=v643['CFrame']:Inverse()*CFrame['Angles'](0,math['pi']/2,0) else v642['C0']=CFrame['new'](.1,1.148,0)*CFrame['Angles'](0,math['pi']/2,0) end
    else
        local v644=v639:FindFirstChild("BodyBackAttachment");
        local v645=Vector3['new'](.004,-0.115,.7);
        local v646=CFrame['new'](0,0,0,-0.044831,.641232,.766036,-0.053403,.764172,-0.642798,-0.997566,-0.069726,-1.4e-05);
        if v644 and v644:IsA("Attachment") then v646=v644['CFrame']['Rotation']:Inverse() end;
        v642['C0']=CFrame['new'](v645)*v646
    end
end;
local function v647(v648)
    if v539['injected'][v648] then return end;
    local v649=v562();local v650=v567();if not v649 or not v650 then return end;
    local v651=v650:FindFirstChild(v648);if not v651 then return end;
    local v652=nil;
    for v653,v654 in ipairs(v649:GetChildren()) do
        if v654:IsA("GuiButton") then local v655=v654:GetAttribute("ItemID");if v655 and v655:lower()==v648:lower() then v652=v654;break end end
    end;
    if not v652 then
        local v656=v571(v649);if not v656 then return end;
        v652=v656:Clone();v652['Name']=v648;v652['Visible']=true;v652:SetAttribute("ItemID",v648);v652:SetAttribute("Quantity",1);v652:SetAttribute("Equipped",false);v652:SetAttribute("DupeCount",0);
        v585(v652,v651);v602(v652,v648);v652['Parent']=v649
    else v602(v652,v648) end;
    v539['injected'][v648]=v652;
    local v657=v539['colors'] or{WHITE=Color3['fromRGB'](240,240,240);LIGHT_BLUE=Color3['fromRGB'](0,215,255),LIME_GREEN=Color3['fromRGB'](0,255,0)};
    local v658=v539['viewData'][v652];
    local v659=v97:Create(v652,TweenInfo['new'](.2),{ImageColor3=v657['LIGHT_BLUE']});
    local v660=v97:Create(v652,TweenInfo['new'](.2),{ImageColor3=v657['WHITE']});
    local v661=v97:Create(v652,TweenInfo['new'](.2),{ImageColor3=v657['LIME_GREEN']});
    local v662=v652:FindFirstChild("UIScale") or v652;
    local v663=v97:Create(v662,TweenInfo['new'](.2,Enum['EasingStyle']['Quint']),{Scale=.95});
    local v664=v97:Create(v662,TweenInfo['new'](.2,Enum['EasingStyle']['Quint']),{Scale=1});
    v652['MouseEnter']:Connect(function() if v652:GetAttribute("Equipped")==false then v659:Play() end;if v658 and v658['rotationTween'] then v658['rotationTween']:Play() end end);
    v652['MouseLeave']:Connect(function() if v652:GetAttribute("Equipped")==false then v660:Play() end;if v658 and (v658['rotationTween'] and v658['restingTween']) then v658['rotationTween']:Cancel();task['wait']();v658['restingTween']:Play() end;v664:Play() end);
    v652['MouseButton1Down']:Connect(function() v663:Play() end);
    v652['InputEnded']:Connect(function() v664:Play() end);
    v652['MouseButton1Click']:Connect(function()
        for v665,v666 in ipairs(v649:GetChildren()) do if v666:IsA("GuiButton") then pcall(function() v666:SetAttribute("Equipped",false);v666['ImageColor3']=v657['WHITE'] end) end end;
        v652:SetAttribute("Equipped",true);v661:Play();v539['selected']=v648;v632(v648)
    end)
end;
local function v667()
    local v668=v567();if not v668 then return end;
    local v669=v562();if not v669 then return end;
    for v671,v672 in ipairs(v668:GetChildren()) do if v672:IsA("BasePart") then v647(v672['Name']) end end
end;
local function v673(v674)
    v539['enabled']=v674;
    if v539['charConn'] then v539['charConn']:Disconnect();v539['charConn']=nil end;
    if v674 then
        v667();
        v539['charConn']=v103['CharacterAdded']:Connect(function(v675)
            task['spawn'](function()
                repeat task['wait']() until v675:FindFirstChild("UpperTorso") or v675:FindFirstChild("Torso") or v675:FindFirstChild("HumanoidRootPart");
                task['wait'](.5);
                if v539['enabled'] then v667();if v539['selected'] then task['wait'](.3);v632(v539['selected']) end end
            end)
        end)
    end
end;

-- ============================================================
-- AUTO CARRY (FITUR BARU)
-- ============================================================
local carryFolder = v90(v89,"ReplicatedStorage"):FindFirstChild("Communication") and v90(v89,"ReplicatedStorage").Communication:FindFirstChild("Events")
local carryLearning, carryRemote, carryArgs, carryActive = false, nil, {}, false

local function hookCarry()
    if hookmetamethod then
        pcall(function()
            local old
            old = hookmetamethod(game, "__namecall", function(self, ...)
                if getnamecallmethod() == "FireServer" and carryLearning then
                    local ok, isRemote = pcall(function() return self:IsA("RemoteEvent") end)
                    if ok and isRemote and self.Parent == carryFolder then
                        carryLearning = false
                        carryRemote = self
                        carryArgs = {...}
                        
                        local tabMovement = v414[2]
                        for _, child in ipairs(tabMovement:GetDescendants()) do
                            if child.Name == "StatusCarry" then
                                child.Text = "✓ SIAP"
                                child.TextColor3 = Color3.fromRGB(120,255,120)
                            elseif child.Name == "RecCarryBtn" then
                                child.Text = "SUDAH"
                                child.BackgroundColor3 = Color3.fromRGB(60,180,90)
                            end
                        end
                    end
                end
                return old(self, ...)
            end)
        end)
    end
end
hookCarry()

-- ============================================================
-- PAGE 1
-- ============================================================
local v676 = v414[1]
v418(v676, "Infinity Jump", false, function(v) v204(v) end)
v418(v676, "Double Jump", false, function(v) v208(v) end)
v418(v676, "Spoof Knife", false, function(v) v673(v) end)
v418(v676, "Noclip", false, function(v) v166.Noclip = v; v223() end)
v418(v676, "Fullbright", false, function(v) v166.Fullbright = v; v288() end)
v418(v676, "No Fog", false, function(v) v166.NoFog = v; v285() end)
v418(v676, "Anti Trap", false, function(v) v166.AntiTrap = v; v293() end)
v418(v676, "Anti AFK", false, function(v)
    v166.AntiAFK = v
    if v170 then v170:Disconnect(); v170 = nil end
    if v then
        v170 = v100.Heartbeat:Connect(function()
            if v166.AntiAFK then
                local vim = v90(v89, "VirtualInputManager")
                vim:SendKeyEvent(true, Enum.KeyCode.W, false, v89)
                task.wait(.05)
                vim:SendKeyEvent(false, Enum.KeyCode.W, false, v89)
                task.wait(15)
            end
        end)
    end
end)
v418(v676, "ESP Players", false, function(v) v166.ESP = v; v229() end)
v418(v676, "ESP Exits", false, function(v) v166.ESPExits = v; v264() end)
v418(v676, "ESP Traps", false, function(v) v166.ESPTraps = v; v244() end)
v418(v676, "ESP Loot", false, function(v) v166.ESPLoot = v; v274() end)

-- ============================================================
-- PAGE 2 (MOVEMENT + AUTO CARRY)
-- ============================================================
local v690 = v414[2]

-- AUTO CARRY SECTION
local carryRow = v119("Frame", { Size = UDim2.new(1, 0, 0, 60), BackgroundColor3 = v109, BackgroundTransparency = .15, BorderSizePixel = 0, ZIndex = 9 }, v690)
v126(8, carryRow)
v119("UIStroke", { Color = v112, Thickness = 1, Transparency = .4 }, carryRow)

v119("TextLabel", { Text = "Auto Carry (Rekam)", Font = Enum.Font.GothamBold, TextColor3 = Color3.fromRGB(255,255,255), TextSize = 11, BackgroundTransparency = 1, Size = UDim2.new(1, -12, 0, 16), Position = UDim2.new(0, 6, 0, 4), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 10 }, carryRow)

local carryBtnContainer = v119("Frame", { Size = UDim2.new(1, -12, 0, 28), Position = UDim2.new(0, 6, 0, 24), BackgroundTransparency = 1, ZIndex = 10 }, carryRow)

local recCarryBtn = v119("TextButton", { Name = "RecCarryBtn", Size = UDim2.new(0.4, -2, 1, 0), Position = UDim2.new(0, 0, 0, 0), BackgroundColor3 = v111, Text = "MULAI REKAM", TextColor3 = Color3.fromRGB(255,255,255), Font = Enum.Font.GothamBold, TextSize = 10, BorderSizePixel = 0, AutoButtonColor = false, ZIndex = 10 }, carryBtnContainer)
v126(4, recCarryBtn)

local statusCarry = v119("TextLabel", { Name = "StatusCarry", Text = "IDLE", Font = Enum.Font.GothamBold, TextColor3 = Color3.fromRGB(180,180,180), TextSize = 10, BackgroundTransparency = 1, Size = UDim2.new(0.3, 0, 1, 0), Position = UDim2.new(0.4, 0, 0, 0), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 10 }, carryBtnContainer)

local autoCarryBtn = v119("TextButton", { Name = "AutoCarryBtn", Size = UDim2.new(0.3, -2, 1, 0), Position = UDim2.new(0.7, 2, 0, 0), BackgroundColor3 = v112, Text = "AUTO: OFF", TextColor3 = Color3.fromRGB(255,255,255), Font = Enum.Font.GothamBold, TextSize = 10, BorderSizePixel = 0, AutoButtonColor = false, ZIndex = 10 }, carryBtnContainer)
v126(4, autoCarryBtn)

recCarryBtn.MouseButton1Click:Connect(function()
    if carryRemote then return end
    if not carryLearning then
        carryLearning = true
        statusCarry.Text = "REC..."
        statusCarry.TextColor3 = Color3.fromRGB(255,200,80)
        recCarryBtn.BackgroundColor3 = Color3.fromRGB(200,60,60)
        recCarryBtn.Text = "STOP REKAM"
    else
        carryLearning = false
        statusCarry.Text = "IDLE"
        statusCarry.TextColor3 = Color3.fromRGB(180,180,180)
        recCarryBtn.BackgroundColor3 = v111
        recCarryBtn.Text = "MULAI REKAM"
    end
end)

autoCarryBtn.MouseButton1Click:Connect(function()
    if not carryRemote then return end
    carryActive = not carryActive
    if carryActive then
        autoCarryBtn.Text = "AUTO: ON"
        autoCarryBtn.BackgroundColor3 = Color3.fromRGB(60,200,90)
        task.spawn(function()
            while carryActive do
                pcall(function() carryRemote:FireServer(unpack(carryArgs)) end)
                task.wait(0.2)
            end
        end)
    else
        autoCarryBtn.Text = "AUTO: OFF"
        autoCarryBtn.BackgroundColor3 = v112
    end
end)

-- FITUR LAIN DI PAGE 2
v418(v690, "Panic TP", false, function(v)
    v166.PanicTP = v
    if v173 then v173:Disconnect(); v173 = nil end
    if v then v173 = v100.Heartbeat:Connect(function() if v166.PanicTP then v321() end end) end
end)
v418(v690, "Headless (Spam)", false, function(v)
    v189 = v
    if v190 then v190:Disconnect(); v190 = nil end
    if v then
        for _, plr in ipairs(v96:GetPlayers()) do task.spawn(function() v536(plr) end) end
        v190 = v96.PlayerAdded:Connect(function(plr) task.spawn(function() v536(plr) end) end)
    end
end)
v435(v690, "Speed", 16, 100, 16, function(v)
    v155 = v
    v166.Speed = v
    v166.speedEnabled = (v > 16)
    local char = v138()
    if char then v196(char, v) end
end)
v435(v690, "Jump Power", 50, 100, 50, function(v)
    v156 = v
    local char = v138()
    if char then v200(char, v) end
end)
v418(v690, "Auto Escape", false, function(v)
    v166.AutoEscape = v
    if v174 then v174:Disconnect(); v174 = nil end
    if v then v174 = v100:Heartbeat:Connect(v319) end
end)
v418(v690, "Auto Loot", false, function(v) v166.AutoLoot = v; v348() end)
v418(v690, "Auto Revive (Legit)", false, function(v)
    v166.AutoReviveLegit = v
    if v176 then v176:Disconnect(); v176 = nil end
    if v then v176 = v100:Heartbeat:Connect(v349) end
end)
v418(v690, "Auto Revive (Self)", false, function(v)
    v166.AutoReviveSelf = v
    if v177 then v177:Disconnect(); v177 = nil end
    if v then v177 = v100:Heartbeat:Connect(v368) end
end)

-- Self Revive Mode
v166.selfReviveMode = "Random"
do
    local modes = {"Random", "Farthest"}
    local idx = 1
    local color = Color3.fromRGB(85, 80, 110)
    local frame = v119("Frame", {Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = v109, BackgroundTransparency = .25, BorderSizePixel = 0, ZIndex = 9}, v690)
    v126(8, frame)
    v119("TextLabel", {Text = "Self Revive Mode", Font = Enum.Font.GothamBold, TextColor3 = Color3.fromRGB(255,255,255), TextSize = 11, BackgroundTransparency = 1, Size = UDim2.new(.55,0,1,0), Position = UDim2.new(.03,0,0,0), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 10}, frame)
    local btn = v119("TextButton", {Size = UDim2.new(0, 80, 0, 20), Position = UDim2.new(1, -86, .5, 0), AnchorPoint = Vector2.new(0, .5), BackgroundColor3 = color, Text = modes[idx], TextColor3 = Color3.fromRGB(255,255,255), Font = Enum.Font.GothamBold, TextSize = 10, BorderSizePixel = 0, AutoButtonColor = false, ZIndex = 10}, frame)
    v119("UICorner", {CornerRadius = UDim.new(1, 0)}, btn)
    local function update()
        btn.Text = modes[idx]
        v166.selfReviveMode = modes[idx]
    end
    btn.MouseButton1Click:Connect(function()
        idx = (idx % #modes) + 1
        update()
    end)
    btn.MouseEnter:Connect(function() v97:Create(btn, TweenInfo.new(.1), {BackgroundTransparency = .15}):Play() end)
    btn.MouseLeave:Connect(function() v97:Create(btn, TweenInfo.new(.1), {BackgroundTransparency = 0}):Play() end)
    update()
end

local selectedPlayer = nil
local playerDropdown = v459(v690, "Teleport To Player", {}, 1, function(p) selectedPlayer = p end, true, true)
if playerDropdown.GoButton then
    playerDropdown.GoButton.MouseButton1Click:Connect(function()
        if not selectedPlayer or not selectedPlayer.Parent then return end
        local char = v103.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local root = hum and hum.RootPart
        local targetChar = selectedPlayer.Character
        if not char or not hum or not root or not targetChar then return end
        local targetHum = targetChar:FindFirstChildOfClass("Humanoid")
        local targetRoot = targetHum and targetHum.RootPart
        local targetHead = targetChar:FindFirstChild("Head")
        local acc = targetChar:FindFirstChildOfClass("Accessory")
        local handle = acc and acc:FindFirstChild("Handle")
        local base = targetRoot or targetHead or handle
        if not base then return end
        pcall(function()
            local cf = CFrame.new(base.Position) * CFrame.new(0,0,3)
            root.CFrame = cf
            if char.PrimaryPart then char:SetPrimaryPartCFrame(cf) end
        end)
        v97:Create(playerDropdown.GoButton, TweenInfo.new(.07), {BackgroundColor3 = Color3.fromRGB(27,100,27)}):Play()
        task.delay(.5, function() v97:Create(playerDropdown.GoButton, TweenInfo.new(.3), {BackgroundColor3 = v111}):Play() end)
    end)
end
v96.PlayerAdded:Connect(function() if playerDropdown then playerDropdown:Refresh() end end)
v96.PlayerRemoving:Connect(function(plr) task.wait(.1); if playerDropdown then playerDropdown:Refresh() end; if selectedPlayer == plr then selectedPlayer = nil end end)

v454(v690, "Teleport to Exit", function() v298() end)
v454(v690, "Teleport to Lobby Knife", function() v294() end)

-- ============================================================
-- PAGE 3
-- ============================================================
local v725 = {Boxes = false, TracersName = false, Xray = false, XrayAlpha = .5, XrayIgnorePlayers = true, MainColor = v111}
local v726 = (type(Drawing) == "table" and type(Drawing.new) == "function")
local v727 = {}
local function v728(v729)
    if v727[v729] then return v727[v729] end
    if not v726 then v727[v729] = {noDrawing = true}; return v727[v729] end
    local v730 = {Box = Drawing.new("Square"), Tracer = Drawing.new("Line"), Name = Drawing.new("Text")}
    v730.Box.Thickness = 1; v730.Box.Filled = false; v730.Box.Visible = false
    v730.Tracer.Thickness = 1; v730.Tracer.Visible = false
    v730.Name.Size = 14; v730.Name.Center = true; v730.Name.Outline = true; v730.Name.Visible = false
    v727[v729] = v730; return v730
end
local function v731(v732)
    local v733 = v727[v732]; if not v733 then return end
    for _, obj in pairs(v733) do
        if obj and (typeof(obj) ~= "Instance" and obj.Remove) then pcall(function() obj:Remove() end)
        elseif typeof(obj) == "Instance" then pcall(function() obj:Destroy() end) end
    end
    v727[v732] = nil
end
v96.PlayerRemoving:Connect(function(plr) v731(plr) end)
local function v737(v738)
    for _, part in ipairs(workspace:GetDescendants()) do
        if part:IsA("BasePart") then
            local skip = false
            if v725.XrayIgnorePlayers then
                for _, plr in ipairs(v96:GetPlayers()) do
                    if plr.Character and part:IsDescendantOf(plr.Character) then skip = true; break end
                end
            end
            if not skip then
                if v738 then
                    if not part:GetAttribute("OriginalTrans") then part:SetAttribute("OriginalTrans", part.Transparency) end
                    part.Transparency = v725.XrayAlpha
                else
                    local orig = part:GetAttribute("OriginalTrans")
                    if orig ~= nil then part.Transparency = orig end
                end
            end
        end
    end
end
v100.RenderStepped:Connect(function()
    local cam = workspace.CurrentCamera; if not cam then return end
    local enabled = v725.Boxes or v725.TracersName
    for _, plr in ipairs(v96:GetPlayers()) do
        if plr ~= v103 then
            local data = v728(plr)
            local char = plr.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local valid = enabled and (char and (root and (hum and hum.Health > 0)))
            if valid and (v726 and not data.noDrawing) then
                local pos, onScreen = cam:WorldToViewportPoint(root.Position)
                if onScreen then
                    local top = (cam:WorldToViewportPoint(root.Position + Vector3.new(0,2.6,0))).Y
                    local bottom = (cam:WorldToViewportPoint(root.Position - Vector3.new(0,3,0))).Y
                    local height = bottom - top
                    local width = height * 1.5
                    data.Box.Visible = v725.Boxes
                    data.Box.Size = Vector2.new(width, height)
                    data.Box.Position = Vector2.new(pos.X - width/2, pos.Y - height/2)
                    data.Box.Color = v725.MainColor
                    data.Tracer.Visible = v725.TracersName
                    data.Tracer.From = Vector2.new(cam.ViewportSize.X/2, cam.ViewportSize.Y)
                    data.Tracer.To = Vector2.new(pos.X, pos.Y)
                    data.Tracer.Color = v725.MainColor
                    data.Name.Visible = v725.TracersName
                    data.Name.Position = Vector2.new(pos.X, (pos.Y - height/2) - 15)
                    data.Name.Text = plr.DisplayName or plr.Name
                    data.Name.Color = v725.MainColor
                else
                    if data.Box then data.Box.Visible = false end
                    if data.Tracer then data.Tracer.Visible = false end
                    if data.Name then data.Name.Visible = false end
                end
            else
                if data.Box then data.Box.Visible = false end
                if data.Tracer then data.Tracer.Visible = false end
                if data.Name then data.Name.Visible = false end
            end
        end
    end
end)

local v760 = v414[3]
v418(v760, "Killer Auto Kill", false, function(v)
    v178 = v
    if v179 then v179:Disconnect(); v179 = nil end
    if v then v179 = v100:Heartbeat:Connect(function() if v178 then v381() end end) end
end)
v418(v760, "Killer Auto Stab", false, function(v)
    v180 = v
    if v181 then v181:Disconnect(); v181 = nil end
    if v then v181 = v100:Heartbeat:Connect(function() if v180 then v388() end end) end
end)
v435(v760, "Kill Range", 10, 80, 10, function(v) v182 = v end)
v418(v760, "ESP Boxes", false, function(v) v725.Boxes = v end)
v418(v760, "ESP Tracers", false, function(v) v725.TracersName = v end)
v418(v760, "Xray", false, function(v) v725.Xray = v; v737(v) end)
v435(v760, "Xray Alpha %", 0, 100, 50, function(v) v725.XrayAlpha = v / 100; if v725.Xray then v737(true) end end)

-- ============================================================
-- PAGE 4 - INFO (BEBAS LU ISI)
-- ============================================================
local v768 = v414[4]
for _, child in ipairs(v768:GetChildren()) do
    if child:IsA("UIListLayout") or child:IsA("UIPadding") then child:Destroy() end
end

local infoScroll = v119("ScrollingFrame", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 4,
    ScrollBarImageColor3 = v111,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    ScrollingDirection = Enum.ScrollingDirection.Y,
    ZIndex = 9
}, v768)
local infoLayout = v119("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, infoScroll)
v119("UIPadding", { PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 6), PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6) }, infoScroll)
infoLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    infoScroll.CanvasSize = UDim2.new(0, 0, 0, infoLayout.AbsoluteContentSize.Y + 12)
end)

-- Portfolio Card
local portfolioCard = v119("Frame", { Size = UDim2.new(1, 0, 0, 80), BackgroundColor3 = v109, BackgroundTransparency = .15, BorderSizePixel = 0, ZIndex = 10 }, infoScroll)
v126(10, portfolioCard)
v119("UIStroke", { Color = v111, Thickness = 1.2, Transparency = .4 }, portfolioCard)
v119("TextLabel", { Size = UDim2.new(1, -20, 0, 14), Position = UDim2.new(0, 10, 0, 8), BackgroundTransparency = 1, Text = "WEB PORTFOLIO", Font = Enum.Font.GothamBold, TextColor3 = Color3.fromRGB(200, 180, 255), TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 11 }, portfolioCard)
v119("TextLabel", { Size = UDim2.new(1, -20, 0, 20), Position = UDim2.new(0, 10, 0, 22), BackgroundTransparency = 1, Text = "hanzlyf.my.id", Font = Enum.Font.GothamBlack, TextColor3 = Color3.fromRGB(255, 255, 255), TextSize = 16, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 11 }, portfolioCard)
local copyBtn = v119("TextButton", { Size = UDim2.new(1, -20, 0, 24), Position = UDim2.new(0, 10, 0, 48), BackgroundColor3 = v111, Text = "Copy Link", Font = Enum.Font.GothamBold, TextColor3 = Color3.fromRGB(255, 255, 255), TextSize = 10, BorderSizePixel = 0, AutoButtonColor = false, ZIndex = 11 }, portfolioCard)
v126(6, copyBtn)
copyBtn.MouseButton1Click:Connect(function()
    pcall(function() if setclipboard then setclipboard("https://hanzlyf.my.id") end end)
    copyBtn.Text = "Copied!"
    copyBtn.BackgroundColor3 = Color3.fromRGB(60, 180, 100)
    task.delay(1.6, function()
        copyBtn.Text = "Copy Link"
        v97:Create(copyBtn, TweenInfo.new(.3), { BackgroundColor3 = v111 }):Play()
    end)
end)

-- KETERANGAN LU / DESKRIPSI KHUSUS
local function addInfoRow(title, desc)
    local row = v119("Frame", { Size = UDim2.new(1, 0, 0, 48), BackgroundColor3 = v109, BackgroundTransparency = .1, BorderSizePixel = 0, ZIndex = 10 }, infoScroll)
    v126(6, row)
    v119("UIStroke", { Color = v112, Thickness = 1, Transparency = .5 }, row)
    
    v119("TextLabel", { Size = UDim2.new(1, -10, 0, 16), Position = UDim2.new(0, 6, 0, 4), BackgroundTransparency = 1, Text = title, Font = Enum.Font.GothamBold, TextColor3 = v111, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 11 }, row)
    v119("TextLabel", { Size = UDim2.new(1, -10, 0, 24), Position = UDim2.new(0, 6, 0, 20), BackgroundTransparency = 1, Text = desc, Font = Enum.Font.Gotham, TextColor3 = Color3.fromRGB(200, 200, 200), TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true, ZIndex = 11 }, row)
end

addInfoRow("TENTANG HANZ", "hanz bergerak di ranah digital yang nggak semua orang mau sentuh. Fokusnya jelas: uji beban lalu lintas (DDoS), defacement web, eksploitasi server lewat PHP shell, dan operasi otomasi bot.")
addInfoRow("PRINSIP", "Orang baik sama kita, kita baik balik. Kalau ada yang main kasar duluan, balasannya juga disiapin rapi. Nggak banyak omong, hasil yang bicara.")
addInfoRow("ALIAS", "hanzlyf · hanzOFC · hanz3XP · hanzXploit · hanzfta · hanzTcrime · hanzXro")
addInfoRow("KONTAK", "Discord: hanzlyf#0001 / Telegram: @hanzlyf (Contoh, ganti sesuai kontak lu)")

-- ============================================================
-- MINIMIZE BUBBLE
-- ============================================================
local bubbleSize = 36
local bubble = v119("TextButton", {
    Name = "Bubble",
    Size = UDim2.new(0, bubbleSize, 0, bubbleSize),
    Position = UDim2.new(0, 12, 0, 300),
    BackgroundColor3 = v111,
    Text = "H",
    Font = Enum.Font.GothamBlack,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 18,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Visible = false,
    ZIndex = 20
}, v399)
v126(bubbleSize/2, bubble)
v119("UIStroke", { Color = Color3.fromRGB(200, 170, 255), Thickness = 1.5, Transparency = .3 }, bubble)

local lastPos = v408.Position
local minimized = false

local function minimize()
    if minimized then return end
    minimized = true
    lastPos = v408.Position
    v97:Create(v408, TweenInfo.new(.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Position = UDim2.new(lastPos.X.Scale, lastPos.X.Offset, 0, -600)
    }):Play()
    task.delay(.22, function()
        v408.Visible = false
        bubble.Visible = true
    end)
end

local function restore()
    if not minimized then return end
    minimized = false
    bubble.Visible = false
    v408.Visible = true
    v408.Position = UDim2.new(lastPos.X.Scale, lastPos.X.Offset, 0, -600)
    v97:Create(v408, TweenInfo.new(.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Position = lastPos
    }):Play()
end

v413.MouseButton1Click:Connect(minimize)
bubble.MouseButton1Click:Connect(restore)

-- Bubble drag
do
    local dragging, startX, startY, startPos = false, 0, 0, UDim2.new()
    bubble.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            startX, startY = i.Position.X, i.Position.Y
            startPos = bubble.Position
        end
    end)
    v99.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            bubble.Position = UDim2.new(0, startPos.X.Offset + (i.Position.X - startX), 0, startPos.Y.Offset + (i.Position.Y - startY))
        end
    end)
    v99.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

-- Draggable root via header
do
    local dragging, startX, startY, startPos = false, 0, 0, UDim2.new()
    v411.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            startX, startY = i.Position.X, i.Position.Y
            startPos = v408.Position
        end
    end)
    v99.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            v408.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + (i.Position.X - startX), startPos.Y.Scale, startPos.Y.Offset + (i.Position.Y - startY))
            lastPos = v408.Position
        end
    end)
    v99.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

-- Hotkey for show/hide
v99.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        if minimized then restore() else minimize() end
    elseif input.KeyCode == Enum.KeyCode.Q or input.KeyCode == Enum.KeyCode.Left then
        if currentTab > 1 then switchTab(currentTab - 1) end
    elseif input.KeyCode == Enum.KeyCode.E or input.KeyCode == Enum.KeyCode.Right then
        if currentTab < #tabNames then switchTab(currentTab + 1) end
    end
end)

-- Initial slide-in
v408.Position = UDim2.new(.5, -v400/2, 0, -600)
v97:Create(v408, TweenInfo.new(.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Position = UDim2.new(.5, -v400/2, .5, -v405/2)
}):Play()

-- Portfolio chat notification
local function createPortfolioChat()
    local chatHold = v119("Frame",{
        Name = "PortfolioChat",
        Size = UDim2.new(0, 260, 0, 0),
        Position = UDim2.new(0, 10, 1, -10),
        AnchorPoint = Vector2.new(0, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 95,
        ClipsDescendants = true
    }, v399)
    
    local chatInner = v119("Frame",{
        Name = "Inner",
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundColor3 = Color3.fromRGB(28, 25, 42),
        BackgroundTransparency = .04,
        BorderSizePixel = 0,
        ZIndex = 96
    }, chatHold)
    v126(10, chatInner)
    v119("UIStroke", { Color = v111, Thickness = 1.4, Transparency = .35 }, chatInner)
    
    local av = v119("Frame", {
        Size = UDim2.new(0, 36, 0, 36),
        Position = UDim2.new(0, 10, 0, 12),
        BackgroundColor3 = v111,
        BorderSizePixel = 0,
        ZIndex = 97
    }, chatInner)
    v126(18, av)
    v119("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(110, 65, 200)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(70, 35, 140))
        }),
        Rotation = 90
    }, av)
    v119("TextLabel", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "H", Font = Enum.Font.GothamBlack, TextColor3 = Color3.fromRGB(255, 255, 255), TextSize = 18, ZIndex = 98 }, av)
    
    v119("TextLabel", {
        Size = UDim2.new(1, -60, 0, 14),
        Position = UDim2.new(0, 54, 0, 10),
        BackgroundTransparency = 1,
        Text = "HANZ HUB",
        Font = Enum.Font.GothamBold,
        TextColor3 = Color3.fromRGB(200, 175, 255),
        TextSize = 9,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 98
    }, chatInner)
    
    v119("TextLabel", {
        Size = UDim2.new(1, -60, 0, 16),
        Position = UDim2.new(0, 54, 0, 24),
        BackgroundTransparency = 1,
        Text = "Mampir ke web portfolio gw ya!",
        Font = Enum.Font.Gotham,
        TextColor3 = Color3.fromRGB(238, 235, 250),
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 98
    }, chatInner)
    
    local linkBtn = v119("TextButton", {
        Size = UDim2.new(1, -60, 0, 16),
        Position = UDim2.new(0, 54, 0, 42),
        BackgroundTransparency = 1,
        Text = "hanzlyf.my.id",
        Font = Enum.Font.GothamBold,
        TextColor3 = Color3.fromRGB(170, 120, 255),
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        AutoButtonColor = false,
        ZIndex = 98
    }, chatInner)
    
    local dismissed = false
    local function dismiss()
        if dismissed then return end
        dismissed = true
        v97:Create(chatHold, TweenInfo.new(.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Size = UDim2.new(0, 260, 0, 0),
            Position = UDim2.new(0, 10, 1, 10)
        }):Play()
        task.delay(.4, function() chatHold:Destroy() end)
    end
    
    linkBtn.MouseButton1Click:Connect(function()
        pcall(function() if setclipboard then setclipboard("https://hanzlyf.my.id") end end)
        linkBtn.Text = "Link berhasil dicopy!"
        linkBtn.TextColor3 = Color3.fromRGB(120, 230, 150)
        task.delay(2.2, function()
            if not dismissed then
                linkBtn.Text = "hanzlyf.my.id"
                linkBtn.TextColor3 = Color3.fromRGB(170, 120, 255)
            end
        end)
    end)
    
    local closeBtn = v119("TextButton", {
        Size = UDim2.new(0, 18, 0, 18),
        Position = UDim2.new(1, -22, 0, 6),
        BackgroundTransparency = 1,
        Text = "x",
        Font = Enum.Font.GothamBold,
        TextColor3 = Color3.fromRGB(180, 170, 210),
        TextSize = 12,
        AutoButtonColor = false,
        ZIndex = 99
    }, chatInner)
    closeBtn.MouseButton1Click:Connect(dismiss)
    
    task.wait(1.4)
    if dismissed then return end
    v97:Create(chatHold, TweenInfo.new(.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 260, 0, 64),
        Position = UDim2.new(0, 10, 1, -10)
    }):Play()
    
    task.delay(22, dismiss)
end
createPortfolioChat()

-- Main loop (FIX ESP BIAR GAK ILANG)
local v855 = 0
v100.Heartbeat:Connect(function()
    if v166.speedEnabled then
        local hum = v142()
        if hum then hum.WalkSpeed = v166.Speed end
    end
    if tick() - v855 >= .5 then
        v855 = tick()
        if v166.ESP then v229() end
        if v166.ESPExits then v264() end
        if v166.ESPTraps then v244() end
        if v166.ESPLoot then v274() end
    end
end)

-- Character respawn
v103.CharacterAdded:Connect(function(char)
    task.wait(.5)
    v163 = nil
    v159 = 0
    v160 = false
    v183 = false
    v196(char, v155)
    v200(char, v156)
    if v166.Noclip then v223() end
    if v166.InfinityJump then v204(true) end
    if v158 then v208(true) end
    if v166.ESP then v229() end
    v147("double_jump", v166.DoubleJump)
end)

print("[HANZ HUB] Loaded successfully.")