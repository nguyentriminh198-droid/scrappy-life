local P,R,U=game:GetService("Players"),game:GetService("RunService"),game:GetService("UserInputService")
local V=pcall(function()return game:GetService("VirtualInputManager")end)and game:GetService("VirtualInputManager")
local L=P.LocalPlayer or P.PlayerAdded:Wait()
local GP=L:FindFirstChildOfClass("PlayerGui")or L:WaitForChild("PlayerGui",15)
if not GP then return end
pcall(function()if GP:FindFirstChild("SLFull")then GP.SLFull:Destroy()end end)

local S={hb=0,mh=0,mOg={},sz=15,hs={},og={},jp=0,nc=0,cl={},atk=0,blk=0,cw=0,tl=0,tn="",rid=0,blkCd=0,kat=0,mq=0,qt=1}
local function u(c,p,a)local ok,o=pcall(Instance.new,c)if not ok or not o then return end for k,v in pairs(p)do pcall(function()o[k]=v end)end if a then pcall(function()o.Parent=a end)end return o end
local g=u("ScreenGui",{Name="SLFull",Enabled=true,ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=99999},GP)
if not g then return end

local function bt(p,s,ps,bg,tx,lo)return u("TextButton",{Size=s,Position=ps or UDim2.new(),BackgroundColor3=bg,Text=tx,TextColor3=Color3.new(1,1,1),TextSize=11,Font=Enum.Font.SourceSansBold,LayoutOrder=lo or 0,AutoButtonColor=true,Active=true},p)end

local mb=bt(g,UDim2.new(0,46,0,46),UDim2.new(0,14,0,120),Color3.fromRGB(0,130,255),"MENU")
local mf=u("Frame",{Size=UDim2.new(0,246,0,256),Position=UDim2.new(.5,-123,.5,-128),BackgroundColor3=Color3.fromRGB(22,24,30),Visible=true,Active=true},g)
local tb=u("TextLabel",{Size=UDim2.new(1,-36,0,22),BackgroundColor3=Color3.fromRGB(35,38,48),Text=" SCRAPPY",TextColor3=Color3.new(1,1,1),TextSize=12,Font=Enum.Font.SourceSansBold,TextXAlignment=Enum.TextXAlignment.Left,Active=true},mf)
local hd=bt(mf,UDim2.new(0,36,0,22),UDim2.new(1,-36,0,0),Color3.fromRGB(190,55,55),"ẨN")

local function swMenu(v)if mf then mf.Visible=v==nil and(not mf.Visible)or v end end
if mb then mb.MouseButton1Click:Connect(function()swMenu()end)mb.Activated:Connect(function()swMenu()end)end
if hd then hd.MouseButton1Click:Connect(function()swMenu(false)end)hd.Activated:Connect(function()swMenu(false)end)end

local d,sp,sf
if tb then
	tb.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then d,sp,sf=1,i.Position,mf.Position end end)
end
U.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then d=nil end end)
U.InputChanged:Connect(function(i)if d==1 and mf and(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then local x=i.Position-sp mf.Position=UDim2.new(sf.X.Scale,sf.X.Offset+x.X,sf.Y.Scale,sf.Y.Offset+x.Y)end end)

local tabs,pgs={},{}
for i,nm in ipairs({"Hitbox","Auto","Tele"})do
	tabs[i]=bt(mf,UDim2.new(.333,-2,0,20),UDim2.new((i-1)*.333,2-i,0,24),i==1 and Color3.fromRGB(0,130,255)or Color3.fromRGB(45,49,62),nm)
	pgs[i]=u(i==2 and"ScrollingFrame"or"Frame",{Size=UDim2.new(1,-8,1,-48),Position=UDim2.new(0,4,0,46),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,CanvasSize=UDim2.new(),Visible=i==1},mf)
end
local p1,p2,p3=pgs[1],pgs[2],pgs[3]

local hbB=bt(p1,UDim2.new(.49,0,0,22),nil,Color3.fromRGB(190,55,55),"Hitbox: TẮT")
local mhB=bt(p1,UDim2.new(.49,0,0,22),UDim2.new(.51,0,0,0),Color3.fromRGB(190,55,55),"Mobs: TẮT")
local sL=u("TextLabel",{Size=UDim2.new(1,0,0,14),Position=UDim2.new(0,0,0,23),BackgroundTransparency=1,Text="1-40: 15",TextColor3=Color3.new(1,1,1),TextSize=11,Font=Enum.Font.SourceSansBold,TextXAlignment=Enum.TextXAlignment.Left},p1)
local sBg=bt(p1,UDim2.new(1,0,0,12),UDim2.new(0,0,0,37),Color3.fromRGB(48,52,66),"")
local sFl=u("Frame",{Size=UDim2.new(14/39,0,1,0),BackgroundColor3=Color3.fromRGB(0,145,255)},sBg)
local sl=0 local function setS(x)if not sBg or not sFl or not sL then return end local v=math.clamp((x-sBg.AbsolutePosition.X)/math.max(sBg.AbsoluteSize.X,1),0,1)S.sz=math.floor(1+v*39+.5)sFl.Size=UDim2.new((S.sz-1)/39,0,1,0)sL.Text="1-40: "..S.sz end
if sBg then sBg.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then sl=1 setS(i.Position.X)end end)end
U.InputChanged:Connect(function(i)if sl==1 and(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then setS(i.Position.X)end end)
U.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then sl=0 end end)

local function mkS(par,pos,sz)local s=u("ScrollingFrame",{Size=sz,Position=pos,BackgroundColor3=Color3.fromRGB(16,18,23),BorderSizePixel=0,ScrollBarThickness=3,CanvasSize=UDim2.new()},par)return s,s and u("UIListLayout",{Padding=UDim.new(0,2),SortOrder=Enum.SortOrder.LayoutOrder},s)end
local hbS,hbL=mkS(p1,UDim2.new(0,0,0,51),UDim2.new(1,0,1,-51))
local p2L=p2 and u("UIListLayout",{Padding=UDim.new(0,2),SortOrder=Enum.SortOrder.LayoutOrder},p2)
local function syn2()task.wait()if p2 and p2L then p2.CanvasSize=UDim2.new(0,0,0,p2L.AbsoluteContentSize.Y+6)end end

local B={}
for _,it in ipairs({{"jp","Nhảy vô hạn",1},{"nc","Noclip",2},{"atk","Đánh 5L",3},{"blk","Giữ F",4},{"kat","Katana",5},{"cw","Rửa Xe",6},{"mq","Auto NV",7}})do
	B[it[1]]=bt(p2,UDim2.new(1,-4,0,22),nil,Color3.fromRGB(190,55,55),it[2]..": TẮT",it[3])
end
local qRow=p2 and u("Frame",{Size=UDim2.new(1,-4,0,20),BackgroundTransparency=1,LayoutOrder=8},p2)
local q1B=qRow and bt(qRow,UDim2.new(.49,0,1,0),nil,Color3.fromRGB(0,130,255),"Thằn Lằn")
local q2B=qRow and bt(qRow,UDim2.new(.49,0,1,0),UDim2.new(.51,0,0,0),Color3.fromRGB(45,49,62),"Gián")
local tlB=bt(p3,UDim2.new(1,0,0,22),nil,Color3.fromRGB(190,55,55),"Tele: TẮT")
local tlS,tlL=mkS(p3,UDim2.new(0,0,0,24),UDim2.new(1,0,1,-24))

local KN={"npc","shop","quest","job","guard","police","dummy","dialog","wash"}
local KQ={"quest","nhiệm vụ","mission","task","npc"}
local KM1,KM2={"lizard","thằn lằn"},{"roach","cockroach","gián"}
local KM={"rat","chuột","lizard","thằn lằn","roach","cockroach","gián","mob","monster","enemy","zombie","spider"}
local function has(s,t)for _,w in ipairs(t)do if s:find(w)then return true end end return false end
local function hrp(c)return c and c:FindFirstChild("HumanoidRootPart")end
local function hum(c)return c and c:FindFirstChildOfClass("Humanoid")end
local function gui(fn)for _,o in ipairs({L,L.Character,L:FindFirstChildOfClass("PlayerGui")})do if o then for _,v in ipairs(o:GetDescendants())do local ok,r=pcall(fn,v,(v.Name.." "..v:GetFullName().." "..(v:IsA("TextLabel")and v.Text or"")):lower())if ok and r then return r end end end end end
local function applyP(p,o)local h=hrp(p.Character)if h and o then pcall(function()h.Size,h.Transparency,h.BrickColor,h.Material=o[1],o[2],o[3],o[4]end)end end
local function rstM()for h,o in pairs(S.mOg)do if h and h.Parent then pcall(function()h.Size,h.Transparency,h.BrickColor,h.Material,h.CanCollide=o[1],o[2],o[3],o[4],o[5]end)end S.mOg[h]=nil end end
local function rst()pcall(function()local c=L.Character local h=hum(c)if h and h.Health>0 then h:ChangeState(Enum.HumanoidStateType.Dead)h.Health=0 L.CharacterAdded:Wait()c:WaitForChild("HumanoidRootPart",10)task.wait(.2)end end)end
local function setC(on)if not L.Character then return end for _,v in ipairs(L.Character:GetDescendants())do if v:IsA("BasePart")then if on==1 and v.CanCollide then S.cl[v]=1 v.CanCollide=false elseif on==0 and S.cl[v]then v.CanCollide=true S.cl[v]=nil end end end end
local function key(k,dn)pcall(function()if V then V:SendKeyEvent(dn,k,false,game)end end)end
local function clk()pcall(function()if type(mouse1click)=="function"then mouse1click()end if V then V:SendMouseButtonEvent(0,0,0,true,game,0)V:SendMouseButtonEvent(0,0,0,false,game,0)end local t=L.Character and L.Character:FindFirstChildOfClass("Tool")if t then t:Activate()end end)end
local function eqKat()if S.kat~=1 then return end pcall(function()local h=hum(L.Character)local bp=L:FindFirstChildOfClass("Backpack")if h and h.Health>0 and bp then for _,t in ipairs(bp:GetChildren())do if t:IsA("Tool")and t.Name:lower():find("katana")then h:EquipTool(t)break end end end gui(function(v,s)if(v:IsA("GuiButton")or v:IsA("TextButton")or v:IsA("ImageButton"))and v.Visible and s:find("katana")and type(firesignal)=="function"then firesignal(v.Activated)firesignal(v.MouseButton1Click)end end)end)end
local function flr(pos,ig)local ok,res=pcall(function()local rp=RaycastParams.new()rp.FilterType=Enum.RaycastFilterType.Exclude rp.FilterDescendantsInstances=ig or{L.Character}local h=workspace:Raycast(pos+Vector3.new(0,2.5,0),Vector3.new(0,-14,0),rp)return h and(h.Position+Vector3.new(0,3.1,0))or(pos+Vector3.new(0,2.2,0))end)return ok and res or(pos+Vector3.new(0,2.2,0))end
local function tp(cf)pcall(function()local r,h=hrp(L.Character),hum(L.Character)if r and h and h.Health>0 then if h.Sit then h.Sit=false end r.AssemblyLinearVelocity,r.AssemblyAngularVelocity=Vector3.zero,Vector3.zero r.CFrame=cf end end)end
local function near(pred)local r=hrp(L.Character)local bp,bo,bd=nil,nil,1e9 for _,v in ipairs(workspace:GetDescendants())do local t=((v:IsA("ProximityPrompt")and(v.ActionText.." "..v.ObjectText)or v.Name).." "..v:GetFullName()):lower()if pred(t,v)then local o=v:IsA("ProximityPrompt")and v.Parent or v local p=o:IsA("BasePart")and o.Position or(o:IsA("Model")and o:GetPivot().Position)if p then local d=r and(r.Position-p).Magnitude or 0 if d<bd then bd,bo,bp=d,o,v:IsA("ProximityPrompt")and v or v:FindFirstChildWhichIsA("ProximityPrompt",true)end end end end return bp,bo,bo and(bo:IsA("BasePart")and bo.Position or(bo:IsA("Model")and bo:GetPivot().Position))end
local function isMob(m,k)if not m or not m:IsA("Model")or m==L.Character then return false end for _,p in ipairs(P:GetPlayers())do if p.Character==m then return false end end local h,r=hum(m),m:FindFirstChild("HumanoidRootPart")or m.PrimaryPart if not(h and r and h.Health>0)then return false end local n=(m.Name.." "..m:GetFullName()):lower()if has(n,KN)or m:FindFirstChildWhichIsA("Dialog",true)or m:FindFirstChildWhichIsA("ProximityPrompt",true)then return false end return has(n,k==1 and KM1 or k==2 and KM2 or KM)end
local function bestMob(k)local r=hrp(L.Character)local mr,bd=nil,1e9 for _,m in ipairs(workspace:GetDescendants())do if m:IsA("Model")and isMob(m,k)then local x=m:FindFirstChild("HumanoidRootPart")or m.PrimaryPart if x then local d=r and(r.Position-x.Position).Magnitude or 0 if d<bd then bd,mr=d,x end end end end return mr end

local function doT()if S.tl~=1 or S.tn==""then return end local tp0=P:FindFirstChild(S.tn)local tr,th=hrp(tp0 and tp0.Character),hum(tp0 and tp0.Character)local mr,mh=hrp(L.Character),hum(L.Character)if tr and th and th.Health>0 and mr and mh and mh.Health>0 then if mh.Sit then mh.Sit=false end mr.AssemblyLinearVelocity,mr.AssemblyAngularVelocity=Vector3.zero,Vector3.zero mr.CFrame=tr.CFrame*CFrame.new(0,0,2.5)end end
local function stopT()S.rid+=1 end
local function startT()S.rid+=1 local id=S.rid task.spawn(function()pcall(function()if S.tl~=1 or S.tn==""then stopT()return end rst()if id~=S.rid or S.tl~=1 or S.tn==""then return end local dead=false while g and g.Parent and id==S.rid and S.tl==1 and S.tn~=""do local tpp=P:FindFirstChild(S.tn)local tc=tpp and tpp.Parent and tpp.Character local th,tr=hum(tc),hrp(tc)if not tr or not th or th.Health<=0 then dead=true task.wait(.12)else if dead then dead=false rst()if id~=S.rid or S.tl~=1 or S.tn==""then break end end doT()task.wait(.12)end end end)end)end

local function cwStep(na,st)
	local low=gui(function(v,s)if has(s,{"hunger","đói","happy","hạnh phúc","vui"})then local n=tonumber(tostring(v:GetAttribute("Value")or(v:IsA("ValueBase")and v.Value)or(v:IsA("TextLabel")and v.Text)or""):match("([%d%.]+)"))return n and n<=0 end end)
	local act=gui(function(v,s)return has(s,{"washing","scrub","cleaning","đang rửa","progress"})and((v:IsA("BoolValue")and v.Value)or((v:IsA("NumberValue")or v:IsA("IntValue"))and tonumber(v.Value)and tonumber(v.Value)>0))end)
	if low then rst()return os.clock(),0 end
	local pr,ob,ps=near(function(t)return not has(t,{"toilet","wc"})and has(t,{"carwash","rửa xe","wash","car"})end)
	local r=hrp(L.Character)
	if r and ps then
		if act then return os.clock(),0 end
		st+=1 local m=ob:IsA("Model")and ob or ob:FindFirstAncestorOfClass("Model")
		local lk,sd=ps,flr(ps+Vector3.new(0,0,4.5),{L.Character,m})
		if m then for _,v in ipairs(m:GetDescendants())do if v:IsA("BasePart")and has(v.Name:lower(),{"front","hood","bumper"})then lk,sd=v.Position,flr(v.Position+v.CFrame.LookVector*3.5,{L.Character,m})break end end end
		if(r.Position-sd).Magnitude>4.5 or st%2==1 then tp(CFrame.lookAt(sd,Vector3.new(lk.X,sd.Y,lk.Z)))end
		if pr and type(fireproximityprompt)=="function"then pcall(fireproximityprompt,pr)end
		key(Enum.KeyCode.E,true)task.wait(.03)key(Enum.KeyCode.E,false)
		if os.clock()-na>=5 then rst()return os.clock(),0 end
		return na,st
	end
	return os.clock(),st
end

task.spawn(function()while g and g.Parent do pcall(function()
	if S.kat==1 then eqKat()end
	if S.atk==1 then for _=1,5 do clk()end end
	if S.blk==1 then local h=hum(L.Character)local brk=not h or h.Health<=0 or gui(function(v,s)return has(s,{"shield","block","guard"})and((v:IsA("BoolValue")and not v.Value)or((v:IsA("NumberValue")or v:IsA("IntValue"))and tonumber(v.Value)and tonumber(v.Value)<=0))end)if brk then key(Enum.KeyCode.F,false)S.blkCd=os.clock()+1.2 elseif os.clock()>=S.blkCd then key(Enum.KeyCode.F,true)end end
	if S.mq==1 then local q=gui(function(v,s)return v:IsA("TextLabel")and v.Visible and v.Text~=""and has(s,{"lizard","thằn lằn","roach","cockroach","gián","quest","nhiệm vụ"})and v.Text:find("%d+%s*/%s*%d+")end)if not q then local pr,_,ps=near(function(t,v)return v:IsA("ProximityPrompt")and has(t,KQ)and not has(t,{"wash","rửa xe"})end)if ps then tp(CFrame.new(flr(ps+Vector3.new(0,0,3),{L.Character})))if pr and type(fireproximityprompt)=="function"then pcall(fireproximityprompt,pr)end key(Enum.KeyCode.E,true)task.wait(.03)key(Enum.KeyCode.E,false)end else local mr=bestMob(S.qt)if mr then tp(CFrame.lookAt(mr.Position+Vector3.new(0,5.5,0),mr.Position))clk()end end end
end)task.wait(.12)end end)

L.CharacterAdded:Connect(function(c)task.spawn(function()pcall(function()c:WaitForChild("HumanoidRootPart",10)task.wait(.15)if S.kat==1 then eqKat()end if S.tl==1 and S.tn~=""then doT()end if S.blk==1 then S.blkCd=0 key(Enum.KeyCode.F,true)end end)end)end)

local function mkB(par,on,col,txt,fn)local b=bt(par,UDim2.new(1,-4,0,20),nil,on and col or Color3.fromRGB(36,39,48),txt)if b then b.TextXAlignment=Enum.TextXAlignment.Left b.MouseButton1Click:Connect(fn)end end
local function ref()
	for _,s in ipairs({hbS,tlS})do if s then for _,x in ipairs(s:GetChildren())do if x:IsA("TextButton")then x:Destroy()end end end end
	for _,p in ipairs(P:GetPlayers())do
		if p~=L then
			local t=p.DisplayName.." (@"..p.Name..")"
			mkB(hbS,S.hs[p.Name],Color3.fromRGB(0,155,95),(S.hs[p.Name]and"[BẬT] "or"[TẮT] ")..t,function()S.hs[p.Name]=not S.hs[p.Name]or nil if not S.hs[p.Name]then applyP(p,S.og[p.Name])end ref()end)
			mkB(tlS,S.tn==p.Name,Color3.fromRGB(145,75,220),(S.tn==p.Name and"[TELE] "or"[    ] ")..t,function()S.tn=(S.tn==p.Name)and""or p.Name if S.tl==1 then startT()else stopT()end ref()end)
		end
	end
	for _,x in ipairs({{hbS,hbL},{tlS,tlL}})do if x[1]and x[2]then x[1].CanvasSize=UDim2.new(0,0,0,x[2].AbsoluteContentSize.Y+6)end end
	syn2()
end
P.PlayerAdded:Connect(function(p)if p~=L then S.hs[p.Name]=true end task.wait(.2)ref()end)
P.PlayerRemoving:Connect(function(p)S.hs[p.Name],S.og[p.Name]=nil,nil if S.tn==p.Name then S.tn=""stopT()end ref()end)
ref()

for i,btn in ipairs(tabs)do if btn then btn.MouseButton1Click:Connect(function()for j,pg in ipairs(pgs)do if pg then pg.Visible=j==i end if tabs[j]then tabs[j].BackgroundColor3=j==i and Color3.fromRGB(0,130,255)or Color3.fromRGB(45,49,62)end end if i==2 then syn2()end end)end end
local function tog(btn,key,lbl,cb)S[key]=S[key]==1 and 0 or 1 if btn then btn.Text=lbl..(S[key]==1 and": BẬT"or": TẮT")btn.BackgroundColor3=S[key]==1 and Color3.fromRGB(45,180,90)or Color3.fromRGB(190,55,55)end if tb then tb.Text=" "..lbl..": "..(S[key]==1 and"BẬT"or"TẮT")end if cb then cb(S[key])end end
local function setQ(n)S.qt=n if q1B then q1B.BackgroundColor3=n==1 and Color3.fromRGB(0,130,255)or Color3.fromRGB(45,49,62)end if q2B then q2B.BackgroundColor3=n==2 and Color3.fromRGB(0,130,255)or Color3.fromRGB(45,49,62)end end
if q1B then q1B.MouseButton1Click:Connect(function()setQ(1)end)end
if q2B then q2B.MouseButton1Click:Connect(function()setQ(2)end)end

for _,m in ipairs({{B.mq,"mq","Auto NV"},{B.jp,"jp","Nhảy vô hạn"},{B.nc,"nc","Noclip",setC},{B.atk,"atk","Đánh 5L"},{B.blk,"blk","Giữ F",function(v)S.blkCd=0 if v==0 then key(Enum.KeyCode.F,false)end end},{B.kat,"kat","Katana",function(v)if v==1 then eqKat()end end},{tlB,"tl","Tele",function(v)if v==1 then startT()else stopT()end end}})do if m[1]then m[1].MouseButton1Click:Connect(function()tog(m[1],m[2],m[3],m[4])end)end end
if B.cw then B.cw.MouseButton1Click:Connect(function()tog(B.cw,"cw","Rửa Xe",function(v)if v==1 then task.spawn(function()rst()local na,st=os.clock(),0 while g and g.Parent and S.cw==1 do na,st=cwStep(na,st)task.wait(.32)end end)end end)end)end
if hbB then hbB.MouseButton1Click:Connect(function()tog(hbB,"hb","Hitbox",function(v)if v==1 then local h=false for _ in pairs(S.hs)do h=true break end if not h then for _,p in ipairs(P:GetPlayers())do if p~=L then S.hs[p.Name]=true end end ref()end else for _,p in ipairs(P:GetPlayers())do if p~=L then applyP(p,S.og[p.Name])end end end end)end)end
if mhB then mhB.MouseButton1Click:Connect(function()tog(mhB,"mh","Mobs",function(v)if v==0 then rstM()end end)end)end

U.JumpRequest:Connect(function()if S.jp==1 then local h=hum(L.Character)if h and h.Health>0 then pcall(function()h:ChangeState(Enum.HumanoidStateType.Jumping)end)end end end)
R.Stepped:Connect(function()if S.nc==1 then pcall(setC,1)end end)
local function sHit(part,sz,col,nc)if not part or not part:IsA("BasePart")then return end pcall(function()if part.Size~=sz then part.Size=sz end part.Transparency,part.BrickColor,part.Material=.65,BrickColor.new(col),Enum.Material.Neon if nc~=nil then part.CanCollide=nc end end)end
R.RenderStepped:Connect(function()pcall(function()
	local s=math.min(S.sz,25)local sz=Vector3.new(s,s,s)
	for _,p in ipairs(P:GetPlayers())do if p~=L and p.Character then local h,hm=hrp(p.Character),hum(p.Character)if h and hm and hm.Health>0 then if S.hb==1 and S.hs[p.Name]then if not S.og[p.Name]then S.og[p.Name]={h.Size,h.Transparency,h.BrickColor,h.Material}end sHit(h,sz,"Bright blue")elseif S.og[p.Name]and h.Size~=S.og[p.Name][1]then applyP(p,S.og[p.Name])end end end end
	if S.mh==1 then for _,m in ipairs(workspace:GetDescendants())do if m:IsA("Model")and isMob(m)then local h=m:FindFirstChild("HumanoidRootPart")or m.PrimaryPart if h then if not S.mOg[h]then S.mOg[h]={h.Size,h.Transparency,h.BrickColor,h.Material,h.CanCollide}end sHit(h,sz,"Bright red",false)end end end elseif next(S.mOg)then rstM()end
end)end)
