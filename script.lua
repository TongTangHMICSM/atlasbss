--[[
Copyright (C) 2026 Chris12089
SPDX-License-Identifier: AGPL-3.0-only
Licensed strictly under GNU AGPL version 3 (no later version).
Provided without warranty; see LICENSE.
]]
local a={cache={}}do do local function b()

const function c(d)
	const e = game:GetService(d)
	return if cloneref then cloneref(e) else e
end

const d = (c"Players")
const e = (c"RunService")

const function f(g, h)
const i = h or 2
	const j = os.clock() + i

while g() do

if os.clock() >= j then return false end
		e.Heartbeat:Wait()
	end

return true
end

return {
	WaitWhile = f,
	Players = d,
	RunService = e,

LocalPlayer = (d.LocalPlayer ) ,
	ReplicatedStorage = (c"ReplicatedStorage"),
	ReplicatedFirst = (c"ReplicatedFirst"),

CoreGui = (c"CoreGui"),
	TweenService = (c"TweenService"),
	TextService = (c"TextService"),

StarterGui = (c"StarterGui"),
	GuiService = (c"GuiService"),

VirtualUser = (c"VirtualUser"),
	UserInputService = (c"UserInputService"),
	HttpService = (c"HttpService"),
	TeleportService = (c"TeleportService"),
	Lighting = (c"Lighting"),
}
end a.a=function()local c=a.cache.a if not c then c={c=b()}a.cache.a=c end return c.c end end do local function b()

return true end a.b=function()local c=a.cache.b if not c then c={c=b()}a.cache.b=c end return c.c end end do local function b()

const c = 2
const d= {
	"return function(__renv, __func, ...)",
	"\tsetfenv(0, __renv)",
	`\tlocal function l{c}(...) return __func(...) end`,
}
for e = c - 1, 1, -1 do
	d[#d + 1] = `\tlocal function l{e}(...) return l{e + 1}(...) end`
end
d[#d + 1] = "\treturn l1(...)"
d[#d + 1] = "end"

const e = table.concat(d, "\n")
local f = setmetatable({}, { __mode = "k" })

local function g(h, i)
	local j = h:GetFullName()
	local k, l= pcall(getsenv, h)

if not k or type(l) ~= "table" then
		l = setmetatable({ script = h }, { __index = i, __newindex = i })
	end

local m, n = loadstring(e, `={j}`)
	if not m then
		error(`synthetic sentinel build failed: {n}`, 2)
	end

setfenv(m, l)
	return (m )()
end

return function(h, i, ...)local _=
type(h) == "function", `invalid argument #1 to 'secure_call' (function expected, got {typeof(h)})`local _=

debug.info(h, "s") ~= "[C]"local _=

typeof(i) == "Instance" and i:IsA"LuaSourceContainer",
`invalid argument #2 to 'secure_call' (LuaSourceContainer expected, got {typeof(i)})`

local j= getthreadidentity()
	local k= getrenv()
	local l = f[i]

if not l then
		l = g(i, k)
		f[i] = l
	end

local m = l
	local n= debug.getupvalues(h)

for o = 1, #n do
		local p = n[o]
		if typeof(p) == "Instance" and p:IsA"LuaSourceContainer"then
			debug.setupvalue(h, o, i)
		end
	end

local o, p = pcall(getfenv, 0)
	setthreadidentity(2)

local q = table.pack(...)
	local r = table.pack(pcall(m, k, h, table.unpack(q, 1, q.n)))
	setthreadidentity(j)

if o then
		pcall(setfenv, 0, p)
	end

for s = 1, #n do
		debug.setupvalue(h, s, n[s])
	end

if not r[1] then
		error(r[2], 2)
	end
	return table.unpack(r, 2, r.n)
end
end a.c=function()local c=a.cache.c if not c then c={c=b()}a.cache.c=c end return c.c end end do local function b()a.b()

const d = a.a()
const e = a.c()

const f = game:GetService"ReplicatedStorage"
const g = f.Activatables

const h = f.Events
const i = require(h).ClientCall

const j = require(f.ClientStatCache)
const k = require(f.StatTools)

const l = require(f.Gui.TileDisplay.BuffTile)
const m = require(f.ClientMonsterTools)
const n = require(f.LocalPlanters).CheckForNearbyHarvestablePlanters
const o = d.ReplicatedFirst.IsBeesmas.Value

const p = require(f.CameraTools)
const q = require(f.LocalFlyingEntity).new

const r = f.LocalAnimation
const s = (require(r.LocalBees) )

const t = require(f.Quests)
const u = require(f.NPCs)
const v = {}

const w = {
	Hives = require(g.Hives),
	NPCs = require(g.NPCs),
	Shops = require(g.Shops),
	Toys = require(g.Toys),
}

const x= function(x, y, ...)
const z = if y then "ButtonText" else "ButtonEffect"
	return e(w[x][z], g, ...)
end

const function y()
return debug.getupvalue(j.Get, 1)
end

const z= (setmetatable({}, {
	__index = function(z, A)
		return function(B, ...)
const C = (k )[A]
			return e(C, f.ClientStatCache, B or y(), ...)
		end
	end,
}) )

const A= (setmetatable({}, {
	__index = function(A, B)
		return function(...)
return e(i, f.ClientStatTools, B, ...)
		end
	end,
}) )

const B = debug.getupvalue(l.GetBuffTile, 1).TilesByTag
const C = debug.getupvalue(l.GetBuffTile, 2).TilesByTag

const function D(E, F)
if F then
		const G = C[E]
		if G then
			return G.TimerStart, G.Combo
		end
	else
		const G = B[E]
		if G then
			return G.TimerStart, G.Combo
		end
	end
	return nil, nil
end

const function E(F)
return B[F]
end

const function F()
return p.PlayerFrozen
end

const function G(H, I)
local J = v[H]
	if not J then
		const K = workspace.Toys:FindFirstChild(H)
		const L = if K then K:FindFirstChild"HideRequirements"else nil

if L then
			const M = (require(L) )

J = M
			v[H] = M
		end
	end

if J then
		return z.CheckReqs(I, J)
	end
	return false
end

const function H(I)
const J = e(
		m.GetSpawnerCooldown,
		f.ClientScripts.Listeners.MonsterListener,
		I
	)

if not J then
		return false
	end

const K = y().MonsterTimes[I]
	const L = workspace:GetServerTimeNow()
	return type(K) ~= "number" or L - K > J
end

const function I(J)
const K, L = pcall(
		e,
		m.GetSpawnerCooldown,
		f.ClientScripts.Listeners.MonsterListener,
		J
	)
	return if K and type(L) == "number" then L else nil
end

const function J(
	K,
	L,
	M,
	N
)
return e(
		t.GetProgression,
		f.Quests,
		t.GetProgression,
		K,
		L,
		M,
		N
	)
end

const function K(L, M)
return e(u.GetNextEventPhase, f.NPCs, L, M)
end

const function L(M)
return e(u.ResolveOverrideEvent, f.NPCs, M)
end

const function M()
return debug.getupvalue(n, 1)
end

const function N(
	O,
	P,
	Q,
	R
)
return e(q, f.LocalFlyingEntity, O, P, Q, R)
end

return {
	SecureCall = e,
	IsBeesmas = o,
	Events = h,

Button = x,
	Cache = y,
	StatTools = z,
	Event = A,

GetBuffInfo = D,
	GetBuffTile = E,

IsPlayerFrozen = F,
	IsGateOpen = G,
	IsMobReady = H,
	GetSpawnerCooldown = I,

LocalAnimation = r,
	CreateLocalFlyingEntity = N,
	FlyingEntitiesByID = debug.getupvalue(require(f.LocalFlyingEntity).new, 1),

GetPlanters = M,
	PlanterTypes = (debug.getupvalue(require(f.PlanterTypes).GetTypes, 1) ),

LocalCollect = require(f.Collectors.LocalCollect),

CameraTools = require(f.CameraTools),

CameraCutScenes = require(f.CameraTools.CameraCutScenes).ZoomDisplay,

MemoryMatchManager = require(f.MemoryMatchManager).SetActiveGame,
	MemoryMatchGameTypes = require(f.MemoryMatchGameTypes),

StickerTypes = (debug.getupvalue(require(f.Stickers.StickerTypes).GetTypes, 1) ),

StickerPrinterAnimator = require(f.Stickers.StickerPrinters.StickerPrinterAnimator),

EggTypes = (debug.getupvalue(require(f.EggTypes).Get, 1) ),

Collectors = (debug.getupvalue(require(f.Collectors).Get, 1) ),
	NPCData = (debug.getupvalue(u.Get, 1) ),
	QuestData = (debug.getupvalue(t.Get, 1) ),

GetNextEventPhase = K,
	ResolveOverrideEvent = L,
	QuestProgress = J,

LocalBees = s,
	UpdateFieldBoostParticles = require(f.LocalFlowerTools).UpdateFieldBoostParticles,
}
end a.d=function()local c=a.cache.d if not c then c={c=b()}a.cache.d=c end return c.c end end do local function b()
const c= {}

const function d(e, f)
	const g = c[e]
	c[e] = f

if g then
		pcall(g.Disconnect, g)
	end
end

const function e(f)
return c[f]
end

const function f(g)
	const h = c[g]
	if h then
		pcall(h.Disconnect, h)
		c[g] = nil
	end
end

const function g()
	for h in c do
		f(h)
	end
end

return {
	Add = d,
	Get = e,
	Disconnect = f,
	DisconnectAll = g,
}
end a.e=function()local c=a.cache.e if not c then c={c=b()}a.cache.e=c end return c.c end end do local function b()a.b()

const d = a.a()
.LocalPlayer
const e = a.e()

const f = d.Character or (d.CharacterAdded:Wait() )
const g = (f:WaitForChild"Humanoid")
const h = (f:WaitForChild"HumanoidRootPart")

const i= {
	Context = {},
	Active = true,
	Bees = 0,

Character = f,
	Humanoid = g,
	Root = h,

ActiveConfig = "default",
	SelectedConfig = "default",
	SelectedProfile = {
		UserId = tostring(d.UserId),
		Username = d.Name,
		Autoload = "default",
	},
}

const function j()
	i.SprinklersField = nil
	i.Context.Cancelled = true
end

const function k(l)
	const m = (l:WaitForChild"Humanoid")
const n = (l:WaitForChild"HumanoidRootPart")
e.Add("died", m.Died:Connect(j))

i.Character = l
	i.Humanoid = m
	i.Root = n
end

e.Add("died", g.Died:Connect(j))
e.Add("character", d.CharacterAdded:Connect(k))
return i
end a.f=function()local c=a.cache.f if not c then c={c=b()}a.cache.f=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = d.Context

const f= {}
const g= {}
const h= {}

const i= {}
local j = 0

const function k(l, m, n, o)
local p = 1

while p <= n do
		const q = bit32.rshift(p + n, 1)
		const r = l[q].Priority

if r < m or (o and r == m) then
			p = q + 1
		else
			n = q - 1
		end
	end

return p
end

const function l(
	m,
	n,
	o,
	p,
	q
)
	const r = if o then g else f
	const s = q or (j + 2)

i[m] = s
	j = s

const t = {
		Name = m,
		SkipConditions = p,
		Priority = s,
		FN = n,
	}

const u = #r
	if u == 0 or r[u].Priority <= s then
		r[u + 1] = t
		return
	end

const v = k(r, s, u - 1, true)
	table.insert(r, v, t)
end

const function m(n, o)

const p = i[n]
	if not p then return end

i[n] = nil
	const q= if o then g else f
	const r = k(q, p, #q, false)

for s = r, #q do
		const t = q[s]
		if t.Priority ~= p then
			break
		end

if t.Name == n then
			table.remove(q, s)
			break
		end
	end
end

const function n(o, p, q, r, s)
	if s then
		h[o] = p or nil
	end

if not q or e[r] then
		return
	end

local t
if p then
		const u = i[o]
		t = if u then u <= q.Priority else nil
	else
		t = q.Name == o and i[o] == q.Priority
	end

if t then
		e[r] = true
	end
end

const function o(p)
	const q = d.Task1
	const r = i[p]

if q and r and r < q.Priority then
		e.Cancelled = true
	end
end

const function p(q)
	const r = d.Task2
	const s = i[q]

if r and s and not e.Avoid and s < (e.Priority or r.Priority) then
		e.Cancelled2 = true
	end
end

return {
	Queue = f,
	Fallback = g,
	EnabledTasks = h,
	Priorities = i,

Add = l,
	Remove = m,
	Cancel = n,
	CancelTask1 = o,
	CancelTask2 = p,
}
end a.g=function()local c=a.cache.g if not c then c={c=b()}a.cache.g=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = a.a()
.HttpService

const f= {}
const g= {}
const h= {}
const i= {}
const j= {}

const function k(l, m)
if l == m then
		return true
	end

if type(l) ~= "table" or type(m) ~= "table" then
		return false
	end

for n, o in l do
		if m[n] ~= o then
			return false
		end
	end

for n in m do
		if l[n] == nil then
			return false
		end
	end
	return true
end

const function l(m, n, o, p)
const q = math.clamp(m, n, o)
	const r = if p then math.floor(q / p + 0.5) * p else math.floor(q)
	return math.clamp(r, n, o)
end

const function m(n)
	for o, p in n do
		const q= {}

for r, s in p.Children do
			if s.Kind == "navbar" then
				for t, u in s.Children do
					table.insert(q, u)
				end
			else
				table.insert(q, s)
			end
		end

for r, s in q do
			if not s.Children then
				continue
			end

for t, u in s.Children do
				local v
local w

if u.Kind == "slider" then
					v = u.ID
					h[v] = u

const x = u.Default or u.Min
					const y = if u.Options then u.Options.Step else nil
					w = l(x, u.Min, u.Max, y)
				elseif u.Kind == "dropdown" then
					v = u.ID
					w = u.Default

if w == nil and u.Options and (u.Options.Multiple or u.Options.Blacklist) then
						w = {}
					end
				elseif u.Kind == "switch" or u.Kind == "textbox" or u.Kind == "colorpicker" then
					v = u.ID
					w = u.Default
				else
					continue
				end

if w ~= nil then
local _=g[v] == nil
f[v] = w
					g[v] = w
				end
			end
		end
	end
end

const function n()
	const o = {}

for p, q in g do
		const r = f[p]

if not k(r, q) then
			o[p] = r
		end
	end

return e:JSONEncode(o)
end

const function o(p, q)
const r, s = pcall(function()

if not isfolder"atlas"then makefolder"atlas"end
		writefile(`atlas/{p}.json`, q or n())
	end)

return r, if r then nil else tostring(s)
end

local p
local q = false

const function r(s, t)
if p then
		task.cancel(p)
		p = nil
	end

if s then

q = q or t == true
		if not q then return true, nil end

const u, v = o(d.ActiveConfig)
		if not u then return false, v end
		q = false
	else
		q = true
		p = task.delay(1, function()
			p = nil
			const u, v = r(true)

if not u and v then
				const w = d.Notify
				if w then
					w("Failed to save config", v, { Type = "error" })
				else
					warn(`Failed to save config: {v}`)
				end
			end
		end)
	end

return true, nil
end

const function s(t, u, v, w)

const x = i[t]
	if not x then return end

const y, z = pcall(x, u, v, w)

if not y then
		const A = d.Notify
		if A then
			A(`Action Failed: {t}`, tostring(z), { Type = "error" })
		else
			warn(`Config action failed for {t}: {z}`)
		end
	end
end

const function t(u, v, w)
	s(u, v, w)
end

const function u(v, w, x)
	s(v, w, x, true)
end

const function v(w, x, y)
const z = f[w]
	if k(z, x) then
		return false
	end

f[w] = x
	const A = j[w]

if A then

const B = A.Update
		if B then B(x) end

for C, D in A.Listeners do
			D(x)
		end
	end

if not y then
		t(w, x, z)

if g[w] ~= nil then
			r()
		end
	end
	return true
end

const function w(x)
const y = j[x]
	return y and y.Update
end

const function x(y)
local z = j[y]
	if z then
		return z
	else
		const A= { Listeners = {} }
		j[y] = A
		return A
	end
end

const function y(z, A, B)
	const C = x(A)
	C.Update = B

z.Destroying:Once(function()
		C.Update = nil
	end)
end

const function z(A, B)
	i[A] = B
end

const function A(B, C)
	const D = x(B).Listeners
	table.insert(D, C)

return function()
		const E = table.find(D, C)
		if E then
			table.remove(D, E)
		end
	end
end

return {
	State = f ,
	Values = f,
	Defaults = g,
	Sliders = h,
	Events = j,

GenerateDefaults = m,
	GetSliderValue = l,
	SaveConfig = r,
	WriteConfig = o,
	Export = n,

RunAction = t,
	RunLoadedAction = u,
	Set = v,

GetUpdateEvent = w,
	GetEvents = x,
	BindUpdate = y,
	OnChange = z,
	Subscribe = A,
}
end a.h=function()local c=a.cache.h if not c then c={c=b()}a.cache.h=c end return c.c end end do local function b()
const c

= {}

return c
end a.i=function()local c=a.cache.i if not c then c={c=b()}a.cache.i=c end return c.c end end do local function b()
const c = a.f()
const d = a.d()

const e = workspace.FlowerZones
const f= {}
const g= {}

const h = a.i()
local i

const j

= {}

const k= {}
const l= {}
const m= {}
const n= {}

const o = Vector3.new(-5, 0, -5)
const p= {
	["Ant Field"] = Vector3.new(1, 0, 9),
	["Bamboo Field"] = Vector3.new(-11, 0, -13),
	["Clover Field"] = Vector3.new(-10, 0, -10),
	["Coconut Field"] = Vector3.new(-10, 0, -10),
	["Dandelion Field"] = Vector3.new(-10, 0, -10),
	["Mountain Top Field"] = Vector3.new(-10, 0, -10),
	["Mushroom Field"] = Vector3.new(-10, 0, -10),
	["Pine Tree Forest"] = Vector3.new(-10, 0, -10),
	["Pineapple Patch"] = Vector3.new(-10, 0, -10),
	["Pumpkin Patch"] = Vector3.new(-10, 0, -10),
	["Rose Field"] = Vector3.new(-10, 0, -10),
	["Spider Field"] = Vector3.new(-10, 0, -10),
	["Strawberry Field"] = Vector3.new(-10, 0, -10),
	["Stump Field"] = Vector3.new(-25, 0, -25),
	["Sunflower Field"] = Vector3.new(-10, 0, -10),
}

const q = Vector3.new(5, 100, 5)
const r= {
	["Clover Field"] = Vector3.new(0, 100, 5),
	["Blue Flower Field"] = Vector3.new(5, 100, 0),
	["Stump Field"] = Vector3.new(-5, 100, -5),
	["Pepper Patch"] = Vector3.new(5, 100, 15),
}

const s= {
	["Clover Field"] = true,
	["Cactus Field"] = true,
	["Mountain Top Field"] = true,
}

const t = {
	{ req = 0, fields = { "Blue Flower Field", "Clover Field", "Dandelion Field", "Sunflower Field", "Mushroom Field" } },
	{ req = 5, fields = { "Bamboo Field", "Spider Field", "Strawberry Field" } },
	{ req = 10, fields = { "Pineapple Patch", "Stump Field" } },
	{ req = 15, fields = { "Pine Tree Forest", "Rose Field", "Cactus Field", "Pumpkin Patch" } },
	{ req = 25, fields = { "Mountain Top Field" } },
	{ req = 35, fields = { "Coconut Field", "Pepper Patch" } },
}

const function u(v, w, x)
	const y = p[v] or o
	const z = e[v]
	const A = z.Size

c.Field = z
	c.FieldPosition = z.Position
	c.FieldName = v
	c.FieldSize = Vector3.new(A.X + y.X, 0, A.Z + y.Z)

if w then
		c.FarmingField = z
		c.FarmingFieldName = v
	end

if x and i and h.Followed then
		i(v)
	end
end

const function v(w)
const x, y, z = w.X, w.Y, w.Z
	for A, B in j do
		const C, D = B.min, B.max
		if x >= C.X and x <= D.X and y >= C.Y and y <= D.Y and z >= C.Z and z <= D.Z then
			return B.name
		end
	end
	return nil
end

const function w()
	table.clear(j)
	table.clear(k)

table.clear(l)
	table.clear(m)
	table.clear(n)

const x = d.StatTools.CountBees() or 0
	c.Bees = x

for y, z in t do
		table.move(z.fields, 1, #z.fields, #k + 1, k)
		const A = z.req

if x < A then
			break
		end

for B, C in z.fields do
			f[C] = true

if not s[C] then
				const D= e[C]:FindFirstChild"ColorGroup"
const E = if D then D.Value else "White"
				g[C] = E

if E == "Blue" then
					table.insert(l, C)
				elseif E == "Red" then
					table.insert(m, C)
				else
					table.insert(n, C)
				end
			end
		end
	end

for y in f do
		const z = e[y]
		const A = z.Size * 0.5 + (r[y] or q)
		const B = z.Position

table.insert(j, {
			name = y,
			min = B - A,
			max = B + A,
		})
	end
end

return {
	FieldSearch = j,
	FieldNames = f,
	FieldColors = g,
	AllFields = k,

Set = u,
	Find = v,
	Load = w,

List = function() return f end,
	ListBlue = function() return l end,
	ListRed = function() return m end,
	ListWhite = function() return n end,
	OnFollow = function(x) i = x end,
}
end a.j=function()local c=a.cache.j if not c then c={c=b()}a.cache.j=c end return c.c end end do local function b()

return nil
end a.k=function()local c=a.cache.k if not c then c={c=b()}a.cache.k=c end return c.c end end do local function b()a.b()

return function(d)
	d.Balloon = {}
end
end a.l=function()local c=a.cache.l if not c then c={c=b()}a.cache.l=c end return c.c end end do local function b()a.b()

return function(d)
	d.Bloom = {}
end
end a.m=function()local c=a.cache.m if not c then c={c=b()}a.cache.m=c end return c.c end end do local function b()a.b()

return function(d)
	d.Cloud = {}
end
end a.n=function()local c=a.cache.n if not c then c={c=b()}a.cache.n=c end return c.c end end do local function b()a.b()

return function(d)
	d.DupedIdMap = {}
	d.DupedTokens = {}
	d.DupedBear = {}
	d.DupedSmiley = {}
end
end a.o=function()local c=a.cache.o if not c then c={c=b()}a.cache.o=c end return c.c end end do local function b()a.b()

return function(d)
	d.Leaves = {}
	d.Sparkles = {}
	d.AntFire = {}
end
end a.p=function()local c=a.cache.p if not c then c={c=b()}a.cache.p=c end return c.c end end do local function b()a.b()

return function(d)
	d.Mark = {}
	d.PreciseMark = {}
end
end a.q=function()local c=a.cache.q if not c then c={c=b()}a.cache.q=c end return c.c end end do local function b()a.b()

return function(d)
	d.KillTime = {}
	d.Mob = {}

d.Aphid = {}
	d.StickBug = {}
	d.Snowbear = {}
	d.WindyMob = {}
	d.Commando = {}
end
end a.r=function()local c=a.cache.r if not c then c={c=b()}a.cache.r=c end return c.c end end do local function b()a.b()

return function(d)
	d.Avoid = {}

d.Shower = {}
	d.Meteor = {}
	d.Lob = {}
	d.Bubble = {}
	d.CogSaw = {}
	d.Flame = {}

d.CrabCoconut = {}
	d.ComboCoconut = {}
	d.Coconut = {}

d.Precise = {}
	d.PreciseGroup = {}
	d.PreciseCollected = {}

d.Guiding = {}
	d.Fuzzbomb = {}
end
end a.s=function()local c=a.cache.s if not c then c={c=b()}a.cache.s=c end return c.c end end do local function b()a.b()

return function(d)
	d.Puffshroom = {}
	d.PuffshroomSpore = {}
end
end a.t=function()local c=a.cache.t if not c then c={c=b()}a.cache.t=c end return c.c end end do local function b()a.b()

const function d()
return (setmetatable({}, { __mode = "v" }) )
end

return function(e)
	e.RbcMobsIdToBucket = d()
	e.GoldCog = d()

e.Cog = d()
	e.CogTurret = d()
	e.Mech = d()
	e.MegaMech = d()

e.PartyCog = d()
	e.PartyCogTurret = d()
	e.PartyMech = d()
	e.PartyMegaMech = d()
end
end a.u=function()local c=a.cache.u if not c then c={c=b()}a.cache.u=c end return c.c end end do local function b()a.b()

return function(d)
	d.Sprout = {}
end
end a.v=function()local c=a.cache.v if not c then c={c=b()}a.cache.v=c end return c.c end end do local function b()a.b()

const function d()
return {
		Token = {},
		TokenLink = {},
		PriorityToken = {},
		BuffToken = {},

Sticker = {},
		TreatToken = {},
		ItemToken = {},

Petal = {},
	}
end

return function(e)
	const f = { None = d() }
	for g, h in workspace.FlowerZones:GetChildren() do
		f[h.Name] = d()
	end

e.Field = f
	e.TokensIdMap = {}
	e.Rare = {}
end
end a.w=function()local c=a.cache.w if not c then c={c=b()}a.cache.w=c end return c.c end end do local function b()a.b()

const d= (setmetatable({}, { __mode = "k" }) )

const e= {}

const f = {
a.k(),
a.l(),
a.m(),
a.n(),
a.o(),
a.p(),
a.q(),
a.r(),
a.s(),
a.t(),
a.u(),
a.v(),
a.w(),
}

for g, h in f do
	h(e)
end

return {
	Items = e,
	List = d,
}
end a.x=function()local c=a.cache.x if not c then c={c=b()}a.cache.x=c end return c.c end end do local function b()a.b()

const d = a.h().State
const e = a.j()
.FieldNames
const f = a.x().Items

const g = a.c()
const h = a.a()
.ReplicatedStorage

const i = a.d()
const j = i.Cache

const k = 0.25
local l = 0

const m= {
	List = {},
	Priority = {},
	Planters = {},
	Puffshrooms = {},
	Tasks = {},
}

const function n(o, p)
	return o == "Black Bear" and not p and d.quest_blackbear
		or o == "Mother Bear" and d.quest_motherbear
		or o == "Panda Bear" and d.quest_pandabear
		or o == "Science Bear" and d.quest_sciencebear
		or o == "Dapper Bear" and d.quest_dapperbear
		or o == "Onett" and d.quest_onett
		or o == "Spirit Bear" and d.quest_spiritbear
		or o == "Black Bear" and p and d.quest_blackbear2
		or o == "Brown Bear" and d.quest_brownbear
		or o == "Bucko Bee" and d.quest_buckobee
		or o == "Riley Bee" and d.quest_rileybee
		or o == "Honey Bee" and d.quest_honeybee
		or o == "Polar Bear" and d.quest_polarbear

or string.find(o, "Gummy Bear", 1, true) and d.quest_gummybear
		or string.find(o, "Bee Bear", 1, true) and d.quest_beebear
end

const function o(p)
if p.Type == "Collect Pollen" then
		if p.Zone == "Ant Field" then
			return d.quest_ants and "Ant" or nil
		else
			return if d.quest_pollen then "Farm" else nil
		end
	elseif p.Type == "Collect Goo" then
		if p.Zone == "Ant Field" then
			return d.quest_ants and "Ant" or nil
		else
			return if d.quest_goo then "Goo" else nil
		end
	elseif p.Type == "Defeat Monsters" then
		if string.find(p.MonsterType, "Ant", 1, true) then
			return d.quest_ants and "Ant" or nil
		else
			return if d.quest_mobs then "Mob" else nil
		end
	elseif p.Type == "Collect Tokens" then
		if d.quest_duped_tokens and p.Tag == "Duped Ability" then
			return "Duped"
		elseif d.quest_rage_tokens and p.Tag == "Rage" then
			return "Rage"
		elseif d.quest_planters and p.Tag and string.find(p.Tag, "Planter", 1, true) then
			return "Planter Tokens"
		end
	elseif p.Type == "Use Toy" then
		return if d.quest_toys then "Toy" else nil
	elseif p.Type == "Match Pairs" then
		return if d.quest_memory_match then "Match" else nil
	elseif p.Type == "Donate To Wind Shrine" then
		return if d.quest_windshrine then "Donate" else nil
	elseif p.Type == "Craft Ingredients" then
		return if d.quest_craft then "Craft" else nil
	elseif p.Type == "Share Jelly Beans" then
		return if d.quest_share_beans then "Share" else nil
	elseif p.Type == "Defeat Puffshrooms" then
		return if d.quest_puffs then "Puffshrooms" else nil
	elseif p.Type == "Have Total" then
		const q = p.Tag
		if d.quest_petals and type(q) == "table" and q[1] == "Petals" then
			return "Petals"
		end
	elseif p.Type == "Use Items" then
		if p.Item == "RoyalJelly" then
			return if d.quest_rj then "RJ" else nil
		else
			return if d.quest_items then "Items" else nil
		end
	elseif p.Type == "Have Bees" then
		return if d.quest_level_bees and p.Level then "Level" else nil
	elseif p.Type == "Collect Items" then
		return if d.quest_planters and p.Source == "Planter" then "Planter Items" else nil
	elseif p.Type == "Collect Nectar" then
		return if d.quest_planters and p.NectarType then "Planter Nectar" else nil
	end

return nil
end

const function p(q)
const r = m.Current
	return r ~= nil and q.Title == r.Title and q.Description == r.Description
end

const function q(r)
local s = 0

if r.Type == "Duped" then
		s += 20
	elseif r.Type2 == "Field" then
		s += 2
	elseif r.Type2 == "Color" then
		s += 1
	end

if r.Type == "Goo" then
		s += 5
	end

if d.quest_xmas_prio and r.Theme == "Xmas" then
		s += 10
	end

return s
end

const function r(s, t)

const u, v = p(s), p(t)
	if u ~= v then
		return u
	end

const w, x = q(s), q(t)
	if w ~= x then
		return w > x
	end

return (s.Amount or math.huge) < (t.Amount or math.huge)
end

const function s()
	if os.clock() - l < k then
		return
	end

const t = j()
	const u, v = m.List, m.Priority
	const w, x = m.Planters, m.Puffshrooms

table.clear(u)
	table.clear(v)
	table.clear(w)
	table.clear(x)

for y, z in t.Quests.Active do
		const A = i.QuestData[z.Name]

if
			A
			and A.NPC
			and not A.Hidden
			and (d.quest_xmas and A.Theme == "Xmas" or A.Theme ~= "Xmas")
			and n(A.NPC, A.Repeatable)
		then
			local B = A.Tasks
			const C = i.QuestProgress(B, t, z.StartValues, A.Name)

if type(B) == "function" then
				B = g(B, h.Quests, t)
			end

if type(B) == "table" then
				for D, E in C do
					if E[1] >= 1 then
						continue
					end

const F = B[D]
					const G = o(F)

if not G then
						continue
					end

local H = F.Description
					if type(H) == "function" then
						H = g(H, h.Gui.QuestMenu.QuestMenuData, t)
					end
					if type(H) ~= "string" then
						continue
					end

local I = A.DisplayName
					if I then
						if type(I) == "function" then
							I = g(I, h.Gui.QuestMenu.QuestMenuData, t)
						end
						if type(I) ~= "string" then
							continue
						end
					end

const J= {
						Type = G,
						Title = I or A.Name,
						Description = H,
						Theme = A.Theme,
					}

if G == "Farm" or G == "Goo" then
						if d.quest_tools and F.Tag then
							const K = i.Collectors[F.Tag]
							if not K or K.Restricted then
								continue
							end

J.Type = "Tool"
							J.Tool = F.Tag
							table.insert(v, J)
							continue
						end

const K = F.Zone and e[F.Zone] ~= nil
						const L = F.Color

if not K and not L then
							continue
						end

local M = F.Amount
						if type(M) == "function" then
							M = g(M, h.Quests, t)
						end
						if type(M) ~= "number" then
							continue
						end

J.Amount = M
						J.NPC = A.NPC

if K then
							J.Type2 = "Field"
							J.Field = F.Zone
						elseif L then
							J.Type2 = "Color"
							J.Color = L
						end

table.insert(u, J)
					elseif G == "Duped" then
						const K = f.CorruptedField
						if not K then
							continue
						end

J.NPC = A.NPC
						J.Field = K
						table.insert(u, J)
					elseif G == "Petals" then
						const K = if (F.Tag[3] == "InByColor" or F.Tag[3] == "In")
							then F.Tag[4]
							else nil

const L = if K then F.Tag[5] else F.Tag[3]

if K and e[K] then
							J.Field = K
							J.NPC = A.NPC
							table.insert(u, J)
						elseif not K and L then
							J.Color = L
							J.NPC = A.NPC
							table.insert(u, J)
						end
					elseif G == "Items" and string.find(J.Description, "Feed", 1, true) then
						J.Type = "Feed"
						J.Progress = E
						table.insert(v, J)
					elseif
						G == "Craft"
						or G == "Share"
						or G == "RJ"
						or G == "Donate"
					then
						J.Progress = E
						table.insert(v, J)
					elseif G == "Puffshrooms" then
						J.Field = F.Zone
						table.insert(x, J)
					elseif G == "Ant" or G == "Rage" or G == "Match" then
						table.insert(v, J)
					elseif G == "Mob" then
						J.MonsterType = F.MonsterType
						table.insert(v, J)
					elseif G == "Toy" then
						J.Toy = F.Toy
						table.insert(v, J)
					elseif G == "Planter Tokens" then
						const K, L = string.gsub(F.Tag, "Planter In ", "")
						if e[K] then
							J.Field = K
						elseif L == 0 then
							J.Planter = F.Tag
						end

if J.Field or J.Planter then
							table.insert(w, J)
						end
					elseif G == "Planter Items" then
						J.Item = F.Item
						table.insert(w, J)
					elseif G == "Planter Nectar" then
						J.NectarType = F.NectarType
						J.Progress = E
						table.insert(w, J)
					end
				end
			end
		end
	end

l = os.clock()
	table.sort(u, r)

table.sort(w, function(y, z)
		return y.Type ~= "Planter Nectar" and z.Type == "Planter Nectar"
	end)
end

const function t()
	l = 0
	m.Current = nil
	table.clear(m.Tasks)
end

return {
	State = m,
	Refresh = s,
	Reset = t,
}
end a.y=function()local c=a.cache.y if not c then c={c=b()}a.cache.y=c end return c.c end end do local function b()a.b()

const d = a.h().Values

const e = a.f()
const f = e.Context

const g = a.a()
const h = g.WaitWhile
const i = game:GetService"ReplicatedStorage"
const j = i.Gui.MemoryMatchGui.MemoryMatchGuiTile

const k = a.d()
const l = a.c()

task.spawn(function()
	const m = require(i.MemoryMatchManager)
	setthreadidentity(2)
	m.InitListeners()
end)

const m = {
	Basic = "Memory Match",
	BadgeGuild = "Mega Memory Match",
	Night = "Night Memory Match",
	["35Zone"] = "Extreme Memory Match",
	Winter = "Winter Memory Match",
}

const n = 3
const o = 10

const function p(q)
local r = 0
	for s in q do
		r += 1
	end
	return r
end

const function q(r)
const s = r.Grid.SlotArray
	const t = r.MatchedTiles
	const u = r.RevealedTiles

const v = d[`memorymatch_bl_{r.GameType.Name}`]
local _=type(v) == "table"

const w = r.LastSelectedIndex
	if w and not t[w] then
		const x = u[w]

if x and not v[x] then
			for y, z in s do
				if y ~= w and not t[y] and u[y] == x and z.Tile.Flipped then
					return { z }
				end
			end
		end
	end

for x, y in s do
		if t[x] then
			continue
		end

const z = u[x]
		if not z or v[z] then
			continue
		end

for A, B in s do
			if x == A or t[A] then
				continue
			end

const C = u[A]
			if not C then
				continue
			end

if z == C then
				const D = (table.create(2) )

if y.Tile.Flipped then
					table.insert(D, y)
				end

if B.Tile.Flipped then
					table.insert(D, B)
				end

if #D > 0 then
					return D
				end
			end
		end
	end

return nil
end

const function r(
	s,
	t
)
const u = s.Tile.Button
	if not u:IsA"ImageButton"then
		const v = e.Console
v.Error"Invalid slot button"
return "error"
	end

const v = t.Grid
	const w = t.Chances
	const x = t.LastSelectedIndex
	const y = t.RevealedTiles[s.Index]

const z = getconnections(u.Activated)
	for A, B in z do
		const C = B.Function
		if C then
			l(C, j)
		end
	end

const A = h(function()
		return not f.Cancelled and not v.InputActive and not t.Finished and v.Alive
	end, 4)

if f.Cancelled then
		return "cancelled"
	end

if
		not A
		or t.Chances == w
			and t.LastSelectedIndex == x
			and t.RevealedTiles[s.Index] == y
			and not t.Finished
			and v.Alive
	then
		return "stalled"
	end

task.wait(0.15)
	return "ok"
end

return function()
const s = e.Console
const t = (debug.getupvalue(k.MemoryMatchManager, 2) )
const u = if t then t.Grid else nil

if not t or not u then
		s.Error"No active memory match game found"
return false
	end

s.Status(true, `Doing {m[t.GameType.Name]}: {t.Chances} chances remaining`)

const v = h(function()
		return not f.Cancelled and not u.InputActive and not t.Finished and u.Alive
	end, 4)

if f.Cancelled or not v or t.Finished or not u.Alive then
		if not f.Cancelled and not v then
			s.Error"Memory match timed out waiting for input"
end
		return false
	end

const w = t.NumTiles
	const x = u.SlotArray
	local y = 0

local z = t.Chances
	local A = p(t.MatchedTiles)
	local B = p(t.RevealedTiles)
	local C = os.clock()

const function D()
const E = t.Chances
		const F = p(t.MatchedTiles)
		const G = p(t.RevealedTiles)

if E ~= z or F ~= A or G ~= B then
			z, A, B = E, F, G
			C = os.clock()
			return false
		end

if os.clock() - C >= o then
			s.Error"Memory match made no progress"
return true
		end

return false
	end

while not f.Cancelled and t.Chances > 0 and u.Alive and not t.Finished do
		if D() then
			return false
		end

s.Status(true, `Doing {m[t.GameType.Name]}: {t.Chances} chances remaining`)
		const E = q(t)

if E then
			for F, G in E do
				const H = r(G, t)

if H == "cancelled" or H == "error" then
					return false
				end

if D() then
					return false
				end

if H == "stalled" then
					y += 1
					if y >= n then
						s.Error"Memory match stalled"
return false
					end
					break
				end

y = 0
			end
		else
			const F = t.MatchedTiles
			const G = t.RevealedTiles
			const H = (table.create(w) )

for I = 1, w do
				if not F[I] and not G[I] then
					table.insert(H, I)
				end
			end

if #H == 0 then
				for I = 1, w do
					if not F[I] and x[I].Tile.Flipped then
						table.insert(H, I)
					end
				end
			end

if #H == 0 then
				break
			end

const I = H[math.random(#H)]
			const J = r(x[I], t)

if J == "cancelled" or J == "error" then
				return false
			end

if D() then
				return false
			end

if J == "stalled" then
				y += 1
				if y >= n then
					s.Error"Memory match stalled"
return false
				end
			else
				y = 0
			end
		end
	end

if f.Cancelled then
		return false
	end

const E = {}
	const F = table.create(#t.MatchedTiles / 2)

for G in t.MatchedTiles do
		const H = t.RevealedTiles[G]
		E[H] = true
	end

for G in E do
		table.insert(F, G)
	end

s.Status(true, `{m[t.GameType.Name]} Rewards: {table.concat(F, ", ")}`)
	return true
end
end a.z=function()local c=a.cache.z if not c then c={c=b()}a.cache.z=c end return c.c end end do local function b()a.b()

const d = a.g()
local _=a.h().State
a.j()
const g = a.y()

const h = a.f()
const i = h.Context

const j = a.a()
const k = j.RunService
const l = j.LocalPlayer

const m = a.z()
const n = l.PlayerGui.ScreenGui.MinigameLayer

const o = l.PlayerGui.ScreenGui.NPC
const p = o.OptionFrame

const q = a.c()
const r = l.PlayerGui.Camera.Controllers.NPC

const s = 10
const t = 15

local u, v = 0, 0

const function w()
const x = false
	local y = not x
	local z = x

local A = o.TextBox.Text
	local B = p.Visible
	local C = os.clock()

while o.Visible and k.Heartbeat:Wait() do
		if i.Cancelled then
			return false
		end

const D = o.TextBox.Text
		const E = p.Visible

if D ~= A or E ~= B then
			A = D
			B = E
			C = os.clock()
		elseif os.clock() - C >= s then
			const F = h.Console
F.Warn"NPC dialog stalled"
return false
		end

if p.Visible then
			local F = p.Option1
			local G = false

if y then
				for H, I in p:GetChildren() do
					if I:IsA"TextButton"and I.Visible and string.find(I.Text, "Cancel", 1, true) then
						G = true
						F = I
						break
					end
				end
			elseif z and string.find(F.Text, "Present", 1, true) and p.Option2.Visible then
				F = p.Option2
			end

if not z and not G then
				const H = if p.Option3.Visible
					then p.Option3
					elseif p.Option2.Visible then p.Option2
					else nil

if H then
					F = H
				end
			end

const H = getconnections(F.MouseButton1Click)
			for I, J in H do
				const K = J.Function
				if K then
					q(K, r)
				end
			end
		else
			const F = getconnections(o.ButtonOverlay.MouseButton1Click)
			for G, H in F do
				const I = H.Function
				if I then
					q(I, r)
				end
			end
		end
	end

return true
end

d.Add("menus", function(x)

if o.Visible then
		if os.clock() >= u then
			g.Reset()
			const y = w()

if i.Cancelled then
				return false
			end

task.wait(0.25)
			if not y then
				u = os.clock() + t
			end
		end
	else
		u = 0
	end

if n.Visible then
		local y = false

for z, A in n:GetChildren() do
			if not A:IsA"ImageLabel"then
				continue
			end

const B = A:FindFirstChild"GuiGrid"
const C = A:FindFirstChild"ChancesFrame"
const D = if C then C:FindFirstChild"CountLabel"else nil

if
				B
				and D
				and A.Position.Y.Scale ~= 1
				and D:IsA"TextLabel"
and D.Text ~= "0"
			then
				for E, F in B:GetChildren() do
					if F:FindFirstChild"MemoryMatchGuiSlot"then
						y = true

if os.clock() >= v then
							const G = m()

if not G and not i.Cancelled then
								v = os.clock() + t
								break
							end

return false
						end
					end
				end
			end
		end

if not y then
			v = 0
		end
	end

return true
end)
d.EnabledTasks.menus = true

return {
	Dialog = o,
	DoDialog = w,
}
end a.A=function()local c=a.cache.A if not c then c={c=b()}a.cache.A=c end return c.c end end do local function b()
const c = a.d()
const d = a.a()
.StarterGui
const e = a.A().Dialog

return function()	if
		not c.Cache()
		or type(c.GetPlanters()) ~= "table"
		or not getconnections(e.ButtonOverlay.MouseButton1Click)[1].Function
	then
		d:SetCore("SendNotification", {
			Title = "Warning",
			Text = "Your executor is not supported.",
			Duration = 10,
		})
		return false
	end

return true
end
end a.B=function()local c=a.cache.B if not c then c={c=b()}a.cache.B=c end return c.c end end do local function b()
const c = a.h().OnChange
const d = a.f()

c("discord_copy", function()
	const e = d.Notify
e("Discord", "Copied the invite! (discord.gg/KevBAZ3SE9)")
	setclipboard"discord.gg/KevBAZ3SE9"
end)

return nil
end a.C=function()local c=a.cache.C if not c then c={c=b()}a.cache.C=c end return c.c end end do local function b()
const c = a.f()
const d= {}

const function e(f)
	const g = d[f]
	if g then
		pcall(task.cancel, g)
		d[f] = nil
	end
end

const function f(g, h)
	e(g)

const i = coroutine.create(function()
		const i = getthreadidentity()

const j, k = xpcall(function()
			h()
			return nil
		end, function(j)
			return debug.traceback(tostring(j), 2)
		end)

setthreadidentity(i)

if d[g] == coroutine.running() then
			d[g] = nil
		end

if not j then
			const l = c.Notify
l(`Task Failed`, `{g}: {k}`, { Type = "error", Persistent = true })
		end
	end)

d[g] = i
	task.spawn(i)
end

const function g(h)
return d[h]
end

const function h()
	for i in d do
		e(i)
	end
end

return {
	Add = f,
	Get = g,
	Cancel = e,
	CancelAll = h,
}
end a.D=function()local c=a.cache.D if not c then c={c=b()}a.cache.D=c end return c.c end end do local function b()
const c = a.f()
const d = c.Context

const e = a.a()
const f = e.UserInputService
const g = e.RunService.Heartbeat
const h = e.RunService.PreRender

const function i(j, k)
if k.Jump then
		return true
	end

const l = k:GetState()
	return l == Enum.HumanoidStateType.Freefall
		or l == Enum.HumanoidStateType.Landed
		or j:FindFirstChild"Glider"~= nil
end

const function j(k, l)
const m, n = l.X - k.X, l.Z - k.Z
	return m * m + n * n
end

const function k(l)
return l.Health == 0 or d.Cancelled == true
end

const function l()
	const m= {}
	for n, o in getconnections(f.JumpRequest) do
		table.insert(m, o)
		o:Disable()
	end

c.Humanoid.Jump = true
	for n, o in m do o:Enable() end
end

const function m(n, o)
const p = os.clock() + 4

while not k(o) and os.clock() < p do
		if not i(n, o) then
			return true
		end

g:Wait()
	end

return false
end

const function n(o, p, q, r)
const s, t = q.X, q.Z

while not k(o) do
		const u = p.Position
		const v, w = s - u.X, t - u.Z

if v * v + w * w < 16 or r <= 0 then
			return true
		end

o:Move(Vector3.new(v, 0, w).Unit, false)
		r -= h:Wait()
	end

return false
end

const o = 6

const function p(
	q,
	r,
	s,
	t,
	u,
	v,
	w,
	x
)
const y = t * t
	const z = not w and not x
	const A, B, C = s.X, s.Y, s.Z
	local D, E, F = 0, 0, 0
	local G = r.Position
	local H = G

while not k(q) and not (x and d.Cancelled2) do
		const I, J = A - H.X, C - H.Z
		const K = if u then B - H.Y else 0
		const L = I * I + J * J

if L + K * K < y then
			return true
		end

if v and w and w > H.Y + 2 then
			if L > j(H, v) then
				return true
			end
		end

if (z and D >= 6) or (E > 0.1 and F >= o) or L == 0 then
			break
		end

q:Move(Vector3.new(I, 0, J).Unit, false)
		const M = h:Wait()
		D += M

H = r.Position
		if D > 0.2 and (H - G).Magnitude < 0.1 then
			E += M
			F += 1

if not z and E > 0.1 and F >= o then
				break
			end
		else
			G = H
			E, F = 0, 0
		end
	end

return false
end

const function q(
	r,
	s,
	t,
	u,
	v
)
local w = p(r, s, t, 4, false, u, v)
	local x = 0

for y = 1, 12 do
		const z = s.Position.Y
		if w or x >= 3 or k(r) or t.Y < z + 3 then
			break
		end

l()
		w = p(r, s, t, 4, false, u, v)
		x = if s.Position.Y > z + 1 then 0 else x + 1
	end

return w
end

return {
	InAir = i,
	HorizontalDistanceSquared = j,
	Stopped = k,
	Jump = l,
	WaitUntilLanded = m,

MoveTowardFor = n,
	WalkTo = p,
	WalkRoute = q,
}
end a.E=function()local c=a.cache.E if not c then c={c=b()}a.cache.E=c end return c.c end end do local function b()
const c = a.f()
const d = a.E().Stopped

const e = a.a()
const f = e.UserInputService
const g = e.RunService.Heartbeat
const h = e.LocalPlayer

const function i()
return f.MouseBehavior == Enum.MouseBehavior.LockCenter
end

const function j()
const k = h.PlayerGui.ShiftLockButton.MouseLockLabel

if k.Visible then
		return k
	else
		const l = h.PlayerGui:FindFirstChild"ControlGui"
const m = l and l:FindFirstChild"BottomLeftControl"
const n = m and m:FindFirstChild"MouseLockLabel"

if n and n:IsA"ImageButton"then
			return n
		end
	end

return nil
end

const function k(l)
if l == i() then
		return true
	end

const m = c.Humanoid
	local n = j()

if not n then
		UserSettings().GameSettings.ControlMode = Enum.ControlMode.MouseLockSwitch
		const o = os.clock() + 1

while not n and os.clock() < o and g:Wait() do
			if d(m) then
				return false
			end

n = j()
		end
	end

if n then
		firesignal(n.MouseButton1Click)
		return true
	end

return false
end

return {
	ShiftLock = k,
}
end a.F=function()local c=a.cache.F if not c then c={c=b()}a.cache.F=c end return c.c end end do local function b()
const c = a.j()
.Find

return function(d, e, f, g)	if e.Field then
		return e.Field
	end

const h = c(d)
	if not h then
		f[g] = nil
	end

e.Field = h
	return h
end
end a.G=function()local c=a.cache.G if not c then c={c=b()}a.cache.G=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = a.h().State
const f = a.D()

const g = a.a()
const h = g.RunService
const i = g.UserInputService

const j = a.F().ShiftLock
const k = a.d()
.GetBuffInfo
const l = a.G()

const m = a.x().Items
const n = m.Bubble
const o = m.Balloon
const p = m.Bloom
const q = m.Flame

const r= {
	North = Vector3.new(0, 0, -1),
	West = Vector3.new(-1, 0, 0),
	South = Vector3.new(0, 0, 1),
	East = Vector3.new(1, 0, 0),
}

const function s()
	const t = d.Gyro
	if t then
		d.Humanoid.AutoRotate = true
		t:Destroy()
		d.Gyro = nil
	end
end

const function t()
	local u = false
	local v = 0

while h.Heartbeat:Wait() do
		if d.Status == "farm" then
			d.StopDig = nil

const w = i.MouseBehavior == Enum.MouseBehavior.LockCenter
			if u and not w then
				v = os.clock() + 2
			end
			u = w

const x = d.FieldName
			const y = d.FieldPosition

if not x or not y then
				continue
			end

const z = d.Root
			const A = z.Position
			local B, C

const D = e.face_bubbles
			const E = e.face_gbubbles

if D or E then
				for F, G in n do
					if not D and not G.Gold then
						continue
					end

const H = G.Position

if l(H, G, n, F) ~= x then
						continue
					end

const I = H.X - A.X
					const J = H.Z - A.Z
					const K = I * I + J * J

if K > 36 and (not C or K > C) then
						B = H
						C = K
					end
				end
			end

const F = e.face_balloons
			const G = e.face_gballoons

if (F or G) and k"Tidal Surge"then
				for H, I in o do
					if not F and I.Body.BrickColor.Name ~= "Gold" then
						continue
					end

const J = I.Body.Position

if l(J, I, o, H) ~= x then
						continue
					end

const K = J.X - A.X
					const L = J.Z - A.Z
					const M = K * K + L * L

if M > 25 and (not C or M > C) then
						B = J
						C = M
					end
				end
			end

if e.face_blooms then
				for H, I in p do
					const J = I.Position

if l(J, I, p, H) ~= x then
						continue
					end

const K = J.X - A.X
					const L = J.Z - A.Z
					const M = K * K + L * L

if M > 36 and (not C or M > C) then
						B = J
						C = M
					end
				end
			end

if e.face_fires then
				if e.face_refresh then
					local H = false
					local I

for J, K in q do
						if not K.Active or K.Dark or l(J, K, q, J) ~= x then
							continue
						end

const L = K.End - os.clock()
						const M = J.X - A.X
						const N = J.Z - A.Z
						const O = M * M + N * N

if L > 3 and O < 900 then
							H = true
						end

if O > 25 then
							if
								L < 3
								and O < 900								and (not C or not I or O < C)
							then
								I = true
								B = J
								C = O
							elseif not C or not I and O < C then
								I = nil
								B = J
								C = O
							end
						end
					end

if B and I then
						d.StopDig = nil
					else
						d.StopDig = H
					end
				else
					for H, I in q do
						if not I.Active or I.Dark or l(H, I, q, H) ~= x then
							continue
						end

const J = H.X - A.X
						const K = H.Z - A.Z
						const L = J * J + K * K

if L > 25 and (not C or L > C) then
							B = H
							C = L
						end
					end
				end
			end

if not B and e.face_center then
				const H = y.X - A.X
				const I = y.Z - A.Z
				const J = H * H + I * I

if J > 36 then
					B = y
				end
			end

if e.face_method ~= "BodyGyro" then
				s()
			end

if e.face_method == "BodyGyro" then
				local H = d.Gyro
				if not H or not H.Parent then
					j(false)
					H = Instance.new"BodyGyro"
d.Gyro = H

H.D = 0
					H.P = 5000
					H.Parent = z
				end

if B or e.face_direction then
					const I = if B
						then B
						else A + (r[e.face_direction_dir] or r.North)

d.Humanoid.AutoRotate = false
					H.MaxTorque = Vector3.new(0, math.huge, 0)
					H.CFrame = CFrame.new(A, I)
				else
					d.Humanoid.AutoRotate = true
					H.MaxTorque = Vector3.new(0, 0, 0)
				end
			elseif (B or e.face_direction) and os.clock() >= v then
				const H = if B
					then Vector3.new(B.X - A.X, 0, B.Z - A.Z).Unit
					else r[e.face_direction_dir] or r.North

const I = z.Position
				const J = I - H * 12 + Vector3.new(0, 8, 0)

j(true)
				const K = workspace.CurrentCamera
				K.CFrame = CFrame.lookAt(J, I)
			end
		else
			u = false
			d.StopDig = nil
			s()
			j(false)
		end
	end
end

return function(u)
	if u and not f.Get"face"then
		f.Add("face", t)
	elseif
		not u
		and not e.face_balloons
		and not e.face_gballoons
		and not e.face_bubbles
		and not e.face_gbubbles
		and not e.face_blooms
		and not e.face_center
		and not e.face_direction
		and not e.face_fires
	then
		f.Cancel"face"
d.StopDig = false
		s()
		j(false)
	end
end
end a.H=function()local c=a.cache.H if not c then c={c=b()}a.cache.H=c end return c.c end end do local function b()
const c = a.x().Items
const d = a.e()

const e = a.a()
.LocalPlayer.PlayerGui.ScreenGui.Alerts
const f = a.j()
.FieldNames

local g = 0

const function h(i)	if not string.find(i, "Science Bear", 1, true) then
		return false
	end

return string.find(i, "I've managed to corrupt", 1, true) ~= nil
		or string.find(i, "It seems I was able to corrupt", 1, true) ~= nil
		or string.find(i, "Ah ha! My device is glitching out", 1, true) ~= nil
end

const function i(j)
	if not j:IsA"TextLabel"then
		return
	end

task.defer(function()
		if not j.Parent or not d.Get"alerts"then
			return
		end

const k = j.Text
		if not h(k) then return end

local l		for m in f do
			if string.find(k, m, 1, true) then
				l = m
				break
			end
		end

if l then
			c.CorruptedField = l
			const m = os.clock() + 240
			g = m

task.delay(240, function()
				if g == m and c.CorruptedField == l then
					c.CorruptedField = nil
				end
			end)
		end
	end)
end

return function(j)
	if j and not d.Get"alerts"then
		d.Add("alerts", e.ChildAdded:Connect(i))
	elseif not j then
		d.Disconnect"alerts"
g = 0
		c.CorruptedField = nil
	end
end
end a.I=function()local c=a.cache.I if not c then c={c=b()}a.cache.I=c end return c.c end end do local function b()
const c = a.e()
const d = a.h().State
const e = a.a()
.LocalPlayer.Name

const f = a.x().Items
const g = f.Balloon

const function h(i)

const j = i:WaitForChild("PlayerName", 2)
	if not j or not j:IsA"StringValue"or j.Value ~= e or not i.Parent or not c.Get"balloons1"then return end

const k = i:WaitForChild("BalloonBody", 2)
	if not k or not k:IsA"Part"or not i.Parent or not c.Get"balloons1"then return end

g[i] = {
		Body = k,
	}
end

const function i(j)
	g[j] = nil
end

return function()
	const j = d.balloons
		or d.face_balloons
		or d.face_gballoons
		or d.hide_balloons

if j and not c.Get"balloons1"then
		const k = workspace.Balloons:FindFirstChild"FieldBalloons"
		if k then
			c.Add("balloons1", k.ChildAdded:Connect(h))
			c.Add("balloons2", k.ChildRemoved:Connect(i))

for l, m in k:GetChildren() do
				task.spawn(h, m)
			end
		end
	elseif not j then
		c.Disconnect"balloons1"
c.Disconnect"balloons2"
table.clear(g)
	end
end
end a.J=function()local c=a.cache.J if not c then c={c=b()}a.cache.J=c end return c.c end end do local function b()
const c = a.g()
const d = a.e()
const e = a.h().State

const f = a.x().Items
const g = f.Cloud

const function h(i)

local j = i:WaitForChild("Plane", 2)
	if not j or not j:IsA"Part"or not i.Parent or not d.Get"clouds1"then return end

g[i] = {
		Plane = j,
	}

c.EnabledTasks.clouds = true
	c.CancelTask2"clouds"
end

const function i(j)
	g[j] = nil
end

return function()
	const j = e.clouds

if j and not d.Get"clouds1"then
		const k = workspace:FindFirstChild"Clouds"

if k then
			d.Add("clouds1", k.ChildAdded:Connect(h))
			d.Add("clouds2", k.ChildRemoved:Connect(i))

for l, m in k:GetChildren() do
				task.spawn(h, m)
			end
		end
	elseif not j then
		d.Disconnect"clouds1"
d.Disconnect"clouds2"

table.clear(g)
		c.EnabledTasks.clouds = nil
	end
end
end a.K=function()local c=a.cache.K if not c then c={c=b()}a.cache.K=c end return c.c end end do local function b()
const c = a.h().State
const d = a.x().Items
const e = a.e()
const f = a.g()

const g = d.Leaves
const h = d.Sparkles
const i = d.AntFire

const function j(k)
	const l = k.Name
	const m = k.Parent

if not m then
		return
	end

if l == "FireParticles" then
		i[m] = true
	elseif m:IsA"BasePart"then
		if l == "LeafBurst" then
			g[m] = {}

if c.leaves then
				f.EnabledTasks.leaves = true
				f.CancelTask2"leaves"
end
		elseif l == "Sparkles" then
			h[m] = {}
		end
	end
end

const function k(l)
	const m = l.Name
	const n = l.Parent

if not n then
		return
	end

if m == "FireParticles" then
		i[n] = nil
	elseif n:IsA"BasePart"then
		if m == "LeafBurst" then
			g[n] = nil
		elseif m == "Sparkles" then
			h[n] = nil
		end
	end
end

return function()
	if not c.leaves then
		table.clear(g)
		table.clear(h)
		f.EnabledTasks.leaves = nil
	end

if not c.ant and not c.quest_ants then
		table.clear(i)
	end

const l = c.leaves or c.ant or c.quest_ants

if l and not e.Get"flowers1"then
		const m = workspace:FindFirstChild"Flowers"

if m then
			e.Add("flowers1", m.DescendantAdded:Connect(j))
			e.Add("flowers2", m.DescendantRemoving:Connect(k))

for n, o in m:GetDescendants() do
				j(o)
			end
		end
	elseif not l then
		e.Disconnect"flowers1"
e.Disconnect"flowers2"
end
end
end a.L=function()local c=a.cache.L if not c then c={c=b()}a.cache.L=c end return c.c end end do local function b()a.b()

const d = a.d()
.Events
const e = a.e()

const f = a.h().State
const g = a.x().Items

const h = a.g()
const i = h.CancelTask2

const function j()
	if f.xflame then
		i"xflamelineup"	end
end

const function k(l)
	for m, n in l do
		if m == "X-Flame" then
			const o = n.Action

if o == "Use" then
				g.XFlame = nil
				g.XFlameActive = os.clock() + 12
				i"xflame"
elseif o == "Update" then
				g.XFlame = n.Values[1]
				j()
			elseif o == "Remove" then
				g.XFlame = nil
			end
		elseif m == "Scorching Star" then
			const o = n.Action

if o == "Update" then
				g.Scorching = n.Values[1]
				j()
			elseif o == "Remove" or o == "Use" then
				g.Scorching = nil
			end
		end
	end
end

return function()
	const l = f.scorching or f.xflame

h.EnabledTasks.xflame = f.scorching or nil
	h.EnabledTasks.xflamelineup = f.xflame or nil

if l and not e.Get"passives"then
		const m = d.PlayerAbilityEvent.OnClientEvent
		e.Add("passives", m:Connect(k))
	elseif not l then
		g.XFlame = nil
		g.XFlameActive = nil

g.Scorching = nil

e.Disconnect"passives"
end
end
end a.M=function()local c=a.cache.M if not c then c={c=b()}a.cache.M=c end return c.c end end do local function b()a.b()

const d = a.h().State
const e = a.y()
.State
const f = a.x().Items

const g = a.d()
const h = g.IsMobReady
const i = g.GetBuffInfo

const j= {
	Common = 1,
	Rare = 2,
	Epic = 3,
	Legendary = 4,
	Mythic = 5,
}

const k = 75E2
const function l(m)
if not (d.quest_enabled and d.quest_puffs) then
		return false
	end

for n, o in e.Puffshrooms do
		if not o.Field or o.Field == m then
			return true
		end
	end

return false
end

const function m()
if not d.puffs_maintain then
		return false
	end

const n, o = i"Puffshroom Blessing"
return n ~= nil and o == 100 and workspace:GetServerTimeNow() - n < k
end

const function n(o)
const p, q = string.match(o, "(%d+):(%d+)")
	if p and q then
		return (tonumber(p) or 0) * 60 + (tonumber(q) or 0)
	end

return tonumber(string.match(o, "(%d+)s")) or 0
end

const function o(p)
if d.puffs_priority_fields[p] then
		return true
	end

if d.quest_enabled and d.quest_puffs then
		for q, r in e.Puffshrooms do
			if r.Field == p then
				return true
			end
		end
	end

return false
end

const function p(q)
if
		d.puffs_fields_bl[q]
		or q == "Stump Field" and h"StumpSnail"
or q == "Coconut Field" and h"CoconutCrab"
or q == "Mountain Top Field" and f.Mondo
	then
		return false
	end

return d.puffs_enabled and not m() or l(q)
end

const function q(r)
return r.Level >= d.puffs_min_lvl
		and r.Level <= d.puffs_max_lvl
		and r.Rarity >= (j[d.puffs_min_rarity] or 1)
		and n(r.TimeLabel.Text) >= d.puffs_min_time
		and p(r.Field)
end

return {
	Rarities = j,
	IsPriorityField = o,
	IsFieldAllowed = p,
	IsAllowed = q,
}
end a.N=function()local c=a.cache.N if not c then c={c=b()}a.cache.N=c end return c.c end end do local function b()
const c = a.f()
const d = c.Context

const e = a.h().State
const f = a.e()
const g = a.j()
.Find

const h = a.g()
const i = h.EnabledTasks

const j = a.N()
const k = j.Rarities

const l = a.x().Items
const m = l.Puffshroom

const function n(o)	for p, q in o:GetChildren() do
		if q.Name ~= "BarRow" then
			continue
		end

const r = q:WaitForChild("Bar", 2)
		const s = if r then r:WaitForChild("FillBar", 2) else nil
		const t = if r then r:WaitForChild("NumberLabel", 2) else nil

if
			s
			and t
			and s:IsA"Frame"
and t:IsA"TextLabel"
and s.BackgroundColor3 == Color3.fromRGB(157, 114, 73)
		then
			return t
		end
	end

return nil
end

const function o(p)
	const q = p:WaitForChild("Puffball Stem", 2)
	if not q or not q:IsA"BasePart"then
		return
	end

const r = p:WaitForChild("Puffball Top", 2)
	const s = if r then r:WaitForChild("Attachment", 2) else nil
	const t = if s then s:WaitForChild("Gui", 2) else nil
	const u = if t then t:WaitForChild("NameRow", 2) else nil
	const v = if u then u:WaitForChild("TextLabel", 2) else nil

if not t or not v or not v:IsA"TextLabel"then
		return
	end

const w = n(t)
	if not w then
		return
	end

const x = q.Position
	const y = g(x)

if not y or not p.Parent or not f.Get"puffshrooms1"then
		return
	end

const z = string.match(p.Name, "Model(%a+)") or "Common"
	const A = k[z] or 1

const B = {
		Rarity = A,
		RarityName = z,
		Level = tonumber(string.match(v.Text, "Lvl (%d+)")) or 1,
		TimeLabel = w,

Pos = x,
		Field = y,
	}

m[p] = B
	i.puffshrooms = true

const C = c.Task1
	if l.PuffshroomLooting or not C then
		return
	end

const D = l.PuffshroomCurrent
	const E = if D then m[D] else nil
	const F = h.Priorities.puffshrooms

if
		(
			C.Name ~= "puffshrooms" and F and F < C.Priority
			or C.Name == "puffshrooms" and E and A > E.Rarity
		) and j.IsAllowed(B)
	then
		l.PuffshroomCurrent = nil
		d.Cancelled = true
	end
end

const function p(q)
	m[q] = nil
end

return function()
	const q = e.puffs_enabled or e.quest_enabled and e.quest_puffs

if q and not f.Get"puffshrooms1"then
		const r = workspace:FindFirstChild"Happenings"
const s = if r then r:FindFirstChild"Puffshrooms"else nil

if s then
			f.Add("puffshrooms1", s.ChildAdded:Connect(o))
			f.Add("puffshrooms2", s.ChildRemoved:Connect(p))

for t, u in s:GetChildren() do
				task.spawn(o, u)
			end
		end
	elseif not q then
		f.Disconnect"puffshrooms1"
f.Disconnect"puffshrooms2"

table.clear(m)
		table.clear(l.PuffshroomSpore)
	end

l.PuffshroomCurrent = nil
	l.PuffshroomLooting = nil
	h.Cancel("puffshrooms", q, c.Task1, "Cancelled", true)
end
end a.O=function()local c=a.cache.O if not c then c={c=b()}a.cache.O=c end return c.c end end do local function b()
const c = a.f()
const d = c.Context

const e = a.h().State
const f = a.e()
const g = a.j()
.Find

const h = a.g()
const i = h.EnabledTasks

const j = a.x().Items
const k = j.Sprout

const l = {
	["Sage green"] = 1,
	["Light grey metallic"] = 2,
	["Medium blue"] = 3,
	Alder = 4,

}

const m= {
	"Basic",
	"Rare",
	"Moon",
	"Gummy",
	"Epic+",
}

const function n(o)
	if o.Name ~= "Sprout" or not o:IsA"MeshPart"then
		return
	end

const p = o.Position
	const q = g(p)

if not q then
		return
	end

i.sprouts = true
	const r = l[o.BrickColor.Name] or 5

k[o] = {
		Rarity = r,
		RarityName = m[r],

Pos = p,
		Field = q,
	}

const s = c.Task1
	if j.SproutLooting or not s then
		return
	end

const t = j.SproutCurrent
	const u = if t then k[t] else nil
	const v = h.Priorities.sprouts

if
		s.Name ~= "sprouts" and v and v < s.Priority
		or s.Name == "sprouts" and u and r > u.Rarity
	then
		j.SproutCurrent = nil
		d.Cancelled = true
	end
end

const function o(p)
	if p.Name == "Sprout" then
		k[p] = nil
	end
end

return function()
	const p = e.sprouts_enabled or e.sprouts_plant

if p and not f.Get"sprouts1"then
		const q = workspace:FindFirstChild"Sprouts"

if q then
			f.Add("sprouts1", q.ChildAdded:Connect(n))
			f.Add("sprouts2", q.ChildRemoved:Connect(o))

for r, s in q:GetChildren() do
				n(s)
			end
		end
	elseif not p then
		table.clear(k)
		i.sprouts = nil

f.Disconnect"sprouts1"
f.Disconnect"sprouts2"
end

j.SproutCurrent = nil
	j.SproutLooting = nil

if e.sprouts_plant then
		i.sprouts = true
	end

const q = c.Task1
	h.Cancel("sprouts", i.sprouts, q, "Cancelled")

if not p and q and q.Name == "sprouts" then
		d.Cancelled = true
	end
end
end a.P=function()local c=a.cache.P if not c then c={c=b()}a.cache.P=c end return c.c end end do local function b()a.b()

const d = a.g()
const e = a.h().State

const f = a.x()
const g = f.List
const h = f.Items.Bloom

const i = a.d()
.Events
const j = getconnections(i.PoppablePlant_Spawn.OnClientEvent)[1].Function
const k = getconnections(i.PoppablePlant_Update.OnClientEvent)[1].Function
const l = getconnections(i.PoppablePlant_Remove.OnClientEvent)[1].Function

local m local n
local o

const function p(q, ...)
const r = e.blooms or e.quest_near_blooms

if r or e.face_blooms then
		h[q.ID] = {
			Position = q.Pos,
			Petals = q.Petals,
		}

if r then
			d.EnabledTasks.blooms = true
			d.CancelTask2"blooms"
end
	end

if not e.hide_blooms then
		return m(q, ...)
	end
end

const function q(...)
if not e.hide_blooms then
		return n(...)
	end
end

const function r(s, ...)
h[s] = nil
	return o(s, ...)
end

return function()
	if j and k and l then
		const s = isfunctionhooked(j)

if
			not e.blooms
			and not e.quest_near_blooms
			and not e.face_blooms
			and not e.hide_blooms
		then
			if s then
				for t, u in { j, k, l } do
					restorefunction(u)
					g[u] = nil
				end
			end

table.clear(h)
		elseif not s then
			m = hookfunction(j, newcclosure(p))
			g[j] = true

n = hookfunction(k, newcclosure(q))
			g[k] = true

o = hookfunction(l, newcclosure(r))
			g[l] = true
		end
	end
end
end a.Q=function()local c=a.cache.Q if not c then c={c=b()}a.cache.Q=c end return c.c end end do local function b()

const c= {
	{ Name = "Inspire", Icon = "2000457501", Default = true },
	{ Name = "Scratch", Icon = "1104415222", Default = true },
	{ Name = "Festive Mark", Icon = "6077288982", Default = true },

{ Name = "Blue Boost", Icon = "1442863423" },
	{ Name = "Red Boost", Icon = "1442859163" },
	{ Name = "Haste", Icon = "65867881" },
	{ Name = "Focus", Icon = "1629649299" },
	{ Name = "Melody", Icon = "253828517" },
	{ Name = "Baby Love", Icon = "1472256444" },
	{ Name = "Inflate Balloon", Icon = "8083436978" },
	{ Name = "Surprise Party", Icon = "8083943936" },
	{ Name = "Fuzz Bombs", Icon = "4889322534" },
	{ Name = "Pollen Haze", Icon = "4889470194" },
	{ Name = "Target Practice", Icon = "8173559749" },
	{ Name = "Flame Fuel", Icon = "4528208186" },
	{ Name = "Summon Frog", Icon = "4528414666" },
	{ Name = "Pollen Mark", Icon = "2499540966" },
	{ Name = "Honey Mark", Icon = "2499514197" },
	{ Name = "Mark Surge", Icon = "4528379338" },
	{ Name = "Festive Gift", Icon = "1874564120" },
	{ Name = "Inferno", Icon = "4519549299" },
	{ Name = "Triangulate", Icon = "4519523935" },
	{ Name = "Tornado", Icon = "3582519526" },
}

return c
end a.R=function()local c=a.cache.R if not c then c={c=b()}a.cache.R=c end return c.c end end do local function b()
const c= {
	["Brown Bear Morph"] = "rbxassetid://1472425802",
	["Panda Bear Morph"] = "rbxassetid://1472580249",
	["Polar Bear Morph"] = "rbxassetid://1472532912",
	["Mother Bear Morph"] = "rbxassetid://2032949183",
	["Black Bear Morph"] = "rbxassetid://1472491940",
	["Science Bear Morph"] = "rbxassetid://1489734171",
	["Gummy Bear Morph"] = "rbxassetid://1837410537",
}

return c
end a.S=function()local c=a.cache.S if not c then c={c=b()}a.cache.S=c end return c.c end end do local function b()a.b()

const d = a.g()
const e = a.h().State

const f = a.R()
const g = a.S()

const h = a.x()
const i = h.List
const j = h.Items

const k = a.d()
.Events
const l = getconnections(k.DupedTokenCreate.OnClientEvent)[1].Function
const m = getconnections(k.DupedTokenDestroy.OnClientEvent)[1].Function
const n = getconnections(k.DupedTokenCharge.OnClientEvent)[1].Function
const o = getconnections(k.DupedTokenUncharge.OnClientEvent)[1].Function

local p local q
local r
local s

const t = j.DupedIdMap
const u = j.DupedTokens
const v = j.DupedBear
const w = j.DupedSmiley

const x = {
	Bucket = v,
	Task = "dupedbear",
}

const y = {
	Bucket = w,
	Task = "dupedsmiley",
}

const z = {
	Bucket = u,
	Task = "dupedtokens",
}

const A= {
	["rbxassetid://5877939956"] = y,
}

for B, C in g do
	A[C] = x
end

const B= {}
for C, D in f do
	B[`rbxassetid://{D.Icon}`] = D.Name
	B[`http://www.roblox.com/asset/?id={D.Icon}`] = D.Name
end

const function C(D, ...)
if e.duped_tokens or e.quest_duped_tokens or e.smiley then
		const E = A[D.Icon] or z
		const F = E.Bucket

const G = E.Task
		const H = D.ID

const I = os.clock()
		const J = I + (D.EndTime - workspace.ServerTime.Value)

const K= {
			Position = D.Pos,
			Icon = D.Icon,
			Name = B[D.Icon],
			Start = I,
			End = J,
			Bucket = F,
		}

F[H] = K
		t[H] = K

const L = if E == y
			then e.smiley
			else e.duped_tokens or e.quest_duped_tokens

if L then
			d.EnabledTasks[G] = true

if E ~= z then
				task.delay(J - I - 4, function()
					d.CancelTask2(G)
				end)
			else
				d.CancelTask2(G)
			end
		end
	end

if not e.hide_duped_tokens then
		return p(D, ...)
	end
end

const function D(E, F, ...)
const G = t[E]

if G then
		t[E] = nil
		const H = G.Bucket
		H[E] = nil
	end

return q(E, F, ...)
end

const function E(F, ...)
const G = t[F]

if G and not G.ChargeStart then
		G.ChargeStart = os.clock()
	end

if not e.hide_duped_tokens then
		return r(F, ...)
	end
end

const function F(G, ...)
const H = t[G]

if H then
		H.ChargeStart = nil
	end

if not e.hide_duped_tokens then
		return s(G, ...)
	end
end

return function()
	if l and m and n and o then
		const G = isfunctionhooked(l)

const H = e.duped_tokens or e.quest_duped_tokens

if not H then
			d.EnabledTasks.dupedbear = nil
			d.EnabledTasks.dupedtokens = nil
		end

if not e.smiley then
			d.EnabledTasks.dupedsmiley = nil
		end

if not H and not e.smiley and not e.hide_duped_tokens then
			if G then
				for I, J in { l, m, n, o } do
					restorefunction(J)
					i[J] = nil
				end
			end

table.clear(t)
			table.clear(u)
			table.clear(v)
			table.clear(w)
		elseif not G then
			p = hookfunction(l, newcclosure(C))
			i[l] = true

q = hookfunction(m, newcclosure(D))
			i[m] = true

r = hookfunction(n, newcclosure(E))
			i[n] = true

s = hookfunction(o, newcclosure(F))
			i[o] = true
		end
	end
end
end a.T=function()local c=a.cache.T if not c then c={c=b()}a.cache.T=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = a.h().State
const f = a.a()
.LocalPlayer

const g = a.x()const h = g.List

const i = g.Items.Mark
const j = g.Items.PreciseMark

const k = "http://www.roblox.com/asset/?id=8173559749"
const l = a.d()
.Events

const m = getconnections(l.StationEvent.OnClientEvent)[1].Function
local n
const function o(p, q, ...)
if q == "Spawn" then
		if not e.hide_marks then
			n(p, q, ...)
		end

const r = p
const s = r.Model
		const t = r.Id

if r.Targets then
			local u = false
			for v, w in r.Targets do
				if w == f then
					u = true
					break
				end
			end

if not u then
				if e.hide_marks then
					s:Destroy()
				end
				return
			end
		end

const u = s:WaitForChild("Base", 1)
		if not u or not u:IsA"Part"or not d.Active then
			if e.hide_marks then
				s:Destroy()
			end
			return
		end

i[t] = {
			Position = u.Position,
			Radius = r.Radius,
			Model = if e.hide_marks then nil else s,
		}

const v = s:WaitForChild("Sign", 1)
		const w = if v then v:WaitForChild("FrontDecal", 1) else nil

if w and w:IsA"Decal"and d.Active and w.Texture == k then
			j[t] = true
		end

if e.hide_marks then
			s:Destroy()
		end
	else
		if q == "AnimDestroy" then
			const r = p
const s = r.Id

i[s] = nil
			j[s] = nil
		end

if q == "AnimDestroy" or not e.hide_marks then
			return n(p, q, ...)
		end
	end
end

return function()
	if m then
		if e.hide_marks then
			for p, q in i do
				if q then
					const r = q.Model
					if r then
						r:Destroy()
						q.Model = nil
					end
				end
			end
		end

const p = isfunctionhooked(m)

if
			not e.marks
			and not e.hide_marks
			and not e.smiley_marks
			and not e.scorching
		then
			if p then
				restorefunction(m)
				h[m] = nil
			end

table.clear(i)
			table.clear(j)
		elseif not p then
			n = hookfunction(m, newcclosure(o))
			h[m] = true
		end
	end
end
end a.U=function()local c=a.cache.U if not c then c={c=b()}a.cache.U=c end return c.c end end do local function b()a.b()

const d = a.h()
const e = d.OnChange
const f = d.State

const g = a.f()
const h = g.Context

const i = a.g()
const j = i.EnabledTasks

const k = a.H()
const l = a.I()
const m = a.J()
const n = a.K()
const o = a.L()
const p = a.M()
const q = a.O()
const r = a.P()

const s = a.Q()
const t = a.T()
const u = a.U()

do
	e("field", function(v)
		const w = g.Task1

if v and w and w.Name == "set_field" then
			h.Cancelled = true
		end
	end)

do
		const function v(w)
			m()
			k(w)
		end

for w, x in { "face_balloons", "face_gballoons" } do
			e(x, v)
		end

for w, x in { "face_bubbles", "face_gbubbles", "face_center", "face_direction", "face_fires" } do
			e(x, k)
		end

e("face_blooms", function(w)
			s()
			k(w)
		end)
	end
end

do
	const v = {
		"fuzzbombs",
		"combo",
		"coconuts",
		"showers",
	}

for w, x in v do
		e(x, function(y)
			if not y then
				j[x] = nil
			end
		end)
	end

const function w()
		j.interrupt = f.scorching or f.pop_star or f.gummy_star or nil
	end

const function x()
		if not f.bubbles and not f.pop_star then
			j.bubbles = nil
		end
	end

e("gummy_star", w)
	e("bubbles", x)

e("pop_star", function()
		x()
		w()
	end)

e("clouds", n)
	e("leaves", o)

const function y()
		j.overlap = f.balloons or f.marks or nil
	end

e("balloons", function()
		m()
		y()
	end)

e("marks", function()
		u()
		y()
	end)

for z, A in { "hide_marks", "smiley_marks" } do
		e(A, u)
	end

e("scorching", function()
		p()
		u()
		w()
	end)

e("xflame", p)

for z, A in { "smiley", "duped_tokens", "hide_duped_tokens" } do
		e(A, t)
	end

e("quest_duped_tokens", function()
		t()
		l(f.quest_duped_tokens)
	end)

e("blooms", function(z)
		s()
		if not z and not f.quest_near_blooms then
			j.blooms = nil
		end
	end)

e("hide_blooms", s)
end

e("sprouts_enabled", r)
e("sprouts_plant", r)

for v, w in
	{
		"puffs_enabled",
		"puffs_high_lvl_priority",
		"puffs_maintain",
		"puffs_min_lvl",
		"puffs_max_lvl",
		"puffs_min_time",
		"puffs_min_rarity",
		"puffs_fields_bl",
		"puffs_priority_fields",
	}
do
	e(w, q)
end

return true
end a.V=function()local c=a.cache.V if not c then c={c=b()}a.cache.V=c end return c.c end end do local function b()
return true
end a.W=function()local c=a.cache.W if not c then c={c=b()}a.cache.W=c end return c.c end end do local function b()
return true
end a.X=function()local c=a.cache.X if not c then c={c=b()}a.cache.X=c end return c.c end end do local function b()
const c = { "k", "M", "B", "T", "Qd", "Qn", "Sx", "Sp", "O", "N" }

const function d(e)
e = math.round(e)

if e == 0 then
		return "0"
	end

const f = math.abs(e)
	if f < 1000 then
		return tostring(e)
	end

local g = 1
	local h = 1000

while f >= h * 1000 do
		g += 1
		h *= 1000
	end

const i = if e < 0 then "-" else ""
	const j = math.floor(f / (h / 100)) / 100
	return `{i}{j}{c[g] or "?"}`
end

const function e(f)
return string.format(
		"%02i:%02i:%02i",
		f // 3600,
		(f // 60) % 60,
		math.floor(f) % 60
	)
end

return {
	FormatNum = d,
	FormatTime = e,
}
end a.Y=function()local c=a.cache.Y if not c then c={c=b()}a.cache.Y=c end return c.c end end do local function b()
const c = a.f()
const d = c.Context
const e = a.h().State
a.b()

const g = a.d()
const h = a.Y().FormatNum
const i = a.a()
.WaitWhile

const function j(k)	return (string.gsub(string.lower(k), "%s", ""))
end

const function k()
const l = j(e.windshrine_item)

for m, n in g.EggTypes do
		if
			n.DonatableToWindShrine
			and (
				j(m) == l
				or j(n.DisplayName) == l
				or j(n.PluralDisplayName) == l
			)
		then
			return m, n.DisplayName
		end
	end

return nil, nil
end

const function l(m)
const n = m.SystemTimes.WindShrine
	return if n then math.max(3600 - (workspace:GetServerTimeNow() - n), 0) else 0
end

const function m(n)
const o = l(n)
	if o > 0 then
		return o
	end

const p = k()
	const q = math.floor(e.windshrine_amount)
	const r = p and q >= 1 and (n.Eggs[p] or 0) >= q
	return if r then 0 else 30
end

const function n()
const o = c.Console
const p, q = k()
	const r = math.floor(e.windshrine_amount)

o.Status(nil, "Donating", r, q, "to Wind Shrine")
	g.Event.WindShrineDonation(p, r)
	g.Event.WindShrineTrigger()

return i(function()
		return not d.Cancelled and l(g.Cache()) <= 0
	end, 5) and not d.Cancelled
end

const function o()
	const p = g.Cache().WindShrine
	const q = c.Notify
q("Wind Shrine", `Favour: {h(if p then p.WindyFavor or 0 else 0)}`)
end

return {
	FindItem = k,
	GetCooldown = m,
	Donate = n,
	CheckFavour = o,
}
end a.Z=function()local c=a.cache.Z if not c then c={c=b()}a.cache.Z=c end return c.c end end do local function b()
const c = a.h().OnChange
const d = a.Z()

c("windshrine_check_favour", d.CheckFavour)

return true
end a._=function()local c=a.cache._ if not c then c={c=b()}a.cache._=c end return c.c end end do local function b()
return true
end a.aa=function()local c=a.cache.aa if not c then c={c=b()}a.cache.aa=c end return c.c end end do local function b()

const c = {
	["discord.com"] = true,
	["discordapp.com"] = true,
	["canary.discord.com"] = true,
	["ptb.discord.com"] = true,
}

const function d(e)
if type(e) ~= "string" then
		return false
	end

const f, g = string.match(e, "^https://([^/]+)(/.*)$")
	if not f or not c[f] then
		return false
	end

return string.match(g, "^/api/webhooks/%d+/[%w_-]+$") ~= nil
		or string.match(g, "^/api/v%d+/webhooks/%d+/[%w_-]+$") ~= nil
end

const function e(f, g, h)
if not d(g) then
		return false, "Enter a valid Discord webhook URL."
	end

if type(f) ~= "function" then
		return false, "HTTP requests are unavailable."
	end

const i, j = pcall(f, {
		Url = g,
		Method = "POST",
		Headers = { ["Content-Type"] = "application/json" },
		Body = h,
	})

if not i or type(j) ~= "table" then
		return false, "Webhook request failed."
	end

const k = j.StatusCode
	local l
if type(k) == "number" or type(k) == "string" then
		l = tonumber(k)
	end
	if not l or l ~= math.floor(l) or l < 100 or l > 599 then
		return false, "Webhook returned an invalid response."
	end

if l >= 200 and l < 300 then
		return true, nil
	end

return false, string.format("Discord returned HTTP %d.", l)
end

return {
	ValidateUrl = d,
	Send = e,
}
end a.ab=function()local c=a.cache.ab if not c then c={c=b()}a.cache.ab=c end return c.c end end do local function b()

const function c(d)
	const e = {
		{ name = "Player", value = d.Player, inline = false },
		{ name = "Uptime", value = d.Uptime, inline = true },
		{ name = "Honey", value = d.Honey or "Unavailable", inline = true },
		{ name = "Pollen", value = d.Pollen or "Unavailable", inline = true },
	}

if d.Capacity then
		table.insert(e, { name = "Capacity", value = d.Capacity, inline = true })
	end

if d.Field and d.Field ~= "" then
		table.insert(e, { name = "Field", value = d.Field, inline = true })
	end

for f, g in d.Extra or {} do
		table.insert(e, g)
	end

return {
		username = "Atlas BSS",
		avatar_url = d.Icon,
		embeds = {
			{
				author = { name = "Atlas BSS", icon_url = d.Icon },
				title = if d.Test then "Webhook Test" else "Status Update",
				description = if d.Test then "This is a test notification." else "Atlas BSS is running.",
				color = 0xE5A93B,
				fields = e,
				timestamp = d.Timestamp,
			},
		},
	}
end

const function d(e, f)
if not e or not f or #f <= #e then
		return nil
	end
	for g, h in e do
		if f[g] ~= h then
			return nil
		end
	end

const g = {}
	for h = #e + 1, #f do
		const i = f[h]
		if type(i) ~= "string" or #i > 180 or i == "" or #g >= 5 then
			break
		end
		table.insert(g, i)
	end

const h = #f - #e - #g
	if h > 0 then
		table.insert(g, "+" .. h .. " more")
	end
	return table.concat(g, "\n")
end

const function e(f)
local g = ""
	for h, i in f do
		if #g + #i > 950 then
			return `{g}\n+{#f - h + 1} more`
		end
		g = if g == "" then i else `{g}\n{i}`
	end
	return g
end

const function f(g)
	return {
		username = "Atlas BSS",
		avatar_url = g.Icon,
		embeds = {
			{
				author = { name = "Atlas BSS", icon_url = g.Icon },
				title = if g.Test then "Honey Graph Test" else "Honey Graph",
				description = if g.Minutes > 0
					then `Last {g.Minutes} minutes\n\`\`\`\n{g.Graph}\n\`\`\``
					else "Nothing measured yet, the first bar comes after a minute.",
				color = 0xE5A93B,
				fields = {
					{ name = "Average per hour", value = g.Hour, inline = true },
					{ name = "Best minute", value = g.Best, inline = true },
				},
				timestamp = g.Timestamp,
			},
		},
	}
end

return {
	Build = c,
	Completed = d,
	Lines = e,
	Graph = f,
}
end a.ac=function()local c=a.cache.ac if not c then c={c=b()}a.cache.ac=c end return c.c end end do local function b()
const function c(d, e)
if d == "rewrite.lua" or d == "hivehub.lua" then
		return `https://raw.githubusercontent.com/Chris12089/atlasbss/main/{d}`
	elseif e == "dashboard" then
		return `https://gumtune.net/{d}`
	elseif e == "dashboard_api" then
		return `https://api.gumtune.net/{d}`
	elseif e == "dashboard_websocket" then
		return `wss://api.gumtune.net/websocket/{d}`
	elseif e == "websocket" then
		return `ws://88.99.190.15:8080/{d}`
	else
		return `https://chris12089.github.io/atlas/{d}`
	end
end

const d = request or http_request
const e = a.f()

const function f(g, h)
if not e.Active then
		return nil, nil
	end

const i, j = pcall(d, g)
	if not i or not j then
		const k = e.Console
k.Error(h, j)
		return nil, nil
	end

if not j.Success or (j.StatusCode ~= 200 and j.StatusCode ~= 204) then
		const k = e.Console
k.Error(h, j.StatusCode)

const l= if j.Headers then j.Headers["Content-Type"] else nil

if not l or not l:find("text/html", 1, true) then
			warn(j.Body or j.StatusMessage)
		end

return nil, nil
	end

return j.Body, j.StatusCode
end

return {
	GetUrl = c,
	Req = f,
}
end a.ad=function()local c=a.cache.ad if not c then c={c=b()}a.cache.ad=c end return c.c end end do local function b()
const c= {
	Comforting = { "Pine Tree Forest", "Bamboo Field", "Dandelion Field" },
	Motivating = { "Rose Field", "Spider Field", "Stump Field", "Mushroom Field" },
	Satisfying = { "Pumpkin Patch", "Pineapple Patch", "Sunflower Field" },
	Refreshing = { "Coconut Field", "Strawberry Field", "Blue Flower Field" },
	Invigorating = { "Pepper Patch", "Mountain Top Field", "Cactus Field", "Clover Field" },
}

return c
end a.ae=function()local c=a.cache.ae if not c then c={c=b()}a.cache.ae=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = a.ae()

const f = a.a()
const g = f.LocalPlayer
const h = f.HttpService

const i = a.d()
const j = i.PlanterTypes

const k = a.j()
const l = k.FieldNames
const m = k.FieldColors

const n= {
	LastFields = {},
	QuestFields = {},
}

const o= {}
const p = `atlas/_planters_{g.UserId}.json`

if isfile(p) then
	const q, r = pcall(function()
		return h:JSONDecode(readfile(p))
	end)

if q and type(r) == "table" then
		const s = r.Cycle
		const t = r.CycleStarted
		const u = r.LastFields

if type(s) == "number" and type(t) == "number" then
			n.Cycle = s
			n.CycleStarted = t
		end

if type(u) == "table" then
			for v, w in u do
				if type(v) == "string" and type(w) == "string" then
					n.LastFields[v] = w
				end
			end
		end

if type(r.QuestFields) == "table" then
			for v, w in r.QuestFields do
				if type(v) == "string" and type(w) == "string" then
					n.QuestFields[v] = w
				end
			end
		end
	end
end

const function q()
	const r, s = pcall(function()
		writefile(p, h:JSONEncode(n))
	end)

if not r then
		const t = d.Notify
t("Failed to save planters", tostring(s), { Type = "error" })
	end
end

const function r(s)
for t, u in e do
		if table.find(u, s) then
			return t
		end
	end

return nil
end

const function s(t)
const u = i.GetBuffTile(`{t} Nectar`)
	if not u then
		return 0
	end

const v = u.TimerDur - (workspace:GetServerTimeNow() - u.TimerStart)
	return math.max(v, 0) / 3600
end

const function t(u, v)
const w = u.GrowthMultipliers
	const x = w.Zones[v]

if x then
		return x
	end

const y = m[v]
	const z = if y then w.Colors[y] else nil

return z or 1
end

const function u(v)
const w = i.Cache().Eggs
	const x= {}

for y, z in j do
		if v[z.DisplayName] and (w[`{y}Planter`] or 0) > 0 then
			x[y] = z
		end
	end

for y, z in i.GetPlanters() do
		x[z.Type] = nil
	end

return x
end

const function v(w)
if os.clock() < (o[w] or 0) then
		return false
	end

for x, y in i.GetPlanters() do
		if k.Find(y.Pos) == w then
			return false
		end
	end

return true
end

const function w(
	x,
	y,
	z
)
local A, B
	local C, D = 0, false

for E, F in y do
		if not l[F] or not v(F) then
			continue
		end

for G, H in x do
			local I = t(H, F)
			if z then
				I *= H.NectarMultipliers[z] or 1
			end

if I > C or I == C and H.Reusable and not D then
				A = G
				B = F
				C = I
				D = H.Reusable
			end
		end
	end

return A, B
end

const function x(y, z)
return w(u{ [y] = true }, { z })
end

return {
	State = n,
	SaveState = q,

GetNectar = r,
	GetNectarHours = s,

RetryAt = o,
	GetAvailable = u,

FindBest = w,
	FindSpecific = x,
}
end a.af=function()local c=a.cache.af if not c then c={c=b()}a.cache.af=c end return c.c end end do local function b()
return {
	BlueHQ = Vector3.new(282, 5, 83),
	RedHQ = Vector3.new(-325, 21, 197),
	GummyBearShop = Vector3.new(273, 25270, -785),
	DiamondMaskShop = Vector3.new(-337, 132, -390),
	LavaShop = Vector3.new(298, 26, 272),

["Petal Shop"] = Vector3.new(-500, 50, 450),
	EventShop = Vector3.new(-230, 16, 400),
	BasicShop = Vector3.new(77, 5, 293),
	ProShop = Vector3.new(165, 69, -155),
	Mountaintop = Vector3.new(-19, 177, -160),
	CoconutShop = Vector3.new(-140, 72, 500),
	DapperBeequipShop = Vector3.new(504, 139, -366),
	DapperPlanterShop = Vector3.new(540, 139, -325),
	BadgeBearersGuild = Vector3.new(-390, 69, -25),
	MasterRoomShop = Vector3.new(-487, 70, 1),

DigitalBeeShop = Vector3.new(-473, 61, 111),
	RoyalJellyShop = Vector3.new(-298, 52, 68),
	BasicEggShop = Vector3.new(-140, 2, 240),
	TreatShop = Vector3.new(-230, 5, 89),
}
end a.ag=function()local c=a.cache.ag if not c then c={c=b()}a.cache.ag=c end return c.c end end do local function b()
const function c(d, e, f)
local g
if d == "BluePortal" or d == "RedPortal" then
		g = 1.5
	elseif d == "BlueCannon" or d == "YellowCannon" or d == "Slingshot" then
		g = 2 + e / 90
	else
		g = 0.6 + e / 110
	end

return g * f
end

return c
end a.ah=function()local c=a.cache.ah if not c then c={c=b()}a.cache.ah=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = a.ah()

const function f(g, h)
return g.Priority < h.Priority or (g.Priority == h.Priority and g.Serial < h.Serial)
end

const function g(h, i)
	local j = i.Index

while j > 1 do
		const k = j // 2
		const l = h[k]

if not f(i, l) then
			break
		end

h[j] = l
		l.Index = j
		j = k
	end

h[j] = i
	i.Index = j
end

const function h(i)
const j = i[1]
	const k = table.remove(i)
	const l = #i

if l > 0 and k then
		local m = 1

while m * 2 <= l do
			local n = m * 2
			if n < l and f(i[n + 1], i[n]) then
				n += 1
			end

const o = i[n]
			if not f(o, k) then break end

i[m] = o
			o.Index = m
			m = n
		end

i[m] = k
		k.Index = m
	end

return j
end

const function i(
	j,
	k,
	l,
	m,
	n,
	o
)
const p= {}
	local q = m
	local r = j[q]

while r do

const s = r.Parent
		if not s then break end

const t = {
			Position = k[q],
			Label = r.Label,
		}

q = s
		r = j[q]
		p[#p + 1] = t
	end

const s = #p
	for t = 1, s // 2 do
		const u = s - t + 1
		p[t], p[u] = p[u], p[t]
	end

const t = {
		Position = n,
		Label = "",
	}

p[s + 1] = t

const u = p[1]
	if u and (u.Label ~= "" or (o and o(u.Position))) then
		const v = {
			Position = k[l],
			Label = "",
		}

table.insert(p, 1, v)
	end

return p
end

return function(
	j,
	k,
	l,
	m,
	n,
	o,
	p,
	q,
	r
)
const s = if q then q.Edges else nil
	const t = if q then q.Nodes else nil

if t and (t[l] or t[m]) then
		return nil
	end

const u = j[m]
	const v = if p and d.Humanoid then math.max(d.Humanoid.WalkSpeed, 16) else 16

const w= {
		Serial = l,
		Cost = 0,
		Heuristic = 0,
		Priority = 0,
		Index = 1,
		Label = "",
	}

const x = { w }
	const y= { [l] = w }

while #x > 0 do
		const z = h(x)
		const A = z.Serial

if A == m then
			return i(y, j, l, A, o, r)
		end

z.Index = 0
		const B = k[A]
		const C = if s then s[A] else nil

if not B then
			continue
		end

const D = j[A]
		const E = if p then p[A] else nil

for F, G in B do
			if (C and C[F]) or (t and t[F]) then
				continue
			end

const H = y[F]
			const I = j[F]

if (H and H.Index == 0) or not I then
				continue
			end

local J = (I - D).Magnitude
			if E and E[F] == G then
				J = e(G, J, v)
			end

const K = z.Cost + J

if H then
				if K >= H.Cost then
					continue
				end

H.Cost = K
				H.Priority = K + H.Heuristic
				H.Parent = A
				H.Label = G
				g(x, H)
			else
				const L = if p then 0 else (I - u).Magnitude

const M= {
					Serial = F,
					Cost = K,
					Heuristic = L,
					Priority = K + L,
					Index = #x + 1,
					Parent = A,
					Label = G,
				}

y[F] = M
				g(x, M)
			end
		end
	end

return nil
end
end a.ai=function()local c=a.cache.ai if not c then c={c=b()}a.cache.ai=c end return c.c end end do local function b()
const c = a.f()
const d = a.h()

local e = d.State.hide_decorations == true
d.Subscribe("hide_decorations", function(f)
	if f == true then
		e = true
	end
end)

const f= {
	Requires35Bees = function()
		return not (c.Bees >= 35)
	end,
	RequiresDecorationsDestroyed = function()
		return not (e or d.State.hide_decorations)
	end,
}

const function g(h, i, j)
	local k = h[i]

if not k then
		k = {}
		h[i] = k
	end

k[j] = true
end

return function(h, i)
const j= {}
	const k= {}
	const l= {}

const function m(n)
const o = l[n]
		if o ~= nil then
			return o
		end

const p = f[n]
		local q = true

if p then
			q = p()
		end

l[n] = q
		return q
	end

for n, o in h do
		if #o == 0 or not m(n) then
			continue
		end

for p, q in o do
			g(j, q.From, q.To)

if q.BothWays then
				g(j, q.To, q.From)
			end
		end
	end

for n, o in i do
		if #o > 0 and m(n) then
			for p, q in o do
				k[q] = true
			end
		end
	end

const n = if next(j) then j else nil
	const o = if next(k) then k else nil
	return if n or o then { Edges = n, Nodes = o } else nil
end
end a.aj=function()local c=a.cache.aj if not c then c={c=b()}a.cache.aj=c end return c.c end end do local function b()
const c = a.f()
const d = a.a()
.LocalPlayer

const e = a.d()
.Button
const f = a.E().WalkTo

return function(g)	const h = c.Humanoid
	const i = c.Root

const j = workspace.Toys:FindFirstChild(g)
	const k = if j then j:FindFirstChild"Platform"else nil

if not j or not k or not k:IsA"BasePart"then
		return false
	end

const l = k.Position
	const m = i.Position - l

if m:Dot(m) > 144 and not f(h, i, l, 8, true) then
		return false
	end
local n, o =e("Toys", true, d, j)
	if o == "Red" then
		return false
	end

e("Toys", nil, d, j)
	task.wait(if g == "Red Cannon" then 0.1 else 1)
	return true
end
end a.ak=function()local c=a.cache.ak if not c then c={c=b()}a.cache.ak=c end return c.c end end do local function b()
const c = a.f()
const d = a.a()
.WaitWhile
const e = a.ak()

const f = a.E()const g = f.HorizontalDistanceSquared
const h = f.Stopped
const i = f.MoveTowardFor
const j = f.WaitUntilLanded

return function(k, l, m)
if not e"Red Cannon"then
		return false
	end

const n = c.Character
	const o = c.Humanoid
	const p = c.Root

if m == 0 then

d(function()
			return g(p.Position, k) > 16
				and not h(o)
		end, l)
	else
		task.wait(l)

if h(o) then
			return false
		end

o.Jump = true
		o.Jump = false
		o.Jump = true
		o.Jump = false

if not i(o, p, k, m) then
			return false
		end

o.Jump = true
	end

return j(n, o)
end
end a.al=function()local c=a.cache.al if not c then c={c=b()}a.cache.al=c end return c.c end end do local function b()
const c = a.f()

const d = a.E()
const e = d.Stopped
const f = d.WalkTo
const g = d.Jump

const h = Vector3.new(219, 4, 125)
const i = Vector3.new(227, 4, 120)
const j = Vector3.new(219, 18, 132)

return function(k)
const l, m = c.Humanoid, c.Root
	const n = workspace.Decorations.Misc:FindFirstChild"Blue Flower 5"

if not f(l, m, if n then i else h, 2) then
		return false
	end

task.wait(0.35)
	if e(l) then return false end
	g()

if n and not f(l, m, j, 2) then
		return false
	end

return f(l, m, k, 2)
end
end a.am=function()local c=a.cache.am if not c then c={c=b()}a.cache.am=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = a.d()

const f = a.a()
.RunService.PreRender
const g = a.F().ShiftLock

const h = a.E()const i = h.HorizontalDistanceSquared
const j = h.Stopped

const k = 70
const l = 24

const m = 0.24

const n = 0.11

const o = 145

const p = 3

const q = RaycastParams.new()
q.RespectCanCollide = true

local r = 0

const function s(t, u)
return math.sqrt(i(t, u))
end

const function t()
if e.Cache().EquippedParachute ~= "Glider" then
		return nil
	end

const u = d.Humanoid
	const v = workspace.Gravity

return {
		WalkSpeed = u.WalkSpeed,
		JumpSpeed = if u.UseJumpPower then u.JumpPower else math.sqrt(2 * v * u.JumpHeight),
		Gravity = v,
		RootHeight = u.HipHeight + d.Root.Size.Y / 2,
	}
end

const function u()
	q.ExcludeInstances = { d.Character }
	q.CollisionGroup = d.Root.CollisionGroup
end

const function v(w, x)
const y = math.min(x, math.max(k - w.WalkSpeed, 0) / o)
	return k * y - o / 2 * y * y + w.WalkSpeed * (x - y)
end

const function w(x, y)
const z, A = l, x.Gravity
	return (math.sqrt(z * z + 2 * A * math.max(y, 0)) - z) / A
end

const function x(y, z, A)
const B, C, D = y.WalkSpeed, y.JumpSpeed, y.Gravity

const E = C / D
	const F = l / k
	const G = (k - B) / o

local H = m
	while true do
		const I = z - B * H
		if I <= 0 then
			return nil
		end

const J = C * H - D / 2 * H * H - A
		const K = J - I * F - 3

if K >= 0 then
			local L = math.sqrt(K / (D / 2 + F * o / 2))

if L > G then
				const M = l - F * B
				const N = v(y, G) - B * G

const O = K + F * N
				L = (math.sqrt(M * M + 2 * D * O) - M) / D
			end

const M = v(y, L)
			if M < I then
				const N = I - M

return {
					Time = H + n + N / k + L,
					OpenTime = H,
					CoastDistance = M,
					CloseHeight = J - N * F,
				}
			end

return nil
		end

if H >= E then
			return nil
		end

H = math.min(H + 0.04, E)
	end
end

const function y(z, A, B)
const C = workspace:Raycast(z + Vector3.new(0, 3, 0), Vector3.new(0, -A - B - 3, 0), q)
	return if C then Vector3.new(z.X, C.Position.Y + B, z.Z) else nil
end

const function z(A, B, C, D)
const E = Vector3.new(B.X - A.X, 0, B.Z - A.Z).Unit

if not y(B + E * 6, p, D.RootHeight) then
		return false
	end

const function F(G)
const H = D.JumpSpeed * G - D.Gravity / 2 * G * G
		return A + E * D.WalkSpeed * G + Vector3.new(0, H, 0)
	end

const G = {
		F(C.OpenTime / 2),
		F(C.OpenTime),
		B - E * C.CoastDistance + Vector3.new(0, C.CloseHeight, 0),
		B + Vector3.yAxis,
	}

const H = CFrame.lookAlong(Vector3.zero, E)
	local I = A

for J, K in G do
		if workspace:Blockcast(H + I, Vector3.new(3, 4, 3), K - I, q) then
			return false
		end

I = K
	end

return true
end

const function A(B, C, D)
const E = B.Y - C.Y + p
	const F = Vector3.new(C.X, B.Y, C.Z)
	local G, H = 0, 1

for I = 1, 4 do
		const J = (G + H) / 2
		const K = y(B:Lerp(F, J), E, D.RootHeight)

if K and B.Y - K.Y < p then
			G = J
		else
			H = J
		end
	end

return B:Lerp(F, G)
end

const function B(
	C,
	D,
	E,
	F,
	G
)
	const H = C[#C]
	if H then
		const I = H.Position
		const J = I.Y - D.Y > p
		const K = if J then s(I, D) else (D - I).Magnitude
		H.WalkTime = K / G.WalkSpeed
	end

table.insert(C, {
		Position = D,
		Usable = E,
		PathIndex = F,
		WalkTime = 0,
	})
end

const function C(D, E, F, G)
	const H = math.max(E.Y, F.Y)
	const I = math.abs(E.Y - F.Y) + p

const J = math.ceil(s(E, F) / 5)
	local K = E

for L = 1, J do
		const M = E:Lerp(F, L / J)
		const N = Vector3.new(M.X, H, M.Z)
		const O = if L == J then F else y(N, I, G.RootHeight)

if O and K.Y - O.Y > p then
			const P = A(K, O, G)

if s(K, P) > 1 then
				B(D, P, true, nil, G)
			end
		end

if L < J then
			B(D, O or M, O ~= nil, nil, G)
			K = O or K
		end
	end
end

const function D(E, F)
const G = #E
	const H= {}

const I= {
		[G] = 0,
	}

for J = G - 1, 1, -1 do
		const K = E[J]
		const L = K.Position
		local M = K.WalkTime + I[J + 1]

if K.Usable then
			const N= {}
			local O = 0

for P = J + 1, G do
				O += E[P - 1].WalkTime * F.WalkSpeed
				if O > 400 then
					break
				end

if not E[P].Usable then
					continue
				end

const Q = E[P].Position
				const R = s(L, Q)
				const S = I[P] + 0.15

if R / k + m + n + S >= M then
					continue
				end

const T = x(F, R, Q.Y - L.Y)
				if T and T.Time + S < M then
					table.insert(N, { Landing = P, TotalTime = T.Time + S, Flight = T })
				end
			end

table.sort(N, function(P, Q)
return P.TotalTime < Q.TotalTime
			end)

for P = 1, math.min(#N, 12) do
				const Q = N[P]

if z(L, E[Q.Landing].Position, Q.Flight, F) then
					M = Q.TotalTime
					H[J] = Q.Landing
					break
				end
			end
		end

I[J] = M
	end

return H
end

const function E(
	F,
	G,
	H,
	I
)
	const J = D(H, I)
	local K = 1

while K <= #H do
		const L = J[K]

if L then
			table.insert(F, { Position = H[K].Position, Label = "" })
			table.insert(F, { Position = H[L].Position, Label = "Glide" })
			K = L
		else
			K += 1
			const M = H[K]

if M and M.PathIndex then
				table.insert(F, G[M.PathIndex])
			end
		end
	end
end

const function F(G, H)
const I = t()
	if not I or I.WalkSpeed <= 0 or k <= I.WalkSpeed or os.clock() < r then
		return H
	end

u()
	const J= {}
	local K= {}

const function L(M, N)
const O = y(M, p, I.RootHeight)
		const P = O or M

B(K, P, O ~= nil, N, I)
		return P
	end

local M = L(G)

for N, O in H do
		const P = O.Label

if P == "" then
			const Q = y(O.Position, p, I.RootHeight)
			C(K, M, Q or O.Position, I)
			M = L(O.Position, N)
		elseif P == "Jump" or P == "Jump1" then
			M = L(O.Position, N)
		else
			E(J, H, K, I)
			table.insert(J, O)

K = {}
			M = L(O.Position)
		end
	end

E(J, H, K, I)
	return J
end

const function G(H, I)
const J = os.clock() + I

while not j(H) and os.clock() < J do
		if H:GetState() == Enum.HumanoidStateType.Running then
			return true
		end
		f:Wait()
	end

return false
end

const function H(I, J, K)
if (J:FindFirstChild"SteeringVelocity"~= nil) == K then
		I.Jump = false
		return true
	end

I.Jump = not I.Jump
	return false
end

const function I(J, K, L, M)
const N = K.Position
	const O = os.clock() + 1

while not j(J) and os.clock() < O and i(N, K.Position) < 36 do
		const P = K.Position
		const Q = x(M, s(P, L), L.Y - P.Y)

if Q and z(P, L, Q, M) then
			return Q
		end

const R = Vector3.new(L.X - P.X, 0, L.Z - P.Z)
		if R.Magnitude < 4 then
			break
		end

J:Move(R.Unit, false)
		f:Wait()
	end

return nil
end

const function J(
	K,
	L,
	M,
	N,
	O
)
const P = os.clock()
	const Q = P + O.Time + 2

const R = L.Position
	const S = Vector3.new(M.X - R.X, 0, M.Z - R.Z).Unit

const T = O.OpenTime
	local U, V, W, X = false, false, false, false
	h.Jump()

while os.clock() < Q do
		if j(K) then
			K.Jump = false
			return false
		end

const Y = L.Position
		const Z = Vector3.new(M.X - Y.X, 0, M.Z - Y.Z)

const _ = Z:Dot(S)
		const aa = os.clock() - P

if aa > m and K.FloorMaterial ~= Enum.Material.Air then
			break
		end

if Z.Magnitude > 1 then
			K:Move(Z.Unit, false)
		else
			K:Move(Vector3.zero, false)
		end

if not V then
			const ab = L.CFrame.LookVector:Dot(Z.Unit) > 0.97
			U = U or (aa >= T and ab)

if U then
				V = H(K, L, true)
			end
		elseif not X then
			const ab = w(N, Y.Y - M.Y)
			W = W or _ <= v(N, ab)

if W then
				X = H(K, L, false)
			end
		end

f:Wait()
	end

K.Jump = false

if not V and os.clock() - P > T + 0.5 then
		r = os.clock() + 30
	end

return G(K, 2) and h.WalkTo(K, L, M, 4, false)
end

const function aa(ab)
const K, L = d.Humanoid, d.Root
	const M = t()

if not G(K, 2) then
		return false
	end

u()
	const N = if M then I(K, L, ab, M) else nil

if not M or not N then
		return h.WalkTo(K, L, ab, 4, false)
	end

return J(K, L, ab, M, N)
end

const function ab(K)
const L, M = d.Humanoid, d.Root
	const N = t()

if not N or not g(false) or not G(L, 2) then
		return false
	end

u()
	const O = y(K, p, N.RootHeight)
	const P = if O then I(L, M, O, N) else nil

if not O or not P then
		return false
	end

return J(L, M, O, N, P) and math.abs(M.Position.Y - O.Y) < p
end

return {
	GetRoute = F,
	Glide = aa,
	GlideOnly = ab,
}
end a.an=function()local aa=a.cache.an if not aa then aa={c=b()}a.cache.an=aa end return aa.c end end do local function aa()
const ab = a.f()
const b = a.E().WalkTo
const c = a.an().GlideOnly

const d = Vector3.new(-340, 132, -378)

return {
	DiamondGlider = c,
	Diamond1 = c,
	Diamond2 = function(e)
return b(ab.Humanoid, ab.Root, d, 5) and c(e)
	end,
	Diamond3 = c,
}
end a.ao=function()local ab=a.cache.ao if not ab then ab={c=aa()}a.cache.ao=ab end return ab.c end end do local function aa()
const ab = a.f()
const b = Vector3.new(0, 0, 2)

const c = a.E()
const d = c.Stopped
const e = c.MoveTowardFor
const f = c.Jump
const g = c.WaitUntilLanded

const function h(i)
task.wait(0.5)
	return g(ab.Character, ab.Humanoid)
end

const function i(j)
task.wait(0.2)
	const k, l = ab.Humanoid, ab.Root
	return e(k, l, j, 0.2) and e(k, l, j + b, 0.2)
end

const function j(k)
const l, m, n = ab.Character, ab.Humanoid, ab.Root
	task.wait(0.25)

if d(m) then
		return false
	end

f()
	return e(m, n, k, 1) and g(l, m)
end

return {
	DropWait = h,
	TunnelBearDrop = i,
	Night = j,
}
end a.ap=function()local ab=a.cache.ap if not ab then ab={c=aa()}a.cache.ap=ab end return ab.c end end do local function aa()
const ab = a.f()

const b = a.a()
const c = b.RunService
const d = b.LocalPlayer

const e = a.E()
const f = e.Stopped
const g = e.Jump

const function h(i)
ab.Humanoid.Health = 0
	d.CharacterAdded:Wait()

task.wait(1)
	return not f(ab.Humanoid)
end

const function i(j, k)
const l, m = ab.Humanoid, ab.Root
	const n, o, p = j.X, j.Y, j.Z + (if k then 10 else 0)
	const q = os.clock() + 2

while not f(l) and os.clock() < q do
		const r = m.Position
		const s = math.abs(r.Y - o)

const t = n - r.X
		const u = p - r.Z
		const v = t * t + u * u

if
			k and s < 2 and l:GetState() == Enum.HumanoidStateType.Landed
			or not k and v < 16
		then
			return true
		end

if k or s > 2 then
			g()
		end

l:Move(Vector3.new(t, 0, u).Unit, false)
		c.PreRender:Wait()
	end

return false
end

const function j(k)
return i(k, false)
end

const function k(l)
return i(l, true)
end

return {
	Reset = h,
	MultiJump = j,
	CoconutJump = k,
}
end a.aq=function()local ab=a.cache.aq if not ab then ab={c=aa()}a.cache.aq=ab end return ab.c end end do local function aa()
const ab = a.al()
const b = a.ak()

const c= {
	KingBeetle = a.am(),
	Glide = a.an().Glide,
}

const d = {
a.ao(),
a.ap(),
a.aq(),
}

for e, f in d do
	for g, h in f do
		c[g] = h
	end
end

const e= {
	BluePortal = "Blue Portal",
	RedPortal = "Red Portal",
	BlueCannon = "Blue Cannon",
	YellowCannon = "Yellow Cannon",
	Slingshot = "Slingshot",
}

const f= {
	["20BeeGate"] = { Delay = 0.6, Duration = 5 },
	["Badge Guild"] = { Delay = 0.95, Duration = 4.7 },
	["Bamboo Field"] = { Delay = 1.25, Duration = 2 },
	["Blue Flower Field"] = { Delay = 0.7, Duration = 3.3 },
	["Blue HQ"] = { Delay = 0.4, Duration = 4.4 },
	["Brown Bear"] = { Delay = 1.4, Duration = 6 },
	["Cactus Field"] = { Delay = 0.95, Duration = 2.7 },
	["Clover Field"] = { Delay = 0.5, Duration = 4 },
	["Honey Bee"] = { Delay = 1.15, Duration = 6 },
	["Mountain Top Field"] = { Delay = 2.25, Duration = 0 },
	["Mythic Meteor Shower"] = { Delay = 0.95, Duration = 6 },
	["Pine Tree Forest"] = { Delay = 0.925, Duration = 5 },
	["Pineapple Patch"] = { Delay = 1.85, Duration = 3 },
	["Polar Bear"] = { Delay = 1.2, Duration = 1.4 },
	["Pumpkin Patch"] = { Delay = 0.95, Duration = 3.5 },
	["Rose Field"] = { Delay = 0.55, Duration = 3 },
	["Spider Field"] = { Delay = 0.9, Duration = 0.3 },
	["Star Hall"] = { Delay = 0.75, Duration = 4.15 },
	["Strawberry Field"] = { Delay = 0.7, Duration = 1.8 },
	["Stump Field"] = { Delay = 1.85, Duration = 5.4 },
	["Treat Dispenser"] = { Delay = 1.6, Duration = 2.3 },
}

return function(g, h)
const i = c[g]
	if i then
		return i(h)
	end

const j = f[g]
	if j then
		return ab(h, j.Delay, j.Duration)
	end

const k = e[g]
	if k then
		return b(k)
	end

return nil
end
end a.ar=function()local ab=a.cache.ar if not ab then ab={c=aa()}a.cache.ar=ab end return ab.c end end do local function aa()a.b()

const function b(c)

const d = #c
	if d == 0 then return nil end

if d == 1 then
		return { Entry = c[1], Axis = "X" }
	end

const e = c[1].Position
	local f, g = e, e

for h = 2, d do
		const i = c[h].Position
		f = f:Min(i)
		g = g:Max(i)
	end

const h = g - f
	const i= if h.X >= h.Y and h.X >= h.Z then "X" elseif h.Y >= h.Z then "Y" else "Z"

table.sort(c, function(j, k)
		return j.Position[i] < k.Position[i]
	end)

const j = (d + 1) // 2
	const k= {}
	const l= {}

table.move(c, 1, j - 1, 1, k)
	table.move(c, j + 1, d, 1, l)

return {
		Entry = c[j],
		Axis = i,
		Left = b(k),
		Right = b(l),
	}
end

const function c(
	d,
	e,
	f,
	g,
	h,
	i
)
const j, k = d.Entry, d.Axis
	local l, m = d.Left, d.Right

const n= (e )[k] - (j ).Position[k]
	const o = n * n

if n > 0 then
		l, m = m, l
	end

if l then
		f, g = c(l, e, f, g, h, i)
	end

if not (o <= g) then
		return f, g
	end

const p = j.Position - e
	const q = p:Dot(p)
	if
		q < g
		and not (i and i[j.Id])
		and not (h and workspace:Raycast(e, p, h))
	then
		f, g = j.Id, q
	end

if m and o <= g then
		return c(m, e, f, g, h, i)
	end

return f, g
end

return function(d)
	const e= {}
	for f, g in d do
		e[#e + 1] = { Id = f, Position = g }
	end

const f = b(e)
	return function(g, h, i, j)
if not f then
			return nil
		end

const k = h or math.huge
		return (c(f, g, nil, k * k, i, j))
	end
end
end a.as=function()local ab=a.cache.as if not ab then ab={c=aa()}a.cache.as=ab end return ab.c end end do local function aa()
return {
	[1] = Vector3.new(47, 30, 479),
	[2] = Vector3.new(47, 30, 492),
	[3] = Vector3.new(47, 30, 505),
	[4] = Vector3.new(47, 30, 518),
	[5] = Vector3.new(47, 30, 531),
	[6] = Vector3.new(47, 30, 544),
	[7] = Vector3.new(47, 30, 557),
	[8] = Vector3.new(60, 30, 479),
	[9] = Vector3.new(60, 30, 492),
	[10] = Vector3.new(60, 30, 505),
	[11] = Vector3.new(60, 30, 518),
	[12] = Vector3.new(60, 30, 531),
	[13] = Vector3.new(60, 30, 544),
	[14] = Vector3.new(60, 30, 557),
	[15] = Vector3.new(73, 30, 479),
	[16] = Vector3.new(73, 30, 492),
	[17] = Vector3.new(73, 30, 505),
	[18] = Vector3.new(73, 30, 518),
	[19] = Vector3.new(73, 30, 531),
	[20] = Vector3.new(73, 30, 544),
	[21] = Vector3.new(73, 30, 557),
	[22] = Vector3.new(86, 30, 479),
	[23] = Vector3.new(86, 30, 492),
	[24] = Vector3.new(86, 30, 505),
	[25] = Vector3.new(86, 30, 518),
	[26] = Vector3.new(86, 30, 531),
	[27] = Vector3.new(86, 30, 544),
	[28] = Vector3.new(86, 30, 557),
	[31] = Vector3.new(99, 30, 505),
	[32] = Vector3.new(99, 30, 518),
	[33] = Vector3.new(99, 30, 531),
	[34] = Vector3.new(99, 30, 544),
	[35] = Vector3.new(99, 30, 557),
	[38] = Vector3.new(112, 30, 505),
	[39] = Vector3.new(112, 30, 518),
	[40] = Vector3.new(112, 30, 531),
	[41] = Vector3.new(112, 30, 544),
	[42] = Vector3.new(112, 30, 557),
	[43] = Vector3.new(89, 18, -61),
	[44] = Vector3.new(89, 18, -48),
	[45] = Vector3.new(89, 18, -35),
	[46] = Vector3.new(89, 18, -22),
	[47] = Vector3.new(89, 18, -9),
	[48] = Vector3.new(89, 18, 4),
	[49] = Vector3.new(102, 18, -61),
	[50] = Vector3.new(102, 18, -48),
	[51] = Vector3.new(102, 18, -35),
	[52] = Vector3.new(102, 18, -22),
	[53] = Vector3.new(102, 18, -9),
	[54] = Vector3.new(102, 18, 4),
	[55] = Vector3.new(115, 18, -61),
	[56] = Vector3.new(115, 18, -48),
	[57] = Vector3.new(115, 18, -35),
	[58] = Vector3.new(115, 18, -22),
	[59] = Vector3.new(115, 18, -9),
	[60] = Vector3.new(115, 18, 4),
	[61] = Vector3.new(128, 18, -61),
	[62] = Vector3.new(128, 18, -48),
	[63] = Vector3.new(128, 18, -35),
	[64] = Vector3.new(128, 18, -22),
	[65] = Vector3.new(128, 18, -9),
	[66] = Vector3.new(128, 18, 4),
	[67] = Vector3.new(141, 18, -61),
	[68] = Vector3.new(141, 18, -48),
	[69] = Vector3.new(141, 18, -35),
	[70] = Vector3.new(141, 18, -22),
	[71] = Vector3.new(141, 18, -9),
	[72] = Vector3.new(141, 18, 4),
	[73] = Vector3.new(154, 18, -61),
	[74] = Vector3.new(154, 18, -48),
	[75] = Vector3.new(154, 18, -35),
	[76] = Vector3.new(154, 18, -22),
	[77] = Vector3.new(154, 18, -9),
	[78] = Vector3.new(154, 18, 4),
	[79] = Vector3.new(167, 18, -61),
	[80] = Vector3.new(167, 18, -48),
	[81] = Vector3.new(167, 18, -35),
	[82] = Vector3.new(167, 18, -22),
	[83] = Vector3.new(167, 18, -9),
	[84] = Vector3.new(167, 18, 4),
	[85] = Vector3.new(180, 18, -61),
	[86] = Vector3.new(180, 18, -48),
	[87] = Vector3.new(180, 18, -35),
	[88] = Vector3.new(180, 18, -22),
	[89] = Vector3.new(180, 18, -9),
	[90] = Vector3.new(180, 18, 4),
	[91] = Vector3.new(193, 18, -61),
	[92] = Vector3.new(193, 18, -48),
	[93] = Vector3.new(193, 18, -35),
	[94] = Vector3.new(193, 18, -22),
	[95] = Vector3.new(193, 18, -9),
	[96] = Vector3.new(193, 18, 4),
	[97] = Vector3.new(206, 18, -61),
	[98] = Vector3.new(206, 18, -48),
	[99] = Vector3.new(206, 18, -35),
	[100] = Vector3.new(206, 18, -22),
	[101] = Vector3.new(206, 18, -9),
	[102] = Vector3.new(206, 18, 4),
	[103] = Vector3.new(29, 18, -48),
	[104] = Vector3.new(29, 18, -35),
	[105] = Vector3.new(29, 18, -22),
	[106] = Vector3.new(29, 18, -9),
	[107] = Vector3.new(29, 18, 4),
	[108] = Vector3.new(29, 18, 17),
	[109] = Vector3.new(29, 18, 30),
	[110] = Vector3.new(29, 18, 43),
	[112] = Vector3.new(42, 18, -48),
	[113] = Vector3.new(42, 18, -35),
	[114] = Vector3.new(42, 18, -22),
	[115] = Vector3.new(42, 18, -9),
	[116] = Vector3.new(42, 18, 4),
	[117] = Vector3.new(42, 18, 17),
	[118] = Vector3.new(42, 18, 30),
	[119] = Vector3.new(42, 18, 43),
	[121] = Vector3.new(55, 18, -48),
	[122] = Vector3.new(55, 18, -35),
	[123] = Vector3.new(55, 18, -22),
	[124] = Vector3.new(55, 18, -9),
	[125] = Vector3.new(55, 18, 4),
	[126] = Vector3.new(55, 18, 17),
	[127] = Vector3.new(55, 18, 30),
	[128] = Vector3.new(55, 18, 43),
	[130] = Vector3.new(68, 18, -48),
	[131] = Vector3.new(68, 18, -35),
	[132] = Vector3.new(68, 18, -22),
	[133] = Vector3.new(68, 18, -9),
	[134] = Vector3.new(68, 18, 4),
	[135] = Vector3.new(68, 18, 17),
	[136] = Vector3.new(68, 18, 30),
	[137] = Vector3.new(68, 18, 43),
	[139] = Vector3.new(81, 18, -48),
	[140] = Vector3.new(81, 18, -35),
	[141] = Vector3.new(81, 18, -22),
	[142] = Vector3.new(81, 18, -9),
	[143] = Vector3.new(81, 18, 4),
	[144] = Vector3.new(82, 18, 8),
	[146] = Vector3.new(81, 18, 43),
	[147] = Vector3.new(81, 18, 56),
	[148] = Vector3.new(-132, 18, 4),
	[149] = Vector3.new(-132, 18, 17),
	[151] = Vector3.new(-132, 18, 43),
	[152] = Vector3.new(-132, 18, 56),
	[153] = Vector3.new(-119, 18, 4),
	[154] = Vector3.new(-119, 18, 17),
	[155] = Vector3.new(-119, 18, 30),
	[156] = Vector3.new(-119, 18, 43),
	[157] = Vector3.new(-119, 18, 56),
	[158] = Vector3.new(-106, 18, 4),
	[159] = Vector3.new(-106, 18, 17),
	[160] = Vector3.new(-106, 18, 30),
	[161] = Vector3.new(-106, 18, 43),
	[162] = Vector3.new(-106, 18, 56),
	[163] = Vector3.new(169, 18, 20),
	[164] = Vector3.new(169, 18, 33),
	[165] = Vector3.new(169, 18, 46),
	[166] = Vector3.new(169, 18, 59),
	[167] = Vector3.new(182, 18, 20),
	[168] = Vector3.new(182, 18, 33),
	[169] = Vector3.new(182, 18, 46),
	[171] = Vector3.new(195, 18, 20),
	[172] = Vector3.new(195, 18, 33),
	[173] = Vector3.new(195, 18, 46),
	[174] = Vector3.new(195, 18, 59),
	[176] = Vector3.new(92, 34, 36),
	[177] = Vector3.new(92, 34, 49),
	[178] = Vector3.new(92, 34, 62),
	[179] = Vector3.new(105, 34, 23),
	[180] = Vector3.new(105, 34, 36),
	[181] = Vector3.new(105, 34, 49),
	[182] = Vector3.new(105, 34, 62),
	[183] = Vector3.new(118, 34, 23),
	[184] = Vector3.new(118, 34, 36),
	[185] = Vector3.new(118, 34, 49),
	[186] = Vector3.new(118, 34, 62),
	[188] = Vector3.new(131, 34, 36),
	[189] = Vector3.new(131, 34, 49),
	[190] = Vector3.new(131, 34, 62),
	[192] = Vector3.new(144, 34, 36),
	[193] = Vector3.new(144, 34, 49),
	[194] = Vector3.new(144, 34, 62),
	[195] = Vector3.new(157, 34, 23),
	[196] = Vector3.new(157, 34, 36),
	[197] = Vector3.new(157, 34, 49),
	[198] = Vector3.new(157, 34, 62),
	[199] = Vector3.new(121, 2, 149),
	[200] = Vector3.new(121, 2, 162),
	[201] = Vector3.new(121, 2, 175),
	[202] = Vector3.new(121, 2, 188),
	[203] = Vector3.new(121, 2, 201),
	[204] = Vector3.new(121, 2, 214),
	[205] = Vector3.new(121, 2, 227),
	[206] = Vector3.new(121, 2, 240),
	[207] = Vector3.new(134, 2, 149),
	[208] = Vector3.new(134, 2, 162),
	[209] = Vector3.new(134, 2, 175),
	[210] = Vector3.new(134, 2, 188),
	[211] = Vector3.new(134, 2, 201),
	[212] = Vector3.new(134, 2, 214),
	[213] = Vector3.new(134, 2, 227),
	[214] = Vector3.new(134, 2, 240),
	[215] = Vector3.new(147, 2, 149),
	[216] = Vector3.new(147, 2, 162),
	[217] = Vector3.new(147, 2, 175),
	[218] = Vector3.new(147, 2, 188),
	[219] = Vector3.new(147, 2, 201),
	[220] = Vector3.new(147, 2, 214),
	[221] = Vector3.new(147, 2, 227),
	[222] = Vector3.new(147, 2, 240),
	[223] = Vector3.new(160, 2, 149),
	[224] = Vector3.new(160, 2, 162),
	[225] = Vector3.new(160, 2, 175),
	[226] = Vector3.new(160, 2, 188),
	[227] = Vector3.new(160, 2, 201),
	[228] = Vector3.new(160, 2, 214),
	[229] = Vector3.new(160, 2, 227),
	[230] = Vector3.new(160, 2, 240),
	[231] = Vector3.new(173, 2, 149),
	[232] = Vector3.new(173, 2, 162),
	[233] = Vector3.new(173, 2, 175),
	[234] = Vector3.new(173, 2, 188),
	[235] = Vector3.new(173, 2, 201),
	[236] = Vector3.new(173, 2, 214),
	[237] = Vector3.new(173, 2, 227),
	[238] = Vector3.new(173, 2, 240),
	[239] = Vector3.new(186, 2, 149),
	[240] = Vector3.new(186, 2, 162),
	[241] = Vector3.new(186, 2, 175),
	[242] = Vector3.new(186, 2, 188),
	[243] = Vector3.new(186, 2, 201),
	[244] = Vector3.new(186, 2, 214),
	[245] = Vector3.new(186, 2, 227),
	[246] = Vector3.new(186, 2, 240),
	[247] = Vector3.new(199, 2, 149),
	[248] = Vector3.new(199, 2, 162),
	[249] = Vector3.new(199, 2, 175),
	[250] = Vector3.new(199, 2, 188),
	[251] = Vector3.new(199, 2, 201),
	[252] = Vector3.new(199, 2, 214),
	[253] = Vector3.new(199, 2, 227),
	[254] = Vector3.new(199, 2, 240),
	[255] = Vector3.new(212, 2, 149),
	[256] = Vector3.new(212, 2, 162),
	[257] = Vector3.new(212, 2, 175),
	[258] = Vector3.new(212, 2, 188),
	[259] = Vector3.new(212, 2, 201),
	[260] = Vector3.new(212, 2, 214),
	[261] = Vector3.new(212, 2, 227),
	[262] = Vector3.new(212, 2, 240),
	[263] = Vector3.new(225, 2, 149),
	[264] = Vector3.new(225, 2, 162),
	[265] = Vector3.new(225, 2, 175),
	[266] = Vector3.new(225, 2, 188),
	[267] = Vector3.new(225, 2, 201),
	[268] = Vector3.new(225, 2, 214),
	[269] = Vector3.new(225, 2, 227),
	[270] = Vector3.new(225, 2, 240),
	[271] = Vector3.new(238, 2, 149),
	[272] = Vector3.new(238, 2, 162),
	[273] = Vector3.new(238, 2, 175),
	[274] = Vector3.new(238, 2, 188),
	[275] = Vector3.new(238, 2, 201),
	[276] = Vector3.new(238, 2, 214),
	[277] = Vector3.new(238, 2, 227),
	[278] = Vector3.new(238, 2, 240),
	[279] = Vector3.new(29, 2, 68),
	[280] = Vector3.new(29, 2, 81),
	[281] = Vector3.new(29, 2, 94),
	[282] = Vector3.new(29, 2, 107),
	[283] = Vector3.new(29, 2, 120),
	[284] = Vector3.new(42, 2, 68),
	[285] = Vector3.new(42, 2, 81),
	[286] = Vector3.new(42, 2, 94),
	[287] = Vector3.new(42, 2, 107),
	[288] = Vector3.new(42, 2, 120),
	[289] = Vector3.new(55, 2, 68),
	[290] = Vector3.new(55, 2, 81),
	[291] = Vector3.new(55, 2, 94),
	[292] = Vector3.new(55, 2, 107),
	[293] = Vector3.new(55, 2, 120),
	[294] = Vector3.new(68, 2, 68),
	[295] = Vector3.new(68, 2, 81),
	[296] = Vector3.new(68, 2, 94),
	[297] = Vector3.new(68, 2, 107),
	[298] = Vector3.new(68, 2, 120),
	[299] = Vector3.new(81, 2, 68),
	[300] = Vector3.new(81, 2, 81),
	[301] = Vector3.new(81, 2, 94),
	[302] = Vector3.new(81, 2, 107),
	[303] = Vector3.new(81, 2, 120),
	[304] = Vector3.new(94, 2, 68),
	[305] = Vector3.new(94, 2, 81),
	[306] = Vector3.new(94, 2, 94),
	[307] = Vector3.new(94, 2, 107),
	[308] = Vector3.new(94, 2, 120),
	[309] = Vector3.new(107, 2, 68),
	[310] = Vector3.new(107, 2, 81),
	[311] = Vector3.new(107, 2, 94),
	[312] = Vector3.new(107, 2, 107),
	[313] = Vector3.new(107, 2, 120),
	[314] = Vector3.new(120, 2, 68),
	[315] = Vector3.new(120, 2, 81),
	[316] = Vector3.new(120, 2, 94),
	[317] = Vector3.new(120, 2, 107),
	[318] = Vector3.new(120, 2, 120),
	[319] = Vector3.new(133, 2, 68),
	[320] = Vector3.new(133, 2, 81),
	[321] = Vector3.new(133, 2, 94),
	[322] = Vector3.new(133, 2, 107),
	[323] = Vector3.new(133, 2, 120),
	[324] = Vector3.new(146, 2, 68),
	[325] = Vector3.new(146, 2, 81),
	[326] = Vector3.new(146, 2, 94),
	[327] = Vector3.new(146, 2, 107),
	[328] = Vector3.new(146, 2, 120),
	[329] = Vector3.new(159, 2, 68),
	[330] = Vector3.new(159, 2, 81),
	[331] = Vector3.new(159, 2, 94),
	[332] = Vector3.new(159, 2, 107),
	[333] = Vector3.new(159, 2, 120),
	[334] = Vector3.new(172, 2, 68),
	[335] = Vector3.new(172, 2, 81),
	[336] = Vector3.new(172, 2, 94),
	[337] = Vector3.new(172, 2, 107),
	[338] = Vector3.new(172, 2, 120),
	[339] = Vector3.new(185, 2, 68),
	[340] = Vector3.new(185, 2, 81),
	[341] = Vector3.new(185, 2, 94),
	[342] = Vector3.new(185, 2, 107),
	[343] = Vector3.new(185, 2, 120),
	[344] = Vector3.new(198, 2, 68),
	[345] = Vector3.new(198, 2, 81),
	[346] = Vector3.new(198, 2, 94),
	[347] = Vector3.new(198, 2, 107),
	[348] = Vector3.new(198, 2, 120),
	[349] = Vector3.new(211, 2, 68),
	[350] = Vector3.new(211, 2, 81),
	[351] = Vector3.new(211, 2, 94),
	[352] = Vector3.new(211, 2, 107),
	[353] = Vector3.new(211, 2, 120),
	[354] = Vector3.new(224, 2, 68),
	[355] = Vector3.new(224, 2, 81),
	[356] = Vector3.new(224, 2, 94),
	[357] = Vector3.new(224, 2, 107),
	[358] = Vector3.new(224, 2, 120),
	[359] = Vector3.new(237, 2, 68),
	[360] = Vector3.new(237, 2, 81),
	[361] = Vector3.new(237, 2, 94),
	[362] = Vector3.new(237, 2, 107),
	[363] = Vector3.new(237, 2, 120),
	[364] = Vector3.new(272, 2, 82),
	[365] = Vector3.new(272, 2, 95),
	[366] = Vector3.new(272, 2, 108),
	[367] = Vector3.new(272, 2, 121),
	[368] = Vector3.new(285, 2, 82),
	[369] = Vector3.new(285, 2, 95),
	[370] = Vector3.new(285, 2, 108),
	[371] = Vector3.new(285, 2, 121),
	[372] = Vector3.new(298, 2, 82),
	[373] = Vector3.new(298, 2, 95),
	[374] = Vector3.new(298, 2, 108),
	[375] = Vector3.new(298, 2, 121),
	[376] = Vector3.new(311, 2, 82),
	[377] = Vector3.new(311, 2, 95),
	[378] = Vector3.new(311, 2, 108),
	[379] = Vector3.new(311, 2, 121),
	[380] = Vector3.new(324, 2, 82),
	[381] = Vector3.new(324, 2, 95),
	[382] = Vector3.new(324, 2, 108),
	[383] = Vector3.new(324, 2, 121),
	[384] = Vector3.new(337, 2, 82),
	[385] = Vector3.new(337, 2, 95),
	[386] = Vector3.new(337, 2, 108),
	[387] = Vector3.new(337, 2, 121),
	[388] = Vector3.new(287, 56, 63),
	[389] = Vector3.new(287, 56, 76),
	[390] = Vector3.new(287, 56, 89),
	[391] = Vector3.new(300, 56, 63),
	[392] = Vector3.new(300, 56, 76),
	[393] = Vector3.new(300, 56, 89),
	[394] = Vector3.new(313, 56, 63),
	[395] = Vector3.new(313, 56, 76),
	[396] = Vector3.new(313, 56, 89),
	[397] = Vector3.new(326, 56, 63),
	[398] = Vector3.new(326, 56, 76),
	[399] = Vector3.new(326, 56, 89),
	[400] = Vector3.new(-372, 66, -214),
	[401] = Vector3.new(-372, 66, -201),
	[402] = Vector3.new(-372, 66, -188),
	[403] = Vector3.new(-372, 66, -175),
	[404] = Vector3.new(-372, 66, -162),
	[405] = Vector3.new(-372, 66, -149),
	[406] = Vector3.new(-372, 66, -136),
	[407] = Vector3.new(-372, 66, -123),
	[408] = Vector3.new(-372, 66, -110),
	[409] = Vector3.new(-372, 66, -97),
	[410] = Vector3.new(-372, 66, -84),
	[411] = Vector3.new(-372, 66, -71),
	[412] = Vector3.new(-359, 66, -214),
	[413] = Vector3.new(-359, 66, -201),
	[414] = Vector3.new(-359, 66, -188),
	[415] = Vector3.new(-359, 66, -175),
	[416] = Vector3.new(-359, 66, -162),
	[417] = Vector3.new(-359, 66, -149),
	[418] = Vector3.new(-359, 66, -136),
	[419] = Vector3.new(-359, 66, -123),
	[420] = Vector3.new(-359, 66, -110),
	[421] = Vector3.new(-359, 66, -97),
	[422] = Vector3.new(-359, 66, -84),
	[423] = Vector3.new(-359, 66, -71),
	[424] = Vector3.new(-346, 66, -214),
	[425] = Vector3.new(-346, 66, -201),
	[426] = Vector3.new(-346, 66, -188),
	[427] = Vector3.new(-346, 66, -175),
	[428] = Vector3.new(-346, 66, -162),
	[429] = Vector3.new(-346, 66, -149),
	[430] = Vector3.new(-346, 66, -136),
	[431] = Vector3.new(-346, 66, -123),
	[432] = Vector3.new(-346, 66, -110),
	[433] = Vector3.new(-346, 66, -97),
	[434] = Vector3.new(-346, 66, -84),
	[435] = Vector3.new(-346, 66, -71),
	[436] = Vector3.new(-333, 66, -214),
	[437] = Vector3.new(-333, 66, -201),
	[438] = Vector3.new(-333, 66, -188),
	[439] = Vector3.new(-333, 66, -175),
	[440] = Vector3.new(-333, 66, -162),
	[441] = Vector3.new(-333, 66, -149),
	[442] = Vector3.new(-333, 66, -136),
	[443] = Vector3.new(-333, 66, -123),
	[444] = Vector3.new(-333, 66, -110),
	[445] = Vector3.new(-333, 66, -97),
	[446] = Vector3.new(-333, 66, -84),
	[447] = Vector3.new(-333, 66, -71),
	[448] = Vector3.new(-320, 66, -214),
	[449] = Vector3.new(-320, 66, -201),
	[450] = Vector3.new(-320, 66, -188),
	[451] = Vector3.new(-320, 66, -175),
	[452] = Vector3.new(-320, 66, -162),
	[453] = Vector3.new(-320, 66, -149),
	[454] = Vector3.new(-320, 66, -136),
	[455] = Vector3.new(-320, 66, -123),
	[456] = Vector3.new(-320, 66, -110),
	[457] = Vector3.new(-320, 66, -97),
	[458] = Vector3.new(-320, 66, -84),
	[459] = Vector3.new(-320, 66, -71),
	[460] = Vector3.new(-307, 66, -214),
	[461] = Vector3.new(-307, 66, -201),
	[462] = Vector3.new(-307, 66, -188),
	[463] = Vector3.new(-307, 66, -175),
	[464] = Vector3.new(-307, 66, -162),
	[465] = Vector3.new(-307, 66, -149),
	[466] = Vector3.new(-307, 66, -136),
	[467] = Vector3.new(-307, 66, -123),
	[468] = Vector3.new(-307, 66, -110),
	[469] = Vector3.new(-307, 66, -97),
	[470] = Vector3.new(-307, 66, -84),
	[471] = Vector3.new(-307, 66, -71),
	[472] = Vector3.new(-294, 66, -214),
	[473] = Vector3.new(-294, 66, -201),
	[474] = Vector3.new(-294, 66, -188),
	[475] = Vector3.new(-294, 66, -175),
	[476] = Vector3.new(-294, 66, -162),
	[477] = Vector3.new(-294, 66, -149),
	[478] = Vector3.new(-294, 66, -136),
	[479] = Vector3.new(-294, 66, -123),
	[480] = Vector3.new(-294, 66, -110),
	[481] = Vector3.new(-294, 66, -97),
	[482] = Vector3.new(-294, 66, -84),
	[483] = Vector3.new(-294, 66, -71),
	[484] = Vector3.new(-281, 66, -214),
	[485] = Vector3.new(-281, 66, -201),
	[486] = Vector3.new(-281, 66, -188),
	[487] = Vector3.new(-281, 66, -175),
	[488] = Vector3.new(-281, 66, -162),
	[489] = Vector3.new(-281, 66, -149),
	[490] = Vector3.new(-281, 66, -136),
	[491] = Vector3.new(-281, 66, -123),
	[492] = Vector3.new(-281, 66, -110),
	[493] = Vector3.new(-281, 66, -97),
	[494] = Vector3.new(-281, 66, -84),
	[495] = Vector3.new(-281, 66, -71),
	[496] = Vector3.new(-268, 66, -214),
	[497] = Vector3.new(-268, 66, -201),
	[498] = Vector3.new(-268, 66, -188),
	[499] = Vector3.new(-268, 66, -175),
	[500] = Vector3.new(-268, 66, -162),
	[501] = Vector3.new(-268, 66, -149),
	[502] = Vector3.new(-268, 66, -136),
	[503] = Vector3.new(-268, 66, -123),
	[504] = Vector3.new(-268, 66, -110),
	[505] = Vector3.new(-268, 66, -97),
	[506] = Vector3.new(-268, 66, -84),
	[507] = Vector3.new(-268, 66, -71),
	[509] = Vector3.new(-255, 66, -201),
	[510] = Vector3.new(-255, 66, -188),
	[511] = Vector3.new(-255, 66, -175),
	[512] = Vector3.new(-255, 66, -162),
	[514] = Vector3.new(-255, 66, -136),
	[515] = Vector3.new(-255, 66, -123),
	[516] = Vector3.new(-255, 66, -110),
	[517] = Vector3.new(-255, 66, -97),
	[518] = Vector3.new(-255, 66, -84),
	[519] = Vector3.new(-255, 66, -71),
	[520] = Vector3.new(-242, 66, -214),
	[521] = Vector3.new(-242, 66, -201),
	[522] = Vector3.new(-242, 66, -188),
	[523] = Vector3.new(-242, 66, -175),
	[524] = Vector3.new(-242, 66, -162),
	[525] = Vector3.new(-242, 66, -149),
	[526] = Vector3.new(-242, 66, -136),
	[527] = Vector3.new(-242, 66, -123),
	[528] = Vector3.new(-242, 66, -110),
	[529] = Vector3.new(-242, 66, -97),
	[530] = Vector3.new(-242, 66, -84),
	[531] = Vector3.new(-242, 66, -71),
	[532] = Vector3.new(-229, 66, -214),
	[533] = Vector3.new(-229, 66, -201),
	[534] = Vector3.new(-229, 66, -188),
	[535] = Vector3.new(-229, 66, -175),
	[536] = Vector3.new(-229, 66, -162),
	[537] = Vector3.new(-229, 66, -149),
	[538] = Vector3.new(-229, 66, -136),
	[539] = Vector3.new(-229, 66, -123),
	[540] = Vector3.new(-229, 66, -110),
	[541] = Vector3.new(-229, 66, -97),
	[542] = Vector3.new(-229, 66, -84),
	[543] = Vector3.new(-227, 66, -68),
	[544] = Vector3.new(-216, 66, -214),
	[545] = Vector3.new(-216, 66, -201),
	[546] = Vector3.new(-216, 66, -188),
	[547] = Vector3.new(-216, 66, -175),
	[548] = Vector3.new(-216, 66, -162),
	[549] = Vector3.new(-216, 66, -149),
	[550] = Vector3.new(-216, 66, -136),
	[551] = Vector3.new(-216, 66, -123),
	[552] = Vector3.new(-216, 66, -110),
	[553] = Vector3.new(-216, 66, -97),
	[554] = Vector3.new(-223, 66, -82),
	[556] = Vector3.new(-203, 66, -214),
	[557] = Vector3.new(-203, 66, -201),
	[558] = Vector3.new(-203, 66, -188),
	[559] = Vector3.new(-203, 66, -175),
	[560] = Vector3.new(-203, 66, -162),
	[561] = Vector3.new(-203, 66, -149),
	[562] = Vector3.new(-203, 66, -136),
	[563] = Vector3.new(-203, 66, -123),
	[564] = Vector3.new(-203, 66, -110),
	[565] = Vector3.new(-203, 66, -97),
	[566] = Vector3.new(-203, 66, -84),
	[568] = Vector3.new(-190, 66, -214),
	[569] = Vector3.new(-190, 66, -201),
	[570] = Vector3.new(-190, 66, -188),
	[571] = Vector3.new(-190, 66, -175),
	[572] = Vector3.new(-190, 66, -162),
	[573] = Vector3.new(-190, 66, -149),
	[574] = Vector3.new(-190, 66, -136),
	[575] = Vector3.new(-190, 66, -123),
	[576] = Vector3.new(-190, 66, -110),
	[577] = Vector3.new(-190, 66, -97),
	[578] = Vector3.new(-190, 66, -84),
	[579] = Vector3.new(-190, 66, -71),
	[580] = Vector3.new(-177, 66, -214),
	[581] = Vector3.new(-177, 66, -201),
	[582] = Vector3.new(-177, 66, -188),
	[583] = Vector3.new(-177, 66, -175),
	[584] = Vector3.new(-177, 66, -162),
	[585] = Vector3.new(-177, 66, -149),
	[586] = Vector3.new(-177, 66, -136),
	[587] = Vector3.new(-177, 66, -123),
	[588] = Vector3.new(-177, 66, -110),
	[589] = Vector3.new(-177, 66, -97),
	[590] = Vector3.new(-177, 66, -84),
	[591] = Vector3.new(-177, 66, -71),
	[592] = Vector3.new(-164, 66, -214),
	[593] = Vector3.new(-164, 66, -201),
	[594] = Vector3.new(-164, 66, -188),
	[595] = Vector3.new(-164, 66, -175),
	[596] = Vector3.new(-164, 66, -162),
	[597] = Vector3.new(-164, 66, -149),
	[598] = Vector3.new(-164, 66, -136),
	[599] = Vector3.new(-164, 66, -123),
	[600] = Vector3.new(-164, 66, -110),
	[601] = Vector3.new(-164, 66, -97),
	[602] = Vector3.new(-164, 66, -84),
	[603] = Vector3.new(-164, 66, -71),
	[604] = Vector3.new(-151, 66, -214),
	[605] = Vector3.new(-151, 66, -201),
	[606] = Vector3.new(-151, 66, -188),
	[607] = Vector3.new(-151, 66, -175),
	[608] = Vector3.new(-151, 66, -162),
	[609] = Vector3.new(-151, 66, -149),
	[610] = Vector3.new(-151, 66, -136),
	[611] = Vector3.new(-151, 66, -123),
	[612] = Vector3.new(-151, 66, -110),
	[613] = Vector3.new(-151, 66, -97),
	[614] = Vector3.new(-151, 66, -84),
	[615] = Vector3.new(-151, 66, -71),
	[616] = Vector3.new(-138, 66, -214),
	[617] = Vector3.new(-138, 66, -201),
	[618] = Vector3.new(-138, 66, -188),
	[619] = Vector3.new(-138, 66, -175),
	[620] = Vector3.new(-138, 66, -162),
	[621] = Vector3.new(-138, 66, -149),
	[622] = Vector3.new(-138, 66, -136),
	[623] = Vector3.new(-138, 66, -123),
	[624] = Vector3.new(-138, 66, -110),
	[625] = Vector3.new(-138, 66, -97),
	[626] = Vector3.new(-138, 66, -84),
	[627] = Vector3.new(-138, 66, -71),
	[628] = Vector3.new(-125, 66, -214),
	[629] = Vector3.new(-125, 66, -201),
	[630] = Vector3.new(-125, 66, -188),
	[631] = Vector3.new(-125, 66, -175),
	[632] = Vector3.new(-125, 66, -162),
	[633] = Vector3.new(-125, 66, -149),
	[634] = Vector3.new(-125, 66, -136),
	[635] = Vector3.new(-125, 66, -123),
	[637] = Vector3.new(-125, 66, -97),
	[638] = Vector3.new(-125, 66, -84),
	[640] = Vector3.new(108, 31, 137),
	[641] = Vector3.new(108, 31, 150),
	[642] = Vector3.new(108, 31, 163),
	[643] = Vector3.new(108, 31, 176),
	[644] = Vector3.new(108, 31, 189),
	[645] = Vector3.new(108, 31, 202),
	[646] = Vector3.new(108, 31, 215),
	[647] = Vector3.new(108, 31, 228),
	[648] = Vector3.new(108, 31, 241),
	[649] = Vector3.new(108, 31, 254),
	[650] = Vector3.new(121, 31, 137),
	[651] = Vector3.new(121, 31, 150),
	[652] = Vector3.new(121, 31, 163),
	[653] = Vector3.new(121, 31, 176),
	[654] = Vector3.new(121, 31, 189),
	[655] = Vector3.new(121, 31, 202),
	[656] = Vector3.new(121, 31, 215),
	[657] = Vector3.new(121, 31, 228),
	[658] = Vector3.new(121, 31, 241),
	[659] = Vector3.new(121, 31, 254),
	[660] = Vector3.new(134, 31, 137),
	[661] = Vector3.new(134, 31, 150),
	[662] = Vector3.new(134, 31, 163),
	[663] = Vector3.new(134, 31, 176),
	[664] = Vector3.new(134, 31, 189),
	[665] = Vector3.new(134, 31, 202),
	[666] = Vector3.new(134, 31, 215),
	[667] = Vector3.new(134, 31, 228),
	[668] = Vector3.new(134, 31, 241),
	[669] = Vector3.new(134, 31, 254),
	[670] = Vector3.new(147, 31, 137),
	[671] = Vector3.new(147, 31, 150),
	[672] = Vector3.new(147, 31, 163),
	[673] = Vector3.new(147, 31, 176),
	[674] = Vector3.new(147, 31, 189),
	[675] = Vector3.new(147, 31, 202),
	[676] = Vector3.new(147, 31, 215),
	[677] = Vector3.new(147, 31, 228),
	[678] = Vector3.new(147, 31, 241),
	[679] = Vector3.new(147, 31, 254),
	[680] = Vector3.new(160, 31, 137),
	[681] = Vector3.new(160, 31, 150),
	[682] = Vector3.new(160, 31, 163),
	[683] = Vector3.new(160, 31, 176),
	[684] = Vector3.new(160, 31, 189),
	[685] = Vector3.new(160, 31, 202),
	[686] = Vector3.new(160, 31, 215),
	[687] = Vector3.new(160, 31, 228),
	[688] = Vector3.new(160, 31, 241),
	[689] = Vector3.new(160, 31, 254),
	[690] = Vector3.new(173, 31, 137),
	[691] = Vector3.new(173, 31, 150),
	[692] = Vector3.new(173, 31, 163),
	[693] = Vector3.new(173, 31, 176),
	[694] = Vector3.new(173, 31, 189),
	[695] = Vector3.new(173, 31, 202),
	[696] = Vector3.new(173, 31, 215),
	[697] = Vector3.new(173, 31, 228),
	[698] = Vector3.new(173, 31, 241),
	[699] = Vector3.new(173, 31, 254),
	[700] = Vector3.new(186, 31, 137),
	[701] = Vector3.new(186, 31, 150),
	[702] = Vector3.new(186, 31, 163),
	[703] = Vector3.new(186, 31, 176),
	[704] = Vector3.new(186, 31, 189),
	[705] = Vector3.new(186, 31, 202),
	[706] = Vector3.new(186, 31, 215),
	[707] = Vector3.new(186, 31, 228),
	[708] = Vector3.new(186, 31, 241),
	[709] = Vector3.new(186, 31, 254),
	[710] = Vector3.new(199, 31, 137),
	[711] = Vector3.new(199, 31, 150),
	[712] = Vector3.new(199, 31, 163),
	[713] = Vector3.new(199, 31, 176),
	[714] = Vector3.new(199, 31, 189),
	[715] = Vector3.new(199, 31, 202),
	[716] = Vector3.new(199, 31, 215),
	[717] = Vector3.new(199, 31, 228),
	[718] = Vector3.new(199, 31, 241),
	[719] = Vector3.new(199, 31, 254),
	[720] = Vector3.new(212, 31, 137),
	[721] = Vector3.new(212, 31, 150),
	[722] = Vector3.new(212, 31, 163),
	[723] = Vector3.new(212, 31, 176),
	[724] = Vector3.new(212, 31, 189),
	[725] = Vector3.new(212, 31, 202),
	[726] = Vector3.new(212, 31, 215),
	[727] = Vector3.new(212, 31, 228),
	[728] = Vector3.new(212, 31, 241),
	[729] = Vector3.new(212, 31, 254),
	[730] = Vector3.new(225, 31, 137),
	[731] = Vector3.new(225, 31, 150),
	[732] = Vector3.new(225, 31, 163),
	[733] = Vector3.new(225, 31, 176),
	[734] = Vector3.new(225, 31, 189),
	[735] = Vector3.new(225, 31, 202),
	[736] = Vector3.new(225, 31, 215),
	[737] = Vector3.new(225, 31, 228),
	[738] = Vector3.new(225, 31, 241),
	[740] = Vector3.new(238, 31, 137),
	[741] = Vector3.new(238, 31, 150),
	[742] = Vector3.new(238, 31, 163),
	[743] = Vector3.new(238, 31, 176),
	[744] = Vector3.new(238, 31, 189),
	[745] = Vector3.new(238, 31, 202),
	[746] = Vector3.new(238, 31, 215),
	[747] = Vector3.new(238, 31, 228),
	[748] = Vector3.new(238, 31, 241),
	[750] = Vector3.new(251, 31, 137),
	[751] = Vector3.new(251, 31, 150),
	[752] = Vector3.new(251, 31, 163),
	[753] = Vector3.new(251, 31, 176),
	[754] = Vector3.new(251, 31, 189),
	[755] = Vector3.new(251, 31, 202),
	[756] = Vector3.new(251, 31, 215),
	[757] = Vector3.new(251, 31, 228),
	[758] = Vector3.new(251, 31, 241),
	[760] = Vector3.new(272, 31, 159),
	[761] = Vector3.new(272, 31, 172),
	[762] = Vector3.new(285, 31, 159),
	[763] = Vector3.new(285, 31, 172),
	[764] = Vector3.new(298, 31, 159),
	[765] = Vector3.new(298, 31, 172),
	[766] = Vector3.new(311, 31, 159),
	[767] = Vector3.new(311, 31, 172),
	[768] = Vector3.new(324, 31, 159),
	[769] = Vector3.new(324, 31, 172),
	[770] = Vector3.new(337, 31, 159),
	[771] = Vector3.new(337, 31, 172),
	[772] = Vector3.new(350, 31, 159),
	[773] = Vector3.new(350, 31, 172),
	[774] = Vector3.new(363, 31, 159),
	[775] = Vector3.new(363, 31, 172),
	[776] = Vector3.new(291, 49, 185),
	[777] = Vector3.new(291, 49, 198),
	[778] = Vector3.new(304, 49, 185),
	[779] = Vector3.new(304, 49, 198),
	[780] = Vector3.new(317, 49, 185),
	[781] = Vector3.new(317, 49, 198),
	[782] = Vector3.new(330, 49, 185),
	[783] = Vector3.new(330, 49, 198),
	[786] = Vector3.new(300, 59, 209),
	[787] = Vector3.new(300, 59, 222),
	[788] = Vector3.new(313, 59, 209),
	[789] = Vector3.new(313, 59, 222),
	[790] = Vector3.new(326, 59, 209),
	[791] = Vector3.new(326, 59, 222),
	[792] = Vector3.new(339, 59, 209),
	[793] = Vector3.new(339, 59, 222),
	[794] = Vector3.new(308, 71, 228),
	[795] = Vector3.new(308, 71, 241),
	[796] = Vector3.new(308, 71, 254),
	[797] = Vector3.new(321, 71, 228),
	[798] = Vector3.new(321, 71, 241),
	[799] = Vector3.new(321, 71, 254),
	[800] = Vector3.new(334, 71, 228),
	[802] = Vector3.new(334, 71, 254),
	[803] = Vector3.new(347, 71, 228),
	[804] = Vector3.new(347, 71, 241),
	[805] = Vector3.new(347, 71, 254),
	[806] = Vector3.new(-310, 69, 430),
	[807] = Vector3.new(-310, 69, 443),
	[808] = Vector3.new(-310, 69, 456),
	[809] = Vector3.new(-310, 69, 469),
	[810] = Vector3.new(-310, 69, 482),
	[811] = Vector3.new(-310, 69, 495),
	[812] = Vector3.new(-310, 69, 508),
	[813] = Vector3.new(-297, 69, 430),
	[814] = Vector3.new(-297, 69, 443),
	[815] = Vector3.new(-297, 69, 456),
	[816] = Vector3.new(-297, 69, 469),
	[817] = Vector3.new(-297, 69, 482),
	[818] = Vector3.new(-297, 69, 495),
	[819] = Vector3.new(-297, 69, 508),
	[820] = Vector3.new(-284, 69, 430),
	[821] = Vector3.new(-284, 69, 443),
	[822] = Vector3.new(-284, 69, 456),
	[823] = Vector3.new(-284, 69, 469),
	[824] = Vector3.new(-284, 69, 482),
	[825] = Vector3.new(-284, 69, 495),
	[826] = Vector3.new(-284, 69, 508),
	[827] = Vector3.new(-271, 69, 430),
	[828] = Vector3.new(-271, 69, 443),
	[829] = Vector3.new(-271, 69, 456),
	[830] = Vector3.new(-271, 69, 469),
	[831] = Vector3.new(-271, 69, 482),
	[832] = Vector3.new(-271, 69, 495),
	[833] = Vector3.new(-271, 69, 508),
	[834] = Vector3.new(-258, 69, 430),
	[835] = Vector3.new(-258, 69, 443),
	[836] = Vector3.new(-258, 69, 456),
	[837] = Vector3.new(-258, 69, 469),
	[838] = Vector3.new(-258, 69, 482),
	[839] = Vector3.new(-258, 69, 495),
	[840] = Vector3.new(-258, 69, 508),
	[841] = Vector3.new(-245, 69, 430),
	[842] = Vector3.new(-245, 69, 443),
	[843] = Vector3.new(-245, 69, 456),
	[844] = Vector3.new(-245, 69, 469),
	[845] = Vector3.new(-245, 69, 482),
	[846] = Vector3.new(-245, 69, 495),
	[847] = Vector3.new(-245, 69, 508),
	[848] = Vector3.new(-232, 69, 430),
	[849] = Vector3.new(-232, 69, 443),
	[850] = Vector3.new(-232, 69, 456),
	[851] = Vector3.new(-232, 69, 469),
	[852] = Vector3.new(-232, 69, 482),
	[853] = Vector3.new(-232, 69, 495),
	[854] = Vector3.new(-232, 69, 508),
	[855] = Vector3.new(-219, 69, 430),
	[856] = Vector3.new(-219, 69, 443),
	[857] = Vector3.new(-219, 69, 456),
	[858] = Vector3.new(-219, 69, 469),
	[859] = Vector3.new(-219, 69, 482),
	[860] = Vector3.new(-219, 69, 495),
	[861] = Vector3.new(-219, 69, 508),
	[862] = Vector3.new(-206, 69, 430),
	[863] = Vector3.new(-206, 69, 443),
	[864] = Vector3.new(-206, 69, 456),
	[865] = Vector3.new(-206, 69, 469),
	[866] = Vector3.new(-206, 69, 482),
	[867] = Vector3.new(-206, 69, 495),
	[868] = Vector3.new(-206, 69, 508),
	[869] = Vector3.new(-118, 2, 214),
	[870] = Vector3.new(-118, 2, 227),
	[871] = Vector3.new(-118, 2, 240),
	[872] = Vector3.new(-118, 2, 253),
	[873] = Vector3.new(-105, 2, 214),
	[874] = Vector3.new(-105, 2, 227),
	[875] = Vector3.new(-105, 2, 240),
	[876] = Vector3.new(-105, 2, 253),
	[877] = Vector3.new(-92, 2, 214),
	[878] = Vector3.new(-92, 2, 227),
	[879] = Vector3.new(-92, 2, 240),
	[880] = Vector3.new(-92, 2, 253),
	[881] = Vector3.new(-79, 2, 214),
	[882] = Vector3.new(-79, 2, 227),
	[883] = Vector3.new(-79, 2, 240),
	[884] = Vector3.new(-79, 2, 253),
	[885] = Vector3.new(-66, 2, 214),
	[886] = Vector3.new(-66, 2, 227),
	[887] = Vector3.new(-66, 2, 240),
	[888] = Vector3.new(-66, 2, 253),
	[889] = Vector3.new(-53, 2, 214),
	[890] = Vector3.new(-53, 2, 227),
	[891] = Vector3.new(-53, 2, 240),
	[892] = Vector3.new(-53, 2, 253),
	[893] = Vector3.new(-40, 2, 214),
	[894] = Vector3.new(-40, 2, 227),
	[895] = Vector3.new(-40, 2, 240),
	[896] = Vector3.new(-40, 2, 253),
	[897] = Vector3.new(-27, 2, 214),
	[898] = Vector3.new(-27, 2, 227),
	[899] = Vector3.new(-27, 2, 240),
	[900] = Vector3.new(-27, 2, 253),
	[901] = Vector3.new(-14, 2, 214),
	[902] = Vector3.new(-14, 2, 227),
	[903] = Vector3.new(-14, 2, 240),
	[904] = Vector3.new(-14, 2, 253),
	[905] = Vector3.new(-1, 2, 214),
	[906] = Vector3.new(-1, 2, 227),
	[907] = Vector3.new(-1, 2, 240),
	[908] = Vector3.new(-1, 2, 253),
	[909] = Vector3.new(12, 2, 214),
	[910] = Vector3.new(12, 2, 227),
	[911] = Vector3.new(12, 2, 240),
	[912] = Vector3.new(12, 2, 253),
	[913] = Vector3.new(25, 2, 214),
	[914] = Vector3.new(25, 2, 227),
	[915] = Vector3.new(25, 2, 240),
	[916] = Vector3.new(25, 2, 253),
	[917] = Vector3.new(38, 2, 214),
	[918] = Vector3.new(38, 2, 227),
	[919] = Vector3.new(38, 2, 240),
	[920] = Vector3.new(38, 2, 253),
	[921] = Vector3.new(51, 2, 214),
	[922] = Vector3.new(51, 2, 227),
	[923] = Vector3.new(51, 2, 240),
	[924] = Vector3.new(51, 2, 253),
	[925] = Vector3.new(20, 174, -241),
	[929] = Vector3.new(20, 174, -189),
	[930] = Vector3.new(20, 174, -176),
	[931] = Vector3.new(20, 174, -163),
	[932] = Vector3.new(20, 174, -150),
	[933] = Vector3.new(20, 174, -137),
	[934] = Vector3.new(20, 174, -124),
	[935] = Vector3.new(20, 174, -111),
	[936] = Vector3.new(33, 174, -241),
	[937] = Vector3.new(33, 174, -228),
	[938] = Vector3.new(33, 174, -215),
	[939] = Vector3.new(33, 174, -202),
	[940] = Vector3.new(33, 174, -189),
	[941] = Vector3.new(33, 174, -176),
	[942] = Vector3.new(33, 174, -163),
	[943] = Vector3.new(33, 174, -150),
	[944] = Vector3.new(33, 174, -137),
	[945] = Vector3.new(33, 174, -124),
	[946] = Vector3.new(33, 174, -111),
	[947] = Vector3.new(46, 174, -241),
	[948] = Vector3.new(46, 174, -228),
	[949] = Vector3.new(46, 174, -215),
	[950] = Vector3.new(46, 174, -202),
	[951] = Vector3.new(46, 174, -189),
	[952] = Vector3.new(46, 174, -176),
	[953] = Vector3.new(46, 174, -163),
	[954] = Vector3.new(46, 174, -150),
	[955] = Vector3.new(46, 174, -137),
	[956] = Vector3.new(46, 174, -124),
	[957] = Vector3.new(46, 174, -111),
	[958] = Vector3.new(59, 174, -241),
	[959] = Vector3.new(59, 174, -228),
	[960] = Vector3.new(59, 174, -215),
	[961] = Vector3.new(59, 174, -202),
	[962] = Vector3.new(59, 174, -189),
	[963] = Vector3.new(59, 174, -176),
	[964] = Vector3.new(59, 174, -163),
	[965] = Vector3.new(59, 174, -150),
	[966] = Vector3.new(59, 174, -137),
	[967] = Vector3.new(59, 174, -124),
	[968] = Vector3.new(59, 174, -111),
	[969] = Vector3.new(72, 174, -241),
	[970] = Vector3.new(72, 174, -228),
	[971] = Vector3.new(72, 174, -215),
	[972] = Vector3.new(72, 174, -202),
	[973] = Vector3.new(72, 174, -189),
	[974] = Vector3.new(72, 174, -176),
	[975] = Vector3.new(72, 174, -163),
	[976] = Vector3.new(72, 174, -150),
	[977] = Vector3.new(72, 174, -137),
	[978] = Vector3.new(72, 174, -124),
	[979] = Vector3.new(72, 174, -111),
	[980] = Vector3.new(85, 174, -241),
	[981] = Vector3.new(85, 174, -228),
	[982] = Vector3.new(85, 174, -215),
	[983] = Vector3.new(85, 174, -202),
	[984] = Vector3.new(85, 174, -189),
	[985] = Vector3.new(85, 174, -176),
	[986] = Vector3.new(85, 174, -163),
	[987] = Vector3.new(85, 174, -150),
	[988] = Vector3.new(85, 174, -137),
	[989] = Vector3.new(85, 174, -124),
	[990] = Vector3.new(85, 174, -111),
	[991] = Vector3.new(98, 174, -241),
	[992] = Vector3.new(98, 174, -228),
	[993] = Vector3.new(98, 174, -215),
	[994] = Vector3.new(98, 174, -202),
	[995] = Vector3.new(98, 174, -189),
	[996] = Vector3.new(98, 174, -176),
	[997] = Vector3.new(98, 174, -163),
	[998] = Vector3.new(98, 174, -150),
	[999] = Vector3.new(98, 174, -137),
	[1000] = Vector3.new(98, 174, -124),
	[1001] = Vector3.new(98, 174, -111),
	[1003] = Vector3.new(111, 174, -228),
	[1004] = Vector3.new(111, 174, -215),
	[1005] = Vector3.new(111, 174, -202),
	[1006] = Vector3.new(111, 174, -189),
	[1007] = Vector3.new(111, 174, -176),
	[1008] = Vector3.new(111, 174, -163),
	[1009] = Vector3.new(111, 174, -150),
	[1010] = Vector3.new(111, 174, -137),
	[1011] = Vector3.new(111, 174, -124),
	[1012] = Vector3.new(111, 174, -111),
	[1015] = Vector3.new(124, 174, -215),
	[1016] = Vector3.new(124, 174, -202),
	[1017] = Vector3.new(124, 174, -189),
	[1018] = Vector3.new(124, 174, -176),
	[1019] = Vector3.new(124, 174, -163),
	[1020] = Vector3.new(124, 174, -150),
	[1021] = Vector3.new(124, 174, -137),
	[1022] = Vector3.new(124, 174, -124),
	[1023] = Vector3.new(124, 174, -111),
	[1027] = Vector3.new(-44, 174, -129),
	[1028] = Vector3.new(-44, 174, -116),
	[1029] = Vector3.new(-44, 174, -103),
	[1030] = Vector3.new(-31, 174, -168),
	[1031] = Vector3.new(-31, 174, -155),
	[1032] = Vector3.new(-31, 174, -142),
	[1033] = Vector3.new(-31, 174, -129),
	[1034] = Vector3.new(-31, 174, -116),
	[1035] = Vector3.new(-31, 174, -103),
	[1036] = Vector3.new(-18, 174, -168),
	[1037] = Vector3.new(-18, 174, -155),
	[1038] = Vector3.new(-18, 174, -142),
	[1039] = Vector3.new(-18, 174, -129),
	[1040] = Vector3.new(-18, 174, -116),
	[1041] = Vector3.new(-18, 174, -103),
	[1048] = Vector3.new(-50, 230, -591),
	[1049] = Vector3.new(-50, 230, -578),
	[1050] = Vector3.new(-50, 230, -565),
	[1051] = Vector3.new(-50, 230, -552),
	[1052] = Vector3.new(-50, 230, -539),
	[1053] = Vector3.new(-50, 230, -526),
	[1054] = Vector3.new(-50, 230, -513),
	[1055] = Vector3.new(-50, 230, -500),
	[1056] = Vector3.new(-50, 230, -487),
	[1057] = Vector3.new(-50, 230, -474),
	[1058] = Vector3.new(-50, 230, -461),
	[1059] = Vector3.new(-37, 230, -591),
	[1060] = Vector3.new(-37, 230, -578),
	[1061] = Vector3.new(-37, 230, -565),
	[1062] = Vector3.new(-37, 230, -552),
	[1063] = Vector3.new(-37, 230, -539),
	[1064] = Vector3.new(-37, 230, -526),
	[1065] = Vector3.new(-37, 230, -513),
	[1066] = Vector3.new(-37, 230, -500),
	[1067] = Vector3.new(-37, 230, -487),
	[1068] = Vector3.new(-37, 230, -474),
	[1069] = Vector3.new(-37, 230, -461),
	[1070] = Vector3.new(-24, 230, -591),
	[1071] = Vector3.new(-24, 230, -578),
	[1072] = Vector3.new(-24, 230, -565),
	[1073] = Vector3.new(-24, 230, -552),
	[1074] = Vector3.new(-24, 230, -539),
	[1075] = Vector3.new(-24, 230, -526),
	[1076] = Vector3.new(-24, 230, -513),
	[1077] = Vector3.new(-24, 230, -500),
	[1078] = Vector3.new(-24, 230, -487),
	[1079] = Vector3.new(-24, 230, -474),
	[1080] = Vector3.new(-24, 230, -461),
	[1081] = Vector3.new(-11, 230, -591),
	[1082] = Vector3.new(-11, 230, -578),
	[1083] = Vector3.new(-11, 230, -565),
	[1084] = Vector3.new(-11, 230, -552),
	[1085] = Vector3.new(-11, 230, -539),
	[1086] = Vector3.new(-11, 230, -526),
	[1087] = Vector3.new(-11, 230, -513),
	[1088] = Vector3.new(-11, 230, -500),
	[1089] = Vector3.new(-11, 230, -487),
	[1090] = Vector3.new(-11, 230, -474),
	[1091] = Vector3.new(-11, 230, -461),
	[1092] = Vector3.new(2, 230, -591),
	[1093] = Vector3.new(2, 230, -578),
	[1094] = Vector3.new(2, 230, -565),
	[1095] = Vector3.new(2, 230, -552),
	[1096] = Vector3.new(2, 230, -539),
	[1097] = Vector3.new(2, 230, -526),
	[1098] = Vector3.new(2, 230, -513),
	[1099] = Vector3.new(2, 230, -500),
	[1100] = Vector3.new(2, 230, -487),
	[1101] = Vector3.new(2, 230, -474),
	[1102] = Vector3.new(2, 230, -461),
	[1110] = Vector3.new(15, 230, -500),
	[1111] = Vector3.new(15, 230, -487),
	[1112] = Vector3.new(15, 230, -474),
	[1113] = Vector3.new(15, 230, -461),
	[1121] = Vector3.new(28, 230, -500),
	[1122] = Vector3.new(28, 230, -487),
	[1123] = Vector3.new(28, 230, -474),
	[1124] = Vector3.new(28, 230, -461),
	[1132] = Vector3.new(41, 230, -500),
	[1133] = Vector3.new(41, 230, -487),
	[1134] = Vector3.new(41, 230, -474),
	[1135] = Vector3.new(41, 230, -461),
	[1143] = Vector3.new(54, 230, -500),
	[1144] = Vector3.new(54, 230, -487),
	[1145] = Vector3.new(54, 230, -474),
	[1146] = Vector3.new(54, 230, -461),
	[1147] = Vector3.new(67, 230, -591),
	[1148] = Vector3.new(67, 230, -578),
	[1149] = Vector3.new(67, 230, -565),
	[1150] = Vector3.new(67, 230, -552),
	[1151] = Vector3.new(67, 230, -539),
	[1152] = Vector3.new(67, 230, -526),
	[1153] = Vector3.new(67, 230, -513),
	[1154] = Vector3.new(67, 230, -500),
	[1155] = Vector3.new(67, 230, -487),
	[1156] = Vector3.new(67, 230, -474),
	[1157] = Vector3.new(67, 230, -461),
	[1158] = Vector3.new(80, 230, -591),
	[1159] = Vector3.new(80, 230, -578),
	[1160] = Vector3.new(80, 230, -565),
	[1161] = Vector3.new(80, 230, -552),
	[1162] = Vector3.new(80, 230, -539),
	[1163] = Vector3.new(80, 230, -526),
	[1164] = Vector3.new(80, 230, -513),
	[1165] = Vector3.new(80, 230, -500),
	[1166] = Vector3.new(80, 230, -487),
	[1167] = Vector3.new(80, 230, -474),
	[1168] = Vector3.new(80, 230, -461),
	[1169] = Vector3.new(93, 230, -591),
	[1170] = Vector3.new(93, 230, -578),
	[1171] = Vector3.new(93, 230, -565),
	[1172] = Vector3.new(93, 230, -552),
	[1173] = Vector3.new(93, 230, -539),
	[1174] = Vector3.new(93, 230, -526),
	[1175] = Vector3.new(93, 230, -513),
	[1176] = Vector3.new(93, 230, -500),
	[1177] = Vector3.new(93, 230, -487),
	[1178] = Vector3.new(93, 230, -474),
	[1179] = Vector3.new(93, 230, -461),
	[1180] = Vector3.new(106, 230, -591),
	[1181] = Vector3.new(106, 230, -578),
	[1182] = Vector3.new(106, 230, -565),
	[1183] = Vector3.new(106, 230, -552),
	[1184] = Vector3.new(106, 230, -539),
	[1185] = Vector3.new(106, 230, -526),
	[1186] = Vector3.new(106, 230, -513),
	[1187] = Vector3.new(106, 230, -500),
	[1188] = Vector3.new(106, 230, -487),
	[1189] = Vector3.new(106, 230, -474),
	[1190] = Vector3.new(106, 230, -461),
	[1191] = Vector3.new(119, 230, -591),
	[1192] = Vector3.new(119, 230, -578),
	[1193] = Vector3.new(119, 230, -565),
	[1194] = Vector3.new(119, 230, -552),
	[1195] = Vector3.new(119, 230, -539),
	[1196] = Vector3.new(119, 230, -526),
	[1197] = Vector3.new(119, 230, -513),
	[1198] = Vector3.new(119, 230, -500),
	[1199] = Vector3.new(119, 230, -487),
	[1200] = Vector3.new(119, 230, -474),
	[1201] = Vector3.new(119, 230, -461),
	[1202] = Vector3.new(-157, 1, 71),
	[1203] = Vector3.new(-157, 1, 84),
	[1204] = Vector3.new(-157, 1, 97),
	[1205] = Vector3.new(-157, 1, 110),
	[1206] = Vector3.new(-157, 1, 123),
	[1207] = Vector3.new(-157, 1, 136),
	[1208] = Vector3.new(-157, 1, 149),
	[1209] = Vector3.new(-157, 1, 162),
	[1210] = Vector3.new(-157, 1, 175),
	[1211] = Vector3.new(-157, 1, 188),
	[1213] = Vector3.new(-144, 1, 71),
	[1214] = Vector3.new(-144, 1, 84),
	[1215] = Vector3.new(-144, 1, 97),
	[1216] = Vector3.new(-144, 1, 110),
	[1217] = Vector3.new(-144, 1, 123),
	[1218] = Vector3.new(-144, 1, 136),
	[1219] = Vector3.new(-144, 1, 149),
	[1220] = Vector3.new(-144, 1, 162),
	[1221] = Vector3.new(-144, 1, 175),
	[1222] = Vector3.new(-144, 1, 188),
	[1223] = Vector3.new(-144, 1, 201),
	[1224] = Vector3.new(-131, 1, 71),
	[1225] = Vector3.new(-131, 1, 84),
	[1226] = Vector3.new(-131, 1, 97),
	[1227] = Vector3.new(-131, 1, 110),
	[1228] = Vector3.new(-131, 1, 123),
	[1231] = Vector3.new(-131, 1, 162),
	[1232] = Vector3.new(-131, 1, 175),
	[1233] = Vector3.new(-131, 1, 188),
	[1234] = Vector3.new(-131, 1, 201),
	[1235] = Vector3.new(-118, 1, 71),
	[1236] = Vector3.new(-118, 1, 84),
	[1237] = Vector3.new(-118, 1, 97),
	[1238] = Vector3.new(-118, 1, 110),
	[1239] = Vector3.new(-118, 1, 123),
	[1240] = Vector3.new(-118, 1, 136),
	[1241] = Vector3.new(-118, 1, 149),
	[1242] = Vector3.new(-118, 1, 162),
	[1243] = Vector3.new(-118, 1, 175),
	[1244] = Vector3.new(-118, 1, 188),
	[1245] = Vector3.new(-118, 1, 201),
	[1246] = Vector3.new(-105, 1, 71),
	[1247] = Vector3.new(-105, 1, 84),
	[1248] = Vector3.new(-105, 1, 97),
	[1249] = Vector3.new(-105, 1, 110),
	[1250] = Vector3.new(-105, 1, 123),
	[1251] = Vector3.new(-105, 1, 136),
	[1252] = Vector3.new(-105, 1, 149),
	[1253] = Vector3.new(-105, 1, 162),
	[1254] = Vector3.new(-105, 1, 175),
	[1255] = Vector3.new(-105, 1, 188),
	[1256] = Vector3.new(-105, 1, 201),
	[1257] = Vector3.new(-92, 1, 71),
	[1258] = Vector3.new(-92, 1, 84),
	[1259] = Vector3.new(-92, 1, 97),
	[1260] = Vector3.new(-92, 1, 110),
	[1261] = Vector3.new(-92, 1, 123),
	[1262] = Vector3.new(-92, 1, 136),
	[1263] = Vector3.new(-92, 1, 149),
	[1264] = Vector3.new(-92, 1, 162),
	[1265] = Vector3.new(-92, 1, 175),
	[1266] = Vector3.new(-92, 1, 188),
	[1267] = Vector3.new(-92, 1, 201),
	[1268] = Vector3.new(-79, 1, 71),
	[1269] = Vector3.new(-79, 1, 84),
	[1270] = Vector3.new(-79, 1, 97),
	[1271] = Vector3.new(-79, 1, 110),
	[1272] = Vector3.new(-79, 1, 123),
	[1273] = Vector3.new(-79, 1, 136),
	[1274] = Vector3.new(-79, 1, 149),
	[1275] = Vector3.new(-79, 1, 162),
	[1276] = Vector3.new(-79, 1, 175),
	[1277] = Vector3.new(-79, 1, 188),
	[1278] = Vector3.new(-79, 1, 201),
	[1279] = Vector3.new(-66, 1, 71),
	[1280] = Vector3.new(-66, 1, 84),
	[1281] = Vector3.new(-66, 1, 97),
	[1282] = Vector3.new(-66, 1, 110),
	[1283] = Vector3.new(-66, 1, 123),
	[1284] = Vector3.new(-66, 1, 136),
	[1285] = Vector3.new(-66, 1, 149),
	[1286] = Vector3.new(-66, 1, 162),
	[1287] = Vector3.new(-66, 1, 175),
	[1288] = Vector3.new(-66, 1, 188),
	[1289] = Vector3.new(-66, 1, 201),
	[1290] = Vector3.new(-53, 1, 71),
	[1291] = Vector3.new(-53, 1, 84),
	[1292] = Vector3.new(-53, 1, 97),
	[1294] = Vector3.new(-53, 1, 123),
	[1295] = Vector3.new(-53, 1, 136),
	[1296] = Vector3.new(-53, 1, 149),
	[1297] = Vector3.new(-53, 1, 162),
	[1298] = Vector3.new(-53, 1, 175),
	[1299] = Vector3.new(-53, 1, 188),
	[1300] = Vector3.new(-53, 1, 201),
	[1301] = Vector3.new(-40, 1, 71),
	[1302] = Vector3.new(-40, 1, 84),
	[1303] = Vector3.new(-40, 1, 97),
	[1304] = Vector3.new(-40, 1, 110),
	[1305] = Vector3.new(-40, 1, 123),
	[1306] = Vector3.new(-40, 1, 136),
	[1307] = Vector3.new(-40, 1, 149),
	[1308] = Vector3.new(-40, 1, 162),
	[1309] = Vector3.new(-40, 1, 175),
	[1310] = Vector3.new(-40, 1, 188),
	[1311] = Vector3.new(-40, 1, 201),
	[1312] = Vector3.new(-27, 1, 71),
	[1313] = Vector3.new(-27, 1, 84),
	[1314] = Vector3.new(-27, 1, 97),
	[1315] = Vector3.new(-27, 1, 110),
	[1316] = Vector3.new(-27, 1, 123),
	[1317] = Vector3.new(-27, 1, 136),
	[1318] = Vector3.new(-27, 1, 149),
	[1319] = Vector3.new(-27, 1, 162),
	[1320] = Vector3.new(-27, 1, 175),
	[1321] = Vector3.new(-27, 1, 188),
	[1322] = Vector3.new(-27, 1, 201),
	[1323] = Vector3.new(-535, 121, 470),
	[1324] = Vector3.new(-535, 121, 483),
	[1325] = Vector3.new(-535, 121, 496),
	[1326] = Vector3.new(-535, 121, 509),
	[1327] = Vector3.new(-535, 121, 522),
	[1328] = Vector3.new(-535, 121, 535),
	[1329] = Vector3.new(-535, 121, 548),
	[1330] = Vector3.new(-535, 121, 561),
	[1331] = Vector3.new(-535, 121, 574),
	[1332] = Vector3.new(-535, 121, 587),
	[1333] = Vector3.new(-535, 121, 600),
	[1334] = Vector3.new(-522, 121, 470),
	[1335] = Vector3.new(-522, 121, 483),
	[1336] = Vector3.new(-522, 121, 496),
	[1337] = Vector3.new(-522, 121, 509),
	[1338] = Vector3.new(-522, 121, 522),
	[1339] = Vector3.new(-522, 121, 535),
	[1340] = Vector3.new(-522, 121, 548),
	[1341] = Vector3.new(-522, 121, 561),
	[1342] = Vector3.new(-522, 121, 574),
	[1343] = Vector3.new(-522, 121, 587),
	[1344] = Vector3.new(-522, 121, 600),
	[1345] = Vector3.new(-509, 121, 470),
	[1346] = Vector3.new(-509, 121, 483),
	[1347] = Vector3.new(-509, 121, 496),
	[1348] = Vector3.new(-509, 121, 509),
	[1349] = Vector3.new(-509, 121, 522),
	[1350] = Vector3.new(-509, 121, 535),
	[1351] = Vector3.new(-509, 121, 548),
	[1352] = Vector3.new(-509, 121, 561),
	[1353] = Vector3.new(-509, 121, 574),
	[1354] = Vector3.new(-509, 121, 587),
	[1355] = Vector3.new(-509, 121, 600),
	[1356] = Vector3.new(-496, 121, 470),
	[1357] = Vector3.new(-496, 121, 483),
	[1358] = Vector3.new(-496, 121, 496),
	[1359] = Vector3.new(-496, 121, 509),
	[1360] = Vector3.new(-496, 121, 522),
	[1361] = Vector3.new(-496, 121, 535),
	[1362] = Vector3.new(-496, 121, 548),
	[1363] = Vector3.new(-496, 121, 561),
	[1364] = Vector3.new(-496, 121, 574),
	[1365] = Vector3.new(-496, 121, 587),
	[1366] = Vector3.new(-496, 121, 600),
	[1367] = Vector3.new(-483, 121, 470),
	[1368] = Vector3.new(-483, 121, 483),
	[1369] = Vector3.new(-483, 121, 496),
	[1370] = Vector3.new(-483, 121, 509),
	[1371] = Vector3.new(-483, 121, 522),
	[1372] = Vector3.new(-483, 121, 535),
	[1373] = Vector3.new(-483, 121, 548),
	[1374] = Vector3.new(-483, 121, 561),
	[1375] = Vector3.new(-483, 121, 574),
	[1376] = Vector3.new(-483, 121, 587),
	[1377] = Vector3.new(-483, 121, 600),
	[1378] = Vector3.new(-470, 121, 470),
	[1379] = Vector3.new(-470, 121, 483),
	[1380] = Vector3.new(-470, 121, 496),
	[1381] = Vector3.new(-470, 121, 509),
	[1382] = Vector3.new(-470, 121, 522),
	[1383] = Vector3.new(-470, 121, 535),
	[1384] = Vector3.new(-470, 121, 548),
	[1385] = Vector3.new(-470, 121, 561),
	[1386] = Vector3.new(-470, 121, 574),
	[1387] = Vector3.new(-470, 121, 587),
	[1388] = Vector3.new(-470, 121, 600),
	[1389] = Vector3.new(-457, 121, 470),
	[1390] = Vector3.new(-457, 121, 483),
	[1391] = Vector3.new(-457, 121, 496),
	[1392] = Vector3.new(-457, 121, 509),
	[1393] = Vector3.new(-457, 121, 522),
	[1394] = Vector3.new(-457, 121, 535),
	[1395] = Vector3.new(-457, 121, 548),
	[1396] = Vector3.new(-457, 121, 561),
	[1397] = Vector3.new(-457, 121, 574),
	[1398] = Vector3.new(-457, 121, 587),
	[1399] = Vector3.new(-457, 121, 600),
	[1400] = Vector3.new(-444, 121, 470),
	[1401] = Vector3.new(-444, 121, 483),
	[1402] = Vector3.new(-444, 121, 496),
	[1403] = Vector3.new(-444, 121, 509),
	[1404] = Vector3.new(-444, 121, 522),
	[1405] = Vector3.new(-444, 121, 535),
	[1406] = Vector3.new(-444, 121, 548),
	[1407] = Vector3.new(-444, 121, 561),
	[1408] = Vector3.new(-444, 121, 574),
	[1409] = Vector3.new(-444, 121, 587),
	[1410] = Vector3.new(-444, 121, 600),
	[1411] = Vector3.new(-544, 136, 369),
	[1412] = Vector3.new(-544, 136, 382),
	[1413] = Vector3.new(-544, 136, 395),
	[1414] = Vector3.new(-544, 136, 408),
	[1415] = Vector3.new(-544, 136, 421),
	[1416] = Vector3.new(-544, 136, 434),
	[1417] = Vector3.new(-544, 136, 447),
	[1418] = Vector3.new(-544, 136, 460),
	[1419] = Vector3.new(-531, 136, 369),
	[1420] = Vector3.new(-531, 136, 382),
	[1421] = Vector3.new(-531, 136, 395),
	[1422] = Vector3.new(-531, 136, 408),
	[1423] = Vector3.new(-531, 136, 421),
	[1424] = Vector3.new(-531, 136, 434),
	[1425] = Vector3.new(-531, 136, 447),
	[1426] = Vector3.new(-531, 136, 460),
	[1427] = Vector3.new(-518, 136, 369),
	[1428] = Vector3.new(-518, 136, 382),
	[1429] = Vector3.new(-518, 136, 395),
	[1430] = Vector3.new(-518, 136, 408),
	[1431] = Vector3.new(-518, 136, 421),
	[1432] = Vector3.new(-518, 136, 434),
	[1433] = Vector3.new(-518, 136, 447),
	[1434] = Vector3.new(-518, 136, 460),
	[1435] = Vector3.new(-505, 136, 369),
	[1437] = Vector3.new(-505, 136, 395),
	[1438] = Vector3.new(-505, 136, 408),
	[1439] = Vector3.new(-505, 136, 421),
	[1442] = Vector3.new(-505, 136, 460),
	[1443] = Vector3.new(-492, 136, 369),
	[1444] = Vector3.new(-492, 136, 382),
	[1445] = Vector3.new(-492, 136, 395),
	[1448] = Vector3.new(-492, 136, 434),
	[1449] = Vector3.new(-492, 136, 447),
	[1450] = Vector3.new(-492, 136, 460),
	[1451] = Vector3.new(-479, 136, 369),
	[1452] = Vector3.new(-479, 136, 382),
	[1453] = Vector3.new(-479, 136, 395),
	[1456] = Vector3.new(-479, 136, 434),
	[1457] = Vector3.new(-479, 136, 447),
	[1458] = Vector3.new(-479, 136, 460),
	[1459] = Vector3.new(-466, 136, 369),
	[1460] = Vector3.new(-466, 136, 382),
	[1461] = Vector3.new(-466, 136, 395),
	[1462] = Vector3.new(-466, 136, 408),
	[1463] = Vector3.new(-466, 136, 421),
	[1464] = Vector3.new(-466, 136, 434),
	[1465] = Vector3.new(-466, 136, 447),
	[1466] = Vector3.new(-466, 136, 460),
	[1467] = Vector3.new(-453, 136, 369),
	[1468] = Vector3.new(-453, 136, 382),
	[1469] = Vector3.new(-453, 136, 395),
	[1470] = Vector3.new(-453, 136, 408),
	[1471] = Vector3.new(-453, 136, 421),
	[1472] = Vector3.new(-453, 136, 434),
	[1473] = Vector3.new(-453, 136, 447),
	[1474] = Vector3.new(-453, 136, 460),
	[1475] = Vector3.new(-440, 136, 369),
	[1476] = Vector3.new(-440, 136, 382),
	[1477] = Vector3.new(-440, 136, 395),
	[1478] = Vector3.new(-440, 136, 408),
	[1479] = Vector3.new(-440, 136, 421),
	[1480] = Vector3.new(-440, 136, 434),
	[1481] = Vector3.new(-440, 136, 447),
	[1482] = Vector3.new(-440, 136, 460),
	[1483] = Vector3.new(-372, 66, -252),
	[1484] = Vector3.new(-372, 66, -239),
	[1485] = Vector3.new(-372, 66, -226),
	[1486] = Vector3.new(-359, 66, -252),
	[1487] = Vector3.new(-359, 66, -239),
	[1488] = Vector3.new(-359, 66, -226),
	[1489] = Vector3.new(-346, 66, -252),
	[1490] = Vector3.new(-346, 66, -239),
	[1491] = Vector3.new(-346, 66, -226),
	[1492] = Vector3.new(-333, 66, -252),
	[1493] = Vector3.new(-333, 66, -239),
	[1494] = Vector3.new(-333, 66, -226),
	[1495] = Vector3.new(-320, 66, -252),
	[1496] = Vector3.new(-320, 66, -239),
	[1497] = Vector3.new(-320, 66, -226),
	[1498] = Vector3.new(-307, 66, -252),
	[1499] = Vector3.new(-307, 66, -239),
	[1500] = Vector3.new(-307, 66, -226),
	[1501] = Vector3.new(-294, 66, -252),
	[1502] = Vector3.new(-294, 66, -239),
	[1503] = Vector3.new(-294, 66, -226),
	[1504] = Vector3.new(-281, 66, -252),
	[1505] = Vector3.new(-281, 66, -239),
	[1506] = Vector3.new(-281, 66, -226),
	[1507] = Vector3.new(-268, 66, -252),
	[1508] = Vector3.new(-268, 66, -239),
	[1509] = Vector3.new(-268, 66, -226),
	[1510] = Vector3.new(-255, 66, -252),
	[1511] = Vector3.new(-255, 66, -239),
	[1512] = Vector3.new(-255, 66, -226),
	[1513] = Vector3.new(-242, 66, -252),
	[1514] = Vector3.new(-242, 66, -239),
	[1515] = Vector3.new(-242, 66, -226),
	[1517] = Vector3.new(-435, 66, -48),
	[1518] = Vector3.new(-435, 66, -35),
	[1519] = Vector3.new(-435, 66, -22),
	[1520] = Vector3.new(-435, 66, -9),
	[1521] = Vector3.new(-435, 66, 4),
	[1522] = Vector3.new(-435, 66, 17),
	[1523] = Vector3.new(-435, 66, 30),
	[1526] = Vector3.new(-422, 66, -61),
	[1527] = Vector3.new(-422, 66, -48),
	[1528] = Vector3.new(-422, 66, -35),
	[1529] = Vector3.new(-422, 66, -22),
	[1530] = Vector3.new(-422, 66, -9),
	[1531] = Vector3.new(-422, 66, 4),
	[1532] = Vector3.new(-422, 66, 17),
	[1533] = Vector3.new(-422, 66, 30),
	[1534] = Vector3.new(-422, 66, 43),
	[1536] = Vector3.new(-409, 66, -61),
	[1537] = Vector3.new(-409, 66, -48),
	[1538] = Vector3.new(-409, 66, -35),
	[1539] = Vector3.new(-409, 66, -22),
	[1540] = Vector3.new(-409, 66, -9),
	[1541] = Vector3.new(-409, 66, 4),
	[1542] = Vector3.new(-409, 66, 17),
	[1543] = Vector3.new(-409, 66, 30),
	[1544] = Vector3.new(-409, 66, 43),
	[1545] = Vector3.new(-409, 66, 56),
	[1546] = Vector3.new(-396, 66, -61),
	[1547] = Vector3.new(-396, 66, -48),
	[1548] = Vector3.new(-396, 66, -35),
	[1549] = Vector3.new(-396, 66, -22),
	[1550] = Vector3.new(-396, 66, -9),
	[1551] = Vector3.new(-396, 66, 4),
	[1552] = Vector3.new(-396, 66, 17),
	[1553] = Vector3.new(-396, 66, 30),
	[1554] = Vector3.new(-396, 66, 43),
	[1555] = Vector3.new(-396, 66, 56),
	[1556] = Vector3.new(-383, 66, -61),
	[1557] = Vector3.new(-383, 66, -48),
	[1558] = Vector3.new(-383, 66, -35),
	[1559] = Vector3.new(-383, 66, -22),
	[1560] = Vector3.new(-383, 66, -9),
	[1561] = Vector3.new(-383, 66, 4),
	[1562] = Vector3.new(-383, 66, 17),
	[1563] = Vector3.new(-383, 66, 30),
	[1564] = Vector3.new(-383, 66, 43),
	[1565] = Vector3.new(-383, 66, 56),
	[1566] = Vector3.new(-474, 66, -110),
	[1567] = Vector3.new(-474, 66, -97),
	[1568] = Vector3.new(-474, 66, -84),
	[1569] = Vector3.new(-461, 66, -110),
	[1570] = Vector3.new(-461, 66, -97),
	[1571] = Vector3.new(-461, 66, -84),
	[1573] = Vector3.new(-448, 66, -97),
	[1574] = Vector3.new(-448, 66, -84),
	[1576] = Vector3.new(-435, 66, -97),
	[1577] = Vector3.new(-435, 66, -84),
	[1580] = Vector3.new(-422, 66, -84),
	[1583] = Vector3.new(-409, 66, -84),
	[1585] = Vector3.new(-396, 66, -97),
	[1586] = Vector3.new(-396, 66, -84),
	[1587] = Vector3.new(-383, 66, -110),
	[1588] = Vector3.new(-383, 66, -97),
	[1589] = Vector3.new(-383, 66, -84),
	[1590] = Vector3.new(-474, 88, -129),
	[1591] = Vector3.new(-474, 88, -116),
	[1592] = Vector3.new(-461, 88, -129),
	[1593] = Vector3.new(-461, 88, -116),
	[1594] = Vector3.new(-448, 88, -129),
	[1595] = Vector3.new(-448, 88, -116),
	[1596] = Vector3.new(-435, 88, -129),
	[1597] = Vector3.new(-435, 88, -116),
	[1598] = Vector3.new(-422, 88, -129),
	[1599] = Vector3.new(-422, 88, -116),
	[1600] = Vector3.new(-409, 88, -129),
	[1601] = Vector3.new(-409, 88, -116),
	[1602] = Vector3.new(-396, 88, -129),
	[1603] = Vector3.new(-396, 88, -116),
	[1604] = Vector3.new(-383, 88, -129),
	[1605] = Vector3.new(-383, 88, -116),
	[1606] = Vector3.new(-396, 88, -245),
	[1607] = Vector3.new(-396, 88, -232),
	[1608] = Vector3.new(-396, 88, -219),
	[1609] = Vector3.new(-396, 88, -206),
	[1610] = Vector3.new(-396, 88, -193),
	[1611] = Vector3.new(-396, 88, -180),
	[1612] = Vector3.new(-396, 88, -167),
	[1613] = Vector3.new(-396, 88, -154),
	[1614] = Vector3.new(-396, 88, -141),
	[1615] = Vector3.new(-383, 88, -245),
	[1616] = Vector3.new(-383, 88, -232),
	[1617] = Vector3.new(-383, 88, -219),
	[1618] = Vector3.new(-383, 88, -206),
	[1619] = Vector3.new(-383, 88, -193),
	[1620] = Vector3.new(-383, 88, -180),
	[1621] = Vector3.new(-383, 88, -167),
	[1622] = Vector3.new(-383, 88, -154),
	[1623] = Vector3.new(-383, 88, -141),
	[1624] = Vector3.new(-472, 102, -247),
	[1625] = Vector3.new(-472, 102, -234),
	[1626] = Vector3.new(-472, 102, -221),
	[1627] = Vector3.new(-472, 102, -208),
	[1628] = Vector3.new(-459, 102, -247),
	[1629] = Vector3.new(-459, 102, -234),
	[1630] = Vector3.new(-459, 102, -221),
	[1631] = Vector3.new(-459, 102, -208),
	[1632] = Vector3.new(-446, 102, -247),
	[1633] = Vector3.new(-446, 102, -234),
	[1634] = Vector3.new(-446, 102, -221),
	[1635] = Vector3.new(-446, 102, -208),
	[1636] = Vector3.new(-470, 109, -188),
	[1637] = Vector3.new(-470, 109, -175),
	[1638] = Vector3.new(-470, 109, -162),
	[1639] = Vector3.new(-470, 109, -149),
	[1640] = Vector3.new(-470, 109, -136),
	[1641] = Vector3.new(-457, 109, -188),
	[1644] = Vector3.new(-457, 109, -149),
	[1645] = Vector3.new(-457, 109, -136),
	[1646] = Vector3.new(-444, 109, -188),
	[1649] = Vector3.new(-444, 109, -149),
	[1650] = Vector3.new(-444, 109, -136),
	[1651] = Vector3.new(-431, 109, -188),
	[1652] = Vector3.new(-431, 109, -175),
	[1655] = Vector3.new(-431, 109, -136),
	[1656] = Vector3.new(-418, 109, -188),
	[1657] = Vector3.new(-418, 109, -175),
	[1658] = Vector3.new(-418, 109, -162),
	[1659] = Vector3.new(-418, 109, -149),
	[1660] = Vector3.new(-418, 109, -136),
	[1661] = Vector3.new(-405, 109, -188),
	[1662] = Vector3.new(-405, 109, -175),
	[1663] = Vector3.new(-405, 109, -162),
	[1664] = Vector3.new(-405, 109, -149),
	[1665] = Vector3.new(-405, 109, -136),
	[1667] = Vector3.new(-531, 66, -10),
	[1668] = Vector3.new(-531, 66, 3),
	[1669] = Vector3.new(-531, 66, 16),
	[1671] = Vector3.new(-518, 66, -23),
	[1675] = Vector3.new(-518, 66, 29),
	[1676] = Vector3.new(-505, 66, -23),
	[1680] = Vector3.new(-505, 66, 29),
	[1681] = Vector3.new(-492, 66, -23),
	[1682] = Vector3.new(-492, 66, -10),
	[1683] = Vector3.new(-492, 66, 3),
	[1684] = Vector3.new(-492, 66, 16),
	[1685] = Vector3.new(-492, 66, 29),
	[1686] = Vector3.new(-479, 66, -23),
	[1687] = Vector3.new(-479, 66, -10),
	[1688] = Vector3.new(-479, 66, 3),
	[1689] = Vector3.new(-479, 66, 16),
	[1690] = Vector3.new(-479, 66, 29),
	[1691] = Vector3.new(-466, 66, -23),
	[1692] = Vector3.new(-466, 66, -10),
	[1693] = Vector3.new(-466, 66, 3),
	[1694] = Vector3.new(-466, 66, 16),
	[1695] = Vector3.new(-466, 66, 29),
	[1696] = Vector3.new(197, 66, -247),
	[1697] = Vector3.new(197, 66, -234),
	[1698] = Vector3.new(197, 66, -221),
	[1699] = Vector3.new(197, 66, -208),
	[1700] = Vector3.new(197, 66, -195),
	[1701] = Vector3.new(197, 66, -182),
	[1702] = Vector3.new(197, 66, -169),
	[1703] = Vector3.new(210, 66, -247),
	[1704] = Vector3.new(210, 66, -234),
	[1705] = Vector3.new(210, 66, -221),
	[1706] = Vector3.new(210, 66, -208),
	[1707] = Vector3.new(210, 66, -195),
	[1708] = Vector3.new(210, 66, -182),
	[1709] = Vector3.new(210, 66, -169),
	[1710] = Vector3.new(223, 66, -247),
	[1711] = Vector3.new(223, 66, -234),
	[1712] = Vector3.new(223, 66, -221),
	[1713] = Vector3.new(223, 66, -208),
	[1714] = Vector3.new(223, 66, -195),
	[1715] = Vector3.new(223, 66, -182),
	[1716] = Vector3.new(223, 66, -169),
	[1717] = Vector3.new(236, 66, -247),
	[1718] = Vector3.new(236, 66, -234),
	[1719] = Vector3.new(236, 66, -221),
	[1720] = Vector3.new(236, 66, -208),
	[1721] = Vector3.new(236, 66, -195),
	[1722] = Vector3.new(236, 66, -182),
	[1723] = Vector3.new(236, 66, -169),
	[1724] = Vector3.new(249, 66, -247),
	[1725] = Vector3.new(249, 66, -234),
	[1726] = Vector3.new(249, 66, -221),
	[1727] = Vector3.new(249, 66, -208),
	[1728] = Vector3.new(249, 66, -195),
	[1729] = Vector3.new(249, 66, -182),
	[1730] = Vector3.new(249, 66, -169),
	[1731] = Vector3.new(262, 66, -247),
	[1732] = Vector3.new(262, 66, -234),
	[1733] = Vector3.new(262, 66, -221),
	[1734] = Vector3.new(262, 66, -208),
	[1735] = Vector3.new(262, 66, -195),
	[1736] = Vector3.new(262, 66, -182),
	[1737] = Vector3.new(262, 66, -169),
	[1738] = Vector3.new(275, 66, -247),
	[1739] = Vector3.new(275, 66, -234),
	[1740] = Vector3.new(275, 66, -221),
	[1741] = Vector3.new(275, 66, -208),
	[1742] = Vector3.new(275, 66, -195),
	[1743] = Vector3.new(275, 66, -182),
	[1744] = Vector3.new(275, 66, -169),
	[1745] = Vector3.new(288, 66, -247),
	[1746] = Vector3.new(288, 66, -234),
	[1747] = Vector3.new(288, 66, -221),
	[1748] = Vector3.new(288, 66, -208),
	[1749] = Vector3.new(288, 66, -195),
	[1750] = Vector3.new(288, 66, -182),
	[1751] = Vector3.new(288, 66, -169),
	[1752] = Vector3.new(301, 66, -247),
	[1753] = Vector3.new(301, 66, -234),
	[1754] = Vector3.new(301, 66, -221),
	[1755] = Vector3.new(301, 66, -208),
	[1756] = Vector3.new(301, 66, -195),
	[1757] = Vector3.new(301, 66, -182),
	[1758] = Vector3.new(301, 66, -169),
	[1759] = Vector3.new(314, 66, -247),
	[1760] = Vector3.new(314, 66, -234),
	[1761] = Vector3.new(314, 66, -221),
	[1762] = Vector3.new(314, 66, -208),
	[1763] = Vector3.new(314, 66, -195),
	[1764] = Vector3.new(314, 66, -182),
	[1765] = Vector3.new(314, 66, -169),
	[1766] = Vector3.new(130, 66, -139),
	[1767] = Vector3.new(130, 66, -126),
	[1768] = Vector3.new(130, 66, -113),
	[1769] = Vector3.new(130, 66, -100),
	[1770] = Vector3.new(130, 66, -87),
	[1771] = Vector3.new(143, 66, -139),
	[1772] = Vector3.new(143, 66, -126),
	[1773] = Vector3.new(143, 66, -113),
	[1774] = Vector3.new(143, 66, -100),
	[1775] = Vector3.new(143, 66, -87),
	[1776] = Vector3.new(156, 66, -139),
	[1777] = Vector3.new(156, 66, -126),
	[1778] = Vector3.new(156, 66, -113),
	[1779] = Vector3.new(156, 66, -100),
	[1780] = Vector3.new(156, 66, -87),
	[1781] = Vector3.new(169, 66, -139),
	[1782] = Vector3.new(169, 66, -126),
	[1783] = Vector3.new(169, 66, -113),
	[1784] = Vector3.new(169, 66, -100),
	[1785] = Vector3.new(169, 66, -87),
	[1786] = Vector3.new(182, 66, -139),
	[1787] = Vector3.new(182, 66, -126),
	[1788] = Vector3.new(182, 66, -113),
	[1789] = Vector3.new(182, 66, -100),
	[1790] = Vector3.new(182, 66, -87),
	[1792] = Vector3.new(195, 66, -126),
	[1793] = Vector3.new(195, 66, -113),
	[1794] = Vector3.new(195, 66, -100),
	[1795] = Vector3.new(195, 66, -87),
	[1797] = Vector3.new(208, 66, -126),
	[1798] = Vector3.new(208, 66, -113),
	[1799] = Vector3.new(208, 66, -100),
	[1800] = Vector3.new(208, 66, -87),
	[1801] = Vector3.new(221, 66, -139),
	[1802] = Vector3.new(221, 66, -126),
	[1803] = Vector3.new(221, 66, -113),
	[1804] = Vector3.new(221, 66, -100),
	[1805] = Vector3.new(221, 66, -87),
	[1806] = Vector3.new(234, 66, -139),
	[1807] = Vector3.new(234, 66, -126),
	[1808] = Vector3.new(234, 66, -113),
	[1809] = Vector3.new(234, 66, -100),
	[1810] = Vector3.new(234, 66, -87),
	[1811] = Vector3.new(247, 66, -139),
	[1812] = Vector3.new(247, 66, -126),
	[1813] = Vector3.new(247, 66, -113),
	[1814] = Vector3.new(247, 66, -100),
	[1815] = Vector3.new(247, 66, -87),
	[1816] = Vector3.new(260, 66, -139),
	[1817] = Vector3.new(260, 66, -126),
	[1818] = Vector3.new(260, 66, -113),
	[1819] = Vector3.new(260, 66, -100),
	[1820] = Vector3.new(260, 66, -87),
	[1821] = Vector3.new(273, 66, -139),
	[1822] = Vector3.new(273, 66, -126),
	[1823] = Vector3.new(273, 66, -113),
	[1824] = Vector3.new(273, 66, -100),
	[1825] = Vector3.new(273, 66, -87),
	[1826] = Vector3.new(286, 66, -139),
	[1827] = Vector3.new(286, 66, -126),
	[1828] = Vector3.new(286, 66, -113),
	[1829] = Vector3.new(286, 66, -100),
	[1830] = Vector3.new(286, 66, -87),
	[1831] = Vector3.new(-389, 18, 90),
	[1832] = Vector3.new(-389, 18, 103),
	[1833] = Vector3.new(-389, 18, 116),
	[1838] = Vector3.new(-376, 18, 90),
	[1839] = Vector3.new(-376, 18, 103),
	[1840] = Vector3.new(-376, 18, 116),
	[1841] = Vector3.new(-376, 18, 129),
	[1842] = Vector3.new(-376, 18, 142),
	[1843] = Vector3.new(-376, 18, 155),
	[1844] = Vector3.new(-376, 18, 168),
	[1845] = Vector3.new(-363, 18, 90),
	[1846] = Vector3.new(-363, 18, 103),
	[1847] = Vector3.new(-363, 18, 116),
	[1848] = Vector3.new(-363, 18, 129),
	[1849] = Vector3.new(-363, 18, 142),
	[1850] = Vector3.new(-363, 18, 155),
	[1851] = Vector3.new(-363, 18, 168),
	[1852] = Vector3.new(-350, 18, 90),
	[1853] = Vector3.new(-350, 18, 103),
	[1854] = Vector3.new(-350, 18, 116),
	[1855] = Vector3.new(-350, 18, 129),
	[1856] = Vector3.new(-350, 18, 142),
	[1857] = Vector3.new(-350, 18, 155),
	[1858] = Vector3.new(-350, 18, 168),
	[1859] = Vector3.new(-337, 18, 90),
	[1860] = Vector3.new(-337, 18, 103),
	[1861] = Vector3.new(-337, 18, 116),
	[1862] = Vector3.new(-337, 18, 129),
	[1863] = Vector3.new(-337, 18, 142),
	[1864] = Vector3.new(-337, 18, 155),
	[1865] = Vector3.new(-337, 18, 168),
	[1866] = Vector3.new(-324, 18, 90),
	[1867] = Vector3.new(-324, 18, 103),
	[1868] = Vector3.new(-324, 18, 116),
	[1869] = Vector3.new(-324, 18, 129),
	[1870] = Vector3.new(-324, 18, 142),
	[1871] = Vector3.new(-324, 18, 155),
	[1872] = Vector3.new(-324, 18, 168),
	[1873] = Vector3.new(-311, 18, 90),
	[1874] = Vector3.new(-311, 18, 103),
	[1875] = Vector3.new(-311, 18, 116),
	[1876] = Vector3.new(-311, 18, 129),
	[1877] = Vector3.new(-311, 18, 142),
	[1878] = Vector3.new(-311, 18, 155),
	[1879] = Vector3.new(-311, 18, 168),
	[1880] = Vector3.new(-298, 18, 90),
	[1881] = Vector3.new(-298, 18, 103),
	[1882] = Vector3.new(-298, 18, 116),
	[1883] = Vector3.new(-298, 18, 129),
	[1884] = Vector3.new(-298, 18, 142),
	[1885] = Vector3.new(-298, 18, 155),
	[1886] = Vector3.new(-298, 18, 168),
	[1887] = Vector3.new(-285, 18, 90),
	[1888] = Vector3.new(-285, 18, 103),
	[1889] = Vector3.new(-285, 18, 116),
	[1890] = Vector3.new(-285, 18, 129),
	[1891] = Vector3.new(-285, 18, 142),
	[1892] = Vector3.new(-285, 18, 155),
	[1893] = Vector3.new(-285, 18, 168),
	[1894] = Vector3.new(-272, 18, 90),
	[1895] = Vector3.new(-272, 18, 103),
	[1896] = Vector3.new(-272, 18, 116),
	[1897] = Vector3.new(-272, 18, 129),
	[1898] = Vector3.new(-272, 18, 142),
	[1899] = Vector3.new(-272, 18, 155),
	[1900] = Vector3.new(-272, 18, 168),
	[1906] = Vector3.new(-379, 18, 188),
	[1907] = Vector3.new(-379, 18, 201),
	[1908] = Vector3.new(-379, 18, 214),
	[1909] = Vector3.new(-379, 18, 227),
	[1910] = Vector3.new(-379, 18, 240),
	[1911] = Vector3.new(-366, 18, 188),
	[1912] = Vector3.new(-366, 18, 201),
	[1913] = Vector3.new(-366, 18, 214),
	[1914] = Vector3.new(-366, 18, 227),
	[1915] = Vector3.new(-366, 18, 240),
	[1916] = Vector3.new(-353, 18, 188),
	[1917] = Vector3.new(-353, 18, 201),
	[1918] = Vector3.new(-353, 18, 214),
	[1919] = Vector3.new(-353, 18, 227),
	[1920] = Vector3.new(-353, 18, 240),
	[1921] = Vector3.new(-340, 18, 188),
	[1922] = Vector3.new(-340, 18, 201),
	[1923] = Vector3.new(-340, 18, 214),
	[1924] = Vector3.new(-340, 18, 227),
	[1925] = Vector3.new(-340, 18, 240),
	[1926] = Vector3.new(-327, 18, 188),
	[1927] = Vector3.new(-327, 18, 201),
	[1928] = Vector3.new(-327, 18, 214),
	[1929] = Vector3.new(-327, 18, 227),
	[1930] = Vector3.new(-327, 18, 240),
	[1931] = Vector3.new(-314, 18, 188),
	[1932] = Vector3.new(-314, 18, 201),
	[1933] = Vector3.new(-314, 18, 214),
	[1934] = Vector3.new(-314, 18, 227),
	[1935] = Vector3.new(-314, 18, 240),
	[1936] = Vector3.new(-423, 44, 264),
	[1937] = Vector3.new(-423, 44, 277),
	[1938] = Vector3.new(-423, 44, 290),
	[1939] = Vector3.new(-423, 44, 303),
	[1940] = Vector3.new(-410, 44, 264),
	[1943] = Vector3.new(-410, 44, 303),
	[1944] = Vector3.new(-397, 44, 264),
	[1945] = Vector3.new(-397, 44, 277),
	[1946] = Vector3.new(-397, 44, 290),
	[1947] = Vector3.new(-397, 44, 303),
	[1948] = Vector3.new(-384, 44, 264),
	[1949] = Vector3.new(-384, 44, 277),
	[1950] = Vector3.new(-384, 44, 290),
	[1951] = Vector3.new(-384, 44, 303),
	[1952] = Vector3.new(-371, 44, 264),
	[1953] = Vector3.new(-371, 44, 277),
	[1954] = Vector3.new(-371, 44, 290),
	[1955] = Vector3.new(-371, 44, 303),
	[1956] = Vector3.new(-358, 44, 264),
	[1957] = Vector3.new(-358, 44, 277),
	[1958] = Vector3.new(-358, 44, 290),
	[1959] = Vector3.new(-358, 44, 303),
	[1961] = Vector3.new(-345, 44, 277),
	[1962] = Vector3.new(-345, 44, 290),
	[1963] = Vector3.new(-345, 44, 303),
	[1965] = Vector3.new(-332, 44, 277),
	[1966] = Vector3.new(-332, 44, 290),
	[1967] = Vector3.new(-332, 44, 303),
	[1969] = Vector3.new(-319, 44, 277),
	[1970] = Vector3.new(-319, 44, 290),
	[1971] = Vector3.new(-319, 44, 303),
	[1973] = Vector3.new(-306, 44, 277),
	[1974] = Vector3.new(-306, 44, 290),
	[1975] = Vector3.new(-306, 44, 303),
	[1977] = Vector3.new(-293, 44, 277),
	[1978] = Vector3.new(-293, 44, 290),
	[1979] = Vector3.new(-293, 44, 303),
	[1980] = Vector3.new(-385, 18, 317),
	[1981] = Vector3.new(-385, 18, 330),
	[1982] = Vector3.new(-372, 18, 317),
	[1984] = Vector3.new(-359, 18, 317),
	[1985] = Vector3.new(-359, 18, 330),
	[1986] = Vector3.new(-346, 18, 317),
	[1987] = Vector3.new(-346, 18, 330),
	[1988] = Vector3.new(-333, 18, 317),
	[1989] = Vector3.new(-333, 18, 330),
	[1990] = Vector3.new(-320, 18, 317),
	[1991] = Vector3.new(-320, 18, 330),
	[1992] = Vector3.new(-307, 18, 317),
	[1993] = Vector3.new(-307, 18, 330),
	[1994] = Vector3.new(-294, 18, 317),
	[1995] = Vector3.new(-294, 18, 330),
	[1996] = Vector3.new(-281, 18, 317),
	[1997] = Vector3.new(-281, 18, 330),
	[1998] = Vector3.new(-382, 66, 175),
	[1999] = Vector3.new(-382, 66, 188),
	[2005] = Vector3.new(-369, 66, 175),
	[2006] = Vector3.new(-369, 66, 188),
	[2010] = Vector3.new(-369, 66, 240),
	[2011] = Vector3.new(-369, 66, 253),
	[2012] = Vector3.new(-356, 66, 175),
	[2013] = Vector3.new(-356, 66, 188),
	[2017] = Vector3.new(-356, 66, 240),
	[2018] = Vector3.new(-356, 66, 253),
	[2019] = Vector3.new(-343, 66, 175),
	[2020] = Vector3.new(-343, 66, 188),
	[2021] = Vector3.new(-343, 66, 201),
	[2022] = Vector3.new(-343, 66, 214),
	[2023] = Vector3.new(-343, 66, 227),
	[2024] = Vector3.new(-343, 66, 240),
	[2026] = Vector3.new(-330, 66, 175),
	[2027] = Vector3.new(-330, 66, 188),
	[2028] = Vector3.new(-330, 66, 201),
	[2029] = Vector3.new(-330, 66, 214),
	[2030] = Vector3.new(-330, 66, 227),
	[2031] = Vector3.new(-330, 66, 240),
	[2033] = Vector3.new(-317, 66, 175),
	[2034] = Vector3.new(-317, 66, 188),
	[2035] = Vector3.new(-317, 66, 201),
	[2036] = Vector3.new(-317, 66, 214),
	[2037] = Vector3.new(-317, 66, 227),
	[2038] = Vector3.new(-316, 66, 237),
	[2039] = Vector3.new(-317, 66, 253),
	[2040] = Vector3.new(-304, 66, 175),
	[2041] = Vector3.new(-304, 66, 188),
	[2042] = Vector3.new(-304, 66, 201),
	[2043] = Vector3.new(-304, 66, 214),
	[2044] = Vector3.new(-304, 66, 227),
	[2045] = Vector3.new(-304, 66, 240),
	[2046] = Vector3.new(-304, 66, 253),
	[2047] = Vector3.new(-379, 48, 359),
	[2048] = Vector3.new(-379, 48, 372),
	[2049] = Vector3.new(-379, 48, 385),
	[2050] = Vector3.new(-379, 48, 398),
	[2051] = Vector3.new(-366, 48, 359),
	[2052] = Vector3.new(-366, 48, 372),
	[2053] = Vector3.new(-366, 48, 385),
	[2054] = Vector3.new(-366, 48, 398),
	[2055] = Vector3.new(-353, 48, 359),
	[2056] = Vector3.new(-353, 48, 372),
	[2057] = Vector3.new(-353, 48, 385),
	[2059] = Vector3.new(-340, 48, 359),
	[2060] = Vector3.new(-340, 48, 372),
	[2061] = Vector3.new(-340, 48, 385),
	[2062] = Vector3.new(-340, 48, 398),
	[2063] = Vector3.new(-327, 48, 359),
	[2064] = Vector3.new(-327, 48, 372),
	[2065] = Vector3.new(-327, 48, 385),
	[2066] = Vector3.new(-327, 48, 398),
	[2067] = Vector3.new(-314, 48, 359),
	[2068] = Vector3.new(-314, 48, 372),
	[2069] = Vector3.new(-314, 48, 385),
	[2070] = Vector3.new(-314, 48, 398),
	[2071] = Vector3.new(-301, 48, 359),
	[2072] = Vector3.new(-301, 48, 372),
	[2073] = Vector3.new(-301, 48, 385),
	[2074] = Vector3.new(-301, 48, 398),
	[2075] = Vector3.new(-523, 48, 384),
	[2076] = Vector3.new(-523, 48, 397),
	[2077] = Vector3.new(-523, 48, 410),
	[2078] = Vector3.new(-510, 48, 384),
	[2079] = Vector3.new(-510, 48, 397),
	[2080] = Vector3.new(-510, 48, 410),
	[2081] = Vector3.new(-497, 48, 384),
	[2082] = Vector3.new(-497, 48, 397),
	[2084] = Vector3.new(-484, 48, 384),
	[2085] = Vector3.new(-484, 48, 397),
	[2087] = Vector3.new(-471, 48, 384),
	[2088] = Vector3.new(-471, 48, 397),
	[2090] = Vector3.new(-458, 48, 384),
	[2091] = Vector3.new(-458, 48, 397),
	[2093] = Vector3.new(-445, 48, 384),
	[2094] = Vector3.new(-445, 48, 397),
	[2096] = Vector3.new(-432, 48, 384),
	[2097] = Vector3.new(-432, 48, 397),
	[2099] = Vector3.new(-419, 48, 384),
	[2100] = Vector3.new(-419, 48, 397),
	[2103] = Vector3.new(-406, 48, 397),
	[2105] = Vector3.new(-393, 48, 384),
	[2106] = Vector3.new(-393, 48, 397),
	[2107] = Vector3.new(-393, 48, 410),
	[2120] = Vector3.new(-496, 48, 427),
	[2121] = Vector3.new(-496, 48, 440),
	[2122] = Vector3.new(-496, 48, 453),
	[2123] = Vector3.new(-496, 48, 466),
	[2124] = Vector3.new(-496, 48, 479),
	[2125] = Vector3.new(-496, 48, 492),
	[2126] = Vector3.new(-496, 48, 505),
	[2127] = Vector3.new(-496, 48, 518),
	[2128] = Vector3.new(-496, 48, 531),
	[2129] = Vector3.new(-496, 48, 544),
	[2130] = Vector3.new(-496, 48, 557),
	[2131] = Vector3.new(-496, 48, 570),
	[2144] = Vector3.new(-432, 70, 426),
	[2145] = Vector3.new(-432, 70, 439),
	[2146] = Vector3.new(-432, 70, 452),
	[2147] = Vector3.new(-432, 70, 465),
	[2148] = Vector3.new(-419, 70, 426),
	[2149] = Vector3.new(-419, 70, 439),
	[2150] = Vector3.new(-419, 70, 452),
	[2151] = Vector3.new(-419, 70, 465),
	[2152] = Vector3.new(-406, 70, 426),
	[2153] = Vector3.new(-406, 70, 439),
	[2154] = Vector3.new(-406, 70, 452),
	[2155] = Vector3.new(-406, 70, 465),
	[2156] = Vector3.new(-393, 70, 426),
	[2157] = Vector3.new(-393, 70, 439),
	[2158] = Vector3.new(-393, 70, 452),
	[2159] = Vector3.new(-393, 70, 465),
	[2168] = Vector3.new(-358, 80, 449),
	[2169] = Vector3.new(-358, 80, 462),
	[2170] = Vector3.new(-345, 80, 436),
	[2171] = Vector3.new(-345, 80, 449),
	[2172] = Vector3.new(-345, 80, 462),
	[2173] = Vector3.new(-332, 80, 436),
	[2174] = Vector3.new(-332, 80, 449),
	[2175] = Vector3.new(-332, 80, 462),
	[2176] = Vector3.new(-319, 80, 436),
	[2177] = Vector3.new(-319, 80, 449),
	[2178] = Vector3.new(-319, 80, 462),
	[2179] = Vector3.new(-14, 2, 162),
	[2180] = Vector3.new(-14, 2, 175),
	[2181] = Vector3.new(-14, 2, 188),
	[2182] = Vector3.new(-14, 2, 201),
	[2183] = Vector3.new(-1, 2, 162),
	[2184] = Vector3.new(-1, 2, 175),
	[2185] = Vector3.new(-1, 2, 188),
	[2186] = Vector3.new(-1, 2, 201),
	[2187] = Vector3.new(12, 2, 162),
	[2188] = Vector3.new(12, 2, 175),
	[2189] = Vector3.new(12, 2, 188),
	[2190] = Vector3.new(12, 2, 201),
	[2191] = Vector3.new(25, 2, 162),
	[2192] = Vector3.new(25, 2, 175),
	[2193] = Vector3.new(25, 2, 188),
	[2194] = Vector3.new(25, 2, 201),
	[2195] = Vector3.new(38, 2, 162),
	[2196] = Vector3.new(38, 2, 175),
	[2197] = Vector3.new(38, 2, 188),
	[2198] = Vector3.new(38, 2, 201),
	[2199] = Vector3.new(51, 2, 162),
	[2200] = Vector3.new(51, 2, 175),
	[2201] = Vector3.new(51, 2, 188),
	[2202] = Vector3.new(51, 2, 201),
	[2203] = Vector3.new(-196, 2, 267),
	[2204] = Vector3.new(-196, 2, 280),
	[2205] = Vector3.new(-196, 2, 293),
	[2206] = Vector3.new(-196, 2, 306),
	[2207] = Vector3.new(-196, 2, 319),
	[2208] = Vector3.new(-196, 2, 332),
	[2210] = Vector3.new(-183, 2, 267),
	[2211] = Vector3.new(-183, 2, 280),
	[2212] = Vector3.new(-183, 2, 293),
	[2213] = Vector3.new(-183, 2, 306),
	[2214] = Vector3.new(-183, 2, 319),
	[2215] = Vector3.new(-183, 2, 332),
	[2217] = Vector3.new(-170, 2, 267),
	[2218] = Vector3.new(-170, 2, 280),
	[2219] = Vector3.new(-170, 2, 293),
	[2220] = Vector3.new(-170, 2, 306),
	[2221] = Vector3.new(-170, 2, 319),
	[2222] = Vector3.new(-170, 2, 332),
	[2224] = Vector3.new(-157, 2, 267),
	[2225] = Vector3.new(-157, 2, 280),
	[2226] = Vector3.new(-157, 2, 293),
	[2227] = Vector3.new(-157, 2, 306),
	[2228] = Vector3.new(-157, 2, 319),
	[2229] = Vector3.new(-157, 2, 332),
	[2231] = Vector3.new(-144, 2, 267),
	[2232] = Vector3.new(-144, 2, 280),
	[2233] = Vector3.new(-144, 2, 293),
	[2234] = Vector3.new(-144, 2, 306),
	[2235] = Vector3.new(-144, 2, 319),
	[2236] = Vector3.new(-144, 2, 332),
	[2238] = Vector3.new(-131, 2, 267),
	[2239] = Vector3.new(-131, 2, 280),
	[2240] = Vector3.new(-131, 2, 293),
	[2241] = Vector3.new(-131, 2, 306),
	[2242] = Vector3.new(-131, 2, 319),
	[2243] = Vector3.new(-131, 2, 332),
	[2245] = Vector3.new(-118, 2, 267),
	[2246] = Vector3.new(-118, 2, 280),
	[2247] = Vector3.new(-118, 2, 293),
	[2248] = Vector3.new(-118, 2, 306),
	[2249] = Vector3.new(-118, 2, 319),
	[2250] = Vector3.new(-118, 2, 332),
	[2252] = Vector3.new(-105, 2, 267),
	[2253] = Vector3.new(-105, 2, 280),
	[2254] = Vector3.new(-105, 2, 293),
	[2255] = Vector3.new(-105, 2, 306),
	[2256] = Vector3.new(-105, 2, 319),
	[2257] = Vector3.new(-105, 2, 332),
	[2259] = Vector3.new(-92, 2, 267),
	[2260] = Vector3.new(-92, 2, 280),
	[2261] = Vector3.new(-92, 2, 293),
	[2262] = Vector3.new(-92, 2, 306),
	[2263] = Vector3.new(-92, 2, 319),
	[2264] = Vector3.new(-92, 2, 332),
	[2267] = Vector3.new(-79, 2, 280),
	[2268] = Vector3.new(-79, 2, 293),
	[2269] = Vector3.new(-79, 2, 306),
	[2270] = Vector3.new(-79, 2, 319),
	[2271] = Vector3.new(-79, 2, 332),
	[2273] = Vector3.new(-66, 2, 267),
	[2274] = Vector3.new(-66, 2, 280),
	[2275] = Vector3.new(-66, 2, 293),
	[2276] = Vector3.new(-66, 2, 306),
	[2277] = Vector3.new(-66, 2, 319),
	[2278] = Vector3.new(-66, 2, 332),
	[2280] = Vector3.new(-53, 2, 267),
	[2282] = Vector3.new(-53, 2, 293),
	[2283] = Vector3.new(-53, 2, 306),
	[2284] = Vector3.new(-53, 2, 319),
	[2285] = Vector3.new(-53, 2, 332),
	[2287] = Vector3.new(-40, 2, 267),
	[2289] = Vector3.new(-40, 2, 293),
	[2290] = Vector3.new(-40, 2, 306),
	[2291] = Vector3.new(-40, 2, 319),
	[2292] = Vector3.new(-40, 2, 332),
	[2294] = Vector3.new(-27, 2, 267),
	[2295] = Vector3.new(-27, 2, 280),
	[2296] = Vector3.new(-27, 2, 293),
	[2297] = Vector3.new(-27, 2, 306),
	[2298] = Vector3.new(-27, 2, 319),
	[2299] = Vector3.new(-27, 2, 332),
	[2302] = Vector3.new(-14, 2, 280),
	[2303] = Vector3.new(-14, 2, 293),
	[2304] = Vector3.new(-14, 2, 306),
	[2305] = Vector3.new(-14, 2, 319),
	[2306] = Vector3.new(-14, 2, 332),
	[2309] = Vector3.new(-1, 2, 280),
	[2310] = Vector3.new(-1, 2, 293),
	[2311] = Vector3.new(-1, 2, 306),
	[2312] = Vector3.new(-1, 2, 319),
	[2313] = Vector3.new(-1, 2, 332),
	[2315] = Vector3.new(12, 2, 267),
	[2316] = Vector3.new(12, 2, 280),
	[2317] = Vector3.new(12, 2, 293),
	[2318] = Vector3.new(12, 2, 306),
	[2319] = Vector3.new(12, 2, 319),
	[2320] = Vector3.new(12, 2, 332),
	[2321] = Vector3.new(12, 2, 345),
	[2322] = Vector3.new(25, 2, 267),
	[2323] = Vector3.new(25, 2, 280),
	[2324] = Vector3.new(25, 2, 293),
	[2325] = Vector3.new(25, 2, 306),
	[2326] = Vector3.new(25, 2, 319),
	[2329] = Vector3.new(38, 2, 267),
	[2330] = Vector3.new(38, 2, 280),
	[2331] = Vector3.new(38, 2, 293),
	[2332] = Vector3.new(38, 2, 306),
	[2333] = Vector3.new(38, 2, 319),
	[2336] = Vector3.new(51, 2, 267),
	[2337] = Vector3.new(51, 2, 280),
	[2338] = Vector3.new(51, 2, 293),
	[2339] = Vector3.new(51, 2, 306),
	[2340] = Vector3.new(51, 2, 319),
	[2343] = Vector3.new(-273, 2, 288),
	[2344] = Vector3.new(-273, 2, 301),
	[2346] = Vector3.new(-260, 2, 288),
	[2347] = Vector3.new(-260, 2, 301),
	[2348] = Vector3.new(-260, 2, 314),
	[2349] = Vector3.new(-247, 2, 288),
	[2350] = Vector3.new(-247, 2, 301),
	[2351] = Vector3.new(-247, 2, 314),
	[2352] = Vector3.new(-234, 2, 288),
	[2353] = Vector3.new(-234, 2, 301),
	[2354] = Vector3.new(-234, 2, 314),
	[2355] = Vector3.new(-221, 2, 288),
	[2356] = Vector3.new(-221, 2, 301),
	[2357] = Vector3.new(-221, 2, 314),
	[2358] = Vector3.new(-208, 2, 288),
	[2359] = Vector3.new(-208, 2, 301),
	[2360] = Vector3.new(-208, 2, 314),
	[2361] = Vector3.new(25, 2, 133),
	[2362] = Vector3.new(25, 2, 146),
	[2363] = Vector3.new(38, 2, 133),
	[2364] = Vector3.new(38, 2, 146),
	[2366] = Vector3.new(51, 2, 146),
	[2367] = Vector3.new(67, 17, 167),
	[2368] = Vector3.new(67, 17, 180),
	[2369] = Vector3.new(67, 17, 193),
	[2370] = Vector3.new(67, 17, 206),
	[2371] = Vector3.new(67, 17, 219),
	[2372] = Vector3.new(67, 17, 232),
	[2373] = Vector3.new(67, 17, 245),
	[2374] = Vector3.new(80, 17, 167),
	[2375] = Vector3.new(80, 17, 180),
	[2376] = Vector3.new(80, 17, 193),
	[2377] = Vector3.new(80, 17, 206),
	[2378] = Vector3.new(80, 17, 219),
	[2379] = Vector3.new(80, 17, 232),
	[2380] = Vector3.new(80, 17, 245),
	[2381] = Vector3.new(93, 17, 167),
	[2382] = Vector3.new(93, 17, 180),
	[2383] = Vector3.new(93, 17, 193),
	[2384] = Vector3.new(93, 17, 206),
	[2385] = Vector3.new(93, 17, 219),
	[2386] = Vector3.new(93, 17, 232),
	[2388] = Vector3.new(-94, 18, -61),
	[2389] = Vector3.new(-94, 18, -48),
	[2390] = Vector3.new(-94, 18, -35),
	[2391] = Vector3.new(-94, 18, -22),
	[2392] = Vector3.new(-94, 18, -9),
	[2393] = Vector3.new(-94, 18, 4),
	[2394] = Vector3.new(-94, 18, 17),
	[2395] = Vector3.new(-94, 18, 30),
	[2396] = Vector3.new(-94, 18, 43),
	[2397] = Vector3.new(-81, 18, -61),
	[2398] = Vector3.new(-81, 18, -48),
	[2399] = Vector3.new(-81, 18, -35),
	[2400] = Vector3.new(-81, 18, -22),
	[2401] = Vector3.new(-81, 18, -9),
	[2402] = Vector3.new(-81, 18, 4),
	[2403] = Vector3.new(-81, 18, 17),
	[2404] = Vector3.new(-81, 18, 30),
	[2405] = Vector3.new(-81, 18, 43),
	[2406] = Vector3.new(-68, 18, -61),
	[2407] = Vector3.new(-68, 18, -48),
	[2408] = Vector3.new(-68, 18, -35),
	[2409] = Vector3.new(-68, 18, -22),
	[2410] = Vector3.new(-68, 18, -9),
	[2411] = Vector3.new(-68, 18, 4),
	[2412] = Vector3.new(-68, 18, 17),
	[2413] = Vector3.new(-68, 18, 30),
	[2414] = Vector3.new(-68, 18, 43),
	[2415] = Vector3.new(-55, 18, -61),
	[2416] = Vector3.new(-55, 18, -48),
	[2417] = Vector3.new(-55, 18, -35),
	[2418] = Vector3.new(-55, 18, -22),
	[2419] = Vector3.new(-55, 18, -9),
	[2420] = Vector3.new(-55, 18, 4),
	[2421] = Vector3.new(-55, 18, 17),
	[2422] = Vector3.new(-55, 18, 30),
	[2423] = Vector3.new(-55, 18, 43),
	[2424] = Vector3.new(-42, 18, -61),
	[2425] = Vector3.new(-42, 18, -48),
	[2426] = Vector3.new(-42, 18, -35),
	[2427] = Vector3.new(-42, 18, -22),
	[2428] = Vector3.new(-42, 18, -9),
	[2429] = Vector3.new(-42, 18, 4),
	[2430] = Vector3.new(-42, 18, 17),
	[2431] = Vector3.new(-42, 18, 30),
	[2432] = Vector3.new(-42, 18, 43),
	[2433] = Vector3.new(-29, 18, -61),
	[2434] = Vector3.new(-29, 18, -48),
	[2435] = Vector3.new(-29, 18, -35),
	[2436] = Vector3.new(-29, 18, -22),
	[2437] = Vector3.new(-29, 18, -9),
	[2438] = Vector3.new(-29, 18, 4),
	[2439] = Vector3.new(-29, 18, 17),
	[2440] = Vector3.new(-29, 18, 30),
	[2441] = Vector3.new(-29, 18, 43),
	[2442] = Vector3.new(-16, 18, -61),
	[2443] = Vector3.new(-16, 18, -48),
	[2444] = Vector3.new(-16, 18, -35),
	[2445] = Vector3.new(-16, 18, -22),
	[2446] = Vector3.new(-16, 18, -9),
	[2447] = Vector3.new(-16, 18, 4),
	[2448] = Vector3.new(-16, 18, 17),
	[2449] = Vector3.new(-16, 18, 30),
	[2450] = Vector3.new(-16, 18, 43),
	[2451] = Vector3.new(-3, 18, -61),
	[2452] = Vector3.new(-3, 18, -48),
	[2453] = Vector3.new(-3, 18, -35),
	[2454] = Vector3.new(-3, 18, -22),
	[2455] = Vector3.new(-3, 18, -9),
	[2456] = Vector3.new(-3, 18, 4),
	[2457] = Vector3.new(-3, 18, 17),
	[2458] = Vector3.new(-3, 18, 30),
	[2459] = Vector3.new(-3, 18, 43),
	[2460] = Vector3.new(10, 18, -61),
	[2461] = Vector3.new(10, 18, -48),
	[2462] = Vector3.new(10, 18, -35),
	[2463] = Vector3.new(10, 18, -22),
	[2464] = Vector3.new(10, 18, -9),
	[2465] = Vector3.new(10, 18, 4),
	[2466] = Vector3.new(10, 18, 17),
	[2467] = Vector3.new(10, 18, 30),
	[2468] = Vector3.new(10, 18, 43),
	[2470] = Vector3.new(64, 63, 272),
	[2471] = Vector3.new(64, 63, 285),
	[2473] = Vector3.new(64, 63, 311),
	[2474] = Vector3.new(64, 63, 324),
	[2475] = Vector3.new(77, 63, 259),
	[2476] = Vector3.new(77, 63, 272),
	[2477] = Vector3.new(77, 63, 285),
	[2478] = Vector3.new(77, 63, 298),
	[2479] = Vector3.new(77, 63, 311),
	[2480] = Vector3.new(77, 63, 324),
	[2481] = Vector3.new(90, 63, 259),
	[2482] = Vector3.new(90, 63, 272),
	[2483] = Vector3.new(90, 63, 285),
	[2484] = Vector3.new(90, 63, 298),
	[2485] = Vector3.new(90, 63, 311),
	[2486] = Vector3.new(90, 63, 324),
	[2487] = Vector3.new(103, 63, 259),
	[2488] = Vector3.new(103, 63, 272),
	[2489] = Vector3.new(103, 63, 285),
	[2490] = Vector3.new(103, 63, 298),
	[2491] = Vector3.new(103, 63, 311),
	[2493] = Vector3.new(-218, 18, -61),
	[2494] = Vector3.new(-218, 18, -48),
	[2495] = Vector3.new(-218, 18, -35),
	[2496] = Vector3.new(-218, 18, -22),
	[2497] = Vector3.new(-218, 18, -9),
	[2498] = Vector3.new(-218, 18, 4),
	[2499] = Vector3.new(-218, 18, 17),
	[2500] = Vector3.new(-218, 18, 30),
	[2501] = Vector3.new(-218, 18, 43),
	[2502] = Vector3.new(-205, 18, -61),
	[2503] = Vector3.new(-205, 18, -48),
	[2504] = Vector3.new(-205, 18, -35),
	[2505] = Vector3.new(-205, 18, -22),
	[2506] = Vector3.new(-205, 18, -9),
	[2507] = Vector3.new(-205, 18, 4),
	[2508] = Vector3.new(-205, 18, 17),
	[2509] = Vector3.new(-205, 18, 30),
	[2510] = Vector3.new(-205, 18, 43),
	[2511] = Vector3.new(-192, 18, -61),
	[2512] = Vector3.new(-192, 18, -48),
	[2513] = Vector3.new(-192, 18, -35),
	[2514] = Vector3.new(-192, 18, -22),
	[2515] = Vector3.new(-192, 18, -9),
	[2516] = Vector3.new(-192, 18, 4),
	[2517] = Vector3.new(-192, 18, 17),
	[2518] = Vector3.new(-192, 18, 30),
	[2519] = Vector3.new(-192, 18, 43),
	[2520] = Vector3.new(-179, 18, -61),
	[2521] = Vector3.new(-179, 18, -48),
	[2522] = Vector3.new(-179, 18, -35),
	[2523] = Vector3.new(-179, 18, -22),
	[2524] = Vector3.new(-179, 18, -9),
	[2525] = Vector3.new(-179, 18, 4),
	[2526] = Vector3.new(-179, 18, 17),
	[2527] = Vector3.new(-179, 18, 30),
	[2528] = Vector3.new(-179, 18, 43),
	[2529] = Vector3.new(-166, 18, -61),
	[2530] = Vector3.new(-166, 18, -48),
	[2531] = Vector3.new(-166, 18, -35),
	[2532] = Vector3.new(-166, 18, -22),
	[2533] = Vector3.new(-166, 18, -9),
	[2534] = Vector3.new(-166, 18, 4),
	[2535] = Vector3.new(-166, 18, 17),
	[2536] = Vector3.new(-166, 18, 30),
	[2537] = Vector3.new(-166, 18, 43),
	[2538] = Vector3.new(-153, 18, -61),
	[2539] = Vector3.new(-153, 18, -48),
	[2540] = Vector3.new(-153, 18, -35),
	[2541] = Vector3.new(-153, 18, -22),
	[2542] = Vector3.new(-153, 18, -9),
	[2543] = Vector3.new(-153, 18, 4),
	[2544] = Vector3.new(-153, 18, 17),
	[2545] = Vector3.new(-153, 18, 30),
	[2546] = Vector3.new(-153, 18, 43),
	[2547] = Vector3.new(-140, 18, -61),
	[2548] = Vector3.new(-140, 18, -48),
	[2549] = Vector3.new(-140, 18, -35),
	[2550] = Vector3.new(-140, 18, -22),
	[2551] = Vector3.new(-140, 18, -9),
	[2552] = Vector3.new(-140, 18, 4),
	[2553] = Vector3.new(-140, 18, 17),
	[2554] = Vector3.new(-140, 18, 30),
	[2555] = Vector3.new(-140, 18, 43),
	[2556] = Vector3.new(378, 94, -221),
	[2557] = Vector3.new(378, 94, -208),
	[2558] = Vector3.new(378, 94, -195),
	[2559] = Vector3.new(378, 94, -182),
	[2560] = Vector3.new(378, 94, -169),
	[2561] = Vector3.new(378, 94, -156),
	[2562] = Vector3.new(378, 94, -143),
	[2563] = Vector3.new(378, 94, -130),
	[2564] = Vector3.new(391, 94, -221),
	[2565] = Vector3.new(391, 94, -208),
	[2566] = Vector3.new(391, 94, -195),
	[2567] = Vector3.new(391, 94, -182),
	[2568] = Vector3.new(391, 94, -169),
	[2569] = Vector3.new(391, 94, -156),
	[2570] = Vector3.new(391, 94, -143),
	[2571] = Vector3.new(391, 94, -130),
	[2572] = Vector3.new(404, 94, -221),
	[2573] = Vector3.new(404, 94, -208),
	[2574] = Vector3.new(404, 94, -195),
	[2575] = Vector3.new(404, 94, -182),
	[2576] = Vector3.new(404, 94, -169),
	[2577] = Vector3.new(404, 94, -156),
	[2578] = Vector3.new(404, 94, -143),
	[2579] = Vector3.new(404, 94, -130),
	[2580] = Vector3.new(417, 94, -221),
	[2581] = Vector3.new(417, 94, -208),
	[2582] = Vector3.new(417, 94, -195),
	[2583] = Vector3.new(417, 94, -182),
	[2584] = Vector3.new(417, 94, -169),
	[2585] = Vector3.new(417, 94, -156),
	[2586] = Vector3.new(417, 94, -143),
	[2587] = Vector3.new(417, 94, -130),
	[2588] = Vector3.new(430, 94, -221),
	[2589] = Vector3.new(430, 94, -208),
	[2590] = Vector3.new(430, 94, -195),
	[2591] = Vector3.new(430, 94, -182),
	[2592] = Vector3.new(430, 94, -169),
	[2593] = Vector3.new(430, 94, -156),
	[2594] = Vector3.new(430, 94, -143),
	[2595] = Vector3.new(430, 94, -130),
	[2596] = Vector3.new(443, 94, -221),
	[2597] = Vector3.new(443, 94, -208),
	[2598] = Vector3.new(443, 94, -195),
	[2599] = Vector3.new(443, 94, -182),
	[2600] = Vector3.new(443, 94, -169),
	[2601] = Vector3.new(443, 94, -156),
	[2602] = Vector3.new(443, 94, -143),
	[2603] = Vector3.new(443, 94, -130),
	[2604] = Vector3.new(456, 94, -221),
	[2605] = Vector3.new(456, 94, -208),
	[2606] = Vector3.new(456, 94, -195),
	[2607] = Vector3.new(456, 94, -182),
	[2608] = Vector3.new(456, 94, -169),
	[2609] = Vector3.new(456, 94, -156),
	[2610] = Vector3.new(456, 94, -143),
	[2611] = Vector3.new(456, 94, -130),
	[2612] = Vector3.new(469, 94, -221),
	[2613] = Vector3.new(469, 94, -208),
	[2614] = Vector3.new(469, 94, -195),
	[2615] = Vector3.new(469, 94, -182),
	[2616] = Vector3.new(469, 94, -169),
	[2617] = Vector3.new(469, 94, -156),
	[2618] = Vector3.new(469, 94, -143),
	[2619] = Vector3.new(469, 94, -130),
	[2620] = Vector3.new(-246, 2, 71),
	[2621] = Vector3.new(-246, 2, 84),
	[2622] = Vector3.new(-246, 2, 97),
	[2623] = Vector3.new(-246, 2, 110),
	[2624] = Vector3.new(-246, 2, 123),
	[2625] = Vector3.new(-246, 2, 136),
	[2626] = Vector3.new(-246, 2, 149),
	[2627] = Vector3.new(-246, 2, 162),
	[2628] = Vector3.new(-246, 2, 175),
	[2629] = Vector3.new(-246, 2, 188),
	[2630] = Vector3.new(-246, 2, 201),
	[2631] = Vector3.new(-246, 2, 214),
	[2632] = Vector3.new(-246, 2, 227),
	[2633] = Vector3.new(-246, 2, 240),
	[2635] = Vector3.new(-233, 2, 71),
	[2636] = Vector3.new(-233, 2, 84),
	[2637] = Vector3.new(-233, 2, 97),
	[2638] = Vector3.new(-233, 2, 110),
	[2639] = Vector3.new(-233, 2, 123),
	[2640] = Vector3.new(-233, 2, 136),
	[2641] = Vector3.new(-233, 2, 149),
	[2642] = Vector3.new(-233, 2, 162),
	[2643] = Vector3.new(-233, 2, 175),
	[2644] = Vector3.new(-233, 2, 188),
	[2645] = Vector3.new(-233, 2, 201),
	[2646] = Vector3.new(-233, 2, 214),
	[2647] = Vector3.new(-233, 2, 227),
	[2648] = Vector3.new(-233, 2, 240),
	[2649] = Vector3.new(-232, 2, 247),
	[2650] = Vector3.new(-220, 2, 71),
	[2651] = Vector3.new(-220, 2, 84),
	[2652] = Vector3.new(-220, 2, 97),
	[2653] = Vector3.new(-220, 2, 110),
	[2654] = Vector3.new(-220, 2, 123),
	[2655] = Vector3.new(-220, 2, 136),
	[2656] = Vector3.new(-220, 2, 149),
	[2657] = Vector3.new(-220, 2, 162),
	[2658] = Vector3.new(-220, 2, 175),
	[2659] = Vector3.new(-220, 2, 188),
	[2660] = Vector3.new(-220, 2, 201),
	[2661] = Vector3.new(-220, 2, 214),
	[2662] = Vector3.new(-220, 2, 227),
	[2663] = Vector3.new(-220, 2, 240),
	[2664] = Vector3.new(-220, 2, 253),
	[2665] = Vector3.new(-207, 2, 71),
	[2666] = Vector3.new(-207, 2, 84),
	[2667] = Vector3.new(-207, 2, 97),
	[2668] = Vector3.new(-207, 2, 110),
	[2669] = Vector3.new(-207, 2, 123),
	[2670] = Vector3.new(-207, 2, 136),
	[2671] = Vector3.new(-207, 2, 149),
	[2672] = Vector3.new(-207, 2, 162),
	[2673] = Vector3.new(-207, 2, 175),
	[2674] = Vector3.new(-207, 2, 188),
	[2675] = Vector3.new(-207, 2, 201),
	[2676] = Vector3.new(-207, 2, 214),
	[2677] = Vector3.new(-207, 2, 227),
	[2678] = Vector3.new(-207, 2, 240),
	[2679] = Vector3.new(-207, 2, 253),
	[2680] = Vector3.new(-194, 2, 71),
	[2681] = Vector3.new(-194, 2, 84),
	[2682] = Vector3.new(-194, 2, 97),
	[2683] = Vector3.new(-194, 2, 110),
	[2684] = Vector3.new(-194, 2, 123),
	[2685] = Vector3.new(-194, 2, 136),
	[2686] = Vector3.new(-194, 2, 149),
	[2687] = Vector3.new(-194, 2, 162),
	[2688] = Vector3.new(-194, 2, 175),
	[2689] = Vector3.new(-194, 2, 188),
	[2690] = Vector3.new(-194, 2, 201),
	[2691] = Vector3.new(-194, 2, 214),
	[2692] = Vector3.new(-194, 2, 227),
	[2693] = Vector3.new(-194, 2, 240),
	[2694] = Vector3.new(-194, 2, 253),
	[2695] = Vector3.new(-181, 2, 71),
	[2696] = Vector3.new(-181, 2, 84),
	[2697] = Vector3.new(-181, 2, 97),
	[2698] = Vector3.new(-181, 2, 110),
	[2699] = Vector3.new(-181, 2, 123),
	[2700] = Vector3.new(-181, 2, 136),
	[2701] = Vector3.new(-181, 2, 149),
	[2702] = Vector3.new(-181, 2, 162),
	[2703] = Vector3.new(-181, 2, 175),
	[2704] = Vector3.new(-181, 2, 188),
	[2705] = Vector3.new(-181, 2, 201),
	[2706] = Vector3.new(-181, 2, 214),
	[2707] = Vector3.new(-181, 2, 227),
	[2708] = Vector3.new(-181, 2, 240),
	[2709] = Vector3.new(-181, 2, 253),
	[2710] = Vector3.new(-168, 2, 71),
	[2711] = Vector3.new(-168, 2, 84),
	[2712] = Vector3.new(-168, 2, 97),
	[2713] = Vector3.new(-168, 2, 110),
	[2714] = Vector3.new(-168, 2, 123),
	[2715] = Vector3.new(-168, 2, 136),
	[2716] = Vector3.new(-168, 2, 149),
	[2717] = Vector3.new(-168, 2, 162),
	[2718] = Vector3.new(-168, 2, 175),
	[2719] = Vector3.new(-168, 2, 188),
	[2720] = Vector3.new(-168, 2, 201),
	[2721] = Vector3.new(-168, 2, 214),
	[2722] = Vector3.new(-168, 2, 227),
	[2723] = Vector3.new(-168, 2, 240),
	[2724] = Vector3.new(-168, 2, 253),
	[2725] = Vector3.new(-283, 17, 380),
	[2726] = Vector3.new(314, 134, 20),
	[2727] = Vector3.new(219, 2, 150),
	[2728] = Vector3.new(123, 2, 140),
	[2729] = Vector3.new(34, 6, 336),
	[2730] = Vector3.new(31, 14, 350),
	[2731] = Vector3.new(18, 14, 360),
	[2732] = Vector3.new(87, 12, 332),
	[2733] = Vector3.new(69, 12, 335),
	[2734] = Vector3.new(59, 14, 343),
	[2735] = Vector3.new(61, 14, 357),
	[2736] = Vector3.new(50, 14, 373),
	[2737] = Vector3.new(27, 14, 397),
	[2738] = Vector3.new(5, 14, 406),
	[2739] = Vector3.new(29, 14, 374),
	[2740] = Vector3.new(82, 25, 348),
	[2741] = Vector3.new(74, 26, 367),
	[2742] = Vector3.new(63, 25, 384),
	[2743] = Vector3.new(40, 33, 426),
	[2744] = Vector3.new(3, 32, 418),
	[2745] = Vector3.new(52, 32, 458),
	[2746] = Vector3.new(68, 32, 452),
	[2747] = Vector3.new(226, 45, 481),
	[2748] = Vector3.new(206, 45, 464),
	[2749] = Vector3.new(186, 45, 445),
	[2750] = Vector3.new(152, 45, 443),
	[2751] = Vector3.new(169, 45, 461),
	[2752] = Vector3.new(190, 45, 484),
	[2753] = Vector3.new(169, 45, 503),
	[2754] = Vector3.new(148, 45, 480),
	[2755] = Vector3.new(131, 45, 462),
	[2756] = Vector3.new(140, 32, 405),
	[2757] = Vector3.new(151, 32, 417),
	[2758] = Vector3.new(129, 33, 437),
	[2759] = Vector3.new(114, 33, 426),
	[2760] = Vector3.new(96, 32, 440),
	[2761] = Vector3.new(107, 32, 457),
	[2762] = Vector3.new(95, 32, 468),
	[2763] = Vector3.new(96, 32, 488),
	[2764] = Vector3.new(121, 33, 495),
	[2765] = Vector3.new(137, 33, 512),
	[2766] = Vector3.new(119, 43, 468),
	[2767] = Vector3.new(81, 32, 447),
	[2768] = Vector3.new(76, 32, 466),
	[2769] = Vector3.new(165, 32, 521),
	[2770] = Vector3.new(176, 32, 545),
	[2771] = Vector3.new(170, 32, 573),
	[2772] = Vector3.new(166, 32, 706),
	[2773] = Vector3.new(107, 32, 701),
	[2774] = Vector3.new(19, 32, 692),
	[2775] = Vector3.new(16, 50, 627),
	[2776] = Vector3.new(14, 66, 554),
	[2777] = Vector3.new(14, 66, 535),
	[2778] = Vector3.new(14, 72, 515),
	[2779] = Vector3.new(14, 73, 484),
	[2780] = Vector3.new(8, 72, 461),
	[2781] = Vector3.new(-7, 63, 460),
	[2782] = Vector3.new(32, 72, 492),
	[2783] = Vector3.new(146, 32, 527),
	[2784] = Vector3.new(150, 32, 557),
	[2785] = Vector3.new(166, 32, 558),
	[2786] = Vector3.new(135, 32, 557),
	[2787] = Vector3.new(123, 32, 556),
	[2788] = Vector3.new(122, 32, 544),
	[2789] = Vector3.new(133, 32, 544),
	[2790] = Vector3.new(122, 33, 530),
	[2791] = Vector3.new(132, 32, 530),
	[2792] = Vector3.new(33, 22, 414),
	[2793] = Vector3.new(27, 11, 348),
	[2794] = Vector3.new(16, 11, 353),
	[2795] = Vector3.new(75, 5, 293),
	[2796] = Vector3.new(-213, 13, 341),
	[2797] = Vector3.new(-222, 17, 351),
	[2798] = Vector3.new(-233, 18, 349),
	[2799] = Vector3.new(-237, 18, 339),
	[2800] = Vector3.new(-247, 18, 341),
	[2801] = Vector3.new(-245, 18, 351),
	[2802] = Vector3.new(-233, 17, 365),
	[2803] = Vector3.new(-233, 18, 387),
	[2804] = Vector3.new(-261, 17, 326),
	[2805] = Vector3.new(-232, 4, 278),
	[2807] = Vector3.new(-222, 4, 270),
	[2808] = Vector3.new(-207, 2, 261),
	[2809] = Vector3.new(-131, 5, 254),
	[2810] = Vector3.new(-131, 5, 239),
	[2811] = Vector3.new(-131, 5, 227),
	[2812] = Vector3.new(-144, 5, 253),
	[2813] = Vector3.new(-144, 5, 238),
	[2814] = Vector3.new(-157, 4, 253),
	[2815] = Vector3.new(-155, 5, 238),
	[2816] = Vector3.new(-152, 4, 219),
	[2817] = Vector3.new(-141, 5, 223),
	[2818] = Vector3.new(11, 8, 146),
	[2819] = Vector3.new(-1, 8, 146),
	[2820] = Vector3.new(-14, 8, 146),
	[2821] = Vector3.new(11, 11, 132),
	[2822] = Vector3.new(-1, 11, 132),
	[2823] = Vector3.new(-14, 11, 132),
	[2824] = Vector3.new(11, 14, 117),
	[2825] = Vector3.new(-1, 14, 117),
	[2826] = Vector3.new(-14, 14, 117),
	[2827] = Vector3.new(11, 17, 102),
	[2828] = Vector3.new(-1, 17, 102),
	[2829] = Vector3.new(-14, 17, 102),
	[2830] = Vector3.new(11, 20, 87),
	[2831] = Vector3.new(-1, 20, 87),
	[2832] = Vector3.new(-14, 20, 87),
	[2833] = Vector3.new(11, 20, 72),
	[2834] = Vector3.new(-1, 20, 72),
	[2835] = Vector3.new(-11, 20, 75),
	[2836] = Vector3.new(10, 20, 58),
	[2837] = Vector3.new(-2, 20, 57),
	[2838] = Vector3.new(-21, 20, 70),
	[2839] = Vector3.new(-15, 20, 57),
	[2840] = Vector3.new(-281, 17, 362),
	[2841] = Vector3.new(-290, 19, 351),
	[2842] = Vector3.new(-281, 19, 343),
	[2843] = Vector3.new(-261, 17, 364),
	[2844] = Vector3.new(-259, 17, 342),
	[2845] = Vector3.new(-238, 17, 356),
	[2846] = Vector3.new(-200, 6, 337),
	[2847] = Vector3.new(-47, 5, 287),
	[2848] = Vector3.new(-52, 5, 278),
	[2849] = Vector3.new(-42, 5, 278),
	[2850] = Vector3.new(-221, 14, 343),
	[2851] = Vector3.new(-225, 4, 319),
	[2852] = Vector3.new(-256, 17, 337),
	[2853] = Vector3.new(-265, 17, 343),
	[2854] = Vector3.new(55, 2, 128),
	[2855] = Vector3.new(-206, 5, 323),
	[2856] = Vector3.new(-202, 3, 328),
	[2857] = Vector3.new(-221, 15, 348),
	[2858] = Vector3.new(-216, 4, 319),
	[2859] = Vector3.new(56, 5, 218),
	[2860] = Vector3.new(104, 34, 180),
	[2861] = Vector3.new(78, 23, 149),
	[2862] = Vector3.new(256, 34, 156),
	[2863] = Vector3.new(259, 33, 184),
	[2864] = Vector3.new(282, 33, 183),
	[2865] = Vector3.new(261, 45, 252),
	[2866] = Vector3.new(261, 45, 240),
	[2867] = Vector3.new(261, 45, 227),
	[2868] = Vector3.new(261, 45, 215),
	[2869] = Vector3.new(261, 40, 202),
	[2870] = Vector3.new(278, 45, 252),
	[2871] = Vector3.new(278, 46, 240),
	[2872] = Vector3.new(278, 46, 227),
	[2873] = Vector3.new(282, 40, 204),
	[2874] = Vector3.new(292, 48, 219),
	[2875] = Vector3.new(102, 19, 173),
	[2876] = Vector3.new(102, 19, 186),
	[2877] = Vector3.new(60, 4, 218),
	[2878] = Vector3.new(288, 47, 202),
	[2879] = Vector3.new(247, 4, 107),
	[2880] = Vector3.new(247, 4, 94),
	[2881] = Vector3.new(262, 4, 94),
	[2882] = Vector3.new(262, 4, 107),
	[2883] = Vector3.new(279, 4, 133),
	[2884] = Vector3.new(291, 4, 133),
	[2885] = Vector3.new(304, 4, 133),
	[2886] = Vector3.new(345, 4, 77),
	[2887] = Vector3.new(331, 4, 66),
	[2888] = Vector3.new(345, 13, 101),
	[2889] = Vector3.new(344, 24, 131),
	[2890] = Vector3.new(289, 48, 132),
	[2891] = Vector3.new(266, 58, 131),
	[2892] = Vector3.new(268, 58, 118),
	[2893] = Vector3.new(319, 58, 133),
	[2894] = Vector3.new(286, 58, 112),
	[2895] = Vector3.new(304, 62, 105),
	[2896] = Vector3.new(273, 58, 85),
	[2897] = Vector3.new(256, 58, 77),
	[2898] = Vector3.new(256, 58, 91),
	[2899] = Vector3.new(256, 58, 115),
	[2900] = Vector3.new(256, 58, 131),
	[2901] = Vector3.new(247, 49, 103),
	[2902] = Vector3.new(-76, 20, 56),
	[2903] = Vector3.new(-95, 20, 56),
	[2904] = Vector3.new(167, 20, 51),
	[2905] = Vector3.new(205, 28, 6),
	[2906] = Vector3.new(206, 36, 32),
	[2907] = Vector3.new(209, 41, 51),
	[2908] = Vector3.new(217, 41, 49),
	[2909] = Vector3.new(216, 41, 55),
	[2910] = Vector3.new(234, 41, 55),
	[2911] = Vector3.new(217, 48, 27),
	[2912] = Vector3.new(217, 54, 9),
	[2913] = Vector3.new(217, 61, -14),
	[2914] = Vector3.new(217, 68, -37),
	[2915] = Vector3.new(217, 68, -60),
	[2916] = Vector3.new(236, 49, 27),
	[2917] = Vector3.new(237, 54, 8),
	[2918] = Vector3.new(238, 62, -16),
	[2919] = Vector3.new(239, 68, -38),
	[2920] = Vector3.new(241, 68, -63),
	[2921] = Vector3.new(217, 68, -81),
	[2922] = Vector3.new(250, 68, -36),
	[2923] = Vector3.new(251, 68, -15),
	[2924] = Vector3.new(251, 68, 14),
	[2925] = Vector3.new(251, 75, 24),
	[2926] = Vector3.new(251, 71, 35),
	[2927] = Vector3.new(256, 67, 52),
	[2928] = Vector3.new(250, 64, 62),
	[2929] = Vector3.new(262, 70, 66),
	[2930] = Vector3.new(275, 70, 66),
	[2931] = Vector3.new(289, 70, 66),
	[2932] = Vector3.new(303, 70, 66),
	[2933] = Vector3.new(317, 70, 66),
	[2934] = Vector3.new(317, 84, 80),
	[2935] = Vector3.new(303, 83, 80),
	[2936] = Vector3.new(289, 83, 80),
	[2937] = Vector3.new(275, 83, 80),
	[2938] = Vector3.new(262, 83, 80),
	[2939] = Vector3.new(275, 92, 93),
	[2940] = Vector3.new(289, 92, 93),
	[2941] = Vector3.new(303, 92, 93),
	[2942] = Vector3.new(317, 92, 93),
	[2943] = Vector3.new(317, 92, 116),
	[2944] = Vector3.new(303, 92, 116),
	[2945] = Vector3.new(289, 92, 116),
	[2946] = Vector3.new(275, 92, 116),
	[2947] = Vector3.new(262, 83, 128),
	[2948] = Vector3.new(275, 83, 128),
	[2949] = Vector3.new(289, 83, 128),
	[2950] = Vector3.new(303, 83, 128),
	[2951] = Vector3.new(317, 83, 128),
	[2952] = Vector3.new(317, 70, 142),
	[2953] = Vector3.new(303, 70, 142),
	[2954] = Vector3.new(289, 70, 142),
	[2955] = Vector3.new(275, 70, 142),
	[2956] = Vector3.new(251, 20, 61),
	[2957] = Vector3.new(252, 20, 49),
	[2958] = Vector3.new(254, 20, 37),
	[2959] = Vector3.new(258, 29, 36),
	[2960] = Vector3.new(266, 29, 37),
	[2961] = Vector3.new(266, 29, 49),
	[2962] = Vector3.new(279, 29, 49),
	[2963] = Vector3.new(279, 29, 37),
	[2964] = Vector3.new(294, 37, 49),
	[2965] = Vector3.new(294, 37, 37),
	[2966] = Vector3.new(314, 37, 49),
	[2967] = Vector3.new(314, 37, 37),
	[2968] = Vector3.new(-124, 20, 20),
	[2969] = Vector3.new(-106, 33, -23),
	[2970] = Vector3.new(-115, 33, -23),
	[2971] = Vector3.new(-122, 33, -23),
	[2972] = Vector3.new(-130, 33, -23),
	[2973] = Vector3.new(-129, 33, -34),
	[2974] = Vector3.new(-122, 33, -34),
	[2975] = Vector3.new(-115, 33, -34),
	[2976] = Vector3.new(-106, 33, -34),
	[2977] = Vector3.new(-129, 28, -13),
	[2978] = Vector3.new(-118, 26, -14),
	[2979] = Vector3.new(-112, 25, -13),
	[2980] = Vector3.new(-113, 20, -4),
	[2981] = Vector3.new(163, 20, 50),
	[2982] = Vector3.new(107, 22, -64),
	[2983] = Vector3.new(69, 19, 48),
	[2984] = Vector3.new(62, 19, 52),
	[2985] = Vector3.new(66, 19, 62),
	[2986] = Vector3.new(52, 19, 56),
	[2987] = Vector3.new(72, 19, 61),
	[2988] = Vector3.new(37, 19, 59),
	[2989] = Vector3.new(31, 19, 53),
	[2990] = Vector3.new(284, 66, -72),
	[2991] = Vector3.new(284, 88, -51),
	[2992] = Vector3.new(284, 88, -46),
	[2993] = Vector3.new(284, 6, -46),
	[2994] = Vector3.new(403, 6, -37),
	[2995] = Vector3.new(166, 67, -158),
	[2996] = Vector3.new(166, 66, -68),
	[2997] = Vector3.new(148, 66, -68),
	[2998] = Vector3.new(223, 66, -154),
	[2999] = Vector3.new(234, 66, -154),
	[3000] = Vector3.new(247, 66, -154),
	[3001] = Vector3.new(260, 66, -154),
	[3002] = Vector3.new(273, 66, -154),
	[3003] = Vector3.new(286, 66, -154),
	[3004] = Vector3.new(299, 66, -154),
	[3005] = Vector3.new(312, 66, -154),
	[3006] = Vector3.new(325, 66, -154),
	[3007] = Vector3.new(338, 66, -154),
	[3008] = Vector3.new(310, 66, -142),
	[3009] = Vector3.new(326, 66, -142),
	[3010] = Vector3.new(342, 66, -142),
	[3011] = Vector3.new(296, 66, -133),
	[3012] = Vector3.new(296, 66, -120),
	[3013] = Vector3.new(296, 66, -107),
	[3014] = Vector3.new(296, 66, -94),
	[3015] = Vector3.new(296, 66, -81),
	[3016] = Vector3.new(296, 66, -72),
	[3017] = Vector3.new(272, 66, -72),
	[3018] = Vector3.new(272, 66, -62),
	[3019] = Vector3.new(279, 66, -62),
	[3020] = Vector3.new(302, 66, -35),
	[3021] = Vector3.new(283, 66, -35),
	[3022] = Vector3.new(261, 66, -36),
	[3023] = Vector3.new(261, 66, -53),
	[3024] = Vector3.new(302, 66, -62),
	[3025] = Vector3.new(293, 82, -45),
	[3026] = Vector3.new(270, 82, -45),
	[3027] = Vector3.new(342, 66, -126),
	[3028] = Vector3.new(342, 66, -112),
	[3029] = Vector3.new(359, 66, -126),
	[3030] = Vector3.new(359, 66, -112),
	[3031] = Vector3.new(374, 66, -106),
	[3032] = Vector3.new(374, 66, -84),
	[3033] = Vector3.new(395, 66, -71),
	[3034] = Vector3.new(418, 66, -74),
	[3035] = Vector3.new(431, 70, -81),
	[3036] = Vector3.new(310, 74, -120),
	[3037] = Vector3.new(326, 74, -120),
	[3038] = Vector3.new(326, 79, -104),
	[3039] = Vector3.new(310, 79, -104),
	[3040] = Vector3.new(310, 84, -90),
	[3041] = Vector3.new(326, 84, -90),
	[3042] = Vector3.new(326, 89, -75),
	[3043] = Vector3.new(310, 89, -75),
	[3044] = Vector3.new(310, 94, -60),
	[3045] = Vector3.new(326, 94, -60),
	[3046] = Vector3.new(326, 99, -45),
	[3047] = Vector3.new(310, 99, -45),
	[3048] = Vector3.new(310, 103, -28),
	[3049] = Vector3.new(326, 103, -28),
	[3050] = Vector3.new(336, 91, -76),
	[3051] = Vector3.new(336, 91, -90),
	[3052] = Vector3.new(349, 92, -84),
	[3053] = Vector3.new(364, 91, -76),
	[3054] = Vector3.new(363, 92, -90),
	[3055] = Vector3.new(349, 91, -98),
	[3056] = Vector3.new(326, 103, -18),
	[3057] = Vector3.new(310, 103, -18),
	[3058] = Vector3.new(310, 103, -5),
	[3059] = Vector3.new(326, 103, -5),
	[3060] = Vector3.new(287, 103, -25),
	[3061] = Vector3.new(287, 103, -14),
	[3062] = Vector3.new(287, 103, -2),
	[3063] = Vector3.new(275, 103, 0),
	[3064] = Vector3.new(263, 103, 0),
	[3065] = Vector3.new(285, 103, 12),
	[3066] = Vector3.new(275, 103, 12),
	[3067] = Vector3.new(263, 103, 12),
	[3068] = Vector3.new(284, 103, 26),
	[3069] = Vector3.new(275, 103, 26),
	[3070] = Vector3.new(263, 103, 26),
	[3071] = Vector3.new(275, 109, -10),
	[3072] = Vector3.new(275, 110, -30),
	[3073] = Vector3.new(264, 110, -30),
	[3074] = Vector3.new(265, 109, -11),
	[3075] = Vector3.new(264, 110, -21),
	[3076] = Vector3.new(314, 133, 4),
	[3077] = Vector3.new(314, 135, 31),
	[3078] = Vector3.new(296, 122, 12),
	[3079] = Vector3.new(296, 122, 39),
	[3080] = Vector3.new(329, 69, -184),
	[3081] = Vector3.new(329, 72, -199),
	[3082] = Vector3.new(365, 93, -215),
	[3083] = Vector3.new(370, 85, -240),
	[3084] = Vector3.new(372, 88, -250),
	[3085] = Vector3.new(374, 88, -269),
	[3086] = Vector3.new(392, 88, -271),
	[3087] = Vector3.new(411, 88, -273),
	[3088] = Vector3.new(430, 88, -275),
	[3089] = Vector3.new(447, 88, -276),
	[3090] = Vector3.new(394, 88, -259),
	[3091] = Vector3.new(413, 88, -259),
	[3092] = Vector3.new(436, 88, -259),
	[3093] = Vector3.new(478, 88, -253),
	[3094] = Vector3.new(487, 88, -240),
	[3095] = Vector3.new(443, 101, -288),
	[3096] = Vector3.new(421, 101, -286),
	[3097] = Vector3.new(400, 101, -284),
	[3098] = Vector3.new(387, 101, -283),
	[3099] = Vector3.new(402, 101, -302),
	[3100] = Vector3.new(384, 101, -323),
	[3101] = Vector3.new(404, 117, -316),
	[3102] = Vector3.new(389, 116, -331),
	[3103] = Vector3.new(384, 115, -340),
	[3104] = Vector3.new(401, 116, -358),
	[3105] = Vector3.new(417, 117, -374),
	[3106] = Vector3.new(432, 117, -389),
	[3107] = Vector3.new(448, 117, -405),
	[3108] = Vector3.new(455, 123, -413),
	[3109] = Vector3.new(461, 130, -408),
	[3110] = Vector3.new(462, 130, -381),
	[3111] = Vector3.new(402, 130, -334),
	[3112] = Vector3.new(417, 130, -353),
	[3113] = Vector3.new(432, 130, -372),
	[3114] = Vector3.new(447, 130, -391),
	[3115] = Vector3.new(417, 130, -323),
	[3116] = Vector3.new(423, 131, -333),
	[3117] = Vector3.new(431, 130, -314),
	[3118] = Vector3.new(485, 130, -406),
	[3119] = Vector3.new(457, 130, -356),
	[3120] = Vector3.new(445, 133, -303),
	[3121] = Vector3.new(444, 130, -338),
	[3122] = Vector3.new(447, 130, -332),
	[3123] = Vector3.new(460, 137, -320),
	[3124] = Vector3.new(461, 137, -313),
	[3125] = Vector3.new(494, 138, -345),
	[3126] = Vector3.new(504, 138, -324),
	[3127] = Vector3.new(496, 138, -365),
	[3128] = Vector3.new(523, 138, -316),
	[3129] = Vector3.new(554, 142, -363),
	[3130] = Vector3.new(535, 138, -384),
	[3131] = Vector3.new(464, 130, -295),
	[3132] = Vector3.new(475, 130, -289),
	[3133] = Vector3.new(514, 130, -276),
	[3134] = Vector3.new(562, 130, -300),
	[3135] = Vector3.new(609, 130, -324),
	[3136] = Vector3.new(613, 123, -332),
	[3137] = Vector3.new(609, 112, -340),
	[3138] = Vector3.new(600, 104, -352),
	[3139] = Vector3.new(599, 104, -362),
	[3140] = Vector3.new(617, 104, -372),
	[3141] = Vector3.new(603, 104, -382),
	[3142] = Vector3.new(-304, 66, -65),
	[3143] = Vector3.new(-396, 66, -107),
	[3144] = Vector3.new(-402, 66, -96),
	[3145] = Vector3.new(-447, 68, -103),
	[3146] = Vector3.new(-422, 68, -91),
	[3147] = Vector3.new(-405, 79, -110),
	[3148] = Vector3.new(-411, 79, -110),
	[3149] = Vector3.new(-424, 79, -110),
	[3150] = Vector3.new(-437, 79, -110),
	[3151] = Vector3.new(-416, 79, -102),
	[3152] = Vector3.new(-407, 88, -206),
	[3153] = Vector3.new(-418, 88, -206),
	[3154] = Vector3.new(-407, 88, -219),
	[3155] = Vector3.new(-418, 88, -219),
	[3156] = Vector3.new(-428, 89, -225),
	[3157] = Vector3.new(-417, 89, -233),
	[3158] = Vector3.new(-415, 89, -246),
	[3159] = Vector3.new(-423, 96, -247),
	[3160] = Vector3.new(-424, 96, -235),
	[3161] = Vector3.new(-431, 96, -236),
	[3162] = Vector3.new(-433, 96, -245),
	[3163] = Vector3.new(-441, 103, -233),
	[3164] = Vector3.new(-436, 103, -206),
	[3165] = Vector3.new(-432, 110, -196),
	[3166] = Vector3.new(-406, 110, -196),
	[3167] = Vector3.new(-194, 87, -224),
	[3168] = Vector3.new(-141, 110, -224),
	[3169] = Vector3.new(-116, 118, -224),
	[3170] = Vector3.new(-117, 118, -186),
	[3171] = Vector3.new(-117, 118, -169),
	[3172] = Vector3.new(-95, 118, -166),
	[3173] = Vector3.new(-87, 118, -147),
	[3174] = Vector3.new(-87, 118, -95),
	[3175] = Vector3.new(-79, 118, -86),
	[3176] = Vector3.new(-103, 119, -81),
	[3177] = Vector3.new(17, 148, -83),
	[3178] = Vector3.new(84, 176, -81),
	[3179] = Vector3.new(99, 177, -71),
	[3180] = Vector3.new(45, 161, -71),
	[3181] = Vector3.new(17, 148, -71),
	[3182] = Vector3.new(-34, 125, -71),
	[3183] = Vector3.new(17, 148, -60),
	[3184] = Vector3.new(17, 88, -60),
	[3185] = Vector3.new(-88, 118, -125),
	[3186] = Vector3.new(-97, 127, -103),
	[3187] = Vector3.new(-97, 127, -122),
	[3188] = Vector3.new(-105, 128, -114),
	[3189] = Vector3.new(-118, 127, -114),
	[3190] = Vector3.new(-113, 119, -81),
	[3191] = Vector3.new(-113, 119, -71),
	[3192] = Vector3.new(-103, 119, -71),
	[3193] = Vector3.new(-454, 66, -8),
	[3194] = Vector3.new(-454, 66, 6),
	[3195] = Vector3.new(-365, 68, -66),
	[3196] = Vector3.new(-360, 68, -55),
	[3197] = Vector3.new(-358, 68, 55),
	[3198] = Vector3.new(-358, 68, 73),
	[3199] = Vector3.new(-378, 68, 70),
	[3200] = Vector3.new(-414, 63, 81),
	[3201] = Vector3.new(-327, 68, -70),
	[3202] = Vector3.new(-351, 68, -69),
	[3203] = Vector3.new(-317, 68, -65),
	[3204] = Vector3.new(-328, 54, -26),
	[3205] = Vector3.new(-328, 36, 21),
	[3206] = Vector3.new(-328, 20, 77),
	[3207] = Vector3.new(-350, 54, -26),
	[3208] = Vector3.new(-350, 36, 21),
	[3209] = Vector3.new(-350, 20, 77),
	[3210] = Vector3.new(-445, 42, 111),
	[3211] = Vector3.new(-392, 20, 111),
	[3212] = Vector3.new(-392, 20, 97),
	[3213] = Vector3.new(-419, 25, 103),
	[3214] = Vector3.new(-420, 23, 154),
	[3215] = Vector3.new(-420, 25, 140),
	[3216] = Vector3.new(-435, 41, 131),
	[3217] = Vector3.new(-436, 37, 157),
	[3218] = Vector3.new(-460, 41, 132),
	[3219] = Vector3.new(-472, 47, 130),
	[3220] = Vector3.new(-474, 60, 112),
	[3221] = Vector3.new(-449, 41, 143),
	[3222] = Vector3.new(-477, 48, 143),
	[3223] = Vector3.new(-446, 37, 160),
	[3224] = Vector3.new(-462, 37, 158),
	[3225] = Vector3.new(-483, 37, 162),
	[3226] = Vector3.new(-446, 30, 172),
	[3227] = Vector3.new(-464, 30, 168),
	[3228] = Vector3.new(-491, 30, 172),
	[3229] = Vector3.new(-456, 30, 165),
	[3230] = Vector3.new(-429, 30, 95),
	[3231] = Vector3.new(-439, 37, 91),
	[3232] = Vector3.new(-450, 37, 86),
	[3233] = Vector3.new(-464, 37, 86),
	[3234] = Vector3.new(-483, 37, 83),
	[3235] = Vector3.new(-426, 30, 85),
	[3236] = Vector3.new(-414, 26, 90),
	[3237] = Vector3.new(-407, 26, 126),
	[3238] = Vector3.new(-438, 30, 79),
	[3239] = Vector3.new(-458, 30, 81),
	[3240] = Vector3.new(-468, 30, 81),
	[3241] = Vector3.new(-263, 18, 159),
	[3242] = Vector3.new(-263, 18, 174),
	[3243] = Vector3.new(-278, 18, 174),
	[3244] = Vector3.new(-263, 18, 189),
	[3245] = Vector3.new(-278, 18, 189),
	[3246] = Vector3.new(-263, 18, 204),
	[3247] = Vector3.new(-278, 18, 204),
	[3248] = Vector3.new(-263, 18, 219),
	[3249] = Vector3.new(-278, 18, 219),
	[3250] = Vector3.new(-263, 18, 234),
	[3251] = Vector3.new(-278, 18, 234),
	[3252] = Vector3.new(-285, 18, 189),
	[3253] = Vector3.new(-285, 18, 204),
	[3254] = Vector3.new(-285, 18, 221),
	[3255] = Vector3.new(-268, 18, 247),
	[3256] = Vector3.new(-262, 18, 245),
	[3257] = Vector3.new(-268, 27, 262),
	[3258] = Vector3.new(-249, 27, 270),
	[3259] = Vector3.new(-251, 27, 253),
	[3260] = Vector3.new(-282, 20, 245),
	[3261] = Vector3.new(-263, 30, 134),
	[3262] = Vector3.new(-263, 50, 88),
	[3263] = Vector3.new(-238, 34, 77),
	[3264] = Vector3.new(-206, 34, 77),
	[3265] = Vector3.new(-194, 29, 63),
	[3266] = Vector3.new(-269, 51, 70),
	[3267] = Vector3.new(-275, 51, 58),
	[3268] = Vector3.new(-293, 51, 52),
	[3269] = Vector3.new(-312, 51, 52),
	[3270] = Vector3.new(-312, 69, 36),
	[3271] = Vector3.new(-315, 68, 5),
	[3272] = Vector3.new(-308, 68, 5),
	[3273] = Vector3.new(-280, 74, 0),
	[3274] = Vector3.new(-268, 74, 0),
	[3275] = Vector3.new(-251, 55, -1),
	[3276] = Vector3.new(-228, 55, -1),
	[3277] = Vector3.new(-260, 45, -52),
	[3278] = Vector3.new(-260, 45, -23),
	[3279] = Vector3.new(-260, 45, 3),
	[3280] = Vector3.new(-259, 45, 23),
	[3281] = Vector3.new(-267, 51, 81),
	[3282] = Vector3.new(-276, 51, 74),
	[3283] = Vector3.new(-287, 51, 73),
	[3284] = Vector3.new(-298, 51, 80),
	[3285] = Vector3.new(-311, 51, 80),
	[3286] = Vector3.new(-306, 68, -13),
	[3287] = Vector3.new(-298, 74, 4),
	[3288] = Vector3.new(-285, 74, 22),
	[3289] = Vector3.new(-317, 68, -26),
	[3290] = Vector3.new(-339, 44, 271),
	[3291] = Vector3.new(-321, 44, 271),
	[3292] = Vector3.new(-339, 66, 253),
	[3293] = Vector3.new(-397, 28, 128),
	[3294] = Vector3.new(-353, 73, 222),
	[3295] = Vector3.new(-353, 73, 213),
	[3296] = Vector3.new(-353, 73, 204),
	[3297] = Vector3.new(-184, 28, 53),
	[3298] = Vector3.new(-229, 35, 50),
	[3299] = Vector3.new(-227, 68, -54),
	[3300] = Vector3.new(-318, 51, 45),
	[3301] = Vector3.new(-307, 51, 44),
	[3302] = Vector3.new(-304, 52, 52),
	[3303] = Vector3.new(-340, 46, 256),
	[3304] = Vector3.new(-331, 46, 259),
	[3305] = Vector3.new(-350, 46, 259),
	[3306] = Vector3.new(-467, 47, 125),
	[3307] = Vector3.new(-471, 47, 125),
	[3308] = Vector3.new(-483, 47, 125),
	[3309] = Vector3.new(-483, 47, 130),
	[3310] = Vector3.new(-477, 47, 133),
	[3311] = Vector3.new(-468, 47, 134),
	[3312] = Vector3.new(-471, 116, -71),
	[3313] = Vector3.new(-456, 116, -71),
	[3314] = Vector3.new(-441, 116, -71),
	[3315] = Vector3.new(-426, 116, -71),
	[3316] = Vector3.new(-411, 116, -71),
	[3317] = Vector3.new(-396, 116, -71),
	[3320] = Vector3.new(-471, 116, -56),
	[3321] = Vector3.new(-456, 116, -56),
	[3322] = Vector3.new(-441, 116, -56),
	[3323] = Vector3.new(-426, 116, -56),
	[3324] = Vector3.new(-411, 116, -56),
	[3325] = Vector3.new(-396, 116, -56),
	[3326] = Vector3.new(-381, 116, -56),
	[3328] = Vector3.new(-471, 116, -41),
	[3329] = Vector3.new(-456, 116, -41),
	[3330] = Vector3.new(-441, 116, -41),
	[3331] = Vector3.new(-426, 116, -41),
	[3332] = Vector3.new(-411, 116, -41),
	[3333] = Vector3.new(-396, 116, -41),
	[3334] = Vector3.new(-381, 116, -41),
	[3335] = Vector3.new(-366, 116, -41),
	[3336] = Vector3.new(-471, 116, -26),
	[3337] = Vector3.new(-456, 116, -26),
	[3338] = Vector3.new(-441, 116, -26),
	[3339] = Vector3.new(-426, 116, -26),
	[3340] = Vector3.new(-411, 116, -26),
	[3341] = Vector3.new(-396, 116, -26),
	[3342] = Vector3.new(-381, 116, -26),
	[3343] = Vector3.new(-366, 116, -26),
	[3344] = Vector3.new(-471, 116, -11),
	[3345] = Vector3.new(-456, 116, -11),
	[3346] = Vector3.new(-441, 116, -11),
	[3347] = Vector3.new(-426, 116, -11),
	[3348] = Vector3.new(-411, 116, -11),
	[3349] = Vector3.new(-396, 116, -11),
	[3350] = Vector3.new(-381, 116, -11),
	[3351] = Vector3.new(-366, 116, -11),
	[3352] = Vector3.new(-471, 116, 4),
	[3353] = Vector3.new(-456, 116, 4),
	[3354] = Vector3.new(-441, 116, 4),
	[3355] = Vector3.new(-426, 116, 4),
	[3356] = Vector3.new(-411, 116, 4),
	[3357] = Vector3.new(-396, 116, 4),
	[3358] = Vector3.new(-381, 116, 4),
	[3359] = Vector3.new(-366, 116, 4),
	[3360] = Vector3.new(-471, 116, 19),
	[3361] = Vector3.new(-456, 116, 19),
	[3362] = Vector3.new(-441, 116, 19),
	[3363] = Vector3.new(-426, 116, 19),
	[3364] = Vector3.new(-411, 116, 19),
	[3365] = Vector3.new(-396, 116, 19),
	[3366] = Vector3.new(-381, 116, 19),
	[3367] = Vector3.new(-366, 116, 19),
	[3368] = Vector3.new(-471, 116, 34),
	[3370] = Vector3.new(-441, 116, 34),
	[3371] = Vector3.new(-426, 116, 34),
	[3372] = Vector3.new(-411, 116, 34),
	[3373] = Vector3.new(-396, 116, 34),
	[3374] = Vector3.new(-381, 116, 34),
	[3375] = Vector3.new(-366, 116, 34),
	[3376] = Vector3.new(-471, 116, 49),
	[3377] = Vector3.new(-456, 116, 49),
	[3378] = Vector3.new(-441, 116, 49),
	[3379] = Vector3.new(-426, 116, 49),
	[3380] = Vector3.new(-411, 116, 49),
	[3381] = Vector3.new(-396, 116, 49),
	[3382] = Vector3.new(-381, 116, 49),
	[3383] = Vector3.new(-366, 116, 49),
	[3384] = Vector3.new(-471, 116, 64),
	[3385] = Vector3.new(-456, 116, 64),
	[3386] = Vector3.new(-441, 116, 64),
	[3387] = Vector3.new(-426, 116, 64),
	[3388] = Vector3.new(-411, 116, 64),
	[3389] = Vector3.new(-396, 116, 64),
	[3390] = Vector3.new(-381, 116, 64),
	[3392] = Vector3.new(-463, 116, 40),
	[3393] = Vector3.new(-451, 116, 28),
	[3394] = Vector3.new(-457, 116, 33),
	[3395] = Vector3.new(16, 176, -88),
	[3396] = Vector3.new(-17, 176, -179),
	[3397] = Vector3.new(-39, 177, -189),
	[3398] = Vector3.new(-4, 176, -189),
	[3399] = Vector3.new(-51, 184, -210),
	[3400] = Vector3.new(-29, 184, -210),
	[3401] = Vector3.new(-2, 184, -210),
	[3402] = Vector3.new(-2, 184, -224),
	[3403] = Vector3.new(-34, 184, -227),
	[3404] = Vector3.new(-11, 184, -238),
	[3405] = Vector3.new(-39, 194, -241),
	[3406] = Vector3.new(-38, 206, -250),
	[3407] = Vector3.new(-130, 232, -250),
	[3408] = Vector3.new(-340, 134, -250),
	[3409] = Vector3.new(-340, 132, -265),
	[3410] = Vector3.new(-340, 132, -292),
	[3411] = Vector3.new(-340, 132, -301),
	[3412] = Vector3.new(-340, 132, -338),
	[3413] = Vector3.new(-340, 132, -349),
	[3414] = Vector3.new(-340, 132, -380),
	[3415] = Vector3.new(-20, 176, -188),
	[3416] = Vector3.new(-25, 176, -198),
	[3417] = Vector3.new(10, 179, -232),
	[3418] = Vector3.new(10, 179, -208),
	[3419] = Vector3.new(142, 182, -219),
	[3420] = Vector3.new(125, 182, -232),
	[3421] = Vector3.new(201, 162, -199),
	[3422] = Vector3.new(132, 170, -179),
	[3423] = Vector3.new(132, 170, -187),
	[3424] = Vector3.new(144, 169, -182),
	[3425] = Vector3.new(153, 160, -185),
	[3426] = Vector3.new(163, 160, -154),
	[3427] = Vector3.new(200, 160, -162),
	[3428] = Vector3.new(225, 160, -196),
	[3429] = Vector3.new(147, 160, -162),
	[3430] = Vector3.new(49, 229, -408),
	[3431] = Vector3.new(44, 232, -418),
	[3432] = Vector3.new(23, 229, -409),
	[3433] = Vector3.new(21, 232, -418),
	[3434] = Vector3.new(94, 229, -424),
	[3435] = Vector3.new(140, 229, -455),
	[3436] = Vector3.new(152, 231, -450),
	[3437] = Vector3.new(163, 231, -444),
	[3438] = Vector3.new(173, 241, -429),
	[3439] = Vector3.new(182, 241, -422),
	[3440] = Vector3.new(187, 248, -398),
	[3441] = Vector3.new(187, 248, -387),
	[3442] = Vector3.new(186, 256, -368),
	[3443] = Vector3.new(185, 256, -354),
	[3444] = Vector3.new(184, 263, -340),
	[3445] = Vector3.new(179, 263, -329),
	[3446] = Vector3.new(172, 273, -318),
	[3447] = Vector3.new(163, 273, -309),
	[3448] = Vector3.new(154, 279, -295),
	[3449] = Vector3.new(144, 279, -289),
	[3450] = Vector3.new(131, 285, -277),
	[3451] = Vector3.new(119, 285, -278),
	[3452] = Vector3.new(90, 310, -284),
	[3453] = Vector3.new(34, 304, -298),
	[3454] = Vector3.new(-18, 310, -283),
	[3455] = Vector3.new(-17, 313, -270),
	[3456] = Vector3.new(34, 304, -325),
	[3457] = Vector3.new(35, 199, -330),
	[3458] = Vector3.new(21, 192, -300),
	[3459] = Vector3.new(11, 195, -301),
	[3460] = Vector3.new(-46, 195, -303),
	[3461] = Vector3.new(-86, 183, -323),
	[3462] = Vector3.new(-92, 183, -296),
	[3463] = Vector3.new(-60, 183, -305),
	[3464] = Vector3.new(33, 236, -512),
	[3465] = Vector3.new(-494, 52, 410),
	[3466] = Vector3.new(-300, 17, 343),
	[3467] = Vector3.new(-324, 33, 349),
	[3468] = Vector3.new(-413, 50, 412),
	[3469] = Vector3.new(-434, 50, 407),
	[3470] = Vector3.new(-380, 72, 458),
	[3471] = Vector3.new(-381, 72, 446),
	[3472] = Vector3.new(-406, 50, 387),
	[3473] = Vector3.new(-320, 95, 471),
	[3474] = Vector3.new(-320, 95, 481),
	[3475] = Vector3.new(-320, 95, 491),
	[3476] = Vector3.new(-320, 95, 501),
	[3477] = Vector3.new(-320, 95, 511),
	[3478] = Vector3.new(-328, 95, 471),
	[3479] = Vector3.new(-328, 95, 481),
	[3480] = Vector3.new(-328, 95, 491),
	[3481] = Vector3.new(-328, 95, 501),
	[3482] = Vector3.new(-328, 95, 511),
	[3483] = Vector3.new(-328, 95, 521),
	[3484] = Vector3.new(-336, 95, 471),
	[3485] = Vector3.new(-336, 95, 481),
	[3486] = Vector3.new(-336, 95, 491),
	[3487] = Vector3.new(-336, 95, 501),
	[3488] = Vector3.new(-336, 95, 511),
	[3489] = Vector3.new(-336, 95, 521),
	[3490] = Vector3.new(-344, 95, 471),
	[3491] = Vector3.new(-344, 95, 481),
	[3492] = Vector3.new(-344, 95, 491),
	[3493] = Vector3.new(-344, 95, 501),
	[3494] = Vector3.new(-344, 95, 511),
	[3495] = Vector3.new(-344, 95, 521),
	[3496] = Vector3.new(-352, 95, 471),
	[3497] = Vector3.new(-352, 95, 481),
	[3498] = Vector3.new(-352, 95, 491),
	[3499] = Vector3.new(-352, 95, 501),
	[3500] = Vector3.new(-352, 95, 511),
	[3501] = Vector3.new(-352, 95, 521),
	[3502] = Vector3.new(-360, 95, 471),
	[3503] = Vector3.new(-360, 95, 481),
	[3504] = Vector3.new(-360, 95, 491),
	[3505] = Vector3.new(-360, 95, 501),
	[3506] = Vector3.new(-360, 95, 511),
	[3507] = Vector3.new(-360, 95, 521),
	[3508] = Vector3.new(-368, 95, 471),
	[3509] = Vector3.new(-368, 95, 481),
	[3510] = Vector3.new(-368, 95, 491),
	[3511] = Vector3.new(-368, 95, 501),
	[3512] = Vector3.new(-368, 95, 511),
	[3513] = Vector3.new(-376, 95, 471),
	[3514] = Vector3.new(-376, 95, 481),
	[3515] = Vector3.new(-376, 95, 491),
	[3516] = Vector3.new(-376, 95, 501),
	[3517] = Vector3.new(-376, 95, 511),
	[3518] = Vector3.new(-384, 95, 471),
	[3519] = Vector3.new(-384, 95, 481),
	[3520] = Vector3.new(-384, 95, 491),
	[3521] = Vector3.new(-384, 95, 501),
	[3522] = Vector3.new(-392, 95, 471),
	[3523] = Vector3.new(-392, 95, 481),
	[3524] = Vector3.new(-392, 95, 491),
	[3525] = Vector3.new(-392, 95, 501),
	[3526] = Vector3.new(-400, 95, 471),
	[3527] = Vector3.new(-400, 95, 481),
	[3528] = Vector3.new(-400, 95, 491),
	[3529] = Vector3.new(-400, 95, 501),
	[3530] = Vector3.new(-408, 95, 471),
	[3531] = Vector3.new(-408, 95, 481),
	[3532] = Vector3.new(-408, 95, 491),
	[3533] = Vector3.new(-416, 95, 471),
	[3534] = Vector3.new(-416, 95, 481),
	[3535] = Vector3.new(-416, 95, 491),
	[3536] = Vector3.new(-424, 95, 471),
	[3537] = Vector3.new(-424, 95, 481),
	[3538] = Vector3.new(-432, 95, 471),
	[3539] = Vector3.new(-432, 95, 481),
	[3540] = Vector3.new(-344, 95, 528),
	[3541] = Vector3.new(-433, 109, 604),
	[3542] = Vector3.new(-433, 109, 594),
	[3543] = Vector3.new(-433, 109, 584),
	[3544] = Vector3.new(-433, 109, 574),
	[3545] = Vector3.new(-433, 109, 564),
	[3546] = Vector3.new(-433, 109, 554),
	[3547] = Vector3.new(-433, 109, 544),
	[3548] = Vector3.new(-433, 109, 534),
	[3549] = Vector3.new(-433, 109, 524),
	[3550] = Vector3.new(-433, 109, 514),
	[3551] = Vector3.new(-433, 109, 504),
	[3552] = Vector3.new(-433, 109, 494),
	[3553] = Vector3.new(-423, 109, 604),
	[3554] = Vector3.new(-423, 109, 594),
	[3555] = Vector3.new(-423, 109, 584),
	[3556] = Vector3.new(-423, 109, 574),
	[3557] = Vector3.new(-423, 109, 564),
	[3558] = Vector3.new(-423, 109, 554),
	[3559] = Vector3.new(-423, 109, 544),
	[3560] = Vector3.new(-423, 109, 534),
	[3561] = Vector3.new(-423, 109, 524),
	[3562] = Vector3.new(-423, 109, 514),
	[3563] = Vector3.new(-423, 109, 504),
	[3564] = Vector3.new(-413, 109, 594),
	[3565] = Vector3.new(-413, 109, 584),
	[3566] = Vector3.new(-413, 109, 574),
	[3568] = Vector3.new(-413, 109, 554),
	[3569] = Vector3.new(-413, 109, 544),
	[3570] = Vector3.new(-413, 109, 534),
	[3571] = Vector3.new(-413, 109, 524),
	[3572] = Vector3.new(-413, 109, 514),
	[3573] = Vector3.new(-403, 109, 584),
	[3574] = Vector3.new(-403, 109, 574),
	[3576] = Vector3.new(-403, 109, 554),
	[3577] = Vector3.new(-403, 109, 544),
	[3578] = Vector3.new(-403, 109, 534),
	[3579] = Vector3.new(-403, 109, 524),
	[3580] = Vector3.new(-403, 109, 514),
	[3581] = Vector3.new(-393, 109, 574),
	[3583] = Vector3.new(-393, 109, 554),
	[3584] = Vector3.new(-393, 109, 544),
	[3585] = Vector3.new(-393, 109, 534),
	[3586] = Vector3.new(-393, 109, 524),
	[3587] = Vector3.new(-393, 109, 514),
	[3588] = Vector3.new(-383, 109, 564),
	[3589] = Vector3.new(-383, 109, 554),
	[3590] = Vector3.new(-383, 109, 544),
	[3591] = Vector3.new(-383, 109, 534),
	[3592] = Vector3.new(-383, 109, 524),
	[3593] = Vector3.new(-373, 109, 554),
	[3594] = Vector3.new(-373, 109, 544),
	[3595] = Vector3.new(-373, 109, 534),
	[3596] = Vector3.new(-373, 109, 524),
	[3597] = Vector3.new(-363, 109, 544),
	[3598] = Vector3.new(-363, 109, 534),
	[3599] = Vector3.new(-353, 109, 534),
	[3600] = Vector3.new(-413, 109, 504),
	[3601] = Vector3.new(-184, 72, 509),
	[3602] = Vector3.new(-138, 72, 499),
	[3603] = Vector3.new(-178, 73, 533),
	[3604] = Vector3.new(-368, 81, 459),
	[3605] = Vector3.new(-368, 81, 449),
	[3606] = Vector3.new(-483, 142, 411),
	[3607] = Vector3.new(-543, 123, 462),
	[3608] = Vector3.new(-534, 123, 462),
	[3609] = Vector3.new(-525, 123, 462),
	[3610] = Vector3.new(-516, 123, 462),
	[3611] = Vector3.new(-507, 123, 462),
	[3612] = Vector3.new(-498, 123, 462),
	[3613] = Vector3.new(-489, 123, 462),
	[3614] = Vector3.new(-480, 123, 462),
	[3615] = Vector3.new(-471, 123, 462),
	[3616] = Vector3.new(-462, 123, 462),
	[3617] = Vector3.new(-453, 123, 462),
	[3618] = Vector3.new(-444, 123, 462),
	[3619] = Vector3.new(-204, 17, 370),
	[3620] = Vector3.new(-315, 82, 415),
	[3621] = Vector3.new(-285, 79, 416),
	[3622] = Vector3.new(-370, 88, 436),
	[3623] = Vector3.new(-352, 89, 431),
	[3624] = Vector3.new(-334, 89, 423),
	[3625] = Vector3.new(-335, 88, 406),
	[3626] = Vector3.new(-350, 88, 411),
	[3627] = Vector3.new(-371, 87, 420),
	[3628] = Vector3.new(-378, 81, 410),
	[3629] = Vector3.new(-387, 81, 395),
	[3630] = Vector3.new(-393, 81, 374),
	[3631] = Vector3.new(-398, 92, 361),
	[3632] = Vector3.new(-410, 101, 349),
	[3633] = Vector3.new(-394, 91, 348),
	[3634] = Vector3.new(-394, 90, 308),
	[3635] = Vector3.new(-353, 46, 350),
	[3636] = Vector3.new(-458, 122, 347),
	[3637] = Vector3.new(131, 65, 281),
	[3638] = Vector3.new(142, 65, 270),
	[3639] = Vector3.new(114, 65, 296),
	[3640] = Vector3.new(152, 65, 259),
	[3641] = Vector3.new(121, 65, 259),
	[3642] = Vector3.new(127, 65, 311),
	[3643] = Vector3.new(146, 65, 297),
	[3644] = Vector3.new(129, 65, 335),
	[3645] = Vector3.new(173, 66, 309),
	[3646] = Vector3.new(175, 65, 329),
	[3647] = Vector3.new(157, 65, 345),
	[3648] = Vector3.new(165, 71, 353),
	[3649] = Vector3.new(182, 71, 338),
	[3650] = Vector3.new(192, 71, 351),
	[3651] = Vector3.new(177, 71, 364),
	[3652] = Vector3.new(197, 77, 357),
	[3653] = Vector3.new(183, 77, 370),
	[3654] = Vector3.new(204, 77, 391),
	[3655] = Vector3.new(216, 77, 381),
	[3656] = Vector3.new(221, 84, 387),
	[3657] = Vector3.new(209, 84, 397),
	[3658] = Vector3.new(236, 84, 407),
	[3659] = Vector3.new(228, 84, 414),
	[3660] = Vector3.new(242, 89, 414),
	[3661] = Vector3.new(234, 89, 420),
	[3662] = Vector3.new(252, 91, 435),
	[3663] = Vector3.new(158, 65, 327),
	[3664] = Vector3.new(276, 25251, -715),
	[3665] = Vector3.new(284, 25253, -723),
	[3666] = Vector3.new(277, 25255, -730),
	[3667] = Vector3.new(271, 25257, -725),
	[3668] = Vector3.new(263, 25255, -730),
	[3669] = Vector3.new(256, 25253, -723),
	[3670] = Vector3.new(264, 25251, -714),
	[3671] = Vector3.new(271, 25283, -837),
	[3672] = Vector3.new(271, 25292, -844),
	[3673] = Vector3.new(258, 25285, -846),
	[3674] = Vector3.new(263, 25292, -848),
	[3675] = Vector3.new(285, 25285, -846),
	[3676] = Vector3.new(280, 25292, -848),
	[3677] = Vector3.new(286, 25290, -866),
	[3678] = Vector3.new(258, 25290, -866),
	[3679] = Vector3.new(271, 25292, -866),
	[3681] = Vector3.new(172, 66, -83),
	[3682] = Vector3.new(74, 19, 38),
	[3686] = Vector3.new(-326, 66, 253),
	[3689] = Vector3.new(-228, 2, 266),
}
end a.at=function()local ab=a.cache.at if not ab then ab={c=aa()}a.cache.at=ab end return ab.c end end do local function aa()a.b()

const b = a.as()

const c= a.at()
local d

const e= {
	workspace.Map,
	workspace.Gates,
	workspace:FindFirstChild"Leaderboards",
}

for f, g in workspace.Decorations:GetDescendants() do
	if g:IsA"Model"then
		table.insert(e, g)
	end
end

const f = RaycastParams.new()
f.IncludeInstances = e
f.RespectCanCollide = true

const g = 100
const h = g * g

const function i(
	j,
	k,
	l,
	m
)
if l == c then
		const n = d or b(c)
		d = n

const o = n(j, g, f, m)
		return o, if o and k then n(k, nil, nil, m) else nil
	end

local n
local o = h

local p
local q = math.huge

for r, s in l do
		if m and m[r] then
			continue
		end

const t = s - j
		const u = t:Dot(t)

if u < o and not workspace:Raycast(j, t, f) then
			n = r
			o = u
		end

if k then
			const v = k - s
			const w = v:Dot(v)

if w < q then
				p = r
				q = w
			end
		end
	end

return n, p
end

const function j(k, l)
return workspace:Raycast(k, l - k, f) ~= nil
end

return {
	Find = i,
	HasObstacle = j,
}
end a.au=function()local ab=a.cache.au if not ab then ab={c=aa()}a.cache.au=ab end return ab.c end end do local function aa()
return {
	[1] = {
		[2] = "",
		[8] = "",
		[9] = "",
		[2745] = "",
	},
	[2] = {
		[1] = "",
		[3] = "",
		[8] = "",
		[9] = "",
		[10] = "",
	},
	[3] = {
		[2] = "",
		[4] = "",
		[9] = "",
		[10] = "",
		[11] = "",
	},
	[4] = {
		[3] = "",
		[5] = "",
		[10] = "",
		[11] = "",
		[12] = "",
	},
	[5] = {
		[4] = "",
		[6] = "",
		[11] = "",
		[12] = "",
		[13] = "",
	},
	[6] = {
		[5] = "",
		[7] = "",
		[12] = "",
		[13] = "",
		[14] = "",
	},
	[7] = {
		[6] = "",
		[13] = "",
		[14] = "",
	},
	[8] = {
		[1] = "",
		[2] = "",
		[9] = "",
		[15] = "",
		[16] = "",
		[2745] = "",
		[2768] = "",
	},
	[9] = {
		[1] = "",
		[2] = "",
		[3] = "",
		[8] = "",
		[10] = "",
		[15] = "",
		[16] = "",
		[17] = "",
	},
	[10] = {
		[2] = "",
		[3] = "",
		[4] = "",
		[9] = "",
		[11] = "",
		[16] = "",
		[17] = "",
		[18] = "",
	},
	[11] = {
		[3] = "",
		[4] = "",
		[5] = "",
		[10] = "",
		[12] = "",
		[17] = "",
		[18] = "",
		[19] = "",
	},
	[12] = {
		[4] = "",
		[5] = "",
		[6] = "",
		[11] = "",
		[13] = "",
		[18] = "",
		[19] = "",
		[20] = "",
	},
	[13] = {
		[5] = "",
		[6] = "",
		[7] = "",
		[12] = "",
		[14] = "",
		[19] = "",
		[20] = "",
		[21] = "",
	},
	[14] = {
		[6] = "",
		[7] = "",
		[13] = "",
		[20] = "",
		[21] = "",
	},
	[15] = {
		[8] = "",
		[9] = "",
		[16] = "",
		[22] = "",
		[23] = "",
		[2745] = "",
		[2768] = "",
	},
	[16] = {
		[8] = "",
		[9] = "",
		[10] = "",
		[15] = "",
		[17] = "",
		[22] = "",
		[23] = "",
		[24] = "",
	},
	[17] = {
		[9] = "",
		[10] = "",
		[11] = "",
		[16] = "",
		[18] = "",
		[23] = "",
		[24] = "",
		[25] = "",
	},
	[18] = {
		[10] = "",
		[11] = "",
		[12] = "",
		[17] = "",
		[19] = "",
		[24] = "",
		[25] = "",
		[26] = "",
	},
	[19] = {
		[11] = "",
		[12] = "",
		[13] = "",
		[18] = "",
		[20] = "",
		[25] = "",
		[26] = "",
		[27] = "",
	},
	[20] = {
		[12] = "",
		[13] = "",
		[14] = "",
		[19] = "",
		[21] = "",
		[26] = "",
		[27] = "",
		[28] = "",
	},
	[21] = {
		[13] = "",
		[14] = "",
		[20] = "",
		[27] = "",
		[28] = "",
	},
	[22] = {
		[15] = "",
		[16] = "",
		[23] = "",
		[2762] = "",
		[2763] = "",
		[2768] = "",
	},
	[23] = {
		[15] = "",
		[16] = "",
		[17] = "",
		[22] = "",
		[24] = "",
		[31] = "",
		[2763] = "",
	},
	[24] = {
		[16] = "",
		[17] = "",
		[18] = "",
		[23] = "",
		[25] = "",
		[31] = "",
		[32] = "",
	},
	[25] = {
		[17] = "",
		[18] = "",
		[19] = "",
		[24] = "",
		[26] = "",
		[31] = "",
		[32] = "",
		[33] = "",
	},
	[26] = {
		[18] = "",
		[19] = "",
		[20] = "",
		[25] = "",
		[27] = "",
		[32] = "",
		[33] = "",
		[34] = "",
	},
	[27] = {
		[19] = "",
		[20] = "",
		[21] = "",
		[26] = "",
		[28] = "",
		[33] = "",
		[34] = "",
		[35] = "",
	},
	[28] = {
		[20] = "",
		[21] = "",
		[27] = "",
		[34] = "",
		[35] = "",
	},
	[31] = {
		[23] = "",
		[24] = "",
		[25] = "",
		[32] = "",
		[38] = "",
		[39] = "",
		[2763] = "",
	},
	[32] = {
		[24] = "",
		[25] = "",
		[26] = "",
		[31] = "",
		[33] = "",
		[38] = "",
		[39] = "",
		[40] = "",
	},
	[33] = {
		[25] = "",
		[26] = "",
		[27] = "",
		[32] = "",
		[34] = "",
		[39] = "",
		[40] = "",
		[41] = "",
	},
	[34] = {
		[26] = "",
		[27] = "",
		[28] = "",
		[33] = "",
		[35] = "",
		[40] = "",
		[41] = "",
		[42] = "",
	},
	[35] = {
		[27] = "",
		[28] = "",
		[34] = "",
		[41] = "",
		[42] = "",
	},
	[38] = {
		[31] = "",
		[32] = "",
		[39] = "",
		[2763] = "",
		[2764] = "",
		[2765] = "",
		[2790] = "",
		[2791] = "",
	},
	[39] = {
		[31] = "",
		[32] = "",
		[33] = "",
		[38] = "",
		[40] = "",
		[2765] = "",
		[2790] = "",
		[2791] = "",
	},
	[40] = {
		[32] = "",
		[33] = "",
		[34] = "",
		[39] = "",
		[41] = "",
		[2765] = "",
		[2788] = "",
		[2790] = "",
	},
	[41] = {
		[33] = "",
		[34] = "",
		[35] = "",
		[40] = "",
		[42] = "",
		[2787] = "",
		[2788] = "",
		[2790] = "",
	},
	[42] = {
		[34] = "",
		[35] = "",
		[41] = "",
		[2787] = "",
		[2788] = "",
	},
	[43] = {
		[44] = "",
		[49] = "",
		[50] = "",
	},
	[44] = {
		[43] = "",
		[45] = "",
		[50] = "",
		[51] = "",
		[130] = "",
		[139] = "",
		[140] = "",
	},
	[45] = {
		[44] = "",
		[46] = "",
		[50] = "",
		[51] = "",
		[52] = "",
		[130] = "",
		[139] = "",
		[140] = "",
		[141] = "",
	},
	[46] = {
		[45] = "",
		[47] = "",
		[51] = "",
		[52] = "",
		[53] = "",
		[140] = "",
		[141] = "",
		[142] = "",
	},
	[47] = {
		[46] = "",
		[48] = "",
		[52] = "",
		[53] = "",
		[54] = "",
		[141] = "",
		[142] = "",
		[143] = "",
	},
	[48] = {
		[47] = "",
		[53] = "",
		[54] = "",
		[142] = "",
		[143] = "",
		[144] = "",
	},
	[49] = {
		[43] = "",
		[50] = "",
		[56] = "",
		[2982] = "",
	},
	[50] = {
		[43] = "",
		[44] = "",
		[45] = "",
		[49] = "",
		[51] = "",
		[56] = "",
		[57] = "",
	},
	[51] = {
		[44] = "",
		[45] = "",
		[46] = "",
		[50] = "",
		[52] = "",
		[56] = "",
		[57] = "",
		[58] = "",
	},
	[52] = {
		[45] = "",
		[46] = "",
		[47] = "",
		[51] = "",
		[53] = "",
		[57] = "",
		[58] = "",
		[59] = "",
	},
	[53] = {
		[46] = "",
		[47] = "",
		[48] = "",
		[52] = "",
		[54] = "",
		[58] = "",
		[59] = "",
		[60] = "",
	},
	[54] = {
		[47] = "",
		[48] = "",
		[53] = "",
		[59] = "",
		[60] = "",
		[142] = "",
		[143] = "",
		[144] = "",
	},
	[55] = {
		[56] = "",
		[61] = "",
		[62] = "",
	},
	[56] = {
		[49] = "",
		[50] = "",
		[51] = "",
		[55] = "",
		[57] = "",
		[61] = "",
		[62] = "",
		[63] = "",
	},
	[57] = {
		[50] = "",
		[51] = "",
		[52] = "",
		[56] = "",
		[58] = "",
		[62] = "",
		[63] = "",
		[64] = "",
	},
	[58] = {
		[51] = "",
		[52] = "",
		[53] = "",
		[57] = "",
		[59] = "",
		[63] = "",
		[64] = "",
		[65] = "",
	},
	[59] = {
		[52] = "",
		[53] = "",
		[54] = "",
		[58] = "",
		[60] = "",
		[64] = "",
		[65] = "",
		[66] = "",
	},
	[60] = {
		[53] = "",
		[54] = "",
		[59] = "",
		[65] = "",
		[66] = "",
	},
	[61] = {
		[55] = "",
		[56] = "",
		[62] = "",
		[67] = "",
		[68] = "",
	},
	[62] = {
		[55] = "",
		[56] = "",
		[57] = "",
		[61] = "",
		[63] = "",
		[67] = "",
		[68] = "",
		[69] = "",
	},
	[63] = {
		[56] = "",
		[57] = "",
		[58] = "",
		[62] = "",
		[64] = "",
		[68] = "",
		[69] = "",
		[70] = "",
	},
	[64] = {
		[57] = "",
		[58] = "",
		[59] = "",
		[63] = "",
		[65] = "",
		[69] = "",
		[70] = "",
		[71] = "",
	},
	[65] = {
		[58] = "",
		[59] = "",
		[60] = "",
		[64] = "",
		[66] = "",
		[70] = "",
		[71] = "",
		[72] = "",
	},
	[66] = {
		[59] = "",
		[60] = "",
		[65] = "",
		[71] = "",
		[72] = "",
	},
	[67] = {
		[61] = "",
		[62] = "",
		[68] = "",
		[73] = "",
		[74] = "",
	},
	[68] = {
		[61] = "",
		[62] = "",
		[63] = "",
		[67] = "",
		[69] = "",
		[73] = "",
		[74] = "",
		[75] = "",
	},
	[69] = {
		[62] = "",
		[63] = "",
		[64] = "",
		[68] = "",
		[70] = "",
		[74] = "",
		[75] = "",
		[76] = "",
	},
	[70] = {
		[63] = "",
		[64] = "",
		[65] = "",
		[69] = "",
		[71] = "",
		[75] = "",
		[76] = "",
		[77] = "",
	},
	[71] = {
		[64] = "",
		[65] = "",
		[66] = "",
		[70] = "",
		[72] = "",
		[76] = "",
		[77] = "",
		[78] = "",
	},
	[72] = {
		[65] = "",
		[66] = "",
		[71] = "",
		[77] = "",
		[78] = "",
	},
	[73] = {
		[67] = "",
		[68] = "",
		[74] = "",
		[79] = "",
		[80] = "",
	},
	[74] = {
		[67] = "",
		[68] = "",
		[69] = "",
		[73] = "",
		[75] = "",
		[79] = "",
		[80] = "",
		[81] = "",
	},
	[75] = {
		[68] = "",
		[69] = "",
		[70] = "",
		[74] = "",
		[76] = "",
		[80] = "",
		[81] = "",
		[82] = "",
	},
	[76] = {
		[69] = "",
		[70] = "",
		[71] = "",
		[75] = "",
		[77] = "",
		[81] = "",
		[82] = "",
		[83] = "",
	},
	[77] = {
		[70] = "",
		[71] = "",
		[72] = "",
		[76] = "",
		[78] = "",
		[82] = "",
		[83] = "",
		[84] = "",
	},
	[78] = {
		[71] = "",
		[72] = "",
		[77] = "",
		[83] = "",
		[84] = "",
		[163] = "",
	},
	[79] = {
		[73] = "",
		[74] = "",
		[80] = "",
		[85] = "",
		[86] = "",
	},
	[80] = {
		[73] = "",
		[74] = "",
		[75] = "",
		[79] = "",
		[81] = "",
		[85] = "",
		[86] = "",
		[87] = "",
	},
	[81] = {
		[74] = "",
		[75] = "",
		[76] = "",
		[80] = "",
		[82] = "",
		[86] = "",
		[87] = "",
		[88] = "",
	},
	[82] = {
		[75] = "",
		[76] = "",
		[77] = "",
		[81] = "",
		[83] = "",
		[87] = "",
		[88] = "",
		[89] = "",
	},
	[83] = {
		[76] = "",
		[77] = "",
		[78] = "",
		[82] = "",
		[84] = "",
		[88] = "",
		[89] = "",
		[90] = "",
	},
	[84] = {
		[77] = "",
		[78] = "",
		[83] = "",
		[89] = "",
		[90] = "",
		[163] = "",
		[167] = "",
	},
	[85] = {
		[79] = "",
		[80] = "",
		[86] = "",
		[91] = "",
	},
	[86] = {
		[79] = "",
		[80] = "",
		[81] = "",
		[85] = "",
		[87] = "",
		[92] = "",
		[93] = "",
	},
	[87] = {
		[80] = "",
		[81] = "",
		[82] = "",
		[86] = "",
		[88] = "",
		[92] = "",
		[93] = "",
		[94] = "",
	},
	[88] = {
		[81] = "",
		[82] = "",
		[83] = "",
		[87] = "",
		[89] = "",
		[93] = "",
		[94] = "",
		[95] = "",
	},
	[89] = {
		[82] = "",
		[83] = "",
		[84] = "",
		[88] = "",
		[90] = "",
		[94] = "",
		[95] = "",
		[96] = "",
	},
	[90] = {
		[83] = "",
		[84] = "",
		[89] = "",
		[95] = "",
		[96] = "",
		[163] = "",
		[167] = "",
		[171] = "",
	},
	[91] = {
		[85] = "",
		[92] = "",
		[97] = "",
	},
	[92] = {
		[86] = "",
		[87] = "",
		[91] = "",
		[93] = "",
		[98] = "",
		[99] = "",
	},
	[93] = {
		[86] = "",
		[87] = "",
		[88] = "",
		[92] = "",
		[94] = "",
		[98] = "",
		[99] = "",
		[100] = "",
	},
	[94] = {
		[87] = "",
		[88] = "",
		[89] = "",
		[93] = "",
		[95] = "",
		[99] = "",
		[100] = "",
		[101] = "",
	},
	[95] = {
		[88] = "",
		[89] = "",
		[90] = "",
		[94] = "",
		[96] = "",
		[100] = "",
		[101] = "",
		[102] = "",
	},
	[96] = {
		[89] = "",
		[90] = "",
		[95] = "",
		[101] = "",
		[102] = "",
		[167] = "",
		[171] = "",
	},
	[97] = {
		[91] = "",
		[98] = "",
	},
	[98] = {
		[92] = "",
		[93] = "",
		[97] = "",
		[99] = "",
	},
	[99] = {
		[92] = "",
		[93] = "",
		[94] = "",
		[98] = "",
		[100] = "",
	},
	[100] = {
		[93] = "",
		[94] = "",
		[95] = "",
		[99] = "",
		[101] = "",
		[2905] = "",
	},
	[101] = {
		[94] = "",
		[95] = "",
		[96] = "",
		[100] = "",
		[102] = "",
	},
	[102] = {
		[95] = "",
		[96] = "",
		[101] = "",
		[171] = "",
	},
	[103] = {
		[104] = "",
		[112] = "",
		[113] = "",
		[2460] = "",
		[2461] = "",
		[2462] = "",
	},
	[104] = {
		[103] = "",
		[105] = "",
		[112] = "",
		[113] = "",
		[114] = "",
		[2461] = "",
		[2462] = "",
		[2463] = "",
	},
	[105] = {
		[104] = "",
		[106] = "",
		[113] = "",
		[114] = "",
		[115] = "",
		[2462] = "",
		[2463] = "",
		[2464] = "",
	},
	[106] = {
		[105] = "",
		[107] = "",
		[114] = "",
		[115] = "",
		[116] = "",
		[2463] = "",
		[2464] = "",
		[2465] = "",
	},
	[107] = {
		[106] = "",
		[108] = "",
		[115] = "",
		[116] = "",
		[117] = "",
		[2464] = "",
		[2465] = "",
		[2466] = "",
	},
	[108] = {
		[107] = "",
		[109] = "",
		[116] = "",
		[117] = "",
		[118] = "",
		[2465] = "",
		[2466] = "",
		[2467] = "",
	},
	[109] = {
		[108] = "",
		[110] = "",
		[117] = "",
		[118] = "",
		[119] = "",
		[2466] = "",
		[2467] = "",
		[2468] = "",
	},
	[110] = {
		[109] = "",
		[118] = "",
		[119] = "",
		[2467] = "",
		[2468] = "",
		[2989] = "",
	},
	[112] = {
		[103] = "",
		[104] = "",
		[113] = "",
		[121] = "",
		[122] = "",
	},
	[113] = {
		[103] = "",
		[104] = "",
		[105] = "",
		[112] = "",
		[114] = "",
		[121] = "",
		[122] = "",
		[123] = "",
	},
	[114] = {
		[104] = "",
		[105] = "",
		[106] = "",
		[113] = "",
		[115] = "",
		[122] = "",
		[123] = "",
		[124] = "",
	},
	[115] = {
		[105] = "",
		[106] = "",
		[107] = "",
		[114] = "",
		[116] = "",
		[123] = "",
		[124] = "",
		[125] = "",
	},
	[116] = {
		[106] = "",
		[107] = "",
		[108] = "",
		[115] = "",
		[117] = "",
		[124] = "",
		[125] = "",
		[126] = "",
	},
	[117] = {
		[107] = "",
		[108] = "",
		[109] = "",
		[116] = "",
		[118] = "",
		[125] = "",
		[126] = "",
		[127] = "",
	},
	[118] = {
		[108] = "",
		[109] = "",
		[110] = "",
		[117] = "",
		[119] = "",
		[126] = "",
		[127] = "",
		[128] = "",
	},
	[119] = {
		[109] = "",
		[110] = "",
		[118] = "",
		[127] = "",
		[128] = "",
	},
	[121] = {
		[112] = "",
		[113] = "",
		[122] = "",
		[130] = "",
		[131] = "",
	},
	[122] = {
		[112] = "",
		[113] = "",
		[114] = "",
		[121] = "",
		[123] = "",
		[130] = "",
		[131] = "",
		[132] = "",
	},
	[123] = {
		[113] = "",
		[114] = "",
		[115] = "",
		[122] = "",
		[124] = "",
		[131] = "",
		[132] = "",
		[133] = "",
	},
	[124] = {
		[114] = "",
		[115] = "",
		[116] = "",
		[123] = "",
		[125] = "",
		[132] = "",
		[133] = "",
		[134] = "",
	},
	[125] = {
		[115] = "",
		[116] = "",
		[117] = "",
		[124] = "",
		[126] = "",
		[133] = "",
		[134] = "",
		[135] = "",
	},
	[126] = {
		[116] = "",
		[117] = "",
		[118] = "",
		[125] = "",
		[127] = "",
		[134] = "",
		[135] = "",
		[136] = "",
	},
	[127] = {
		[117] = "",
		[118] = "",
		[119] = "",
		[126] = "",
		[128] = "",
		[135] = "",
		[136] = "",
		[137] = "",
		[3682] = "",
	},
	[128] = {
		[118] = "",
		[119] = "",
		[127] = "",
		[136] = "",
		[137] = "",
	},
	[130] = {
		[44] = "",
		[45] = "",
		[121] = "",
		[122] = "",
		[131] = "",
		[139] = "",
		[140] = "",
	},
	[131] = {
		[121] = "",
		[122] = "",
		[123] = "",
		[130] = "",
		[132] = "",
		[139] = "",
		[140] = "",
		[141] = "",
	},
	[132] = {
		[122] = "",
		[123] = "",
		[124] = "",
		[131] = "",
		[133] = "",
		[140] = "",
		[141] = "",
		[142] = "",
	},
	[133] = {
		[123] = "",
		[124] = "",
		[125] = "",
		[132] = "",
		[134] = "",
		[141] = "",
		[142] = "",
		[143] = "",
	},
	[134] = {
		[124] = "",
		[125] = "",
		[126] = "",
		[133] = "",
		[135] = "",
		[142] = "",
		[143] = "",
		[144] = "",
	},
	[135] = {
		[125] = "",
		[126] = "",
		[127] = "",
		[134] = "",
		[136] = "",
		[143] = "",
		[144] = "",
	},
	[136] = {
		[126] = "",
		[127] = "",
		[128] = "",
		[135] = "",
		[137] = "",
		[144] = "",
		[3682] = "",
	},
	[137] = {
		[127] = "",
		[128] = "",
		[136] = "",
		[3682] = "",
	},
	[139] = {
		[44] = "",
		[45] = "",
		[130] = "",
		[131] = "",
		[140] = "",
	},
	[140] = {
		[44] = "",
		[45] = "",
		[46] = "",
		[130] = "",
		[131] = "",
		[132] = "",
		[139] = "",
		[141] = "",
	},
	[141] = {
		[45] = "",
		[46] = "",
		[47] = "",
		[131] = "",
		[132] = "",
		[133] = "",
		[140] = "",
		[142] = "",
	},
	[142] = {
		[46] = "",
		[47] = "",
		[48] = "",
		[54] = "",
		[132] = "",
		[133] = "",
		[134] = "",
		[141] = "",
		[143] = "",
	},
	[143] = {
		[47] = "",
		[48] = "",
		[54] = "",
		[133] = "",
		[134] = "",
		[135] = "",
		[142] = "",
		[144] = "",
	},
	[144] = {
		[48] = "",
		[54] = "",
		[134] = "",
		[135] = "",
		[136] = "",
		[143] = "",
	},
	[146] = {
		[147] = "",
		[2983] = "",
		[2987] = "",
	},
	[147] = {
		[146] = "",
		[290] = "",
		[295] = "",
		[300] = "",
		[2983] = "",
		[2987] = "",
	},
	[148] = {
		[149] = "",
		[153] = "",
		[154] = "",
		[2551] = "",
		[2552] = "",
		[2553] = "",
		[2980] = "",
	},
	[149] = {
		[148] = "",
		[153] = "",
		[154] = "",
		[2552] = "",
		[2553] = "",
		[2554] = "",
		[2968] = "",
	},
	[151] = {
		[152] = "",
		[156] = "",
		[157] = "",
		[2546] = "",
		[2555] = "",
	},
	[152] = {
		[151] = "",
		[156] = "",
		[157] = "",
		[1213] = "",
		[1224] = "",
		[2546] = "",
		[2555] = "",
		[3297] = "",
	},
	[153] = {
		[148] = "",
		[149] = "",
		[154] = "",
		[158] = "",
		[159] = "",
		[2393] = "",
		[2551] = "",
		[2552] = "",
		[2553] = "",
		[2980] = "",
	},
	[154] = {
		[148] = "",
		[149] = "",
		[153] = "",
		[155] = "",
		[158] = "",
		[159] = "",
		[160] = "",
		[2968] = "",
	},
	[155] = {
		[154] = "",
		[156] = "",
		[159] = "",
		[160] = "",
		[161] = "",
		[2968] = "",
	},
	[156] = {
		[151] = "",
		[152] = "",
		[155] = "",
		[157] = "",
		[160] = "",
		[161] = "",
		[162] = "",
	},
	[157] = {
		[151] = "",
		[152] = "",
		[156] = "",
		[161] = "",
		[162] = "",
		[1224] = "",
		[1235] = "",
		[1246] = "",
		[2555] = "",
	},
	[158] = {
		[153] = "",
		[154] = "",
		[159] = "",
		[2392] = "",
		[2393] = "",
		[2394] = "",
		[2980] = "",
	},
	[159] = {
		[153] = "",
		[154] = "",
		[155] = "",
		[158] = "",
		[160] = "",
		[2393] = "",
		[2394] = "",
		[2395] = "",
	},
	[160] = {
		[154] = "",
		[155] = "",
		[156] = "",
		[159] = "",
		[161] = "",
		[2394] = "",
		[2395] = "",
		[2396] = "",
	},
	[161] = {
		[155] = "",
		[156] = "",
		[157] = "",
		[160] = "",
		[162] = "",
		[2395] = "",
		[2396] = "",
		[2405] = "",
		[2903] = "",
	},
	[162] = {
		[156] = "",
		[157] = "",
		[161] = "",
		[1235] = "",
		[1246] = "",
		[1257] = "",
		[2396] = "",
		[2903] = "",
	},
	[163] = {
		[78] = "",
		[84] = "",
		[90] = "",
		[164] = "",
		[167] = "",
		[168] = "",
	},
	[164] = {
		[163] = "",
		[165] = "",
		[167] = "",
		[168] = "",
		[169] = "",
	},
	[165] = {
		[164] = "",
		[166] = "",
		[168] = "",
		[169] = "",
		[2904] = "",
	},
	[166] = {
		[165] = "",
		[169] = "",
		[329] = "",
		[330] = "",
		[334] = "",
		[335] = "",
		[339] = "",
		[340] = "",
		[345] = "",
		[2904] = "",
	},
	[167] = {
		[84] = "",
		[90] = "",
		[96] = "",
		[163] = "",
		[164] = "",
		[168] = "",
		[171] = "",
		[172] = "",
	},
	[168] = {
		[163] = "",
		[164] = "",
		[165] = "",
		[167] = "",
		[169] = "",
		[171] = "",
		[172] = "",
		[173] = "",
	},
	[169] = {
		[164] = "",
		[165] = "",
		[166] = "",
		[168] = "",
		[172] = "",
		[173] = "",
		[174] = "",
		[2904] = "",
	},
	[171] = {
		[90] = "",
		[96] = "",
		[102] = "",
		[167] = "",
		[168] = "",
		[172] = "",
	},
	[172] = {
		[167] = "",
		[168] = "",
		[169] = "",
		[171] = "",
		[173] = "",
	},
	[173] = {
		[168] = "",
		[169] = "",
		[172] = "",
		[174] = "",
	},
	[174] = {
		[169] = "",
		[173] = "",
		[335] = "",
		[339] = "",
		[340] = "",
		[344] = "",
		[345] = "",
		[349] = "",
		[350] = "",
	},
	[176] = {
		[135] = "",
		[146] = "",
		[177] = "",
		[180] = "",
		[181] = "",
	},
	[177] = {
		[146] = "",
		[147] = "",
		[176] = "",
		[178] = "",
		[180] = "",
		[181] = "",
		[182] = "",
		[290] = "",
		[3682] = "",
	},
	[178] = {
		[147] = "",
		[177] = "",
		[181] = "",
		[182] = "",
		[295] = "",
		[300] = "",
		[305] = "",
		[310] = "",
	},
	[179] = {
		[48] = "",
		[54] = "",
		[180] = "",
		[183] = "",
		[184] = "",
	},
	[180] = {
		[176] = "",
		[177] = "",
		[179] = "",
		[181] = "",
		[183] = "",
		[184] = "",
		[185] = "",
	},
	[181] = {
		[176] = "",
		[177] = "",
		[178] = "",
		[180] = "",
		[182] = "",
		[184] = "",
		[185] = "",
		[186] = "",
	},
	[182] = {
		[177] = "",
		[178] = "",
		[181] = "",
		[185] = "",
		[186] = "",
		[305] = "",
		[310] = "",
		[315] = "",
	},
	[183] = {
		[54] = "",
		[60] = "",
		[66] = "",
		[179] = "",
		[180] = "",
		[184] = "",
		[188] = "",
	},
	[184] = {
		[179] = "",
		[180] = "",
		[181] = "",
		[183] = "",
		[185] = "",
		[188] = "",
		[189] = "",
	},
	[185] = {
		[180] = "",
		[181] = "",
		[182] = "",
		[184] = "",
		[186] = "",
		[188] = "",
		[189] = "",
		[190] = "",
	},
	[186] = {
		[181] = "",
		[182] = "",
		[185] = "",
		[189] = "",
		[190] = "",
		[310] = "",
		[315] = "",
		[320] = "",
	},
	[188] = {
		[183] = "",
		[184] = "",
		[185] = "",
		[189] = "",
		[192] = "",
		[193] = "",
	},
	[189] = {
		[184] = "",
		[185] = "",
		[186] = "",
		[188] = "",
		[190] = "",
		[192] = "",
		[193] = "",
		[194] = "",
	},
	[190] = {
		[185] = "",
		[186] = "",
		[189] = "",
		[193] = "",
		[194] = "",
		[315] = "",
		[320] = "",
		[325] = "",
	},
	[192] = {
		[188] = "",
		[189] = "",
		[193] = "",
		[196] = "",
		[197] = "",
	},
	[193] = {
		[188] = "",
		[189] = "",
		[190] = "",
		[192] = "",
		[194] = "",
		[196] = "",
		[197] = "",
		[198] = "",
	},
	[194] = {
		[189] = "",
		[190] = "",
		[193] = "",
		[197] = "",
		[198] = "",
		[320] = "",
		[325] = "",
		[330] = "",
	},
	[195] = {
		[72] = "",
		[78] = "",
		[90] = "",
		[163] = "",
		[164] = "",
		[165] = "",
		[167] = "",
		[168] = "",
		[196] = "",
	},
	[196] = {
		[90] = "",
		[163] = "",
		[164] = "",
		[165] = "",
		[167] = "",
		[168] = "",
		[169] = "",
		[192] = "",
		[193] = "",
		[195] = "",
		[197] = "",
	},
	[197] = {
		[164] = "",
		[165] = "",
		[166] = "",
		[168] = "",
		[192] = "",
		[193] = "",
		[194] = "",
		[196] = "",
		[198] = "",
		[2904] = "",
	},
	[198] = {
		[165] = "",
		[166] = "",
		[169] = "",
		[193] = "",
		[194] = "",
		[197] = "",
		[325] = "",
		[330] = "",
		[335] = "",
	},
	[199] = {
		[200] = "",
		[207] = "",
		[208] = "",
		[2728] = "",
	},
	[200] = {
		[199] = "",
		[201] = "",
		[207] = "",
		[208] = "",
		[209] = "",
	},
	[201] = {
		[200] = "",
		[202] = "",
		[208] = "",
		[209] = "",
		[210] = "",
	},
	[202] = {
		[201] = "",
		[203] = "",
		[209] = "",
		[210] = "",
		[211] = "",
	},
	[203] = {
		[202] = "",
		[204] = "",
		[210] = "",
		[211] = "",
		[212] = "",
	},
	[204] = {
		[203] = "",
		[205] = "",
		[211] = "",
		[212] = "",
		[213] = "",
	},
	[205] = {
		[204] = "",
		[206] = "",
		[212] = "",
		[213] = "",
		[214] = "",
	},
	[206] = {
		[205] = "",
		[213] = "",
		[214] = "",
	},
	[207] = {
		[199] = "",
		[200] = "",
		[208] = "",
		[215] = "",
		[216] = "",
		[2728] = "",
	},
	[208] = {
		[199] = "",
		[200] = "",
		[201] = "",
		[207] = "",
		[209] = "",
		[215] = "",
		[216] = "",
		[217] = "",
	},
	[209] = {
		[200] = "",
		[201] = "",
		[202] = "",
		[208] = "",
		[210] = "",
		[216] = "",
		[217] = "",
		[218] = "",
	},
	[210] = {
		[201] = "",
		[202] = "",
		[203] = "",
		[209] = "",
		[211] = "",
		[217] = "",
		[218] = "",
		[219] = "",
	},
	[211] = {
		[202] = "",
		[203] = "",
		[204] = "",
		[210] = "",
		[212] = "",
		[218] = "",
		[219] = "",
		[220] = "",
	},
	[212] = {
		[203] = "",
		[204] = "",
		[205] = "",
		[211] = "",
		[213] = "",
		[219] = "",
		[220] = "",
		[221] = "",
	},
	[213] = {
		[204] = "",
		[205] = "",
		[206] = "",
		[212] = "",
		[214] = "",
		[220] = "",
		[221] = "",
		[222] = "",
	},
	[214] = {
		[205] = "",
		[206] = "",
		[213] = "",
		[221] = "",
		[222] = "",
	},
	[215] = {
		[207] = "",
		[208] = "",
		[216] = "",
		[223] = "",
		[224] = "",
	},
	[216] = {
		[207] = "",
		[208] = "",
		[209] = "",
		[215] = "",
		[217] = "",
		[223] = "",
		[224] = "",
		[225] = "",
	},
	[217] = {
		[208] = "",
		[209] = "",
		[210] = "",
		[216] = "",
		[218] = "",
		[224] = "",
		[225] = "",
		[226] = "",
	},
	[218] = {
		[209] = "",
		[210] = "",
		[211] = "",
		[217] = "",
		[219] = "",
		[225] = "",
		[226] = "",
		[227] = "",
	},
	[219] = {
		[210] = "",
		[211] = "",
		[212] = "",
		[218] = "",
		[220] = "",
		[226] = "",
		[227] = "",
		[228] = "",
	},
	[220] = {
		[211] = "",
		[212] = "",
		[213] = "",
		[219] = "",
		[221] = "",
		[227] = "",
		[228] = "",
		[229] = "",
	},
	[221] = {
		[212] = "",
		[213] = "",
		[214] = "",
		[220] = "",
		[222] = "",
		[228] = "",
		[229] = "",
		[230] = "",
	},
	[222] = {
		[213] = "",
		[214] = "",
		[221] = "",
		[229] = "",
		[230] = "",
	},
	[223] = {
		[215] = "",
		[216] = "",
		[224] = "",
		[231] = "",
		[232] = "",
	},
	[224] = {
		[215] = "",
		[216] = "",
		[217] = "",
		[223] = "",
		[225] = "",
		[231] = "",
		[232] = "",
		[233] = "",
	},
	[225] = {
		[216] = "",
		[217] = "",
		[218] = "",
		[224] = "",
		[226] = "",
		[232] = "",
		[233] = "",
		[234] = "",
	},
	[226] = {
		[217] = "",
		[218] = "",
		[219] = "",
		[225] = "",
		[227] = "",
		[233] = "",
		[234] = "",
		[235] = "",
	},
	[227] = {
		[218] = "",
		[219] = "",
		[220] = "",
		[226] = "",
		[228] = "",
		[234] = "",
		[235] = "",
		[236] = "",
	},
	[228] = {
		[219] = "",
		[220] = "",
		[221] = "",
		[227] = "",
		[229] = "",
		[235] = "",
		[236] = "",
		[237] = "",
	},
	[229] = {
		[220] = "",
		[221] = "",
		[222] = "",
		[228] = "",
		[230] = "",
		[236] = "",
		[237] = "",
		[238] = "",
	},
	[230] = {
		[221] = "",
		[222] = "",
		[229] = "",
		[237] = "",
		[238] = "",
	},
	[231] = {
		[223] = "",
		[224] = "",
		[232] = "",
		[239] = "",
		[240] = "",
	},
	[232] = {
		[223] = "",
		[224] = "",
		[225] = "",
		[231] = "",
		[233] = "",
		[239] = "",
		[240] = "",
		[241] = "",
	},
	[233] = {
		[224] = "",
		[225] = "",
		[226] = "",
		[232] = "",
		[234] = "",
		[240] = "",
		[241] = "",
		[242] = "",
	},
	[234] = {
		[225] = "",
		[226] = "",
		[227] = "",
		[233] = "",
		[235] = "",
		[241] = "",
		[242] = "",
		[243] = "",
	},
	[235] = {
		[226] = "",
		[227] = "",
		[228] = "",
		[234] = "",
		[236] = "",
		[242] = "",
		[243] = "",
		[244] = "",
	},
	[236] = {
		[227] = "",
		[228] = "",
		[229] = "",
		[235] = "",
		[237] = "",
		[243] = "",
		[244] = "",
		[245] = "",
	},
	[237] = {
		[228] = "",
		[229] = "",
		[230] = "",
		[236] = "",
		[238] = "",
		[244] = "",
		[245] = "",
		[246] = "",
	},
	[238] = {
		[229] = "",
		[230] = "",
		[237] = "",
		[245] = "",
		[246] = "",
	},
	[239] = {
		[231] = "",
		[232] = "",
		[240] = "",
		[247] = "",
		[248] = "",
	},
	[240] = {
		[231] = "",
		[232] = "",
		[233] = "",
		[239] = "",
		[241] = "",
		[247] = "",
		[248] = "",
		[249] = "",
	},
	[241] = {
		[232] = "",
		[233] = "",
		[234] = "",
		[240] = "",
		[242] = "",
		[248] = "",
		[249] = "",
		[250] = "",
	},
	[242] = {
		[233] = "",
		[234] = "",
		[235] = "",
		[241] = "",
		[243] = "",
		[249] = "",
		[250] = "",
		[251] = "",
	},
	[243] = {
		[234] = "",
		[235] = "",
		[236] = "",
		[242] = "",
		[244] = "",
		[250] = "",
		[251] = "",
		[252] = "",
	},
	[244] = {
		[235] = "",
		[236] = "",
		[237] = "",
		[243] = "",
		[245] = "",
		[251] = "",
		[252] = "",
		[253] = "",
	},
	[245] = {
		[236] = "",
		[237] = "",
		[238] = "",
		[244] = "",
		[246] = "",
		[252] = "",
		[253] = "",
		[254] = "",
	},
	[246] = {
		[237] = "",
		[238] = "",
		[245] = "",
		[253] = "",
		[254] = "",
	},
	[247] = {
		[239] = "",
		[240] = "",
		[248] = "",
		[255] = "",
		[256] = "",
	},
	[248] = {
		[239] = "",
		[240] = "",
		[241] = "",
		[247] = "",
		[249] = "",
		[255] = "",
		[256] = "",
		[257] = "",
	},
	[249] = {
		[240] = "",
		[241] = "",
		[242] = "",
		[248] = "",
		[250] = "",
		[256] = "",
		[257] = "",
		[258] = "",
	},
	[250] = {
		[241] = "",
		[242] = "",
		[243] = "",
		[249] = "",
		[251] = "",
		[257] = "",
		[258] = "",
		[259] = "",
	},
	[251] = {
		[242] = "",
		[243] = "",
		[244] = "",
		[250] = "",
		[252] = "",
		[258] = "",
		[259] = "",
		[260] = "",
	},
	[252] = {
		[243] = "",
		[244] = "",
		[245] = "",
		[251] = "",
		[253] = "",
		[259] = "",
		[260] = "",
		[261] = "",
	},
	[253] = {
		[244] = "",
		[245] = "",
		[246] = "",
		[252] = "",
		[254] = "",
		[260] = "",
		[261] = "",
		[262] = "",
	},
	[254] = {
		[245] = "",
		[246] = "",
		[253] = "",
		[261] = "",
		[262] = "",
	},
	[255] = {
		[247] = "",
		[248] = "",
		[256] = "",
		[263] = "",
		[264] = "",
		[2727] = "",
	},
	[256] = {
		[247] = "",
		[248] = "",
		[249] = "",
		[255] = "",
		[257] = "",
		[263] = "",
		[264] = "",
		[265] = "",
		[2727] = "",
	},
	[257] = {
		[248] = "",
		[249] = "",
		[250] = "",
		[256] = "",
		[258] = "",
		[264] = "",
		[265] = "",
		[266] = "",
	},
	[258] = {
		[249] = "",
		[250] = "",
		[251] = "",
		[257] = "",
		[259] = "",
		[265] = "",
		[266] = "",
		[267] = "",
	},
	[259] = {
		[250] = "",
		[251] = "",
		[252] = "",
		[258] = "",
		[260] = "",
		[266] = "",
		[267] = "",
		[268] = "",
	},
	[260] = {
		[251] = "",
		[252] = "",
		[253] = "",
		[259] = "",
		[261] = "",
		[267] = "",
		[268] = "",
		[269] = "",
	},
	[261] = {
		[252] = "",
		[253] = "",
		[254] = "",
		[260] = "",
		[262] = "",
		[268] = "",
		[269] = "",
		[270] = "",
	},
	[262] = {
		[253] = "",
		[254] = "",
		[261] = "",
		[269] = "",
		[270] = "",
	},
	[263] = {
		[255] = "",
		[256] = "",
		[264] = "",
		[271] = "",
		[272] = "",
		[2727] = "",
	},
	[264] = {
		[255] = "",
		[256] = "",
		[257] = "",
		[263] = "",
		[265] = "",
		[271] = "",
		[272] = "",
		[273] = "",
		[2727] = "",
	},
	[265] = {
		[256] = "",
		[257] = "",
		[258] = "",
		[264] = "",
		[266] = "",
		[272] = "",
		[273] = "",
		[274] = "",
	},
	[266] = {
		[257] = "",
		[258] = "",
		[259] = "",
		[265] = "",
		[267] = "",
		[273] = "",
		[274] = "",
		[275] = "",
	},
	[267] = {
		[258] = "",
		[259] = "",
		[260] = "",
		[266] = "",
		[268] = "",
		[274] = "",
		[275] = "",
		[276] = "",
	},
	[268] = {
		[259] = "",
		[260] = "",
		[261] = "",
		[267] = "",
		[269] = "",
		[275] = "",
		[276] = "",
		[277] = "",
	},
	[269] = {
		[260] = "",
		[261] = "",
		[262] = "",
		[268] = "",
		[270] = "",
		[276] = "",
		[277] = "",
		[278] = "",
	},
	[270] = {
		[261] = "",
		[262] = "",
		[269] = "",
		[277] = "",
		[278] = "",
	},
	[271] = {
		[263] = "",
		[264] = "",
		[272] = "",
	},
	[272] = {
		[263] = "",
		[264] = "",
		[265] = "",
		[271] = "",
		[273] = "",
	},
	[273] = {
		[264] = "",
		[265] = "",
		[266] = "",
		[272] = "",
		[274] = "",
	},
	[274] = {
		[265] = "",
		[266] = "",
		[267] = "",
		[273] = "",
		[275] = "",
	},
	[275] = {
		[266] = "",
		[267] = "",
		[268] = "",
		[274] = "",
		[276] = "",
	},
	[276] = {
		[267] = "",
		[268] = "",
		[269] = "",
		[275] = "",
		[277] = "",
	},
	[277] = {
		[268] = "",
		[269] = "",
		[270] = "",
		[276] = "",
		[278] = "",
	},
	[278] = {
		[269] = "",
		[270] = "",
		[277] = "",
	},
	[279] = {
		[280] = "",
		[284] = "",
		[285] = "",
	},
	[280] = {
		[279] = "",
		[281] = "",
		[284] = "",
		[285] = "",
		[286] = "",
	},
	[281] = {
		[280] = "",
		[282] = "",
		[285] = "",
		[286] = "",
		[287] = "",
	},
	[282] = {
		[281] = "",
		[283] = "",
		[286] = "",
		[287] = "",
		[288] = "",
	},
	[283] = {
		[282] = "",
		[287] = "",
		[288] = "",
		[2361] = "",
		[2363] = "",
	},
	[284] = {
		[279] = "",
		[280] = "",
		[285] = "",
		[289] = "",
		[290] = "",
	},
	[285] = {
		[279] = "",
		[280] = "",
		[281] = "",
		[284] = "",
		[286] = "",
		[289] = "",
		[290] = "",
		[291] = "",
	},
	[286] = {
		[280] = "",
		[281] = "",
		[282] = "",
		[285] = "",
		[287] = "",
		[290] = "",
		[291] = "",
		[292] = "",
	},
	[287] = {
		[281] = "",
		[282] = "",
		[283] = "",
		[286] = "",
		[288] = "",
		[291] = "",
		[292] = "",
		[293] = "",
	},
	[288] = {
		[282] = "",
		[283] = "",
		[287] = "",
		[292] = "",
		[293] = "",
		[2361] = "",
		[2363] = "",
		[2854] = "",
	},
	[289] = {
		[284] = "",
		[285] = "",
		[290] = "",
		[294] = "",
		[295] = "",
	},
	[290] = {
		[284] = "",
		[285] = "",
		[286] = "",
		[289] = "",
		[291] = "",
		[294] = "",
		[295] = "",
		[296] = "",
	},
	[291] = {
		[285] = "",
		[286] = "",
		[287] = "",
		[290] = "",
		[292] = "",
		[295] = "",
		[296] = "",
		[297] = "",
	},
	[292] = {
		[286] = "",
		[287] = "",
		[288] = "",
		[291] = "",
		[293] = "",
		[296] = "",
		[297] = "",
		[298] = "",
	},
	[293] = {
		[287] = "",
		[288] = "",
		[292] = "",
		[297] = "",
		[298] = "",
		[2363] = "",
		[2854] = "",
	},
	[294] = {
		[289] = "",
		[290] = "",
		[295] = "",
		[299] = "",
		[300] = "",
	},
	[295] = {
		[289] = "",
		[290] = "",
		[291] = "",
		[294] = "",
		[296] = "",
		[299] = "",
		[300] = "",
		[301] = "",
	},
	[296] = {
		[290] = "",
		[291] = "",
		[292] = "",
		[295] = "",
		[297] = "",
		[300] = "",
		[301] = "",
		[302] = "",
	},
	[297] = {
		[291] = "",
		[292] = "",
		[293] = "",
		[296] = "",
		[298] = "",
		[301] = "",
		[302] = "",
		[303] = "",
	},
	[298] = {
		[292] = "",
		[293] = "",
		[297] = "",
		[302] = "",
		[303] = "",
		[2854] = "",
	},
	[299] = {
		[294] = "",
		[295] = "",
		[300] = "",
		[304] = "",
		[305] = "",
	},
	[300] = {
		[294] = "",
		[295] = "",
		[296] = "",
		[299] = "",
		[301] = "",
		[304] = "",
		[305] = "",
		[306] = "",
	},
	[301] = {
		[295] = "",
		[296] = "",
		[297] = "",
		[300] = "",
		[302] = "",
		[305] = "",
		[306] = "",
		[307] = "",
	},
	[302] = {
		[296] = "",
		[297] = "",
		[298] = "",
		[301] = "",
		[303] = "",
		[306] = "",
		[307] = "",
		[308] = "",
	},
	[303] = {
		[297] = "",
		[298] = "",
		[302] = "",
		[307] = "",
		[308] = "",
	},
	[304] = {
		[299] = "",
		[300] = "",
		[305] = "",
		[309] = "",
		[310] = "",
	},
	[305] = {
		[299] = "",
		[300] = "",
		[301] = "",
		[304] = "",
		[306] = "",
		[309] = "",
		[310] = "",
		[311] = "",
	},
	[306] = {
		[300] = "",
		[301] = "",
		[302] = "",
		[305] = "",
		[307] = "",
		[310] = "",
		[311] = "",
		[312] = "",
	},
	[307] = {
		[301] = "",
		[302] = "",
		[303] = "",
		[306] = "",
		[308] = "",
		[311] = "",
		[312] = "",
		[313] = "",
	},
	[308] = {
		[302] = "",
		[303] = "",
		[307] = "",
		[312] = "",
		[313] = "",
	},
	[309] = {
		[304] = "",
		[305] = "",
		[310] = "",
		[314] = "",
		[315] = "",
	},
	[310] = {
		[304] = "",
		[305] = "",
		[306] = "",
		[309] = "",
		[311] = "",
		[314] = "",
		[315] = "",
		[316] = "",
	},
	[311] = {
		[305] = "",
		[306] = "",
		[307] = "",
		[310] = "",
		[312] = "",
		[315] = "",
		[316] = "",
		[317] = "",
	},
	[312] = {
		[306] = "",
		[307] = "",
		[308] = "",
		[311] = "",
		[313] = "",
		[316] = "",
		[317] = "",
		[318] = "",
	},
	[313] = {
		[307] = "",
		[308] = "",
		[312] = "",
		[317] = "",
		[318] = "",
	},
	[314] = {
		[309] = "",
		[310] = "",
		[315] = "",
		[319] = "",
		[320] = "",
	},
	[315] = {
		[309] = "",
		[310] = "",
		[311] = "",
		[314] = "",
		[316] = "",
		[319] = "",
		[320] = "",
		[321] = "",
	},
	[316] = {
		[310] = "",
		[311] = "",
		[312] = "",
		[315] = "",
		[317] = "",
		[320] = "",
		[321] = "",
		[322] = "",
	},
	[317] = {
		[311] = "",
		[312] = "",
		[313] = "",
		[316] = "",
		[318] = "",
		[321] = "",
		[322] = "",
		[323] = "",
	},
	[318] = {
		[312] = "",
		[313] = "",
		[317] = "",
		[322] = "",
		[323] = "",
	},
	[319] = {
		[314] = "",
		[315] = "",
		[320] = "",
		[324] = "",
		[325] = "",
	},
	[320] = {
		[314] = "",
		[315] = "",
		[316] = "",
		[319] = "",
		[321] = "",
		[324] = "",
		[325] = "",
		[326] = "",
	},
	[321] = {
		[315] = "",
		[316] = "",
		[317] = "",
		[320] = "",
		[322] = "",
		[325] = "",
		[326] = "",
		[327] = "",
	},
	[322] = {
		[316] = "",
		[317] = "",
		[318] = "",
		[321] = "",
		[323] = "",
		[326] = "",
		[327] = "",
		[328] = "",
	},
	[323] = {
		[317] = "",
		[318] = "",
		[322] = "",
		[327] = "",
		[328] = "",
	},
	[324] = {
		[319] = "",
		[320] = "",
		[325] = "",
		[329] = "",
		[330] = "",
	},
	[325] = {
		[319] = "",
		[320] = "",
		[321] = "",
		[324] = "",
		[326] = "",
		[329] = "",
		[330] = "",
		[331] = "",
	},
	[326] = {
		[320] = "",
		[321] = "",
		[322] = "",
		[325] = "",
		[327] = "",
		[330] = "",
		[331] = "",
		[332] = "",
	},
	[327] = {
		[321] = "",
		[322] = "",
		[323] = "",
		[326] = "",
		[328] = "",
		[331] = "",
		[332] = "",
		[333] = "",
	},
	[328] = {
		[322] = "",
		[323] = "",
		[327] = "",
		[332] = "",
		[333] = "",
	},
	[329] = {
		[324] = "",
		[325] = "",
		[330] = "",
		[334] = "",
		[335] = "",
	},
	[330] = {
		[324] = "",
		[325] = "",
		[326] = "",
		[329] = "",
		[331] = "",
		[334] = "",
		[335] = "",
		[336] = "",
	},
	[331] = {
		[325] = "",
		[326] = "",
		[327] = "",
		[330] = "",
		[332] = "",
		[335] = "",
		[336] = "",
		[337] = "",
	},
	[332] = {
		[326] = "",
		[327] = "",
		[328] = "",
		[331] = "",
		[333] = "",
		[336] = "",
		[337] = "",
		[338] = "",
	},
	[333] = {
		[327] = "",
		[328] = "",
		[332] = "",
		[337] = "",
		[338] = "",
	},
	[334] = {
		[329] = "",
		[330] = "",
		[335] = "",
		[339] = "",
		[340] = "",
	},
	[335] = {
		[329] = "",
		[330] = "",
		[331] = "",
		[334] = "",
		[336] = "",
		[339] = "",
		[340] = "",
		[341] = "",
	},
	[336] = {
		[330] = "",
		[331] = "",
		[332] = "",
		[335] = "",
		[337] = "",
		[340] = "",
		[341] = "",
		[342] = "",
	},
	[337] = {
		[331] = "",
		[332] = "",
		[333] = "",
		[336] = "",
		[338] = "",
		[341] = "",
		[342] = "",
		[343] = "",
	},
	[338] = {
		[332] = "",
		[333] = "",
		[337] = "",
		[342] = "",
		[343] = "",
	},
	[339] = {
		[334] = "",
		[335] = "",
		[340] = "",
		[344] = "",
		[345] = "",
	},
	[340] = {
		[334] = "",
		[335] = "",
		[336] = "",
		[339] = "",
		[341] = "",
		[344] = "",
		[345] = "",
		[346] = "",
	},
	[341] = {
		[335] = "",
		[336] = "",
		[337] = "",
		[340] = "",
		[342] = "",
		[345] = "",
		[346] = "",
		[347] = "",
	},
	[342] = {
		[336] = "",
		[337] = "",
		[338] = "",
		[341] = "",
		[343] = "",
		[346] = "",
		[347] = "",
		[348] = "",
	},
	[343] = {
		[337] = "",
		[338] = "",
		[342] = "",
		[347] = "",
		[348] = "",
	},
	[344] = {
		[339] = "",
		[340] = "",
		[345] = "",
		[349] = "",
		[350] = "",
	},
	[345] = {
		[339] = "",
		[340] = "",
		[341] = "",
		[344] = "",
		[346] = "",
		[349] = "",
		[350] = "",
		[351] = "",
	},
	[346] = {
		[340] = "",
		[341] = "",
		[342] = "",
		[345] = "",
		[347] = "",
		[350] = "",
		[351] = "",
		[352] = "",
	},
	[347] = {
		[341] = "",
		[342] = "",
		[343] = "",
		[346] = "",
		[348] = "",
		[351] = "",
		[352] = "",
		[353] = "",
	},
	[348] = {
		[342] = "",
		[343] = "",
		[347] = "",
		[352] = "",
		[353] = "",
	},
	[349] = {
		[344] = "",
		[345] = "",
		[350] = "",
		[354] = "",
		[355] = "",
	},
	[350] = {
		[344] = "",
		[345] = "",
		[346] = "",
		[349] = "",
		[351] = "",
		[354] = "",
		[355] = "",
		[356] = "",
	},
	[351] = {
		[345] = "",
		[346] = "",
		[347] = "",
		[350] = "",
		[352] = "",
		[355] = "",
		[356] = "",
		[357] = "",
	},
	[352] = {
		[346] = "",
		[347] = "",
		[348] = "",
		[351] = "",
		[353] = "",
		[356] = "",
		[357] = "",
		[358] = "",
	},
	[353] = {
		[347] = "",
		[348] = "",
		[352] = "",
		[357] = "",
		[358] = "",
	},
	[354] = {
		[349] = "",
		[350] = "",
		[355] = "",
		[359] = "",
		[360] = "",
	},
	[355] = {
		[349] = "",
		[350] = "",
		[351] = "",
		[354] = "",
		[356] = "",
		[359] = "",
		[360] = "",
		[361] = "",
	},
	[356] = {
		[350] = "",
		[351] = "",
		[352] = "",
		[355] = "",
		[357] = "",
		[360] = "",
		[361] = "",
		[362] = "",
	},
	[357] = {
		[351] = "",
		[352] = "",
		[353] = "",
		[356] = "",
		[358] = "",
		[361] = "",
		[362] = "",
		[363] = "",
	},
	[358] = {
		[352] = "",
		[353] = "",
		[357] = "",
		[362] = "",
		[363] = "",
		[2727] = "KingBeetle",
	},
	[359] = {
		[354] = "",
		[355] = "",
		[360] = "",
	},
	[360] = {
		[354] = "",
		[355] = "",
		[356] = "",
		[359] = "",
		[361] = "",
		[2880] = "",
	},
	[361] = {
		[355] = "",
		[356] = "",
		[357] = "",
		[360] = "",
		[362] = "",
		[2879] = "",
		[2880] = "",
	},
	[362] = {
		[356] = "",
		[357] = "",
		[358] = "",
		[361] = "",
		[363] = "",
		[2879] = "",
		[2880] = "",
	},
	[363] = {
		[357] = "",
		[358] = "",
		[362] = "",
		[2879] = "",
	},
	[364] = {
		[365] = "",
		[368] = "",
		[369] = "",
		[2881] = "",
	},
	[365] = {
		[364] = "",
		[366] = "",
		[368] = "",
		[369] = "",
		[370] = "",
		[2881] = "",
		[2882] = "",
	},
	[366] = {
		[365] = "",
		[367] = "",
		[369] = "",
		[370] = "",
		[371] = "",
		[2881] = "",
		[2882] = "",
	},
	[367] = {
		[366] = "",
		[370] = "",
		[371] = "",
		[2883] = "",
	},
	[368] = {
		[364] = "",
		[365] = "",
		[369] = "",
		[372] = "",
		[373] = "",
	},
	[369] = {
		[364] = "",
		[365] = "",
		[366] = "",
		[368] = "",
		[370] = "",
		[372] = "",
		[373] = "",
		[374] = "",
	},
	[370] = {
		[365] = "",
		[366] = "",
		[367] = "",
		[369] = "",
		[371] = "",
		[373] = "",
		[374] = "",
		[375] = "",
	},
	[371] = {
		[366] = "",
		[367] = "",
		[370] = "",
		[374] = "",
		[375] = "",
		[2883] = "",
		[2884] = "",
	},
	[372] = {
		[368] = "",
		[369] = "",
		[373] = "",
		[376] = "",
		[377] = "",
	},
	[373] = {
		[368] = "",
		[369] = "",
		[370] = "",
		[372] = "",
		[374] = "",
		[376] = "",
		[377] = "",
		[378] = "",
		[2885] = "",
	},
	[374] = {
		[369] = "",
		[370] = "",
		[371] = "",
		[373] = "",
		[375] = "",
		[377] = "",
		[378] = "",
		[379] = "",
	},
	[375] = {
		[370] = "",
		[371] = "",
		[374] = "",
		[378] = "",
		[379] = "",
		[2884] = "",
		[2885] = "",
	},
	[376] = {
		[372] = "",
		[373] = "",
		[377] = "",
		[380] = "",
		[381] = "",
	},
	[377] = {
		[372] = "",
		[373] = "",
		[374] = "",
		[376] = "",
		[378] = "",
		[380] = "",
		[381] = "",
		[382] = "",
	},
	[378] = {
		[373] = "",
		[374] = "",
		[375] = "",
		[377] = "",
		[379] = "",
		[381] = "",
		[382] = "",
		[383] = "",
	},
	[379] = {
		[374] = "",
		[375] = "",
		[378] = "",
		[382] = "",
		[383] = "",
		[2885] = "",
	},
	[380] = {
		[376] = "",
		[377] = "",
		[381] = "",
		[384] = "",
		[385] = "",
		[2887] = "",
	},
	[381] = {
		[376] = "",
		[377] = "",
		[378] = "",
		[380] = "",
		[382] = "",
		[384] = "",
		[385] = "",
		[386] = "",
	},
	[382] = {
		[377] = "",
		[378] = "",
		[379] = "",
		[381] = "",
		[383] = "",
		[385] = "",
		[386] = "",
	},
	[383] = {
		[378] = "",
		[379] = "",
		[382] = "",
	},
	[384] = {
		[380] = "",
		[381] = "",
		[385] = "",
		[2886] = "",
		[2887] = "",
	},
	[385] = {
		[380] = "",
		[381] = "",
		[382] = "",
		[384] = "",
		[386] = "",
	},
	[386] = {
		[381] = "",
		[382] = "",
		[385] = "",
		[387] = "",
	},
	[387] = {
		[386] = "",
	},
	[388] = {
		[389] = "",
		[391] = "",
		[392] = "",
	},
	[389] = {
		[388] = "",
		[390] = "",
		[391] = "",
		[392] = "",
		[393] = "",
	},
	[390] = {
		[389] = "",
		[392] = "",
		[393] = "",
		[2892] = "",
		[2894] = "",
		[2895] = "Jump1",
		[2896] = "",
	},
	[391] = {
		[388] = "",
		[389] = "",
		[392] = "",
		[394] = "",
		[395] = "",
	},
	[392] = {
		[388] = "",
		[389] = "",
		[390] = "",
		[391] = "",
		[393] = "",
		[394] = "",
		[395] = "",
		[396] = "",
	},
	[393] = {
		[389] = "",
		[390] = "",
		[392] = "",
		[395] = "",
		[396] = "",
		[2895] = "Jump1",
	},
	[394] = {
		[391] = "",
		[392] = "",
		[395] = "",
		[397] = "",
		[398] = "",
	},
	[395] = {
		[391] = "",
		[392] = "",
		[393] = "",
		[394] = "",
		[396] = "",
		[397] = "",
		[398] = "",
		[399] = "",
	},
	[396] = {
		[392] = "",
		[393] = "",
		[395] = "",
		[398] = "",
		[399] = "",
		[2895] = "Jump1",
	},
	[397] = {
		[394] = "",
		[395] = "",
		[398] = "",
	},
	[398] = {
		[394] = "",
		[395] = "",
		[396] = "",
		[397] = "",
		[399] = "",
	},
	[399] = {
		[395] = "",
		[396] = "",
		[398] = "",
	},
	[400] = {
		[401] = "",
		[412] = "",
		[413] = "",
		[1484] = "",
		[1485] = "",
		[1488] = "",
	},
	[401] = {
		[400] = "",
		[402] = "",
		[412] = "",
		[413] = "",
		[414] = "",
		[1485] = "",
	},
	[402] = {
		[401] = "",
		[403] = "",
		[413] = "",
		[414] = "",
		[415] = "",
	},
	[403] = {
		[402] = "",
		[404] = "",
		[414] = "",
		[415] = "",
		[416] = "",
	},
	[404] = {
		[403] = "",
		[405] = "",
		[415] = "",
		[416] = "",
		[417] = "",
	},
	[405] = {
		[404] = "",
		[406] = "",
		[416] = "",
		[417] = "",
		[418] = "",
	},
	[406] = {
		[405] = "",
		[407] = "",
		[417] = "",
		[418] = "",
		[419] = "",
	},
	[407] = {
		[406] = "",
		[408] = "",
		[418] = "",
		[419] = "",
		[420] = "",
		[1587] = "",
	},
	[408] = {
		[407] = "",
		[409] = "",
		[419] = "",
		[420] = "",
		[421] = "",
		[1587] = "",
		[1588] = "",
	},
	[409] = {
		[408] = "",
		[410] = "",
		[420] = "",
		[421] = "",
		[422] = "",
		[1587] = "",
		[1588] = "",
		[1589] = "",
	},
	[410] = {
		[409] = "",
		[411] = "",
		[421] = "",
		[422] = "",
		[423] = "",
		[1556] = "",
		[1586] = "",
		[1588] = "",
		[1589] = "",
	},
	[411] = {
		[410] = "",
		[422] = "",
		[423] = "",
		[1556] = "",
		[1557] = "",
		[1589] = "",
		[3195] = "",
	},
	[412] = {
		[400] = "",
		[401] = "",
		[413] = "",
		[424] = "",
		[425] = "",
		[1485] = "",
		[1488] = "",
		[1491] = "",
	},
	[413] = {
		[400] = "",
		[401] = "",
		[402] = "",
		[412] = "",
		[414] = "",
		[424] = "",
		[425] = "",
		[426] = "",
	},
	[414] = {
		[401] = "",
		[402] = "",
		[403] = "",
		[413] = "",
		[415] = "",
		[425] = "",
		[426] = "",
		[427] = "",
	},
	[415] = {
		[402] = "",
		[403] = "",
		[404] = "",
		[414] = "",
		[416] = "",
		[426] = "",
		[427] = "",
		[428] = "",
	},
	[416] = {
		[403] = "",
		[404] = "",
		[405] = "",
		[415] = "",
		[417] = "",
		[427] = "",
		[428] = "",
		[429] = "",
	},
	[417] = {
		[404] = "",
		[405] = "",
		[406] = "",
		[416] = "",
		[418] = "",
		[428] = "",
		[429] = "",
		[430] = "",
	},
	[418] = {
		[405] = "",
		[406] = "",
		[407] = "",
		[417] = "",
		[419] = "",
		[429] = "",
		[430] = "",
		[431] = "",
	},
	[419] = {
		[406] = "",
		[407] = "",
		[408] = "",
		[418] = "",
		[420] = "",
		[430] = "",
		[431] = "",
		[432] = "",
	},
	[420] = {
		[407] = "",
		[408] = "",
		[409] = "",
		[419] = "",
		[421] = "",
		[431] = "",
		[432] = "",
		[433] = "",
	},
	[421] = {
		[408] = "",
		[409] = "",
		[410] = "",
		[420] = "",
		[422] = "",
		[432] = "",
		[433] = "",
		[434] = "",
	},
	[422] = {
		[409] = "",
		[410] = "",
		[411] = "",
		[421] = "",
		[423] = "",
		[433] = "",
		[434] = "",
		[435] = "",
	},
	[423] = {
		[410] = "",
		[411] = "",
		[422] = "",
		[434] = "",
		[435] = "",
		[1556] = "",
		[3195] = "",
		[3196] = "",
		[3202] = "",
	},
	[424] = {
		[412] = "",
		[413] = "",
		[425] = "",
		[436] = "",
		[437] = "",
		[1488] = "",
		[1491] = "",
		[1494] = "",
	},
	[425] = {
		[412] = "",
		[413] = "",
		[414] = "",
		[424] = "",
		[426] = "",
		[436] = "",
		[437] = "",
		[438] = "",
	},
	[426] = {
		[413] = "",
		[414] = "",
		[415] = "",
		[425] = "",
		[427] = "",
		[437] = "",
		[438] = "",
		[439] = "",
	},
	[427] = {
		[414] = "",
		[415] = "",
		[416] = "",
		[426] = "",
		[428] = "",
		[438] = "",
		[439] = "",
		[440] = "",
	},
	[428] = {
		[415] = "",
		[416] = "",
		[417] = "",
		[427] = "",
		[429] = "",
		[439] = "",
		[440] = "",
		[441] = "",
	},
	[429] = {
		[416] = "",
		[417] = "",
		[418] = "",
		[428] = "",
		[430] = "",
		[440] = "",
		[441] = "",
		[442] = "",
	},
	[430] = {
		[417] = "",
		[418] = "",
		[419] = "",
		[429] = "",
		[431] = "",
		[441] = "",
		[442] = "",
		[443] = "",
	},
	[431] = {
		[418] = "",
		[419] = "",
		[420] = "",
		[430] = "",
		[432] = "",
		[442] = "",
		[443] = "",
		[444] = "",
	},
	[432] = {
		[419] = "",
		[420] = "",
		[421] = "",
		[431] = "",
		[433] = "",
		[443] = "",
		[444] = "",
		[445] = "",
	},
	[433] = {
		[420] = "",
		[421] = "",
		[422] = "",
		[432] = "",
		[434] = "",
		[444] = "",
		[445] = "",
		[446] = "",
	},
	[434] = {
		[421] = "",
		[422] = "",
		[423] = "",
		[433] = "",
		[435] = "",
		[445] = "",
		[446] = "",
		[447] = "",
	},
	[435] = {
		[422] = "",
		[423] = "",
		[434] = "",
		[446] = "",
		[447] = "",
		[3202] = "",
	},
	[436] = {
		[424] = "",
		[425] = "",
		[437] = "",
		[448] = "",
		[449] = "",
		[1491] = "",
		[1494] = "",
		[1497] = "",
	},
	[437] = {
		[424] = "",
		[425] = "",
		[426] = "",
		[436] = "",
		[438] = "",
		[448] = "",
		[449] = "",
		[450] = "",
	},
	[438] = {
		[425] = "",
		[426] = "",
		[427] = "",
		[437] = "",
		[439] = "",
		[449] = "",
		[450] = "",
		[451] = "",
	},
	[439] = {
		[426] = "",
		[427] = "",
		[428] = "",
		[438] = "",
		[440] = "",
		[450] = "",
		[451] = "",
		[452] = "",
	},
	[440] = {
		[427] = "",
		[428] = "",
		[429] = "",
		[439] = "",
		[441] = "",
		[451] = "",
		[452] = "",
		[453] = "",
	},
	[441] = {
		[428] = "",
		[429] = "",
		[430] = "",
		[440] = "",
		[442] = "",
		[452] = "",
		[453] = "",
		[454] = "",
	},
	[442] = {
		[429] = "",
		[430] = "",
		[431] = "",
		[441] = "",
		[443] = "",
		[453] = "",
		[454] = "",
		[455] = "",
	},
	[443] = {
		[430] = "",
		[431] = "",
		[432] = "",
		[442] = "",
		[444] = "",
		[454] = "",
		[455] = "",
		[456] = "",
	},
	[444] = {
		[431] = "",
		[432] = "",
		[433] = "",
		[443] = "",
		[445] = "",
		[455] = "",
		[456] = "",
		[457] = "",
	},
	[445] = {
		[432] = "",
		[433] = "",
		[434] = "",
		[444] = "",
		[446] = "",
		[456] = "",
		[457] = "",
		[458] = "",
	},
	[446] = {
		[433] = "",
		[434] = "",
		[435] = "",
		[445] = "",
		[447] = "",
		[457] = "",
		[458] = "",
		[459] = "",
	},
	[447] = {
		[434] = "",
		[435] = "",
		[446] = "",
		[458] = "",
		[459] = "",
		[3201] = "",
	},
	[448] = {
		[436] = "",
		[437] = "",
		[449] = "",
		[460] = "",
		[461] = "",
		[1494] = "",
		[1497] = "",
		[1500] = "",
	},
	[449] = {
		[436] = "",
		[437] = "",
		[438] = "",
		[448] = "",
		[450] = "",
		[460] = "",
		[461] = "",
		[462] = "",
	},
	[450] = {
		[437] = "",
		[438] = "",
		[439] = "",
		[449] = "",
		[451] = "",
		[461] = "",
		[462] = "",
		[463] = "",
	},
	[451] = {
		[438] = "",
		[439] = "",
		[440] = "",
		[450] = "",
		[452] = "",
		[462] = "",
		[463] = "",
		[464] = "",
	},
	[452] = {
		[439] = "",
		[440] = "",
		[441] = "",
		[451] = "",
		[453] = "",
		[463] = "",
		[464] = "",
		[465] = "",
	},
	[453] = {
		[440] = "",
		[441] = "",
		[442] = "",
		[452] = "",
		[454] = "",
		[464] = "",
		[465] = "",
		[466] = "",
	},
	[454] = {
		[441] = "",
		[442] = "",
		[443] = "",
		[453] = "",
		[455] = "",
		[465] = "",
		[466] = "",
		[467] = "",
	},
	[455] = {
		[442] = "",
		[443] = "",
		[444] = "",
		[454] = "",
		[456] = "",
		[466] = "",
		[467] = "",
		[468] = "",
	},
	[456] = {
		[443] = "",
		[444] = "",
		[445] = "",
		[455] = "",
		[457] = "",
		[467] = "",
		[468] = "",
		[469] = "",
	},
	[457] = {
		[444] = "",
		[445] = "",
		[446] = "",
		[456] = "",
		[458] = "",
		[468] = "",
		[469] = "",
		[470] = "",
	},
	[458] = {
		[445] = "",
		[446] = "",
		[447] = "",
		[457] = "",
		[459] = "",
		[469] = "",
		[470] = "",
		[471] = "",
	},
	[459] = {
		[446] = "",
		[447] = "",
		[458] = "",
		[470] = "",
		[471] = "",
		[3201] = "",
		[3203] = "",
	},
	[460] = {
		[448] = "",
		[449] = "",
		[461] = "",
		[472] = "",
		[473] = "",
		[1497] = "",
		[1500] = "",
		[1503] = "",
	},
	[461] = {
		[448] = "",
		[449] = "",
		[450] = "",
		[460] = "",
		[462] = "",
		[472] = "",
		[473] = "",
		[474] = "",
	},
	[462] = {
		[449] = "",
		[450] = "",
		[451] = "",
		[461] = "",
		[463] = "",
		[473] = "",
		[474] = "",
		[475] = "",
	},
	[463] = {
		[450] = "",
		[451] = "",
		[452] = "",
		[462] = "",
		[464] = "",
		[474] = "",
		[475] = "",
		[476] = "",
	},
	[464] = {
		[451] = "",
		[452] = "",
		[453] = "",
		[463] = "",
		[465] = "",
		[475] = "",
		[476] = "",
		[477] = "",
	},
	[465] = {
		[452] = "",
		[453] = "",
		[454] = "",
		[464] = "",
		[466] = "",
		[476] = "",
		[477] = "",
		[478] = "",
	},
	[466] = {
		[453] = "",
		[454] = "",
		[455] = "",
		[465] = "",
		[467] = "",
		[477] = "",
		[478] = "",
		[479] = "",
	},
	[467] = {
		[454] = "",
		[455] = "",
		[456] = "",
		[466] = "",
		[468] = "",
		[478] = "",
		[479] = "",
		[480] = "",
	},
	[468] = {
		[455] = "",
		[456] = "",
		[457] = "",
		[467] = "",
		[469] = "",
		[479] = "",
		[480] = "",
		[481] = "",
	},
	[469] = {
		[456] = "",
		[457] = "",
		[458] = "",
		[468] = "",
		[470] = "",
		[480] = "",
		[481] = "",
		[482] = "",
	},
	[470] = {
		[457] = "",
		[458] = "",
		[459] = "",
		[469] = "",
		[471] = "",
		[481] = "",
		[482] = "",
		[483] = "",
	},
	[471] = {
		[458] = "",
		[459] = "",
		[470] = "",
		[482] = "",
		[483] = "",
		[3142] = "",
		[3203] = "",
	},
	[472] = {
		[460] = "",
		[461] = "",
		[473] = "",
		[484] = "",
		[485] = "",
		[1500] = "",
		[1503] = "",
		[1506] = "",
	},
	[473] = {
		[460] = "",
		[461] = "",
		[462] = "",
		[472] = "",
		[474] = "",
		[484] = "",
		[485] = "",
		[486] = "",
	},
	[474] = {
		[461] = "",
		[462] = "",
		[463] = "",
		[473] = "",
		[475] = "",
		[485] = "",
		[486] = "",
		[487] = "",
	},
	[475] = {
		[462] = "",
		[463] = "",
		[464] = "",
		[474] = "",
		[476] = "",
		[486] = "",
		[487] = "",
		[488] = "",
	},
	[476] = {
		[463] = "",
		[464] = "",
		[465] = "",
		[475] = "",
		[477] = "",
		[487] = "",
		[488] = "",
		[489] = "",
	},
	[477] = {
		[464] = "",
		[465] = "",
		[466] = "",
		[476] = "",
		[478] = "",
		[488] = "",
		[489] = "",
		[490] = "",
	},
	[478] = {
		[465] = "",
		[466] = "",
		[467] = "",
		[477] = "",
		[479] = "",
		[489] = "",
		[490] = "",
		[491] = "",
	},
	[479] = {
		[466] = "",
		[467] = "",
		[468] = "",
		[478] = "",
		[480] = "",
		[490] = "",
		[491] = "",
		[492] = "",
	},
	[480] = {
		[467] = "",
		[468] = "",
		[469] = "",
		[479] = "",
		[481] = "",
		[491] = "",
		[492] = "",
		[493] = "",
	},
	[481] = {
		[468] = "",
		[469] = "",
		[470] = "",
		[480] = "",
		[482] = "",
		[492] = "",
		[493] = "",
		[494] = "",
	},
	[482] = {
		[469] = "",
		[470] = "",
		[471] = "",
		[481] = "",
		[483] = "",
		[493] = "",
		[494] = "",
		[495] = "",
	},
	[483] = {
		[470] = "",
		[471] = "",
		[482] = "",
		[494] = "",
		[495] = "",
		[3142] = "",
	},
	[484] = {
		[472] = "",
		[473] = "",
		[485] = "",
		[496] = "",
		[497] = "",
		[1503] = "",
		[1506] = "",
		[1509] = "",
	},
	[485] = {
		[472] = "",
		[473] = "",
		[474] = "",
		[484] = "",
		[486] = "",
		[496] = "",
		[497] = "",
		[498] = "",
	},
	[486] = {
		[473] = "",
		[474] = "",
		[475] = "",
		[485] = "",
		[487] = "",
		[497] = "",
		[498] = "",
		[499] = "",
	},
	[487] = {
		[474] = "",
		[475] = "",
		[476] = "",
		[486] = "",
		[488] = "",
		[498] = "",
		[499] = "",
		[500] = "",
	},
	[488] = {
		[475] = "",
		[476] = "",
		[477] = "",
		[487] = "",
		[489] = "",
		[499] = "",
		[500] = "",
		[501] = "",
	},
	[489] = {
		[476] = "",
		[477] = "",
		[478] = "",
		[488] = "",
		[490] = "",
		[500] = "",
		[501] = "",
		[502] = "",
	},
	[490] = {
		[477] = "",
		[478] = "",
		[479] = "",
		[489] = "",
		[491] = "",
		[501] = "",
		[502] = "",
		[503] = "",
	},
	[491] = {
		[478] = "",
		[479] = "",
		[480] = "",
		[490] = "",
		[492] = "",
		[502] = "",
		[503] = "",
		[504] = "",
	},
	[492] = {
		[479] = "",
		[480] = "",
		[481] = "",
		[491] = "",
		[493] = "",
		[503] = "",
		[504] = "",
		[505] = "",
	},
	[493] = {
		[480] = "",
		[481] = "",
		[482] = "",
		[492] = "",
		[494] = "",
		[504] = "",
		[505] = "",
		[506] = "",
	},
	[494] = {
		[481] = "",
		[482] = "",
		[483] = "",
		[493] = "",
		[495] = "",
		[505] = "",
		[506] = "",
		[507] = "",
	},
	[495] = {
		[482] = "",
		[483] = "",
		[494] = "",
		[506] = "",
		[507] = "",
		[3142] = "",
	},
	[496] = {
		[484] = "",
		[485] = "",
		[497] = "",
		[509] = "",
		[1506] = "",
		[1509] = "",
		[1512] = "",
	},
	[497] = {
		[484] = "",
		[485] = "",
		[486] = "",
		[496] = "",
		[498] = "",
		[509] = "",
		[510] = "",
	},
	[498] = {
		[485] = "",
		[486] = "",
		[487] = "",
		[497] = "",
		[499] = "",
		[509] = "",
		[510] = "",
		[511] = "",
	},
	[499] = {
		[486] = "",
		[487] = "",
		[488] = "",
		[498] = "",
		[500] = "",
		[510] = "",
		[511] = "",
		[512] = "",
	},
	[500] = {
		[487] = "",
		[488] = "",
		[489] = "",
		[499] = "",
		[501] = "",
		[511] = "",
		[512] = "",
	},
	[501] = {
		[488] = "",
		[489] = "",
		[490] = "",
		[500] = "",
		[502] = "",
		[512] = "",
		[514] = "",
	},
	[502] = {
		[489] = "",
		[490] = "",
		[491] = "",
		[501] = "",
		[503] = "",
		[514] = "",
		[515] = "",
	},
	[503] = {
		[490] = "",
		[491] = "",
		[492] = "",
		[502] = "",
		[504] = "",
		[514] = "",
		[515] = "",
		[516] = "",
	},
	[504] = {
		[491] = "",
		[492] = "",
		[493] = "",
		[503] = "",
		[505] = "",
		[516] = "",
		[517] = "",
	},
	[505] = {
		[492] = "",
		[493] = "",
		[494] = "",
		[504] = "",
		[506] = "",
		[516] = "",
		[517] = "",
		[518] = "",
	},
	[506] = {
		[493] = "",
		[494] = "",
		[495] = "",
		[505] = "",
		[507] = "",
		[517] = "",
		[518] = "",
	},
	[507] = {
		[494] = "",
		[495] = "",
		[506] = "",
	},
	[509] = {
		[496] = "",
		[497] = "",
		[498] = "",
		[510] = "",
		[520] = "",
		[521] = "",
		[522] = "",
	},
	[510] = {
		[497] = "",
		[498] = "",
		[499] = "",
		[509] = "",
		[511] = "",
		[521] = "",
		[522] = "",
		[523] = "",
	},
	[511] = {
		[498] = "",
		[499] = "",
		[500] = "",
		[510] = "",
		[512] = "",
		[522] = "",
		[523] = "",
		[524] = "",
	},
	[512] = {
		[499] = "",
		[500] = "",
		[501] = "",
		[511] = "",
		[523] = "",
		[524] = "",
	},
	[514] = {
		[501] = "",
		[502] = "",
		[503] = "",
		[515] = "",
		[525] = "",
		[526] = "",
		[527] = "",
	},
	[515] = {
		[502] = "",
		[503] = "",
		[514] = "",
		[526] = "",
		[527] = "",
	},
	[516] = {
		[503] = "",
		[504] = "",
		[505] = "",
		[517] = "",
		[527] = "",
		[528] = "",
		[529] = "",
	},
	[517] = {
		[504] = "",
		[505] = "",
		[506] = "",
		[516] = "",
		[518] = "",
		[528] = "",
		[529] = "",
		[530] = "",
	},
	[518] = {
		[505] = "",
		[506] = "",
		[517] = "",
		[519] = "",
		[529] = "",
		[530] = "",
		[531] = "",
	},
	[519] = {
		[518] = "",
		[530] = "",
		[531] = "",
		[3275] = "",
	},
	[520] = {
		[509] = "",
		[521] = "",
		[532] = "",
		[533] = "",
		[1512] = "",
		[1514] = "",
		[1515] = "",
	},
	[521] = {
		[509] = "",
		[510] = "",
		[520] = "",
		[522] = "",
		[532] = "",
		[533] = "",
		[534] = "",
	},
	[522] = {
		[509] = "",
		[510] = "",
		[511] = "",
		[521] = "",
		[523] = "",
		[533] = "",
		[534] = "",
		[535] = "",
	},
	[523] = {
		[510] = "",
		[511] = "",
		[512] = "",
		[522] = "",
		[524] = "",
		[534] = "",
		[535] = "",
		[536] = "",
	},
	[524] = {
		[511] = "",
		[512] = "",
		[523] = "",
		[525] = "",
		[535] = "",
		[536] = "",
		[537] = "",
	},
	[525] = {
		[514] = "",
		[524] = "",
		[526] = "",
		[536] = "",
		[537] = "",
		[538] = "",
	},
	[526] = {
		[514] = "",
		[515] = "",
		[525] = "",
		[527] = "",
		[537] = "",
		[538] = "",
		[539] = "",
	},
	[527] = {
		[514] = "",
		[515] = "",
		[516] = "",
		[526] = "",
		[528] = "",
		[538] = "",
		[539] = "",
		[540] = "",
	},
	[528] = {
		[516] = "",
		[517] = "",
		[527] = "",
		[529] = "",
		[539] = "",
		[540] = "",
		[541] = "",
	},
	[529] = {
		[516] = "",
		[517] = "",
		[518] = "",
		[528] = "",
		[530] = "",
		[540] = "",
		[541] = "",
		[542] = "",
	},
	[530] = {
		[517] = "",
		[518] = "",
		[519] = "",
		[529] = "",
		[531] = "",
		[541] = "",
		[542] = "",
		[543] = "",
	},
	[531] = {
		[518] = "",
		[519] = "",
		[530] = "",
		[542] = "",
		[543] = "",
		[3275] = "",
		[3299] = "",
	},
	[532] = {
		[520] = "",
		[521] = "",
		[533] = "",
		[544] = "",
		[545] = "",
		[1515] = "",
	},
	[533] = {
		[520] = "",
		[521] = "",
		[522] = "",
		[532] = "",
		[534] = "",
		[544] = "",
		[545] = "",
		[546] = "",
	},
	[534] = {
		[521] = "",
		[522] = "",
		[523] = "",
		[533] = "",
		[535] = "",
		[545] = "",
		[546] = "",
		[547] = "",
	},
	[535] = {
		[522] = "",
		[523] = "",
		[524] = "",
		[534] = "",
		[536] = "",
		[546] = "",
		[547] = "",
		[548] = "",
	},
	[536] = {
		[523] = "",
		[524] = "",
		[525] = "",
		[535] = "",
		[537] = "",
		[547] = "",
		[548] = "",
		[549] = "",
	},
	[537] = {
		[524] = "",
		[525] = "",
		[526] = "",
		[536] = "",
		[538] = "",
		[548] = "",
		[549] = "",
		[550] = "",
	},
	[538] = {
		[525] = "",
		[526] = "",
		[527] = "",
		[537] = "",
		[539] = "",
		[549] = "",
		[550] = "",
		[551] = "",
	},
	[539] = {
		[526] = "",
		[527] = "",
		[528] = "",
		[538] = "",
		[540] = "",
		[550] = "",
		[551] = "",
		[552] = "",
	},
	[540] = {
		[527] = "",
		[528] = "",
		[529] = "",
		[539] = "",
		[541] = "",
		[551] = "",
		[552] = "",
		[553] = "",
	},
	[541] = {
		[528] = "",
		[529] = "",
		[530] = "",
		[540] = "",
		[542] = "",
		[552] = "",
		[553] = "",
		[554] = "",
	},
	[542] = {
		[529] = "",
		[530] = "",
		[531] = "",
		[541] = "",
		[543] = "",
		[553] = "",
		[554] = "",
	},
	[543] = {
		[530] = "",
		[531] = "",
		[542] = "",
		[554] = "",
		[3275] = "",
		[3299] = "",
	},
	[544] = {
		[532] = "",
		[533] = "",
		[545] = "",
		[556] = "",
		[557] = "",
	},
	[545] = {
		[532] = "",
		[533] = "",
		[534] = "",
		[544] = "",
		[546] = "",
		[556] = "",
		[557] = "",
		[558] = "",
	},
	[546] = {
		[533] = "",
		[534] = "",
		[535] = "",
		[545] = "",
		[547] = "",
		[557] = "",
		[558] = "",
		[559] = "",
	},
	[547] = {
		[534] = "",
		[535] = "",
		[536] = "",
		[546] = "",
		[548] = "",
		[558] = "",
		[559] = "",
		[560] = "",
	},
	[548] = {
		[535] = "",
		[536] = "",
		[537] = "",
		[547] = "",
		[549] = "",
		[559] = "",
		[560] = "",
		[561] = "",
	},
	[549] = {
		[536] = "",
		[537] = "",
		[538] = "",
		[548] = "",
		[550] = "",
		[560] = "",
		[561] = "",
		[562] = "",
	},
	[550] = {
		[537] = "",
		[538] = "",
		[539] = "",
		[549] = "",
		[551] = "",
		[561] = "",
		[562] = "",
		[563] = "",
	},
	[551] = {
		[538] = "",
		[539] = "",
		[540] = "",
		[550] = "",
		[552] = "",
		[562] = "",
		[563] = "",
		[564] = "",
	},
	[552] = {
		[539] = "",
		[540] = "",
		[541] = "",
		[551] = "",
		[553] = "",
		[563] = "",
		[564] = "",
		[565] = "",
	},
	[553] = {
		[540] = "",
		[541] = "",
		[542] = "",
		[552] = "",
		[554] = "",
		[564] = "",
		[565] = "",
		[566] = "",
	},
	[554] = {
		[541] = "",
		[542] = "",
		[543] = "",
		[553] = "",
		[565] = "",
		[566] = "",
	},
	[556] = {
		[544] = "",
		[545] = "",
		[557] = "",
		[568] = "",
		[569] = "",
	},
	[557] = {
		[544] = "",
		[545] = "",
		[546] = "",
		[556] = "",
		[558] = "",
		[568] = "",
		[569] = "",
		[570] = "",
	},
	[558] = {
		[545] = "",
		[546] = "",
		[547] = "",
		[557] = "",
		[559] = "",
		[569] = "",
		[570] = "",
		[571] = "",
	},
	[559] = {
		[546] = "",
		[547] = "",
		[548] = "",
		[558] = "",
		[560] = "",
		[570] = "",
		[571] = "",
		[572] = "",
	},
	[560] = {
		[547] = "",
		[548] = "",
		[549] = "",
		[559] = "",
		[561] = "",
		[571] = "",
		[572] = "",
		[573] = "",
	},
	[561] = {
		[548] = "",
		[549] = "",
		[550] = "",
		[560] = "",
		[562] = "",
		[572] = "",
		[573] = "",
		[574] = "",
	},
	[562] = {
		[549] = "",
		[550] = "",
		[551] = "",
		[561] = "",
		[563] = "",
		[573] = "",
		[574] = "",
		[575] = "",
	},
	[563] = {
		[550] = "",
		[551] = "",
		[552] = "",
		[562] = "",
		[564] = "",
		[574] = "",
		[575] = "",
		[576] = "",
	},
	[564] = {
		[551] = "",
		[552] = "",
		[553] = "",
		[563] = "",
		[565] = "",
		[575] = "",
		[576] = "",
		[577] = "",
	},
	[565] = {
		[552] = "",
		[553] = "",
		[554] = "",
		[564] = "",
		[566] = "",
		[576] = "",
		[577] = "",
		[578] = "",
	},
	[566] = {
		[553] = "",
		[554] = "",
		[565] = "",
		[577] = "",
		[578] = "",
		[579] = "",
	},
	[568] = {
		[556] = "",
		[557] = "",
		[569] = "",
		[580] = "",
		[581] = "",
	},
	[569] = {
		[556] = "",
		[557] = "",
		[558] = "",
		[568] = "",
		[570] = "",
		[580] = "",
		[581] = "",
		[582] = "",
	},
	[570] = {
		[557] = "",
		[558] = "",
		[559] = "",
		[569] = "",
		[571] = "",
		[581] = "",
		[582] = "",
		[583] = "",
	},
	[571] = {
		[558] = "",
		[559] = "",
		[560] = "",
		[570] = "",
		[572] = "",
		[582] = "",
		[583] = "",
		[584] = "",
	},
	[572] = {
		[559] = "",
		[560] = "",
		[561] = "",
		[571] = "",
		[573] = "",
		[583] = "",
		[584] = "",
		[585] = "",
	},
	[573] = {
		[560] = "",
		[561] = "",
		[562] = "",
		[572] = "",
		[574] = "",
		[584] = "",
		[585] = "",
		[586] = "",
	},
	[574] = {
		[561] = "",
		[562] = "",
		[563] = "",
		[573] = "",
		[575] = "",
		[585] = "",
		[586] = "",
		[587] = "",
	},
	[575] = {
		[562] = "",
		[563] = "",
		[564] = "",
		[574] = "",
		[576] = "",
		[586] = "",
		[587] = "",
		[588] = "",
	},
	[576] = {
		[563] = "",
		[564] = "",
		[565] = "",
		[575] = "",
		[577] = "",
		[587] = "",
		[588] = "",
		[589] = "",
	},
	[577] = {
		[564] = "",
		[565] = "",
		[566] = "",
		[576] = "",
		[578] = "",
		[588] = "",
		[589] = "",
		[590] = "",
	},
	[578] = {
		[565] = "",
		[566] = "",
		[577] = "",
		[579] = "",
		[589] = "",
		[590] = "",
		[591] = "",
	},
	[579] = {
		[566] = "",
		[578] = "",
		[590] = "",
		[591] = "",
	},
	[580] = {
		[568] = "",
		[569] = "",
		[581] = "",
		[592] = "",
		[593] = "",
	},
	[581] = {
		[568] = "",
		[569] = "",
		[570] = "",
		[580] = "",
		[582] = "",
		[592] = "",
		[593] = "",
		[594] = "",
	},
	[582] = {
		[569] = "",
		[570] = "",
		[571] = "",
		[581] = "",
		[583] = "",
		[593] = "",
		[594] = "",
		[595] = "",
	},
	[583] = {
		[570] = "",
		[571] = "",
		[572] = "",
		[582] = "",
		[584] = "",
		[594] = "",
		[595] = "",
		[596] = "",
	},
	[584] = {
		[571] = "",
		[572] = "",
		[573] = "",
		[583] = "",
		[585] = "",
		[595] = "",
		[596] = "",
		[597] = "",
	},
	[585] = {
		[572] = "",
		[573] = "",
		[574] = "",
		[584] = "",
		[586] = "",
		[596] = "",
		[597] = "",
		[598] = "",
	},
	[586] = {
		[573] = "",
		[574] = "",
		[575] = "",
		[585] = "",
		[587] = "",
		[597] = "",
		[598] = "",
		[599] = "",
	},
	[587] = {
		[574] = "",
		[575] = "",
		[576] = "",
		[586] = "",
		[588] = "",
		[598] = "",
		[599] = "",
		[600] = "",
	},
	[588] = {
		[575] = "",
		[576] = "",
		[577] = "",
		[587] = "",
		[589] = "",
		[599] = "",
		[600] = "",
		[601] = "",
	},
	[589] = {
		[576] = "",
		[577] = "",
		[578] = "",
		[588] = "",
		[590] = "",
		[600] = "",
		[601] = "",
		[602] = "",
	},
	[590] = {
		[577] = "",
		[578] = "",
		[579] = "",
		[589] = "",
		[591] = "",
		[601] = "",
		[602] = "",
		[603] = "",
	},
	[591] = {
		[578] = "",
		[579] = "",
		[590] = "",
		[602] = "",
		[603] = "",
	},
	[592] = {
		[580] = "",
		[581] = "",
		[593] = "",
		[604] = "",
		[605] = "",
	},
	[593] = {
		[580] = "",
		[581] = "",
		[582] = "",
		[592] = "",
		[594] = "",
		[604] = "",
		[605] = "",
		[606] = "",
	},
	[594] = {
		[581] = "",
		[582] = "",
		[583] = "",
		[593] = "",
		[595] = "",
		[605] = "",
		[606] = "",
		[607] = "",
	},
	[595] = {
		[582] = "",
		[583] = "",
		[584] = "",
		[594] = "",
		[596] = "",
		[606] = "",
		[607] = "",
		[608] = "",
	},
	[596] = {
		[583] = "",
		[584] = "",
		[585] = "",
		[595] = "",
		[597] = "",
		[607] = "",
		[608] = "",
		[609] = "",
	},
	[597] = {
		[584] = "",
		[585] = "",
		[586] = "",
		[596] = "",
		[598] = "",
		[608] = "",
		[609] = "",
		[610] = "",
	},
	[598] = {
		[585] = "",
		[586] = "",
		[587] = "",
		[597] = "",
		[599] = "",
		[609] = "",
		[610] = "",
		[611] = "",
	},
	[599] = {
		[586] = "",
		[587] = "",
		[588] = "",
		[598] = "",
		[600] = "",
		[610] = "",
		[611] = "",
		[612] = "",
	},
	[600] = {
		[587] = "",
		[588] = "",
		[589] = "",
		[599] = "",
		[601] = "",
		[611] = "",
		[612] = "",
		[613] = "",
	},
	[601] = {
		[588] = "",
		[589] = "",
		[590] = "",
		[600] = "",
		[602] = "",
		[612] = "",
		[613] = "",
		[614] = "",
	},
	[602] = {
		[589] = "",
		[590] = "",
		[591] = "",
		[601] = "",
		[603] = "",
		[613] = "",
		[614] = "",
		[615] = "",
	},
	[603] = {
		[590] = "",
		[591] = "",
		[602] = "",
		[614] = "",
		[615] = "",
		[2522] = "",
		[2531] = "",
		[2540] = "",
		[2541] = "",
		[2551] = "",
	},
	[604] = {
		[592] = "",
		[593] = "",
		[605] = "",
		[616] = "",
		[617] = "",
	},
	[605] = {
		[592] = "",
		[593] = "",
		[594] = "",
		[604] = "",
		[606] = "",
		[616] = "",
		[617] = "",
		[618] = "",
	},
	[606] = {
		[593] = "",
		[594] = "",
		[595] = "",
		[605] = "",
		[607] = "",
		[617] = "",
		[618] = "",
		[619] = "",
	},
	[607] = {
		[594] = "",
		[595] = "",
		[596] = "",
		[606] = "",
		[608] = "",
		[618] = "",
		[619] = "",
		[620] = "",
	},
	[608] = {
		[595] = "",
		[596] = "",
		[597] = "",
		[607] = "",
		[609] = "",
		[619] = "",
		[620] = "",
		[621] = "",
	},
	[609] = {
		[596] = "",
		[597] = "",
		[598] = "",
		[608] = "",
		[610] = "",
		[620] = "",
		[621] = "",
		[622] = "",
	},
	[610] = {
		[597] = "",
		[598] = "",
		[599] = "",
		[609] = "",
		[611] = "",
		[621] = "",
		[622] = "",
		[623] = "",
	},
	[611] = {
		[598] = "",
		[599] = "",
		[600] = "",
		[610] = "",
		[612] = "",
		[622] = "",
		[623] = "",
		[624] = "",
	},
	[612] = {
		[599] = "",
		[600] = "",
		[601] = "",
		[611] = "",
		[613] = "",
		[623] = "",
		[624] = "",
		[625] = "",
	},
	[613] = {
		[600] = "",
		[601] = "",
		[602] = "",
		[612] = "",
		[614] = "",
		[624] = "",
		[625] = "",
		[626] = "",
	},
	[614] = {
		[601] = "",
		[602] = "",
		[603] = "",
		[613] = "",
		[615] = "",
		[625] = "",
		[626] = "",
		[627] = "",
	},
	[615] = {
		[602] = "",
		[603] = "",
		[614] = "",
		[626] = "",
		[627] = "",
		[2531] = "",
		[2540] = "",
		[2549] = "",
	},
	[616] = {
		[604] = "",
		[605] = "",
		[617] = "",
		[628] = "",
		[629] = "",
	},
	[617] = {
		[604] = "",
		[605] = "",
		[606] = "",
		[616] = "",
		[618] = "",
		[628] = "",
		[629] = "",
		[630] = "",
	},
	[618] = {
		[605] = "",
		[606] = "",
		[607] = "",
		[617] = "",
		[619] = "",
		[629] = "",
		[630] = "",
		[631] = "",
	},
	[619] = {
		[606] = "",
		[607] = "",
		[608] = "",
		[618] = "",
		[620] = "",
		[630] = "",
		[631] = "",
		[632] = "",
	},
	[620] = {
		[607] = "",
		[608] = "",
		[609] = "",
		[619] = "",
		[621] = "",
		[631] = "",
		[632] = "",
		[633] = "",
	},
	[621] = {
		[608] = "",
		[609] = "",
		[610] = "",
		[620] = "",
		[622] = "",
		[632] = "",
		[633] = "",
		[634] = "",
	},
	[622] = {
		[609] = "",
		[610] = "",
		[611] = "",
		[621] = "",
		[623] = "",
		[633] = "",
		[634] = "",
		[635] = "",
	},
	[623] = {
		[610] = "",
		[611] = "",
		[612] = "",
		[622] = "",
		[624] = "",
		[634] = "",
		[635] = "",
	},
	[624] = {
		[611] = "",
		[612] = "",
		[613] = "",
		[623] = "",
		[625] = "",
		[635] = "",
		[637] = "",
	},
	[625] = {
		[612] = "",
		[613] = "",
		[614] = "",
		[624] = "",
		[626] = "",
		[637] = "",
		[638] = "",
	},
	[626] = {
		[613] = "",
		[614] = "",
		[615] = "",
		[625] = "",
		[627] = "",
		[637] = "",
		[638] = "",
	},
	[627] = {
		[614] = "",
		[615] = "",
		[626] = "",
		[638] = "",
		[2531] = "",
		[2540] = "",
		[2548] = "",
		[2549] = "",
	},
	[628] = {
		[616] = "",
		[617] = "",
		[629] = "",
	},
	[629] = {
		[616] = "",
		[617] = "",
		[618] = "",
		[628] = "",
		[630] = "",
	},
	[630] = {
		[617] = "",
		[618] = "",
		[619] = "",
		[629] = "",
		[631] = "",
	},
	[631] = {
		[618] = "",
		[619] = "",
		[620] = "",
		[630] = "",
		[632] = "",
	},
	[632] = {
		[619] = "",
		[620] = "",
		[621] = "",
		[631] = "",
		[633] = "",
	},
	[633] = {
		[620] = "",
		[621] = "",
		[622] = "",
		[632] = "",
		[634] = "",
	},
	[634] = {
		[621] = "",
		[622] = "",
		[623] = "",
		[633] = "",
		[635] = "",
	},
	[635] = {
		[622] = "",
		[623] = "",
		[624] = "",
		[634] = "",
	},
	[637] = {
		[624] = "",
		[625] = "",
		[626] = "",
		[638] = "",
	},
	[638] = {
		[625] = "",
		[626] = "",
		[627] = "",
		[637] = "",
	},
	[640] = {
		[308] = "",
		[313] = "",
		[318] = "",
		[641] = "",
		[650] = "",
		[651] = "",
	},
	[641] = {
		[640] = "",
		[642] = "",
		[650] = "",
		[651] = "",
		[652] = "",
	},
	[642] = {
		[641] = "",
		[643] = "",
		[651] = "",
		[652] = "",
		[653] = "",
		[2381] = "",
		[2861] = "",
	},
	[643] = {
		[642] = "",
		[644] = "",
		[652] = "",
		[653] = "",
		[654] = "",
		[2381] = "",
		[2382] = "",
		[2860] = "",
	},
	[644] = {
		[643] = "",
		[645] = "",
		[653] = "",
		[654] = "",
		[655] = "",
		[2382] = "",
		[2383] = "",
		[2860] = "",
	},
	[645] = {
		[644] = "",
		[646] = "",
		[654] = "",
		[655] = "",
		[656] = "",
		[2383] = "",
		[2384] = "",
	},
	[646] = {
		[645] = "",
		[647] = "",
		[655] = "",
		[656] = "",
		[657] = "",
		[2384] = "",
		[2385] = "",
	},
	[647] = {
		[646] = "",
		[648] = "",
		[656] = "",
		[657] = "",
		[658] = "",
		[2385] = "",
		[2386] = "",
	},
	[648] = {
		[647] = "",
		[649] = "",
		[657] = "",
		[658] = "",
		[659] = "",
		[2386] = "",
	},
	[649] = {
		[648] = "",
		[658] = "",
		[659] = "",
	},
	[650] = {
		[313] = "",
		[318] = "",
		[323] = "",
		[640] = "",
		[641] = "",
		[651] = "",
		[660] = "",
		[661] = "",
	},
	[651] = {
		[640] = "",
		[641] = "",
		[642] = "",
		[650] = "",
		[652] = "",
		[660] = "",
		[661] = "",
		[662] = "",
	},
	[652] = {
		[641] = "",
		[642] = "",
		[643] = "",
		[651] = "",
		[653] = "",
		[661] = "",
		[662] = "",
		[663] = "",
	},
	[653] = {
		[642] = "",
		[643] = "",
		[644] = "",
		[652] = "",
		[654] = "",
		[662] = "",
		[663] = "",
		[664] = "",
		[2860] = "",
	},
	[654] = {
		[643] = "",
		[644] = "",
		[645] = "",
		[653] = "",
		[655] = "",
		[663] = "",
		[664] = "",
		[665] = "",
		[2860] = "",
	},
	[655] = {
		[644] = "",
		[645] = "",
		[646] = "",
		[654] = "",
		[656] = "",
		[664] = "",
		[665] = "",
		[666] = "",
	},
	[656] = {
		[645] = "",
		[646] = "",
		[647] = "",
		[655] = "",
		[657] = "",
		[665] = "",
		[666] = "",
		[667] = "",
	},
	[657] = {
		[646] = "",
		[647] = "",
		[648] = "",
		[656] = "",
		[658] = "",
		[666] = "",
		[667] = "",
		[668] = "",
	},
	[658] = {
		[647] = "",
		[648] = "",
		[649] = "",
		[657] = "",
		[659] = "",
		[667] = "",
		[668] = "",
		[669] = "",
	},
	[659] = {
		[648] = "",
		[649] = "",
		[658] = "",
		[668] = "",
		[669] = "",
	},
	[660] = {
		[318] = "",
		[323] = "",
		[328] = "",
		[650] = "",
		[651] = "",
		[661] = "",
		[670] = "",
		[671] = "",
	},
	[661] = {
		[650] = "",
		[651] = "",
		[652] = "",
		[660] = "",
		[662] = "",
		[670] = "",
		[671] = "",
		[672] = "",
	},
	[662] = {
		[651] = "",
		[652] = "",
		[653] = "",
		[661] = "",
		[663] = "",
		[671] = "",
		[672] = "",
		[673] = "",
	},
	[663] = {
		[652] = "",
		[653] = "",
		[654] = "",
		[662] = "",
		[664] = "",
		[672] = "",
		[673] = "",
		[674] = "",
	},
	[664] = {
		[653] = "",
		[654] = "",
		[655] = "",
		[663] = "",
		[665] = "",
		[673] = "",
		[674] = "",
		[675] = "",
	},
	[665] = {
		[654] = "",
		[655] = "",
		[656] = "",
		[664] = "",
		[666] = "",
		[674] = "",
		[675] = "",
		[676] = "",
	},
	[666] = {
		[655] = "",
		[656] = "",
		[657] = "",
		[665] = "",
		[667] = "",
		[675] = "",
		[676] = "",
		[677] = "",
	},
	[667] = {
		[656] = "",
		[657] = "",
		[658] = "",
		[666] = "",
		[668] = "",
		[676] = "",
		[677] = "",
		[678] = "",
	},
	[668] = {
		[657] = "",
		[658] = "",
		[659] = "",
		[667] = "",
		[669] = "",
		[677] = "",
		[678] = "",
		[679] = "",
	},
	[669] = {
		[658] = "",
		[659] = "",
		[668] = "",
		[678] = "",
		[679] = "",
	},
	[670] = {
		[323] = "",
		[328] = "",
		[333] = "",
		[660] = "",
		[661] = "",
		[671] = "",
		[680] = "",
		[681] = "",
	},
	[671] = {
		[660] = "",
		[661] = "",
		[662] = "",
		[670] = "",
		[672] = "",
		[680] = "",
		[681] = "",
		[682] = "",
	},
	[672] = {
		[661] = "",
		[662] = "",
		[663] = "",
		[671] = "",
		[673] = "",
		[681] = "",
		[682] = "",
		[683] = "",
	},
	[673] = {
		[662] = "",
		[663] = "",
		[664] = "",
		[672] = "",
		[674] = "",
		[682] = "",
		[683] = "",
		[684] = "",
	},
	[674] = {
		[663] = "",
		[664] = "",
		[665] = "",
		[673] = "",
		[675] = "",
		[683] = "",
		[684] = "",
		[685] = "",
	},
	[675] = {
		[664] = "",
		[665] = "",
		[666] = "",
		[674] = "",
		[676] = "",
		[684] = "",
		[685] = "",
		[686] = "",
	},
	[676] = {
		[665] = "",
		[666] = "",
		[667] = "",
		[675] = "",
		[677] = "",
		[685] = "",
		[686] = "",
		[687] = "",
	},
	[677] = {
		[666] = "",
		[667] = "",
		[668] = "",
		[676] = "",
		[678] = "",
		[686] = "",
		[687] = "",
		[688] = "",
	},
	[678] = {
		[667] = "",
		[668] = "",
		[669] = "",
		[677] = "",
		[679] = "",
		[687] = "",
		[688] = "",
		[689] = "",
	},
	[679] = {
		[668] = "",
		[669] = "",
		[678] = "",
		[688] = "",
		[689] = "",
	},
	[680] = {
		[328] = "",
		[333] = "",
		[338] = "",
		[670] = "",
		[671] = "",
		[681] = "",
		[690] = "",
		[691] = "",
	},
	[681] = {
		[670] = "",
		[671] = "",
		[672] = "",
		[680] = "",
		[682] = "",
		[690] = "",
		[691] = "",
		[692] = "",
	},
	[682] = {
		[671] = "",
		[672] = "",
		[673] = "",
		[681] = "",
		[683] = "",
		[691] = "",
		[692] = "",
		[693] = "",
	},
	[683] = {
		[672] = "",
		[673] = "",
		[674] = "",
		[682] = "",
		[684] = "",
		[692] = "",
		[693] = "",
		[694] = "",
	},
	[684] = {
		[673] = "",
		[674] = "",
		[675] = "",
		[683] = "",
		[685] = "",
		[693] = "",
		[694] = "",
		[695] = "",
	},
	[685] = {
		[674] = "",
		[675] = "",
		[676] = "",
		[684] = "",
		[686] = "",
		[694] = "",
		[695] = "",
		[696] = "",
	},
	[686] = {
		[675] = "",
		[676] = "",
		[677] = "",
		[685] = "",
		[687] = "",
		[695] = "",
		[696] = "",
		[697] = "",
	},
	[687] = {
		[676] = "",
		[677] = "",
		[678] = "",
		[686] = "",
		[688] = "",
		[696] = "",
		[697] = "",
		[698] = "",
	},
	[688] = {
		[677] = "",
		[678] = "",
		[679] = "",
		[687] = "",
		[689] = "",
		[697] = "",
		[698] = "",
		[699] = "",
	},
	[689] = {
		[678] = "",
		[679] = "",
		[688] = "",
		[698] = "",
		[699] = "",
	},
	[690] = {
		[333] = "",
		[338] = "",
		[343] = "",
		[680] = "",
		[681] = "",
		[691] = "",
		[700] = "",
		[701] = "",
	},
	[691] = {
		[680] = "",
		[681] = "",
		[682] = "",
		[690] = "",
		[692] = "",
		[700] = "",
		[701] = "",
		[702] = "",
	},
	[692] = {
		[681] = "",
		[682] = "",
		[683] = "",
		[691] = "",
		[693] = "",
		[701] = "",
		[702] = "",
		[703] = "",
	},
	[693] = {
		[682] = "",
		[683] = "",
		[684] = "",
		[692] = "",
		[694] = "",
		[702] = "",
		[703] = "",
		[704] = "",
	},
	[694] = {
		[683] = "",
		[684] = "",
		[685] = "",
		[693] = "",
		[695] = "",
		[703] = "",
		[704] = "",
		[705] = "",
	},
	[695] = {
		[684] = "",
		[685] = "",
		[686] = "",
		[694] = "",
		[696] = "",
		[704] = "",
		[705] = "",
		[706] = "",
	},
	[696] = {
		[685] = "",
		[686] = "",
		[687] = "",
		[695] = "",
		[697] = "",
		[705] = "",
		[706] = "",
		[707] = "",
	},
	[697] = {
		[686] = "",
		[687] = "",
		[688] = "",
		[696] = "",
		[698] = "",
		[706] = "",
		[707] = "",
		[708] = "",
	},
	[698] = {
		[687] = "",
		[688] = "",
		[689] = "",
		[697] = "",
		[699] = "",
		[707] = "",
		[708] = "",
		[709] = "",
	},
	[699] = {
		[688] = "",
		[689] = "",
		[698] = "",
		[708] = "",
		[709] = "",
	},
	[700] = {
		[338] = "",
		[343] = "",
		[348] = "",
		[690] = "",
		[691] = "",
		[701] = "",
		[710] = "",
		[711] = "",
	},
	[701] = {
		[690] = "",
		[691] = "",
		[692] = "",
		[700] = "",
		[702] = "",
		[710] = "",
		[711] = "",
		[712] = "",
	},
	[702] = {
		[691] = "",
		[692] = "",
		[693] = "",
		[701] = "",
		[703] = "",
		[711] = "",
		[712] = "",
		[713] = "",
	},
	[703] = {
		[692] = "",
		[693] = "",
		[694] = "",
		[702] = "",
		[704] = "",
		[712] = "",
		[713] = "",
		[714] = "",
	},
	[704] = {
		[693] = "",
		[694] = "",
		[695] = "",
		[703] = "",
		[705] = "",
		[713] = "",
		[714] = "",
		[715] = "",
	},
	[705] = {
		[694] = "",
		[695] = "",
		[696] = "",
		[704] = "",
		[706] = "",
		[714] = "",
		[715] = "",
		[716] = "",
	},
	[706] = {
		[695] = "",
		[696] = "",
		[697] = "",
		[705] = "",
		[707] = "",
		[715] = "",
		[716] = "",
		[717] = "",
	},
	[707] = {
		[696] = "",
		[697] = "",
		[698] = "",
		[706] = "",
		[708] = "",
		[716] = "",
		[717] = "",
		[718] = "",
	},
	[708] = {
		[697] = "",
		[698] = "",
		[699] = "",
		[707] = "",
		[709] = "",
		[717] = "",
		[718] = "",
		[719] = "",
	},
	[709] = {
		[698] = "",
		[699] = "",
		[708] = "",
		[718] = "",
		[719] = "",
	},
	[710] = {
		[700] = "",
		[701] = "",
		[711] = "",
		[720] = "",
		[721] = "",
	},
	[711] = {
		[700] = "",
		[701] = "",
		[702] = "",
		[710] = "",
		[712] = "",
		[720] = "",
		[721] = "",
		[722] = "",
	},
	[712] = {
		[701] = "",
		[702] = "",
		[703] = "",
		[711] = "",
		[713] = "",
		[721] = "",
		[722] = "",
		[723] = "",
	},
	[713] = {
		[702] = "",
		[703] = "",
		[704] = "",
		[712] = "",
		[714] = "",
		[722] = "",
		[723] = "",
		[724] = "",
	},
	[714] = {
		[703] = "",
		[704] = "",
		[705] = "",
		[713] = "",
		[715] = "",
		[723] = "",
		[724] = "",
		[725] = "",
	},
	[715] = {
		[704] = "",
		[705] = "",
		[706] = "",
		[714] = "",
		[716] = "",
		[724] = "",
		[725] = "",
		[726] = "",
	},
	[716] = {
		[705] = "",
		[706] = "",
		[707] = "",
		[715] = "",
		[717] = "",
		[725] = "",
		[726] = "",
		[727] = "",
	},
	[717] = {
		[706] = "",
		[707] = "",
		[708] = "",
		[716] = "",
		[718] = "",
		[726] = "",
		[727] = "",
		[728] = "",
	},
	[718] = {
		[707] = "",
		[708] = "",
		[709] = "",
		[717] = "",
		[719] = "",
		[727] = "",
		[728] = "",
		[729] = "",
	},
	[719] = {
		[708] = "",
		[709] = "",
		[718] = "",
		[728] = "",
		[729] = "",
	},
	[720] = {
		[710] = "",
		[711] = "",
		[721] = "",
		[730] = "",
		[731] = "",
	},
	[721] = {
		[710] = "",
		[711] = "",
		[712] = "",
		[720] = "",
		[722] = "",
		[730] = "",
		[731] = "",
		[732] = "",
	},
	[722] = {
		[711] = "",
		[712] = "",
		[713] = "",
		[721] = "",
		[723] = "",
		[731] = "",
		[732] = "",
		[733] = "",
	},
	[723] = {
		[712] = "",
		[713] = "",
		[714] = "",
		[722] = "",
		[724] = "",
		[732] = "",
		[733] = "",
		[734] = "",
	},
	[724] = {
		[713] = "",
		[714] = "",
		[715] = "",
		[723] = "",
		[725] = "",
		[733] = "",
		[734] = "",
		[735] = "",
	},
	[725] = {
		[714] = "",
		[715] = "",
		[716] = "",
		[724] = "",
		[726] = "",
		[734] = "",
		[735] = "",
		[736] = "",
	},
	[726] = {
		[715] = "",
		[716] = "",
		[717] = "",
		[725] = "",
		[727] = "",
		[735] = "",
		[736] = "",
		[737] = "",
	},
	[727] = {
		[716] = "",
		[717] = "",
		[718] = "",
		[726] = "",
		[728] = "",
		[736] = "",
		[737] = "",
		[738] = "",
	},
	[728] = {
		[717] = "",
		[718] = "",
		[719] = "",
		[727] = "",
		[729] = "",
		[737] = "",
		[738] = "",
	},
	[729] = {
		[718] = "",
		[719] = "",
		[728] = "",
		[738] = "",
	},
	[730] = {
		[720] = "",
		[721] = "",
		[731] = "",
		[740] = "",
		[741] = "",
		[2879] = "",
	},
	[731] = {
		[720] = "",
		[721] = "",
		[722] = "",
		[730] = "",
		[732] = "",
		[740] = "",
		[741] = "",
		[742] = "",
	},
	[732] = {
		[721] = "",
		[722] = "",
		[723] = "",
		[731] = "",
		[733] = "",
		[741] = "",
		[742] = "",
		[743] = "",
	},
	[733] = {
		[722] = "",
		[723] = "",
		[724] = "",
		[732] = "",
		[734] = "",
		[742] = "",
		[743] = "",
		[744] = "",
	},
	[734] = {
		[723] = "",
		[724] = "",
		[725] = "",
		[733] = "",
		[735] = "",
		[743] = "",
		[744] = "",
		[745] = "",
	},
	[735] = {
		[724] = "",
		[725] = "",
		[726] = "",
		[734] = "",
		[736] = "",
		[744] = "",
		[745] = "",
		[746] = "",
	},
	[736] = {
		[725] = "",
		[726] = "",
		[727] = "",
		[735] = "",
		[737] = "",
		[745] = "",
		[746] = "",
		[747] = "",
	},
	[737] = {
		[726] = "",
		[727] = "",
		[728] = "",
		[736] = "",
		[738] = "",
		[746] = "",
		[747] = "",
		[748] = "",
	},
	[738] = {
		[727] = "",
		[728] = "",
		[729] = "",
		[737] = "",
		[747] = "",
		[748] = "",
	},
	[740] = {
		[352] = "",
		[357] = "",
		[363] = "",
		[730] = "",
		[731] = "",
		[741] = "",
		[750] = "",
		[751] = "",
		[2879] = "",
	},
	[741] = {
		[730] = "",
		[731] = "",
		[732] = "",
		[740] = "",
		[742] = "",
		[750] = "",
		[751] = "",
	},
	[742] = {
		[731] = "",
		[732] = "",
		[733] = "",
		[741] = "",
		[743] = "",
		[752] = "",
		[753] = "",
	},
	[743] = {
		[732] = "",
		[733] = "",
		[734] = "",
		[742] = "",
		[744] = "",
		[752] = "",
		[753] = "",
		[754] = "",
	},
	[744] = {
		[733] = "",
		[734] = "",
		[735] = "",
		[743] = "",
		[745] = "",
		[753] = "",
		[754] = "",
		[755] = "",
	},
	[745] = {
		[734] = "",
		[735] = "",
		[736] = "",
		[744] = "",
		[746] = "",
		[754] = "",
		[755] = "",
		[756] = "",
	},
	[746] = {
		[735] = "",
		[736] = "",
		[737] = "",
		[745] = "",
		[747] = "",
		[755] = "",
		[756] = "",
		[757] = "",
	},
	[747] = {
		[736] = "",
		[737] = "",
		[738] = "",
		[746] = "",
		[748] = "",
		[756] = "",
		[757] = "",
		[758] = "",
	},
	[748] = {
		[737] = "",
		[738] = "",
		[747] = "",
		[757] = "",
		[758] = "",
	},
	[750] = {
		[363] = "",
		[740] = "",
		[741] = "",
		[751] = "",
		[2879] = "",
	},
	[751] = {
		[740] = "",
		[741] = "",
		[750] = "",
		[752] = "",
		[760] = "",
		[2862] = "",
	},
	[752] = {
		[742] = "",
		[743] = "",
		[751] = "",
		[753] = "",
		[760] = "",
		[761] = "",
		[2862] = "",
	},
	[753] = {
		[742] = "",
		[743] = "",
		[744] = "",
		[752] = "",
		[754] = "",
		[761] = "",
		[2863] = "",
	},
	[754] = {
		[743] = "",
		[744] = "",
		[745] = "",
		[753] = "",
		[755] = "",
		[2863] = "",
	},
	[755] = {
		[744] = "",
		[745] = "",
		[746] = "",
		[754] = "",
		[756] = "",
	},
	[756] = {
		[745] = "",
		[746] = "",
		[747] = "",
		[755] = "",
		[757] = "",
	},
	[757] = {
		[746] = "",
		[747] = "",
		[748] = "",
		[756] = "",
		[758] = "",
	},
	[758] = {
		[747] = "",
		[748] = "",
		[757] = "",
	},
	[760] = {
		[751] = "",
		[752] = "",
		[761] = "",
		[762] = "",
		[763] = "",
		[2862] = "",
	},
	[761] = {
		[752] = "",
		[753] = "",
		[760] = "",
		[762] = "",
		[763] = "",
		[2862] = "",
		[2863] = "",
		[2864] = "",
	},
	[762] = {
		[760] = "",
		[761] = "",
		[763] = "",
		[764] = "",
		[765] = "",
	},
	[763] = {
		[760] = "",
		[761] = "",
		[762] = "",
		[764] = "",
		[765] = "",
		[2864] = "",
	},
	[764] = {
		[762] = "",
		[763] = "",
		[765] = "",
		[766] = "",
		[767] = "",
	},
	[765] = {
		[762] = "",
		[763] = "",
		[764] = "",
		[766] = "",
		[767] = "",
	},
	[766] = {
		[764] = "",
		[765] = "",
		[767] = "",
		[768] = "",
		[769] = "",
	},
	[767] = {
		[764] = "",
		[765] = "",
		[766] = "",
		[768] = "",
		[769] = "",
	},
	[768] = {
		[766] = "",
		[767] = "",
		[769] = "",
		[770] = "",
		[771] = "",
	},
	[769] = {
		[766] = "",
		[767] = "",
		[768] = "",
		[770] = "",
		[771] = "",
	},
	[770] = {
		[768] = "",
		[769] = "",
		[771] = "",
		[772] = "",
		[773] = "",
	},
	[771] = {
		[768] = "",
		[769] = "",
		[770] = "",
		[772] = "",
		[773] = "",
	},
	[772] = {
		[770] = "",
		[771] = "",
		[773] = "",
		[774] = "",
		[775] = "",
	},
	[773] = {
		[770] = "",
		[771] = "",
		[772] = "",
		[774] = "",
		[775] = "",
	},
	[774] = {
		[772] = "",
		[773] = "",
		[775] = "",
	},
	[775] = {
		[772] = "",
		[773] = "",
		[774] = "",
	},
	[776] = {
		[761] = "",
		[763] = "",
		[765] = "",
		[777] = "",
		[778] = "",
		[779] = "",
		[2863] = "",
	},
	[777] = {
		[776] = "",
		[778] = "",
		[779] = "",
		[2863] = "",
		[2874] = "",
		[2878] = "",
	},
	[778] = {
		[765] = "",
		[767] = "",
		[776] = "",
		[777] = "",
		[779] = "",
		[780] = "",
		[781] = "",
	},
	[779] = {
		[776] = "",
		[777] = "",
		[778] = "",
		[780] = "",
		[781] = "",
		[2878] = "",
	},
	[780] = {
		[767] = "",
		[769] = "",
		[778] = "",
		[779] = "",
		[781] = "",
		[782] = "",
		[783] = "",
	},
	[781] = {
		[778] = "",
		[779] = "",
		[780] = "",
		[782] = "",
		[783] = "",
	},
	[782] = {
		[769] = "",
		[771] = "",
		[780] = "",
		[781] = "",
		[783] = "",
	},
	[783] = {
		[780] = "",
		[781] = "",
		[782] = "",
	},
	[786] = {
		[777] = "",
		[779] = "",
		[781] = "",
		[787] = "",
		[788] = "",
		[789] = "",
	},
	[787] = {
		[786] = "",
		[788] = "",
		[789] = "",
	},
	[788] = {
		[779] = "",
		[781] = "",
		[783] = "",
		[786] = "",
		[787] = "",
		[789] = "",
		[790] = "",
		[791] = "",
	},
	[789] = {
		[786] = "",
		[787] = "",
		[788] = "",
		[790] = "",
		[791] = "",
	},
	[790] = {
		[781] = "",
		[783] = "",
		[788] = "",
		[789] = "",
		[791] = "",
		[792] = "",
		[793] = "",
	},
	[791] = {
		[788] = "",
		[789] = "",
		[790] = "",
		[792] = "",
		[793] = "",
	},
	[792] = {
		[783] = "",
		[790] = "",
		[791] = "",
		[793] = "",
	},
	[793] = {
		[790] = "",
		[791] = "",
		[792] = "",
	},
	[794] = {
		[786] = "",
		[787] = "",
		[788] = "",
		[789] = "",
		[791] = "",
		[795] = "",
		[797] = "",
		[798] = "",
	},
	[795] = {
		[787] = "",
		[789] = "",
		[794] = "",
		[796] = "",
		[797] = "",
		[798] = "",
		[799] = "",
	},
	[796] = {
		[795] = "",
		[798] = "",
		[799] = "",
	},
	[797] = {
		[787] = "",
		[788] = "",
		[789] = "",
		[790] = "",
		[791] = "",
		[793] = "",
		[794] = "",
		[795] = "",
		[798] = "",
		[800] = "",
	},
	[798] = {
		[794] = "",
		[795] = "",
		[796] = "",
		[797] = "",
		[799] = "",
		[800] = "",
		[802] = "",
	},
	[799] = {
		[795] = "",
		[796] = "",
		[798] = "",
		[802] = "",
	},
	[800] = {
		[789] = "",
		[790] = "",
		[791] = "",
		[792] = "",
		[793] = "",
		[797] = "",
		[798] = "",
		[803] = "",
		[804] = "",
	},
	[802] = {
		[798] = "",
		[799] = "",
		[805] = "",
	},
	[803] = {
		[791] = "",
		[792] = "",
		[793] = "",
		[800] = "",
		[804] = "",
	},
	[804] = {
		[793] = "",
		[800] = "",
		[803] = "",
		[805] = "",
	},
	[805] = {
		[802] = "",
		[804] = "",
	},
	[806] = {
		[807] = "",
		[813] = "",
		[814] = "",
		[2176] = "Jump1",
		[3620] = "Jump",
		[3621] = "Jump",
	},
	[807] = {
		[806] = "",
		[808] = "",
		[813] = "",
		[814] = "",
		[815] = "",
		[2176] = "Jump1",
		[2177] = "Jump1",
	},
	[808] = {
		[807] = "",
		[809] = "",
		[814] = "",
		[815] = "",
		[816] = "",
		[2177] = "Jump1",
		[2178] = "Jump1",
	},
	[809] = {
		[808] = "",
		[810] = "",
		[815] = "",
		[816] = "",
		[817] = "",
		[2178] = "Jump1",
	},
	[810] = {
		[809] = "",
		[811] = "",
		[816] = "",
		[817] = "",
		[818] = "",
	},
	[811] = {
		[810] = "",
		[812] = "",
		[817] = "",
		[818] = "",
		[819] = "",
	},
	[812] = {
		[811] = "",
		[818] = "",
		[819] = "",
	},
	[813] = {
		[806] = "",
		[807] = "",
		[814] = "",
		[820] = "",
		[821] = "",
		[3620] = "Jump",
		[3621] = "Jump",
	},
	[814] = {
		[806] = "",
		[807] = "",
		[808] = "",
		[813] = "",
		[815] = "",
		[820] = "",
		[821] = "",
		[822] = "",
	},
	[815] = {
		[807] = "",
		[808] = "",
		[809] = "",
		[814] = "",
		[816] = "",
		[821] = "",
		[822] = "",
		[823] = "",
	},
	[816] = {
		[808] = "",
		[809] = "",
		[810] = "",
		[815] = "",
		[817] = "",
		[822] = "",
		[823] = "",
		[824] = "",
	},
	[817] = {
		[809] = "",
		[810] = "",
		[811] = "",
		[816] = "",
		[818] = "",
		[823] = "",
		[824] = "",
		[825] = "",
	},
	[818] = {
		[810] = "",
		[811] = "",
		[812] = "",
		[817] = "",
		[819] = "",
		[824] = "",
		[825] = "",
		[826] = "",
	},
	[819] = {
		[811] = "",
		[812] = "",
		[818] = "",
		[825] = "",
		[826] = "",
	},
	[820] = {
		[813] = "",
		[814] = "",
		[821] = "",
		[827] = "",
		[828] = "",
		[3621] = "Jump",
	},
	[821] = {
		[813] = "",
		[814] = "",
		[815] = "",
		[820] = "",
		[822] = "",
		[827] = "",
		[828] = "",
		[829] = "",
	},
	[822] = {
		[814] = "",
		[815] = "",
		[816] = "",
		[821] = "",
		[823] = "",
		[828] = "",
		[829] = "",
		[830] = "",
	},
	[823] = {
		[815] = "",
		[816] = "",
		[817] = "",
		[822] = "",
		[824] = "",
		[829] = "",
		[830] = "",
		[831] = "",
	},
	[824] = {
		[816] = "",
		[817] = "",
		[818] = "",
		[823] = "",
		[825] = "",
		[830] = "",
		[831] = "",
		[832] = "",
	},
	[825] = {
		[817] = "",
		[818] = "",
		[819] = "",
		[824] = "",
		[826] = "",
		[831] = "",
		[832] = "",
		[833] = "",
	},
	[826] = {
		[818] = "",
		[819] = "",
		[825] = "",
		[832] = "",
		[833] = "",
	},
	[827] = {
		[820] = "",
		[821] = "",
		[828] = "",
		[834] = "",
		[835] = "",
		[2840] = "",
		[2843] = "",
	},
	[828] = {
		[820] = "",
		[821] = "",
		[822] = "",
		[827] = "",
		[829] = "",
		[834] = "",
		[835] = "",
		[836] = "",
	},
	[829] = {
		[821] = "",
		[822] = "",
		[823] = "",
		[828] = "",
		[830] = "",
		[835] = "",
		[836] = "",
		[837] = "",
	},
	[830] = {
		[822] = "",
		[823] = "",
		[824] = "",
		[829] = "",
		[831] = "",
		[836] = "",
		[837] = "",
		[838] = "",
	},
	[831] = {
		[823] = "",
		[824] = "",
		[825] = "",
		[830] = "",
		[832] = "",
		[837] = "",
		[838] = "",
		[839] = "",
	},
	[832] = {
		[824] = "",
		[825] = "",
		[826] = "",
		[831] = "",
		[833] = "",
		[838] = "",
		[839] = "",
		[840] = "",
	},
	[833] = {
		[825] = "",
		[826] = "",
		[832] = "",
		[839] = "",
		[840] = "",
	},
	[834] = {
		[827] = "",
		[828] = "",
		[835] = "",
		[841] = "",
		[842] = "",
		[2840] = "",
		[2843] = "",
	},
	[835] = {
		[827] = "",
		[828] = "",
		[829] = "",
		[834] = "",
		[836] = "",
		[841] = "",
		[842] = "",
		[843] = "",
	},
	[836] = {
		[828] = "",
		[829] = "",
		[830] = "",
		[835] = "",
		[837] = "",
		[842] = "",
		[843] = "",
		[844] = "",
	},
	[837] = {
		[829] = "",
		[830] = "",
		[831] = "",
		[836] = "",
		[838] = "",
		[843] = "",
		[844] = "",
		[845] = "",
	},
	[838] = {
		[830] = "",
		[831] = "",
		[832] = "",
		[837] = "",
		[839] = "",
		[844] = "",
		[845] = "",
		[846] = "",
	},
	[839] = {
		[831] = "",
		[832] = "",
		[833] = "",
		[838] = "",
		[840] = "",
		[845] = "",
		[846] = "",
		[847] = "",
	},
	[840] = {
		[832] = "",
		[833] = "",
		[839] = "",
		[846] = "",
		[847] = "",
	},
	[841] = {
		[834] = "",
		[835] = "",
		[842] = "",
		[848] = "",
		[849] = "",
		[2840] = "",
		[2843] = "",
		[3619] = "",
	},
	[842] = {
		[834] = "",
		[835] = "",
		[836] = "",
		[841] = "",
		[843] = "",
		[848] = "",
		[849] = "",
		[850] = "",
	},
	[843] = {
		[835] = "",
		[836] = "",
		[837] = "",
		[842] = "",
		[844] = "",
		[849] = "",
		[850] = "",
		[851] = "",
	},
	[844] = {
		[836] = "",
		[837] = "",
		[838] = "",
		[843] = "",
		[845] = "",
		[850] = "",
		[851] = "",
		[852] = "",
	},
	[845] = {
		[837] = "",
		[838] = "",
		[839] = "",
		[844] = "",
		[846] = "",
		[851] = "",
		[852] = "",
		[853] = "",
	},
	[846] = {
		[838] = "",
		[839] = "",
		[840] = "",
		[845] = "",
		[847] = "",
		[852] = "",
		[853] = "",
		[854] = "",
	},
	[847] = {
		[839] = "",
		[840] = "",
		[846] = "",
		[853] = "",
		[854] = "",
	},
	[848] = {
		[841] = "",
		[842] = "",
		[849] = "",
		[855] = "",
		[856] = "",
		[2840] = "",
		[2843] = "",
		[3619] = "",
	},
	[849] = {
		[841] = "",
		[842] = "",
		[843] = "",
		[848] = "",
		[850] = "",
		[855] = "",
		[856] = "",
		[857] = "",
	},
	[850] = {
		[842] = "",
		[843] = "",
		[844] = "",
		[849] = "",
		[851] = "",
		[856] = "",
		[857] = "",
		[858] = "",
	},
	[851] = {
		[843] = "",
		[844] = "",
		[845] = "",
		[850] = "",
		[852] = "",
		[857] = "",
		[858] = "",
		[859] = "",
	},
	[852] = {
		[844] = "",
		[845] = "",
		[846] = "",
		[851] = "",
		[853] = "",
		[858] = "",
		[859] = "",
		[860] = "",
	},
	[853] = {
		[845] = "",
		[846] = "",
		[847] = "",
		[852] = "",
		[854] = "",
		[859] = "",
		[860] = "",
		[861] = "",
	},
	[854] = {
		[846] = "",
		[847] = "",
		[853] = "",
		[860] = "",
		[861] = "",
	},
	[855] = {
		[848] = "",
		[849] = "",
		[856] = "",
		[862] = "",
		[863] = "",
		[3619] = "",
	},
	[856] = {
		[848] = "",
		[849] = "",
		[850] = "",
		[855] = "",
		[857] = "",
		[862] = "",
		[863] = "",
		[864] = "",
	},
	[857] = {
		[849] = "",
		[850] = "",
		[851] = "",
		[856] = "",
		[858] = "",
		[863] = "",
		[864] = "",
		[865] = "",
	},
	[858] = {
		[850] = "",
		[851] = "",
		[852] = "",
		[857] = "",
		[859] = "",
		[864] = "",
		[865] = "",
		[866] = "",
	},
	[859] = {
		[851] = "",
		[852] = "",
		[853] = "",
		[858] = "",
		[860] = "",
		[865] = "",
		[866] = "",
		[867] = "",
	},
	[860] = {
		[852] = "",
		[853] = "",
		[854] = "",
		[859] = "",
		[861] = "",
		[866] = "",
		[867] = "",
		[868] = "",
	},
	[861] = {
		[853] = "",
		[854] = "",
		[860] = "",
		[867] = "",
		[868] = "",
	},
	[862] = {
		[855] = "",
		[856] = "",
		[863] = "",
		[3619] = "",
	},
	[863] = {
		[855] = "",
		[856] = "",
		[857] = "",
		[862] = "",
		[864] = "",
	},
	[864] = {
		[856] = "",
		[857] = "",
		[858] = "",
		[863] = "",
		[865] = "",
	},
	[865] = {
		[857] = "",
		[858] = "",
		[859] = "",
		[864] = "",
		[866] = "",
		[3601] = "",
	},
	[866] = {
		[858] = "",
		[859] = "",
		[860] = "",
		[865] = "",
		[867] = "",
		[3601] = "",
		[3602] = "",
	},
	[867] = {
		[859] = "",
		[860] = "",
		[861] = "",
		[866] = "",
		[868] = "",
		[3601] = "",
		[3602] = "",
	},
	[868] = {
		[860] = "",
		[861] = "",
		[867] = "",
		[3601] = "",
		[3602] = "",
	},
	[869] = {
		[870] = "",
		[873] = "",
		[874] = "",
		[1234] = "",
		[1245] = "",
		[1256] = "",
		[2811] = "",
	},
	[870] = {
		[869] = "",
		[871] = "",
		[873] = "",
		[874] = "",
		[875] = "",
		[2810] = "",
		[2811] = "",
	},
	[871] = {
		[870] = "",
		[872] = "",
		[874] = "",
		[875] = "",
		[876] = "",
		[2810] = "",
		[2811] = "",
	},
	[872] = {
		[871] = "",
		[875] = "",
		[876] = "",
		[2238] = "",
		[2245] = "",
		[2252] = "",
		[2809] = "",
		[2810] = "",
	},
	[873] = {
		[869] = "",
		[870] = "",
		[874] = "",
		[877] = "",
		[878] = "",
		[1245] = "",
		[1256] = "",
		[1267] = "",
	},
	[874] = {
		[869] = "",
		[870] = "",
		[871] = "",
		[873] = "",
		[875] = "",
		[877] = "",
		[878] = "",
		[879] = "",
	},
	[875] = {
		[870] = "",
		[871] = "",
		[872] = "",
		[874] = "",
		[876] = "",
		[878] = "",
		[879] = "",
		[880] = "",
	},
	[876] = {
		[871] = "",
		[872] = "",
		[875] = "",
		[879] = "",
		[880] = "",
		[2245] = "",
		[2252] = "",
	},
	[877] = {
		[873] = "",
		[874] = "",
		[878] = "",
		[881] = "",
		[882] = "",
		[1256] = "",
		[1267] = "",
		[1278] = "",
	},
	[878] = {
		[873] = "",
		[874] = "",
		[875] = "",
		[877] = "",
		[879] = "",
		[881] = "",
		[882] = "",
		[883] = "",
	},
	[879] = {
		[874] = "",
		[875] = "",
		[876] = "",
		[878] = "",
		[880] = "",
		[882] = "",
		[883] = "",
		[884] = "",
	},
	[880] = {
		[875] = "",
		[876] = "",
		[879] = "",
		[883] = "",
		[884] = "",
	},
	[881] = {
		[877] = "",
		[878] = "",
		[882] = "",
		[885] = "",
		[886] = "",
		[1267] = "",
		[1278] = "",
		[1289] = "",
	},
	[882] = {
		[877] = "",
		[878] = "",
		[879] = "",
		[881] = "",
		[883] = "",
		[885] = "",
		[886] = "",
		[887] = "",
	},
	[883] = {
		[878] = "",
		[879] = "",
		[880] = "",
		[882] = "",
		[884] = "",
		[886] = "",
		[887] = "",
		[888] = "",
	},
	[884] = {
		[879] = "",
		[880] = "",
		[883] = "",
		[887] = "",
		[888] = "",
	},
	[885] = {
		[881] = "",
		[882] = "",
		[886] = "",
		[889] = "",
		[890] = "",
		[1278] = "",
		[1289] = "",
		[1300] = "",
	},
	[886] = {
		[881] = "",
		[882] = "",
		[883] = "",
		[885] = "",
		[887] = "",
		[889] = "",
		[890] = "",
		[891] = "",
	},
	[887] = {
		[882] = "",
		[883] = "",
		[884] = "",
		[886] = "",
		[888] = "",
		[890] = "",
		[891] = "",
		[892] = "",
	},
	[888] = {
		[883] = "",
		[884] = "",
		[887] = "",
		[891] = "",
		[892] = "",
	},
	[889] = {
		[885] = "",
		[886] = "",
		[890] = "",
		[893] = "",
		[894] = "",
		[1289] = "",
		[1300] = "",
		[1311] = "",
	},
	[890] = {
		[885] = "",
		[886] = "",
		[887] = "",
		[889] = "",
		[891] = "",
		[893] = "",
		[894] = "",
		[895] = "",
	},
	[891] = {
		[886] = "",
		[887] = "",
		[888] = "",
		[890] = "",
		[892] = "",
		[894] = "",
		[895] = "",
		[896] = "",
	},
	[892] = {
		[887] = "",
		[888] = "",
		[891] = "",
		[895] = "",
		[896] = "",
		[2273] = "",
		[2280] = "",
		[2287] = "",
	},
	[893] = {
		[889] = "",
		[890] = "",
		[894] = "",
		[897] = "",
		[898] = "",
		[1300] = "",
		[1311] = "",
		[1322] = "",
	},
	[894] = {
		[889] = "",
		[890] = "",
		[891] = "",
		[893] = "",
		[895] = "",
		[897] = "",
		[898] = "",
		[899] = "",
	},
	[895] = {
		[890] = "",
		[891] = "",
		[892] = "",
		[894] = "",
		[896] = "",
		[898] = "",
		[899] = "",
		[900] = "",
	},
	[896] = {
		[891] = "",
		[892] = "",
		[895] = "",
		[899] = "",
		[900] = "",
		[2280] = "",
		[2287] = "",
		[2294] = "",
	},
	[897] = {
		[893] = "",
		[894] = "",
		[898] = "",
		[901] = "",
		[902] = "",
		[1311] = "",
		[1322] = "",
		[2182] = "",
	},
	[898] = {
		[893] = "",
		[894] = "",
		[895] = "",
		[897] = "",
		[899] = "",
		[901] = "",
		[902] = "",
		[903] = "",
	},
	[899] = {
		[894] = "",
		[895] = "",
		[896] = "",
		[898] = "",
		[900] = "",
		[902] = "",
		[903] = "",
		[904] = "",
	},
	[900] = {
		[895] = "",
		[896] = "",
		[899] = "",
		[903] = "",
		[904] = "",
		[2287] = "",
		[2294] = "",
	},
	[901] = {
		[897] = "",
		[898] = "",
		[902] = "",
		[905] = "",
		[906] = "",
		[1322] = "",
		[2182] = "",
		[2186] = "",
	},
	[902] = {
		[897] = "",
		[898] = "",
		[899] = "",
		[901] = "",
		[903] = "",
		[905] = "",
		[906] = "",
		[907] = "",
	},
	[903] = {
		[898] = "",
		[899] = "",
		[900] = "",
		[902] = "",
		[904] = "",
		[906] = "",
		[907] = "",
		[908] = "",
	},
	[904] = {
		[899] = "",
		[900] = "",
		[903] = "",
		[907] = "",
		[908] = "",
	},
	[905] = {
		[901] = "",
		[902] = "",
		[906] = "",
		[909] = "",
		[910] = "",
		[2182] = "",
		[2186] = "",
		[2190] = "",
	},
	[906] = {
		[901] = "",
		[902] = "",
		[903] = "",
		[905] = "",
		[907] = "",
		[909] = "",
		[910] = "",
		[911] = "",
	},
	[907] = {
		[902] = "",
		[903] = "",
		[904] = "",
		[906] = "",
		[908] = "",
		[910] = "",
		[911] = "",
		[912] = "",
	},
	[908] = {
		[903] = "",
		[904] = "",
		[907] = "",
		[911] = "",
		[912] = "",
	},
	[909] = {
		[905] = "",
		[906] = "",
		[910] = "",
		[913] = "",
		[914] = "",
		[2186] = "",
		[2190] = "",
		[2194] = "",
	},
	[910] = {
		[905] = "",
		[906] = "",
		[907] = "",
		[909] = "",
		[911] = "",
		[913] = "",
		[914] = "",
		[915] = "",
	},
	[911] = {
		[906] = "",
		[907] = "",
		[908] = "",
		[910] = "",
		[912] = "",
		[914] = "",
		[915] = "",
		[916] = "",
	},
	[912] = {
		[907] = "",
		[908] = "",
		[911] = "",
		[915] = "",
		[916] = "",
	},
	[913] = {
		[909] = "",
		[910] = "",
		[914] = "",
		[917] = "",
		[918] = "",
		[2190] = "",
		[2194] = "",
		[2198] = "",
	},
	[914] = {
		[909] = "",
		[910] = "",
		[911] = "",
		[913] = "",
		[915] = "",
		[917] = "",
		[918] = "",
		[919] = "",
	},
	[915] = {
		[910] = "",
		[911] = "",
		[912] = "",
		[914] = "",
		[916] = "",
		[918] = "",
		[919] = "",
		[920] = "",
	},
	[916] = {
		[911] = "",
		[912] = "",
		[915] = "",
		[919] = "",
		[920] = "",
	},
	[917] = {
		[913] = "",
		[914] = "",
		[918] = "",
		[921] = "",
		[922] = "",
		[2194] = "",
		[2198] = "",
		[2202] = "",
	},
	[918] = {
		[913] = "",
		[914] = "",
		[915] = "",
		[917] = "",
		[919] = "",
		[921] = "",
		[922] = "",
		[923] = "",
	},
	[919] = {
		[914] = "",
		[915] = "",
		[916] = "",
		[918] = "",
		[920] = "",
		[922] = "",
		[923] = "",
		[924] = "",
	},
	[920] = {
		[915] = "",
		[916] = "",
		[919] = "",
		[923] = "",
		[924] = "",
	},
	[921] = {
		[917] = "",
		[918] = "",
		[922] = "",
		[2198] = "",
		[2202] = "",
		[2859] = "",
	},
	[922] = {
		[917] = "",
		[918] = "",
		[919] = "",
		[921] = "",
		[923] = "",
		[2859] = "",
	},
	[923] = {
		[918] = "",
		[919] = "",
		[920] = "",
		[922] = "",
		[924] = "",
	},
	[924] = {
		[919] = "",
		[920] = "",
		[923] = "",
	},
	[925] = {
		[936] = "",
		[937] = "",
		[3417] = "Jump",
		[3457] = "",
		[3458] = "",
	},
	[929] = {
		[930] = "",
		[939] = "",
		[940] = "",
		[941] = "",
		[3396] = "",
		[3398] = "",
	},
	[930] = {
		[929] = "",
		[931] = "",
		[940] = "",
		[941] = "",
		[942] = "",
		[3396] = "",
	},
	[931] = {
		[930] = "",
		[932] = "",
		[941] = "",
		[942] = "",
		[943] = "",
	},
	[932] = {
		[931] = "",
		[933] = "",
		[942] = "",
		[943] = "",
		[944] = "",
	},
	[933] = {
		[932] = "",
		[934] = "",
		[943] = "",
		[944] = "",
		[945] = "",
	},
	[934] = {
		[933] = "",
		[935] = "",
		[944] = "",
		[945] = "",
		[946] = "",
	},
	[935] = {
		[934] = "",
		[945] = "",
		[946] = "",
		[3395] = "",
	},
	[936] = {
		[925] = "",
		[937] = "",
		[947] = "",
		[948] = "",
		[3457] = "",
		[3458] = "",
	},
	[937] = {
		[925] = "",
		[936] = "",
		[938] = "",
		[947] = "",
		[948] = "",
		[949] = "",
	},
	[938] = {
		[937] = "",
		[939] = "",
		[948] = "",
		[949] = "",
		[950] = "",
		[3418] = "Jump",
	},
	[939] = {
		[929] = "",
		[938] = "",
		[940] = "",
		[949] = "",
		[950] = "",
		[951] = "",
		[3418] = "Jump",
	},
	[940] = {
		[929] = "",
		[930] = "",
		[939] = "",
		[941] = "",
		[950] = "",
		[951] = "",
		[952] = "",
	},
	[941] = {
		[929] = "",
		[930] = "",
		[931] = "",
		[940] = "",
		[942] = "",
		[951] = "",
		[952] = "",
		[953] = "",
	},
	[942] = {
		[930] = "",
		[931] = "",
		[932] = "",
		[941] = "",
		[943] = "",
		[952] = "",
		[953] = "",
		[954] = "",
	},
	[943] = {
		[931] = "",
		[932] = "",
		[933] = "",
		[942] = "",
		[944] = "",
		[953] = "",
		[954] = "",
		[955] = "",
	},
	[944] = {
		[932] = "",
		[933] = "",
		[934] = "",
		[943] = "",
		[945] = "",
		[954] = "",
		[955] = "",
		[956] = "",
	},
	[945] = {
		[933] = "",
		[934] = "",
		[935] = "",
		[944] = "",
		[946] = "",
		[955] = "",
		[956] = "",
		[957] = "",
	},
	[946] = {
		[934] = "",
		[935] = "",
		[945] = "",
		[956] = "",
		[957] = "",
	},
	[947] = {
		[936] = "",
		[937] = "",
		[948] = "",
		[958] = "",
		[959] = "",
		[3430] = "",
		[3457] = "",
		[3458] = "",
	},
	[948] = {
		[936] = "",
		[937] = "",
		[938] = "",
		[947] = "",
		[949] = "",
		[958] = "",
		[959] = "",
		[960] = "",
	},
	[949] = {
		[937] = "",
		[938] = "",
		[939] = "",
		[948] = "",
		[950] = "",
		[959] = "",
		[960] = "",
		[961] = "",
	},
	[950] = {
		[938] = "",
		[939] = "",
		[940] = "",
		[949] = "",
		[951] = "",
		[960] = "",
		[961] = "",
		[962] = "",
	},
	[951] = {
		[939] = "",
		[940] = "",
		[941] = "",
		[950] = "",
		[952] = "",
		[961] = "",
		[962] = "",
		[963] = "",
	},
	[952] = {
		[940] = "",
		[941] = "",
		[942] = "",
		[951] = "",
		[953] = "",
		[962] = "",
		[963] = "",
		[964] = "",
	},
	[953] = {
		[941] = "",
		[942] = "",
		[943] = "",
		[952] = "",
		[954] = "",
		[963] = "",
		[964] = "",
		[965] = "",
	},
	[954] = {
		[942] = "",
		[943] = "",
		[944] = "",
		[953] = "",
		[955] = "",
		[964] = "",
		[965] = "",
		[966] = "",
	},
	[955] = {
		[943] = "",
		[944] = "",
		[945] = "",
		[954] = "",
		[956] = "",
		[965] = "",
		[966] = "",
		[967] = "",
	},
	[956] = {
		[944] = "",
		[945] = "",
		[946] = "",
		[955] = "",
		[957] = "",
		[966] = "",
		[967] = "",
		[968] = "",
	},
	[957] = {
		[945] = "",
		[946] = "",
		[956] = "",
		[967] = "",
		[968] = "",
	},
	[958] = {
		[947] = "",
		[948] = "",
		[959] = "",
		[969] = "",
		[970] = "",
	},
	[959] = {
		[947] = "",
		[948] = "",
		[949] = "",
		[958] = "",
		[960] = "",
		[969] = "",
		[970] = "",
		[971] = "",
	},
	[960] = {
		[948] = "",
		[949] = "",
		[950] = "",
		[959] = "",
		[961] = "",
		[970] = "",
		[971] = "",
		[972] = "",
	},
	[961] = {
		[949] = "",
		[950] = "",
		[951] = "",
		[960] = "",
		[962] = "",
		[971] = "",
		[972] = "",
		[973] = "",
	},
	[962] = {
		[950] = "",
		[951] = "",
		[952] = "",
		[961] = "",
		[963] = "",
		[972] = "",
		[973] = "",
		[974] = "",
	},
	[963] = {
		[951] = "",
		[952] = "",
		[953] = "",
		[962] = "",
		[964] = "",
		[973] = "",
		[974] = "",
		[975] = "",
	},
	[964] = {
		[952] = "",
		[953] = "",
		[954] = "",
		[963] = "",
		[965] = "",
		[974] = "",
		[975] = "",
		[976] = "",
	},
	[965] = {
		[953] = "",
		[954] = "",
		[955] = "",
		[964] = "",
		[966] = "",
		[975] = "",
		[976] = "",
		[977] = "",
	},
	[966] = {
		[954] = "",
		[955] = "",
		[956] = "",
		[965] = "",
		[967] = "",
		[976] = "",
		[977] = "",
		[978] = "",
	},
	[967] = {
		[955] = "",
		[956] = "",
		[957] = "",
		[966] = "",
		[968] = "",
		[977] = "",
		[978] = "",
		[979] = "",
	},
	[968] = {
		[956] = "",
		[957] = "",
		[967] = "",
		[978] = "",
		[979] = "",
	},
	[969] = {
		[958] = "",
		[959] = "",
		[970] = "",
		[980] = "",
		[981] = "",
	},
	[970] = {
		[958] = "",
		[959] = "",
		[960] = "",
		[969] = "",
		[971] = "",
		[980] = "",
		[981] = "",
		[982] = "",
	},
	[971] = {
		[959] = "",
		[960] = "",
		[961] = "",
		[970] = "",
		[972] = "",
		[981] = "",
		[982] = "",
		[983] = "",
	},
	[972] = {
		[960] = "",
		[961] = "",
		[962] = "",
		[971] = "",
		[973] = "",
		[982] = "",
		[983] = "",
		[984] = "",
	},
	[973] = {
		[961] = "",
		[962] = "",
		[963] = "",
		[972] = "",
		[974] = "",
		[983] = "",
		[984] = "",
		[985] = "",
	},
	[974] = {
		[962] = "",
		[963] = "",
		[964] = "",
		[973] = "",
		[975] = "",
		[984] = "",
		[985] = "",
		[986] = "",
	},
	[975] = {
		[963] = "",
		[964] = "",
		[965] = "",
		[974] = "",
		[976] = "",
		[985] = "",
		[986] = "",
		[987] = "",
	},
	[976] = {
		[964] = "",
		[965] = "",
		[966] = "",
		[975] = "",
		[977] = "",
		[986] = "",
		[987] = "",
		[988] = "",
	},
	[977] = {
		[965] = "",
		[966] = "",
		[967] = "",
		[976] = "",
		[978] = "",
		[987] = "",
		[988] = "",
		[989] = "",
	},
	[978] = {
		[966] = "",
		[967] = "",
		[968] = "",
		[977] = "",
		[979] = "",
		[988] = "",
		[989] = "",
		[990] = "",
	},
	[979] = {
		[967] = "",
		[968] = "",
		[978] = "",
		[989] = "",
		[990] = "",
	},
	[980] = {
		[969] = "",
		[970] = "",
		[981] = "",
		[991] = "",
		[992] = "",
	},
	[981] = {
		[969] = "",
		[970] = "",
		[971] = "",
		[980] = "",
		[982] = "",
		[991] = "",
		[992] = "",
		[993] = "",
	},
	[982] = {
		[970] = "",
		[971] = "",
		[972] = "",
		[981] = "",
		[983] = "",
		[992] = "",
		[993] = "",
		[994] = "",
	},
	[983] = {
		[971] = "",
		[972] = "",
		[973] = "",
		[982] = "",
		[984] = "",
		[993] = "",
		[994] = "",
		[995] = "",
	},
	[984] = {
		[972] = "",
		[973] = "",
		[974] = "",
		[983] = "",
		[985] = "",
		[994] = "",
		[995] = "",
		[996] = "",
	},
	[985] = {
		[973] = "",
		[974] = "",
		[975] = "",
		[984] = "",
		[986] = "",
		[995] = "",
		[996] = "",
		[997] = "",
	},
	[986] = {
		[974] = "",
		[975] = "",
		[976] = "",
		[985] = "",
		[987] = "",
		[996] = "",
		[997] = "",
		[998] = "",
	},
	[987] = {
		[975] = "",
		[976] = "",
		[977] = "",
		[986] = "",
		[988] = "",
		[997] = "",
		[998] = "",
		[999] = "",
	},
	[988] = {
		[976] = "",
		[977] = "",
		[978] = "",
		[987] = "",
		[989] = "",
		[998] = "",
		[999] = "",
		[1000] = "",
	},
	[989] = {
		[977] = "",
		[978] = "",
		[979] = "",
		[988] = "",
		[990] = "",
		[999] = "",
		[1000] = "",
		[1001] = "",
	},
	[990] = {
		[978] = "",
		[979] = "",
		[989] = "",
		[1000] = "",
		[1001] = "",
		[3178] = "",
		[3179] = "",
	},
	[991] = {
		[980] = "",
		[981] = "",
		[992] = "",
		[1003] = "",
	},
	[992] = {
		[980] = "",
		[981] = "",
		[982] = "",
		[991] = "",
		[993] = "",
		[1003] = "",
		[1004] = "",
	},
	[993] = {
		[981] = "",
		[982] = "",
		[983] = "",
		[992] = "",
		[994] = "",
		[1003] = "",
		[1004] = "",
		[1005] = "",
	},
	[994] = {
		[982] = "",
		[983] = "",
		[984] = "",
		[993] = "",
		[995] = "",
		[1004] = "",
		[1005] = "",
		[1006] = "",
	},
	[995] = {
		[983] = "",
		[984] = "",
		[985] = "",
		[994] = "",
		[996] = "",
		[1005] = "",
		[1006] = "",
		[1007] = "",
	},
	[996] = {
		[984] = "",
		[985] = "",
		[986] = "",
		[995] = "",
		[997] = "",
		[1006] = "",
		[1007] = "",
		[1008] = "",
	},
	[997] = {
		[985] = "",
		[986] = "",
		[987] = "",
		[996] = "",
		[998] = "",
		[1007] = "",
		[1008] = "",
		[1009] = "",
	},
	[998] = {
		[986] = "",
		[987] = "",
		[988] = "",
		[997] = "",
		[999] = "",
		[1008] = "",
		[1009] = "",
		[1010] = "",
	},
	[999] = {
		[987] = "",
		[988] = "",
		[989] = "",
		[998] = "",
		[1000] = "",
		[1009] = "",
		[1010] = "",
		[1011] = "",
	},
	[1000] = {
		[988] = "",
		[989] = "",
		[990] = "",
		[999] = "",
		[1001] = "",
		[1010] = "",
		[1011] = "",
		[1012] = "",
	},
	[1001] = {
		[989] = "",
		[990] = "",
		[1000] = "",
		[1011] = "",
		[1012] = "",
		[3178] = "",
		[3179] = "",
	},
	[1003] = {
		[991] = "",
		[992] = "",
		[993] = "",
		[1004] = "",
		[1015] = "",
	},
	[1004] = {
		[992] = "",
		[993] = "",
		[994] = "",
		[1003] = "",
		[1005] = "",
		[1015] = "",
		[1016] = "",
	},
	[1005] = {
		[993] = "",
		[994] = "",
		[995] = "",
		[1004] = "",
		[1006] = "",
		[1015] = "",
		[1016] = "",
		[1017] = "",
	},
	[1006] = {
		[994] = "",
		[995] = "",
		[996] = "",
		[1005] = "",
		[1007] = "",
		[1016] = "",
		[1017] = "",
		[1018] = "",
	},
	[1007] = {
		[995] = "",
		[996] = "",
		[997] = "",
		[1006] = "",
		[1008] = "",
		[1017] = "",
		[1018] = "",
		[1019] = "",
	},
	[1008] = {
		[996] = "",
		[997] = "",
		[998] = "",
		[1007] = "",
		[1009] = "",
		[1018] = "",
		[1019] = "",
		[1020] = "",
	},
	[1009] = {
		[997] = "",
		[998] = "",
		[999] = "",
		[1008] = "",
		[1010] = "",
		[1019] = "",
		[1020] = "",
		[1021] = "",
	},
	[1010] = {
		[998] = "",
		[999] = "",
		[1000] = "",
		[1009] = "",
		[1011] = "",
		[1020] = "",
		[1021] = "",
		[1022] = "",
	},
	[1011] = {
		[999] = "",
		[1000] = "",
		[1001] = "",
		[1010] = "",
		[1012] = "",
		[1021] = "",
		[1022] = "",
		[1023] = "",
	},
	[1012] = {
		[1000] = "",
		[1001] = "",
		[1011] = "",
		[1022] = "",
		[1023] = "",
		[3178] = "",
		[3179] = "",
	},
	[1015] = {
		[1003] = "",
		[1004] = "",
		[1005] = "",
		[1016] = "",
		[3419] = "Jump",
	},
	[1016] = {
		[1004] = "",
		[1005] = "",
		[1006] = "",
		[1015] = "",
		[1017] = "",
		[3424] = "",
	},
	[1017] = {
		[1005] = "",
		[1006] = "",
		[1007] = "",
		[1016] = "",
		[1018] = "",
		[3423] = "",
		[3424] = "",
	},
	[1018] = {
		[1006] = "",
		[1007] = "",
		[1008] = "",
		[1017] = "",
		[1019] = "",
		[3422] = "",
		[3424] = "",
	},
	[1019] = {
		[1007] = "",
		[1008] = "",
		[1009] = "",
		[1018] = "",
		[1020] = "",
		[3429] = "",
	},
	[1020] = {
		[1008] = "",
		[1009] = "",
		[1010] = "",
		[1019] = "",
		[1021] = "",
		[3426] = "",
		[3429] = "",
	},
	[1021] = {
		[1009] = "",
		[1010] = "",
		[1011] = "",
		[1020] = "",
		[1022] = "",
	},
	[1022] = {
		[1010] = "",
		[1011] = "",
		[1012] = "",
		[1021] = "",
		[1023] = "",
	},
	[1023] = {
		[1011] = "",
		[1012] = "",
		[1022] = "",
	},
	[1027] = {
		[1028] = "",
		[1032] = "",
		[1033] = "",
		[1034] = "",
	},
	[1028] = {
		[1027] = "",
		[1029] = "",
		[1033] = "",
		[1034] = "",
		[1035] = "",
	},
	[1029] = {
		[1028] = "",
		[1034] = "",
		[1035] = "",
	},
	[1030] = {
		[1031] = "",
		[1036] = "",
		[1037] = "",
	},
	[1031] = {
		[1030] = "",
		[1032] = "",
		[1036] = "",
		[1037] = "",
		[1038] = "",
	},
	[1032] = {
		[1027] = "",
		[1031] = "",
		[1033] = "",
		[1037] = "",
		[1038] = "",
		[1039] = "",
	},
	[1033] = {
		[1027] = "",
		[1028] = "",
		[1032] = "",
		[1034] = "",
		[1038] = "",
		[1039] = "",
		[1040] = "",
	},
	[1034] = {
		[1027] = "",
		[1028] = "",
		[1029] = "",
		[1033] = "",
		[1035] = "",
		[1039] = "",
		[1040] = "",
		[1041] = "",
	},
	[1035] = {
		[1028] = "",
		[1029] = "",
		[1034] = "",
		[1040] = "",
		[1041] = "",
	},
	[1036] = {
		[1030] = "",
		[1031] = "",
		[1037] = "",
		[3396] = "",
	},
	[1037] = {
		[1030] = "",
		[1031] = "",
		[1032] = "",
		[1036] = "",
		[1038] = "",
	},
	[1038] = {
		[1031] = "",
		[1032] = "",
		[1033] = "",
		[1037] = "",
		[1039] = "",
	},
	[1039] = {
		[1032] = "",
		[1033] = "",
		[1034] = "",
		[1038] = "",
		[1040] = "",
	},
	[1040] = {
		[1033] = "",
		[1034] = "",
		[1035] = "",
		[1039] = "",
		[1041] = "",
	},
	[1041] = {
		[1034] = "",
		[1035] = "",
		[1040] = "",
	},
	[1048] = {
		[1049] = "",
		[1059] = "",
		[1060] = "",
	},
	[1049] = {
		[1048] = "",
		[1050] = "",
		[1059] = "",
		[1060] = "",
		[1061] = "",
	},
	[1050] = {
		[1049] = "",
		[1051] = "",
		[1060] = "",
		[1061] = "",
		[1062] = "",
	},
	[1051] = {
		[1050] = "",
		[1052] = "",
		[1061] = "",
		[1062] = "",
		[1063] = "",
	},
	[1052] = {
		[1051] = "",
		[1053] = "",
		[1062] = "",
		[1063] = "",
		[1064] = "",
	},
	[1053] = {
		[1052] = "",
		[1054] = "",
		[1063] = "",
		[1064] = "",
		[1065] = "",
	},
	[1054] = {
		[1053] = "",
		[1055] = "",
		[1064] = "",
		[1065] = "",
		[1066] = "",
	},
	[1055] = {
		[1054] = "",
		[1056] = "",
		[1065] = "",
		[1066] = "",
		[1067] = "",
	},
	[1056] = {
		[1055] = "",
		[1057] = "",
		[1066] = "",
		[1067] = "",
		[1068] = "",
	},
	[1057] = {
		[1056] = "",
		[1058] = "",
		[1067] = "",
		[1068] = "",
		[1069] = "",
	},
	[1058] = {
		[1057] = "",
		[1068] = "",
		[1069] = "",
	},
	[1059] = {
		[1048] = "",
		[1049] = "",
		[1060] = "",
		[1070] = "",
		[1071] = "",
	},
	[1060] = {
		[1048] = "",
		[1049] = "",
		[1050] = "",
		[1059] = "",
		[1061] = "",
		[1070] = "",
		[1071] = "",
		[1072] = "",
	},
	[1061] = {
		[1049] = "",
		[1050] = "",
		[1051] = "",
		[1060] = "",
		[1062] = "",
		[1071] = "",
		[1072] = "",
		[1073] = "",
	},
	[1062] = {
		[1050] = "",
		[1051] = "",
		[1052] = "",
		[1061] = "",
		[1063] = "",
		[1072] = "",
		[1073] = "",
		[1074] = "",
	},
	[1063] = {
		[1051] = "",
		[1052] = "",
		[1053] = "",
		[1062] = "",
		[1064] = "",
		[1073] = "",
		[1074] = "",
		[1075] = "",
	},
	[1064] = {
		[1052] = "",
		[1053] = "",
		[1054] = "",
		[1063] = "",
		[1065] = "",
		[1074] = "",
		[1075] = "",
		[1076] = "",
	},
	[1065] = {
		[1053] = "",
		[1054] = "",
		[1055] = "",
		[1064] = "",
		[1066] = "",
		[1075] = "",
		[1076] = "",
		[1077] = "",
	},
	[1066] = {
		[1054] = "",
		[1055] = "",
		[1056] = "",
		[1065] = "",
		[1067] = "",
		[1076] = "",
		[1077] = "",
		[1078] = "",
	},
	[1067] = {
		[1055] = "",
		[1056] = "",
		[1057] = "",
		[1066] = "",
		[1068] = "",
		[1077] = "",
		[1078] = "",
		[1079] = "",
	},
	[1068] = {
		[1056] = "",
		[1057] = "",
		[1058] = "",
		[1067] = "",
		[1069] = "",
		[1078] = "",
		[1079] = "",
		[1080] = "",
	},
	[1069] = {
		[1057] = "",
		[1058] = "",
		[1068] = "",
		[1079] = "",
		[1080] = "",
	},
	[1070] = {
		[1059] = "",
		[1060] = "",
		[1071] = "",
		[1081] = "",
		[1082] = "",
	},
	[1071] = {
		[1059] = "",
		[1060] = "",
		[1061] = "",
		[1070] = "",
		[1072] = "",
		[1081] = "",
		[1082] = "",
		[1083] = "",
	},
	[1072] = {
		[1060] = "",
		[1061] = "",
		[1062] = "",
		[1071] = "",
		[1073] = "",
		[1082] = "",
		[1083] = "",
		[1084] = "",
	},
	[1073] = {
		[1061] = "",
		[1062] = "",
		[1063] = "",
		[1072] = "",
		[1074] = "",
		[1083] = "",
		[1084] = "",
		[1085] = "",
	},
	[1074] = {
		[1062] = "",
		[1063] = "",
		[1064] = "",
		[1073] = "",
		[1075] = "",
		[1084] = "",
		[1085] = "",
		[1086] = "",
	},
	[1075] = {
		[1063] = "",
		[1064] = "",
		[1065] = "",
		[1074] = "",
		[1076] = "",
		[1085] = "",
		[1086] = "",
		[1087] = "",
	},
	[1076] = {
		[1064] = "",
		[1065] = "",
		[1066] = "",
		[1075] = "",
		[1077] = "",
		[1086] = "",
		[1087] = "",
		[1088] = "",
	},
	[1077] = {
		[1065] = "",
		[1066] = "",
		[1067] = "",
		[1076] = "",
		[1078] = "",
		[1087] = "",
		[1088] = "",
		[1089] = "",
	},
	[1078] = {
		[1066] = "",
		[1067] = "",
		[1068] = "",
		[1077] = "",
		[1079] = "",
		[1088] = "",
		[1089] = "",
		[1090] = "",
	},
	[1079] = {
		[1067] = "",
		[1068] = "",
		[1069] = "",
		[1078] = "",
		[1080] = "",
		[1089] = "",
		[1090] = "",
		[1091] = "",
	},
	[1080] = {
		[1068] = "",
		[1069] = "",
		[1079] = "",
		[1090] = "",
		[1091] = "",
	},
	[1081] = {
		[1070] = "",
		[1071] = "",
		[1082] = "",
		[1092] = "",
		[1093] = "",
	},
	[1082] = {
		[1070] = "",
		[1071] = "",
		[1072] = "",
		[1081] = "",
		[1083] = "",
		[1092] = "",
		[1093] = "",
		[1094] = "",
	},
	[1083] = {
		[1071] = "",
		[1072] = "",
		[1073] = "",
		[1082] = "",
		[1084] = "",
		[1093] = "",
		[1094] = "",
		[1095] = "",
	},
	[1084] = {
		[1072] = "",
		[1073] = "",
		[1074] = "",
		[1083] = "",
		[1085] = "",
		[1094] = "",
		[1095] = "",
		[1096] = "",
	},
	[1085] = {
		[1073] = "",
		[1074] = "",
		[1075] = "",
		[1084] = "",
		[1086] = "",
		[1095] = "",
		[1096] = "",
		[1097] = "",
	},
	[1086] = {
		[1074] = "",
		[1075] = "",
		[1076] = "",
		[1085] = "",
		[1087] = "",
		[1096] = "",
		[1097] = "",
		[1098] = "",
	},
	[1087] = {
		[1075] = "",
		[1076] = "",
		[1077] = "",
		[1086] = "",
		[1088] = "",
		[1097] = "",
		[1098] = "",
		[1099] = "",
	},
	[1088] = {
		[1076] = "",
		[1077] = "",
		[1078] = "",
		[1087] = "",
		[1089] = "",
		[1098] = "",
		[1099] = "",
		[1100] = "",
	},
	[1089] = {
		[1077] = "",
		[1078] = "",
		[1079] = "",
		[1088] = "",
		[1090] = "",
		[1099] = "",
		[1100] = "",
		[1101] = "",
	},
	[1090] = {
		[1078] = "",
		[1079] = "",
		[1080] = "",
		[1089] = "",
		[1091] = "",
		[1100] = "",
		[1101] = "",
		[1102] = "",
	},
	[1091] = {
		[1079] = "",
		[1080] = "",
		[1090] = "",
		[1101] = "",
		[1102] = "",
	},
	[1092] = {
		[1081] = "",
		[1082] = "",
		[1093] = "",
	},
	[1093] = {
		[1081] = "",
		[1082] = "",
		[1083] = "",
		[1092] = "",
		[1094] = "",
	},
	[1094] = {
		[1082] = "",
		[1083] = "",
		[1084] = "",
		[1093] = "",
		[1095] = "",
	},
	[1095] = {
		[1083] = "",
		[1084] = "",
		[1085] = "",
		[1094] = "",
		[1096] = "",
	},
	[1096] = {
		[1084] = "",
		[1085] = "",
		[1086] = "",
		[1095] = "",
		[1097] = "",
	},
	[1097] = {
		[1085] = "",
		[1086] = "",
		[1087] = "",
		[1096] = "",
		[1098] = "",
	},
	[1098] = {
		[1086] = "",
		[1087] = "",
		[1088] = "",
		[1097] = "",
		[1099] = "",
		[1110] = "",
	},
	[1099] = {
		[1087] = "",
		[1088] = "",
		[1089] = "",
		[1098] = "",
		[1100] = "",
		[1110] = "",
		[1111] = "",
	},
	[1100] = {
		[1088] = "",
		[1089] = "",
		[1090] = "",
		[1099] = "",
		[1101] = "",
		[1110] = "",
		[1111] = "",
		[1112] = "",
	},
	[1101] = {
		[1089] = "",
		[1090] = "",
		[1091] = "",
		[1100] = "",
		[1102] = "",
		[1111] = "",
		[1112] = "",
		[1113] = "",
	},
	[1102] = {
		[1090] = "",
		[1091] = "",
		[1101] = "",
		[1112] = "",
		[1113] = "",
		[3433] = "",
	},
	[1110] = {
		[1098] = "",
		[1099] = "",
		[1100] = "",
		[1111] = "",
		[1121] = "",
		[1122] = "",
		[3464] = "Jump",
	},
	[1111] = {
		[1099] = "",
		[1100] = "",
		[1101] = "",
		[1110] = "",
		[1112] = "",
		[1121] = "",
		[1122] = "",
		[1123] = "",
	},
	[1112] = {
		[1100] = "",
		[1101] = "",
		[1102] = "",
		[1111] = "",
		[1113] = "",
		[1122] = "",
		[1123] = "",
		[1124] = "",
	},
	[1113] = {
		[1101] = "",
		[1102] = "",
		[1112] = "",
		[1123] = "",
		[1124] = "",
		[3431] = "",
		[3433] = "",
	},
	[1121] = {
		[1110] = "",
		[1111] = "",
		[1122] = "",
		[1132] = "",
		[1133] = "",
		[3464] = "Jump",
	},
	[1122] = {
		[1110] = "",
		[1111] = "",
		[1112] = "",
		[1121] = "",
		[1123] = "",
		[1132] = "",
		[1133] = "",
		[1134] = "",
	},
	[1123] = {
		[1111] = "",
		[1112] = "",
		[1113] = "",
		[1122] = "",
		[1124] = "",
		[1133] = "",
		[1134] = "",
		[1135] = "",
	},
	[1124] = {
		[1112] = "",
		[1113] = "",
		[1123] = "",
		[1134] = "",
		[1135] = "",
		[3431] = "",
		[3433] = "",
	},
	[1132] = {
		[1121] = "",
		[1122] = "",
		[1133] = "",
		[1143] = "",
		[1144] = "",
		[3464] = "Jump",
	},
	[1133] = {
		[1121] = "",
		[1122] = "",
		[1123] = "",
		[1132] = "",
		[1134] = "",
		[1143] = "",
		[1144] = "",
		[1145] = "",
	},
	[1134] = {
		[1122] = "",
		[1123] = "",
		[1124] = "",
		[1133] = "",
		[1135] = "",
		[1144] = "",
		[1145] = "",
		[1146] = "",
	},
	[1135] = {
		[1123] = "",
		[1124] = "",
		[1134] = "",
		[1145] = "",
		[1146] = "",
		[3431] = "",
		[3433] = "",
	},
	[1143] = {
		[1132] = "",
		[1133] = "",
		[1144] = "",
		[1153] = "",
		[1154] = "",
		[1155] = "",
		[3464] = "Jump",
	},
	[1144] = {
		[1132] = "",
		[1133] = "",
		[1134] = "",
		[1143] = "",
		[1145] = "",
		[1154] = "",
		[1155] = "",
		[1156] = "",
	},
	[1145] = {
		[1133] = "",
		[1134] = "",
		[1135] = "",
		[1144] = "",
		[1146] = "",
		[1155] = "",
		[1156] = "",
		[1157] = "",
	},
	[1146] = {
		[1134] = "",
		[1135] = "",
		[1145] = "",
		[1156] = "",
		[1157] = "",
		[3431] = "",
	},
	[1147] = {
		[1148] = "",
		[1158] = "",
		[1159] = "",
	},
	[1148] = {
		[1147] = "",
		[1149] = "",
		[1158] = "",
		[1159] = "",
		[1160] = "",
	},
	[1149] = {
		[1148] = "",
		[1150] = "",
		[1159] = "",
		[1160] = "",
		[1161] = "",
	},
	[1150] = {
		[1149] = "",
		[1151] = "",
		[1160] = "",
		[1161] = "",
		[1162] = "",
	},
	[1151] = {
		[1150] = "",
		[1152] = "",
		[1161] = "",
		[1162] = "",
		[1163] = "",
	},
	[1152] = {
		[1151] = "",
		[1153] = "",
		[1162] = "",
		[1163] = "",
		[1164] = "",
	},
	[1153] = {
		[1143] = "",
		[1152] = "",
		[1154] = "",
		[1163] = "",
		[1164] = "",
		[1165] = "",
	},
	[1154] = {
		[1143] = "",
		[1144] = "",
		[1153] = "",
		[1155] = "",
		[1164] = "",
		[1165] = "",
		[1166] = "",
	},
	[1155] = {
		[1143] = "",
		[1144] = "",
		[1145] = "",
		[1154] = "",
		[1156] = "",
		[1165] = "",
		[1166] = "",
		[1167] = "",
	},
	[1156] = {
		[1144] = "",
		[1145] = "",
		[1146] = "",
		[1155] = "",
		[1157] = "",
		[1166] = "",
		[1167] = "",
		[1168] = "",
	},
	[1157] = {
		[1145] = "",
		[1146] = "",
		[1156] = "",
		[1167] = "",
		[1168] = "",
		[3431] = "",
	},
	[1158] = {
		[1147] = "",
		[1148] = "",
		[1159] = "",
		[1169] = "",
		[1170] = "",
	},
	[1159] = {
		[1147] = "",
		[1148] = "",
		[1149] = "",
		[1158] = "",
		[1160] = "",
		[1169] = "",
		[1170] = "",
		[1171] = "",
	},
	[1160] = {
		[1148] = "",
		[1149] = "",
		[1150] = "",
		[1159] = "",
		[1161] = "",
		[1170] = "",
		[1171] = "",
		[1172] = "",
	},
	[1161] = {
		[1149] = "",
		[1150] = "",
		[1151] = "",
		[1160] = "",
		[1162] = "",
		[1171] = "",
		[1172] = "",
		[1173] = "",
	},
	[1162] = {
		[1150] = "",
		[1151] = "",
		[1152] = "",
		[1161] = "",
		[1163] = "",
		[1172] = "",
		[1173] = "",
		[1174] = "",
	},
	[1163] = {
		[1151] = "",
		[1152] = "",
		[1153] = "",
		[1162] = "",
		[1164] = "",
		[1173] = "",
		[1174] = "",
		[1175] = "",
	},
	[1164] = {
		[1152] = "",
		[1153] = "",
		[1154] = "",
		[1163] = "",
		[1165] = "",
		[1174] = "",
		[1175] = "",
		[1176] = "",
	},
	[1165] = {
		[1153] = "",
		[1154] = "",
		[1155] = "",
		[1164] = "",
		[1166] = "",
		[1175] = "",
		[1176] = "",
		[1177] = "",
	},
	[1166] = {
		[1154] = "",
		[1155] = "",
		[1156] = "",
		[1165] = "",
		[1167] = "",
		[1176] = "",
		[1177] = "",
		[1178] = "",
	},
	[1167] = {
		[1155] = "",
		[1156] = "",
		[1157] = "",
		[1166] = "",
		[1168] = "",
		[1177] = "",
		[1178] = "",
		[1179] = "",
	},
	[1168] = {
		[1156] = "",
		[1157] = "",
		[1167] = "",
		[1178] = "",
		[1179] = "",
	},
	[1169] = {
		[1158] = "",
		[1159] = "",
		[1170] = "",
		[1180] = "",
		[1181] = "",
	},
	[1170] = {
		[1158] = "",
		[1159] = "",
		[1160] = "",
		[1169] = "",
		[1171] = "",
		[1180] = "",
		[1181] = "",
		[1182] = "",
	},
	[1171] = {
		[1159] = "",
		[1160] = "",
		[1161] = "",
		[1170] = "",
		[1172] = "",
		[1181] = "",
		[1182] = "",
		[1183] = "",
	},
	[1172] = {
		[1160] = "",
		[1161] = "",
		[1162] = "",
		[1171] = "",
		[1173] = "",
		[1182] = "",
		[1183] = "",
		[1184] = "",
	},
	[1173] = {
		[1161] = "",
		[1162] = "",
		[1163] = "",
		[1172] = "",
		[1174] = "",
		[1183] = "",
		[1184] = "",
		[1185] = "",
	},
	[1174] = {
		[1162] = "",
		[1163] = "",
		[1164] = "",
		[1173] = "",
		[1175] = "",
		[1184] = "",
		[1185] = "",
		[1186] = "",
	},
	[1175] = {
		[1163] = "",
		[1164] = "",
		[1165] = "",
		[1174] = "",
		[1176] = "",
		[1185] = "",
		[1186] = "",
		[1187] = "",
	},
	[1176] = {
		[1164] = "",
		[1165] = "",
		[1166] = "",
		[1175] = "",
		[1177] = "",
		[1186] = "",
		[1187] = "",
		[1188] = "",
	},
	[1177] = {
		[1165] = "",
		[1166] = "",
		[1167] = "",
		[1176] = "",
		[1178] = "",
		[1187] = "",
		[1188] = "",
		[1189] = "",
	},
	[1178] = {
		[1166] = "",
		[1167] = "",
		[1168] = "",
		[1177] = "",
		[1179] = "",
		[1188] = "",
		[1189] = "",
		[1190] = "",
	},
	[1179] = {
		[1167] = "",
		[1168] = "",
		[1178] = "",
		[1189] = "",
		[1190] = "",
	},
	[1180] = {
		[1169] = "",
		[1170] = "",
		[1181] = "",
		[1191] = "",
		[1192] = "",
	},
	[1181] = {
		[1169] = "",
		[1170] = "",
		[1171] = "",
		[1180] = "",
		[1182] = "",
		[1191] = "",
		[1192] = "",
		[1193] = "",
	},
	[1182] = {
		[1170] = "",
		[1171] = "",
		[1172] = "",
		[1181] = "",
		[1183] = "",
		[1192] = "",
		[1193] = "",
		[1194] = "",
	},
	[1183] = {
		[1171] = "",
		[1172] = "",
		[1173] = "",
		[1182] = "",
		[1184] = "",
		[1193] = "",
		[1194] = "",
		[1195] = "",
	},
	[1184] = {
		[1172] = "",
		[1173] = "",
		[1174] = "",
		[1183] = "",
		[1185] = "",
		[1194] = "",
		[1195] = "",
		[1196] = "",
	},
	[1185] = {
		[1173] = "",
		[1174] = "",
		[1175] = "",
		[1184] = "",
		[1186] = "",
		[1195] = "",
		[1196] = "",
		[1197] = "",
	},
	[1186] = {
		[1174] = "",
		[1175] = "",
		[1176] = "",
		[1185] = "",
		[1187] = "",
		[1196] = "",
		[1197] = "",
		[1198] = "",
	},
	[1187] = {
		[1175] = "",
		[1176] = "",
		[1177] = "",
		[1186] = "",
		[1188] = "",
		[1197] = "",
		[1198] = "",
		[1199] = "",
	},
	[1188] = {
		[1176] = "",
		[1177] = "",
		[1178] = "",
		[1187] = "",
		[1189] = "",
		[1198] = "",
		[1199] = "",
		[1200] = "",
	},
	[1189] = {
		[1177] = "",
		[1178] = "",
		[1179] = "",
		[1188] = "",
		[1190] = "",
		[1199] = "",
		[1200] = "",
		[1201] = "",
	},
	[1190] = {
		[1178] = "",
		[1179] = "",
		[1189] = "",
		[1200] = "",
		[1201] = "",
	},
	[1191] = {
		[1180] = "",
		[1181] = "",
		[1192] = "",
	},
	[1192] = {
		[1180] = "",
		[1181] = "",
		[1182] = "",
		[1191] = "",
		[1193] = "",
	},
	[1193] = {
		[1181] = "",
		[1182] = "",
		[1183] = "",
		[1192] = "",
		[1194] = "",
	},
	[1194] = {
		[1182] = "",
		[1183] = "",
		[1184] = "",
		[1193] = "",
		[1195] = "",
	},
	[1195] = {
		[1183] = "",
		[1184] = "",
		[1185] = "",
		[1194] = "",
		[1196] = "",
	},
	[1196] = {
		[1184] = "",
		[1185] = "",
		[1186] = "",
		[1195] = "",
		[1197] = "",
	},
	[1197] = {
		[1185] = "",
		[1186] = "",
		[1187] = "",
		[1196] = "",
		[1198] = "",
	},
	[1198] = {
		[1186] = "",
		[1187] = "",
		[1188] = "",
		[1197] = "",
		[1199] = "",
	},
	[1199] = {
		[1187] = "",
		[1188] = "",
		[1189] = "",
		[1198] = "",
		[1200] = "",
	},
	[1200] = {
		[1188] = "",
		[1189] = "",
		[1190] = "",
		[1199] = "",
		[1201] = "",
	},
	[1201] = {
		[1189] = "",
		[1190] = "",
		[1200] = "",
		[3435] = "",
	},
	[1202] = {
		[1203] = "",
		[1213] = "",
		[1214] = "",
	},
	[1203] = {
		[1202] = "",
		[1204] = "",
		[1213] = "",
		[1214] = "",
		[1215] = "",
	},
	[1204] = {
		[1203] = "",
		[1205] = "",
		[1214] = "",
		[1215] = "",
		[1216] = "",
	},
	[1205] = {
		[1204] = "",
		[1206] = "",
		[1215] = "",
		[1216] = "",
		[1217] = "",
	},
	[1206] = {
		[1205] = "",
		[1207] = "",
		[1216] = "",
		[1217] = "",
		[1218] = "",
	},
	[1207] = {
		[1206] = "",
		[1208] = "",
		[1217] = "",
		[1218] = "",
		[1219] = "",
	},
	[1208] = {
		[1207] = "",
		[1209] = "",
		[1218] = "",
		[1219] = "",
		[1220] = "",
		[2716] = "",
		[2717] = "",
	},
	[1209] = {
		[1208] = "",
		[1210] = "",
		[1219] = "",
		[1220] = "",
		[1221] = "",
		[2716] = "",
		[2717] = "",
		[2718] = "",
	},
	[1210] = {
		[1209] = "",
		[1211] = "",
		[1220] = "",
		[1221] = "",
		[1222] = "",
		[2717] = "",
		[2718] = "",
	},
	[1211] = {
		[1210] = "",
		[1221] = "",
		[1222] = "",
		[1223] = "",
	},
	[1213] = {
		[1202] = "",
		[1203] = "",
		[1214] = "",
		[1224] = "",
		[1225] = "",
	},
	[1214] = {
		[1202] = "",
		[1203] = "",
		[1204] = "",
		[1213] = "",
		[1215] = "",
		[1224] = "",
		[1225] = "",
		[1226] = "",
	},
	[1215] = {
		[1203] = "",
		[1204] = "",
		[1205] = "",
		[1214] = "",
		[1216] = "",
		[1225] = "",
		[1226] = "",
		[1227] = "",
	},
	[1216] = {
		[1204] = "",
		[1205] = "",
		[1206] = "",
		[1215] = "",
		[1217] = "",
		[1226] = "",
		[1227] = "",
		[1228] = "",
	},
	[1217] = {
		[1205] = "",
		[1206] = "",
		[1207] = "",
		[1216] = "",
		[1218] = "",
		[1227] = "",
		[1228] = "",
	},
	[1218] = {
		[1206] = "",
		[1207] = "",
		[1208] = "",
		[1217] = "",
		[1219] = "",
		[1228] = "",
	},
	[1219] = {
		[1207] = "",
		[1208] = "",
		[1209] = "",
		[1218] = "",
		[1220] = "",
		[1231] = "",
	},
	[1220] = {
		[1208] = "",
		[1209] = "",
		[1210] = "",
		[1219] = "",
		[1221] = "",
		[1231] = "",
		[1232] = "",
	},
	[1221] = {
		[1209] = "",
		[1210] = "",
		[1211] = "",
		[1220] = "",
		[1222] = "",
		[1231] = "",
		[1232] = "",
		[1233] = "",
	},
	[1222] = {
		[1210] = "",
		[1211] = "",
		[1221] = "",
		[1223] = "",
		[1232] = "",
		[1233] = "",
		[1234] = "",
	},
	[1223] = {
		[1211] = "",
		[1222] = "",
		[1233] = "",
		[1234] = "",
	},
	[1224] = {
		[1213] = "",
		[1214] = "",
		[1225] = "",
		[1235] = "",
		[1236] = "",
	},
	[1225] = {
		[1213] = "",
		[1214] = "",
		[1215] = "",
		[1224] = "",
		[1226] = "",
		[1235] = "",
		[1236] = "",
		[1237] = "",
	},
	[1226] = {
		[1214] = "",
		[1215] = "",
		[1216] = "",
		[1225] = "",
		[1227] = "",
		[1236] = "",
		[1237] = "",
		[1238] = "",
	},
	[1227] = {
		[1215] = "",
		[1216] = "",
		[1217] = "",
		[1226] = "",
		[1228] = "",
		[1237] = "",
		[1238] = "",
		[1239] = "",
	},
	[1228] = {
		[1216] = "",
		[1217] = "",
		[1218] = "",
		[1227] = "",
		[1238] = "",
		[1239] = "",
		[1240] = "",
	},
	[1231] = {
		[1219] = "",
		[1220] = "",
		[1221] = "",
		[1232] = "",
		[1241] = "",
		[1242] = "",
		[1243] = "",
	},
	[1232] = {
		[1220] = "",
		[1221] = "",
		[1222] = "",
		[1231] = "",
		[1233] = "",
		[1242] = "",
		[1243] = "",
		[1244] = "",
	},
	[1233] = {
		[1221] = "",
		[1222] = "",
		[1223] = "",
		[1232] = "",
		[1234] = "",
		[1243] = "",
		[1244] = "",
		[1245] = "",
	},
	[1234] = {
		[869] = "",
		[1222] = "",
		[1223] = "",
		[1233] = "",
		[1244] = "",
		[1245] = "",
	},
	[1235] = {
		[1224] = "",
		[1225] = "",
		[1236] = "",
		[1246] = "",
		[1247] = "",
	},
	[1236] = {
		[1224] = "",
		[1225] = "",
		[1226] = "",
		[1235] = "",
		[1237] = "",
		[1246] = "",
		[1247] = "",
		[1248] = "",
	},
	[1237] = {
		[1225] = "",
		[1226] = "",
		[1227] = "",
		[1236] = "",
		[1238] = "",
		[1247] = "",
		[1248] = "",
		[1249] = "",
	},
	[1238] = {
		[1226] = "",
		[1227] = "",
		[1228] = "",
		[1237] = "",
		[1239] = "",
		[1248] = "",
		[1249] = "",
		[1250] = "",
	},
	[1239] = {
		[1227] = "",
		[1228] = "",
		[1238] = "",
		[1240] = "",
		[1249] = "",
		[1250] = "",
		[1251] = "",
	},
	[1240] = {
		[1228] = "",
		[1239] = "",
		[1241] = "",
		[1250] = "",
		[1251] = "",
		[1252] = "",
	},
	[1241] = {
		[1231] = "",
		[1240] = "",
		[1242] = "",
		[1251] = "",
		[1252] = "",
		[1253] = "",
	},
	[1242] = {
		[1231] = "",
		[1232] = "",
		[1241] = "",
		[1243] = "",
		[1252] = "",
		[1253] = "",
		[1254] = "",
	},
	[1243] = {
		[1231] = "",
		[1232] = "",
		[1233] = "",
		[1242] = "",
		[1244] = "",
		[1253] = "",
		[1254] = "",
		[1255] = "",
	},
	[1244] = {
		[1232] = "",
		[1233] = "",
		[1234] = "",
		[1243] = "",
		[1245] = "",
		[1254] = "",
		[1255] = "",
		[1256] = "",
	},
	[1245] = {
		[869] = "",
		[873] = "",
		[1233] = "",
		[1234] = "",
		[1244] = "",
		[1255] = "",
		[1256] = "",
	},
	[1246] = {
		[1235] = "",
		[1236] = "",
		[1247] = "",
		[1257] = "",
		[1258] = "",
	},
	[1247] = {
		[1235] = "",
		[1236] = "",
		[1237] = "",
		[1246] = "",
		[1248] = "",
		[1257] = "",
		[1258] = "",
		[1259] = "",
	},
	[1248] = {
		[1236] = "",
		[1237] = "",
		[1238] = "",
		[1247] = "",
		[1249] = "",
		[1258] = "",
		[1259] = "",
		[1260] = "",
	},
	[1249] = {
		[1237] = "",
		[1238] = "",
		[1239] = "",
		[1248] = "",
		[1250] = "",
		[1259] = "",
		[1260] = "",
		[1261] = "",
	},
	[1250] = {
		[1238] = "",
		[1239] = "",
		[1240] = "",
		[1249] = "",
		[1251] = "",
		[1260] = "",
		[1261] = "",
		[1262] = "",
	},
	[1251] = {
		[1239] = "",
		[1240] = "",
		[1241] = "",
		[1250] = "",
		[1252] = "",
		[1261] = "",
		[1262] = "",
		[1263] = "",
	},
	[1252] = {
		[1240] = "",
		[1241] = "",
		[1242] = "",
		[1251] = "",
		[1253] = "",
		[1262] = "",
		[1263] = "",
		[1264] = "",
	},
	[1253] = {
		[1241] = "",
		[1242] = "",
		[1243] = "",
		[1252] = "",
		[1254] = "",
		[1263] = "",
		[1264] = "",
		[1265] = "",
	},
	[1254] = {
		[1242] = "",
		[1243] = "",
		[1244] = "",
		[1253] = "",
		[1255] = "",
		[1264] = "",
		[1265] = "",
		[1266] = "",
	},
	[1255] = {
		[1243] = "",
		[1244] = "",
		[1245] = "",
		[1254] = "",
		[1256] = "",
		[1265] = "",
		[1266] = "",
		[1267] = "",
	},
	[1256] = {
		[869] = "",
		[873] = "",
		[877] = "",
		[1244] = "",
		[1245] = "",
		[1255] = "",
		[1266] = "",
		[1267] = "",
	},
	[1257] = {
		[1246] = "",
		[1247] = "",
		[1258] = "",
		[1268] = "",
		[1269] = "",
	},
	[1258] = {
		[1246] = "",
		[1247] = "",
		[1248] = "",
		[1257] = "",
		[1259] = "",
		[1268] = "",
		[1269] = "",
		[1270] = "",
	},
	[1259] = {
		[1247] = "",
		[1248] = "",
		[1249] = "",
		[1258] = "",
		[1260] = "",
		[1269] = "",
		[1270] = "",
		[1271] = "",
	},
	[1260] = {
		[1248] = "",
		[1249] = "",
		[1250] = "",
		[1259] = "",
		[1261] = "",
		[1270] = "",
		[1271] = "",
		[1272] = "",
	},
	[1261] = {
		[1249] = "",
		[1250] = "",
		[1251] = "",
		[1260] = "",
		[1262] = "",
		[1271] = "",
		[1272] = "",
		[1273] = "",
	},
	[1262] = {
		[1250] = "",
		[1251] = "",
		[1252] = "",
		[1261] = "",
		[1263] = "",
		[1272] = "",
		[1273] = "",
		[1274] = "",
	},
	[1263] = {
		[1251] = "",
		[1252] = "",
		[1253] = "",
		[1262] = "",
		[1264] = "",
		[1273] = "",
		[1274] = "",
		[1275] = "",
	},
	[1264] = {
		[1252] = "",
		[1253] = "",
		[1254] = "",
		[1263] = "",
		[1265] = "",
		[1274] = "",
		[1275] = "",
		[1276] = "",
	},
	[1265] = {
		[1253] = "",
		[1254] = "",
		[1255] = "",
		[1264] = "",
		[1266] = "",
		[1275] = "",
		[1276] = "",
		[1277] = "",
	},
	[1266] = {
		[1254] = "",
		[1255] = "",
		[1256] = "",
		[1265] = "",
		[1267] = "",
		[1276] = "",
		[1277] = "",
		[1278] = "",
	},
	[1267] = {
		[873] = "",
		[877] = "",
		[881] = "",
		[1255] = "",
		[1256] = "",
		[1266] = "",
		[1277] = "",
		[1278] = "",
	},
	[1268] = {
		[1257] = "",
		[1258] = "",
		[1269] = "",
		[1279] = "",
		[1280] = "",
	},
	[1269] = {
		[1257] = "",
		[1258] = "",
		[1259] = "",
		[1268] = "",
		[1270] = "",
		[1279] = "",
		[1280] = "",
		[1281] = "",
	},
	[1270] = {
		[1258] = "",
		[1259] = "",
		[1260] = "",
		[1269] = "",
		[1271] = "",
		[1280] = "",
		[1281] = "",
		[1282] = "",
	},
	[1271] = {
		[1259] = "",
		[1260] = "",
		[1261] = "",
		[1270] = "",
		[1272] = "",
		[1281] = "",
		[1282] = "",
		[1283] = "",
	},
	[1272] = {
		[1260] = "",
		[1261] = "",
		[1262] = "",
		[1271] = "",
		[1273] = "",
		[1282] = "",
		[1283] = "",
		[1284] = "",
	},
	[1273] = {
		[1261] = "",
		[1262] = "",
		[1263] = "",
		[1272] = "",
		[1274] = "",
		[1283] = "",
		[1284] = "",
		[1285] = "",
	},
	[1274] = {
		[1262] = "",
		[1263] = "",
		[1264] = "",
		[1273] = "",
		[1275] = "",
		[1284] = "",
		[1285] = "",
		[1286] = "",
	},
	[1275] = {
		[1263] = "",
		[1264] = "",
		[1265] = "",
		[1274] = "",
		[1276] = "",
		[1285] = "",
		[1286] = "",
		[1287] = "",
	},
	[1276] = {
		[1264] = "",
		[1265] = "",
		[1266] = "",
		[1275] = "",
		[1277] = "",
		[1286] = "",
		[1287] = "",
		[1288] = "",
	},
	[1277] = {
		[1265] = "",
		[1266] = "",
		[1267] = "",
		[1276] = "",
		[1278] = "",
		[1287] = "",
		[1288] = "",
		[1289] = "",
	},
	[1278] = {
		[877] = "",
		[881] = "",
		[885] = "",
		[1266] = "",
		[1267] = "",
		[1277] = "",
		[1288] = "",
		[1289] = "",
	},
	[1279] = {
		[1268] = "",
		[1269] = "",
		[1280] = "",
		[1290] = "",
		[1291] = "",
	},
	[1280] = {
		[1268] = "",
		[1269] = "",
		[1270] = "",
		[1279] = "",
		[1281] = "",
		[1290] = "",
		[1291] = "",
		[1292] = "",
	},
	[1281] = {
		[1269] = "",
		[1270] = "",
		[1271] = "",
		[1280] = "",
		[1282] = "",
		[1291] = "",
		[1292] = "",
	},
	[1282] = {
		[1270] = "",
		[1271] = "",
		[1272] = "",
		[1281] = "",
		[1283] = "",
		[1294] = "",
	},
	[1283] = {
		[1271] = "",
		[1272] = "",
		[1273] = "",
		[1282] = "",
		[1284] = "",
		[1294] = "",
		[1295] = "",
	},
	[1284] = {
		[1272] = "",
		[1273] = "",
		[1274] = "",
		[1283] = "",
		[1285] = "",
		[1294] = "",
		[1295] = "",
		[1296] = "",
	},
	[1285] = {
		[1273] = "",
		[1274] = "",
		[1275] = "",
		[1284] = "",
		[1286] = "",
		[1295] = "",
		[1296] = "",
		[1297] = "",
	},
	[1286] = {
		[1274] = "",
		[1275] = "",
		[1276] = "",
		[1285] = "",
		[1287] = "",
		[1296] = "",
		[1297] = "",
		[1298] = "",
	},
	[1287] = {
		[1275] = "",
		[1276] = "",
		[1277] = "",
		[1286] = "",
		[1288] = "",
		[1297] = "",
		[1298] = "",
		[1299] = "",
	},
	[1288] = {
		[1276] = "",
		[1277] = "",
		[1278] = "",
		[1287] = "",
		[1289] = "",
		[1298] = "",
		[1299] = "",
		[1300] = "",
	},
	[1289] = {
		[881] = "",
		[885] = "",
		[889] = "",
		[1277] = "",
		[1278] = "",
		[1288] = "",
		[1299] = "",
		[1300] = "",
	},
	[1290] = {
		[1279] = "",
		[1280] = "",
		[1291] = "",
		[1301] = "",
		[1302] = "",
	},
	[1291] = {
		[1279] = "",
		[1280] = "",
		[1281] = "",
		[1290] = "",
		[1292] = "",
		[1301] = "",
		[1302] = "",
		[1303] = "",
	},
	[1292] = {
		[1280] = "",
		[1281] = "",
		[1291] = "",
		[1302] = "",
		[1303] = "",
		[1304] = "",
	},
	[1294] = {
		[1282] = "",
		[1283] = "",
		[1284] = "",
		[1295] = "",
		[1304] = "",
		[1305] = "",
		[1306] = "",
	},
	[1295] = {
		[1283] = "",
		[1284] = "",
		[1285] = "",
		[1294] = "",
		[1296] = "",
		[1305] = "",
		[1306] = "",
		[1307] = "",
	},
	[1296] = {
		[1284] = "",
		[1285] = "",
		[1286] = "",
		[1295] = "",
		[1297] = "",
		[1306] = "",
		[1307] = "",
		[1308] = "",
	},
	[1297] = {
		[1285] = "",
		[1286] = "",
		[1287] = "",
		[1296] = "",
		[1298] = "",
		[1307] = "",
		[1308] = "",
		[1309] = "",
	},
	[1298] = {
		[1286] = "",
		[1287] = "",
		[1288] = "",
		[1297] = "",
		[1299] = "",
		[1308] = "",
		[1309] = "",
		[1310] = "",
	},
	[1299] = {
		[1287] = "",
		[1288] = "",
		[1289] = "",
		[1298] = "",
		[1300] = "",
		[1309] = "",
		[1310] = "",
		[1311] = "",
	},
	[1300] = {
		[885] = "",
		[889] = "",
		[893] = "",
		[1288] = "",
		[1289] = "",
		[1299] = "",
		[1310] = "",
		[1311] = "",
	},
	[1301] = {
		[1290] = "",
		[1291] = "",
		[1302] = "",
		[1312] = "",
		[1313] = "",
	},
	[1302] = {
		[1290] = "",
		[1291] = "",
		[1292] = "",
		[1301] = "",
		[1303] = "",
		[1312] = "",
		[1313] = "",
		[1314] = "",
	},
	[1303] = {
		[1291] = "",
		[1292] = "",
		[1302] = "",
		[1304] = "",
		[1313] = "",
		[1314] = "",
		[1315] = "",
	},
	[1304] = {
		[1292] = "",
		[1294] = "",
		[1303] = "",
		[1305] = "",
		[1314] = "",
		[1315] = "",
		[1316] = "",
	},
	[1305] = {
		[1294] = "",
		[1295] = "",
		[1304] = "",
		[1306] = "",
		[1315] = "",
		[1316] = "",
		[1317] = "",
	},
	[1306] = {
		[1294] = "",
		[1295] = "",
		[1296] = "",
		[1305] = "",
		[1307] = "",
		[1316] = "",
		[1317] = "",
		[1318] = "",
	},
	[1307] = {
		[1295] = "",
		[1296] = "",
		[1297] = "",
		[1306] = "",
		[1308] = "",
		[1317] = "",
		[1318] = "",
		[1319] = "",
	},
	[1308] = {
		[1296] = "",
		[1297] = "",
		[1298] = "",
		[1307] = "",
		[1309] = "",
		[1318] = "",
		[1319] = "",
		[1320] = "",
	},
	[1309] = {
		[1297] = "",
		[1298] = "",
		[1299] = "",
		[1308] = "",
		[1310] = "",
		[1319] = "",
		[1320] = "",
		[1321] = "",
	},
	[1310] = {
		[1298] = "",
		[1299] = "",
		[1300] = "",
		[1309] = "",
		[1311] = "",
		[1320] = "",
		[1321] = "",
		[1322] = "",
	},
	[1311] = {
		[889] = "",
		[893] = "",
		[897] = "",
		[1299] = "",
		[1300] = "",
		[1310] = "",
		[1321] = "",
		[1322] = "",
	},
	[1312] = {
		[1301] = "",
		[1302] = "",
		[1313] = "",
	},
	[1313] = {
		[1301] = "",
		[1302] = "",
		[1303] = "",
		[1312] = "",
		[1314] = "",
	},
	[1314] = {
		[1302] = "",
		[1303] = "",
		[1304] = "",
		[1313] = "",
		[1315] = "",
	},
	[1315] = {
		[1303] = "",
		[1304] = "",
		[1305] = "",
		[1314] = "",
		[1316] = "",
	},
	[1316] = {
		[1304] = "",
		[1305] = "",
		[1306] = "",
		[1315] = "",
		[1317] = "",
	},
	[1317] = {
		[1305] = "",
		[1306] = "",
		[1307] = "",
		[1316] = "",
		[1318] = "",
	},
	[1318] = {
		[1306] = "",
		[1307] = "",
		[1308] = "",
		[1317] = "",
		[1319] = "",
	},
	[1319] = {
		[1307] = "",
		[1308] = "",
		[1309] = "",
		[1318] = "",
		[1320] = "",
		[2179] = "",
		[2180] = "",
		[2820] = "",
	},
	[1320] = {
		[1308] = "",
		[1309] = "",
		[1310] = "",
		[1319] = "",
		[1321] = "",
		[2179] = "",
		[2180] = "",
		[2181] = "",
	},
	[1321] = {
		[1309] = "",
		[1310] = "",
		[1311] = "",
		[1320] = "",
		[1322] = "",
		[2180] = "",
		[2181] = "",
		[2182] = "",
	},
	[1322] = {
		[893] = "",
		[897] = "",
		[901] = "",
		[1310] = "",
		[1311] = "",
		[1321] = "",
		[2181] = "",
		[2182] = "",
	},
	[1323] = {
		[1324] = "",
		[1334] = "",
		[1335] = "",
		[3607] = "",
		[3608] = "",
		[3609] = "",
	},
	[1324] = {
		[1323] = "",
		[1325] = "",
		[1334] = "",
		[1335] = "",
		[1336] = "",
	},
	[1325] = {
		[1324] = "",
		[1326] = "",
		[1335] = "",
		[1336] = "",
		[1337] = "",
	},
	[1326] = {
		[1325] = "",
		[1327] = "",
		[1336] = "",
		[1337] = "",
		[1338] = "",
	},
	[1327] = {
		[1326] = "",
		[1328] = "",
		[1337] = "",
		[1338] = "",
		[1339] = "",
	},
	[1328] = {
		[1327] = "",
		[1329] = "",
		[1338] = "",
		[1339] = "",
		[1340] = "",
	},
	[1329] = {
		[1328] = "",
		[1330] = "",
		[1339] = "",
		[1340] = "",
		[1341] = "",
	},
	[1330] = {
		[1329] = "",
		[1331] = "",
		[1340] = "",
		[1341] = "",
		[1342] = "",
	},
	[1331] = {
		[1330] = "",
		[1332] = "",
		[1341] = "",
		[1342] = "",
		[1343] = "",
	},
	[1332] = {
		[1331] = "",
		[1333] = "",
		[1342] = "",
		[1343] = "",
		[1344] = "",
	},
	[1333] = {
		[1332] = "",
		[1343] = "",
		[1344] = "",
	},
	[1334] = {
		[1323] = "",
		[1324] = "",
		[1335] = "",
		[1345] = "",
		[1346] = "",
		[3608] = "",
		[3609] = "",
		[3610] = "",
		[3611] = "",
	},
	[1335] = {
		[1323] = "",
		[1324] = "",
		[1325] = "",
		[1334] = "",
		[1336] = "",
		[1345] = "",
		[1346] = "",
		[1347] = "",
	},
	[1336] = {
		[1324] = "",
		[1325] = "",
		[1326] = "",
		[1335] = "",
		[1337] = "",
		[1346] = "",
		[1347] = "",
		[1348] = "",
	},
	[1337] = {
		[1325] = "",
		[1326] = "",
		[1327] = "",
		[1336] = "",
		[1338] = "",
		[1347] = "",
		[1348] = "",
		[1349] = "",
	},
	[1338] = {
		[1326] = "",
		[1327] = "",
		[1328] = "",
		[1337] = "",
		[1339] = "",
		[1348] = "",
		[1349] = "",
		[1350] = "",
	},
	[1339] = {
		[1327] = "",
		[1328] = "",
		[1329] = "",
		[1338] = "",
		[1340] = "",
		[1349] = "",
		[1350] = "",
		[1351] = "",
	},
	[1340] = {
		[1328] = "",
		[1329] = "",
		[1330] = "",
		[1339] = "",
		[1341] = "",
		[1350] = "",
		[1351] = "",
		[1352] = "",
	},
	[1341] = {
		[1329] = "",
		[1330] = "",
		[1331] = "",
		[1340] = "",
		[1342] = "",
		[1351] = "",
		[1352] = "",
		[1353] = "",
	},
	[1342] = {
		[1330] = "",
		[1331] = "",
		[1332] = "",
		[1341] = "",
		[1343] = "",
		[1352] = "",
		[1353] = "",
		[1354] = "",
	},
	[1343] = {
		[1331] = "",
		[1332] = "",
		[1333] = "",
		[1342] = "",
		[1344] = "",
		[1353] = "",
		[1354] = "",
		[1355] = "",
	},
	[1344] = {
		[1332] = "",
		[1333] = "",
		[1343] = "",
		[1354] = "",
		[1355] = "",
	},
	[1345] = {
		[1334] = "",
		[1335] = "",
		[1346] = "",
		[1356] = "",
		[1357] = "",
		[1442] = "Jump1",
		[3610] = "",
		[3611] = "",
		[3612] = "",
	},
	[1346] = {
		[1334] = "",
		[1335] = "",
		[1336] = "",
		[1345] = "",
		[1347] = "",
		[1356] = "",
		[1357] = "",
		[1358] = "",
	},
	[1347] = {
		[1335] = "",
		[1336] = "",
		[1337] = "",
		[1346] = "",
		[1348] = "",
		[1357] = "",
		[1358] = "",
		[1359] = "",
	},
	[1348] = {
		[1336] = "",
		[1337] = "",
		[1338] = "",
		[1347] = "",
		[1349] = "",
		[1358] = "",
		[1359] = "",
		[1360] = "",
	},
	[1349] = {
		[1337] = "",
		[1338] = "",
		[1339] = "",
		[1348] = "",
		[1350] = "",
		[1359] = "",
		[1360] = "",
		[1361] = "",
	},
	[1350] = {
		[1338] = "",
		[1339] = "",
		[1340] = "",
		[1349] = "",
		[1351] = "",
		[1360] = "",
		[1361] = "",
		[1362] = "",
	},
	[1351] = {
		[1339] = "",
		[1340] = "",
		[1341] = "",
		[1350] = "",
		[1352] = "",
		[1361] = "",
		[1362] = "",
		[1363] = "",
	},
	[1352] = {
		[1340] = "",
		[1341] = "",
		[1342] = "",
		[1351] = "",
		[1353] = "",
		[1362] = "",
		[1363] = "",
		[1364] = "",
	},
	[1353] = {
		[1341] = "",
		[1342] = "",
		[1343] = "",
		[1352] = "",
		[1354] = "",
		[1363] = "",
		[1364] = "",
		[1365] = "",
	},
	[1354] = {
		[1342] = "",
		[1343] = "",
		[1344] = "",
		[1353] = "",
		[1355] = "",
		[1364] = "",
		[1365] = "",
		[1366] = "",
	},
	[1355] = {
		[1343] = "",
		[1344] = "",
		[1354] = "",
		[1365] = "",
		[1366] = "",
	},
	[1356] = {
		[1345] = "",
		[1346] = "",
		[1357] = "",
		[1367] = "",
		[1368] = "",
		[1450] = "Jump1",
		[3611] = "",
		[3612] = "",
		[3613] = "",
		[3614] = "",
	},
	[1357] = {
		[1345] = "",
		[1346] = "",
		[1347] = "",
		[1356] = "",
		[1358] = "",
		[1367] = "",
		[1368] = "",
		[1369] = "",
	},
	[1358] = {
		[1346] = "",
		[1347] = "",
		[1348] = "",
		[1357] = "",
		[1359] = "",
		[1368] = "",
		[1369] = "",
		[1370] = "",
	},
	[1359] = {
		[1347] = "",
		[1348] = "",
		[1349] = "",
		[1358] = "",
		[1360] = "",
		[1369] = "",
		[1370] = "",
		[1371] = "",
	},
	[1360] = {
		[1348] = "",
		[1349] = "",
		[1350] = "",
		[1359] = "",
		[1361] = "",
		[1370] = "",
		[1371] = "",
		[1372] = "",
	},
	[1361] = {
		[1349] = "",
		[1350] = "",
		[1351] = "",
		[1360] = "",
		[1362] = "",
		[1371] = "",
		[1372] = "",
		[1373] = "",
	},
	[1362] = {
		[1350] = "",
		[1351] = "",
		[1352] = "",
		[1361] = "",
		[1363] = "",
		[1372] = "",
		[1373] = "",
		[1374] = "",
	},
	[1363] = {
		[1351] = "",
		[1352] = "",
		[1353] = "",
		[1362] = "",
		[1364] = "",
		[1373] = "",
		[1374] = "",
		[1375] = "",
	},
	[1364] = {
		[1352] = "",
		[1353] = "",
		[1354] = "",
		[1363] = "",
		[1365] = "",
		[1374] = "",
		[1375] = "",
		[1376] = "",
	},
	[1365] = {
		[1353] = "",
		[1354] = "",
		[1355] = "",
		[1364] = "",
		[1366] = "",
		[1375] = "",
		[1376] = "",
		[1377] = "",
	},
	[1366] = {
		[1354] = "",
		[1355] = "",
		[1365] = "",
		[1376] = "",
		[1377] = "",
	},
	[1367] = {
		[1356] = "",
		[1357] = "",
		[1368] = "",
		[1378] = "",
		[1379] = "",
		[1450] = "Jump1",
		[1458] = "Jump1",
		[3612] = "",
		[3613] = "",
		[3614] = "",
		[3615] = "",
	},
	[1368] = {
		[1356] = "",
		[1357] = "",
		[1358] = "",
		[1367] = "",
		[1369] = "",
		[1378] = "",
		[1379] = "",
		[1380] = "",
	},
	[1369] = {
		[1357] = "",
		[1358] = "",
		[1359] = "",
		[1368] = "",
		[1370] = "",
		[1379] = "",
		[1380] = "",
		[1381] = "",
	},
	[1370] = {
		[1358] = "",
		[1359] = "",
		[1360] = "",
		[1369] = "",
		[1371] = "",
		[1380] = "",
		[1381] = "",
		[1382] = "",
	},
	[1371] = {
		[1359] = "",
		[1360] = "",
		[1361] = "",
		[1370] = "",
		[1372] = "",
		[1381] = "",
		[1382] = "",
		[1383] = "",
	},
	[1372] = {
		[1360] = "",
		[1361] = "",
		[1362] = "",
		[1371] = "",
		[1373] = "",
		[1382] = "",
		[1383] = "",
		[1384] = "",
	},
	[1373] = {
		[1361] = "",
		[1362] = "",
		[1363] = "",
		[1372] = "",
		[1374] = "",
		[1383] = "",
		[1384] = "",
		[1385] = "",
	},
	[1374] = {
		[1362] = "",
		[1363] = "",
		[1364] = "",
		[1373] = "",
		[1375] = "",
		[1384] = "",
		[1385] = "",
		[1386] = "",
	},
	[1375] = {
		[1363] = "",
		[1364] = "",
		[1365] = "",
		[1374] = "",
		[1376] = "",
		[1385] = "",
		[1386] = "",
		[1387] = "",
	},
	[1376] = {
		[1364] = "",
		[1365] = "",
		[1366] = "",
		[1375] = "",
		[1377] = "",
		[1386] = "",
		[1387] = "",
		[1388] = "",
	},
	[1377] = {
		[1365] = "",
		[1366] = "",
		[1376] = "",
		[1387] = "",
		[1388] = "",
	},
	[1378] = {
		[1367] = "",
		[1368] = "",
		[1379] = "",
		[1389] = "",
		[1390] = "",
		[1458] = "Jump1",
		[1466] = "Jump1",
		[3614] = "",
		[3615] = "",
		[3616] = "",
		[3617] = "",
	},
	[1379] = {
		[1367] = "",
		[1368] = "",
		[1369] = "",
		[1378] = "",
		[1380] = "",
		[1389] = "",
		[1390] = "",
		[1391] = "",
	},
	[1380] = {
		[1368] = "",
		[1369] = "",
		[1370] = "",
		[1379] = "",
		[1381] = "",
		[1390] = "",
		[1391] = "",
		[1392] = "",
	},
	[1381] = {
		[1369] = "",
		[1370] = "",
		[1371] = "",
		[1380] = "",
		[1382] = "",
		[1391] = "",
		[1392] = "",
		[1393] = "",
	},
	[1382] = {
		[1370] = "",
		[1371] = "",
		[1372] = "",
		[1381] = "",
		[1383] = "",
		[1392] = "",
		[1393] = "",
		[1394] = "",
	},
	[1383] = {
		[1371] = "",
		[1372] = "",
		[1373] = "",
		[1382] = "",
		[1384] = "",
		[1393] = "",
		[1394] = "",
		[1395] = "",
	},
	[1384] = {
		[1372] = "",
		[1373] = "",
		[1374] = "",
		[1383] = "",
		[1385] = "",
		[1394] = "",
		[1395] = "",
		[1396] = "",
	},
	[1385] = {
		[1373] = "",
		[1374] = "",
		[1375] = "",
		[1384] = "",
		[1386] = "",
		[1395] = "",
		[1396] = "",
		[1397] = "",
	},
	[1386] = {
		[1374] = "",
		[1375] = "",
		[1376] = "",
		[1385] = "",
		[1387] = "",
		[1396] = "",
		[1397] = "",
		[1398] = "",
	},
	[1387] = {
		[1375] = "",
		[1376] = "",
		[1377] = "",
		[1386] = "",
		[1388] = "",
		[1397] = "",
		[1398] = "",
		[1399] = "",
	},
	[1388] = {
		[1376] = "",
		[1377] = "",
		[1387] = "",
		[1398] = "",
		[1399] = "",
	},
	[1389] = {
		[1378] = "",
		[1379] = "",
		[1390] = "",
		[1400] = "",
		[1401] = "",
		[1466] = "Jump1",
		[1474] = "Jump1",
		[3615] = "",
		[3616] = "",
		[3617] = "",
		[3618] = "",
	},
	[1390] = {
		[1378] = "",
		[1379] = "",
		[1380] = "",
		[1389] = "",
		[1391] = "",
		[1400] = "",
		[1401] = "",
		[1402] = "",
		[3551] = "",
	},
	[1391] = {
		[1379] = "",
		[1380] = "",
		[1381] = "",
		[1390] = "",
		[1392] = "",
		[1401] = "",
		[1402] = "",
		[1403] = "",
		[3550] = "",
		[3551] = "",
	},
	[1392] = {
		[1380] = "",
		[1381] = "",
		[1382] = "",
		[1391] = "",
		[1393] = "",
		[1402] = "",
		[1403] = "",
		[1404] = "",
		[3549] = "",
		[3550] = "",
		[3551] = "",
	},
	[1393] = {
		[1381] = "",
		[1382] = "",
		[1383] = "",
		[1392] = "",
		[1394] = "",
		[1403] = "",
		[1404] = "",
		[1405] = "",
		[3547] = "",
		[3548] = "",
		[3549] = "",
		[3550] = "",
		[3551] = "",
	},
	[1394] = {
		[1382] = "",
		[1383] = "",
		[1384] = "",
		[1393] = "",
		[1395] = "",
		[1404] = "",
		[1405] = "",
		[1406] = "",
		[3546] = "",
		[3547] = "",
		[3548] = "",
		[3549] = "",
	},
	[1395] = {
		[1383] = "",
		[1384] = "",
		[1385] = "",
		[1394] = "",
		[1396] = "",
		[1405] = "",
		[1406] = "",
		[1407] = "",
		[3545] = "",
		[3546] = "",
		[3547] = "",
		[3548] = "",
	},
	[1396] = {
		[1384] = "",
		[1385] = "",
		[1386] = "",
		[1395] = "",
		[1397] = "",
		[1406] = "",
		[1407] = "",
		[1408] = "",
		[3544] = "",
		[3545] = "",
		[3546] = "",
		[3547] = "",
	},
	[1397] = {
		[1385] = "",
		[1386] = "",
		[1387] = "",
		[1396] = "",
		[1398] = "",
		[1407] = "",
		[1408] = "",
		[1409] = "",
		[3542] = "",
		[3543] = "",
		[3544] = "",
	},
	[1398] = {
		[1386] = "",
		[1387] = "",
		[1388] = "",
		[1397] = "",
		[1399] = "",
		[1408] = "",
		[1409] = "",
		[1410] = "",
		[3541] = "",
		[3542] = "",
	},
	[1399] = {
		[1387] = "",
		[1388] = "",
		[1398] = "",
		[1409] = "",
		[1410] = "",
	},
	[1400] = {
		[1389] = "",
		[1390] = "",
		[1401] = "",
		[2152] = "",
		[2153] = "",
		[2158] = "",
		[3533] = "",
		[3534] = "",
		[3535] = "",
		[3617] = "",
		[3618] = "",
	},
	[1401] = {
		[1389] = "",
		[1390] = "",
		[1391] = "",
		[1400] = "",
		[1402] = "",
		[2152] = "",
		[2153] = "",
		[3533] = "",
		[3534] = "",
		[3535] = "",
		[3536] = "",
	},
	[1402] = {
		[1390] = "",
		[1391] = "",
		[1392] = "",
		[1401] = "",
		[1403] = "",
		[2153] = "",
		[3531] = "",
		[3536] = "",
		[3537] = "",
		[3563] = "",
	},
	[1403] = {
		[1391] = "",
		[1392] = "",
		[1393] = "",
		[1402] = "",
		[1404] = "",
		[3524] = "",
		[3561] = "",
		[3562] = "",
		[3563] = "",
	},
	[1404] = {
		[1392] = "",
		[1393] = "",
		[1394] = "",
		[1403] = "",
		[1405] = "",
		[3560] = "",
		[3561] = "",
		[3562] = "",
	},
	[1405] = {
		[1393] = "",
		[1394] = "",
		[1395] = "",
		[1404] = "",
		[1406] = "",
		[3559] = "",
		[3560] = "",
		[3561] = "",
	},
	[1406] = {
		[1394] = "",
		[1395] = "",
		[1396] = "",
		[1405] = "",
		[1407] = "",
		[3558] = "",
		[3559] = "",
		[3560] = "",
	},
	[1407] = {
		[1395] = "",
		[1396] = "",
		[1397] = "",
		[1406] = "",
		[1408] = "",
		[3558] = "",
		[3559] = "",
	},
	[1408] = {
		[1396] = "",
		[1397] = "",
		[1398] = "",
		[1407] = "",
		[1409] = "",
		[3556] = "",
		[3558] = "",
	},
	[1409] = {
		[1397] = "",
		[1398] = "",
		[1399] = "",
		[1408] = "",
		[1410] = "",
		[3557] = "",
		[3566] = "",
	},
	[1410] = {
		[1398] = "",
		[1399] = "",
		[1409] = "",
		[3554] = "",
		[3555] = "",
		[3565] = "",
	},
	[1411] = {
		[1412] = "",
		[1419] = "",
		[1420] = "",
	},
	[1412] = {
		[1411] = "",
		[1413] = "",
		[1419] = "",
		[1420] = "",
		[1421] = "",
	},
	[1413] = {
		[1412] = "",
		[1414] = "",
		[1420] = "",
		[1421] = "",
		[1422] = "",
	},
	[1414] = {
		[1413] = "",
		[1415] = "",
		[1421] = "",
		[1422] = "",
		[1423] = "",
	},
	[1415] = {
		[1414] = "",
		[1416] = "",
		[1422] = "",
		[1423] = "",
		[1424] = "",
	},
	[1416] = {
		[1415] = "",
		[1417] = "",
		[1423] = "",
		[1424] = "",
		[1425] = "",
	},
	[1417] = {
		[1416] = "",
		[1418] = "",
		[1424] = "",
		[1425] = "",
		[1426] = "",
	},
	[1418] = {
		[1323] = "",
		[1417] = "",
		[1425] = "",
		[1426] = "",
	},
	[1419] = {
		[1411] = "",
		[1412] = "",
		[1420] = "",
		[1427] = "",
		[1428] = "",
	},
	[1420] = {
		[1411] = "",
		[1412] = "",
		[1413] = "",
		[1419] = "",
		[1421] = "",
		[1427] = "",
		[1428] = "",
		[1429] = "",
	},
	[1421] = {
		[1412] = "",
		[1413] = "",
		[1414] = "",
		[1420] = "",
		[1422] = "",
		[1428] = "",
		[1429] = "",
		[1430] = "",
	},
	[1422] = {
		[1413] = "",
		[1414] = "",
		[1415] = "",
		[1421] = "",
		[1423] = "",
		[1429] = "",
		[1430] = "",
		[1431] = "",
	},
	[1423] = {
		[1414] = "",
		[1415] = "",
		[1416] = "",
		[1422] = "",
		[1424] = "",
		[1430] = "",
		[1431] = "",
		[1432] = "",
	},
	[1424] = {
		[1415] = "",
		[1416] = "",
		[1417] = "",
		[1423] = "",
		[1425] = "",
		[1431] = "",
		[1432] = "",
		[1433] = "",
	},
	[1425] = {
		[1416] = "",
		[1417] = "",
		[1418] = "",
		[1424] = "",
		[1426] = "",
		[1432] = "",
		[1433] = "",
		[1434] = "",
	},
	[1426] = {
		[1323] = "",
		[1334] = "",
		[1417] = "",
		[1418] = "",
		[1425] = "",
		[1433] = "",
		[1434] = "",
	},
	[1427] = {
		[1419] = "",
		[1420] = "",
		[1428] = "",
		[1435] = "",
	},
	[1428] = {
		[1419] = "",
		[1420] = "",
		[1421] = "",
		[1427] = "",
		[1429] = "",
		[1435] = "",
		[1437] = "",
	},
	[1429] = {
		[1420] = "",
		[1421] = "",
		[1422] = "",
		[1428] = "",
		[1430] = "",
		[1437] = "",
		[1438] = "",
	},
	[1430] = {
		[1421] = "",
		[1422] = "",
		[1423] = "",
		[1429] = "",
		[1431] = "",
		[1437] = "",
		[1438] = "",
		[1439] = "",
	},
	[1431] = {
		[1422] = "",
		[1423] = "",
		[1424] = "",
		[1430] = "",
		[1432] = "",
		[1438] = "",
		[1439] = "",
	},
	[1432] = {
		[1423] = "",
		[1424] = "",
		[1425] = "",
		[1431] = "",
		[1433] = "",
		[1439] = "",
	},
	[1433] = {
		[1424] = "",
		[1425] = "",
		[1426] = "",
		[1432] = "",
		[1434] = "",
		[1442] = "",
	},
	[1434] = {
		[1323] = "",
		[1334] = "",
		[1345] = "",
		[1425] = "",
		[1426] = "",
		[1433] = "",
		[1442] = "",
	},
	[1435] = {
		[1427] = "",
		[1428] = "",
		[1443] = "",
		[1444] = "",
	},
	[1437] = {
		[1428] = "",
		[1429] = "",
		[1430] = "",
		[1438] = "",
		[1444] = "",
		[1445] = "",
		[3606] = "",
	},
	[1438] = {
		[1429] = "",
		[1430] = "",
		[1431] = "",
		[1437] = "",
		[1439] = "",
		[1445] = "",
		[3606] = "",
	},
	[1439] = {
		[1430] = "",
		[1431] = "",
		[1432] = "",
		[1438] = "",
		[1448] = "",
		[3606] = "",
	},
	[1442] = {
		[1334] = "",
		[1345] = "",
		[1356] = "",
		[1433] = "",
		[1434] = "",
		[1449] = "",
		[1450] = "",
	},
	[1443] = {
		[1435] = "",
		[1444] = "",
		[1451] = "",
		[1452] = "",
	},
	[1444] = {
		[1435] = "",
		[1437] = "",
		[1443] = "",
		[1445] = "",
		[1451] = "",
		[1452] = "",
		[1453] = "",
	},
	[1445] = {
		[1437] = "",
		[1438] = "",
		[1444] = "",
		[1452] = "",
		[1453] = "",
		[3606] = "",
	},
	[1448] = {
		[1439] = "",
		[1449] = "",
		[1456] = "",
		[1457] = "",
		[3606] = "",
	},
	[1449] = {
		[1442] = "",
		[1448] = "",
		[1450] = "",
		[1456] = "",
		[1457] = "",
		[1458] = "",
	},
	[1450] = {
		[1345] = "",
		[1356] = "",
		[1367] = "",
		[1442] = "",
		[1449] = "",
		[1457] = "",
		[1458] = "",
	},
	[1451] = {
		[1443] = "",
		[1444] = "",
		[1452] = "",
		[1459] = "",
		[1460] = "",
	},
	[1452] = {
		[1443] = "",
		[1444] = "",
		[1445] = "",
		[1451] = "",
		[1453] = "",
		[1459] = "",
		[1460] = "",
		[1461] = "",
	},
	[1453] = {
		[1444] = "",
		[1445] = "",
		[1452] = "",
		[1460] = "",
		[1461] = "",
		[1462] = "",
		[3606] = "",
	},
	[1456] = {
		[1448] = "",
		[1449] = "",
		[1457] = "",
		[1463] = "",
		[1464] = "",
		[1465] = "",
		[3606] = "",
	},
	[1457] = {
		[1448] = "",
		[1449] = "",
		[1450] = "",
		[1456] = "",
		[1458] = "",
		[1464] = "",
		[1465] = "",
		[1466] = "",
	},
	[1458] = {
		[1356] = "",
		[1367] = "",
		[1378] = "",
		[1449] = "",
		[1450] = "",
		[1457] = "",
		[1465] = "",
		[1466] = "",
	},
	[1459] = {
		[1451] = "",
		[1452] = "",
		[1460] = "",
		[1467] = "",
		[1468] = "",
	},
	[1460] = {
		[1451] = "",
		[1452] = "",
		[1453] = "",
		[1459] = "",
		[1461] = "",
		[1467] = "",
		[1468] = "",
		[1469] = "",
	},
	[1461] = {
		[1452] = "",
		[1453] = "",
		[1460] = "",
		[1462] = "",
		[1468] = "",
		[1469] = "",
		[1470] = "",
		[3606] = "",
	},
	[1462] = {
		[1453] = "",
		[1461] = "",
		[1463] = "",
		[1469] = "",
		[1470] = "",
		[1471] = "",
		[3606] = "",
	},
	[1463] = {
		[1456] = "",
		[1462] = "",
		[1464] = "",
		[1470] = "",
		[1471] = "",
		[1472] = "",
		[3606] = "",
	},
	[1464] = {
		[1456] = "",
		[1457] = "",
		[1463] = "",
		[1465] = "",
		[1471] = "",
		[1472] = "",
		[1473] = "",
		[3606] = "",
	},
	[1465] = {
		[1456] = "",
		[1457] = "",
		[1458] = "",
		[1464] = "",
		[1466] = "",
		[1472] = "",
		[1473] = "",
		[1474] = "",
	},
	[1466] = {
		[1367] = "",
		[1378] = "",
		[1389] = "",
		[1457] = "",
		[1458] = "",
		[1465] = "",
		[1473] = "",
		[1474] = "",
	},
	[1467] = {
		[1459] = "",
		[1460] = "",
		[1468] = "",
		[1475] = "",
		[1476] = "",
	},
	[1468] = {
		[1459] = "",
		[1460] = "",
		[1461] = "",
		[1467] = "",
		[1469] = "",
		[1475] = "",
		[1476] = "",
		[1477] = "",
	},
	[1469] = {
		[1460] = "",
		[1461] = "",
		[1462] = "",
		[1468] = "",
		[1470] = "",
		[1476] = "",
		[1477] = "",
		[1478] = "",
	},
	[1470] = {
		[1461] = "",
		[1462] = "",
		[1463] = "",
		[1469] = "",
		[1471] = "",
		[1477] = "",
		[1478] = "",
		[1479] = "",
	},
	[1471] = {
		[1462] = "",
		[1463] = "",
		[1464] = "",
		[1470] = "",
		[1472] = "",
		[1478] = "",
		[1479] = "",
		[1480] = "",
	},
	[1472] = {
		[1463] = "",
		[1464] = "",
		[1465] = "",
		[1471] = "",
		[1473] = "",
		[1479] = "",
		[1480] = "",
		[1481] = "",
	},
	[1473] = {
		[1464] = "",
		[1465] = "",
		[1466] = "",
		[1472] = "",
		[1474] = "",
		[1480] = "",
		[1481] = "",
		[1482] = "",
	},
	[1474] = {
		[1378] = "",
		[1389] = "",
		[1400] = "",
		[1465] = "",
		[1466] = "",
		[1473] = "",
		[1481] = "",
		[1482] = "",
	},
	[1475] = {
		[1467] = "",
		[1468] = "",
		[1476] = "",
		[3472] = "",
		[3631] = "",
		[3632] = "",
	},
	[1476] = {
		[1467] = "",
		[1468] = "",
		[1469] = "",
		[1475] = "",
		[1477] = "",
		[2103] = "",
		[3472] = "",
	},
	[1477] = {
		[1468] = "",
		[1469] = "",
		[1470] = "",
		[1476] = "",
		[1478] = "",
		[2103] = "",
		[2105] = "",
		[2106] = "",
		[3468] = "",
		[3472] = "",
	},
	[1478] = {
		[1469] = "",
		[1470] = "",
		[1471] = "",
		[1477] = "",
		[1479] = "",
		[2103] = "",
		[2105] = "",
		[2106] = "",
		[2107] = "",
		[3468] = "",
		[3472] = "",
	},
	[1479] = {
		[1470] = "",
		[1471] = "",
		[1472] = "",
		[1478] = "",
		[1480] = "",
		[2103] = "",
		[2105] = "",
		[2106] = "",
		[2107] = "",
		[2148] = "",
		[2149] = "",
		[3468] = "",
		[3472] = "",
	},
	[1480] = {
		[1471] = "",
		[1472] = "",
		[1473] = "",
		[1479] = "",
		[1481] = "",
		[2106] = "",
		[2148] = "",
		[2149] = "",
		[2153] = "",
		[2158] = "",
		[3468] = "",
	},
	[1481] = {
		[1472] = "",
		[1473] = "",
		[1474] = "",
		[1480] = "",
		[1482] = "",
		[2107] = "",
		[2152] = "",
		[2153] = "",
		[2154] = "",
		[2156] = "",
		[2158] = "",
	},
	[1482] = {
		[1389] = "",
		[1400] = "",
		[1473] = "",
		[1474] = "",
		[1481] = "",
		[2107] = "",
		[2153] = "",
		[2154] = "",
		[2155] = "",
		[2156] = "",
		[2158] = "",
		[2159] = "",
	},
	[1483] = {
		[1484] = "",
		[1486] = "",
		[1487] = "",
	},
	[1484] = {
		[400] = "",
		[1483] = "",
		[1485] = "",
		[1486] = "",
		[1487] = "",
		[1488] = "",
	},
	[1485] = {
		[400] = "",
		[401] = "",
		[412] = "",
		[1484] = "",
		[1487] = "",
		[1488] = "",
	},
	[1486] = {
		[1483] = "",
		[1484] = "",
		[1487] = "",
		[1489] = "",
		[1490] = "",
	},
	[1487] = {
		[1483] = "",
		[1484] = "",
		[1485] = "",
		[1486] = "",
		[1488] = "",
		[1489] = "",
		[1490] = "",
		[1491] = "",
	},
	[1488] = {
		[400] = "",
		[412] = "",
		[424] = "",
		[1484] = "",
		[1485] = "",
		[1487] = "",
		[1490] = "",
		[1491] = "",
	},
	[1489] = {
		[1486] = "",
		[1487] = "",
		[1490] = "",
		[1492] = "",
		[1493] = "",
	},
	[1490] = {
		[1486] = "",
		[1487] = "",
		[1488] = "",
		[1489] = "",
		[1491] = "",
		[1492] = "",
		[1493] = "",
		[1494] = "",
	},
	[1491] = {
		[412] = "",
		[424] = "",
		[436] = "",
		[1487] = "",
		[1488] = "",
		[1490] = "",
		[1493] = "",
		[1494] = "",
	},
	[1492] = {
		[1489] = "",
		[1490] = "",
		[1493] = "",
		[1495] = "",
		[1496] = "",
	},
	[1493] = {
		[1489] = "",
		[1490] = "",
		[1491] = "",
		[1492] = "",
		[1494] = "",
		[1495] = "",
		[1496] = "",
		[1497] = "",
	},
	[1494] = {
		[424] = "",
		[436] = "",
		[448] = "",
		[1490] = "",
		[1491] = "",
		[1493] = "",
		[1496] = "",
		[1497] = "",
	},
	[1495] = {
		[1492] = "",
		[1493] = "",
		[1496] = "",
		[1498] = "",
		[1499] = "",
	},
	[1496] = {
		[1492] = "",
		[1493] = "",
		[1494] = "",
		[1495] = "",
		[1497] = "",
		[1498] = "",
		[1499] = "",
		[1500] = "",
	},
	[1497] = {
		[436] = "",
		[448] = "",
		[460] = "",
		[1493] = "",
		[1494] = "",
		[1496] = "",
		[1499] = "",
		[1500] = "",
	},
	[1498] = {
		[1495] = "",
		[1496] = "",
		[1499] = "",
		[1501] = "",
		[1502] = "",
	},
	[1499] = {
		[1495] = "",
		[1496] = "",
		[1497] = "",
		[1498] = "",
		[1500] = "",
		[1501] = "",
		[1502] = "",
		[1503] = "",
	},
	[1500] = {
		[448] = "",
		[460] = "",
		[472] = "",
		[1496] = "",
		[1497] = "",
		[1499] = "",
		[1502] = "",
		[1503] = "",
	},
	[1501] = {
		[1498] = "",
		[1499] = "",
		[1502] = "",
		[1504] = "",
		[1505] = "",
	},
	[1502] = {
		[1498] = "",
		[1499] = "",
		[1500] = "",
		[1501] = "",
		[1503] = "",
		[1504] = "",
		[1505] = "",
		[1506] = "",
	},
	[1503] = {
		[460] = "",
		[472] = "",
		[484] = "",
		[1499] = "",
		[1500] = "",
		[1502] = "",
		[1505] = "",
		[1506] = "",
	},
	[1504] = {
		[1501] = "",
		[1502] = "",
		[1505] = "",
		[1507] = "",
		[1508] = "",
	},
	[1505] = {
		[1501] = "",
		[1502] = "",
		[1503] = "",
		[1504] = "",
		[1506] = "",
		[1507] = "",
		[1508] = "",
		[1509] = "",
	},
	[1506] = {
		[472] = "",
		[484] = "",
		[496] = "",
		[1502] = "",
		[1503] = "",
		[1505] = "",
		[1508] = "",
		[1509] = "",
	},
	[1507] = {
		[1504] = "",
		[1505] = "",
		[1508] = "",
		[1510] = "",
		[1511] = "",
	},
	[1508] = {
		[1504] = "",
		[1505] = "",
		[1506] = "",
		[1507] = "",
		[1509] = "",
		[1510] = "",
		[1511] = "",
		[1512] = "",
	},
	[1509] = {
		[484] = "",
		[496] = "",
		[1505] = "",
		[1506] = "",
		[1508] = "",
		[1511] = "",
		[1512] = "",
	},
	[1510] = {
		[1507] = "",
		[1508] = "",
		[1511] = "",
		[1513] = "",
		[1514] = "",
	},
	[1511] = {
		[1507] = "",
		[1508] = "",
		[1509] = "",
		[1510] = "",
		[1512] = "",
		[1513] = "",
		[1514] = "",
		[1515] = "",
	},
	[1512] = {
		[496] = "",
		[520] = "",
		[1508] = "",
		[1509] = "",
		[1511] = "",
		[1514] = "",
		[1515] = "",
	},
	[1513] = {
		[1510] = "",
		[1511] = "",
		[1514] = "",
	},
	[1514] = {
		[520] = "",
		[1510] = "",
		[1511] = "",
		[1512] = "",
		[1513] = "",
		[1515] = "",
		[3167] = "",
	},
	[1515] = {
		[520] = "",
		[532] = "",
		[1511] = "",
		[1512] = "",
		[1514] = "",
		[3167] = "",
	},
	[1517] = {
		[1518] = "",
		[1526] = "",
		[1527] = "",
		[1528] = "",
	},
	[1518] = {
		[1517] = "",
		[1519] = "",
		[1527] = "",
		[1528] = "",
		[1529] = "",
	},
	[1519] = {
		[1518] = "",
		[1520] = "",
		[1528] = "",
		[1529] = "",
		[1530] = "",
	},
	[1520] = {
		[1519] = "",
		[1521] = "",
		[1529] = "",
		[1530] = "",
		[1531] = "",
		[3193] = "",
		[3194] = "",
	},
	[1521] = {
		[1520] = "",
		[1522] = "",
		[1530] = "",
		[1531] = "",
		[1532] = "",
		[3193] = "",
		[3194] = "",
	},
	[1522] = {
		[1521] = "",
		[1523] = "",
		[1531] = "",
		[1532] = "",
		[1533] = "",
	},
	[1523] = {
		[1522] = "",
		[1532] = "",
		[1533] = "",
		[1534] = "",
	},
	[1526] = {
		[1517] = "",
		[1527] = "",
		[1536] = "",
		[1537] = "",
	},
	[1527] = {
		[1517] = "",
		[1518] = "",
		[1526] = "",
		[1528] = "",
		[1536] = "",
		[1537] = "",
		[1538] = "",
	},
	[1528] = {
		[1517] = "",
		[1518] = "",
		[1519] = "",
		[1527] = "",
		[1529] = "",
		[1537] = "",
		[1538] = "",
		[1539] = "",
	},
	[1529] = {
		[1518] = "",
		[1519] = "",
		[1520] = "",
		[1528] = "",
		[1530] = "",
		[1538] = "",
		[1539] = "",
		[1540] = "",
	},
	[1530] = {
		[1519] = "",
		[1520] = "",
		[1521] = "",
		[1529] = "",
		[1531] = "",
		[1539] = "",
		[1540] = "",
		[1541] = "",
	},
	[1531] = {
		[1520] = "",
		[1521] = "",
		[1522] = "",
		[1530] = "",
		[1532] = "",
		[1540] = "",
		[1541] = "",
		[1542] = "",
	},
	[1532] = {
		[1521] = "",
		[1522] = "",
		[1523] = "",
		[1531] = "",
		[1533] = "",
		[1541] = "",
		[1542] = "",
		[1543] = "",
	},
	[1533] = {
		[1522] = "",
		[1523] = "",
		[1532] = "",
		[1534] = "",
		[1542] = "",
		[1543] = "",
		[1544] = "",
	},
	[1534] = {
		[1523] = "",
		[1533] = "",
		[1543] = "",
		[1544] = "",
		[1545] = "",
	},
	[1536] = {
		[1526] = "",
		[1527] = "",
		[1537] = "",
		[1546] = "",
		[1547] = "",
	},
	[1537] = {
		[1526] = "",
		[1527] = "",
		[1528] = "",
		[1536] = "",
		[1538] = "",
		[1546] = "",
		[1547] = "",
		[1548] = "",
	},
	[1538] = {
		[1527] = "",
		[1528] = "",
		[1529] = "",
		[1537] = "",
		[1539] = "",
		[1547] = "",
		[1548] = "",
		[1549] = "",
	},
	[1539] = {
		[1528] = "",
		[1529] = "",
		[1530] = "",
		[1538] = "",
		[1540] = "",
		[1548] = "",
		[1549] = "",
		[1550] = "",
	},
	[1540] = {
		[1529] = "",
		[1530] = "",
		[1531] = "",
		[1539] = "",
		[1541] = "",
		[1549] = "",
		[1550] = "",
		[1551] = "",
	},
	[1541] = {
		[1530] = "",
		[1531] = "",
		[1532] = "",
		[1540] = "",
		[1542] = "",
		[1550] = "",
		[1551] = "",
		[1552] = "",
	},
	[1542] = {
		[1531] = "",
		[1532] = "",
		[1533] = "",
		[1541] = "",
		[1543] = "",
		[1551] = "",
		[1552] = "",
		[1553] = "",
	},
	[1543] = {
		[1532] = "",
		[1533] = "",
		[1534] = "",
		[1542] = "",
		[1544] = "",
		[1552] = "",
		[1553] = "",
		[1554] = "",
	},
	[1544] = {
		[1533] = "",
		[1534] = "",
		[1543] = "",
		[1545] = "",
		[1553] = "",
		[1554] = "",
		[1555] = "",
	},
	[1545] = {
		[1534] = "",
		[1544] = "",
		[1554] = "",
		[1555] = "",
	},
	[1546] = {
		[1536] = "",
		[1537] = "",
		[1547] = "",
		[1556] = "",
		[1557] = "",
	},
	[1547] = {
		[1536] = "",
		[1537] = "",
		[1538] = "",
		[1546] = "",
		[1548] = "",
		[1556] = "",
		[1557] = "",
		[1558] = "",
	},
	[1548] = {
		[1537] = "",
		[1538] = "",
		[1539] = "",
		[1547] = "",
		[1549] = "",
		[1557] = "",
		[1558] = "",
		[1559] = "",
	},
	[1549] = {
		[1538] = "",
		[1539] = "",
		[1540] = "",
		[1548] = "",
		[1550] = "",
		[1558] = "",
		[1559] = "",
		[1560] = "",
	},
	[1550] = {
		[1539] = "",
		[1540] = "",
		[1541] = "",
		[1549] = "",
		[1551] = "",
		[1559] = "",
		[1560] = "",
		[1561] = "",
	},
	[1551] = {
		[1540] = "",
		[1541] = "",
		[1542] = "",
		[1550] = "",
		[1552] = "",
		[1560] = "",
		[1561] = "",
		[1562] = "",
	},
	[1552] = {
		[1541] = "",
		[1542] = "",
		[1543] = "",
		[1551] = "",
		[1553] = "",
		[1561] = "",
		[1562] = "",
		[1563] = "",
	},
	[1553] = {
		[1542] = "",
		[1543] = "",
		[1544] = "",
		[1552] = "",
		[1554] = "",
		[1562] = "",
		[1563] = "",
		[1564] = "",
	},
	[1554] = {
		[1543] = "",
		[1544] = "",
		[1545] = "",
		[1553] = "",
		[1555] = "",
		[1563] = "",
		[1564] = "",
		[1565] = "",
	},
	[1555] = {
		[1544] = "",
		[1545] = "",
		[1554] = "",
		[1564] = "",
		[1565] = "",
	},
	[1556] = {
		[410] = "",
		[411] = "",
		[423] = "",
		[1546] = "",
		[1547] = "",
		[1557] = "",
		[3195] = "",
	},
	[1557] = {
		[411] = "",
		[1546] = "",
		[1547] = "",
		[1548] = "",
		[1556] = "",
		[1558] = "",
		[3195] = "",
	},
	[1558] = {
		[1547] = "",
		[1548] = "",
		[1549] = "",
		[1557] = "",
		[1559] = "",
	},
	[1559] = {
		[1548] = "",
		[1549] = "",
		[1550] = "",
		[1558] = "",
		[1560] = "",
	},
	[1560] = {
		[1549] = "",
		[1550] = "",
		[1551] = "",
		[1559] = "",
		[1561] = "",
	},
	[1561] = {
		[1550] = "",
		[1551] = "",
		[1552] = "",
		[1560] = "",
		[1562] = "",
	},
	[1562] = {
		[1551] = "",
		[1552] = "",
		[1553] = "",
		[1561] = "",
		[1563] = "",
	},
	[1563] = {
		[1552] = "",
		[1553] = "",
		[1554] = "",
		[1562] = "",
		[1564] = "",
	},
	[1564] = {
		[1553] = "",
		[1554] = "",
		[1555] = "",
		[1563] = "",
		[1565] = "",
	},
	[1565] = {
		[1554] = "",
		[1555] = "",
		[1564] = "",
	},
	[1566] = {
		[1567] = "",
		[1569] = "",
		[1570] = "",
	},
	[1567] = {
		[1566] = "",
		[1568] = "",
		[1569] = "",
		[1570] = "",
		[1571] = "",
	},
	[1568] = {
		[1567] = "",
		[1570] = "",
		[1571] = "",
	},
	[1569] = {
		[1566] = "",
		[1567] = "",
		[1570] = "",
		[1573] = "",
		[3145] = "",
	},
	[1570] = {
		[1566] = "",
		[1567] = "",
		[1568] = "",
		[1569] = "",
		[1571] = "",
		[1573] = "",
		[1574] = "",
	},
	[1571] = {
		[1567] = "",
		[1568] = "",
		[1570] = "",
		[1573] = "",
		[1574] = "",
	},
	[1573] = {
		[1569] = "",
		[1570] = "",
		[1571] = "",
		[1574] = "",
		[1576] = "",
		[1577] = "",
		[3145] = "",
	},
	[1574] = {
		[1570] = "",
		[1571] = "",
		[1573] = "",
		[1576] = "",
		[1577] = "",
	},
	[1576] = {
		[1573] = "",
		[1574] = "",
		[1577] = "",
		[1580] = "",
		[3145] = "",
		[3146] = "",
		[3149] = "Jump",
	},
	[1577] = {
		[1573] = "",
		[1574] = "",
		[1576] = "",
		[1580] = "",
	},
	[1580] = {
		[1576] = "",
		[1577] = "",
		[1583] = "",
		[3146] = "",
	},
	[1583] = {
		[1580] = "",
		[1585] = "",
		[1586] = "",
		[3144] = "",
		[3146] = "",
		[3151] = "Jump",
	},
	[1585] = {
		[1583] = "",
		[1586] = "",
		[1587] = "",
		[1588] = "",
		[1589] = "",
		[3143] = "",
		[3144] = "",
	},
	[1586] = {
		[410] = "",
		[1583] = "",
		[1585] = "",
		[1588] = "",
		[1589] = "",
	},
	[1587] = {
		[407] = "",
		[408] = "",
		[409] = "",
		[1585] = "",
		[1588] = "",
		[3143] = "",
	},
	[1588] = {
		[408] = "",
		[409] = "",
		[410] = "",
		[1585] = "",
		[1586] = "",
		[1587] = "",
		[1589] = "",
	},
	[1589] = {
		[409] = "",
		[410] = "",
		[411] = "",
		[1585] = "",
		[1586] = "",
		[1588] = "",
	},
	[1590] = {
		[1591] = "",
		[1592] = "",
		[1593] = "",
	},
	[1591] = {
		[1566] = "",
		[1590] = "",
		[1592] = "",
		[1593] = "",
	},
	[1592] = {
		[1590] = "",
		[1591] = "",
		[1593] = "",
		[1594] = "",
		[1595] = "",
	},
	[1593] = {
		[1569] = "",
		[1590] = "",
		[1591] = "",
		[1592] = "",
		[1594] = "",
		[1595] = "",
	},
	[1594] = {
		[1592] = "",
		[1593] = "",
		[1595] = "",
		[1596] = "",
		[1597] = "",
	},
	[1595] = {
		[1592] = "",
		[1593] = "",
		[1594] = "",
		[1596] = "",
		[1597] = "",
	},
	[1596] = {
		[1594] = "",
		[1595] = "",
		[1597] = "",
		[1598] = "",
		[1599] = "",
	},
	[1597] = {
		[1594] = "",
		[1595] = "",
		[1596] = "",
		[1598] = "",
		[1599] = "",
		[3150] = "",
	},
	[1598] = {
		[1596] = "",
		[1597] = "",
		[1599] = "",
		[1600] = "",
		[1601] = "",
	},
	[1599] = {
		[1596] = "",
		[1597] = "",
		[1598] = "",
		[1600] = "",
		[1601] = "",
		[3149] = "",
	},
	[1600] = {
		[1598] = "",
		[1599] = "",
		[1601] = "",
		[1602] = "",
		[1603] = "",
		[1614] = "",
	},
	[1601] = {
		[1598] = "",
		[1599] = "",
		[1600] = "",
		[1602] = "",
		[1603] = "",
		[3148] = "",
	},
	[1602] = {
		[1600] = "",
		[1601] = "",
		[1603] = "",
		[1604] = "",
		[1605] = "",
		[1613] = "",
		[1614] = "",
		[1623] = "",
		[3147] = "",
	},
	[1603] = {
		[1600] = "",
		[1601] = "",
		[1602] = "",
		[1604] = "",
		[1605] = "",
		[1614] = "",
	},
	[1604] = {
		[406] = "",
		[407] = "",
		[1602] = "",
		[1603] = "",
		[1605] = "",
		[1614] = "",
		[1622] = "",
		[1623] = "",
	},
	[1605] = {
		[407] = "",
		[408] = "",
		[1587] = "",
		[1602] = "",
		[1603] = "",
		[1604] = "",
		[1623] = "",
	},
	[1606] = {
		[1607] = "",
		[1615] = "",
		[1616] = "",
		[3157] = "",
		[3158] = "",
	},
	[1607] = {
		[1606] = "",
		[1608] = "",
		[1615] = "",
		[1616] = "",
		[1617] = "",
		[3157] = "",
		[3158] = "",
	},
	[1608] = {
		[1607] = "",
		[1609] = "",
		[1616] = "",
		[1617] = "",
		[1618] = "",
		[3152] = "",
		[3154] = "",
		[3157] = "",
		[3158] = "",
	},
	[1609] = {
		[1608] = "",
		[1610] = "",
		[1617] = "",
		[1618] = "",
		[1619] = "",
		[3152] = "",
		[3154] = "",
		[3155] = "",
		[3158] = "",
	},
	[1610] = {
		[1609] = "",
		[1611] = "",
		[1618] = "",
		[1619] = "",
		[1620] = "",
	},
	[1611] = {
		[1610] = "",
		[1612] = "",
		[1619] = "",
		[1620] = "",
		[1621] = "",
	},
	[1612] = {
		[1611] = "",
		[1613] = "",
		[1620] = "",
		[1621] = "",
		[1622] = "",
	},
	[1613] = {
		[1602] = "",
		[1612] = "",
		[1614] = "",
		[1621] = "",
		[1622] = "",
		[1623] = "",
	},
	[1614] = {
		[1600] = "",
		[1602] = "",
		[1603] = "",
		[1604] = "",
		[1613] = "",
		[1622] = "",
		[1623] = "",
	},
	[1615] = {
		[1483] = "",
		[1484] = "",
		[1606] = "",
		[1607] = "",
		[1616] = "",
	},
	[1616] = {
		[1484] = "",
		[1485] = "",
		[1606] = "",
		[1607] = "",
		[1608] = "",
		[1615] = "",
		[1617] = "",
	},
	[1617] = {
		[400] = "",
		[1485] = "",
		[1607] = "",
		[1608] = "",
		[1609] = "",
		[1616] = "",
		[1618] = "",
	},
	[1618] = {
		[400] = "",
		[401] = "",
		[1608] = "",
		[1609] = "",
		[1610] = "",
		[1617] = "",
		[1619] = "",
	},
	[1619] = {
		[401] = "",
		[402] = "",
		[1609] = "",
		[1610] = "",
		[1611] = "",
		[1618] = "",
		[1620] = "",
	},
	[1620] = {
		[402] = "",
		[403] = "",
		[1610] = "",
		[1611] = "",
		[1612] = "",
		[1619] = "",
		[1621] = "",
	},
	[1621] = {
		[403] = "",
		[404] = "",
		[1611] = "",
		[1612] = "",
		[1613] = "",
		[1620] = "",
		[1622] = "",
	},
	[1622] = {
		[404] = "",
		[405] = "",
		[1604] = "",
		[1612] = "",
		[1613] = "",
		[1614] = "",
		[1621] = "",
		[1623] = "",
	},
	[1623] = {
		[405] = "",
		[406] = "",
		[1602] = "",
		[1604] = "",
		[1605] = "",
		[1613] = "",
		[1614] = "",
		[1622] = "",
	},
	[1624] = {
		[1625] = "",
		[1628] = "",
		[1629] = "",
	},
	[1625] = {
		[1624] = "",
		[1626] = "",
		[1628] = "",
		[1629] = "",
		[1630] = "",
	},
	[1626] = {
		[1625] = "",
		[1627] = "",
		[1629] = "",
		[1630] = "",
		[1631] = "",
	},
	[1627] = {
		[1626] = "",
		[1630] = "",
		[1631] = "",
		[1636] = "Jump",
		[1641] = "",
	},
	[1628] = {
		[1624] = "",
		[1625] = "",
		[1629] = "",
		[1632] = "",
		[1633] = "",
	},
	[1629] = {
		[1624] = "",
		[1625] = "",
		[1626] = "",
		[1628] = "",
		[1630] = "",
		[1632] = "",
		[1633] = "",
		[1634] = "",
	},
	[1630] = {
		[1625] = "",
		[1626] = "",
		[1627] = "",
		[1629] = "",
		[1631] = "",
		[1633] = "",
		[1634] = "",
		[1635] = "",
	},
	[1631] = {
		[1626] = "",
		[1627] = "",
		[1630] = "",
		[1634] = "",
		[1635] = "",
		[1636] = "",
		[1641] = "Jump",
		[1646] = "",
	},
	[1632] = {
		[1628] = "",
		[1629] = "",
		[1633] = "",
		[3159] = "",
		[3160] = "",
		[3163] = "",
	},
	[1633] = {
		[1628] = "",
		[1629] = "",
		[1630] = "",
		[1632] = "",
		[1634] = "",
		[3163] = "",
	},
	[1634] = {
		[1629] = "",
		[1630] = "",
		[1631] = "",
		[1633] = "",
		[1635] = "",
		[3155] = "",
		[3163] = "",
		[3164] = "",
	},
	[1635] = {
		[1630] = "",
		[1631] = "",
		[1634] = "",
		[1641] = "",
		[1646] = "Jump",
		[1651] = "",
		[3164] = "",
	},
	[1636] = {
		[1627] = "",
		[1631] = "",
		[1637] = "",
		[1641] = "",
	},
	[1637] = {
		[1636] = "",
		[1638] = "",
		[1641] = "",
	},
	[1638] = {
		[1637] = "",
		[1639] = "",
		[1644] = "",
	},
	[1639] = {
		[1638] = "",
		[1640] = "",
		[1644] = "",
		[1645] = "",
	},
	[1640] = {
		[1590] = "",
		[1592] = "",
		[1639] = "",
		[1644] = "",
		[1645] = "",
	},
	[1641] = {
		[1627] = "",
		[1631] = "",
		[1635] = "",
		[1636] = "",
		[1637] = "",
		[1646] = "",
	},
	[1644] = {
		[1638] = "",
		[1639] = "",
		[1640] = "",
		[1645] = "",
		[1649] = "",
		[1650] = "",
	},
	[1645] = {
		[1592] = "",
		[1594] = "",
		[1639] = "",
		[1640] = "",
		[1644] = "",
		[1649] = "",
		[1650] = "",
	},
	[1646] = {
		[1631] = "",
		[1635] = "",
		[1641] = "",
		[1651] = "",
		[1652] = "",
		[3165] = "",
	},
	[1649] = {
		[1644] = "",
		[1645] = "",
		[1650] = "",
		[1655] = "",
	},
	[1650] = {
		[1594] = "",
		[1596] = "",
		[1644] = "",
		[1645] = "",
		[1649] = "",
		[1655] = "",
	},
	[1651] = {
		[1635] = "",
		[1646] = "",
		[1652] = "",
		[1656] = "",
		[1657] = "",
		[3165] = "",
		[3166] = "",
	},
	[1652] = {
		[1646] = "",
		[1651] = "",
		[1656] = "",
		[1657] = "",
		[1658] = "",
	},
	[1655] = {
		[1596] = "",
		[1598] = "",
		[1649] = "",
		[1650] = "",
		[1659] = "",
		[1660] = "",
	},
	[1656] = {
		[1651] = "",
		[1652] = "",
		[1657] = "",
		[1661] = "",
		[1662] = "",
		[3165] = "",
		[3166] = "",
	},
	[1657] = {
		[1651] = "",
		[1652] = "",
		[1656] = "",
		[1658] = "",
		[1661] = "",
		[1662] = "",
		[1663] = "",
	},
	[1658] = {
		[1652] = "",
		[1657] = "",
		[1659] = "",
		[1662] = "",
		[1663] = "",
		[1664] = "",
	},
	[1659] = {
		[1655] = "",
		[1658] = "",
		[1660] = "",
		[1663] = "",
		[1664] = "",
		[1665] = "",
	},
	[1660] = {
		[1598] = "",
		[1600] = "",
		[1655] = "",
		[1659] = "",
		[1664] = "",
		[1665] = "",
	},
	[1661] = {
		[1610] = "",
		[1611] = "",
		[1656] = "",
		[1657] = "",
		[1662] = "",
		[3166] = "",
	},
	[1662] = {
		[1611] = "",
		[1612] = "",
		[1656] = "",
		[1657] = "",
		[1658] = "",
		[1661] = "",
		[1663] = "",
	},
	[1663] = {
		[1612] = "",
		[1613] = "",
		[1657] = "",
		[1658] = "",
		[1659] = "",
		[1662] = "",
		[1664] = "",
	},
	[1664] = {
		[1613] = "",
		[1614] = "",
		[1658] = "",
		[1659] = "",
		[1660] = "",
		[1663] = "",
		[1665] = "",
	},
	[1665] = {
		[1600] = "",
		[1602] = "",
		[1614] = "",
		[1659] = "",
		[1660] = "",
		[1664] = "",
	},
	[1667] = {
		[1668] = "",
		[1671] = "",
	},
	[1668] = {
		[1667] = "",
		[1669] = "",
	},
	[1669] = {
		[1668] = "",
		[1675] = "",
	},
	[1671] = {
		[1667] = "",
		[1676] = "",
	},
	[1675] = {
		[1669] = "",
		[1680] = "",
	},
	[1676] = {
		[1671] = "",
		[1681] = "",
		[1682] = "",
	},
	[1680] = {
		[1675] = "",
		[1684] = "",
		[1685] = "",
	},
	[1681] = {
		[1676] = "",
		[1682] = "",
		[1686] = "",
		[1687] = "",
	},
	[1682] = {
		[1676] = "",
		[1681] = "",
		[1683] = "",
		[1686] = "",
		[1687] = "",
		[1688] = "",
	},
	[1683] = {
		[1682] = "",
		[1684] = "",
		[1687] = "",
		[1688] = "",
		[1689] = "",
	},
	[1684] = {
		[1680] = "",
		[1683] = "",
		[1685] = "",
		[1688] = "",
		[1689] = "",
		[1690] = "",
	},
	[1685] = {
		[1680] = "",
		[1684] = "",
		[1689] = "",
		[1690] = "",
	},
	[1686] = {
		[1681] = "",
		[1682] = "",
		[1687] = "",
		[1691] = "",
		[1692] = "",
	},
	[1687] = {
		[1681] = "",
		[1682] = "",
		[1683] = "",
		[1686] = "",
		[1688] = "",
		[1691] = "",
		[1692] = "",
		[1693] = "",
	},
	[1688] = {
		[1682] = "",
		[1683] = "",
		[1684] = "",
		[1687] = "",
		[1689] = "",
		[1692] = "",
		[1693] = "",
		[1694] = "",
	},
	[1689] = {
		[1683] = "",
		[1684] = "",
		[1685] = "",
		[1688] = "",
		[1690] = "",
		[1693] = "",
		[1694] = "",
		[1695] = "",
	},
	[1690] = {
		[1684] = "",
		[1685] = "",
		[1689] = "",
		[1694] = "",
		[1695] = "",
	},
	[1691] = {
		[1686] = "",
		[1687] = "",
		[1692] = "",
		[3193] = "",
	},
	[1692] = {
		[1686] = "",
		[1687] = "",
		[1688] = "",
		[1691] = "",
		[1693] = "",
		[3193] = "",
		[3194] = "",
	},
	[1693] = {
		[1687] = "",
		[1688] = "",
		[1689] = "",
		[1692] = "",
		[1694] = "",
		[3193] = "",
		[3194] = "",
	},
	[1694] = {
		[1688] = "",
		[1689] = "",
		[1690] = "",
		[1693] = "",
		[1695] = "",
		[3194] = "",
	},
	[1695] = {
		[1689] = "",
		[1690] = "",
		[1694] = "",
		[3194] = "",
	},
	[1696] = {
		[1697] = "",
		[1703] = "",
		[1704] = "",
	},
	[1697] = {
		[1696] = "",
		[1698] = "",
		[1703] = "",
		[1704] = "",
		[1705] = "",
	},
	[1698] = {
		[1697] = "",
		[1699] = "",
		[1704] = "",
		[1705] = "",
		[1706] = "",
	},
	[1699] = {
		[1698] = "",
		[1700] = "",
		[1705] = "",
		[1706] = "",
		[1707] = "",
	},
	[1700] = {
		[1699] = "",
		[1701] = "",
		[1706] = "",
		[1707] = "",
		[1708] = "",
	},
	[1701] = {
		[1700] = "",
		[1702] = "",
		[1707] = "",
		[1708] = "",
		[1709] = "",
	},
	[1702] = {
		[1701] = "",
		[1708] = "",
		[1709] = "",
	},
	[1703] = {
		[1696] = "",
		[1697] = "",
		[1704] = "",
		[1710] = "",
		[1711] = "",
	},
	[1704] = {
		[1696] = "",
		[1697] = "",
		[1698] = "",
		[1703] = "",
		[1705] = "",
		[1710] = "",
		[1711] = "",
		[1712] = "",
	},
	[1705] = {
		[1697] = "",
		[1698] = "",
		[1699] = "",
		[1704] = "",
		[1706] = "",
		[1711] = "",
		[1712] = "",
		[1713] = "",
	},
	[1706] = {
		[1698] = "",
		[1699] = "",
		[1700] = "",
		[1705] = "",
		[1707] = "",
		[1712] = "",
		[1713] = "",
		[1714] = "",
	},
	[1707] = {
		[1699] = "",
		[1700] = "",
		[1701] = "",
		[1706] = "",
		[1708] = "",
		[1713] = "",
		[1714] = "",
		[1715] = "",
	},
	[1708] = {
		[1700] = "",
		[1701] = "",
		[1702] = "",
		[1707] = "",
		[1709] = "",
		[1714] = "",
		[1715] = "",
		[1716] = "",
	},
	[1709] = {
		[1701] = "",
		[1702] = "",
		[1708] = "",
		[1715] = "",
		[1716] = "",
		[2998] = "",
	},
	[1710] = {
		[1703] = "",
		[1704] = "",
		[1711] = "",
		[1717] = "",
		[1718] = "",
	},
	[1711] = {
		[1703] = "",
		[1704] = "",
		[1705] = "",
		[1710] = "",
		[1712] = "",
		[1717] = "",
		[1718] = "",
		[1719] = "",
	},
	[1712] = {
		[1704] = "",
		[1705] = "",
		[1706] = "",
		[1711] = "",
		[1713] = "",
		[1718] = "",
		[1719] = "",
		[1720] = "",
	},
	[1713] = {
		[1705] = "",
		[1706] = "",
		[1707] = "",
		[1712] = "",
		[1714] = "",
		[1719] = "",
		[1720] = "",
		[1721] = "",
	},
	[1714] = {
		[1706] = "",
		[1707] = "",
		[1708] = "",
		[1713] = "",
		[1715] = "",
		[1720] = "",
		[1721] = "",
		[1722] = "",
	},
	[1715] = {
		[1707] = "",
		[1708] = "",
		[1709] = "",
		[1714] = "",
		[1716] = "",
		[1721] = "",
		[1722] = "",
		[1723] = "",
	},
	[1716] = {
		[1708] = "",
		[1709] = "",
		[1715] = "",
		[1722] = "",
		[1723] = "",
		[2998] = "",
		[2999] = "",
	},
	[1717] = {
		[1710] = "",
		[1711] = "",
		[1718] = "",
		[1724] = "",
		[1725] = "",
	},
	[1718] = {
		[1710] = "",
		[1711] = "",
		[1712] = "",
		[1717] = "",
		[1719] = "",
		[1724] = "",
		[1725] = "",
		[1726] = "",
	},
	[1719] = {
		[1711] = "",
		[1712] = "",
		[1713] = "",
		[1718] = "",
		[1720] = "",
		[1725] = "",
		[1726] = "",
		[1727] = "",
	},
	[1720] = {
		[1712] = "",
		[1713] = "",
		[1714] = "",
		[1719] = "",
		[1721] = "",
		[1726] = "",
		[1727] = "",
		[1728] = "",
	},
	[1721] = {
		[1713] = "",
		[1714] = "",
		[1715] = "",
		[1720] = "",
		[1722] = "",
		[1727] = "",
		[1728] = "",
		[1729] = "",
	},
	[1722] = {
		[1714] = "",
		[1715] = "",
		[1716] = "",
		[1721] = "",
		[1723] = "",
		[1728] = "",
		[1729] = "",
		[1730] = "",
	},
	[1723] = {
		[1715] = "",
		[1716] = "",
		[1722] = "",
		[1729] = "",
		[1730] = "",
		[2998] = "",
		[2999] = "",
		[3000] = "",
	},
	[1724] = {
		[1717] = "",
		[1718] = "",
		[1725] = "",
		[1731] = "",
		[1732] = "",
	},
	[1725] = {
		[1717] = "",
		[1718] = "",
		[1719] = "",
		[1724] = "",
		[1726] = "",
		[1731] = "",
		[1732] = "",
		[1733] = "",
	},
	[1726] = {
		[1718] = "",
		[1719] = "",
		[1720] = "",
		[1725] = "",
		[1727] = "",
		[1732] = "",
		[1733] = "",
		[1734] = "",
	},
	[1727] = {
		[1719] = "",
		[1720] = "",
		[1721] = "",
		[1726] = "",
		[1728] = "",
		[1733] = "",
		[1734] = "",
		[1735] = "",
	},
	[1728] = {
		[1720] = "",
		[1721] = "",
		[1722] = "",
		[1727] = "",
		[1729] = "",
		[1734] = "",
		[1735] = "",
		[1736] = "",
	},
	[1729] = {
		[1721] = "",
		[1722] = "",
		[1723] = "",
		[1728] = "",
		[1730] = "",
		[1735] = "",
		[1736] = "",
		[1737] = "",
	},
	[1730] = {
		[1722] = "",
		[1723] = "",
		[1729] = "",
		[1736] = "",
		[1737] = "",
		[2999] = "",
		[3000] = "",
		[3001] = "",
	},
	[1731] = {
		[1724] = "",
		[1725] = "",
		[1732] = "",
		[1738] = "",
		[1739] = "",
	},
	[1732] = {
		[1724] = "",
		[1725] = "",
		[1726] = "",
		[1731] = "",
		[1733] = "",
		[1738] = "",
		[1739] = "",
		[1740] = "",
	},
	[1733] = {
		[1725] = "",
		[1726] = "",
		[1727] = "",
		[1732] = "",
		[1734] = "",
		[1739] = "",
		[1740] = "",
		[1741] = "",
	},
	[1734] = {
		[1726] = "",
		[1727] = "",
		[1728] = "",
		[1733] = "",
		[1735] = "",
		[1740] = "",
		[1741] = "",
		[1742] = "",
	},
	[1735] = {
		[1727] = "",
		[1728] = "",
		[1729] = "",
		[1734] = "",
		[1736] = "",
		[1741] = "",
		[1742] = "",
		[1743] = "",
	},
	[1736] = {
		[1728] = "",
		[1729] = "",
		[1730] = "",
		[1735] = "",
		[1737] = "",
		[1742] = "",
		[1743] = "",
		[1744] = "",
	},
	[1737] = {
		[1729] = "",
		[1730] = "",
		[1736] = "",
		[1743] = "",
		[1744] = "",
		[3000] = "",
		[3001] = "",
		[3002] = "",
	},
	[1738] = {
		[1731] = "",
		[1732] = "",
		[1739] = "",
		[1745] = "",
		[1746] = "",
	},
	[1739] = {
		[1731] = "",
		[1732] = "",
		[1733] = "",
		[1738] = "",
		[1740] = "",
		[1745] = "",
		[1746] = "",
		[1747] = "",
	},
	[1740] = {
		[1732] = "",
		[1733] = "",
		[1734] = "",
		[1739] = "",
		[1741] = "",
		[1746] = "",
		[1747] = "",
		[1748] = "",
	},
	[1741] = {
		[1733] = "",
		[1734] = "",
		[1735] = "",
		[1740] = "",
		[1742] = "",
		[1747] = "",
		[1748] = "",
		[1749] = "",
	},
	[1742] = {
		[1734] = "",
		[1735] = "",
		[1736] = "",
		[1741] = "",
		[1743] = "",
		[1748] = "",
		[1749] = "",
		[1750] = "",
	},
	[1743] = {
		[1735] = "",
		[1736] = "",
		[1737] = "",
		[1742] = "",
		[1744] = "",
		[1749] = "",
		[1750] = "",
		[1751] = "",
	},
	[1744] = {
		[1736] = "",
		[1737] = "",
		[1743] = "",
		[1750] = "",
		[1751] = "",
		[3001] = "",
		[3002] = "",
		[3003] = "",
	},
	[1745] = {
		[1738] = "",
		[1739] = "",
		[1746] = "",
		[1752] = "",
		[1753] = "",
	},
	[1746] = {
		[1738] = "",
		[1739] = "",
		[1740] = "",
		[1745] = "",
		[1747] = "",
		[1752] = "",
		[1753] = "",
		[1754] = "",
	},
	[1747] = {
		[1739] = "",
		[1740] = "",
		[1741] = "",
		[1746] = "",
		[1748] = "",
		[1753] = "",
		[1754] = "",
		[1755] = "",
	},
	[1748] = {
		[1740] = "",
		[1741] = "",
		[1742] = "",
		[1747] = "",
		[1749] = "",
		[1754] = "",
		[1755] = "",
		[1756] = "",
	},
	[1749] = {
		[1741] = "",
		[1742] = "",
		[1743] = "",
		[1748] = "",
		[1750] = "",
		[1755] = "",
		[1756] = "",
		[1757] = "",
	},
	[1750] = {
		[1742] = "",
		[1743] = "",
		[1744] = "",
		[1749] = "",
		[1751] = "",
		[1756] = "",
		[1757] = "",
		[1758] = "",
	},
	[1751] = {
		[1743] = "",
		[1744] = "",
		[1750] = "",
		[1757] = "",
		[1758] = "",
		[3002] = "",
		[3003] = "",
		[3004] = "",
	},
	[1752] = {
		[1745] = "",
		[1746] = "",
		[1753] = "",
		[1759] = "",
		[1760] = "",
	},
	[1753] = {
		[1745] = "",
		[1746] = "",
		[1747] = "",
		[1752] = "",
		[1754] = "",
		[1759] = "",
		[1760] = "",
		[1761] = "",
	},
	[1754] = {
		[1746] = "",
		[1747] = "",
		[1748] = "",
		[1753] = "",
		[1755] = "",
		[1760] = "",
		[1761] = "",
		[1762] = "",
	},
	[1755] = {
		[1747] = "",
		[1748] = "",
		[1749] = "",
		[1754] = "",
		[1756] = "",
		[1761] = "",
		[1762] = "",
		[1763] = "",
	},
	[1756] = {
		[1748] = "",
		[1749] = "",
		[1750] = "",
		[1755] = "",
		[1757] = "",
		[1762] = "",
		[1763] = "",
		[1764] = "",
	},
	[1757] = {
		[1749] = "",
		[1750] = "",
		[1751] = "",
		[1756] = "",
		[1758] = "",
		[1763] = "",
		[1764] = "",
		[1765] = "",
	},
	[1758] = {
		[1750] = "",
		[1751] = "",
		[1757] = "",
		[1764] = "",
		[1765] = "",
		[3003] = "",
		[3004] = "",
		[3005] = "",
	},
	[1759] = {
		[1752] = "",
		[1753] = "",
		[1760] = "",
	},
	[1760] = {
		[1752] = "",
		[1753] = "",
		[1754] = "",
		[1759] = "",
		[1761] = "",
	},
	[1761] = {
		[1753] = "",
		[1754] = "",
		[1755] = "",
		[1760] = "",
		[1762] = "",
	},
	[1762] = {
		[1754] = "",
		[1755] = "",
		[1756] = "",
		[1761] = "",
		[1763] = "",
		[3081] = "",
	},
	[1763] = {
		[1755] = "",
		[1756] = "",
		[1757] = "",
		[1762] = "",
		[1764] = "",
		[3080] = "",
		[3081] = "",
	},
	[1764] = {
		[1756] = "",
		[1757] = "",
		[1758] = "",
		[1763] = "",
		[1765] = "",
		[3080] = "",
	},
	[1765] = {
		[1757] = "",
		[1758] = "",
		[1764] = "",
		[3004] = "",
		[3005] = "",
	},
	[1766] = {
		[1767] = "",
		[1771] = "",
		[1772] = "",
	},
	[1767] = {
		[1766] = "",
		[1768] = "",
		[1771] = "",
		[1772] = "",
		[1773] = "",
	},
	[1768] = {
		[1767] = "",
		[1769] = "",
		[1772] = "",
		[1773] = "",
		[1774] = "",
	},
	[1769] = {
		[1768] = "",
		[1770] = "",
		[1773] = "",
		[1774] = "",
		[1775] = "",
	},
	[1770] = {
		[1769] = "",
		[1774] = "",
		[1775] = "",
		[2997] = "",
	},
	[1771] = {
		[1766] = "",
		[1767] = "",
		[1772] = "",
		[1776] = "",
		[1777] = "",
	},
	[1772] = {
		[1766] = "",
		[1767] = "",
		[1768] = "",
		[1771] = "",
		[1773] = "",
		[1776] = "",
		[1777] = "",
		[1778] = "",
	},
	[1773] = {
		[1767] = "",
		[1768] = "",
		[1769] = "",
		[1772] = "",
		[1774] = "",
		[1777] = "",
		[1778] = "",
		[1779] = "",
	},
	[1774] = {
		[1768] = "",
		[1769] = "",
		[1770] = "",
		[1773] = "",
		[1775] = "",
		[1778] = "",
		[1779] = "",
		[1780] = "",
	},
	[1775] = {
		[1769] = "",
		[1770] = "",
		[1774] = "",
		[1779] = "",
		[1780] = "",
		[2996] = "",
		[2997] = "",
	},
	[1776] = {
		[1771] = "",
		[1772] = "",
		[1777] = "",
		[1781] = "",
		[1782] = "",
	},
	[1777] = {
		[1771] = "",
		[1772] = "",
		[1773] = "",
		[1776] = "",
		[1778] = "",
		[1781] = "",
		[1782] = "",
		[1783] = "",
	},
	[1778] = {
		[1772] = "",
		[1773] = "",
		[1774] = "",
		[1777] = "",
		[1779] = "",
		[1782] = "",
		[1783] = "",
		[1784] = "",
	},
	[1779] = {
		[1773] = "",
		[1774] = "",
		[1775] = "",
		[1778] = "",
		[1780] = "",
		[1783] = "",
		[1784] = "",
		[1785] = "",
	},
	[1780] = {
		[1774] = "",
		[1775] = "",
		[1779] = "",
		[1784] = "",
		[1785] = "",
		[2996] = "",
		[2997] = "",
	},
	[1781] = {
		[1776] = "",
		[1777] = "",
		[1782] = "",
		[1786] = "",
		[1787] = "",
		[2995] = "",
	},
	[1782] = {
		[1776] = "",
		[1777] = "",
		[1778] = "",
		[1781] = "",
		[1783] = "",
		[1786] = "",
		[1787] = "",
		[1788] = "",
	},
	[1783] = {
		[1777] = "",
		[1778] = "",
		[1779] = "",
		[1782] = "",
		[1784] = "",
		[1787] = "",
		[1788] = "",
		[1789] = "",
	},
	[1784] = {
		[1778] = "",
		[1779] = "",
		[1780] = "",
		[1783] = "",
		[1785] = "",
		[1788] = "",
		[1789] = "",
		[1790] = "",
	},
	[1785] = {
		[1779] = "",
		[1780] = "",
		[1784] = "",
		[1789] = "",
		[1790] = "",
		[2996] = "",
		[2997] = "",
		[3681] = "",
	},
	[1786] = {
		[1781] = "",
		[1782] = "",
		[1787] = "",
	},
	[1787] = {
		[1781] = "",
		[1782] = "",
		[1783] = "",
		[1786] = "",
		[1788] = "",
		[1792] = "",
		[1793] = "",
	},
	[1788] = {
		[1782] = "",
		[1783] = "",
		[1784] = "",
		[1787] = "",
		[1789] = "",
		[1792] = "",
		[1793] = "",
		[1794] = "",
	},
	[1789] = {
		[1783] = "",
		[1784] = "",
		[1785] = "",
		[1788] = "",
		[1790] = "",
		[1793] = "",
		[1794] = "",
		[1795] = "",
	},
	[1790] = {
		[1784] = "",
		[1785] = "",
		[1789] = "",
		[1794] = "",
		[1795] = "",
		[3681] = "",
	},
	[1792] = {
		[1787] = "",
		[1788] = "",
		[1793] = "",
		[1797] = "",
		[1798] = "",
	},
	[1793] = {
		[1787] = "",
		[1788] = "",
		[1789] = "",
		[1792] = "",
		[1794] = "",
		[1797] = "",
		[1798] = "",
		[1799] = "",
	},
	[1794] = {
		[1788] = "",
		[1789] = "",
		[1790] = "",
		[1793] = "",
		[1795] = "",
		[1798] = "",
		[1799] = "",
		[1800] = "",
	},
	[1795] = {
		[1789] = "",
		[1790] = "",
		[1794] = "",
		[1799] = "",
		[1800] = "",
	},
	[1797] = {
		[1792] = "",
		[1793] = "",
		[1798] = "",
		[1801] = "",
		[1802] = "",
		[1803] = "",
	},
	[1798] = {
		[1792] = "",
		[1793] = "",
		[1794] = "",
		[1797] = "",
		[1799] = "",
		[1802] = "",
		[1803] = "",
		[1804] = "",
	},
	[1799] = {
		[1793] = "",
		[1794] = "",
		[1795] = "",
		[1798] = "",
		[1800] = "",
		[1803] = "",
		[1804] = "",
		[1805] = "",
	},
	[1800] = {
		[1794] = "",
		[1795] = "",
		[1799] = "",
		[1804] = "",
		[1805] = "",
		[2921] = "",
	},
	[1801] = {
		[1797] = "",
		[1802] = "",
		[1806] = "",
		[1807] = "",
		[2998] = "",
		[2999] = "",
	},
	[1802] = {
		[1797] = "",
		[1798] = "",
		[1801] = "",
		[1803] = "",
		[1806] = "",
		[1807] = "",
		[1808] = "",
	},
	[1803] = {
		[1797] = "",
		[1798] = "",
		[1799] = "",
		[1802] = "",
		[1804] = "",
		[1807] = "",
		[1808] = "",
		[1809] = "",
	},
	[1804] = {
		[1798] = "",
		[1799] = "",
		[1800] = "",
		[1803] = "",
		[1805] = "",
		[1808] = "",
		[1809] = "",
		[1810] = "",
	},
	[1805] = {
		[1799] = "",
		[1800] = "",
		[1804] = "",
		[1809] = "",
		[1810] = "",
		[2920] = "",
		[2921] = "",
	},
	[1806] = {
		[1801] = "",
		[1802] = "",
		[1807] = "",
		[1811] = "",
		[1812] = "",
		[2998] = "",
		[2999] = "",
		[3000] = "",
	},
	[1807] = {
		[1801] = "",
		[1802] = "",
		[1803] = "",
		[1806] = "",
		[1808] = "",
		[1811] = "",
		[1812] = "",
		[1813] = "",
	},
	[1808] = {
		[1802] = "",
		[1803] = "",
		[1804] = "",
		[1807] = "",
		[1809] = "",
		[1812] = "",
		[1813] = "",
		[1814] = "",
	},
	[1809] = {
		[1803] = "",
		[1804] = "",
		[1805] = "",
		[1808] = "",
		[1810] = "",
		[1813] = "",
		[1814] = "",
		[1815] = "",
	},
	[1810] = {
		[1804] = "",
		[1805] = "",
		[1809] = "",
		[1814] = "",
		[1815] = "",
		[2915] = "",
		[2920] = "",
		[2921] = "",
	},
	[1811] = {
		[1806] = "",
		[1807] = "",
		[1812] = "",
		[1816] = "",
		[1817] = "",
		[2999] = "",
		[3000] = "",
		[3001] = "",
	},
	[1812] = {
		[1806] = "",
		[1807] = "",
		[1808] = "",
		[1811] = "",
		[1813] = "",
		[1816] = "",
		[1817] = "",
		[1818] = "",
	},
	[1813] = {
		[1807] = "",
		[1808] = "",
		[1809] = "",
		[1812] = "",
		[1814] = "",
		[1817] = "",
		[1818] = "",
		[1819] = "",
	},
	[1814] = {
		[1808] = "",
		[1809] = "",
		[1810] = "",
		[1813] = "",
		[1815] = "",
		[1818] = "",
		[1819] = "",
		[1820] = "",
	},
	[1815] = {
		[1809] = "",
		[1810] = "",
		[1814] = "",
		[1819] = "",
		[1820] = "",
		[2915] = "",
		[2920] = "",
	},
	[1816] = {
		[1811] = "",
		[1812] = "",
		[1817] = "",
		[1821] = "",
		[1822] = "",
		[3000] = "",
		[3001] = "",
		[3002] = "",
	},
	[1817] = {
		[1811] = "",
		[1812] = "",
		[1813] = "",
		[1816] = "",
		[1818] = "",
		[1821] = "",
		[1822] = "",
		[1823] = "",
	},
	[1818] = {
		[1812] = "",
		[1813] = "",
		[1814] = "",
		[1817] = "",
		[1819] = "",
		[1822] = "",
		[1823] = "",
		[1824] = "",
	},
	[1819] = {
		[1813] = "",
		[1814] = "",
		[1815] = "",
		[1818] = "",
		[1820] = "",
		[1823] = "",
		[1824] = "",
		[1825] = "",
	},
	[1820] = {
		[1814] = "",
		[1815] = "",
		[1819] = "",
		[1824] = "",
		[1825] = "",
		[3017] = "",
		[3023] = "",
	},
	[1821] = {
		[1816] = "",
		[1817] = "",
		[1822] = "",
		[1826] = "",
		[1827] = "",
		[3001] = "",
		[3002] = "",
		[3003] = "",
	},
	[1822] = {
		[1816] = "",
		[1817] = "",
		[1818] = "",
		[1821] = "",
		[1823] = "",
		[1826] = "",
		[1827] = "",
		[1828] = "",
	},
	[1823] = {
		[1817] = "",
		[1818] = "",
		[1819] = "",
		[1822] = "",
		[1824] = "",
		[1827] = "",
		[1828] = "",
		[1829] = "",
	},
	[1824] = {
		[1818] = "",
		[1819] = "",
		[1820] = "",
		[1823] = "",
		[1825] = "",
		[1828] = "",
		[1829] = "",
		[1830] = "",
	},
	[1825] = {
		[1819] = "",
		[1820] = "",
		[1824] = "",
		[1829] = "",
		[1830] = "",
		[3017] = "",
		[3023] = "",
	},
	[1826] = {
		[1821] = "",
		[1822] = "",
		[1827] = "",
		[3002] = "",
		[3003] = "",
		[3004] = "",
		[3008] = "",
		[3011] = "",
	},
	[1827] = {
		[1821] = "",
		[1822] = "",
		[1823] = "",
		[1826] = "",
		[1828] = "",
		[3011] = "",
		[3012] = "",
	},
	[1828] = {
		[1822] = "",
		[1823] = "",
		[1824] = "",
		[1827] = "",
		[1829] = "",
		[3012] = "",
		[3013] = "",
	},
	[1829] = {
		[1823] = "",
		[1824] = "",
		[1825] = "",
		[1828] = "",
		[1830] = "",
		[3013] = "",
		[3014] = "",
	},
	[1830] = {
		[1824] = "",
		[1825] = "",
		[1829] = "",
		[2990] = "",
		[3014] = "",
		[3015] = "",
		[3017] = "",
	},
	[1831] = {
		[1832] = "",
		[1838] = "",
		[1839] = "",
		[3212] = "",
	},
	[1832] = {
		[1831] = "",
		[1833] = "",
		[1838] = "",
		[1839] = "",
		[1840] = "",
		[3211] = "",
		[3212] = "",
	},
	[1833] = {
		[1832] = "",
		[1839] = "",
		[1840] = "",
		[1841] = "",
		[3211] = "",
		[3237] = "Jump1",
		[3293] = "Jump",
	},
	[1838] = {
		[1831] = "",
		[1832] = "",
		[1839] = "",
		[1845] = "",
		[1846] = "",
		[3212] = "",
	},
	[1839] = {
		[1831] = "",
		[1832] = "",
		[1833] = "",
		[1838] = "",
		[1840] = "",
		[1845] = "",
		[1846] = "",
		[1847] = "",
		[3211] = "",
		[3212] = "",
	},
	[1840] = {
		[1832] = "",
		[1833] = "",
		[1839] = "",
		[1841] = "",
		[1846] = "",
		[1847] = "",
		[1848] = "",
		[3211] = "",
	},
	[1841] = {
		[1833] = "",
		[1840] = "",
		[1842] = "",
		[1847] = "",
		[1848] = "",
		[1849] = "",
	},
	[1842] = {
		[1841] = "",
		[1843] = "",
		[1848] = "",
		[1849] = "",
		[1850] = "",
	},
	[1843] = {
		[1842] = "",
		[1844] = "",
		[1849] = "",
		[1850] = "",
		[1851] = "",
	},
	[1844] = {
		[1843] = "",
		[1850] = "",
		[1851] = "",
	},
	[1845] = {
		[1838] = "",
		[1839] = "",
		[1846] = "",
		[1852] = "",
		[1853] = "",
		[3209] = "",
	},
	[1846] = {
		[1838] = "",
		[1839] = "",
		[1840] = "",
		[1845] = "",
		[1847] = "",
		[1852] = "",
		[1853] = "",
		[1854] = "",
	},
	[1847] = {
		[1839] = "",
		[1840] = "",
		[1841] = "",
		[1846] = "",
		[1848] = "",
		[1853] = "",
		[1854] = "",
		[1855] = "",
	},
	[1848] = {
		[1840] = "",
		[1841] = "",
		[1842] = "",
		[1847] = "",
		[1849] = "",
		[1854] = "",
		[1855] = "",
		[1856] = "",
	},
	[1849] = {
		[1841] = "",
		[1842] = "",
		[1843] = "",
		[1848] = "",
		[1850] = "",
		[1855] = "",
		[1856] = "",
		[1857] = "",
	},
	[1850] = {
		[1842] = "",
		[1843] = "",
		[1844] = "",
		[1849] = "",
		[1851] = "",
		[1856] = "",
		[1857] = "",
		[1858] = "",
	},
	[1851] = {
		[1843] = "",
		[1844] = "",
		[1850] = "",
		[1857] = "",
		[1858] = "",
	},
	[1852] = {
		[1845] = "",
		[1846] = "",
		[1853] = "",
		[1859] = "",
		[1860] = "",
		[3206] = "",
		[3209] = "",
	},
	[1853] = {
		[1845] = "",
		[1846] = "",
		[1847] = "",
		[1852] = "",
		[1854] = "",
		[1859] = "",
		[1860] = "",
		[1861] = "",
	},
	[1854] = {
		[1846] = "",
		[1847] = "",
		[1848] = "",
		[1853] = "",
		[1855] = "",
		[1860] = "",
		[1861] = "",
		[1862] = "",
	},
	[1855] = {
		[1847] = "",
		[1848] = "",
		[1849] = "",
		[1854] = "",
		[1856] = "",
		[1861] = "",
		[1862] = "",
		[1863] = "",
	},
	[1856] = {
		[1848] = "",
		[1849] = "",
		[1850] = "",
		[1855] = "",
		[1857] = "",
		[1862] = "",
		[1863] = "",
		[1864] = "",
	},
	[1857] = {
		[1849] = "",
		[1850] = "",
		[1851] = "",
		[1856] = "",
		[1858] = "",
		[1863] = "",
		[1864] = "",
		[1865] = "",
	},
	[1858] = {
		[1850] = "",
		[1851] = "",
		[1857] = "",
		[1864] = "",
		[1865] = "",
	},
	[1859] = {
		[1852] = "",
		[1853] = "",
		[1860] = "",
		[1866] = "",
		[1867] = "",
		[3206] = "",
		[3209] = "",
	},
	[1860] = {
		[1852] = "",
		[1853] = "",
		[1854] = "",
		[1859] = "",
		[1861] = "",
		[1866] = "",
		[1867] = "",
		[1868] = "",
	},
	[1861] = {
		[1853] = "",
		[1854] = "",
		[1855] = "",
		[1860] = "",
		[1862] = "",
		[1867] = "",
		[1868] = "",
		[1869] = "",
	},
	[1862] = {
		[1854] = "",
		[1855] = "",
		[1856] = "",
		[1861] = "",
		[1863] = "",
		[1868] = "",
		[1869] = "",
		[1870] = "",
	},
	[1863] = {
		[1855] = "",
		[1856] = "",
		[1857] = "",
		[1862] = "",
		[1864] = "",
		[1869] = "",
		[1870] = "",
		[1871] = "",
	},
	[1864] = {
		[1856] = "",
		[1857] = "",
		[1858] = "",
		[1863] = "",
		[1865] = "",
		[1870] = "",
		[1871] = "",
		[1872] = "",
	},
	[1865] = {
		[1857] = "",
		[1858] = "",
		[1864] = "",
		[1871] = "",
		[1872] = "",
	},
	[1866] = {
		[1859] = "",
		[1860] = "",
		[1867] = "",
		[1873] = "",
		[1874] = "",
		[3206] = "",
	},
	[1867] = {
		[1859] = "",
		[1860] = "",
		[1861] = "",
		[1866] = "",
		[1868] = "",
		[1873] = "",
		[1874] = "",
		[1875] = "",
	},
	[1868] = {
		[1860] = "",
		[1861] = "",
		[1862] = "",
		[1867] = "",
		[1869] = "",
		[1874] = "",
		[1875] = "",
		[1876] = "",
	},
	[1869] = {
		[1861] = "",
		[1862] = "",
		[1863] = "",
		[1868] = "",
		[1870] = "",
		[1875] = "",
		[1876] = "",
		[1877] = "",
	},
	[1870] = {
		[1862] = "",
		[1863] = "",
		[1864] = "",
		[1869] = "",
		[1871] = "",
		[1876] = "",
		[1877] = "",
		[1878] = "",
	},
	[1871] = {
		[1863] = "",
		[1864] = "",
		[1865] = "",
		[1870] = "",
		[1872] = "",
		[1877] = "",
		[1878] = "",
		[1879] = "",
	},
	[1872] = {
		[1864] = "",
		[1865] = "",
		[1871] = "",
		[1878] = "",
		[1879] = "",
	},
	[1873] = {
		[1866] = "",
		[1867] = "",
		[1874] = "",
		[1880] = "",
		[1881] = "",
	},
	[1874] = {
		[1866] = "",
		[1867] = "",
		[1868] = "",
		[1873] = "",
		[1875] = "",
		[1880] = "",
		[1881] = "",
		[1882] = "",
	},
	[1875] = {
		[1867] = "",
		[1868] = "",
		[1869] = "",
		[1874] = "",
		[1876] = "",
		[1881] = "",
		[1882] = "",
		[1883] = "",
	},
	[1876] = {
		[1868] = "",
		[1869] = "",
		[1870] = "",
		[1875] = "",
		[1877] = "",
		[1882] = "",
		[1883] = "",
		[1884] = "",
	},
	[1877] = {
		[1869] = "",
		[1870] = "",
		[1871] = "",
		[1876] = "",
		[1878] = "",
		[1883] = "",
		[1884] = "",
		[1885] = "",
	},
	[1878] = {
		[1870] = "",
		[1871] = "",
		[1872] = "",
		[1877] = "",
		[1879] = "",
		[1884] = "",
		[1885] = "",
		[1886] = "",
	},
	[1879] = {
		[1871] = "",
		[1872] = "",
		[1878] = "",
		[1885] = "",
		[1886] = "",
	},
	[1880] = {
		[1873] = "",
		[1874] = "",
		[1881] = "",
		[1887] = "",
		[1888] = "",
	},
	[1881] = {
		[1873] = "",
		[1874] = "",
		[1875] = "",
		[1880] = "",
		[1882] = "",
		[1887] = "",
		[1888] = "",
		[1889] = "",
	},
	[1882] = {
		[1874] = "",
		[1875] = "",
		[1876] = "",
		[1881] = "",
		[1883] = "",
		[1888] = "",
		[1889] = "",
		[1890] = "",
	},
	[1883] = {
		[1875] = "",
		[1876] = "",
		[1877] = "",
		[1882] = "",
		[1884] = "",
		[1889] = "",
		[1890] = "",
		[1891] = "",
	},
	[1884] = {
		[1876] = "",
		[1877] = "",
		[1878] = "",
		[1883] = "",
		[1885] = "",
		[1890] = "",
		[1891] = "",
		[1892] = "",
	},
	[1885] = {
		[1877] = "",
		[1878] = "",
		[1879] = "",
		[1884] = "",
		[1886] = "",
		[1891] = "",
		[1892] = "",
		[1893] = "",
	},
	[1886] = {
		[1878] = "",
		[1879] = "",
		[1885] = "",
		[1892] = "",
		[1893] = "",
	},
	[1887] = {
		[1880] = "",
		[1881] = "",
		[1888] = "",
		[1894] = "",
		[1895] = "",
	},
	[1888] = {
		[1880] = "",
		[1881] = "",
		[1882] = "",
		[1887] = "",
		[1889] = "",
		[1894] = "",
		[1895] = "",
		[1896] = "",
	},
	[1889] = {
		[1881] = "",
		[1882] = "",
		[1883] = "",
		[1888] = "",
		[1890] = "",
		[1895] = "",
		[1896] = "",
		[1897] = "",
	},
	[1890] = {
		[1882] = "",
		[1883] = "",
		[1884] = "",
		[1889] = "",
		[1891] = "",
		[1896] = "",
		[1897] = "",
		[1898] = "",
	},
	[1891] = {
		[1883] = "",
		[1884] = "",
		[1885] = "",
		[1890] = "",
		[1892] = "",
		[1897] = "",
		[1898] = "",
		[1899] = "",
	},
	[1892] = {
		[1884] = "",
		[1885] = "",
		[1886] = "",
		[1891] = "",
		[1893] = "",
		[1898] = "",
		[1899] = "",
		[1900] = "",
	},
	[1893] = {
		[1885] = "",
		[1886] = "",
		[1892] = "",
		[1899] = "",
		[1900] = "",
		[3243] = "",
		[3252] = "",
	},
	[1894] = {
		[1887] = "",
		[1888] = "",
		[1895] = "",
	},
	[1895] = {
		[1887] = "",
		[1888] = "",
		[1889] = "",
		[1894] = "",
		[1896] = "",
	},
	[1896] = {
		[1888] = "",
		[1889] = "",
		[1890] = "",
		[1895] = "",
		[1897] = "",
	},
	[1897] = {
		[1889] = "",
		[1890] = "",
		[1891] = "",
		[1896] = "",
		[1898] = "",
	},
	[1898] = {
		[1890] = "",
		[1891] = "",
		[1892] = "",
		[1897] = "",
		[1899] = "",
	},
	[1899] = {
		[1891] = "",
		[1892] = "",
		[1893] = "",
		[1898] = "",
		[1900] = "",
		[3241] = "",
	},
	[1900] = {
		[1892] = "",
		[1893] = "",
		[1899] = "",
		[3241] = "",
		[3242] = "",
		[3243] = "",
	},
	[1906] = {
		[1907] = "",
		[1911] = "",
		[1912] = "",
	},
	[1907] = {
		[1906] = "",
		[1908] = "",
		[1911] = "",
		[1912] = "",
		[1913] = "",
	},
	[1908] = {
		[1907] = "",
		[1909] = "",
		[1912] = "",
		[1913] = "",
		[1914] = "",
	},
	[1909] = {
		[1908] = "",
		[1910] = "",
		[1913] = "",
		[1914] = "",
		[1915] = "",
	},
	[1910] = {
		[1909] = "",
		[1914] = "",
		[1915] = "",
	},
	[1911] = {
		[1906] = "",
		[1907] = "",
		[1912] = "",
		[1916] = "",
		[1917] = "",
	},
	[1912] = {
		[1906] = "",
		[1907] = "",
		[1908] = "",
		[1911] = "",
		[1913] = "",
		[1916] = "",
		[1917] = "",
		[1918] = "",
	},
	[1913] = {
		[1907] = "",
		[1908] = "",
		[1909] = "",
		[1912] = "",
		[1914] = "",
		[1917] = "",
		[1918] = "",
		[1919] = "",
	},
	[1914] = {
		[1908] = "",
		[1909] = "",
		[1910] = "",
		[1913] = "",
		[1915] = "",
		[1918] = "",
		[1919] = "",
		[1920] = "",
	},
	[1915] = {
		[1909] = "",
		[1910] = "",
		[1914] = "",
		[1919] = "",
		[1920] = "",
		[1952] = "",
	},
	[1916] = {
		[1911] = "",
		[1912] = "",
		[1917] = "",
		[1921] = "",
		[1922] = "",
	},
	[1917] = {
		[1911] = "",
		[1912] = "",
		[1913] = "",
		[1916] = "",
		[1918] = "",
		[1921] = "",
		[1922] = "",
		[1923] = "",
	},
	[1918] = {
		[1912] = "",
		[1913] = "",
		[1914] = "",
		[1917] = "",
		[1919] = "",
		[1922] = "",
		[1923] = "",
		[1924] = "",
	},
	[1919] = {
		[1913] = "",
		[1914] = "",
		[1915] = "",
		[1918] = "",
		[1920] = "",
		[1923] = "",
		[1924] = "",
		[1925] = "",
	},
	[1920] = {
		[1914] = "",
		[1915] = "",
		[1919] = "",
		[1924] = "",
		[1925] = "",
	},
	[1921] = {
		[1916] = "",
		[1917] = "",
		[1922] = "",
		[1926] = "",
		[1927] = "",
	},
	[1922] = {
		[1916] = "",
		[1917] = "",
		[1918] = "",
		[1921] = "",
		[1923] = "",
		[1926] = "",
		[1927] = "",
		[1928] = "",
	},
	[1923] = {
		[1917] = "",
		[1918] = "",
		[1919] = "",
		[1922] = "",
		[1924] = "",
		[1927] = "",
		[1928] = "",
		[1929] = "",
	},
	[1924] = {
		[1918] = "",
		[1919] = "",
		[1920] = "",
		[1923] = "",
		[1925] = "",
		[1928] = "",
		[1929] = "",
		[1930] = "",
	},
	[1925] = {
		[1919] = "",
		[1920] = "",
		[1924] = "",
		[1929] = "",
		[1930] = "",
	},
	[1926] = {
		[1921] = "",
		[1922] = "",
		[1927] = "",
		[1931] = "",
		[1932] = "",
	},
	[1927] = {
		[1921] = "",
		[1922] = "",
		[1923] = "",
		[1926] = "",
		[1928] = "",
		[1931] = "",
		[1932] = "",
		[1933] = "",
	},
	[1928] = {
		[1922] = "",
		[1923] = "",
		[1924] = "",
		[1927] = "",
		[1929] = "",
		[1932] = "",
		[1933] = "",
		[1934] = "",
	},
	[1929] = {
		[1923] = "",
		[1924] = "",
		[1925] = "",
		[1928] = "",
		[1930] = "",
		[1933] = "",
		[1934] = "",
		[1935] = "",
	},
	[1930] = {
		[1924] = "",
		[1925] = "",
		[1929] = "",
		[1934] = "",
		[1935] = "",
	},
	[1931] = {
		[1926] = "",
		[1927] = "",
		[1932] = "",
	},
	[1932] = {
		[1926] = "",
		[1927] = "",
		[1928] = "",
		[1931] = "",
		[1933] = "",
		[3253] = "",
		[3254] = "",
	},
	[1933] = {
		[1927] = "",
		[1928] = "",
		[1929] = "",
		[1932] = "",
		[1934] = "",
		[3253] = "",
		[3254] = "",
	},
	[1934] = {
		[1928] = "",
		[1929] = "",
		[1930] = "",
		[1933] = "",
		[1935] = "",
		[3253] = "",
		[3254] = "",
	},
	[1935] = {
		[1929] = "",
		[1930] = "",
		[1934] = "",
	},
	[1936] = {
		[1937] = "",
		[1940] = "",
	},
	[1937] = {
		[1936] = "",
		[1938] = "",
	},
	[1938] = {
		[1937] = "",
		[1939] = "",
		[1943] = "",
	},
	[1939] = {
		[1938] = "",
		[1943] = "",
	},
	[1940] = {
		[1936] = "",
		[1944] = "",
		[1945] = "",
	},
	[1943] = {
		[1938] = "",
		[1939] = "",
		[1946] = "",
		[1947] = "",
	},
	[1944] = {
		[1940] = "",
		[1945] = "",
		[1948] = "",
		[1949] = "",
	},
	[1945] = {
		[1940] = "",
		[1944] = "",
		[1946] = "",
		[1948] = "",
		[1949] = "",
		[1950] = "",
	},
	[1946] = {
		[1943] = "",
		[1945] = "",
		[1947] = "",
		[1949] = "",
		[1950] = "",
		[1951] = "",
	},
	[1947] = {
		[1943] = "",
		[1946] = "",
		[1950] = "",
		[1951] = "",
	},
	[1948] = {
		[1944] = "",
		[1945] = "",
		[1949] = "",
		[1952] = "",
		[1953] = "",
	},
	[1949] = {
		[1944] = "",
		[1945] = "",
		[1946] = "",
		[1948] = "",
		[1950] = "",
		[1952] = "",
		[1953] = "",
		[1954] = "",
	},
	[1950] = {
		[1945] = "",
		[1946] = "",
		[1947] = "",
		[1949] = "",
		[1951] = "",
		[1953] = "",
		[1954] = "",
		[1955] = "",
	},
	[1951] = {
		[1946] = "",
		[1947] = "",
		[1950] = "",
		[1954] = "",
		[1955] = "",
	},
	[1952] = {
		[1915] = "",
		[1948] = "",
		[1949] = "",
		[1953] = "",
		[1956] = "",
		[1957] = "",
	},
	[1953] = {
		[1948] = "",
		[1949] = "",
		[1950] = "",
		[1952] = "",
		[1954] = "",
		[1956] = "",
		[1957] = "",
		[1958] = "",
	},
	[1954] = {
		[1949] = "",
		[1950] = "",
		[1951] = "",
		[1953] = "",
		[1955] = "",
		[1957] = "",
		[1958] = "",
		[1959] = "",
	},
	[1955] = {
		[1950] = "",
		[1951] = "",
		[1954] = "",
		[1958] = "",
		[1959] = "",
		[1982] = "",
		[1984] = "",
	},
	[1956] = {
		[1952] = "",
		[1953] = "",
		[1957] = "",
		[1961] = "",
		[3290] = "",
		[3305] = "",
	},
	[1957] = {
		[1952] = "",
		[1953] = "",
		[1954] = "",
		[1956] = "",
		[1958] = "",
		[1961] = "",
		[1962] = "",
	},
	[1958] = {
		[1953] = "",
		[1954] = "",
		[1955] = "",
		[1957] = "",
		[1959] = "",
		[1961] = "",
		[1962] = "",
		[1963] = "",
	},
	[1959] = {
		[1954] = "",
		[1955] = "",
		[1958] = "",
		[1962] = "",
		[1963] = "",
		[1982] = "",
		[1984] = "",
		[1986] = "",
	},
	[1961] = {
		[1956] = "",
		[1957] = "",
		[1958] = "",
		[1962] = "",
		[1965] = "",
		[1966] = "",
		[3290] = "",
		[3305] = "",
	},
	[1962] = {
		[1957] = "",
		[1958] = "",
		[1959] = "",
		[1961] = "",
		[1963] = "",
		[1965] = "",
		[1966] = "",
		[1967] = "",
	},
	[1963] = {
		[1958] = "",
		[1959] = "",
		[1962] = "",
		[1966] = "",
		[1967] = "",
		[1984] = "",
		[1986] = "",
		[1988] = "",
	},
	[1965] = {
		[1961] = "",
		[1962] = "",
		[1966] = "",
		[1969] = "",
		[1970] = "",
		[3290] = "",
		[3291] = "",
		[3304] = "",
	},
	[1966] = {
		[1961] = "",
		[1962] = "",
		[1963] = "",
		[1965] = "",
		[1967] = "",
		[1969] = "",
		[1970] = "",
		[1971] = "",
	},
	[1967] = {
		[1962] = "",
		[1963] = "",
		[1966] = "",
		[1970] = "",
		[1971] = "",
		[1986] = "",
		[1988] = "",
		[1990] = "",
	},
	[1969] = {
		[1965] = "",
		[1966] = "",
		[1970] = "",
		[1973] = "",
		[1974] = "",
		[3291] = "",
	},
	[1970] = {
		[1965] = "",
		[1966] = "",
		[1967] = "",
		[1969] = "",
		[1971] = "",
		[1973] = "",
		[1974] = "",
		[1975] = "",
	},
	[1971] = {
		[1966] = "",
		[1967] = "",
		[1970] = "",
		[1974] = "",
		[1975] = "",
		[1988] = "",
		[1990] = "",
		[1992] = "",
	},
	[1973] = {
		[1969] = "",
		[1970] = "",
		[1974] = "",
		[1977] = "",
		[1978] = "",
		[3291] = "",
	},
	[1974] = {
		[1969] = "",
		[1970] = "",
		[1971] = "",
		[1973] = "",
		[1975] = "",
		[1977] = "",
		[1978] = "",
		[1979] = "",
	},
	[1975] = {
		[1970] = "",
		[1971] = "",
		[1974] = "",
		[1978] = "",
		[1979] = "",
		[1990] = "",
		[1992] = "",
		[1994] = "",
	},
	[1977] = {
		[1973] = "",
		[1974] = "",
		[1978] = "",
		[3257] = "",
		[3260] = "",
	},
	[1978] = {
		[1973] = "",
		[1974] = "",
		[1975] = "",
		[1977] = "",
		[1979] = "",
		[2343] = "",
		[2344] = "",
	},
	[1979] = {
		[1974] = "",
		[1975] = "",
		[1978] = "",
		[1994] = "",
		[1996] = "",
		[2343] = "",
		[2344] = "",
	},
	[1980] = {
		[1981] = "",
		[1982] = "",
	},
	[1981] = {
		[1980] = "",
		[1982] = "",
	},
	[1982] = {
		[1980] = "",
		[1981] = "",
		[1984] = "",
		[1985] = "",
	},
	[1984] = {
		[1982] = "",
		[1985] = "",
		[1986] = "",
		[1987] = "",
	},
	[1985] = {
		[1982] = "",
		[1984] = "",
		[1986] = "",
		[1987] = "",
	},
	[1986] = {
		[1984] = "",
		[1985] = "",
		[1987] = "",
		[1988] = "",
		[1989] = "",
	},
	[1987] = {
		[1984] = "",
		[1985] = "",
		[1986] = "",
		[1988] = "",
		[1989] = "",
	},
	[1988] = {
		[1986] = "",
		[1987] = "",
		[1989] = "",
		[1990] = "",
		[1991] = "",
	},
	[1989] = {
		[1986] = "",
		[1987] = "",
		[1988] = "",
		[1990] = "",
		[1991] = "",
	},
	[1990] = {
		[1988] = "",
		[1989] = "",
		[1991] = "",
		[1992] = "",
		[1993] = "",
	},
	[1991] = {
		[1988] = "",
		[1989] = "",
		[1990] = "",
		[1992] = "",
		[1993] = "",
	},
	[1992] = {
		[1990] = "",
		[1991] = "",
		[1993] = "",
		[1994] = "",
		[1995] = "",
	},
	[1993] = {
		[1990] = "",
		[1991] = "",
		[1992] = "",
		[1994] = "",
		[1995] = "",
		[3466] = "",
	},
	[1994] = {
		[1992] = "",
		[1993] = "",
		[1995] = "",
		[1996] = "",
		[1997] = "",
	},
	[1995] = {
		[1992] = "",
		[1993] = "",
		[1994] = "",
		[1996] = "",
		[1997] = "",
		[2842] = "",
		[3466] = "",
	},
	[1996] = {
		[1994] = "",
		[1995] = "",
		[1997] = "",
		[2347] = "",
		[2348] = "",
		[2804] = "",
	},
	[1997] = {
		[1994] = "",
		[1995] = "",
		[1996] = "",
		[2804] = "",
		[2842] = "",
	},
	[1998] = {
		[1843] = "",
		[1850] = "",
		[1999] = "",
		[2005] = "",
		[2006] = "",
	},
	[1999] = {
		[1998] = "",
		[2005] = "",
		[2006] = "",
	},
	[2005] = {
		[1843] = "",
		[1850] = "",
		[1857] = "",
		[1998] = "",
		[1999] = "",
		[2006] = "",
		[2012] = "",
		[2013] = "",
	},
	[2006] = {
		[1998] = "",
		[1999] = "",
		[2005] = "",
		[2012] = "",
		[2013] = "",
	},
	[2010] = {
		[2011] = "",
		[2017] = "",
		[2018] = "",
	},
	[2011] = {
		[1952] = "",
		[1956] = "",
		[2010] = "",
		[2017] = "",
		[2018] = "",
	},
	[2012] = {
		[1850] = "",
		[1857] = "",
		[1864] = "",
		[2005] = "",
		[2006] = "",
		[2013] = "",
		[2019] = "",
		[2020] = "",
	},
	[2013] = {
		[2005] = "",
		[2006] = "",
		[2012] = "",
		[2019] = "",
		[2020] = "",
	},
	[2017] = {
		[2010] = "",
		[2011] = "",
		[2018] = "",
		[2023] = "",
		[2024] = "",
		[3292] = "",
	},
	[2018] = {
		[1956] = "",
		[1961] = "",
		[2010] = "",
		[2011] = "",
		[2017] = "",
		[2024] = "",
		[3292] = "",
	},
	[2019] = {
		[1857] = "",
		[1864] = "",
		[1871] = "",
		[2012] = "",
		[2013] = "",
		[2020] = "",
		[2026] = "",
		[2027] = "",
	},
	[2020] = {
		[2012] = "",
		[2013] = "",
		[2019] = "",
		[2021] = "",
		[2026] = "",
		[2027] = "",
		[2028] = "",
	},
	[2021] = {
		[2020] = "",
		[2022] = "",
		[2027] = "",
		[2028] = "",
		[2029] = "",
		[3296] = "Jump1",
	},
	[2022] = {
		[2021] = "",
		[2023] = "",
		[2028] = "",
		[2029] = "",
		[2030] = "",
		[3295] = "Jump1",
	},
	[2023] = {
		[2017] = "",
		[2022] = "",
		[2024] = "",
		[2029] = "",
		[2030] = "",
		[2031] = "",
		[3294] = "Jump1",
	},
	[2024] = {
		[2017] = "",
		[2018] = "",
		[2023] = "",
		[2030] = "",
		[2031] = "",
		[3292] = "",
	},
	[2026] = {
		[1864] = "",
		[1871] = "",
		[1878] = "",
		[2019] = "",
		[2020] = "",
		[2027] = "",
		[2033] = "",
		[2034] = "",
	},
	[2027] = {
		[2019] = "",
		[2020] = "",
		[2021] = "",
		[2026] = "",
		[2028] = "",
		[2033] = "",
		[2034] = "",
		[2035] = "",
	},
	[2028] = {
		[2020] = "",
		[2021] = "",
		[2022] = "",
		[2027] = "",
		[2029] = "",
		[2034] = "",
		[2035] = "",
		[2036] = "",
	},
	[2029] = {
		[2021] = "",
		[2022] = "",
		[2023] = "",
		[2028] = "",
		[2030] = "",
		[2035] = "",
		[2036] = "",
		[2037] = "",
	},
	[2030] = {
		[2022] = "",
		[2023] = "",
		[2024] = "",
		[2029] = "",
		[2031] = "",
		[2036] = "",
		[2037] = "",
		[2038] = "",
	},
	[2031] = {
		[2023] = "",
		[2024] = "",
		[2030] = "",
		[2037] = "",
		[2038] = "",
		[3292] = "",
		[3686] = "",
	},
	[2033] = {
		[1871] = "",
		[1878] = "",
		[1885] = "",
		[2026] = "",
		[2027] = "",
		[2034] = "",
		[2040] = "",
		[2041] = "",
	},
	[2034] = {
		[2026] = "",
		[2027] = "",
		[2028] = "",
		[2033] = "",
		[2035] = "",
		[2040] = "",
		[2041] = "",
		[2042] = "",
	},
	[2035] = {
		[2027] = "",
		[2028] = "",
		[2029] = "",
		[2034] = "",
		[2036] = "",
		[2041] = "",
		[2042] = "",
		[2043] = "",
	},
	[2036] = {
		[2028] = "",
		[2029] = "",
		[2030] = "",
		[2035] = "",
		[2037] = "",
		[2042] = "",
		[2043] = "",
		[2044] = "",
	},
	[2037] = {
		[2029] = "",
		[2030] = "",
		[2031] = "",
		[2036] = "",
		[2038] = "",
		[2043] = "",
		[2044] = "",
		[2045] = "",
	},
	[2038] = {
		[2030] = "",
		[2031] = "",
		[2037] = "",
		[2044] = "",
		[2045] = "",
	},
	[2039] = {
		[1969] = "",
		[1973] = "",
		[2046] = "",
		[3686] = "",
	},
	[2040] = {
		[1878] = "",
		[1885] = "",
		[2033] = "",
		[2034] = "",
		[2041] = "",
	},
	[2041] = {
		[2033] = "",
		[2034] = "",
		[2035] = "",
		[2040] = "",
		[2042] = "",
	},
	[2042] = {
		[2034] = "",
		[2035] = "",
		[2036] = "",
		[2041] = "",
		[2043] = "",
	},
	[2043] = {
		[2035] = "",
		[2036] = "",
		[2037] = "",
		[2042] = "",
		[2044] = "",
	},
	[2044] = {
		[2036] = "",
		[2037] = "",
		[2038] = "",
		[2043] = "",
		[2045] = "",
	},
	[2045] = {
		[2037] = "",
		[2038] = "",
		[2044] = "",
		[2046] = "",
	},
	[2046] = {
		[1973] = "",
		[1977] = "",
		[2039] = "",
		[2045] = "",
	},
	[2047] = {
		[2048] = "",
		[2051] = "",
		[2052] = "",
	},
	[2048] = {
		[2047] = "",
		[2049] = "",
		[2051] = "",
		[2052] = "",
		[2053] = "",
		[2105] = "",
	},
	[2049] = {
		[2048] = "",
		[2050] = "",
		[2052] = "",
		[2053] = "",
		[2054] = "",
		[2105] = "",
		[2106] = "",
	},
	[2050] = {
		[2049] = "",
		[2053] = "",
		[2054] = "",
		[2105] = "",
		[2106] = "",
		[2107] = "",
	},
	[2051] = {
		[2047] = "",
		[2048] = "",
		[2052] = "",
		[2055] = "",
		[2056] = "",
	},
	[2052] = {
		[2047] = "",
		[2048] = "",
		[2049] = "",
		[2051] = "",
		[2053] = "",
		[2055] = "",
		[2056] = "",
		[2057] = "",
		[3635] = "",
	},
	[2053] = {
		[2048] = "",
		[2049] = "",
		[2050] = "",
		[2052] = "",
		[2054] = "",
		[2056] = "",
		[2057] = "",
	},
	[2054] = {
		[2049] = "",
		[2050] = "",
		[2053] = "",
		[2057] = "",
	},
	[2055] = {
		[2051] = "",
		[2052] = "",
		[2056] = "",
		[2059] = "",
		[2060] = "",
	},
	[2056] = {
		[2051] = "",
		[2052] = "",
		[2053] = "",
		[2055] = "",
		[2057] = "",
		[2059] = "",
		[2060] = "",
		[2061] = "",
	},
	[2057] = {
		[2052] = "",
		[2053] = "",
		[2054] = "",
		[2056] = "",
		[2060] = "",
		[2061] = "",
		[2062] = "",
	},
	[2059] = {
		[2055] = "",
		[2056] = "",
		[2060] = "",
		[2063] = "",
		[2064] = "",
		[3467] = "",
		[3468] = "",
	},
	[2060] = {
		[2055] = "",
		[2056] = "",
		[2057] = "",
		[2059] = "",
		[2061] = "",
		[2063] = "",
		[2064] = "",
		[2065] = "",
	},
	[2061] = {
		[2056] = "",
		[2057] = "",
		[2060] = "",
		[2062] = "",
		[2064] = "",
		[2065] = "",
		[2066] = "",
	},
	[2062] = {
		[2057] = "",
		[2061] = "",
		[2065] = "",
		[2066] = "",
	},
	[2063] = {
		[2059] = "",
		[2060] = "",
		[2064] = "",
		[2067] = "",
		[2068] = "",
	},
	[2064] = {
		[2059] = "",
		[2060] = "",
		[2061] = "",
		[2063] = "",
		[2065] = "",
		[2067] = "",
		[2068] = "",
		[2069] = "",
	},
	[2065] = {
		[2060] = "",
		[2061] = "",
		[2062] = "",
		[2064] = "",
		[2066] = "",
		[2068] = "",
		[2069] = "",
		[2070] = "",
	},
	[2066] = {
		[2061] = "",
		[2062] = "",
		[2065] = "",
		[2069] = "",
		[2070] = "",
	},
	[2067] = {
		[2063] = "",
		[2064] = "",
		[2068] = "",
		[2071] = "",
		[2072] = "",
		[3466] = "",
	},
	[2068] = {
		[2063] = "",
		[2064] = "",
		[2065] = "",
		[2067] = "",
		[2069] = "",
		[2071] = "",
		[2072] = "",
		[2073] = "",
	},
	[2069] = {
		[2064] = "",
		[2065] = "",
		[2066] = "",
		[2068] = "",
		[2070] = "",
		[2072] = "",
		[2073] = "",
		[2074] = "",
	},
	[2070] = {
		[2065] = "",
		[2066] = "",
		[2069] = "",
		[2073] = "",
		[2074] = "",
	},
	[2071] = {
		[2067] = "",
		[2068] = "",
		[2072] = "",
		[2842] = "",
	},
	[2072] = {
		[2067] = "",
		[2068] = "",
		[2069] = "",
		[2071] = "",
		[2073] = "",
	},
	[2073] = {
		[2068] = "",
		[2069] = "",
		[2070] = "",
		[2072] = "",
		[2074] = "",
	},
	[2074] = {
		[2069] = "",
		[2070] = "",
		[2073] = "",
	},
	[2075] = {
		[2076] = "",
		[2078] = "",
		[2079] = "",
	},
	[2076] = {
		[2075] = "",
		[2077] = "",
		[2078] = "",
		[2079] = "",
		[2080] = "",
	},
	[2077] = {
		[2076] = "",
		[2079] = "",
		[2080] = "",
	},
	[2078] = {
		[2075] = "",
		[2076] = "",
		[2079] = "",
		[2081] = "",
		[2082] = "",
	},
	[2079] = {
		[2075] = "",
		[2076] = "",
		[2077] = "",
		[2078] = "",
		[2080] = "",
		[2081] = "",
		[2082] = "",
		[3465] = "",
	},
	[2080] = {
		[2076] = "",
		[2077] = "",
		[2079] = "",
		[2082] = "",
		[2120] = "",
		[3465] = "",
	},
	[2081] = {
		[2078] = "",
		[2079] = "",
		[2082] = "",
		[2084] = "",
		[2085] = "",
	},
	[2082] = {
		[2078] = "",
		[2079] = "",
		[2080] = "",
		[2081] = "",
		[2084] = "",
		[2085] = "",
		[3465] = "",
	},
	[2084] = {
		[2081] = "",
		[2082] = "",
		[2085] = "",
		[2087] = "",
		[2088] = "",
	},
	[2085] = {
		[2081] = "",
		[2082] = "",
		[2084] = "",
		[2087] = "",
		[2088] = "",
		[3465] = "",
	},
	[2087] = {
		[2084] = "",
		[2085] = "",
		[2088] = "",
		[2090] = "",
		[2091] = "",
	},
	[2088] = {
		[2084] = "",
		[2085] = "",
		[2087] = "",
		[2090] = "",
		[2091] = "",
		[3465] = "",
	},
	[2090] = {
		[2087] = "",
		[2088] = "",
		[2091] = "",
		[2093] = "",
		[2094] = "",
	},
	[2091] = {
		[2087] = "",
		[2088] = "",
		[2090] = "",
		[2093] = "",
		[2094] = "",
	},
	[2093] = {
		[2090] = "",
		[2091] = "",
		[2094] = "",
		[2096] = "",
		[2097] = "",
	},
	[2094] = {
		[2090] = "",
		[2091] = "",
		[2093] = "",
		[2096] = "",
		[2097] = "",
		[3469] = "",
	},
	[2096] = {
		[2093] = "",
		[2094] = "",
		[2097] = "",
		[2099] = "",
		[2100] = "",
	},
	[2097] = {
		[2093] = "",
		[2094] = "",
		[2096] = "",
		[2099] = "",
		[2100] = "",
		[3469] = "",
	},
	[2099] = {
		[2096] = "",
		[2097] = "",
		[2100] = "",
		[2103] = "",
		[3472] = "",
	},
	[2100] = {
		[2096] = "",
		[2097] = "",
		[2099] = "",
		[2103] = "",
		[3468] = "",
		[3469] = "",
		[3472] = "",
	},
	[2103] = {
		[2099] = "",
		[2100] = "",
		[2105] = "",
		[2106] = "",
		[2107] = "",
		[3468] = "",
		[3472] = "",
	},
	[2105] = {
		[2048] = "",
		[2049] = "",
		[2050] = "",
		[2103] = "",
		[2106] = "",
		[3472] = "",
	},
	[2106] = {
		[2049] = "",
		[2050] = "",
		[2103] = "",
		[2105] = "",
		[2107] = "",
		[3468] = "",
		[3472] = "",
	},
	[2107] = {
		[2050] = "",
		[2103] = "",
		[2106] = "",
		[3468] = "",
	},
	[2120] = {
		[2080] = "",
		[2121] = "",
		[3465] = "",
	},
	[2121] = {
		[2120] = "",
		[2122] = "",
	},
	[2122] = {
		[2121] = "",
		[2123] = "",
	},
	[2123] = {
		[2122] = "",
		[2124] = "",
	},
	[2124] = {
		[2123] = "",
		[2125] = "",
	},
	[2125] = {
		[2124] = "",
		[2126] = "",
	},
	[2126] = {
		[2125] = "",
		[2127] = "",
	},
	[2127] = {
		[2126] = "",
		[2128] = "",
	},
	[2128] = {
		[2127] = "",
		[2129] = "",
	},
	[2129] = {
		[2128] = "",
		[2130] = "",
	},
	[2130] = {
		[2129] = "",
		[2131] = "",
	},
	[2131] = {
		[2130] = "",
	},
	[2144] = {
		[2145] = "",
		[2148] = "",
		[2149] = "",
	},
	[2145] = {
		[2144] = "",
		[2146] = "",
		[2148] = "",
		[2149] = "",
		[2150] = "",
	},
	[2146] = {
		[2145] = "",
		[2147] = "",
		[2149] = "",
		[2150] = "",
		[2151] = "",
	},
	[2147] = {
		[2146] = "",
		[2150] = "",
		[2151] = "",
	},
	[2148] = {
		[2144] = "",
		[2145] = "",
		[2149] = "",
		[2152] = "",
		[2153] = "",
		[3468] = "",
		[3469] = "",
		[3470] = "",
		[3471] = "",
	},
	[2149] = {
		[2144] = "",
		[2145] = "",
		[2146] = "",
		[2148] = "",
		[2150] = "",
		[2152] = "",
		[2153] = "",
		[2154] = "",
	},
	[2150] = {
		[2145] = "",
		[2146] = "",
		[2147] = "",
		[2149] = "",
		[2151] = "",
		[2153] = "",
		[2154] = "",
		[2155] = "",
	},
	[2151] = {
		[2146] = "",
		[2147] = "",
		[2150] = "",
		[2154] = "",
		[2155] = "",
	},
	[2152] = {
		[2107] = "",
		[2148] = "",
		[2149] = "",
		[2153] = "",
		[2156] = "",
		[2157] = "",
		[3468] = "",
	},
	[2153] = {
		[2148] = "",
		[2149] = "",
		[2150] = "",
		[2152] = "",
		[2154] = "",
		[2156] = "",
		[2157] = "",
		[2158] = "",
	},
	[2154] = {
		[2149] = "",
		[2150] = "",
		[2151] = "",
		[2153] = "",
		[2155] = "",
		[2157] = "",
		[2158] = "",
		[2159] = "",
	},
	[2155] = {
		[2150] = "",
		[2151] = "",
		[2154] = "",
		[2158] = "",
		[2159] = "",
	},
	[2156] = {
		[2050] = "",
		[2100] = "",
		[2152] = "",
		[2153] = "",
		[2157] = "",
	},
	[2157] = {
		[2152] = "",
		[2153] = "",
		[2154] = "",
		[2156] = "",
		[2158] = "",
		[3470] = "",
		[3471] = "",
	},
	[2158] = {
		[2153] = "",
		[2154] = "",
		[2155] = "",
		[2157] = "",
		[2159] = "",
		[3470] = "",
		[3471] = "",
	},
	[2159] = {
		[2154] = "",
		[2155] = "",
		[2158] = "",
		[3470] = "",
		[3471] = "",
	},
	[2168] = {
		[2169] = "",
		[2170] = "",
		[2171] = "",
		[2172] = "",
		[3604] = "",
		[3605] = "",
		[3622] = "Jump1",
		[3623] = "Jump1",
	},
	[2169] = {
		[2168] = "",
		[2171] = "",
		[2172] = "",
		[3604] = "",
		[3605] = "",
	},
	[2170] = {
		[2168] = "",
		[2171] = "",
		[2173] = "",
		[2174] = "",
		[3623] = "Jump1",
		[3624] = "Jump1",
	},
	[2171] = {
		[2168] = "",
		[2169] = "",
		[2170] = "",
		[2172] = "",
		[2173] = "",
		[2174] = "",
		[2175] = "",
		[3623] = "Jump1",
	},
	[2172] = {
		[2168] = "",
		[2169] = "",
		[2171] = "",
		[2174] = "",
		[2175] = "",
	},
	[2173] = {
		[2170] = "",
		[2171] = "",
		[2174] = "",
		[2176] = "",
		[2177] = "",
		[3620] = "",
		[3623] = "Jump1",
		[3624] = "Jump1",
	},
	[2174] = {
		[2170] = "",
		[2171] = "",
		[2172] = "",
		[2173] = "",
		[2175] = "",
		[2176] = "",
		[2177] = "",
		[2178] = "",
	},
	[2175] = {
		[2171] = "",
		[2172] = "",
		[2174] = "",
		[2177] = "",
		[2178] = "",
	},
	[2176] = {
		[806] = "",
		[807] = "",
		[2173] = "",
		[2174] = "",
		[2177] = "",
		[3620] = "",
		[3624] = "Jump1",
	},
	[2177] = {
		[807] = "",
		[808] = "",
		[2173] = "",
		[2174] = "",
		[2175] = "",
		[2176] = "",
		[2178] = "",
	},
	[2178] = {
		[808] = "",
		[809] = "",
		[2174] = "",
		[2175] = "",
		[2177] = "",
	},
	[2179] = {
		[1319] = "",
		[1320] = "",
		[2180] = "",
		[2183] = "",
		[2184] = "",
		[2819] = "",
		[2820] = "",
	},
	[2180] = {
		[1319] = "",
		[1320] = "",
		[1321] = "",
		[2179] = "",
		[2181] = "",
		[2183] = "",
		[2184] = "",
		[2185] = "",
	},
	[2181] = {
		[1320] = "",
		[1321] = "",
		[1322] = "",
		[2180] = "",
		[2182] = "",
		[2184] = "",
		[2185] = "",
		[2186] = "",
	},
	[2182] = {
		[897] = "",
		[901] = "",
		[905] = "",
		[1321] = "",
		[1322] = "",
		[2181] = "",
		[2185] = "",
		[2186] = "",
	},
	[2183] = {
		[2179] = "",
		[2180] = "",
		[2184] = "",
		[2187] = "",
		[2188] = "",
		[2818] = "",
		[2819] = "",
	},
	[2184] = {
		[2179] = "",
		[2180] = "",
		[2181] = "",
		[2183] = "",
		[2185] = "",
		[2187] = "",
		[2188] = "",
		[2189] = "",
	},
	[2185] = {
		[2180] = "",
		[2181] = "",
		[2182] = "",
		[2184] = "",
		[2186] = "",
		[2188] = "",
		[2189] = "",
		[2190] = "",
	},
	[2186] = {
		[901] = "",
		[905] = "",
		[909] = "",
		[2181] = "",
		[2182] = "",
		[2185] = "",
		[2189] = "",
		[2190] = "",
	},
	[2187] = {
		[2183] = "",
		[2184] = "",
		[2188] = "",
		[2191] = "",
		[2192] = "",
		[2818] = "",
		[2819] = "",
	},
	[2188] = {
		[2183] = "",
		[2184] = "",
		[2185] = "",
		[2187] = "",
		[2189] = "",
		[2191] = "",
		[2192] = "",
		[2193] = "",
	},
	[2189] = {
		[2184] = "",
		[2185] = "",
		[2186] = "",
		[2188] = "",
		[2190] = "",
		[2192] = "",
		[2193] = "",
		[2194] = "",
	},
	[2190] = {
		[905] = "",
		[909] = "",
		[913] = "",
		[2185] = "",
		[2186] = "",
		[2189] = "",
		[2193] = "",
		[2194] = "",
	},
	[2191] = {
		[2187] = "",
		[2188] = "",
		[2192] = "",
		[2195] = "",
		[2196] = "",
		[2362] = "",
		[2364] = "",
	},
	[2192] = {
		[2187] = "",
		[2188] = "",
		[2189] = "",
		[2191] = "",
		[2193] = "",
		[2195] = "",
		[2196] = "",
		[2197] = "",
	},
	[2193] = {
		[2188] = "",
		[2189] = "",
		[2190] = "",
		[2192] = "",
		[2194] = "",
		[2196] = "",
		[2197] = "",
		[2198] = "",
	},
	[2194] = {
		[909] = "",
		[913] = "",
		[917] = "",
		[2189] = "",
		[2190] = "",
		[2193] = "",
		[2197] = "",
		[2198] = "",
	},
	[2195] = {
		[2191] = "",
		[2192] = "",
		[2196] = "",
		[2199] = "",
		[2200] = "",
		[2362] = "",
		[2364] = "",
		[2366] = "",
	},
	[2196] = {
		[2191] = "",
		[2192] = "",
		[2193] = "",
		[2195] = "",
		[2197] = "",
		[2199] = "",
		[2200] = "",
		[2201] = "",
	},
	[2197] = {
		[2192] = "",
		[2193] = "",
		[2194] = "",
		[2196] = "",
		[2198] = "",
		[2200] = "",
		[2201] = "",
		[2202] = "",
	},
	[2198] = {
		[913] = "",
		[917] = "",
		[921] = "",
		[2193] = "",
		[2194] = "",
		[2197] = "",
		[2201] = "",
		[2202] = "",
	},
	[2199] = {
		[2195] = "",
		[2196] = "",
		[2200] = "",
		[2364] = "",
		[2366] = "",
	},
	[2200] = {
		[2195] = "",
		[2196] = "",
		[2197] = "",
		[2199] = "",
		[2201] = "",
	},
	[2201] = {
		[2196] = "",
		[2197] = "",
		[2198] = "",
		[2200] = "",
		[2202] = "",
	},
	[2202] = {
		[917] = "",
		[921] = "",
		[2197] = "",
		[2198] = "",
		[2201] = "",
	},
	[2203] = {
		[2204] = "",
		[2210] = "",
		[2211] = "",
		[2358] = "",
		[2808] = "",
	},
	[2204] = {
		[2203] = "",
		[2205] = "",
		[2210] = "",
		[2211] = "",
		[2212] = "",
		[2358] = "",
		[2359] = "",
		[2808] = "",
	},
	[2205] = {
		[2204] = "",
		[2206] = "",
		[2211] = "",
		[2212] = "",
		[2213] = "",
		[2355] = "",
		[2358] = "",
		[2359] = "",
		[2360] = "",
	},
	[2206] = {
		[2205] = "",
		[2207] = "",
		[2212] = "",
		[2213] = "",
		[2214] = "",
		[2358] = "",
		[2359] = "",
		[2360] = "",
	},
	[2207] = {
		[2206] = "",
		[2208] = "",
		[2213] = "",
		[2214] = "",
		[2215] = "",
		[2357] = "",
		[2359] = "",
		[2360] = "",
		[2855] = "",
		[2856] = "",
	},
	[2208] = {
		[2207] = "",
		[2214] = "",
		[2215] = "",
		[2360] = "",
		[2846] = "",
		[2856] = "",
	},
	[2210] = {
		[2203] = "",
		[2204] = "",
		[2211] = "",
		[2217] = "",
		[2218] = "",
	},
	[2211] = {
		[2203] = "",
		[2204] = "",
		[2205] = "",
		[2210] = "",
		[2212] = "",
		[2217] = "",
		[2218] = "",
		[2219] = "",
	},
	[2212] = {
		[2204] = "",
		[2205] = "",
		[2206] = "",
		[2211] = "",
		[2213] = "",
		[2218] = "",
		[2219] = "",
		[2220] = "",
	},
	[2213] = {
		[2205] = "",
		[2206] = "",
		[2207] = "",
		[2212] = "",
		[2214] = "",
		[2219] = "",
		[2220] = "",
		[2221] = "",
	},
	[2214] = {
		[2206] = "",
		[2207] = "",
		[2208] = "",
		[2213] = "",
		[2215] = "",
		[2220] = "",
		[2221] = "",
		[2222] = "",
	},
	[2215] = {
		[2207] = "",
		[2208] = "",
		[2214] = "",
		[2221] = "",
		[2222] = "",
		[2846] = "",
	},
	[2217] = {
		[2210] = "",
		[2211] = "",
	},
	[2218] = {
		[2210] = "",
		[2211] = "",
		[2212] = "",
		[2219] = "",
		[2224] = "",
		[2225] = "",
		[2226] = "",
	},
	[2219] = {
		[2211] = "",
		[2212] = "",
		[2213] = "",
		[2218] = "",
		[2220] = "",
		[2225] = "",
		[2226] = "",
		[2227] = "",
	},
	[2220] = {
		[2212] = "",
		[2213] = "",
		[2214] = "",
		[2219] = "",
		[2221] = "",
		[2226] = "",
		[2227] = "",
		[2228] = "",
	},
	[2221] = {
		[2213] = "",
		[2214] = "",
		[2215] = "",
		[2220] = "",
		[2222] = "",
		[2227] = "",
		[2228] = "",
		[2229] = "",
	},
	[2222] = {
		[2214] = "",
		[2215] = "",
		[2221] = "",
		[2228] = "",
		[2229] = "",
	},
	[2224] = {
		[2218] = "",
		[2225] = "",
		[2231] = "",
		[2232] = "",
		[2812] = "",
	},
	[2225] = {
		[2218] = "",
		[2219] = "",
		[2224] = "",
		[2226] = "",
		[2231] = "",
		[2232] = "",
		[2233] = "",
	},
	[2226] = {
		[2218] = "",
		[2219] = "",
		[2220] = "",
		[2225] = "",
		[2227] = "",
		[2232] = "",
		[2233] = "",
		[2234] = "",
	},
	[2227] = {
		[2219] = "",
		[2220] = "",
		[2221] = "",
		[2226] = "",
		[2228] = "",
		[2233] = "",
		[2234] = "",
		[2235] = "",
	},
	[2228] = {
		[2220] = "",
		[2221] = "",
		[2222] = "",
		[2227] = "",
		[2229] = "",
		[2234] = "",
		[2235] = "",
		[2236] = "",
	},
	[2229] = {
		[2221] = "",
		[2222] = "",
		[2228] = "",
		[2235] = "",
		[2236] = "",
	},
	[2231] = {
		[2224] = "",
		[2225] = "",
		[2232] = "",
		[2238] = "",
		[2239] = "",
		[2812] = "",
		[2814] = "",
	},
	[2232] = {
		[2224] = "",
		[2225] = "",
		[2226] = "",
		[2231] = "",
		[2233] = "",
		[2238] = "",
		[2239] = "",
		[2240] = "",
	},
	[2233] = {
		[2225] = "",
		[2226] = "",
		[2227] = "",
		[2232] = "",
		[2234] = "",
		[2239] = "",
		[2240] = "",
		[2241] = "",
	},
	[2234] = {
		[2226] = "",
		[2227] = "",
		[2228] = "",
		[2233] = "",
		[2235] = "",
		[2240] = "",
		[2241] = "",
		[2242] = "",
	},
	[2235] = {
		[2227] = "",
		[2228] = "",
		[2229] = "",
		[2234] = "",
		[2236] = "",
		[2241] = "",
		[2242] = "",
		[2243] = "",
	},
	[2236] = {
		[2228] = "",
		[2229] = "",
		[2235] = "",
		[2242] = "",
		[2243] = "",
	},
	[2238] = {
		[872] = "",
		[2231] = "",
		[2232] = "",
		[2239] = "",
		[2245] = "",
		[2246] = "",
		[2809] = "",
		[2812] = "",
	},
	[2239] = {
		[2231] = "",
		[2232] = "",
		[2233] = "",
		[2238] = "",
		[2240] = "",
		[2245] = "",
		[2246] = "",
		[2247] = "",
	},
	[2240] = {
		[2232] = "",
		[2233] = "",
		[2234] = "",
		[2239] = "",
		[2241] = "",
		[2246] = "",
		[2247] = "",
		[2248] = "",
	},
	[2241] = {
		[2233] = "",
		[2234] = "",
		[2235] = "",
		[2240] = "",
		[2242] = "",
		[2247] = "",
		[2248] = "",
		[2249] = "",
	},
	[2242] = {
		[2234] = "",
		[2235] = "",
		[2236] = "",
		[2241] = "",
		[2243] = "",
		[2248] = "",
		[2249] = "",
		[2250] = "",
	},
	[2243] = {
		[2235] = "",
		[2236] = "",
		[2242] = "",
		[2249] = "",
		[2250] = "",
	},
	[2245] = {
		[872] = "",
		[876] = "",
		[2238] = "",
		[2239] = "",
		[2246] = "",
		[2252] = "",
		[2253] = "",
		[2809] = "",
	},
	[2246] = {
		[2238] = "",
		[2239] = "",
		[2240] = "",
		[2245] = "",
		[2247] = "",
		[2252] = "",
		[2253] = "",
		[2254] = "",
	},
	[2247] = {
		[2239] = "",
		[2240] = "",
		[2241] = "",
		[2246] = "",
		[2248] = "",
		[2253] = "",
		[2254] = "",
		[2255] = "",
	},
	[2248] = {
		[2240] = "",
		[2241] = "",
		[2242] = "",
		[2247] = "",
		[2249] = "",
		[2254] = "",
		[2255] = "",
		[2256] = "",
	},
	[2249] = {
		[2241] = "",
		[2242] = "",
		[2243] = "",
		[2248] = "",
		[2250] = "",
		[2255] = "",
		[2256] = "",
		[2257] = "",
	},
	[2250] = {
		[2242] = "",
		[2243] = "",
		[2249] = "",
		[2256] = "",
		[2257] = "",
	},
	[2252] = {
		[872] = "",
		[876] = "",
		[2245] = "",
		[2246] = "",
		[2253] = "",
		[2259] = "",
		[2260] = "",
	},
	[2253] = {
		[2245] = "",
		[2246] = "",
		[2247] = "",
		[2252] = "",
		[2254] = "",
		[2259] = "",
		[2260] = "",
		[2261] = "",
	},
	[2254] = {
		[2246] = "",
		[2247] = "",
		[2248] = "",
		[2253] = "",
		[2255] = "",
		[2260] = "",
		[2261] = "",
		[2262] = "",
	},
	[2255] = {
		[2247] = "",
		[2248] = "",
		[2249] = "",
		[2254] = "",
		[2256] = "",
		[2261] = "",
		[2262] = "",
		[2263] = "",
	},
	[2256] = {
		[2248] = "",
		[2249] = "",
		[2250] = "",
		[2255] = "",
		[2257] = "",
		[2262] = "",
		[2263] = "",
		[2264] = "",
	},
	[2257] = {
		[2249] = "",
		[2250] = "",
		[2256] = "",
		[2263] = "",
		[2264] = "",
	},
	[2259] = {
		[2252] = "",
		[2253] = "",
		[2260] = "",
		[2267] = "",
	},
	[2260] = {
		[2252] = "",
		[2253] = "",
		[2254] = "",
		[2259] = "",
		[2261] = "",
		[2267] = "",
		[2268] = "",
	},
	[2261] = {
		[2253] = "",
		[2254] = "",
		[2255] = "",
		[2260] = "",
		[2262] = "",
		[2267] = "",
		[2268] = "",
		[2269] = "",
	},
	[2262] = {
		[2254] = "",
		[2255] = "",
		[2256] = "",
		[2261] = "",
		[2263] = "",
		[2268] = "",
		[2269] = "",
		[2270] = "",
	},
	[2263] = {
		[2255] = "",
		[2256] = "",
		[2257] = "",
		[2262] = "",
		[2264] = "",
		[2269] = "",
		[2270] = "",
		[2271] = "",
	},
	[2264] = {
		[2256] = "",
		[2257] = "",
		[2263] = "",
		[2270] = "",
		[2271] = "",
	},
	[2267] = {
		[2259] = "",
		[2260] = "",
		[2261] = "",
		[2268] = "",
		[2274] = "",
		[2275] = "",
	},
	[2268] = {
		[2260] = "",
		[2261] = "",
		[2262] = "",
		[2267] = "",
		[2269] = "",
		[2274] = "",
		[2275] = "",
		[2276] = "",
	},
	[2269] = {
		[2261] = "",
		[2262] = "",
		[2263] = "",
		[2268] = "",
		[2270] = "",
		[2275] = "",
		[2276] = "",
		[2277] = "",
	},
	[2270] = {
		[2262] = "",
		[2263] = "",
		[2264] = "",
		[2269] = "",
		[2271] = "",
		[2276] = "",
		[2277] = "",
		[2278] = "",
	},
	[2271] = {
		[2263] = "",
		[2264] = "",
		[2270] = "",
		[2277] = "",
		[2278] = "",
	},
	[2273] = {
		[892] = "",
		[2274] = "",
		[2280] = "",
		[2848] = "",
	},
	[2274] = {
		[2267] = "",
		[2268] = "",
		[2273] = "",
		[2275] = "",
		[2280] = "",
		[2282] = "",
		[2848] = "",
	},
	[2275] = {
		[2267] = "",
		[2268] = "",
		[2269] = "",
		[2274] = "",
		[2276] = "",
		[2282] = "",
		[2283] = "",
	},
	[2276] = {
		[2268] = "",
		[2269] = "",
		[2270] = "",
		[2275] = "",
		[2277] = "",
		[2282] = "",
		[2283] = "",
		[2284] = "",
	},
	[2277] = {
		[2269] = "",
		[2270] = "",
		[2271] = "",
		[2276] = "",
		[2278] = "",
		[2283] = "",
		[2284] = "",
		[2285] = "",
	},
	[2278] = {
		[2270] = "",
		[2271] = "",
		[2277] = "",
		[2284] = "",
		[2285] = "",
	},
	[2280] = {
		[892] = "",
		[896] = "",
		[2273] = "",
		[2274] = "",
		[2287] = "",
		[2848] = "",
		[2849] = "",
	},
	[2282] = {
		[2274] = "",
		[2275] = "",
		[2276] = "",
		[2283] = "",
		[2289] = "",
		[2290] = "",
		[2847] = "",
	},
	[2283] = {
		[2275] = "",
		[2276] = "",
		[2277] = "",
		[2282] = "",
		[2284] = "",
		[2289] = "",
		[2290] = "",
		[2291] = "",
	},
	[2284] = {
		[2276] = "",
		[2277] = "",
		[2278] = "",
		[2283] = "",
		[2285] = "",
		[2290] = "",
		[2291] = "",
		[2292] = "",
	},
	[2285] = {
		[2277] = "",
		[2278] = "",
		[2284] = "",
		[2291] = "",
		[2292] = "",
	},
	[2287] = {
		[892] = "",
		[896] = "",
		[900] = "",
		[2280] = "",
		[2294] = "",
		[2295] = "",
		[2848] = "",
		[2849] = "",
	},
	[2289] = {
		[2282] = "",
		[2283] = "",
		[2290] = "",
		[2295] = "",
		[2296] = "",
		[2297] = "",
		[2847] = "",
	},
	[2290] = {
		[2282] = "",
		[2283] = "",
		[2284] = "",
		[2289] = "",
		[2291] = "",
		[2296] = "",
		[2297] = "",
		[2298] = "",
	},
	[2291] = {
		[2283] = "",
		[2284] = "",
		[2285] = "",
		[2290] = "",
		[2292] = "",
		[2297] = "",
		[2298] = "",
		[2299] = "",
	},
	[2292] = {
		[2284] = "",
		[2285] = "",
		[2291] = "",
		[2298] = "",
		[2299] = "",
	},
	[2294] = {
		[896] = "",
		[900] = "",
		[2287] = "",
		[2295] = "",
		[2302] = "",
		[2849] = "",
	},
	[2295] = {
		[2287] = "",
		[2289] = "",
		[2294] = "",
		[2296] = "",
		[2302] = "",
		[2303] = "",
		[2849] = "",
	},
	[2296] = {
		[2289] = "",
		[2290] = "",
		[2295] = "",
		[2297] = "",
		[2302] = "",
		[2303] = "",
		[2304] = "",
	},
	[2297] = {
		[2289] = "",
		[2290] = "",
		[2291] = "",
		[2296] = "",
		[2298] = "",
		[2303] = "",
		[2304] = "",
		[2305] = "",
	},
	[2298] = {
		[2290] = "",
		[2291] = "",
		[2292] = "",
		[2297] = "",
		[2299] = "",
		[2304] = "",
		[2305] = "",
		[2306] = "",
	},
	[2299] = {
		[2291] = "",
		[2292] = "",
		[2298] = "",
		[2305] = "",
		[2306] = "",
	},
	[2302] = {
		[2294] = "",
		[2295] = "",
		[2296] = "",
		[2303] = "",
		[2309] = "",
		[2310] = "",
	},
	[2303] = {
		[2295] = "",
		[2296] = "",
		[2297] = "",
		[2302] = "",
		[2304] = "",
		[2309] = "",
		[2310] = "",
		[2311] = "",
	},
	[2304] = {
		[2296] = "",
		[2297] = "",
		[2298] = "",
		[2303] = "",
		[2305] = "",
		[2310] = "",
		[2311] = "",
		[2312] = "",
	},
	[2305] = {
		[2297] = "",
		[2298] = "",
		[2299] = "",
		[2304] = "",
		[2306] = "",
		[2311] = "",
		[2312] = "",
		[2313] = "",
	},
	[2306] = {
		[2298] = "",
		[2299] = "",
		[2305] = "",
		[2312] = "",
		[2313] = "",
	},
	[2309] = {
		[2302] = "",
		[2303] = "",
		[2310] = "",
		[2315] = "",
		[2316] = "",
		[2317] = "",
	},
	[2310] = {
		[2302] = "",
		[2303] = "",
		[2304] = "",
		[2309] = "",
		[2311] = "",
		[2316] = "",
		[2317] = "",
		[2318] = "",
	},
	[2311] = {
		[2303] = "",
		[2304] = "",
		[2305] = "",
		[2310] = "",
		[2312] = "",
		[2317] = "",
		[2318] = "",
		[2319] = "",
	},
	[2312] = {
		[2304] = "",
		[2305] = "",
		[2306] = "",
		[2311] = "",
		[2313] = "",
		[2318] = "",
		[2319] = "",
		[2320] = "",
	},
	[2313] = {
		[2305] = "",
		[2306] = "",
		[2312] = "",
		[2319] = "",
		[2320] = "",
		[2321] = "",
	},
	[2315] = {
		[2309] = "",
		[2316] = "",
		[2322] = "",
		[2323] = "",
	},
	[2316] = {
		[2309] = "",
		[2310] = "",
		[2315] = "",
		[2317] = "",
		[2322] = "",
		[2323] = "",
		[2324] = "",
	},
	[2317] = {
		[2309] = "",
		[2310] = "",
		[2311] = "",
		[2316] = "",
		[2318] = "",
		[2323] = "",
		[2324] = "",
		[2325] = "",
	},
	[2318] = {
		[2310] = "",
		[2311] = "",
		[2312] = "",
		[2317] = "",
		[2319] = "",
		[2324] = "",
		[2325] = "",
		[2326] = "",
	},
	[2319] = {
		[2311] = "",
		[2312] = "",
		[2313] = "",
		[2318] = "",
		[2320] = "",
		[2325] = "",
		[2326] = "",
	},
	[2320] = {
		[2312] = "",
		[2313] = "",
		[2319] = "",
		[2321] = "",
		[2326] = "",
	},
	[2321] = {
		[2313] = "",
		[2320] = "",
		[2730] = "MultiJump",
		[2731] = "MultiJump",
	},
	[2322] = {
		[2315] = "",
		[2316] = "",
		[2323] = "",
		[2329] = "",
		[2330] = "",
	},
	[2323] = {
		[2315] = "",
		[2316] = "",
		[2317] = "",
		[2322] = "",
		[2324] = "",
		[2329] = "",
		[2330] = "",
		[2331] = "",
	},
	[2324] = {
		[2316] = "",
		[2317] = "",
		[2318] = "",
		[2323] = "",
		[2325] = "",
		[2330] = "",
		[2331] = "",
		[2332] = "",
	},
	[2325] = {
		[2317] = "",
		[2318] = "",
		[2319] = "",
		[2324] = "",
		[2326] = "",
		[2331] = "",
		[2332] = "",
		[2333] = "",
	},
	[2326] = {
		[2318] = "",
		[2319] = "",
		[2320] = "",
		[2325] = "",
		[2332] = "",
		[2333] = "",
		[2729] = "Jump",
	},
	[2329] = {
		[2322] = "",
		[2323] = "",
		[2330] = "",
		[2336] = "",
		[2337] = "",
	},
	[2330] = {
		[2322] = "",
		[2323] = "",
		[2324] = "",
		[2329] = "",
		[2331] = "",
		[2336] = "",
		[2337] = "",
		[2338] = "",
	},
	[2331] = {
		[2323] = "",
		[2324] = "",
		[2325] = "",
		[2330] = "",
		[2332] = "",
		[2337] = "",
		[2338] = "",
		[2339] = "",
	},
	[2332] = {
		[2324] = "",
		[2325] = "",
		[2326] = "",
		[2331] = "",
		[2333] = "",
		[2338] = "",
		[2339] = "",
		[2340] = "",
	},
	[2333] = {
		[2325] = "",
		[2326] = "",
		[2332] = "",
		[2339] = "",
		[2340] = "",
		[2729] = "Jump",
	},
	[2336] = {
		[2329] = "",
		[2330] = "",
		[2337] = "",
	},
	[2337] = {
		[2329] = "",
		[2330] = "",
		[2331] = "",
		[2336] = "",
		[2338] = "",
	},
	[2338] = {
		[2330] = "",
		[2331] = "",
		[2332] = "",
		[2337] = "",
		[2339] = "",
		[2795] = "",
	},
	[2339] = {
		[2331] = "",
		[2332] = "",
		[2333] = "",
		[2338] = "",
		[2340] = "",
	},
	[2340] = {
		[2332] = "",
		[2333] = "",
		[2339] = "",
	},
	[2343] = {
		[2344] = "",
		[2346] = "",
		[2347] = "",
	},
	[2344] = {
		[2343] = "",
		[2346] = "",
		[2347] = "",
		[2348] = "",
	},
	[2346] = {
		[2343] = "",
		[2344] = "",
		[2347] = "",
		[2349] = "",
		[2350] = "",
	},
	[2347] = {
		[2343] = "",
		[2344] = "",
		[2346] = "",
		[2348] = "",
		[2349] = "",
		[2350] = "",
		[2351] = "",
	},
	[2348] = {
		[2344] = "",
		[2347] = "",
		[2350] = "",
		[2351] = "",
	},
	[2349] = {
		[2346] = "",
		[2347] = "",
		[2350] = "",
		[2352] = "",
		[2353] = "",
		[2805] = "",
	},
	[2350] = {
		[2346] = "",
		[2347] = "",
		[2348] = "",
		[2349] = "",
		[2351] = "",
		[2352] = "",
		[2353] = "",
		[2354] = "",
	},
	[2351] = {
		[2347] = "",
		[2348] = "",
		[2350] = "",
		[2353] = "",
		[2354] = "",
	},
	[2352] = {
		[2349] = "",
		[2350] = "",
		[2353] = "",
		[2355] = "",
		[2356] = "",
		[2805] = "",
	},
	[2353] = {
		[2349] = "",
		[2350] = "",
		[2351] = "",
		[2352] = "",
		[2354] = "",
		[2355] = "",
		[2356] = "",
		[2357] = "",
	},
	[2354] = {
		[2350] = "",
		[2351] = "",
		[2353] = "",
		[2356] = "",
		[2357] = "",
		[2851] = "",
		[2858] = "",
	},
	[2355] = {
		[2205] = "",
		[2352] = "",
		[2353] = "",
		[2356] = "",
		[2358] = "",
		[2359] = "",
		[2805] = "",
		[2807] = "",
		[2808] = "",
	},
	[2356] = {
		[2352] = "",
		[2353] = "",
		[2354] = "",
		[2355] = "",
		[2357] = "",
		[2358] = "",
		[2359] = "",
		[2360] = "",
	},
	[2357] = {
		[2207] = "",
		[2353] = "",
		[2354] = "",
		[2356] = "",
		[2359] = "",
		[2360] = "",
		[2851] = "",
		[2858] = "",
	},
	[2358] = {
		[2203] = "",
		[2204] = "",
		[2205] = "",
		[2206] = "",
		[2355] = "",
		[2356] = "",
		[2359] = "",
		[2807] = "",
		[2808] = "",
	},
	[2359] = {
		[2204] = "",
		[2205] = "",
		[2206] = "",
		[2207] = "",
		[2355] = "",
		[2356] = "",
		[2357] = "",
		[2358] = "",
		[2360] = "",
	},
	[2360] = {
		[2205] = "",
		[2206] = "",
		[2207] = "",
		[2208] = "",
		[2356] = "",
		[2357] = "",
		[2359] = "",
		[2796] = "",
		[2850] = "",
		[2855] = "",
		[2858] = "",
	},
	[2361] = {
		[283] = "",
		[288] = "",
		[2362] = "",
		[2363] = "",
		[2364] = "",
	},
	[2362] = {
		[2191] = "",
		[2195] = "",
		[2361] = "",
		[2363] = "",
		[2364] = "",
	},
	[2363] = {
		[283] = "",
		[288] = "",
		[293] = "",
		[2361] = "",
		[2362] = "",
		[2364] = "",
		[2366] = "",
		[2854] = "",
	},
	[2364] = {
		[2191] = "",
		[2195] = "",
		[2199] = "",
		[2361] = "",
		[2362] = "",
		[2363] = "",
		[2366] = "",
		[2854] = "",
	},
	[2366] = {
		[2195] = "",
		[2199] = "",
		[2363] = "",
		[2364] = "",
		[2854] = "",
	},
	[2367] = {
		[2199] = "",
		[2200] = "",
		[2368] = "",
		[2374] = "",
		[2375] = "",
		[2861] = "Jump",
	},
	[2368] = {
		[2200] = "",
		[2201] = "",
		[2367] = "",
		[2369] = "",
		[2374] = "",
		[2375] = "",
		[2376] = "",
	},
	[2369] = {
		[2201] = "",
		[2202] = "",
		[2368] = "",
		[2370] = "",
		[2375] = "",
		[2376] = "",
		[2377] = "",
	},
	[2370] = {
		[921] = "",
		[2202] = "",
		[2369] = "",
		[2371] = "",
		[2376] = "",
		[2377] = "",
		[2378] = "",
	},
	[2371] = {
		[921] = "",
		[922] = "",
		[2370] = "",
		[2372] = "",
		[2375] = "",
		[2377] = "",
		[2378] = "",
		[2379] = "",
		[2382] = "",
		[2859] = "",
	},
	[2372] = {
		[922] = "",
		[923] = "",
		[2371] = "",
		[2373] = "",
		[2378] = "",
		[2379] = "",
		[2380] = "",
	},
	[2373] = {
		[923] = "",
		[924] = "",
		[2372] = "",
		[2379] = "",
		[2380] = "",
	},
	[2374] = {
		[2367] = "",
		[2368] = "",
		[2375] = "",
		[2381] = "",
		[2382] = "",
		[2861] = "Jump",
	},
	[2375] = {
		[2367] = "",
		[2368] = "",
		[2369] = "",
		[2371] = "",
		[2374] = "",
		[2376] = "",
		[2381] = "",
		[2382] = "",
		[2383] = "",
	},
	[2376] = {
		[2368] = "",
		[2369] = "",
		[2370] = "",
		[2375] = "",
		[2377] = "",
		[2382] = "",
		[2383] = "",
		[2384] = "",
	},
	[2377] = {
		[2369] = "",
		[2370] = "",
		[2371] = "",
		[2376] = "",
		[2378] = "",
		[2383] = "",
		[2384] = "",
		[2385] = "",
	},
	[2378] = {
		[2370] = "",
		[2371] = "",
		[2372] = "",
		[2377] = "",
		[2379] = "",
		[2384] = "",
		[2385] = "",
		[2386] = "",
	},
	[2379] = {
		[2371] = "",
		[2372] = "",
		[2373] = "",
		[2378] = "",
		[2380] = "",
		[2385] = "",
		[2386] = "",
	},
	[2380] = {
		[2372] = "",
		[2373] = "",
		[2379] = "",
		[2386] = "",
	},
	[2381] = {
		[2374] = "",
		[2375] = "",
		[2382] = "",
		[2861] = "Jump",
		[2875] = "",
	},
	[2382] = {
		[2371] = "",
		[2374] = "",
		[2375] = "",
		[2376] = "",
		[2381] = "",
		[2383] = "",
		[2860] = "",
	},
	[2383] = {
		[2375] = "",
		[2376] = "",
		[2377] = "",
		[2382] = "",
		[2384] = "",
		[2876] = "",
	},
	[2384] = {
		[2376] = "",
		[2377] = "",
		[2378] = "",
		[2383] = "",
		[2385] = "",
	},
	[2385] = {
		[2377] = "",
		[2378] = "",
		[2379] = "",
		[2384] = "",
		[2386] = "",
	},
	[2386] = {
		[2378] = "",
		[2379] = "",
		[2380] = "",
		[2385] = "",
	},
	[2388] = {
		[2389] = "",
		[2397] = "",
		[2398] = "",
	},
	[2389] = {
		[2388] = "",
		[2390] = "",
		[2397] = "",
		[2398] = "",
		[2399] = "",
	},
	[2390] = {
		[2389] = "",
		[2391] = "",
		[2398] = "",
		[2399] = "",
		[2400] = "",
	},
	[2391] = {
		[2390] = "",
		[2392] = "",
		[2399] = "",
		[2400] = "",
		[2401] = "",
	},
	[2392] = {
		[158] = "",
		[2391] = "",
		[2393] = "",
		[2400] = "",
		[2401] = "",
		[2402] = "",
		[2980] = "",
	},
	[2393] = {
		[153] = "",
		[158] = "",
		[159] = "",
		[2392] = "",
		[2394] = "",
		[2401] = "",
		[2402] = "",
		[2403] = "",
		[2980] = "",
	},
	[2394] = {
		[158] = "",
		[159] = "",
		[160] = "",
		[2393] = "",
		[2395] = "",
		[2402] = "",
		[2403] = "",
		[2404] = "",
	},
	[2395] = {
		[159] = "",
		[160] = "",
		[161] = "",
		[2394] = "",
		[2396] = "",
		[2403] = "",
		[2404] = "",
		[2405] = "",
	},
	[2396] = {
		[160] = "",
		[161] = "",
		[162] = "",
		[2395] = "",
		[2404] = "",
		[2405] = "",
		[2902] = "",
		[2903] = "",
	},
	[2397] = {
		[2388] = "",
		[2389] = "",
		[2398] = "",
		[2406] = "",
		[2407] = "",
	},
	[2398] = {
		[2388] = "",
		[2389] = "",
		[2390] = "",
		[2397] = "",
		[2399] = "",
		[2406] = "",
		[2407] = "",
		[2408] = "",
	},
	[2399] = {
		[2389] = "",
		[2390] = "",
		[2391] = "",
		[2398] = "",
		[2400] = "",
		[2407] = "",
		[2408] = "",
		[2409] = "",
	},
	[2400] = {
		[2390] = "",
		[2391] = "",
		[2392] = "",
		[2399] = "",
		[2401] = "",
		[2408] = "",
		[2409] = "",
		[2410] = "",
	},
	[2401] = {
		[2391] = "",
		[2392] = "",
		[2393] = "",
		[2400] = "",
		[2402] = "",
		[2409] = "",
		[2410] = "",
		[2411] = "",
	},
	[2402] = {
		[2392] = "",
		[2393] = "",
		[2394] = "",
		[2401] = "",
		[2403] = "",
		[2410] = "",
		[2411] = "",
		[2412] = "",
	},
	[2403] = {
		[2393] = "",
		[2394] = "",
		[2395] = "",
		[2402] = "",
		[2404] = "",
		[2411] = "",
		[2412] = "",
		[2413] = "",
	},
	[2404] = {
		[2394] = "",
		[2395] = "",
		[2396] = "",
		[2403] = "",
		[2405] = "",
		[2412] = "",
		[2413] = "",
		[2414] = "",
	},
	[2405] = {
		[161] = "",
		[2395] = "",
		[2396] = "",
		[2404] = "",
		[2413] = "",
		[2414] = "",
		[2902] = "",
		[2903] = "",
	},
	[2406] = {
		[2397] = "",
		[2398] = "",
		[2407] = "",
		[2415] = "",
		[2416] = "",
	},
	[2407] = {
		[2397] = "",
		[2398] = "",
		[2399] = "",
		[2406] = "",
		[2408] = "",
		[2415] = "",
		[2416] = "",
		[2417] = "",
	},
	[2408] = {
		[2398] = "",
		[2399] = "",
		[2400] = "",
		[2407] = "",
		[2409] = "",
		[2416] = "",
		[2417] = "",
		[2418] = "",
	},
	[2409] = {
		[2399] = "",
		[2400] = "",
		[2401] = "",
		[2408] = "",
		[2410] = "",
		[2417] = "",
		[2418] = "",
		[2419] = "",
	},
	[2410] = {
		[2400] = "",
		[2401] = "",
		[2402] = "",
		[2409] = "",
		[2411] = "",
		[2418] = "",
		[2419] = "",
		[2420] = "",
	},
	[2411] = {
		[2401] = "",
		[2402] = "",
		[2403] = "",
		[2410] = "",
		[2412] = "",
		[2419] = "",
		[2420] = "",
		[2421] = "",
	},
	[2412] = {
		[2402] = "",
		[2403] = "",
		[2404] = "",
		[2411] = "",
		[2413] = "",
		[2420] = "",
		[2421] = "",
		[2422] = "",
	},
	[2413] = {
		[2403] = "",
		[2404] = "",
		[2405] = "",
		[2412] = "",
		[2414] = "",
		[2421] = "",
		[2422] = "",
		[2423] = "",
	},
	[2414] = {
		[2404] = "",
		[2405] = "",
		[2413] = "",
		[2422] = "",
		[2423] = "",
		[2902] = "",
	},
	[2415] = {
		[2406] = "",
		[2407] = "",
		[2416] = "",
		[2424] = "",
		[2425] = "",
	},
	[2416] = {
		[2406] = "",
		[2407] = "",
		[2408] = "",
		[2415] = "",
		[2417] = "",
		[2424] = "",
		[2425] = "",
		[2426] = "",
	},
	[2417] = {
		[2407] = "",
		[2408] = "",
		[2409] = "",
		[2416] = "",
		[2418] = "",
		[2425] = "",
		[2426] = "",
		[2427] = "",
	},
	[2418] = {
		[2408] = "",
		[2409] = "",
		[2410] = "",
		[2417] = "",
		[2419] = "",
		[2426] = "",
		[2427] = "",
		[2428] = "",
	},
	[2419] = {
		[2409] = "",
		[2410] = "",
		[2411] = "",
		[2418] = "",
		[2420] = "",
		[2427] = "",
		[2428] = "",
		[2429] = "",
	},
	[2420] = {
		[2410] = "",
		[2411] = "",
		[2412] = "",
		[2419] = "",
		[2421] = "",
		[2428] = "",
		[2429] = "",
		[2430] = "",
	},
	[2421] = {
		[2411] = "",
		[2412] = "",
		[2413] = "",
		[2420] = "",
		[2422] = "",
		[2429] = "",
		[2430] = "",
		[2431] = "",
	},
	[2422] = {
		[2412] = "",
		[2413] = "",
		[2414] = "",
		[2421] = "",
		[2423] = "",
		[2430] = "",
		[2431] = "",
		[2432] = "",
	},
	[2423] = {
		[2413] = "",
		[2414] = "",
		[2422] = "",
		[2431] = "",
		[2432] = "",
		[2902] = "",
	},
	[2424] = {
		[2415] = "",
		[2416] = "",
		[2425] = "",
		[2433] = "",
		[2434] = "",
	},
	[2425] = {
		[2415] = "",
		[2416] = "",
		[2417] = "",
		[2424] = "",
		[2426] = "",
		[2433] = "",
		[2434] = "",
		[2435] = "",
	},
	[2426] = {
		[2416] = "",
		[2417] = "",
		[2418] = "",
		[2425] = "",
		[2427] = "",
		[2434] = "",
		[2435] = "",
		[2436] = "",
	},
	[2427] = {
		[2417] = "",
		[2418] = "",
		[2419] = "",
		[2426] = "",
		[2428] = "",
		[2435] = "",
		[2436] = "",
		[2437] = "",
	},
	[2428] = {
		[2418] = "",
		[2419] = "",
		[2420] = "",
		[2427] = "",
		[2429] = "",
		[2436] = "",
		[2437] = "",
		[2438] = "",
	},
	[2429] = {
		[2419] = "",
		[2420] = "",
		[2421] = "",
		[2428] = "",
		[2430] = "",
		[2437] = "",
		[2438] = "",
		[2439] = "",
	},
	[2430] = {
		[2420] = "",
		[2421] = "",
		[2422] = "",
		[2429] = "",
		[2431] = "",
		[2438] = "",
		[2439] = "",
		[2440] = "",
	},
	[2431] = {
		[2421] = "",
		[2422] = "",
		[2423] = "",
		[2430] = "",
		[2432] = "",
		[2439] = "",
		[2440] = "",
		[2441] = "",
	},
	[2432] = {
		[2422] = "",
		[2423] = "",
		[2431] = "",
		[2440] = "",
		[2441] = "",
		[2902] = "",
	},
	[2433] = {
		[2424] = "",
		[2425] = "",
		[2434] = "",
		[2442] = "",
		[2443] = "",
	},
	[2434] = {
		[2424] = "",
		[2425] = "",
		[2426] = "",
		[2433] = "",
		[2435] = "",
		[2442] = "",
		[2443] = "",
		[2444] = "",
	},
	[2435] = {
		[2425] = "",
		[2426] = "",
		[2427] = "",
		[2434] = "",
		[2436] = "",
		[2443] = "",
		[2444] = "",
		[2445] = "",
	},
	[2436] = {
		[2426] = "",
		[2427] = "",
		[2428] = "",
		[2435] = "",
		[2437] = "",
		[2444] = "",
		[2445] = "",
		[2446] = "",
	},
	[2437] = {
		[2427] = "",
		[2428] = "",
		[2429] = "",
		[2436] = "",
		[2438] = "",
		[2445] = "",
		[2446] = "",
		[2447] = "",
	},
	[2438] = {
		[2428] = "",
		[2429] = "",
		[2430] = "",
		[2437] = "",
		[2439] = "",
		[2446] = "",
		[2447] = "",
		[2448] = "",
	},
	[2439] = {
		[2429] = "",
		[2430] = "",
		[2431] = "",
		[2438] = "",
		[2440] = "",
		[2447] = "",
		[2448] = "",
		[2449] = "",
	},
	[2440] = {
		[2430] = "",
		[2431] = "",
		[2432] = "",
		[2439] = "",
		[2441] = "",
		[2448] = "",
		[2449] = "",
		[2450] = "",
	},
	[2441] = {
		[2431] = "",
		[2432] = "",
		[2440] = "",
		[2449] = "",
		[2450] = "",
	},
	[2442] = {
		[2433] = "",
		[2434] = "",
		[2443] = "",
		[2451] = "",
		[2452] = "",
	},
	[2443] = {
		[2433] = "",
		[2434] = "",
		[2435] = "",
		[2442] = "",
		[2444] = "",
		[2451] = "",
		[2452] = "",
		[2453] = "",
	},
	[2444] = {
		[2434] = "",
		[2435] = "",
		[2436] = "",
		[2443] = "",
		[2445] = "",
		[2452] = "",
		[2453] = "",
		[2454] = "",
	},
	[2445] = {
		[2435] = "",
		[2436] = "",
		[2437] = "",
		[2444] = "",
		[2446] = "",
		[2453] = "",
		[2454] = "",
		[2455] = "",
	},
	[2446] = {
		[2436] = "",
		[2437] = "",
		[2438] = "",
		[2445] = "",
		[2447] = "",
		[2454] = "",
		[2455] = "",
		[2456] = "",
	},
	[2447] = {
		[2437] = "",
		[2438] = "",
		[2439] = "",
		[2446] = "",
		[2448] = "",
		[2455] = "",
		[2456] = "",
		[2457] = "",
	},
	[2448] = {
		[2438] = "",
		[2439] = "",
		[2440] = "",
		[2447] = "",
		[2449] = "",
		[2456] = "",
		[2457] = "",
		[2458] = "",
	},
	[2449] = {
		[2439] = "",
		[2440] = "",
		[2441] = "",
		[2448] = "",
		[2450] = "",
		[2457] = "",
		[2458] = "",
		[2459] = "",
	},
	[2450] = {
		[2440] = "",
		[2441] = "",
		[2449] = "",
		[2458] = "",
		[2459] = "",
		[2837] = "",
		[2839] = "",
	},
	[2451] = {
		[2442] = "",
		[2443] = "",
		[2452] = "",
		[2460] = "",
		[2461] = "",
	},
	[2452] = {
		[2442] = "",
		[2443] = "",
		[2444] = "",
		[2451] = "",
		[2453] = "",
		[2460] = "",
		[2461] = "",
		[2462] = "",
	},
	[2453] = {
		[2443] = "",
		[2444] = "",
		[2445] = "",
		[2452] = "",
		[2454] = "",
		[2461] = "",
		[2462] = "",
		[2463] = "",
	},
	[2454] = {
		[2444] = "",
		[2445] = "",
		[2446] = "",
		[2453] = "",
		[2455] = "",
		[2462] = "",
		[2463] = "",
		[2464] = "",
	},
	[2455] = {
		[2445] = "",
		[2446] = "",
		[2447] = "",
		[2454] = "",
		[2456] = "",
		[2463] = "",
		[2464] = "",
		[2465] = "",
	},
	[2456] = {
		[2446] = "",
		[2447] = "",
		[2448] = "",
		[2455] = "",
		[2457] = "",
		[2464] = "",
		[2465] = "",
		[2466] = "",
	},
	[2457] = {
		[2447] = "",
		[2448] = "",
		[2449] = "",
		[2456] = "",
		[2458] = "",
		[2465] = "",
		[2466] = "",
		[2467] = "",
	},
	[2458] = {
		[2448] = "",
		[2449] = "",
		[2450] = "",
		[2457] = "",
		[2459] = "",
		[2466] = "",
		[2467] = "",
		[2468] = "",
	},
	[2459] = {
		[2449] = "",
		[2450] = "",
		[2458] = "",
		[2467] = "",
		[2468] = "",
		[2836] = "",
		[2837] = "",
		[2839] = "",
	},
	[2460] = {
		[103] = "",
		[2451] = "",
		[2452] = "",
		[2461] = "",
	},
	[2461] = {
		[103] = "",
		[104] = "",
		[2451] = "",
		[2452] = "",
		[2453] = "",
		[2460] = "",
		[2462] = "",
	},
	[2462] = {
		[103] = "",
		[104] = "",
		[105] = "",
		[2452] = "",
		[2453] = "",
		[2454] = "",
		[2461] = "",
		[2463] = "",
	},
	[2463] = {
		[104] = "",
		[105] = "",
		[106] = "",
		[2453] = "",
		[2454] = "",
		[2455] = "",
		[2462] = "",
		[2464] = "",
	},
	[2464] = {
		[105] = "",
		[106] = "",
		[107] = "",
		[2454] = "",
		[2455] = "",
		[2456] = "",
		[2463] = "",
		[2465] = "",
	},
	[2465] = {
		[106] = "",
		[107] = "",
		[108] = "",
		[2455] = "",
		[2456] = "",
		[2457] = "",
		[2464] = "",
		[2466] = "",
	},
	[2466] = {
		[107] = "",
		[108] = "",
		[109] = "",
		[2456] = "",
		[2457] = "",
		[2458] = "",
		[2465] = "",
		[2467] = "",
	},
	[2467] = {
		[108] = "",
		[109] = "",
		[110] = "",
		[2457] = "",
		[2458] = "",
		[2459] = "",
		[2466] = "",
		[2468] = "",
	},
	[2468] = {
		[109] = "",
		[110] = "",
		[2458] = "",
		[2459] = "",
		[2467] = "",
		[2836] = "",
		[2837] = "",
	},
	[2470] = {
		[2329] = "",
		[2330] = "",
		[2331] = "",
		[2471] = "",
		[2475] = "",
		[2476] = "",
		[2477] = "",
	},
	[2471] = {
		[2329] = "",
		[2330] = "",
		[2331] = "",
		[2332] = "",
		[2470] = "",
		[2476] = "",
		[2477] = "",
		[2478] = "",
	},
	[2473] = {
		[2331] = "",
		[2332] = "",
		[2333] = "",
		[2474] = "",
		[2479] = "",
		[2480] = "",
	},
	[2474] = {
		[2332] = "",
		[2333] = "",
		[2473] = "",
		[2479] = "",
		[2480] = "",
		[2734] = "",
	},
	[2475] = {
		[923] = "",
		[2372] = "",
		[2373] = "",
		[2379] = "",
		[2470] = "",
		[2476] = "",
		[2481] = "",
		[2482] = "",
	},
	[2476] = {
		[2470] = "",
		[2471] = "",
		[2475] = "",
		[2477] = "",
		[2481] = "",
		[2482] = "",
		[2483] = "",
	},
	[2477] = {
		[2470] = "",
		[2471] = "",
		[2476] = "",
		[2478] = "",
		[2482] = "",
		[2483] = "",
		[2484] = "",
	},
	[2478] = {
		[2471] = "",
		[2477] = "",
		[2479] = "",
		[2483] = "",
		[2484] = "",
		[2485] = "",
	},
	[2479] = {
		[2473] = "",
		[2474] = "",
		[2478] = "",
		[2480] = "",
		[2484] = "",
		[2485] = "",
		[2486] = "",
	},
	[2480] = {
		[2473] = "",
		[2474] = "",
		[2479] = "",
		[2485] = "",
		[2486] = "",
		[2734] = "",
		[2740] = "",
	},
	[2481] = {
		[2372] = "",
		[2373] = "",
		[2379] = "",
		[2475] = "",
		[2476] = "",
		[2482] = "",
		[2487] = "",
		[2488] = "",
	},
	[2482] = {
		[2475] = "",
		[2476] = "",
		[2477] = "",
		[2481] = "",
		[2483] = "",
		[2487] = "",
		[2488] = "",
		[2489] = "",
	},
	[2483] = {
		[2476] = "",
		[2477] = "",
		[2478] = "",
		[2482] = "",
		[2484] = "",
		[2488] = "",
		[2489] = "",
		[2490] = "",
	},
	[2484] = {
		[2477] = "",
		[2478] = "",
		[2479] = "",
		[2483] = "",
		[2485] = "",
		[2489] = "",
		[2490] = "",
		[2491] = "",
	},
	[2485] = {
		[2478] = "",
		[2479] = "",
		[2480] = "",
		[2484] = "",
		[2486] = "",
		[2490] = "",
		[2491] = "",
	},
	[2486] = {
		[2479] = "",
		[2480] = "",
		[2485] = "",
		[2491] = "",
		[2733] = "",
		[2740] = "",
	},
	[2487] = {
		[648] = "",
		[658] = "",
		[2379] = "",
		[2385] = "",
		[2481] = "",
		[2482] = "",
		[2488] = "",
		[3637] = "",
		[3641] = "",
	},
	[2488] = {
		[2481] = "",
		[2482] = "",
		[2483] = "",
		[2487] = "",
		[2489] = "",
		[3637] = "",
		[3639] = "",
		[3640] = "",
		[3641] = "",
		[3663] = "",
	},
	[2489] = {
		[2482] = "",
		[2483] = "",
		[2484] = "",
		[2488] = "",
		[2490] = "",
		[3637] = "",
		[3639] = "",
		[3640] = "",
		[3641] = "",
	},
	[2490] = {
		[2483] = "",
		[2484] = "",
		[2485] = "",
		[2489] = "",
		[2491] = "",
		[3639] = "",
	},
	[2491] = {
		[2484] = "",
		[2485] = "",
		[2486] = "",
		[2490] = "",
		[3639] = "",
	},
	[2493] = {
		[2494] = "",
		[2502] = "",
		[2503] = "",
	},
	[2494] = {
		[2493] = "",
		[2495] = "",
		[2502] = "",
		[2503] = "",
		[2504] = "",
	},
	[2495] = {
		[2494] = "",
		[2496] = "",
		[2503] = "",
		[2504] = "",
		[2505] = "",
	},
	[2496] = {
		[2495] = "",
		[2497] = "",
		[2504] = "",
		[2505] = "",
		[2506] = "",
	},
	[2497] = {
		[2496] = "",
		[2498] = "",
		[2505] = "",
		[2506] = "",
		[2507] = "",
	},
	[2498] = {
		[2497] = "",
		[2499] = "",
		[2506] = "",
		[2507] = "",
		[2508] = "",
	},
	[2499] = {
		[2498] = "",
		[2500] = "",
		[2507] = "",
		[2508] = "",
		[2509] = "",
	},
	[2500] = {
		[2499] = "",
		[2501] = "",
		[2508] = "",
		[2509] = "",
		[2510] = "",
	},
	[2501] = {
		[2500] = "",
		[2509] = "",
		[2510] = "",
	},
	[2502] = {
		[2493] = "",
		[2494] = "",
		[2503] = "",
		[2511] = "",
		[2512] = "",
	},
	[2503] = {
		[2493] = "",
		[2494] = "",
		[2495] = "",
		[2502] = "",
		[2504] = "",
		[2511] = "",
		[2512] = "",
		[2513] = "",
	},
	[2504] = {
		[2494] = "",
		[2495] = "",
		[2496] = "",
		[2503] = "",
		[2505] = "",
		[2512] = "",
		[2513] = "",
		[2514] = "",
	},
	[2505] = {
		[2495] = "",
		[2496] = "",
		[2497] = "",
		[2504] = "",
		[2506] = "",
		[2513] = "",
		[2514] = "",
		[2515] = "",
	},
	[2506] = {
		[2496] = "",
		[2497] = "",
		[2498] = "",
		[2505] = "",
		[2507] = "",
		[2514] = "",
		[2515] = "",
		[2516] = "",
	},
	[2507] = {
		[2497] = "",
		[2498] = "",
		[2499] = "",
		[2506] = "",
		[2508] = "",
		[2515] = "",
		[2516] = "",
		[2517] = "",
	},
	[2508] = {
		[2498] = "",
		[2499] = "",
		[2500] = "",
		[2507] = "",
		[2509] = "",
		[2516] = "",
		[2517] = "",
		[2518] = "",
	},
	[2509] = {
		[2499] = "",
		[2500] = "",
		[2501] = "",
		[2508] = "",
		[2510] = "",
		[2517] = "",
		[2518] = "",
		[2519] = "",
	},
	[2510] = {
		[2500] = "",
		[2501] = "",
		[2509] = "",
		[2518] = "",
		[2519] = "",
	},
	[2511] = {
		[2502] = "",
		[2503] = "",
		[2512] = "",
		[2520] = "",
		[2521] = "",
	},
	[2512] = {
		[2502] = "",
		[2503] = "",
		[2504] = "",
		[2511] = "",
		[2513] = "",
		[2520] = "",
		[2521] = "",
		[2522] = "",
	},
	[2513] = {
		[2503] = "",
		[2504] = "",
		[2505] = "",
		[2512] = "",
		[2514] = "",
		[2521] = "",
		[2522] = "",
		[2523] = "",
	},
	[2514] = {
		[2504] = "",
		[2505] = "",
		[2506] = "",
		[2513] = "",
		[2515] = "",
		[2522] = "",
		[2523] = "",
		[2524] = "",
	},
	[2515] = {
		[2505] = "",
		[2506] = "",
		[2507] = "",
		[2514] = "",
		[2516] = "",
		[2523] = "",
		[2524] = "",
		[2525] = "",
	},
	[2516] = {
		[2506] = "",
		[2507] = "",
		[2508] = "",
		[2515] = "",
		[2517] = "",
		[2524] = "",
		[2525] = "",
		[2526] = "",
	},
	[2517] = {
		[2507] = "",
		[2508] = "",
		[2509] = "",
		[2516] = "",
		[2518] = "",
		[2525] = "",
		[2526] = "",
		[2527] = "",
	},
	[2518] = {
		[2508] = "",
		[2509] = "",
		[2510] = "",
		[2517] = "",
		[2519] = "",
		[2526] = "",
		[2527] = "",
		[2528] = "",
	},
	[2519] = {
		[2509] = "",
		[2510] = "",
		[2518] = "",
		[2527] = "",
		[2528] = "",
	},
	[2520] = {
		[2511] = "",
		[2512] = "",
		[2521] = "",
		[2529] = "",
		[2530] = "",
	},
	[2521] = {
		[2511] = "",
		[2512] = "",
		[2513] = "",
		[2520] = "",
		[2522] = "",
		[2529] = "",
		[2530] = "",
		[2531] = "",
	},
	[2522] = {
		[2512] = "",
		[2513] = "",
		[2514] = "",
		[2521] = "",
		[2523] = "",
		[2530] = "",
		[2531] = "",
		[2532] = "",
	},
	[2523] = {
		[2513] = "",
		[2514] = "",
		[2515] = "",
		[2522] = "",
		[2524] = "",
		[2531] = "",
		[2532] = "",
		[2533] = "",
	},
	[2524] = {
		[2514] = "",
		[2515] = "",
		[2516] = "",
		[2523] = "",
		[2525] = "",
		[2532] = "",
		[2533] = "",
		[2534] = "",
	},
	[2525] = {
		[2515] = "",
		[2516] = "",
		[2517] = "",
		[2524] = "",
		[2526] = "",
		[2533] = "",
		[2534] = "",
		[2535] = "",
	},
	[2526] = {
		[2516] = "",
		[2517] = "",
		[2518] = "",
		[2525] = "",
		[2527] = "",
		[2534] = "",
		[2535] = "",
		[2536] = "",
	},
	[2527] = {
		[2517] = "",
		[2518] = "",
		[2519] = "",
		[2526] = "",
		[2528] = "",
		[2535] = "",
		[2536] = "",
		[2537] = "",
	},
	[2528] = {
		[2518] = "",
		[2519] = "",
		[2527] = "",
		[2536] = "",
		[2537] = "",
		[3265] = "Jump1",
		[3297] = "Jump1",
	},
	[2529] = {
		[2520] = "",
		[2521] = "",
		[2530] = "",
		[2538] = "",
		[2539] = "",
	},
	[2530] = {
		[2520] = "",
		[2521] = "",
		[2522] = "",
		[2529] = "",
		[2531] = "",
		[2538] = "",
		[2539] = "",
		[2540] = "",
	},
	[2531] = {
		[2521] = "",
		[2522] = "",
		[2523] = "",
		[2530] = "",
		[2532] = "",
		[2539] = "",
		[2540] = "",
		[2541] = "",
	},
	[2532] = {
		[2522] = "",
		[2523] = "",
		[2524] = "",
		[2531] = "",
		[2533] = "",
		[2540] = "",
		[2541] = "",
		[2542] = "",
	},
	[2533] = {
		[2523] = "",
		[2524] = "",
		[2525] = "",
		[2532] = "",
		[2534] = "",
		[2541] = "",
		[2542] = "",
		[2543] = "",
	},
	[2534] = {
		[2524] = "",
		[2525] = "",
		[2526] = "",
		[2533] = "",
		[2535] = "",
		[2542] = "",
		[2543] = "",
		[2544] = "",
	},
	[2535] = {
		[2525] = "",
		[2526] = "",
		[2527] = "",
		[2534] = "",
		[2536] = "",
		[2543] = "",
		[2544] = "",
		[2545] = "",
	},
	[2536] = {
		[2526] = "",
		[2527] = "",
		[2528] = "",
		[2535] = "",
		[2537] = "",
		[2544] = "",
		[2545] = "",
		[2546] = "",
	},
	[2537] = {
		[2527] = "",
		[2528] = "",
		[2536] = "",
		[2545] = "",
		[2546] = "",
		[3297] = "Jump",
	},
	[2538] = {
		[2529] = "",
		[2530] = "",
		[2539] = "",
		[2547] = "",
		[2548] = "",
	},
	[2539] = {
		[2529] = "",
		[2530] = "",
		[2531] = "",
		[2538] = "",
		[2540] = "",
		[2547] = "",
		[2548] = "",
		[2549] = "",
	},
	[2540] = {
		[2530] = "",
		[2531] = "",
		[2532] = "",
		[2539] = "",
		[2541] = "",
		[2548] = "",
		[2549] = "",
		[2550] = "",
	},
	[2541] = {
		[2531] = "",
		[2532] = "",
		[2533] = "",
		[2540] = "",
		[2542] = "",
		[2549] = "",
		[2550] = "",
		[2551] = "",
	},
	[2542] = {
		[2532] = "",
		[2533] = "",
		[2534] = "",
		[2541] = "",
		[2543] = "",
		[2550] = "",
		[2551] = "",
		[2552] = "",
	},
	[2543] = {
		[2533] = "",
		[2534] = "",
		[2535] = "",
		[2542] = "",
		[2544] = "",
		[2551] = "",
		[2552] = "",
		[2553] = "",
	},
	[2544] = {
		[2534] = "",
		[2535] = "",
		[2536] = "",
		[2543] = "",
		[2545] = "",
		[2552] = "",
		[2553] = "",
		[2554] = "",
	},
	[2545] = {
		[2535] = "",
		[2536] = "",
		[2537] = "",
		[2544] = "",
		[2546] = "",
		[2553] = "",
		[2554] = "",
		[2555] = "",
	},
	[2546] = {
		[151] = "",
		[152] = "",
		[2536] = "",
		[2537] = "",
		[2545] = "",
		[2554] = "",
		[2555] = "",
	},
	[2547] = {
		[2538] = "",
		[2539] = "",
		[2548] = "",
	},
	[2548] = {
		[2538] = "",
		[2539] = "",
		[2540] = "",
		[2547] = "",
		[2549] = "",
	},
	[2549] = {
		[2539] = "",
		[2540] = "",
		[2541] = "",
		[2548] = "",
		[2550] = "",
	},
	[2550] = {
		[2540] = "",
		[2541] = "",
		[2542] = "",
		[2549] = "",
		[2551] = "",
	},
	[2551] = {
		[148] = "",
		[153] = "",
		[2541] = "",
		[2542] = "",
		[2543] = "",
		[2550] = "",
		[2552] = "",
		[2977] = "Jump",
	},
	[2552] = {
		[148] = "",
		[149] = "",
		[153] = "",
		[2542] = "",
		[2543] = "",
		[2544] = "",
		[2551] = "",
		[2553] = "",
	},
	[2553] = {
		[148] = "",
		[149] = "",
		[153] = "",
		[2543] = "",
		[2544] = "",
		[2545] = "",
		[2552] = "",
		[2554] = "",
	},
	[2554] = {
		[149] = "",
		[2544] = "",
		[2545] = "",
		[2546] = "",
		[2553] = "",
		[2555] = "",
	},
	[2555] = {
		[151] = "",
		[152] = "",
		[157] = "",
		[2545] = "",
		[2546] = "",
		[2554] = "",
	},
	[2556] = {
		[2557] = "",
		[2564] = "",
		[2565] = "",
		[3082] = "",
		[3090] = "",
	},
	[2557] = {
		[2556] = "",
		[2558] = "",
		[2564] = "",
		[2565] = "",
		[2566] = "",
		[3080] = "",
		[3082] = "",
	},
	[2558] = {
		[2557] = "",
		[2559] = "",
		[2565] = "",
		[2566] = "",
		[2567] = "",
		[3080] = "",
		[3081] = "",
		[3082] = "",
	},
	[2559] = {
		[2558] = "",
		[2560] = "",
		[2566] = "",
		[2567] = "",
		[2568] = "",
		[3007] = "",
		[3080] = "",
		[3081] = "",
	},
	[2560] = {
		[2559] = "",
		[2561] = "",
		[2567] = "",
		[2568] = "",
		[2569] = "",
		[3007] = "",
		[3080] = "",
	},
	[2561] = {
		[2560] = "",
		[2562] = "",
		[2568] = "",
		[2569] = "",
		[2570] = "",
		[3010] = "",
	},
	[2562] = {
		[2561] = "",
		[2563] = "",
		[2569] = "",
		[2570] = "",
		[2571] = "",
		[3010] = "",
		[3029] = "",
	},
	[2563] = {
		[2562] = "",
		[2570] = "",
		[2571] = "",
		[3010] = "",
		[3029] = "",
	},
	[2564] = {
		[2556] = "",
		[2557] = "",
		[2565] = "",
		[2572] = "",
		[2573] = "",
		[3090] = "",
	},
	[2565] = {
		[2556] = "",
		[2557] = "",
		[2558] = "",
		[2564] = "",
		[2566] = "",
		[2572] = "",
		[2573] = "",
		[2574] = "",
	},
	[2566] = {
		[2557] = "",
		[2558] = "",
		[2559] = "",
		[2565] = "",
		[2567] = "",
		[2573] = "",
		[2574] = "",
		[2575] = "",
	},
	[2567] = {
		[2558] = "",
		[2559] = "",
		[2560] = "",
		[2566] = "",
		[2568] = "",
		[2574] = "",
		[2575] = "",
		[2576] = "",
	},
	[2568] = {
		[2559] = "",
		[2560] = "",
		[2561] = "",
		[2567] = "",
		[2569] = "",
		[2575] = "",
		[2576] = "",
		[2577] = "",
	},
	[2569] = {
		[2560] = "",
		[2561] = "",
		[2562] = "",
		[2568] = "",
		[2570] = "",
		[2576] = "",
		[2577] = "",
		[2578] = "",
	},
	[2570] = {
		[2561] = "",
		[2562] = "",
		[2563] = "",
		[2569] = "",
		[2571] = "",
		[2577] = "",
		[2578] = "",
		[2579] = "",
	},
	[2571] = {
		[2562] = "",
		[2563] = "",
		[2570] = "",
		[2578] = "",
		[2579] = "",
	},
	[2572] = {
		[2564] = "",
		[2565] = "",
		[2573] = "",
		[2580] = "",
		[2581] = "",
		[3090] = "",
		[3091] = "",
	},
	[2573] = {
		[2564] = "",
		[2565] = "",
		[2566] = "",
		[2572] = "",
		[2574] = "",
		[2580] = "",
		[2581] = "",
		[2582] = "",
	},
	[2574] = {
		[2565] = "",
		[2566] = "",
		[2567] = "",
		[2573] = "",
		[2575] = "",
		[2581] = "",
		[2582] = "",
		[2583] = "",
	},
	[2575] = {
		[2566] = "",
		[2567] = "",
		[2568] = "",
		[2574] = "",
		[2576] = "",
		[2582] = "",
		[2583] = "",
		[2584] = "",
	},
	[2576] = {
		[2567] = "",
		[2568] = "",
		[2569] = "",
		[2575] = "",
		[2577] = "",
		[2583] = "",
		[2584] = "",
		[2585] = "",
	},
	[2577] = {
		[2568] = "",
		[2569] = "",
		[2570] = "",
		[2576] = "",
		[2578] = "",
		[2584] = "",
		[2585] = "",
		[2586] = "",
	},
	[2578] = {
		[2569] = "",
		[2570] = "",
		[2571] = "",
		[2577] = "",
		[2579] = "",
		[2585] = "",
		[2586] = "",
		[2587] = "",
	},
	[2579] = {
		[2570] = "",
		[2571] = "",
		[2578] = "",
		[2586] = "",
		[2587] = "",
	},
	[2580] = {
		[2572] = "",
		[2573] = "",
		[2581] = "",
		[2588] = "",
		[2589] = "",
		[3091] = "",
		[3092] = "",
	},
	[2581] = {
		[2572] = "",
		[2573] = "",
		[2574] = "",
		[2580] = "",
		[2582] = "",
		[2588] = "",
		[2589] = "",
		[2590] = "",
	},
	[2582] = {
		[2573] = "",
		[2574] = "",
		[2575] = "",
		[2581] = "",
		[2583] = "",
		[2589] = "",
		[2590] = "",
		[2591] = "",
	},
	[2583] = {
		[2574] = "",
		[2575] = "",
		[2576] = "",
		[2582] = "",
		[2584] = "",
		[2590] = "",
		[2591] = "",
		[2592] = "",
	},
	[2584] = {
		[2575] = "",
		[2576] = "",
		[2577] = "",
		[2583] = "",
		[2585] = "",
		[2591] = "",
		[2592] = "",
		[2593] = "",
	},
	[2585] = {
		[2576] = "",
		[2577] = "",
		[2578] = "",
		[2584] = "",
		[2586] = "",
		[2592] = "",
		[2593] = "",
		[2594] = "",
	},
	[2586] = {
		[2577] = "",
		[2578] = "",
		[2579] = "",
		[2585] = "",
		[2587] = "",
		[2593] = "",
		[2594] = "",
		[2595] = "",
	},
	[2587] = {
		[2578] = "",
		[2579] = "",
		[2586] = "",
		[2594] = "",
		[2595] = "",
	},
	[2588] = {
		[2580] = "",
		[2581] = "",
		[2589] = "",
		[2596] = "",
		[2597] = "",
		[3091] = "",
		[3092] = "",
	},
	[2589] = {
		[2580] = "",
		[2581] = "",
		[2582] = "",
		[2588] = "",
		[2590] = "",
		[2596] = "",
		[2597] = "",
		[2598] = "",
	},
	[2590] = {
		[2581] = "",
		[2582] = "",
		[2583] = "",
		[2589] = "",
		[2591] = "",
		[2597] = "",
		[2598] = "",
		[2599] = "",
	},
	[2591] = {
		[2582] = "",
		[2583] = "",
		[2584] = "",
		[2590] = "",
		[2592] = "",
		[2598] = "",
		[2599] = "",
		[2600] = "",
	},
	[2592] = {
		[2583] = "",
		[2584] = "",
		[2585] = "",
		[2591] = "",
		[2593] = "",
		[2599] = "",
		[2600] = "",
		[2601] = "",
	},
	[2593] = {
		[2584] = "",
		[2585] = "",
		[2586] = "",
		[2592] = "",
		[2594] = "",
		[2600] = "",
		[2601] = "",
		[2602] = "",
	},
	[2594] = {
		[2585] = "",
		[2586] = "",
		[2587] = "",
		[2593] = "",
		[2595] = "",
		[2601] = "",
		[2602] = "",
		[2603] = "",
	},
	[2595] = {
		[2586] = "",
		[2587] = "",
		[2594] = "",
		[2602] = "",
		[2603] = "",
	},
	[2596] = {
		[2588] = "",
		[2589] = "",
		[2597] = "",
		[2604] = "",
		[2605] = "",
		[3092] = "",
	},
	[2597] = {
		[2588] = "",
		[2589] = "",
		[2590] = "",
		[2596] = "",
		[2598] = "",
		[2604] = "",
		[2605] = "",
		[2606] = "",
	},
	[2598] = {
		[2589] = "",
		[2590] = "",
		[2591] = "",
		[2597] = "",
		[2599] = "",
		[2605] = "",
		[2606] = "",
		[2607] = "",
	},
	[2599] = {
		[2590] = "",
		[2591] = "",
		[2592] = "",
		[2598] = "",
		[2600] = "",
		[2606] = "",
		[2607] = "",
		[2608] = "",
	},
	[2600] = {
		[2591] = "",
		[2592] = "",
		[2593] = "",
		[2599] = "",
		[2601] = "",
		[2607] = "",
		[2608] = "",
		[2609] = "",
	},
	[2601] = {
		[2592] = "",
		[2593] = "",
		[2594] = "",
		[2600] = "",
		[2602] = "",
		[2608] = "",
		[2609] = "",
		[2610] = "",
	},
	[2602] = {
		[2593] = "",
		[2594] = "",
		[2595] = "",
		[2601] = "",
		[2603] = "",
		[2609] = "",
		[2610] = "",
		[2611] = "",
	},
	[2603] = {
		[2594] = "",
		[2595] = "",
		[2602] = "",
		[2610] = "",
		[2611] = "",
	},
	[2604] = {
		[2596] = "",
		[2597] = "",
		[2605] = "",
		[2612] = "",
		[2613] = "",
		[3093] = "",
	},
	[2605] = {
		[2596] = "",
		[2597] = "",
		[2598] = "",
		[2604] = "",
		[2606] = "",
		[2612] = "",
		[2613] = "",
		[2614] = "",
	},
	[2606] = {
		[2597] = "",
		[2598] = "",
		[2599] = "",
		[2605] = "",
		[2607] = "",
		[2613] = "",
		[2614] = "",
		[2615] = "",
	},
	[2607] = {
		[2598] = "",
		[2599] = "",
		[2600] = "",
		[2606] = "",
		[2608] = "",
		[2614] = "",
		[2615] = "",
		[2616] = "",
	},
	[2608] = {
		[2599] = "",
		[2600] = "",
		[2601] = "",
		[2607] = "",
		[2609] = "",
		[2615] = "",
		[2616] = "",
		[2617] = "",
	},
	[2609] = {
		[2600] = "",
		[2601] = "",
		[2602] = "",
		[2608] = "",
		[2610] = "",
		[2616] = "",
		[2617] = "",
		[2618] = "",
	},
	[2610] = {
		[2601] = "",
		[2602] = "",
		[2603] = "",
		[2609] = "",
		[2611] = "",
		[2617] = "",
		[2618] = "",
		[2619] = "",
	},
	[2611] = {
		[2602] = "",
		[2603] = "",
		[2610] = "",
		[2618] = "",
		[2619] = "",
	},
	[2612] = {
		[2604] = "",
		[2605] = "",
		[2613] = "",
		[3093] = "",
		[3094] = "",
	},
	[2613] = {
		[2604] = "",
		[2605] = "",
		[2606] = "",
		[2612] = "",
		[2614] = "",
	},
	[2614] = {
		[2605] = "",
		[2606] = "",
		[2607] = "",
		[2613] = "",
		[2615] = "",
	},
	[2615] = {
		[2606] = "",
		[2607] = "",
		[2608] = "",
		[2614] = "",
		[2616] = "",
	},
	[2616] = {
		[2607] = "",
		[2608] = "",
		[2609] = "",
		[2615] = "",
		[2617] = "",
	},
	[2617] = {
		[2608] = "",
		[2609] = "",
		[2610] = "",
		[2616] = "",
		[2618] = "",
	},
	[2618] = {
		[2609] = "",
		[2610] = "",
		[2611] = "",
		[2617] = "",
		[2619] = "",
	},
	[2619] = {
		[2610] = "",
		[2611] = "",
		[2618] = "",
	},
	[2620] = {
		[2621] = "",
		[2635] = "",
		[2636] = "",
	},
	[2621] = {
		[2620] = "",
		[2622] = "",
		[2635] = "",
		[2636] = "",
		[2637] = "",
	},
	[2622] = {
		[2621] = "",
		[2623] = "",
		[2636] = "",
		[2637] = "",
		[2638] = "",
	},
	[2623] = {
		[2622] = "",
		[2624] = "",
		[2637] = "",
		[2638] = "",
		[2639] = "",
	},
	[2624] = {
		[2623] = "",
		[2625] = "",
		[2638] = "",
		[2639] = "",
		[2640] = "",
	},
	[2625] = {
		[2624] = "",
		[2626] = "",
		[2639] = "",
		[2640] = "",
		[2641] = "",
	},
	[2626] = {
		[2625] = "",
		[2627] = "",
		[2640] = "",
		[2641] = "",
		[2642] = "",
	},
	[2627] = {
		[2626] = "",
		[2628] = "",
		[2641] = "",
		[2642] = "",
		[2643] = "",
	},
	[2628] = {
		[2627] = "",
		[2629] = "",
		[2642] = "",
		[2643] = "",
		[2644] = "",
	},
	[2629] = {
		[2628] = "",
		[2630] = "",
		[2643] = "",
		[2644] = "",
		[2645] = "",
	},
	[2630] = {
		[2629] = "",
		[2631] = "",
		[2644] = "",
		[2645] = "",
		[2646] = "",
	},
	[2631] = {
		[2630] = "",
		[2632] = "",
		[2645] = "",
		[2646] = "",
		[2647] = "",
	},
	[2632] = {
		[2631] = "",
		[2633] = "",
		[2646] = "",
		[2647] = "",
		[2648] = "",
	},
	[2633] = {
		[2632] = "",
		[2647] = "",
		[2648] = "",
		[2649] = "",
	},
	[2635] = {
		[2620] = "",
		[2621] = "",
		[2636] = "",
		[2650] = "",
		[2651] = "",
	},
	[2636] = {
		[2620] = "",
		[2621] = "",
		[2622] = "",
		[2635] = "",
		[2637] = "",
		[2650] = "",
		[2651] = "",
		[2652] = "",
	},
	[2637] = {
		[2621] = "",
		[2622] = "",
		[2623] = "",
		[2636] = "",
		[2638] = "",
		[2651] = "",
		[2652] = "",
		[2653] = "",
	},
	[2638] = {
		[2622] = "",
		[2623] = "",
		[2624] = "",
		[2637] = "",
		[2639] = "",
		[2652] = "",
		[2653] = "",
		[2654] = "",
	},
	[2639] = {
		[2623] = "",
		[2624] = "",
		[2625] = "",
		[2638] = "",
		[2640] = "",
		[2653] = "",
		[2654] = "",
		[2655] = "",
	},
	[2640] = {
		[2624] = "",
		[2625] = "",
		[2626] = "",
		[2639] = "",
		[2641] = "",
		[2654] = "",
		[2655] = "",
		[2656] = "",
	},
	[2641] = {
		[2625] = "",
		[2626] = "",
		[2627] = "",
		[2640] = "",
		[2642] = "",
		[2655] = "",
		[2656] = "",
		[2657] = "",
	},
	[2642] = {
		[2626] = "",
		[2627] = "",
		[2628] = "",
		[2641] = "",
		[2643] = "",
		[2656] = "",
		[2657] = "",
		[2658] = "",
	},
	[2643] = {
		[2627] = "",
		[2628] = "",
		[2629] = "",
		[2642] = "",
		[2644] = "",
		[2657] = "",
		[2658] = "",
		[2659] = "",
	},
	[2644] = {
		[2628] = "",
		[2629] = "",
		[2630] = "",
		[2643] = "",
		[2645] = "",
		[2658] = "",
		[2659] = "",
		[2660] = "",
	},
	[2645] = {
		[2629] = "",
		[2630] = "",
		[2631] = "",
		[2644] = "",
		[2646] = "",
		[2659] = "",
		[2660] = "",
		[2661] = "",
	},
	[2646] = {
		[2630] = "",
		[2631] = "",
		[2632] = "",
		[2645] = "",
		[2647] = "",
		[2660] = "",
		[2661] = "",
		[2662] = "",
	},
	[2647] = {
		[2631] = "",
		[2632] = "",
		[2633] = "",
		[2646] = "",
		[2648] = "",
		[2661] = "",
		[2662] = "",
		[2663] = "",
	},
	[2648] = {
		[2632] = "",
		[2633] = "",
		[2647] = "",
		[2649] = "",
		[2662] = "",
		[2663] = "",
		[2664] = "",
	},
	[2649] = {
		[2633] = "",
		[2648] = "",
		[2663] = "",
		[2664] = "",
		[2807] = "",
		[3689] = "",
	},
	[2650] = {
		[2635] = "",
		[2636] = "",
		[2651] = "",
		[2665] = "",
		[2666] = "",
	},
	[2651] = {
		[2635] = "",
		[2636] = "",
		[2637] = "",
		[2650] = "",
		[2652] = "",
		[2665] = "",
		[2666] = "",
		[2667] = "",
	},
	[2652] = {
		[2636] = "",
		[2637] = "",
		[2638] = "",
		[2651] = "",
		[2653] = "",
		[2666] = "",
		[2667] = "",
		[2668] = "",
	},
	[2653] = {
		[2637] = "",
		[2638] = "",
		[2639] = "",
		[2652] = "",
		[2654] = "",
		[2667] = "",
		[2668] = "",
		[2669] = "",
	},
	[2654] = {
		[2638] = "",
		[2639] = "",
		[2640] = "",
		[2653] = "",
		[2655] = "",
		[2668] = "",
		[2669] = "",
		[2670] = "",
	},
	[2655] = {
		[2639] = "",
		[2640] = "",
		[2641] = "",
		[2654] = "",
		[2656] = "",
		[2669] = "",
		[2670] = "",
		[2671] = "",
	},
	[2656] = {
		[2640] = "",
		[2641] = "",
		[2642] = "",
		[2655] = "",
		[2657] = "",
		[2670] = "",
		[2671] = "",
		[2672] = "",
	},
	[2657] = {
		[2641] = "",
		[2642] = "",
		[2643] = "",
		[2656] = "",
		[2658] = "",
		[2671] = "",
		[2672] = "",
		[2673] = "",
	},
	[2658] = {
		[2642] = "",
		[2643] = "",
		[2644] = "",
		[2657] = "",
		[2659] = "",
		[2672] = "",
		[2673] = "",
		[2674] = "",
	},
	[2659] = {
		[2643] = "",
		[2644] = "",
		[2645] = "",
		[2658] = "",
		[2660] = "",
		[2673] = "",
		[2674] = "",
		[2675] = "",
	},
	[2660] = {
		[2644] = "",
		[2645] = "",
		[2646] = "",
		[2659] = "",
		[2661] = "",
		[2674] = "",
		[2675] = "",
		[2676] = "",
	},
	[2661] = {
		[2645] = "",
		[2646] = "",
		[2647] = "",
		[2660] = "",
		[2662] = "",
		[2675] = "",
		[2676] = "",
		[2677] = "",
	},
	[2662] = {
		[2646] = "",
		[2647] = "",
		[2648] = "",
		[2661] = "",
		[2663] = "",
		[2676] = "",
		[2677] = "",
		[2678] = "",
	},
	[2663] = {
		[2647] = "",
		[2648] = "",
		[2649] = "",
		[2662] = "",
		[2664] = "",
		[2677] = "",
		[2678] = "",
		[2679] = "",
	},
	[2664] = {
		[2648] = "",
		[2649] = "",
		[2663] = "",
		[2678] = "",
		[2679] = "",
		[2807] = "",
		[2808] = "",
		[3689] = "",
	},
	[2665] = {
		[2650] = "",
		[2651] = "",
		[2666] = "",
		[2680] = "",
		[2681] = "",
	},
	[2666] = {
		[2650] = "",
		[2651] = "",
		[2652] = "",
		[2665] = "",
		[2667] = "",
		[2680] = "",
		[2681] = "",
		[2682] = "",
	},
	[2667] = {
		[2651] = "",
		[2652] = "",
		[2653] = "",
		[2666] = "",
		[2668] = "",
		[2681] = "",
		[2682] = "",
		[2683] = "",
	},
	[2668] = {
		[2652] = "",
		[2653] = "",
		[2654] = "",
		[2667] = "",
		[2669] = "",
		[2682] = "",
		[2683] = "",
		[2684] = "",
	},
	[2669] = {
		[2653] = "",
		[2654] = "",
		[2655] = "",
		[2668] = "",
		[2670] = "",
		[2683] = "",
		[2684] = "",
		[2685] = "",
	},
	[2670] = {
		[2654] = "",
		[2655] = "",
		[2656] = "",
		[2669] = "",
		[2671] = "",
		[2684] = "",
		[2685] = "",
		[2686] = "",
	},
	[2671] = {
		[2655] = "",
		[2656] = "",
		[2657] = "",
		[2670] = "",
		[2672] = "",
		[2685] = "",
		[2686] = "",
		[2687] = "",
	},
	[2672] = {
		[2656] = "",
		[2657] = "",
		[2658] = "",
		[2671] = "",
		[2673] = "",
		[2686] = "",
		[2687] = "",
		[2688] = "",
	},
	[2673] = {
		[2657] = "",
		[2658] = "",
		[2659] = "",
		[2672] = "",
		[2674] = "",
		[2687] = "",
		[2688] = "",
		[2689] = "",
	},
	[2674] = {
		[2658] = "",
		[2659] = "",
		[2660] = "",
		[2673] = "",
		[2675] = "",
		[2688] = "",
		[2689] = "",
		[2690] = "",
	},
	[2675] = {
		[2659] = "",
		[2660] = "",
		[2661] = "",
		[2674] = "",
		[2676] = "",
		[2689] = "",
		[2690] = "",
		[2691] = "",
	},
	[2676] = {
		[2660] = "",
		[2661] = "",
		[2662] = "",
		[2675] = "",
		[2677] = "",
		[2690] = "",
		[2691] = "",
		[2692] = "",
	},
	[2677] = {
		[2661] = "",
		[2662] = "",
		[2663] = "",
		[2676] = "",
		[2678] = "",
		[2691] = "",
		[2692] = "",
		[2693] = "",
	},
	[2678] = {
		[2662] = "",
		[2663] = "",
		[2664] = "",
		[2677] = "",
		[2679] = "",
		[2692] = "",
		[2693] = "",
		[2694] = "",
	},
	[2679] = {
		[2663] = "",
		[2664] = "",
		[2678] = "",
		[2693] = "",
		[2694] = "",
		[2807] = "",
		[2808] = "",
	},
	[2680] = {
		[2665] = "",
		[2666] = "",
		[2681] = "",
		[2695] = "",
		[2696] = "",
	},
	[2681] = {
		[2665] = "",
		[2666] = "",
		[2667] = "",
		[2680] = "",
		[2682] = "",
		[2695] = "",
		[2696] = "",
		[2697] = "",
	},
	[2682] = {
		[2666] = "",
		[2667] = "",
		[2668] = "",
		[2681] = "",
		[2683] = "",
		[2696] = "",
		[2697] = "",
		[2698] = "",
	},
	[2683] = {
		[2667] = "",
		[2668] = "",
		[2669] = "",
		[2682] = "",
		[2684] = "",
		[2697] = "",
		[2698] = "",
		[2699] = "",
	},
	[2684] = {
		[2668] = "",
		[2669] = "",
		[2670] = "",
		[2683] = "",
		[2685] = "",
		[2698] = "",
		[2699] = "",
		[2700] = "",
	},
	[2685] = {
		[2669] = "",
		[2670] = "",
		[2671] = "",
		[2684] = "",
		[2686] = "",
		[2699] = "",
		[2700] = "",
		[2701] = "",
	},
	[2686] = {
		[2670] = "",
		[2671] = "",
		[2672] = "",
		[2685] = "",
		[2687] = "",
		[2700] = "",
		[2701] = "",
		[2702] = "",
	},
	[2687] = {
		[2671] = "",
		[2672] = "",
		[2673] = "",
		[2686] = "",
		[2688] = "",
		[2701] = "",
		[2702] = "",
		[2703] = "",
	},
	[2688] = {
		[2672] = "",
		[2673] = "",
		[2674] = "",
		[2687] = "",
		[2689] = "",
		[2702] = "",
		[2703] = "",
		[2704] = "",
	},
	[2689] = {
		[2673] = "",
		[2674] = "",
		[2675] = "",
		[2688] = "",
		[2690] = "",
		[2703] = "",
		[2704] = "",
		[2705] = "",
	},
	[2690] = {
		[2674] = "",
		[2675] = "",
		[2676] = "",
		[2689] = "",
		[2691] = "",
		[2704] = "",
		[2705] = "",
		[2706] = "",
	},
	[2691] = {
		[2675] = "",
		[2676] = "",
		[2677] = "",
		[2690] = "",
		[2692] = "",
		[2705] = "",
		[2706] = "",
		[2707] = "",
	},
	[2692] = {
		[2676] = "",
		[2677] = "",
		[2678] = "",
		[2691] = "",
		[2693] = "",
		[2706] = "",
		[2707] = "",
		[2708] = "",
	},
	[2693] = {
		[2677] = "",
		[2678] = "",
		[2679] = "",
		[2692] = "",
		[2694] = "",
		[2707] = "",
		[2708] = "",
		[2709] = "",
	},
	[2694] = {
		[2678] = "",
		[2679] = "",
		[2693] = "",
		[2708] = "",
		[2709] = "",
	},
	[2695] = {
		[2680] = "",
		[2681] = "",
		[2696] = "",
		[2710] = "",
		[2711] = "",
	},
	[2696] = {
		[2680] = "",
		[2681] = "",
		[2682] = "",
		[2695] = "",
		[2697] = "",
		[2710] = "",
		[2711] = "",
		[2712] = "",
	},
	[2697] = {
		[2681] = "",
		[2682] = "",
		[2683] = "",
		[2696] = "",
		[2698] = "",
		[2711] = "",
		[2712] = "",
		[2713] = "",
	},
	[2698] = {
		[2682] = "",
		[2683] = "",
		[2684] = "",
		[2697] = "",
		[2699] = "",
		[2712] = "",
		[2713] = "",
		[2714] = "",
	},
	[2699] = {
		[2683] = "",
		[2684] = "",
		[2685] = "",
		[2698] = "",
		[2700] = "",
		[2713] = "",
		[2714] = "",
		[2715] = "",
	},
	[2700] = {
		[2684] = "",
		[2685] = "",
		[2686] = "",
		[2699] = "",
		[2701] = "",
		[2714] = "",
		[2715] = "",
		[2716] = "",
	},
	[2701] = {
		[2685] = "",
		[2686] = "",
		[2687] = "",
		[2700] = "",
		[2702] = "",
		[2715] = "",
		[2716] = "",
		[2717] = "",
	},
	[2702] = {
		[2686] = "",
		[2687] = "",
		[2688] = "",
		[2701] = "",
		[2703] = "",
		[2716] = "",
		[2717] = "",
		[2718] = "",
	},
	[2703] = {
		[2687] = "",
		[2688] = "",
		[2689] = "",
		[2702] = "",
		[2704] = "",
		[2717] = "",
		[2718] = "",
		[2719] = "",
	},
	[2704] = {
		[2688] = "",
		[2689] = "",
		[2690] = "",
		[2703] = "",
		[2705] = "",
		[2718] = "",
		[2719] = "",
		[2720] = "",
	},
	[2705] = {
		[2689] = "",
		[2690] = "",
		[2691] = "",
		[2704] = "",
		[2706] = "",
		[2719] = "",
		[2720] = "",
		[2721] = "",
	},
	[2706] = {
		[2690] = "",
		[2691] = "",
		[2692] = "",
		[2705] = "",
		[2707] = "",
		[2720] = "",
		[2721] = "",
		[2722] = "",
	},
	[2707] = {
		[2691] = "",
		[2692] = "",
		[2693] = "",
		[2706] = "",
		[2708] = "",
		[2721] = "",
		[2722] = "",
		[2723] = "",
	},
	[2708] = {
		[2692] = "",
		[2693] = "",
		[2694] = "",
		[2707] = "",
		[2709] = "",
		[2722] = "",
		[2723] = "",
		[2724] = "",
	},
	[2709] = {
		[2693] = "",
		[2694] = "",
		[2708] = "",
		[2723] = "",
		[2724] = "",
	},
	[2710] = {
		[2695] = "",
		[2696] = "",
		[2711] = "",
	},
	[2711] = {
		[2695] = "",
		[2696] = "",
		[2697] = "",
		[2710] = "",
		[2712] = "",
	},
	[2712] = {
		[2696] = "",
		[2697] = "",
		[2698] = "",
		[2711] = "",
		[2713] = "",
	},
	[2713] = {
		[2697] = "",
		[2698] = "",
		[2699] = "",
		[2712] = "",
		[2714] = "",
	},
	[2714] = {
		[2698] = "",
		[2699] = "",
		[2700] = "",
		[2713] = "",
		[2715] = "",
	},
	[2715] = {
		[2699] = "",
		[2700] = "",
		[2701] = "",
		[2714] = "",
		[2716] = "",
	},
	[2716] = {
		[1208] = "",
		[1209] = "",
		[2700] = "",
		[2701] = "",
		[2702] = "",
		[2715] = "",
		[2717] = "",
	},
	[2717] = {
		[1208] = "",
		[1209] = "",
		[1210] = "",
		[2701] = "",
		[2702] = "",
		[2703] = "",
		[2716] = "",
		[2718] = "",
	},
	[2718] = {
		[1209] = "",
		[1210] = "",
		[2702] = "",
		[2703] = "",
		[2704] = "",
		[2717] = "",
		[2719] = "",
	},
	[2719] = {
		[2703] = "",
		[2704] = "",
		[2705] = "",
		[2718] = "",
		[2720] = "",
	},
	[2720] = {
		[2704] = "",
		[2705] = "",
		[2706] = "",
		[2719] = "",
		[2721] = "",
	},
	[2721] = {
		[2705] = "",
		[2706] = "",
		[2707] = "",
		[2720] = "",
		[2722] = "",
	},
	[2722] = {
		[2706] = "",
		[2707] = "",
		[2708] = "",
		[2721] = "",
		[2723] = "",
	},
	[2723] = {
		[2707] = "",
		[2708] = "",
		[2709] = "",
		[2722] = "",
		[2724] = "",
	},
	[2724] = {
		[2708] = "",
		[2709] = "",
		[2723] = "",
	},
	[2725] = {
		[2804] = "",
		[2840] = "",
		[2843] = "",
	},
	[2726] = {
		[3076] = "",
		[3077] = "",
		[3078] = "",
		[3079] = "",
	},
	[2727] = {
		[255] = "",
		[256] = "",
		[263] = "",
		[264] = "",
	},
	[2728] = {
		[199] = "",
		[207] = "",
		[318] = "Jump",
	},
	[2729] = {
		[2319] = "",
		[2326] = "",
		[2333] = "",
		[2730] = "Jump",
	},
	[2730] = {
		[2321] = "",
		[2729] = "",
		[2731] = "",
		[2734] = "",
		[2736] = "",
		[2738] = "",
		[2739] = "",
	},
	[2731] = {
		[2321] = "",
		[2730] = "",
		[2738] = "",
		[2739] = "",
		[2793] = "",
		[2794] = "",
	},
	[2732] = {
		[2733] = "",
	},
	[2733] = {
		[2732] = "",
		[2734] = "",
		[2735] = "",
	},
	[2734] = {
		[2729] = "",
		[2730] = "",
		[2733] = "",
		[2735] = "",
		[2739] = "",
	},
	[2735] = {
		[2729] = "",
		[2733] = "",
		[2734] = "",
		[2736] = "",
	},
	[2736] = {
		[2730] = "",
		[2735] = "",
		[2737] = "",
		[2739] = "",
	},
	[2737] = {
		[2736] = "",
		[2738] = "",
		[2739] = "",
	},
	[2738] = {
		[2730] = "",
		[2731] = "",
		[2737] = "",
		[2739] = "",
		[2744] = "",
	},
	[2739] = {
		[2730] = "",
		[2731] = "",
		[2734] = "",
		[2736] = "",
		[2737] = "",
		[2738] = "",
	},
	[2740] = {
		[2732] = "",
		[2734] = "",
		[2735] = "",
	},
	[2741] = {
		[2735] = "",
		[2736] = "",
		[2740] = "",
		[2742] = "",
	},
	[2742] = {
		[2735] = "",
		[2736] = "",
		[2741] = "",
	},
	[2743] = {
		[2737] = "",
		[2744] = "",
		[2745] = "",
		[2746] = "",
	},
	[2744] = {
		[2738] = "",
		[2743] = "",
		[2745] = "",
		[2746] = "",
	},
	[2745] = {
		[1] = "",
		[8] = "",
		[15] = "",
		[2737] = "",
		[2743] = "",
		[2744] = "",
		[2746] = "",
		[2768] = "",
	},
	[2746] = {
		[2743] = "",
		[2744] = "",
		[2745] = "",
		[2746] = "",
		[2767] = "",
		[2768] = "",
	},
	[2747] = {
		[2748] = "",
		[2752] = "",
	},
	[2748] = {
		[2747] = "",
		[2749] = "",
		[2751] = "",
		[2752] = "",
	},
	[2749] = {
		[2748] = "",
		[2751] = "",
	},
	[2750] = {
		[2751] = "",
		[2754] = "",
		[2755] = "",
	},
	[2751] = {
		[2748] = "",
		[2749] = "",
		[2750] = "",
		[2752] = "",
		[2753] = "",
		[2754] = "",
		[2755] = "",
	},
	[2752] = {
		[2747] = "",
		[2748] = "",
		[2751] = "",
		[2753] = "",
		[2754] = "",
	},
	[2753] = {
		[2751] = "",
		[2752] = "",
		[2754] = "",
		[2769] = "",
		[2770] = "",
	},
	[2754] = {
		[2750] = "",
		[2751] = "",
		[2752] = "",
		[2753] = "",
		[2755] = "",
	},
	[2755] = {
		[2750] = "",
		[2751] = "",
		[2754] = "",
		[2766] = "",
	},
	[2756] = {
		[2757] = "",
		[2759] = "",
	},
	[2757] = {
		[2756] = "",
		[2758] = "",
	},
	[2758] = {
		[2757] = "",
		[2759] = "",
		[2760] = "",
		[2761] = "",
	},
	[2759] = {
		[2756] = "",
		[2758] = "",
		[2760] = "",
		[2761] = "",
	},
	[2760] = {
		[2758] = "",
		[2759] = "",
		[2761] = "",
		[2767] = "",
	},
	[2761] = {
		[2758] = "",
		[2759] = "",
		[2760] = "",
		[2762] = "",
		[2767] = "",
	},
	[2762] = {
		[22] = "",
		[2761] = "",
		[2763] = "",
		[2767] = "",
		[2768] = "",
	},
	[2763] = {
		[22] = "",
		[23] = "",
		[31] = "",
		[38] = "",
		[2762] = "",
		[2764] = "",
		[2766] = "",
	},
	[2764] = {
		[38] = "",
		[2763] = "",
		[2765] = "",
		[2790] = "",
		[2791] = "",
	},
	[2765] = {
		[38] = "",
		[39] = "",
		[40] = "",
		[2764] = "",
		[2783] = "",
		[2790] = "",
		[2791] = "",
	},
	[2766] = {
		[38] = "",
		[2755] = "",
		[2762] = "",
		[2763] = "",
		[2764] = "",
	},
	[2767] = {
		[2746] = "",
		[2760] = "",
		[2761] = "",
		[2762] = "",
		[2768] = "",
	},
	[2768] = {
		[8] = "",
		[15] = "",
		[22] = "",
		[2745] = "",
		[2746] = "",
		[2762] = "",
		[2767] = "",
	},
	[2769] = {
		[2770] = "",
		[2783] = "",
	},
	[2770] = {
		[2769] = "",
		[2771] = "",
		[2785] = "",
	},
	[2771] = {
		[2770] = "",
		[2772] = "",
		[2785] = "",
	},
	[2772] = {
		[2771] = "",
		[2773] = "",
	},
	[2773] = {
		[2772] = "",
		[2774] = "",
	},
	[2774] = {
		[2773] = "",
		[2775] = "",
	},
	[2775] = {
		[2774] = "",
		[2776] = "",
	},
	[2776] = {
		[4] = "",
		[5] = "",
		[6] = "",
		[2775] = "",
		[2777] = "",
	},
	[2777] = {
		[4] = "",
		[5] = "",
		[6] = "",
		[2776] = "",
		[2778] = "Jump1",
	},
	[2778] = {
		[2] = "",
		[3] = "",
		[4] = "",
		[5] = "",
		[2777] = "",
		[2779] = "",
		[2782] = "",
	},
	[2779] = {
		[2778] = "",
		[2780] = "",
		[2781] = "",
		[2782] = "",
	},
	[2780] = {
		[2737] = "",
		[2744] = "",
		[2779] = "",
		[2781] = "",
		[2782] = "",
	},
	[2781] = {
		[2744] = "",
		[2779] = "Jump",
	},
	[2782] = {
		[8] = "",
		[9] = "",
		[10] = "",
		[11] = "",
		[2778] = "",
		[2779] = "",
		[2780] = "",
	},
	[2783] = {
		[2765] = "",
		[2769] = "",
		[2784] = "",
		[2789] = "",
		[2791] = "",
	},
	[2784] = {
		[2783] = "",
		[2785] = "",
		[2789] = "",
		[2791] = "",
	},
	[2785] = {
		[2770] = "",
		[2771] = "",
		[2784] = "",
		[2786] = "",
	},
	[2786] = {
		[2785] = "",
		[2787] = "",
		[2789] = "",
	},
	[2787] = {
		[41] = "",
		[42] = "",
		[2786] = "",
		[2788] = "",
	},
	[2788] = {
		[40] = "",
		[41] = "",
		[42] = "",
		[2787] = "",
		[2789] = "",
		[2790] = "",
	},
	[2789] = {
		[2783] = "",
		[2784] = "",
		[2786] = "",
		[2788] = "",
		[2790] = "",
	},
	[2790] = {
		[38] = "",
		[39] = "",
		[40] = "",
		[41] = "",
		[2764] = "",
		[2765] = "",
		[2788] = "",
		[2789] = "",
		[2791] = "",
	},
	[2791] = {
		[38] = "",
		[39] = "",
		[2764] = "",
		[2765] = "",
		[2783] = "",
		[2784] = "",
		[2790] = "",
	},
	[2792] = {},
	[2793] = {
		[2320] = "",
		[2321] = "",
		[2333] = "",
		[2731] = "Jump",
	},
	[2794] = {
		[2321] = "",
		[2731] = "Jump",
	},
	[2795] = {
		[2338] = "",
	},
	[2796] = {
		[2360] = "",
		[2797] = "",
		[2846] = "",
		[2850] = "",
		[2855] = "",
		[2856] = "",
		[3619] = "",
	},
	[2797] = {
		[2796] = "",
		[2798] = "",
		[2802] = "",
		[2845] = "",
		[2850] = "",
		[3619] = "",
	},
	[2798] = {
		[2797] = "",
		[2799] = "",
		[2800] = "",
		[2801] = "",
		[2844] = "",
		[2845] = "",
		[2857] = "",
		[3619] = "",
	},
	[2799] = {
		[2798] = "",
		[2800] = "",
		[2801] = "",
	},
	[2800] = {
		[2798] = "",
		[2799] = "",
		[2801] = "",
		[2844] = "",
	},
	[2801] = {
		[2798] = "",
		[2799] = "",
		[2800] = "",
		[2802] = "",
		[2843] = "",
		[2844] = "",
		[2845] = "",
	},
	[2802] = {
		[2797] = "",
		[2801] = "",
		[2803] = "",
		[2843] = "",
		[2845] = "",
		[3619] = "",
	},
	[2803] = {
		[2802] = "",
	},
	[2804] = {
		[1996] = "",
		[1997] = "",
		[2347] = "",
		[2350] = "",
		[2351] = "",
		[2353] = "",
		[2354] = "",
		[2725] = "",
		[2842] = "",
		[2844] = "",
		[2852] = "",
		[2853] = "",
	},
	[2805] = {
		[2349] = "",
		[2352] = "",
		[2355] = "",
		[2807] = "",
		[3689] = "",
	},
	[2807] = {
		[2355] = "",
		[2358] = "",
		[2649] = "",
		[2664] = "",
		[2679] = "",
		[2805] = "",
		[2808] = "",
		[3689] = "",
	},
	[2808] = {
		[2203] = "",
		[2204] = "",
		[2355] = "",
		[2358] = "",
		[2664] = "",
		[2679] = "",
		[2807] = "",
	},
	[2809] = {
		[872] = "",
		[2238] = "",
		[2245] = "",
		[2810] = "",
		[2812] = "",
		[2813] = "",
	},
	[2810] = {
		[870] = "",
		[871] = "",
		[872] = "",
		[2809] = "",
		[2811] = "",
		[2812] = "",
		[2813] = "",
		[2817] = "",
	},
	[2811] = {
		[869] = "",
		[870] = "",
		[871] = "",
		[2810] = "",
		[2813] = "",
		[2817] = "",
	},
	[2812] = {
		[2224] = "",
		[2231] = "",
		[2238] = "",
		[2809] = "",
		[2810] = "",
		[2813] = "",
		[2814] = "",
		[2815] = "",
	},
	[2813] = {
		[2809] = "",
		[2810] = "",
		[2811] = "",
		[2812] = "",
		[2814] = "",
		[2815] = "",
	},
	[2814] = {
		[2231] = "",
		[2812] = "",
		[2813] = "",
		[2815] = "",
	},
	[2815] = {
		[2812] = "",
		[2813] = "",
		[2814] = "",
		[2816] = "",
	},
	[2816] = {
		[2815] = "",
		[2817] = "",
	},
	[2817] = {
		[2810] = "",
		[2811] = "",
		[2816] = "",
	},
	[2818] = {
		[2183] = "",
		[2187] = "",
		[2191] = "",
		[2361] = "",
		[2819] = "",
		[2821] = "",
		[2822] = "",
	},
	[2819] = {
		[2179] = "",
		[2183] = "",
		[2187] = "",
		[2818] = "",
		[2820] = "",
		[2821] = "",
		[2822] = "",
		[2823] = "",
	},
	[2820] = {
		[1318] = "",
		[1319] = "",
		[2179] = "",
		[2819] = "",
		[2822] = "",
		[2823] = "",
	},
	[2821] = {
		[283] = "",
		[2362] = "",
		[2818] = "",
		[2819] = "",
		[2822] = "",
		[2824] = "",
		[2825] = "",
	},
	[2822] = {
		[2818] = "",
		[2819] = "",
		[2820] = "",
		[2821] = "",
		[2823] = "",
		[2824] = "",
		[2825] = "",
		[2826] = "",
	},
	[2823] = {
		[1305] = "",
		[1307] = "",
		[2819] = "",
		[2820] = "",
		[2822] = "",
		[2825] = "",
		[2826] = "",
	},
	[2824] = {
		[282] = "",
		[283] = "",
		[2362] = "",
		[2821] = "",
		[2822] = "",
		[2825] = "",
		[2827] = "",
		[2828] = "",
	},
	[2825] = {
		[2821] = "",
		[2822] = "",
		[2823] = "",
		[2824] = "",
		[2826] = "",
		[2827] = "",
		[2828] = "",
		[2829] = "",
	},
	[2826] = {
		[1305] = "",
		[1306] = "",
		[2822] = "",
		[2823] = "",
		[2825] = "",
		[2828] = "",
		[2829] = "",
	},
	[2827] = {
		[282] = "",
		[283] = "",
		[2361] = "",
		[2824] = "",
		[2825] = "",
		[2828] = "",
		[2830] = "",
		[2831] = "",
	},
	[2828] = {
		[2824] = "",
		[2825] = "",
		[2826] = "",
		[2827] = "",
		[2829] = "",
		[2830] = "",
		[2831] = "",
		[2832] = "",
	},
	[2829] = {
		[1304] = "",
		[1305] = "",
		[2825] = "",
		[2826] = "",
		[2828] = "",
		[2831] = "",
		[2832] = "",
	},
	[2830] = {
		[281] = "",
		[283] = "",
		[2827] = "",
		[2828] = "",
		[2831] = "",
		[2833] = "",
		[2834] = "",
	},
	[2831] = {
		[2827] = "",
		[2828] = "",
		[2829] = "",
		[2830] = "",
		[2832] = "",
		[2833] = "",
		[2834] = "",
		[2835] = "",
	},
	[2832] = {
		[1303] = "",
		[1304] = "",
		[2828] = "",
		[2829] = "",
		[2831] = "",
		[2834] = "",
		[2835] = "",
	},
	[2833] = {
		[280] = "",
		[281] = "",
		[2830] = "",
		[2831] = "",
		[2834] = "",
		[2836] = "",
		[2837] = "",
	},
	[2834] = {
		[2830] = "",
		[2831] = "",
		[2832] = "",
		[2833] = "",
		[2835] = "",
		[2836] = "",
		[2837] = "",
		[2839] = "",
	},
	[2835] = {
		[2831] = "",
		[2832] = "",
		[2834] = "",
		[2837] = "",
		[2838] = "",
	},
	[2836] = {
		[2459] = "",
		[2468] = "",
		[2833] = "",
		[2834] = "",
		[2837] = "",
	},
	[2837] = {
		[2450] = "",
		[2459] = "",
		[2468] = "",
		[2833] = "",
		[2834] = "",
		[2835] = "",
		[2836] = "",
		[2839] = "",
	},
	[2838] = {
		[1302] = "",
		[2835] = "",
		[2839] = "",
	},
	[2839] = {
		[2450] = "",
		[2459] = "",
		[2834] = "",
		[2837] = "",
		[2838] = "",
	},
	[2840] = {
		[2725] = "",
		[2841] = "",
		[2842] = "",
		[2843] = "",
		[2844] = "",
	},
	[2841] = {
		[2840] = "",
		[2842] = "",
		[3466] = "",
	},
	[2842] = {
		[1995] = "",
		[1997] = "",
		[2804] = "",
		[2840] = "",
		[2841] = "",
		[2843] = "",
		[2844] = "",
		[2845] = "",
		[3466] = "",
	},
	[2843] = {
		[2725] = "",
		[2801] = "",
		[2802] = "",
		[2840] = "",
		[2842] = "",
		[2844] = "",
		[2845] = "",
	},
	[2844] = {
		[2798] = "",
		[2800] = "",
		[2801] = "",
		[2804] = "",
		[2840] = "",
		[2842] = "",
		[2843] = "",
		[2853] = "",
	},
	[2845] = {
		[2797] = "",
		[2798] = "",
		[2801] = "",
		[2802] = "",
		[2842] = "",
		[2843] = "",
		[3619] = "",
	},
	[2846] = {
		[2208] = "",
		[2215] = "",
		[2796] = "Jump",
		[2857] = "Jump",
	},
	[2847] = {
		[2282] = "",
		[2289] = "",
		[2848] = "",
		[2849] = "",
	},
	[2848] = {
		[2273] = "",
		[2274] = "",
		[2280] = "",
		[2287] = "",
		[2847] = "",
		[2849] = "",
	},
	[2849] = {
		[2280] = "",
		[2287] = "",
		[2294] = "",
		[2295] = "",
		[2847] = "",
		[2848] = "",
	},
	[2850] = {
		[2360] = "",
		[2796] = "",
		[2797] = "",
		[2858] = "",
	},
	[2851] = {
		[2354] = "",
		[2357] = "",
		[2858] = "",
	},
	[2852] = {
		[2804] = "",
		[2853] = "",
	},
	[2853] = {
		[2804] = "",
		[2844] = "",
		[2852] = "",
	},
	[2854] = {
		[288] = "",
		[293] = "",
		[298] = "",
		[2363] = "",
		[2364] = "",
		[2366] = "",
	},
	[2855] = {
		[2207] = "",
		[2360] = "",
		[2796] = "",
	},
	[2856] = {
		[2207] = "",
		[2208] = "",
		[2796] = "Jump",
	},
	[2857] = {
		[2798] = "",
		[2846] = "",
	},
	[2858] = {
		[2354] = "",
		[2357] = "",
		[2360] = "",
		[2850] = "",
		[2851] = "",
	},
	[2859] = {
		[921] = "",
		[922] = "",
		[2371] = "",
	},
	[2860] = {
		[643] = "",
		[644] = "",
		[653] = "",
		[654] = "",
		[2382] = "",
	},
	[2861] = {
		[2367] = "",
		[2374] = "",
		[2381] = "",
	},
	[2862] = {
		[751] = "",
		[752] = "",
		[760] = "",
		[761] = "",
	},
	[2863] = {
		[753] = "",
		[754] = "",
		[761] = "",
		[2864] = "",
		[2869] = "",
		[2872] = "",
		[2873] = "",
	},
	[2864] = {
		[761] = "",
		[763] = "",
		[2863] = "",
		[2869] = "",
		[2872] = "",
		[2873] = "",
	},
	[2865] = {
		[758] = "",
		[2866] = "",
		[2870] = "",
		[2871] = "",
	},
	[2866] = {
		[757] = "",
		[758] = "",
		[2865] = "",
		[2867] = "",
		[2870] = "",
		[2871] = "",
		[2872] = "",
	},
	[2867] = {
		[756] = "",
		[757] = "",
		[758] = "",
		[2866] = "",
		[2868] = "",
		[2871] = "",
		[2872] = "",
		[2873] = "",
	},
	[2868] = {
		[755] = "",
		[756] = "",
		[757] = "",
		[2867] = "",
		[2869] = "",
		[2872] = "",
		[2873] = "",
	},
	[2869] = {
		[754] = "",
		[755] = "",
		[756] = "",
		[2863] = "",
		[2864] = "",
		[2868] = "",
		[2873] = "",
	},
	[2870] = {
		[2865] = "",
		[2866] = "",
		[2871] = "",
	},
	[2871] = {
		[2865] = "",
		[2866] = "",
		[2867] = "",
		[2870] = "",
		[2872] = "",
	},
	[2872] = {
		[2863] = "",
		[2864] = "",
		[2866] = "",
		[2867] = "",
		[2868] = "",
		[2871] = "",
		[2873] = "",
		[2874] = "Jump1",
	},
	[2873] = {
		[2863] = "",
		[2864] = "",
		[2867] = "",
		[2868] = "",
		[2869] = "",
		[2872] = "",
		[2878] = "Jump1",
	},
	[2874] = {
		[777] = "",
		[2871] = "",
		[2872] = "",
		[2873] = "",
	},
	[2875] = {
		[2381] = "",
	},
	[2876] = {
		[2383] = "",
	},
	[2877] = {
		[2859] = "Reset",
	},
	[2878] = {
		[777] = "",
		[779] = "",
		[2873] = "",
	},
	[2879] = {
		[361] = "",
		[362] = "",
		[363] = "",
		[2880] = "",
		[2881] = "",
	},
	[2880] = {
		[360] = "",
		[361] = "",
		[362] = "",
		[2879] = "",
		[2881] = "",
	},
	[2881] = {
		[364] = "",
		[365] = "",
		[366] = "",
		[2879] = "",
		[2880] = "",
		[2882] = "",
	},
	[2882] = {
		[365] = "",
		[366] = "",
		[2881] = "",
	},
	[2883] = {
		[367] = "",
		[371] = "",
		[2884] = "",
	},
	[2884] = {
		[371] = "",
		[375] = "",
		[2883] = "",
		[2885] = "",
	},
	[2885] = {
		[373] = "",
		[375] = "",
		[379] = "",
		[2884] = "",
	},
	[2886] = {
		[384] = "",
		[2887] = "",
		[2888] = "",
	},
	[2887] = {
		[380] = "",
		[384] = "",
		[2886] = "",
	},
	[2888] = {
		[381] = "",
		[382] = "",
		[2886] = "",
		[2889] = "",
	},
	[2889] = {
		[2888] = "",
		[2890] = "",
	},
	[2890] = {
		[2889] = "",
		[2891] = "",
		[2894] = "Jump",
	},
	[2891] = {
		[2890] = "",
		[2892] = "",
		[2894] = "",
	},
	[2892] = {
		[390] = "",
		[2891] = "",
		[2894] = "",
		[2896] = "",
	},
	[2893] = {
		[2890] = "",
	},
	[2894] = {
		[390] = "",
		[2890] = "",
		[2891] = "",
		[2892] = "",
		[2895] = "Jump1",
		[2896] = "",
	},
	[2895] = {
		[390] = "",
		[393] = "",
		[396] = "",
		[2890] = "",
		[2894] = "",
	},
	[2896] = {
		[390] = "",
		[2892] = "",
		[2894] = "",
	},
	[2897] = {
		[355] = "",
		[356] = "",
		[360] = "",
	},
	[2898] = {
		[355] = "",
		[356] = "",
		[357] = "",
	},
	[2899] = {
		[356] = "",
		[357] = "",
		[358] = "",
	},
	[2900] = {
		[362] = "",
		[363] = "",
		[741] = "",
		[750] = "",
		[751] = "",
	},
	[2901] = {
		[355] = "",
		[356] = "",
		[357] = "",
	},
	[2902] = {
		[1257] = "",
		[1268] = "",
		[1279] = "",
		[2396] = "",
		[2405] = "",
		[2414] = "",
		[2423] = "",
		[2432] = "",
		[2903] = "",
	},
	[2903] = {
		[161] = "",
		[162] = "",
		[1246] = "",
		[1257] = "",
		[1268] = "",
		[2396] = "",
		[2405] = "",
		[2902] = "",
	},
	[2904] = {
		[165] = "",
		[166] = "",
		[169] = "",
		[197] = "",
	},
	[2905] = {
		[95] = "",
		[96] = "",
		[100] = "",
		[171] = "",
		[2906] = "",
	},
	[2906] = {
		[90] = "",
		[169] = "",
		[2905] = "",
		[2907] = "",
	},
	[2907] = {
		[167] = "",
		[340] = "",
		[345] = "",
		[350] = "",
		[355] = "",
		[360] = "",
		[2904] = "",
		[2906] = "",
		[2908] = "",
		[2909] = "",
	},
	[2908] = {
		[2907] = "",
		[2909] = "",
		[2911] = "",
		[2916] = "",
	},
	[2909] = {
		[345] = "",
		[350] = "",
		[355] = "",
		[360] = "",
		[2907] = "",
		[2908] = "",
		[2910] = "",
	},
	[2910] = {
		[350] = "",
		[355] = "",
		[360] = "",
		[2909] = "",
		[2916] = "",
	},
	[2911] = {
		[2908] = "",
		[2912] = "",
		[2916] = "",
		[2917] = "",
	},
	[2912] = {
		[2911] = "",
		[2913] = "",
		[2917] = "",
		[2918] = "",
	},
	[2913] = {
		[2912] = "",
		[2914] = "",
		[2917] = "",
		[2918] = "",
		[2919] = "",
	},
	[2914] = {
		[2913] = "",
		[2915] = "",
		[2918] = "",
		[2919] = "",
		[2920] = "",
	},
	[2915] = {
		[1810] = "",
		[1815] = "",
		[2914] = "",
		[2919] = "",
		[2920] = "",
		[2921] = "",
		[2922] = "",
	},
	[2916] = {
		[2908] = "",
		[2910] = "",
		[2911] = "",
		[2917] = "",
	},
	[2917] = {
		[2911] = "",
		[2912] = "",
		[2913] = "",
		[2916] = "",
		[2918] = "",
	},
	[2918] = {
		[2912] = "",
		[2913] = "",
		[2914] = "",
		[2917] = "",
		[2919] = "",
		[2922] = "",
	},
	[2919] = {
		[2913] = "",
		[2914] = "",
		[2915] = "",
		[2918] = "",
		[2920] = "",
		[2922] = "",
	},
	[2920] = {
		[1805] = "",
		[1810] = "",
		[1815] = "",
		[2914] = "",
		[2915] = "",
		[2919] = "",
		[2921] = "",
		[2922] = "",
	},
	[2921] = {
		[1800] = "",
		[1805] = "",
		[1810] = "",
		[2915] = "",
		[2920] = "",
		[2922] = "",
	},
	[2922] = {
		[2915] = "",
		[2918] = "",
		[2919] = "",
		[2920] = "",
		[2921] = "",
		[2923] = "",
	},
	[2923] = {
		[2917] = "",
		[2918] = "",
		[2919] = "",
		[2922] = "",
		[2924] = "",
	},
	[2924] = {
		[2917] = "",
		[2918] = "",
		[2923] = "",
		[2925] = "Jump",
	},
	[2925] = {
		[2908] = "",
		[2910] = "",
		[2911] = "",
		[2912] = "",
		[2917] = "",
		[2918] = "",
		[2924] = "",
		[2926] = "",
	},
	[2926] = {
		[2908] = "",
		[2910] = "",
		[2911] = "",
		[2912] = "",
		[2925] = "",
		[2927] = "",
		[2928] = "",
	},
	[2927] = {
		[2926] = "",
		[2928] = "",
		[2929] = "",
	},
	[2928] = {
		[354] = "",
		[360] = "",
		[2910] = "",
		[2916] = "",
		[2926] = "",
		[2927] = "",
	},
	[2929] = {
		[2927] = "",
		[2930] = "",
		[2937] = "",
		[2938] = "",
	},
	[2930] = {
		[2929] = "",
		[2931] = "",
		[2936] = "",
		[2937] = "",
		[2938] = "",
	},
	[2931] = {
		[2930] = "",
		[2932] = "",
		[2935] = "",
		[2936] = "",
		[2937] = "",
	},
	[2932] = {
		[2931] = "",
		[2933] = "",
		[2934] = "",
		[2935] = "",
		[2936] = "",
	},
	[2933] = {
		[2932] = "",
		[2934] = "",
		[2935] = "",
	},
	[2934] = {
		[2932] = "",
		[2933] = "",
		[2935] = "",
		[2941] = "",
		[2942] = "",
	},
	[2935] = {
		[2931] = "",
		[2932] = "",
		[2933] = "",
		[2934] = "",
		[2936] = "",
		[2940] = "",
		[2941] = "",
		[2942] = "",
	},
	[2936] = {
		[2930] = "",
		[2931] = "",
		[2932] = "",
		[2935] = "",
		[2937] = "",
		[2939] = "",
		[2940] = "",
		[2941] = "",
	},
	[2937] = {
		[2929] = "",
		[2930] = "",
		[2931] = "",
		[2936] = "",
		[2938] = "",
		[2939] = "",
		[2940] = "",
	},
	[2938] = {
		[2929] = "",
		[2930] = "",
		[2937] = "",
		[2939] = "",
	},
	[2939] = {
		[2936] = "",
		[2937] = "",
		[2938] = "",
		[2940] = "",
		[2945] = "",
		[2946] = "",
	},
	[2940] = {
		[2935] = "",
		[2936] = "",
		[2937] = "",
		[2939] = "",
		[2941] = "",
		[2944] = "",
		[2945] = "",
		[2946] = "",
	},
	[2941] = {
		[2934] = "",
		[2935] = "",
		[2936] = "",
		[2940] = "",
		[2942] = "",
		[2943] = "",
		[2944] = "",
		[2945] = "",
	},
	[2942] = {
		[2934] = "",
		[2935] = "",
		[2941] = "",
		[2943] = "",
		[2944] = "",
	},
	[2943] = {
		[2941] = "",
		[2942] = "",
		[2944] = "",
		[2945] = "",
		[2950] = "",
		[2951] = "",
	},
	[2944] = {
		[2940] = "",
		[2941] = "",
		[2942] = "",
		[2943] = "",
		[2945] = "",
		[2949] = "",
		[2950] = "",
		[2951] = "",
	},
	[2945] = {
		[2939] = "",
		[2940] = "",
		[2941] = "",
		[2943] = "",
		[2944] = "",
		[2946] = "",
		[2948] = "",
		[2949] = "",
		[2950] = "",
	},
	[2946] = {
		[2939] = "",
		[2940] = "",
		[2945] = "",
		[2947] = "",
		[2948] = "",
		[2949] = "",
	},
	[2947] = {
		[2946] = "",
		[2948] = "",
		[2949] = "",
		[2955] = "",
	},
	[2948] = {
		[2945] = "",
		[2946] = "",
		[2947] = "",
		[2949] = "",
		[2954] = "",
		[2955] = "",
	},
	[2949] = {
		[2944] = "",
		[2945] = "",
		[2946] = "",
		[2947] = "",
		[2948] = "",
		[2950] = "",
		[2952] = "",
		[2953] = "",
		[2954] = "",
		[2955] = "",
	},
	[2950] = {
		[2943] = "",
		[2944] = "",
		[2945] = "",
		[2949] = "",
		[2951] = "",
		[2952] = "",
		[2953] = "",
		[2954] = "",
	},
	[2951] = {
		[2943] = "",
		[2944] = "",
		[2950] = "",
		[2952] = "",
		[2953] = "",
	},
	[2952] = {
		[2949] = "",
		[2950] = "",
		[2951] = "",
		[2953] = "",
	},
	[2953] = {
		[2949] = "",
		[2950] = "",
		[2951] = "",
		[2952] = "",
		[2954] = "",
	},
	[2954] = {
		[2948] = "",
		[2949] = "",
		[2950] = "",
		[2953] = "",
		[2955] = "",
	},
	[2955] = {
		[2947] = "",
		[2948] = "",
		[2949] = "",
		[2954] = "",
	},
	[2956] = {
		[359] = "",
		[360] = "",
		[2957] = "",
	},
	[2957] = {
		[2956] = "",
		[2958] = "",
	},
	[2958] = {
		[2957] = "",
		[2959] = "Jump",
	},
	[2959] = {
		[2957] = "",
		[2958] = "",
		[2960] = "",
		[2961] = "",
	},
	[2960] = {
		[2959] = "",
		[2961] = "",
		[2962] = "",
		[2963] = "",
	},
	[2961] = {
		[2959] = "",
		[2960] = "",
		[2962] = "",
		[2963] = "",
	},
	[2962] = {
		[2960] = "",
		[2961] = "",
		[2963] = "",
	},
	[2963] = {
		[2960] = "",
		[2961] = "",
		[2962] = "",
	},
	[2964] = {
		[2962] = "",
		[2963] = "",
		[2965] = "",
		[2966] = "",
		[2967] = "",
	},
	[2965] = {
		[2962] = "",
		[2963] = "",
		[2964] = "",
		[2966] = "",
		[2967] = "",
	},
	[2966] = {
		[2964] = "",
		[2965] = "",
		[2967] = "",
	},
	[2967] = {
		[2964] = "",
		[2965] = "",
		[2966] = "",
	},
	[2968] = {
		[149] = "",
		[154] = "",
		[155] = "",
	},
	[2969] = {
		[2390] = "",
		[2391] = "",
		[2392] = "",
		[2970] = "",
		[2975] = "",
		[2976] = "",
	},
	[2970] = {
		[2969] = "",
		[2971] = "",
		[2974] = "",
		[2975] = "",
		[2976] = "",
		[2978] = "",
		[2979] = "",
	},
	[2971] = {
		[2970] = "",
		[2972] = "",
		[2973] = "",
		[2974] = "",
		[2975] = "",
		[2977] = "",
		[2978] = "",
	},
	[2972] = {
		[2549] = "",
		[2550] = "",
		[2551] = "",
		[2971] = "",
		[2973] = "",
		[2974] = "",
		[2977] = "",
	},
	[2973] = {
		[2549] = "",
		[2550] = "",
		[2971] = "",
		[2972] = "",
		[2974] = "",
	},
	[2974] = {
		[2970] = "",
		[2971] = "",
		[2972] = "",
		[2973] = "",
		[2976] = "",
	},
	[2975] = {
		[2969] = "",
		[2970] = "",
		[2971] = "",
		[2976] = "",
	},
	[2976] = {
		[2390] = "",
		[2391] = "",
		[2969] = "",
		[2970] = "",
		[2974] = "",
		[2975] = "",
	},
	[2977] = {
		[148] = "",
		[153] = "",
		[2551] = "",
		[2552] = "",
		[2971] = "Jump",
		[2972] = "Jump",
		[2978] = "",
	},
	[2978] = {
		[2970] = "Jump",
		[2971] = "Jump",
		[2977] = "",
		[2979] = "",
		[2980] = "",
	},
	[2979] = {
		[2978] = "",
		[2980] = "",
	},
	[2980] = {
		[148] = "",
		[153] = "",
		[158] = "",
		[2392] = "",
		[2393] = "",
		[2978] = "Jump",
		[2979] = "Jump",
	},
	[2981] = {
		[2904] = "Reset",
	},
	[2982] = {
		[49] = "",
	},
	[2983] = {
		[146] = "",
		[147] = "",
		[2987] = "",
	},
	[2984] = {
		[2985] = "",
		[2986] = "",
	},
	[2985] = {
		[295] = "",
		[300] = "",
		[2984] = "",
		[2986] = "",
	},
	[2986] = {
		[2984] = "",
		[2985] = "",
	},
	[2987] = {
		[146] = "",
		[147] = "",
		[290] = "",
		[295] = "",
		[300] = "",
		[305] = "",
		[2983] = "",
	},
	[2988] = {
		[2989] = "",
	},
	[2989] = {
		[110] = "",
		[2988] = "",
	},
	[2990] = {
		[1830] = "",
		[2991] = "",
		[3016] = "",
		[3017] = "",
	},
	[2991] = {
		[2990] = "",
		[2992] = "TunnelBearDrop",
	},
	[2992] = {
		[2993] = "DropWait",
	},
	[2993] = {
		[2994] = "",
	},
	[2994] = {
		[2993] = "",
	},
	[2995] = {
		[1781] = "",
	},
	[2996] = {
		[69] = "",
		[74] = "",
		[75] = "",
		[80] = "",
		[81] = "",
		[86] = "",
		[87] = "",
		[93] = "",
		[1775] = "",
		[1780] = "",
		[1785] = "",
		[2997] = "",
		[3681] = "",
	},
	[2997] = {
		[63] = "",
		[68] = "",
		[69] = "",
		[74] = "",
		[75] = "",
		[80] = "",
		[81] = "",
		[87] = "",
		[1770] = "",
		[1775] = "",
		[1780] = "",
		[1785] = "",
		[2996] = "",
		[3681] = "",
	},
	[2998] = {
		[1709] = "",
		[1716] = "",
		[1723] = "",
		[1801] = "",
		[1806] = "",
		[2999] = "",
	},
	[2999] = {
		[1716] = "",
		[1723] = "",
		[1730] = "",
		[1801] = "",
		[1806] = "",
		[1811] = "",
		[2998] = "",
		[3000] = "",
	},
	[3000] = {
		[1723] = "",
		[1730] = "",
		[1737] = "",
		[1806] = "",
		[1811] = "",
		[1816] = "",
		[2999] = "",
		[3001] = "",
	},
	[3001] = {
		[1730] = "",
		[1737] = "",
		[1744] = "",
		[1811] = "",
		[1816] = "",
		[1821] = "",
		[3000] = "",
		[3002] = "",
	},
	[3002] = {
		[1737] = "",
		[1744] = "",
		[1751] = "",
		[1816] = "",
		[1821] = "",
		[1826] = "",
		[3001] = "",
		[3003] = "",
	},
	[3003] = {
		[1744] = "",
		[1751] = "",
		[1758] = "",
		[1821] = "",
		[1826] = "",
		[3002] = "",
		[3004] = "",
	},
	[3004] = {
		[1751] = "",
		[1758] = "",
		[1765] = "",
		[1826] = "",
		[3003] = "",
		[3005] = "",
		[3008] = "",
	},
	[3005] = {
		[1758] = "",
		[1765] = "",
		[3004] = "",
		[3006] = "",
		[3008] = "",
		[3009] = "",
	},
	[3006] = {
		[3005] = "",
		[3007] = "",
		[3008] = "",
		[3009] = "",
		[3010] = "",
	},
	[3007] = {
		[2559] = "MultiJump",
		[2560] = "MultiJump",
		[3006] = "",
		[3009] = "",
		[3010] = "",
	},
	[3008] = {
		[1826] = "",
		[3004] = "",
		[3005] = "",
		[3006] = "",
		[3009] = "",
		[3011] = "",
		[3036] = "",
	},
	[3009] = {
		[3005] = "",
		[3006] = "",
		[3007] = "",
		[3008] = "",
		[3010] = "",
		[3037] = "",
	},
	[3010] = {
		[3006] = "",
		[3007] = "",
		[3009] = "",
		[3027] = "",
		[3029] = "",
	},
	[3011] = {
		[1826] = "",
		[1827] = "",
		[3008] = "",
		[3012] = "",
	},
	[3012] = {
		[1827] = "",
		[1828] = "",
		[3011] = "",
		[3013] = "",
	},
	[3013] = {
		[1828] = "",
		[1829] = "",
		[3012] = "",
		[3014] = "",
	},
	[3014] = {
		[1829] = "",
		[1830] = "",
		[3013] = "",
		[3015] = "",
	},
	[3015] = {
		[1830] = "",
		[3014] = "",
		[3016] = "",
	},
	[3016] = {
		[2990] = "",
		[3015] = "",
		[3024] = "",
	},
	[3017] = {
		[1820] = "",
		[1825] = "",
		[1830] = "",
		[2990] = "",
		[3018] = "",
		[3023] = "",
	},
	[3018] = {
		[3017] = "",
		[3019] = "",
		[3023] = "",
	},
	[3019] = {
		[3018] = "",
	},
	[3020] = {
		[3021] = "",
		[3024] = "",
	},
	[3021] = {
		[3020] = "",
		[3022] = "",
	},
	[3022] = {
		[3021] = "",
		[3023] = "",
	},
	[3023] = {
		[1820] = "",
		[1825] = "",
		[3017] = "",
		[3018] = "",
		[3022] = "",
	},
	[3024] = {
		[3016] = "",
		[3020] = "",
	},
	[3025] = {
		[3024] = "",
	},
	[3026] = {
		[1820] = "",
		[3018] = "",
	},
	[3027] = {
		[3010] = "",
		[3028] = "",
		[3029] = "",
		[3030] = "",
	},
	[3028] = {
		[3027] = "",
		[3029] = "",
		[3030] = "",
	},
	[3029] = {
		[3010] = "",
		[3027] = "",
		[3028] = "",
		[3030] = "",
		[3031] = "",
	},
	[3030] = {
		[3027] = "",
		[3028] = "",
		[3029] = "",
		[3031] = "",
	},
	[3031] = {
		[3029] = "",
		[3030] = "",
		[3032] = "",
		[3033] = "",
		[3034] = "",
		[3035] = "",
	},
	[3032] = {
		[3031] = "",
		[3033] = "",
	},
	[3033] = {
		[3031] = "",
		[3032] = "",
		[3034] = "",
	},
	[3034] = {
		[3031] = "",
		[3033] = "",
		[3035] = "",
	},
	[3035] = {
		[3031] = "",
		[3034] = "",
	},
	[3036] = {
		[3008] = "",
		[3011] = "",
		[3012] = "",
		[3013] = "",
		[3037] = "",
		[3038] = "",
		[3039] = "",
	},
	[3037] = {
		[3007] = "",
		[3009] = "",
		[3010] = "",
		[3036] = "",
		[3038] = "",
		[3039] = "",
	},
	[3038] = {
		[3007] = "",
		[3010] = "",
		[3036] = "",
		[3037] = "",
		[3039] = "",
		[3040] = "",
		[3041] = "",
	},
	[3039] = {
		[3012] = "",
		[3013] = "",
		[3014] = "",
		[3036] = "",
		[3037] = "",
		[3038] = "",
		[3040] = "",
		[3041] = "",
	},
	[3040] = {
		[3013] = "",
		[3014] = "",
		[3038] = "",
		[3039] = "",
		[3041] = "",
		[3042] = "",
		[3043] = "",
	},
	[3041] = {
		[3038] = "",
		[3039] = "",
		[3040] = "",
		[3042] = "",
		[3043] = "",
		[3051] = "Jump",
	},
	[3042] = {
		[3040] = "",
		[3041] = "",
		[3043] = "",
		[3044] = "",
		[3045] = "",
		[3050] = "Jump",
	},
	[3043] = {
		[3014] = "",
		[3015] = "",
		[3040] = "",
		[3041] = "",
		[3042] = "",
		[3044] = "",
		[3045] = "",
	},
	[3044] = {
		[3015] = "",
		[3016] = "",
		[3042] = "",
		[3043] = "",
		[3045] = "",
		[3046] = "",
		[3047] = "",
	},
	[3045] = {
		[3042] = "",
		[3043] = "",
		[3044] = "",
		[3046] = "",
		[3047] = "",
	},
	[3046] = {
		[3044] = "",
		[3045] = "",
		[3047] = "",
		[3048] = "",
		[3049] = "",
	},
	[3047] = {
		[3044] = "",
		[3045] = "",
		[3046] = "",
		[3048] = "",
		[3049] = "",
	},
	[3048] = {
		[3046] = "",
		[3047] = "",
		[3049] = "",
		[3056] = "",
		[3057] = "",
		[3060] = "",
		[3061] = "",
		[3062] = "",
	},
	[3049] = {
		[3046] = "",
		[3047] = "",
		[3048] = "",
		[3056] = "",
		[3057] = "",
	},
	[3050] = {
		[3042] = "",
		[3051] = "",
		[3052] = "",
	},
	[3051] = {
		[3041] = "",
		[3050] = "",
		[3052] = "",
		[3055] = "",
	},
	[3052] = {
		[3050] = "",
		[3051] = "",
		[3053] = "",
		[3054] = "",
		[3055] = "",
	},
	[3053] = {
		[3052] = "",
		[3054] = "",
	},
	[3054] = {
		[3028] = "",
		[3030] = "",
		[3052] = "",
		[3053] = "",
		[3055] = "",
	},
	[3055] = {
		[3027] = "",
		[3028] = "",
		[3030] = "",
		[3051] = "",
		[3052] = "",
		[3054] = "",
	},
	[3056] = {
		[3048] = "",
		[3049] = "",
		[3057] = "",
		[3058] = "",
		[3059] = "",
	},
	[3057] = {
		[3048] = "",
		[3049] = "",
		[3056] = "",
		[3058] = "",
		[3059] = "",
		[3060] = "",
		[3061] = "",
		[3062] = "",
	},
	[3058] = {
		[3056] = "",
		[3057] = "",
		[3059] = "",
		[3061] = "",
		[3062] = "",
	},
	[3059] = {
		[3056] = "",
		[3057] = "",
		[3058] = "",
	},
	[3060] = {
		[3048] = "",
		[3057] = "",
		[3061] = "",
		[3072] = "Jump1",
	},
	[3061] = {
		[3048] = "",
		[3057] = "",
		[3058] = "",
		[3060] = "",
		[3062] = "",
		[3071] = "Jump",
		[3072] = "Jump",
	},
	[3062] = {
		[3048] = "",
		[3057] = "",
		[3058] = "",
		[3061] = "",
		[3063] = "",
		[3065] = "",
		[3066] = "",
		[3071] = "Jump",
	},
	[3063] = {
		[3062] = "",
		[3064] = "",
		[3065] = "",
		[3066] = "",
		[3067] = "",
		[3071] = "Jump",
		[3074] = "Jump",
	},
	[3064] = {
		[2917] = "Jump",
		[3063] = "",
		[3066] = "",
		[3067] = "",
		[3074] = "Jump",
	},
	[3065] = {
		[3062] = "",
		[3063] = "",
		[3066] = "",
		[3068] = "",
	},
	[3066] = {
		[3062] = "",
		[3063] = "",
		[3064] = "",
		[3065] = "",
		[3067] = "",
		[3068] = "",
		[3069] = "",
		[3070] = "",
	},
	[3067] = {
		[2916] = "Jump",
		[2917] = "Jump",
		[3063] = "",
		[3064] = "",
		[3066] = "",
		[3069] = "",
		[3070] = "",
	},
	[3068] = {
		[3065] = "",
		[3066] = "",
		[3069] = "",
	},
	[3069] = {
		[3066] = "",
		[3067] = "",
		[3068] = "",
		[3070] = "",
	},
	[3070] = {
		[2910] = "Jump",
		[2916] = "Jump",
		[2917] = "Jump",
		[2927] = "Jump",
		[3066] = "",
		[3067] = "",
		[3069] = "",
	},
	[3071] = {
		[3061] = "",
		[3062] = "",
		[3063] = "",
		[3072] = "",
		[3073] = "",
		[3074] = "",
		[3075] = "",
	},
	[3072] = {
		[3026] = "",
		[3060] = "",
		[3061] = "",
		[3071] = "",
		[3073] = "",
		[3074] = "",
		[3075] = "",
	},
	[3073] = {
		[3026] = "",
		[3071] = "",
		[3072] = "",
		[3075] = "",
	},
	[3074] = {
		[3063] = "",
		[3064] = "",
		[3071] = "",
		[3072] = "",
		[3075] = "",
	},
	[3075] = {
		[3071] = "",
		[3072] = "",
		[3073] = "",
		[3074] = "",
	},
	[3076] = {
		[2726] = "",
		[3057] = "",
		[3061] = "",
		[3062] = "",
	},
	[3077] = {
		[2726] = "",
		[2931] = "Jump",
		[2932] = "Jump",
		[2933] = "Jump",
		[3079] = "",
	},
	[3078] = {
		[3048] = "",
		[3061] = "",
		[3062] = "",
		[3066] = "",
		[3076] = "",
		[3079] = "",
	},
	[3079] = {
		[2930] = "Jump",
		[2931] = "Jump",
		[2932] = "Jump",
		[3078] = "",
	},
	[3080] = {
		[1763] = "",
		[1764] = "",
		[2557] = "MultiJump",
		[2558] = "MultiJump",
		[2559] = "MultiJump",
		[2560] = "MultiJump",
		[3081] = "",
	},
	[3081] = {
		[1762] = "",
		[1763] = "",
		[2558] = "MultiJump",
		[2559] = "MultiJump",
		[3080] = "",
		[3082] = "",
	},
	[3082] = {
		[2556] = "",
		[2557] = "",
		[2558] = "",
		[3081] = "MultiJump",
		[3083] = "",
	},
	[3083] = {
		[3082] = "",
		[3084] = "Jump",
	},
	[3084] = {
		[3083] = "",
		[3085] = "",
		[3090] = "",
	},
	[3085] = {
		[3084] = "",
		[3086] = "",
		[3090] = "",
	},
	[3086] = {
		[3085] = "",
		[3087] = "",
		[3090] = "",
		[3091] = "",
	},
	[3087] = {
		[3086] = "",
		[3088] = "",
		[3090] = "",
		[3091] = "",
		[3092] = "",
	},
	[3088] = {
		[3087] = "",
		[3089] = "",
		[3091] = "",
		[3092] = "",
	},
	[3089] = {
		[3088] = "",
		[3092] = "",
		[3093] = "",
		[3095] = "MultiJump",
	},
	[3090] = {
		[2556] = "Jump",
		[2564] = "Jump",
		[2572] = "Jump",
		[3082] = "",
		[3083] = "",
		[3084] = "",
		[3085] = "",
		[3086] = "",
		[3087] = "",
		[3091] = "",
	},
	[3091] = {
		[2572] = "Jump",
		[2580] = "Jump",
		[2588] = "Jump",
		[3086] = "",
		[3087] = "",
		[3088] = "",
		[3090] = "",
		[3092] = "",
	},
	[3092] = {
		[2580] = "Jump",
		[2588] = "Jump",
		[2596] = "Jump",
		[3087] = "",
		[3088] = "",
		[3089] = "",
		[3091] = "",
		[3093] = "",
	},
	[3093] = {
		[2604] = "Jump",
		[2612] = "Jump",
		[3089] = "",
		[3092] = "",
		[3094] = "",
	},
	[3094] = {
		[2612] = "Jump",
		[3093] = "",
	},
	[3095] = {
		[3089] = "",
		[3096] = "",
		[3099] = "",
	},
	[3096] = {
		[3087] = "",
		[3088] = "",
		[3095] = "",
		[3097] = "",
		[3099] = "",
	},
	[3097] = {
		[3086] = "",
		[3087] = "",
		[3096] = "",
		[3098] = "",
		[3099] = "",
		[3100] = "",
	},
	[3098] = {
		[3085] = "",
		[3086] = "",
		[3097] = "",
		[3099] = "",
		[3100] = "",
	},
	[3099] = {
		[3095] = "",
		[3096] = "",
		[3097] = "",
		[3098] = "",
		[3100] = "",
	},
	[3100] = {
		[3097] = "",
		[3098] = "",
		[3099] = "",
		[3103] = "MultiJump",
	},
	[3101] = {
		[3099] = "",
		[3102] = "",
	},
	[3102] = {
		[3101] = "",
		[3103] = "",
	},
	[3103] = {
		[3100] = "",
		[3102] = "",
		[3104] = "",
	},
	[3104] = {
		[3103] = "",
		[3105] = "",
	},
	[3105] = {
		[3104] = "",
		[3106] = "",
	},
	[3106] = {
		[3105] = "",
		[3107] = "",
	},
	[3107] = {
		[3106] = "",
		[3108] = "Jump",
	},
	[3108] = {
		[3107] = "",
		[3109] = "Jump",
	},
	[3109] = {
		[3108] = "",
		[3110] = "",
		[3114] = "",
		[3118] = "",
	},
	[3110] = {
		[3109] = "",
		[3114] = "",
		[3118] = "",
		[3119] = "",
	},
	[3111] = {
		[3097] = "",
		[3098] = "",
		[3101] = "",
		[3112] = "",
		[3115] = "",
		[3116] = "",
	},
	[3112] = {
		[3103] = "",
		[3104] = "",
		[3105] = "",
		[3111] = "",
		[3113] = "",
		[3116] = "",
	},
	[3113] = {
		[3104] = "",
		[3105] = "",
		[3106] = "",
		[3112] = "",
		[3114] = "",
	},
	[3114] = {
		[3105] = "",
		[3106] = "",
		[3107] = "",
		[3109] = "",
		[3110] = "",
		[3113] = "",
	},
	[3115] = {
		[3096] = "",
		[3097] = "",
		[3098] = "",
		[3111] = "",
		[3116] = "",
		[3117] = "",
		[3121] = "",
		[3122] = "",
	},
	[3116] = {
		[3111] = "",
		[3112] = "",
		[3115] = "",
		[3117] = "",
		[3121] = "",
	},
	[3117] = {
		[3096] = "",
		[3097] = "",
		[3115] = "",
		[3116] = "",
		[3120] = "",
		[3121] = "",
		[3123] = "",
		[3124] = "",
	},
	[3118] = {
		[3109] = "",
		[3110] = "",
	},
	[3119] = {
		[3110] = "",
		[3121] = "",
	},
	[3120] = {
		[3091] = "",
		[3092] = "",
		[3096] = "",
		[3117] = "",
		[3123] = "",
		[3124] = "",
		[3129] = "",
		[3131] = "",
	},
	[3121] = {
		[3115] = "",
		[3116] = "",
		[3117] = "",
		[3119] = "",
		[3122] = "",
	},
	[3122] = {
		[3115] = "",
		[3121] = "",
		[3123] = "Jump",
	},
	[3123] = {
		[3116] = "",
		[3117] = "",
		[3120] = "",
		[3122] = "",
		[3124] = "",
		[3125] = "",
		[3126] = "",
		[3129] = "",
	},
	[3124] = {
		[3116] = "",
		[3117] = "",
		[3120] = "",
		[3123] = "",
		[3125] = "",
		[3126] = "",
		[3131] = "",
	},
	[3125] = {
		[3123] = "",
		[3124] = "",
		[3126] = "",
		[3127] = "",
		[3129] = "",
		[3130] = "",
	},
	[3126] = {
		[3123] = "",
		[3124] = "",
		[3125] = "",
		[3128] = "",
		[3129] = "",
	},
	[3127] = {
		[3125] = "",
		[3128] = "",
		[3129] = "",
		[3130] = "",
	},
	[3128] = {
		[3126] = "",
		[3127] = "",
		[3129] = "",
	},
	[3129] = {
		[3120] = "",
		[3123] = "",
		[3125] = "",
		[3126] = "",
		[3127] = "",
		[3128] = "",
	},
	[3130] = {
		[3125] = "",
		[3127] = "",
	},
	[3131] = {
		[3091] = "",
		[3092] = "",
		[3120] = "Jump",
		[3124] = "Jump",
		[3132] = "",
	},
	[3132] = {
		[3091] = "",
		[3092] = "",
		[3131] = "",
		[3133] = "",
	},
	[3133] = {
		[3132] = "",
		[3134] = "",
	},
	[3134] = {
		[3133] = "",
		[3135] = "",
	},
	[3135] = {
		[3134] = "",
		[3136] = "",
	},
	[3136] = {
		[3135] = "Jump",
		[3137] = "",
	},
	[3137] = {
		[3136] = "Jump",
		[3138] = "",
	},
	[3138] = {
		[3137] = "Jump",
		[3139] = "",
	},
	[3139] = {
		[3138] = "",
		[3140] = "",
		[3141] = "",
	},
	[3140] = {
		[3139] = "",
		[3141] = "",
	},
	[3141] = {
		[3139] = "",
		[3140] = "",
	},
	[3142] = {
		[471] = "",
		[483] = "",
		[495] = "",
		[3203] = "",
		[3286] = "",
		[3289] = "",
	},
	[3143] = {
		[1585] = "",
		[1587] = "",
		[3144] = "",
		[3147] = "Jump",
	},
	[3144] = {
		[1583] = "",
		[1585] = "",
		[3143] = "",
		[3147] = "Jump",
		[3151] = "Jump",
	},
	[3145] = {
		[1569] = "",
		[1573] = "",
		[1576] = "",
		[3150] = "Jump",
	},
	[3146] = {
		[1576] = "",
		[1580] = "",
		[1583] = "",
		[3151] = "Jump",
	},
	[3147] = {
		[1602] = "Jump",
		[3143] = "",
		[3144] = "",
		[3148] = "",
		[3151] = "",
	},
	[3148] = {
		[1601] = "Jump",
		[3147] = "",
		[3149] = "",
		[3151] = "",
	},
	[3149] = {
		[1576] = "",
		[1599] = "Jump",
		[3148] = "",
		[3150] = "",
		[3151] = "",
	},
	[3150] = {
		[1597] = "Jump",
		[3145] = "",
		[3149] = "",
		[3151] = "",
	},
	[3151] = {
		[1583] = "",
		[3144] = "",
		[3146] = "",
		[3147] = "",
		[3148] = "",
		[3149] = "",
		[3150] = "",
	},
	[3152] = {
		[1608] = "",
		[1609] = "",
		[3153] = "",
		[3154] = "",
		[3155] = "",
	},
	[3153] = {
		[3152] = "",
		[3154] = "",
		[3155] = "",
		[3156] = "",
	},
	[3154] = {
		[1608] = "",
		[1609] = "",
		[3152] = "",
		[3153] = "",
		[3155] = "",
		[3156] = "",
		[3157] = "",
		[3158] = "",
	},
	[3155] = {
		[1609] = "",
		[3152] = "",
		[3153] = "",
		[3154] = "",
		[3156] = "",
		[3157] = "",
	},
	[3156] = {
		[3153] = "",
		[3154] = "",
		[3155] = "",
		[3160] = "Jump",
		[3161] = "Jump",
	},
	[3157] = {
		[1606] = "",
		[1607] = "",
		[1608] = "",
		[3154] = "",
		[3155] = "",
		[3158] = "",
		[3160] = "Jump",
	},
	[3158] = {
		[1606] = "",
		[1607] = "",
		[1608] = "",
		[1609] = "",
		[3154] = "",
		[3157] = "",
		[3159] = "Jump",
	},
	[3159] = {
		[3158] = "",
		[3160] = "",
		[3161] = "",
		[3162] = "",
	},
	[3160] = {
		[3156] = "",
		[3157] = "",
		[3159] = "",
		[3161] = "",
		[3162] = "",
	},
	[3161] = {
		[3156] = "",
		[3159] = "",
		[3160] = "",
		[3162] = "",
		[3163] = "Jump",
	},
	[3162] = {
		[3159] = "",
		[3160] = "",
		[3161] = "",
		[3163] = "Jump",
	},
	[3163] = {
		[1632] = "",
		[1633] = "",
		[1634] = "",
		[3161] = "",
		[3162] = "",
		[3164] = "",
	},
	[3164] = {
		[1634] = "",
		[1635] = "",
		[3153] = "",
		[3155] = "",
		[3163] = "",
		[3165] = "Jump",
	},
	[3165] = {
		[1646] = "",
		[1651] = "",
		[1656] = "",
		[3164] = "",
		[3166] = "",
	},
	[3166] = {
		[1609] = "",
		[1610] = "",
		[1651] = "",
		[1656] = "",
		[1661] = "",
		[3165] = "",
	},
	[3167] = {
		[1514] = "",
		[1515] = "",
		[3168] = "",
	},
	[3168] = {
		[3167] = "",
		[3169] = "",
	},
	[3169] = {
		[3168] = "",
		[3170] = "",
		[3172] = "",
	},
	[3170] = {
		[3169] = "",
		[3171] = "",
		[3172] = "",
	},
	[3171] = {
		[3170] = "",
		[3172] = "",
	},
	[3172] = {
		[3169] = "",
		[3170] = "",
		[3171] = "",
		[3173] = "",
	},
	[3173] = {
		[3172] = "",
		[3175] = "",
		[3185] = "",
	},
	[3174] = {
		[3175] = "",
		[3176] = "",
		[3185] = "",
		[3186] = "Jump1",
		[3192] = "",
	},
	[3175] = {
		[3173] = "",
		[3174] = "",
		[3176] = "",
		[3177] = "",
		[3182] = "",
		[3185] = "",
		[3192] = "",
	},
	[3176] = {
		[3174] = "",
		[3175] = "",
		[3182] = "",
		[3190] = "",
		[3191] = "",
		[3192] = "",
	},
	[3177] = {
		[3175] = "",
		[3178] = "",
		[3180] = "",
		[3181] = "",
		[3182] = "",
	},
	[3178] = {
		[990] = "",
		[1001] = "",
		[1012] = "",
		[3177] = "",
		[3179] = "",
		[3180] = "",
	},
	[3179] = {
		[46] = "",
		[52] = "",
		[58] = "",
		[141] = "",
		[990] = "",
		[1001] = "",
		[1012] = "",
		[3178] = "",
		[3180] = "",
	},
	[3180] = {
		[105] = "",
		[114] = "",
		[123] = "",
		[132] = "",
		[3177] = "",
		[3178] = "",
		[3179] = "",
		[3181] = "",
	},
	[3181] = {
		[3177] = "",
		[3180] = "",
		[3182] = "",
		[3183] = "",
	},
	[3182] = {
		[2417] = "",
		[2426] = "",
		[2435] = "",
		[2444] = "",
		[3175] = "",
		[3176] = "",
		[3177] = "",
		[3181] = "",
		[3192] = "",
	},
	[3183] = {
		[3181] = "",
		[3184] = "DropWait",
	},
	[3184] = {},
	[3185] = {
		[3173] = "",
		[3174] = "",
		[3175] = "",
		[3187] = "Jump1",
	},
	[3186] = {
		[3174] = "",
		[3187] = "",
		[3188] = "",
	},
	[3187] = {
		[3185] = "",
		[3186] = "",
		[3188] = "",
	},
	[3188] = {
		[3186] = "",
		[3187] = "",
		[3189] = "",
	},
	[3189] = {
		[611] = "",
		[612] = "",
		[623] = "",
		[624] = "",
		[3188] = "",
	},
	[3190] = {
		[612] = "Jump",
		[613] = "Jump",
		[614] = "Jump",
		[615] = "Jump",
		[3176] = "",
		[3191] = "",
		[3192] = "",
	},
	[3191] = {
		[148] = "Jump",
		[2392] = "Jump",
		[2400] = "Jump",
		[2401] = "Jump",
		[2540] = "Jump",
		[2551] = "Jump",
		[2552] = "Jump",
		[3176] = "",
		[3190] = "",
		[3192] = "",
	},
	[3192] = {
		[2392] = "Jump",
		[2400] = "Jump",
		[2401] = "Jump",
		[3174] = "",
		[3175] = "",
		[3176] = "",
		[3182] = "",
		[3190] = "",
		[3191] = "",
	},
	[3193] = {
		[1520] = "",
		[1521] = "",
		[1691] = "",
		[1692] = "",
		[1693] = "",
		[3194] = "",
	},
	[3194] = {
		[1520] = "",
		[1521] = "",
		[1692] = "",
		[1693] = "",
		[1694] = "",
		[1695] = "",
		[3193] = "",
	},
	[3195] = {
		[411] = "",
		[423] = "",
		[1556] = "",
		[1557] = "",
		[3196] = "",
	},
	[3196] = {
		[423] = "",
		[3195] = "",
		[3197] = "",
	},
	[3197] = {
		[1859] = "",
		[1866] = "",
		[3196] = "",
		[3198] = "",
		[3199] = "",
	},
	[3198] = {
		[1838] = "",
		[1839] = "",
		[1853] = "",
		[1861] = "",
		[1866] = "",
		[1867] = "",
		[3197] = "",
		[3199] = "",
		[3200] = "",
	},
	[3199] = {
		[3197] = "",
		[3198] = "",
		[3200] = "",
	},
	[3200] = {
		[3210] = "Jump",
	},
	[3201] = {
		[447] = "",
		[459] = "",
		[3202] = "",
		[3203] = "",
		[3204] = "",
		[3207] = "",
	},
	[3202] = {
		[423] = "",
		[435] = "",
		[3201] = "",
		[3204] = "",
		[3207] = "",
	},
	[3203] = {
		[459] = "",
		[471] = "",
		[3142] = "",
		[3201] = "",
		[3286] = "",
		[3289] = "",
	},
	[3204] = {
		[3201] = "",
		[3202] = "",
		[3205] = "",
	},
	[3205] = {
		[3204] = "",
		[3206] = "",
		[3209] = "",
	},
	[3206] = {
		[1852] = "",
		[1859] = "",
		[1866] = "",
		[3205] = "",
		[3208] = "",
		[3209] = "",
	},
	[3207] = {
		[3201] = "",
		[3202] = "",
		[3208] = "",
	},
	[3208] = {
		[3206] = "",
		[3207] = "",
		[3209] = "",
	},
	[3209] = {
		[1845] = "",
		[1852] = "",
		[1859] = "",
		[3205] = "",
		[3206] = "",
		[3208] = "",
	},
	[3210] = {
		[3213] = "",
		[3216] = "",
		[3218] = "",
		[3230] = "",
		[3231] = "",
		[3232] = "",
		[3233] = "",
		[3237] = "",
	},
	[3211] = {
		[1832] = "",
		[1833] = "",
		[1839] = "",
		[1840] = "",
		[3212] = "",
		[3213] = "Jump1",
		[3237] = "Jump1",
	},
	[3212] = {
		[1831] = "",
		[1832] = "",
		[1838] = "",
		[1839] = "",
		[3211] = "",
		[3213] = "Jump1",
		[3236] = "Jump1",
	},
	[3213] = {
		[3210] = "MultiJump",
		[3211] = "",
		[3212] = "",
		[3230] = "Jump",
		[3236] = "",
		[3237] = "",
	},
	[3214] = {
		[3215] = "Jump1",
		[3217] = "MultiJump",
	},
	[3215] = {
		[3214] = "",
		[3216] = "MultiJump",
		[3237] = "",
		[3293] = "",
	},
	[3216] = {
		[3210] = "",
		[3211] = "",
		[3212] = "",
		[3215] = "",
		[3217] = "",
		[3218] = "",
		[3221] = "",
		[3237] = "",
	},
	[3217] = {
		[3214] = "",
		[3215] = "",
		[3216] = "Jump1",
		[3221] = "Jump1",
		[3223] = "",
	},
	[3218] = {
		[3210] = "",
		[3216] = "",
		[3219] = "Jump1",
		[3221] = "",
		[3224] = "",
	},
	[3219] = {
		[3218] = "",
		[3220] = "",
		[3222] = "",
		[3310] = "",
		[3311] = "",
	},
	[3220] = {
		[3210] = "",
		[3213] = "",
		[3216] = "",
		[3219] = "",
		[3310] = "",
	},
	[3221] = {
		[3216] = "",
		[3217] = "",
		[3218] = "",
		[3223] = "",
		[3224] = "",
	},
	[3222] = {
		[3219] = "",
		[3221] = "",
		[3225] = "",
		[3309] = "",
		[3310] = "",
	},
	[3223] = {
		[3217] = "",
		[3221] = "Jump1",
		[3224] = "",
		[3226] = "",
		[3229] = "",
	},
	[3224] = {
		[3218] = "Jump1",
		[3221] = "Jump1",
		[3223] = "",
		[3225] = "",
		[3227] = "",
		[3229] = "",
	},
	[3225] = {
		[3222] = "Jump1",
		[3224] = "",
		[3227] = "",
		[3228] = "",
	},
	[3226] = {
		[3223] = "Jump1",
		[3227] = "",
		[3229] = "",
	},
	[3227] = {
		[3224] = "Jump1",
		[3226] = "",
		[3229] = "",
	},
	[3228] = {
		[3225] = "Jump1",
	},
	[3229] = {
		[3223] = "Jump1",
		[3224] = "Jump1",
		[3226] = "",
		[3227] = "",
	},
	[3230] = {
		[3210] = "MultiJump",
		[3213] = "",
		[3231] = "Jump1",
		[3235] = "",
		[3236] = "",
	},
	[3231] = {
		[3210] = "Jump1",
		[3230] = "",
		[3232] = "",
		[3235] = "",
		[3238] = "",
	},
	[3232] = {
		[3210] = "Jump1",
		[3231] = "",
		[3233] = "",
		[3238] = "",
		[3239] = "",
	},
	[3233] = {
		[3210] = "Jump1",
		[3232] = "",
		[3234] = "",
		[3240] = "",
	},
	[3234] = {
		[3233] = "",
	},
	[3235] = {
		[3230] = "",
		[3231] = "Jump1",
		[3236] = "",
		[3238] = "",
	},
	[3236] = {
		[1831] = "",
		[3212] = "",
		[3213] = "",
		[3230] = "Jump1",
		[3235] = "Jump1",
		[3237] = "",
	},
	[3237] = {
		[1833] = "",
		[3211] = "",
		[3213] = "",
		[3215] = "",
		[3236] = "",
		[3293] = "",
	},
	[3238] = {
		[3231] = "Jump1",
		[3232] = "Jump1",
		[3235] = "",
	},
	[3239] = {
		[3232] = "Jump1",
		[3240] = "",
	},
	[3240] = {
		[3233] = "Jump1",
		[3239] = "",
	},
	[3241] = {
		[1899] = "",
		[1900] = "",
		[2628] = "",
		[2641] = "",
		[2642] = "",
		[3242] = "",
		[3243] = "",
		[3261] = "",
	},
	[3242] = {
		[1900] = "",
		[2628] = "",
		[2629] = "",
		[2643] = "",
		[2644] = "",
		[3241] = "",
		[3243] = "",
		[3244] = "",
		[3245] = "",
	},
	[3243] = {
		[1893] = "",
		[1900] = "",
		[3242] = "",
		[3244] = "",
		[3245] = "",
		[3252] = "",
	},
	[3244] = {
		[2628] = "",
		[2629] = "",
		[2630] = "",
		[2643] = "",
		[2644] = "",
		[2645] = "",
		[3242] = "",
		[3243] = "",
		[3245] = "",
		[3246] = "",
		[3247] = "",
	},
	[3245] = {
		[3242] = "",
		[3243] = "",
		[3244] = "",
		[3246] = "",
		[3247] = "",
		[3252] = "",
		[3253] = "",
	},
	[3246] = {
		[2629] = "",
		[2630] = "",
		[2631] = "",
		[2644] = "",
		[2645] = "",
		[2646] = "",
		[3244] = "",
		[3245] = "",
		[3247] = "",
		[3248] = "",
		[3249] = "",
	},
	[3247] = {
		[3244] = "",
		[3245] = "",
		[3246] = "",
		[3248] = "",
		[3249] = "",
		[3252] = "",
		[3253] = "",
		[3254] = "",
	},
	[3248] = {
		[2630] = "",
		[2631] = "",
		[2632] = "",
		[2645] = "",
		[2646] = "",
		[2647] = "",
		[3246] = "",
		[3247] = "",
		[3249] = "",
		[3250] = "",
		[3251] = "",
	},
	[3249] = {
		[3246] = "",
		[3247] = "",
		[3248] = "",
		[3250] = "",
		[3251] = "",
		[3253] = "",
		[3254] = "",
	},
	[3250] = {
		[2632] = "",
		[2633] = "",
		[2647] = "",
		[2648] = "",
		[2649] = "",
		[3248] = "",
		[3249] = "",
		[3251] = "",
		[3255] = "",
		[3256] = "",
	},
	[3251] = {
		[3248] = "",
		[3249] = "",
		[3250] = "",
		[3254] = "",
		[3255] = "",
		[3260] = "",
	},
	[3252] = {
		[1893] = "",
		[3243] = "",
		[3245] = "",
		[3247] = "",
		[3253] = "",
	},
	[3253] = {
		[1932] = "",
		[1933] = "",
		[1934] = "",
		[3245] = "",
		[3247] = "",
		[3249] = "",
		[3252] = "",
		[3254] = "",
	},
	[3254] = {
		[1932] = "",
		[1933] = "",
		[1934] = "",
		[3247] = "",
		[3249] = "",
		[3251] = "",
		[3253] = "",
	},
	[3255] = {
		[3250] = "",
		[3251] = "",
		[3256] = "",
		[3257] = "Jump1",
		[3260] = "",
	},
	[3256] = {
		[3250] = "",
		[3255] = "",
		[3257] = "Jump1",
		[3259] = "Jump1",
	},
	[3257] = {
		[3255] = "",
		[3256] = "",
		[3258] = "",
		[3259] = "",
		[3260] = "",
	},
	[3258] = {
		[2349] = "",
		[2352] = "",
		[2649] = "",
		[2805] = "",
		[3257] = "",
		[3259] = "",
	},
	[3259] = {
		[2648] = "",
		[2649] = "",
		[3256] = "",
		[3257] = "",
		[3258] = "",
	},
	[3260] = {
		[3251] = "",
		[3255] = "",
		[3257] = "Jump1",
	},
	[3261] = {
		[3241] = "",
		[3262] = "",
	},
	[3262] = {
		[1888] = "",
		[2638] = "",
		[3261] = "",
		[3263] = "",
		[3266] = "",
		[3281] = "",
	},
	[3263] = {
		[2623] = "",
		[2638] = "",
		[2653] = "",
		[3264] = "",
		[3275] = "",
		[3280] = "",
		[3297] = "",
		[3298] = "",
	},
	[3264] = {
		[2653] = "",
		[2668] = "",
		[2683] = "",
		[3263] = "",
		[3265] = "",
		[3280] = "",
		[3298] = "",
	},
	[3265] = {
		[2528] = "",
		[3264] = "Jump",
		[3297] = "",
	},
	[3266] = {
		[3262] = "",
		[3267] = "",
		[3281] = "",
		[3282] = "",
	},
	[3267] = {
		[3266] = "",
		[3268] = "",
		[3282] = "",
	},
	[3268] = {
		[3267] = "",
		[3269] = "",
		[3283] = "",
		[3284] = "",
		[3285] = "",
		[3302] = "",
	},
	[3269] = {
		[3268] = "",
		[3270] = "",
		[3283] = "",
		[3284] = "",
		[3285] = "",
		[3302] = "",
	},
	[3270] = {
		[3269] = "",
		[3271] = "",
		[3272] = "",
		[3288] = "Jump",
	},
	[3271] = {
		[3204] = "",
		[3206] = "",
		[3209] = "",
		[3270] = "",
		[3272] = "",
		[3286] = "",
		[3289] = "",
	},
	[3272] = {
		[3270] = "",
		[3271] = "",
		[3286] = "",
		[3287] = "Jump",
		[3288] = "Jump",
		[3289] = "",
	},
	[3273] = {
		[3274] = "",
		[3287] = "",
		[3288] = "",
	},
	[3274] = {
		[3273] = "",
		[3275] = "Jump",
	},
	[3275] = {
		[519] = "",
		[531] = "",
		[543] = "",
		[3263] = "",
		[3276] = "",
		[3279] = "",
		[3280] = "",
		[3298] = "",
	},
	[3276] = {
		[2505] = "",
		[2506] = "",
		[2507] = "",
		[2508] = "",
		[3275] = "",
		[3298] = "",
		[3299] = "",
	},
	[3277] = {
		[3278] = "",
	},
	[3278] = {
		[3277] = "",
		[3279] = "",
	},
	[3279] = {
		[3275] = "Jump",
		[3278] = "",
		[3280] = "",
	},
	[3280] = {
		[3263] = "",
		[3264] = "",
		[3275] = "Jump",
		[3279] = "",
	},
	[3281] = {
		[3262] = "",
		[3263] = "",
		[3266] = "",
		[3282] = "",
		[3283] = "",
		[3284] = "",
	},
	[3282] = {
		[3266] = "",
		[3267] = "",
		[3281] = "",
		[3283] = "",
		[3284] = "",
	},
	[3283] = {
		[3268] = "",
		[3269] = "",
		[3281] = "",
		[3282] = "",
		[3284] = "",
	},
	[3284] = {
		[1874] = "",
		[1881] = "",
		[1888] = "",
		[3268] = "",
		[3269] = "",
		[3281] = "",
		[3282] = "",
		[3283] = "",
		[3285] = "",
	},
	[3285] = {
		[1867] = "",
		[1874] = "",
		[1881] = "",
		[3268] = "",
		[3269] = "",
		[3284] = "",
	},
	[3286] = {
		[3142] = "",
		[3203] = "",
		[3271] = "",
		[3272] = "",
		[3287] = "Jump",
	},
	[3287] = {
		[3272] = "",
		[3273] = "",
		[3286] = "",
		[3288] = "",
	},
	[3288] = {
		[3270] = "",
		[3272] = "",
		[3273] = "",
		[3287] = "",
	},
	[3289] = {
		[3142] = "",
		[3203] = "",
		[3205] = "",
		[3208] = "",
		[3271] = "",
		[3272] = "",
	},
	[3290] = {
		[1956] = "",
		[1961] = "",
		[1965] = "",
		[3291] = "",
		[3292] = "",
	},
	[3291] = {
		[1965] = "",
		[1969] = "",
		[1973] = "",
		[3290] = "",
		[3304] = "",
	},
	[3292] = {
		[1961] = "",
		[1965] = "",
		[2017] = "",
		[2018] = "",
		[2024] = "",
		[2031] = "",
		[3290] = "",
		[3686] = "",
	},
	[3293] = {
		[1833] = "",
		[3215] = "",
		[3237] = "",
	},
	[3294] = {
		[2017] = "",
		[2023] = "",
		[2024] = "",
		[3295] = "",
	},
	[3295] = {
		[2022] = "",
		[3294] = "",
		[3296] = "",
	},
	[3296] = {
		[2006] = "",
		[2013] = "",
		[2020] = "",
		[2021] = "",
		[3295] = "",
	},
	[3297] = {
		[152] = "",
		[2528] = "",
		[2537] = "",
		[3263] = "",
		[3265] = "",
		[3298] = "",
	},
	[3298] = {
		[3263] = "",
		[3264] = "",
		[3275] = "",
		[3276] = "",
		[3297] = "",
	},
	[3299] = {
		[531] = "",
		[543] = "",
		[2504] = "",
		[3276] = "",
	},
	[3300] = {
		[3301] = "",
	},
	[3301] = {
		[3300] = "",
		[3302] = "",
	},
	[3302] = {
		[3268] = "",
		[3269] = "",
		[3301] = "",
	},
	[3303] = {
		[3304] = "",
		[3305] = "",
	},
	[3304] = {
		[1965] = "",
		[3291] = "",
		[3303] = "",
	},
	[3305] = {
		[1956] = "",
		[1961] = "",
		[3303] = "",
	},
	[3306] = {
		[3218] = "",
		[3311] = "",
	},
	[3307] = {
		[3306] = "Reset",
	},
	[3308] = {
		[3307] = "Reset",
		[3309] = "",
	},
	[3309] = {
		[3222] = "",
		[3308] = "",
		[3310] = "",
	},
	[3310] = {
		[3219] = "",
		[3220] = "",
		[3222] = "",
		[3309] = "",
	},
	[3311] = {
		[3219] = "",
		[3306] = "",
	},
	[3312] = {
		[3145] = "",
		[3313] = "",
		[3320] = "",
		[3321] = "",
	},
	[3313] = {
		[1576] = "",
		[3145] = "",
		[3146] = "",
		[3312] = "",
		[3314] = "",
		[3320] = "",
		[3321] = "",
		[3322] = "",
	},
	[3314] = {
		[1576] = "",
		[1583] = "",
		[3145] = "",
		[3146] = "",
		[3313] = "",
		[3315] = "",
		[3321] = "",
		[3322] = "",
		[3323] = "",
	},
	[3315] = {
		[1576] = "",
		[1583] = "",
		[1585] = "",
		[1586] = "",
		[3146] = "",
		[3314] = "",
		[3316] = "",
		[3322] = "",
		[3323] = "",
		[3324] = "",
	},
	[3316] = {
		[1585] = "",
		[1586] = "",
		[3144] = "",
		[3146] = "",
		[3315] = "",
		[3317] = "",
		[3323] = "",
		[3324] = "",
		[3325] = "",
	},
	[3317] = {
		[408] = "",
		[421] = "",
		[422] = "",
		[423] = "",
		[3144] = "",
		[3316] = "",
		[3324] = "",
		[3325] = "",
		[3326] = "",
	},
	[3320] = {
		[3312] = "",
		[3313] = "",
		[3321] = "",
		[3328] = "",
		[3329] = "",
	},
	[3321] = {
		[3312] = "",
		[3313] = "",
		[3314] = "",
		[3320] = "",
		[3322] = "",
		[3328] = "",
		[3329] = "",
		[3330] = "",
	},
	[3322] = {
		[3313] = "",
		[3314] = "",
		[3315] = "",
		[3321] = "",
		[3323] = "",
		[3329] = "",
		[3330] = "",
		[3331] = "",
	},
	[3323] = {
		[3314] = "",
		[3315] = "",
		[3316] = "",
		[3322] = "",
		[3324] = "",
		[3330] = "",
		[3331] = "",
		[3332] = "",
	},
	[3324] = {
		[3315] = "",
		[3316] = "",
		[3317] = "",
		[3323] = "",
		[3325] = "",
		[3331] = "",
		[3332] = "",
		[3333] = "",
	},
	[3325] = {
		[3316] = "",
		[3317] = "",
		[3324] = "",
		[3326] = "",
		[3332] = "",
		[3333] = "",
		[3334] = "",
	},
	[3326] = {
		[409] = "",
		[421] = "",
		[422] = "",
		[423] = "",
		[434] = "",
		[3317] = "",
		[3325] = "",
		[3333] = "",
		[3334] = "",
		[3335] = "",
	},
	[3328] = {
		[3320] = "",
		[3321] = "",
		[3329] = "",
		[3336] = "",
		[3337] = "",
	},
	[3329] = {
		[3320] = "",
		[3321] = "",
		[3322] = "",
		[3328] = "",
		[3330] = "",
		[3336] = "",
		[3337] = "",
		[3338] = "",
	},
	[3330] = {
		[3321] = "",
		[3322] = "",
		[3323] = "",
		[3329] = "",
		[3331] = "",
		[3337] = "",
		[3338] = "",
		[3339] = "",
	},
	[3331] = {
		[3322] = "",
		[3323] = "",
		[3324] = "",
		[3330] = "",
		[3332] = "",
		[3338] = "",
		[3339] = "",
		[3340] = "",
	},
	[3332] = {
		[3323] = "",
		[3324] = "",
		[3325] = "",
		[3331] = "",
		[3333] = "",
		[3339] = "",
		[3340] = "",
		[3341] = "",
	},
	[3333] = {
		[3324] = "",
		[3325] = "",
		[3326] = "",
		[3332] = "",
		[3334] = "",
		[3340] = "",
		[3341] = "",
		[3342] = "",
	},
	[3334] = {
		[3325] = "",
		[3326] = "",
		[3333] = "",
		[3335] = "",
		[3341] = "",
		[3342] = "",
		[3343] = "",
	},
	[3335] = {
		[422] = "",
		[434] = "",
		[447] = "",
		[459] = "",
		[3326] = "",
		[3334] = "",
		[3342] = "",
		[3343] = "",
	},
	[3336] = {
		[3328] = "",
		[3329] = "",
		[3337] = "",
		[3344] = "",
		[3345] = "",
	},
	[3337] = {
		[3328] = "",
		[3329] = "",
		[3330] = "",
		[3336] = "",
		[3338] = "",
		[3344] = "",
		[3345] = "",
		[3346] = "",
	},
	[3338] = {
		[3329] = "",
		[3330] = "",
		[3331] = "",
		[3337] = "",
		[3339] = "",
		[3345] = "",
		[3346] = "",
		[3347] = "",
	},
	[3339] = {
		[3330] = "",
		[3331] = "",
		[3332] = "",
		[3338] = "",
		[3340] = "",
		[3346] = "",
		[3347] = "",
		[3348] = "",
	},
	[3340] = {
		[3331] = "",
		[3332] = "",
		[3333] = "",
		[3339] = "",
		[3341] = "",
		[3347] = "",
		[3348] = "",
		[3349] = "",
	},
	[3341] = {
		[3332] = "",
		[3333] = "",
		[3334] = "",
		[3340] = "",
		[3342] = "",
		[3348] = "",
		[3349] = "",
		[3350] = "",
	},
	[3342] = {
		[3333] = "",
		[3334] = "",
		[3335] = "",
		[3341] = "",
		[3343] = "",
		[3349] = "",
		[3350] = "",
		[3351] = "",
	},
	[3343] = {
		[435] = "",
		[447] = "",
		[459] = "",
		[3205] = "",
		[3207] = "",
		[3208] = "",
		[3334] = "",
		[3335] = "",
		[3342] = "",
		[3350] = "",
		[3351] = "",
	},
	[3344] = {
		[3336] = "",
		[3337] = "",
		[3345] = "",
		[3352] = "",
		[3353] = "",
	},
	[3345] = {
		[3336] = "",
		[3337] = "",
		[3338] = "",
		[3344] = "",
		[3346] = "",
		[3352] = "",
		[3353] = "",
		[3354] = "",
	},
	[3346] = {
		[3337] = "",
		[3338] = "",
		[3339] = "",
		[3345] = "",
		[3347] = "",
		[3353] = "",
		[3354] = "",
		[3355] = "",
	},
	[3347] = {
		[3338] = "",
		[3339] = "",
		[3340] = "",
		[3346] = "",
		[3348] = "",
		[3354] = "",
		[3355] = "",
		[3356] = "",
	},
	[3348] = {
		[3339] = "",
		[3340] = "",
		[3341] = "",
		[3347] = "",
		[3349] = "",
		[3355] = "",
		[3356] = "",
		[3357] = "",
	},
	[3349] = {
		[3340] = "",
		[3341] = "",
		[3342] = "",
		[3348] = "",
		[3350] = "",
		[3356] = "",
		[3357] = "",
		[3358] = "",
	},
	[3350] = {
		[3341] = "",
		[3342] = "",
		[3343] = "",
		[3349] = "",
		[3351] = "",
		[3357] = "",
		[3358] = "",
		[3359] = "",
	},
	[3351] = {
		[435] = "",
		[447] = "",
		[459] = "",
		[3205] = "",
		[3206] = "",
		[3208] = "",
		[3342] = "",
		[3343] = "",
		[3350] = "",
		[3358] = "",
		[3359] = "",
	},
	[3352] = {
		[3344] = "",
		[3345] = "",
		[3353] = "",
		[3360] = "",
		[3361] = "",
	},
	[3353] = {
		[3344] = "",
		[3345] = "",
		[3346] = "",
		[3352] = "",
		[3354] = "",
		[3360] = "",
		[3361] = "",
		[3362] = "",
	},
	[3354] = {
		[3345] = "",
		[3346] = "",
		[3347] = "",
		[3353] = "",
		[3355] = "",
		[3361] = "",
		[3362] = "",
		[3363] = "",
	},
	[3355] = {
		[3346] = "",
		[3347] = "",
		[3348] = "",
		[3354] = "",
		[3356] = "",
		[3362] = "",
		[3363] = "",
		[3364] = "",
	},
	[3356] = {
		[3347] = "",
		[3348] = "",
		[3349] = "",
		[3355] = "",
		[3357] = "",
		[3363] = "",
		[3364] = "",
		[3365] = "",
	},
	[3357] = {
		[3348] = "",
		[3349] = "",
		[3350] = "",
		[3356] = "",
		[3358] = "",
		[3364] = "",
		[3365] = "",
		[3366] = "",
	},
	[3358] = {
		[3349] = "",
		[3350] = "",
		[3351] = "",
		[3357] = "",
		[3359] = "",
		[3365] = "",
		[3366] = "",
		[3367] = "",
	},
	[3359] = {
		[447] = "",
		[459] = "",
		[3206] = "",
		[3350] = "",
		[3351] = "",
		[3358] = "",
		[3366] = "",
		[3367] = "",
	},
	[3360] = {
		[3352] = "",
		[3353] = "",
		[3361] = "",
		[3368] = "",
		[3392] = "",
	},
	[3361] = {
		[3352] = "",
		[3353] = "",
		[3354] = "",
		[3360] = "",
		[3362] = "",
		[3368] = "",
		[3370] = "",
		[3392] = "",
		[3393] = "",
	},
	[3362] = {
		[3353] = "",
		[3354] = "",
		[3355] = "",
		[3361] = "",
		[3363] = "",
		[3370] = "",
		[3371] = "",
		[3393] = "",
	},
	[3363] = {
		[3354] = "",
		[3355] = "",
		[3356] = "",
		[3362] = "",
		[3364] = "",
		[3370] = "",
		[3371] = "",
		[3372] = "",
	},
	[3364] = {
		[3355] = "",
		[3356] = "",
		[3357] = "",
		[3363] = "",
		[3365] = "",
		[3371] = "",
		[3372] = "",
		[3373] = "",
	},
	[3365] = {
		[3356] = "",
		[3357] = "",
		[3358] = "",
		[3364] = "",
		[3366] = "",
		[3372] = "",
		[3373] = "",
		[3374] = "",
	},
	[3366] = {
		[3357] = "",
		[3358] = "",
		[3359] = "",
		[3365] = "",
		[3367] = "",
		[3373] = "",
		[3374] = "",
		[3375] = "",
	},
	[3367] = {
		[3206] = "",
		[3358] = "",
		[3359] = "",
		[3366] = "",
		[3374] = "",
		[3375] = "",
	},
	[3368] = {
		[3360] = "",
		[3361] = "",
		[3376] = "",
		[3377] = "",
		[3392] = "",
		[3393] = "",
	},
	[3370] = {
		[3361] = "",
		[3362] = "",
		[3363] = "",
		[3371] = "",
		[3377] = "",
		[3378] = "",
		[3379] = "",
		[3393] = "",
	},
	[3371] = {
		[3362] = "",
		[3363] = "",
		[3364] = "",
		[3370] = "",
		[3372] = "",
		[3378] = "",
		[3379] = "",
		[3380] = "",
	},
	[3372] = {
		[3363] = "",
		[3364] = "",
		[3365] = "",
		[3371] = "",
		[3373] = "",
		[3379] = "",
		[3380] = "",
		[3381] = "",
	},
	[3373] = {
		[3364] = "",
		[3365] = "",
		[3366] = "",
		[3372] = "",
		[3374] = "",
		[3380] = "",
		[3381] = "",
		[3382] = "",
	},
	[3374] = {
		[3365] = "",
		[3366] = "",
		[3367] = "",
		[3373] = "",
		[3375] = "",
		[3381] = "",
		[3382] = "",
		[3383] = "",
	},
	[3375] = {
		[1866] = "",
		[3198] = "",
		[3206] = "",
		[3366] = "",
		[3367] = "",
		[3374] = "",
		[3382] = "",
		[3383] = "",
	},
	[3376] = {
		[3368] = "",
		[3377] = "",
		[3384] = "",
		[3385] = "",
		[3392] = "",
	},
	[3377] = {
		[3368] = "",
		[3370] = "",
		[3376] = "",
		[3378] = "",
		[3384] = "",
		[3385] = "",
		[3386] = "",
		[3392] = "",
	},
	[3378] = {
		[3370] = "",
		[3371] = "",
		[3377] = "",
		[3379] = "",
		[3385] = "",
		[3386] = "",
		[3387] = "",
	},
	[3379] = {
		[3370] = "",
		[3371] = "",
		[3372] = "",
		[3378] = "",
		[3380] = "",
		[3386] = "",
		[3387] = "",
		[3388] = "",
	},
	[3380] = {
		[3371] = "",
		[3372] = "",
		[3373] = "",
		[3379] = "",
		[3381] = "",
		[3387] = "",
		[3388] = "",
		[3389] = "",
	},
	[3381] = {
		[3372] = "",
		[3373] = "",
		[3374] = "",
		[3380] = "",
		[3382] = "",
		[3388] = "",
		[3389] = "",
		[3390] = "",
	},
	[3382] = {
		[3373] = "",
		[3374] = "",
		[3375] = "",
		[3381] = "",
		[3383] = "",
		[3389] = "",
		[3390] = "",
	},
	[3383] = {
		[1866] = "",
		[3198] = "",
		[3211] = "",
		[3374] = "",
		[3375] = "",
		[3382] = "",
		[3390] = "",
	},
	[3384] = {
		[3376] = "",
		[3377] = "",
		[3385] = "",
	},
	[3385] = {
		[3376] = "",
		[3377] = "",
		[3378] = "",
		[3384] = "",
		[3386] = "",
	},
	[3386] = {
		[3377] = "",
		[3378] = "",
		[3379] = "",
		[3385] = "",
		[3387] = "",
	},
	[3387] = {
		[3378] = "",
		[3379] = "",
		[3380] = "",
		[3386] = "",
		[3388] = "",
	},
	[3388] = {
		[1846] = "",
		[1853] = "",
		[3379] = "",
		[3380] = "",
		[3381] = "",
		[3387] = "",
		[3389] = "",
	},
	[3389] = {
		[1846] = "",
		[1852] = "",
		[1853] = "",
		[3200] = "",
		[3380] = "",
		[3381] = "",
		[3382] = "",
		[3388] = "",
		[3390] = "",
	},
	[3390] = {
		[1853] = "",
		[1866] = "",
		[3198] = "",
		[3200] = "",
		[3381] = "",
		[3382] = "",
		[3383] = "",
		[3389] = "",
	},
	[3392] = {
		[3360] = "",
		[3361] = "",
		[3368] = "",
		[3376] = "",
		[3377] = "",
		[3394] = "",
	},
	[3393] = {
		[3361] = "",
		[3362] = "",
		[3368] = "",
		[3370] = "",
		[3394] = "",
	},
	[3394] = {
		[3392] = "",
		[3393] = "",
	},
	[3395] = {
		[3177] = "DropWait",
	},
	[3396] = {
		[929] = "",
		[930] = "",
		[1036] = "",
		[3397] = "",
		[3398] = "",
		[3415] = "",
	},
	[3397] = {
		[3396] = "",
		[3415] = "",
		[3416] = "",
	},
	[3398] = {
		[929] = "",
		[3396] = "",
		[3415] = "",
	},
	[3399] = {
		[3169] = "",
		[3170] = "",
		[3171] = "",
		[3173] = "",
		[3400] = "",
		[3403] = "",
	},
	[3400] = {
		[3399] = "",
		[3401] = "",
		[3402] = "",
		[3403] = "",
		[3404] = "",
		[3416] = "",
	},
	[3401] = {
		[3400] = "",
		[3402] = "",
		[3403] = "",
		[3418] = "",
	},
	[3402] = {
		[937] = "",
		[938] = "",
		[939] = "",
		[3400] = "",
		[3401] = "",
		[3403] = "",
		[3404] = "",
		[3417] = "",
	},
	[3403] = {
		[3399] = "",
		[3400] = "",
		[3401] = "",
		[3402] = "",
		[3404] = "",
		[3405] = "Jump",
	},
	[3404] = {
		[3400] = "",
		[3402] = "",
		[3403] = "",
		[3417] = "",
	},
	[3405] = {
		[3399] = "",
		[3400] = "",
		[3401] = "",
		[3403] = "",
		[3406] = "Jump",
	},
	[3406] = {
		[3405] = "",
		[3407] = "",
	},
	[3407] = {
		[3406] = "",
		[3408] = "DiamondGlider",
	},
	[3408] = {
		[424] = "",
		[436] = "",
		[448] = "",
		[460] = "",
		[472] = "",
		[1503] = "",
		[1506] = "",
		[3409] = "",
	},
	[3409] = {
		[3408] = "",
		[3410] = "Diamond1",
	},
	[3410] = {
		[3409] = "Diamond3",
		[3411] = "",
	},
	[3411] = {
		[3410] = "",
		[3412] = "Diamond1",
	},
	[3412] = {
		[3411] = "Diamond3",
		[3413] = "",
	},
	[3413] = {
		[3412] = "",
		[3414] = "Diamond1",
	},
	[3414] = {
		[3413] = "Diamond2",
	},
	[3415] = {
		[3396] = "",
		[3397] = "",
		[3398] = "",
		[3416] = "",
	},
	[3416] = {
		[3397] = "",
		[3400] = "Jump",
		[3415] = "",
	},
	[3417] = {
		[925] = "",
		[3402] = "Jump",
		[3418] = "",
	},
	[3418] = {
		[938] = "",
		[939] = "",
		[3401] = "Jump",
		[3417] = "",
	},
	[3419] = {
		[1015] = "",
		[3420] = "",
		[3421] = "",
		[3423] = "",
		[3426] = "",
		[3427] = "",
	},
	[3420] = {
		[1003] = "",
		[1004] = "",
		[3419] = "",
	},
	[3421] = {
		[3425] = "",
		[3426] = "",
		[3427] = "",
		[3428] = "",
		[3429] = "",
	},
	[3422] = {
		[1018] = "Jump",
		[3423] = "",
		[3424] = "",
	},
	[3423] = {
		[1017] = "Jump",
		[3422] = "",
	},
	[3424] = {
		[3422] = "",
		[3425] = "",
	},
	[3425] = {
		[3421] = "",
		[3424] = "Jump",
		[3426] = "",
		[3427] = "",
		[3428] = "",
	},
	[3426] = {
		[1777] = "",
		[1782] = "",
		[1787] = "",
		[3421] = "",
		[3425] = "",
		[3427] = "",
		[3429] = "",
	},
	[3427] = {
		[1806] = "",
		[2999] = "",
		[3421] = "",
		[3425] = "",
		[3426] = "",
		[3428] = "",
		[3429] = "",
	},
	[3428] = {
		[1734] = "",
		[1736] = "",
		[1737] = "",
		[3000] = "",
		[3421] = "",
		[3425] = "",
		[3427] = "",
		[3429] = "",
	},
	[3429] = {
		[3421] = "",
		[3426] = "",
		[3427] = "",
		[3428] = "",
	},
	[3430] = {
		[947] = "",
		[3431] = "Jump",
		[3432] = "",
		[3434] = "",
		[3457] = "",
		[3458] = "",
	},
	[3431] = {
		[1113] = "",
		[1124] = "",
		[1135] = "",
		[1146] = "",
		[1157] = "",
		[3430] = "",
		[3432] = "",
		[3433] = "",
	},
	[3432] = {
		[3430] = "",
		[3433] = "Jump",
		[3457] = "",
		[3458] = "",
	},
	[3433] = {
		[1102] = "",
		[1113] = "",
		[1124] = "",
		[1135] = "",
		[3430] = "",
		[3431] = "",
		[3432] = "",
	},
	[3434] = {
		[3430] = "",
		[3435] = "",
	},
	[3435] = {
		[1201] = "Jump",
		[3434] = "",
		[3436] = "Night",
	},
	[3436] = {
		[3435] = "Night",
		[3437] = "",
	},
	[3437] = {
		[3436] = "",
		[3438] = "Night",
	},
	[3438] = {
		[3437] = "Night",
		[3439] = "",
	},
	[3439] = {
		[3438] = "",
		[3440] = "Night",
	},
	[3440] = {
		[3439] = "Night",
		[3441] = "",
	},
	[3441] = {
		[3440] = "",
		[3442] = "Night",
	},
	[3442] = {
		[3441] = "Night",
		[3443] = "",
	},
	[3443] = {
		[3442] = "",
		[3444] = "Night",
	},
	[3444] = {
		[3443] = "Night",
		[3445] = "",
	},
	[3445] = {
		[3444] = "",
		[3446] = "Night",
	},
	[3446] = {
		[3445] = "Night",
		[3447] = "",
	},
	[3447] = {
		[3446] = "",
		[3448] = "Night",
	},
	[3448] = {
		[3447] = "Night",
		[3449] = "",
	},
	[3449] = {
		[3448] = "",
		[3450] = "Night",
	},
	[3450] = {
		[3449] = "Night",
		[3451] = "",
	},
	[3451] = {
		[3450] = "",
		[3452] = "Night",
	},
	[3452] = {
		[3451] = "Night",
		[3453] = "",
	},
	[3453] = {
		[3452] = "",
		[3454] = "",
		[3456] = "",
	},
	[3454] = {
		[3453] = "",
		[3455] = "",
	},
	[3455] = {
		[3453] = "",
		[3454] = "",
	},
	[3456] = {
		[3457] = "",
	},
	[3457] = {
		[925] = "",
		[936] = "",
		[947] = "",
		[3430] = "",
		[3432] = "",
		[3458] = "",
	},
	[3458] = {
		[925] = "",
		[936] = "",
		[947] = "",
		[3430] = "",
		[3432] = "",
		[3457] = "",
		[3459] = "Jump1",
	},
	[3459] = {
		[3458] = "",
		[3460] = "",
	},
	[3460] = {
		[3459] = "",
		[3461] = "",
		[3462] = "",
		[3463] = "",
	},
	[3461] = {
		[3462] = "",
		[3463] = "",
	},
	[3462] = {
		[3461] = "",
		[3463] = "",
	},
	[3463] = {
		[3460] = "Jump",
		[3461] = "",
		[3462] = "",
	},
	[3464] = {
		[1097] = "",
		[1098] = "",
		[1110] = "",
		[1121] = "",
		[1132] = "",
		[1143] = "",
		[1152] = "",
		[1153] = "",
	},
	[3465] = {
		[2079] = "",
		[2080] = "",
		[2082] = "",
		[2085] = "",
		[2088] = "",
		[2120] = "",
	},
	[3466] = {
		[1993] = "",
		[1995] = "",
		[2841] = "",
		[2842] = "",
		[3467] = "Jump1",
	},
	[3467] = {
		[2059] = "Jump1",
		[3466] = "",
	},
	[3468] = {
		[2059] = "",
		[2100] = "",
		[2103] = "",
		[2106] = "",
		[2107] = "",
		[2148] = "CoconutJump",
	},
	[3469] = {
		[2094] = "",
		[2097] = "",
		[2100] = "",
		[2148] = "CoconutJump",
	},
	[3470] = {
		[2148] = "",
		[2157] = "",
		[2158] = "",
		[2159] = "",
		[3471] = "",
		[3604] = "Jump1",
		[3605] = "Jump1",
	},
	[3471] = {
		[2148] = "",
		[2157] = "",
		[2158] = "",
		[2159] = "",
		[3470] = "",
		[3604] = "Jump1",
		[3605] = "Jump1",
	},
	[3472] = {
		[2099] = "",
		[2100] = "",
		[2103] = "",
		[2105] = "",
		[2106] = "",
	},
	[3473] = {
		[814] = "",
		[815] = "",
		[816] = "",
		[817] = "",
		[2173] = "",
		[2176] = "",
		[3474] = "",
		[3478] = "",
		[3479] = "",
	},
	[3474] = {
		[816] = "",
		[817] = "",
		[818] = "",
		[3473] = "",
		[3475] = "",
		[3478] = "",
		[3479] = "",
		[3480] = "",
	},
	[3475] = {
		[817] = "",
		[818] = "",
		[3474] = "",
		[3476] = "",
		[3479] = "",
		[3480] = "",
		[3481] = "",
	},
	[3476] = {
		[817] = "",
		[818] = "",
		[819] = "",
		[3475] = "",
		[3477] = "",
		[3480] = "",
		[3481] = "",
		[3482] = "",
	},
	[3477] = {
		[818] = "",
		[819] = "",
		[3476] = "",
		[3481] = "",
		[3482] = "",
		[3483] = "",
	},
	[3478] = {
		[2171] = "",
		[2173] = "",
		[2174] = "",
		[2176] = "",
		[2177] = "",
		[3473] = "",
		[3474] = "",
		[3479] = "",
		[3484] = "",
		[3485] = "",
	},
	[3479] = {
		[3473] = "",
		[3474] = "",
		[3475] = "",
		[3478] = "",
		[3480] = "",
		[3484] = "",
		[3485] = "",
		[3486] = "",
	},
	[3480] = {
		[3474] = "",
		[3475] = "",
		[3476] = "",
		[3479] = "",
		[3481] = "",
		[3485] = "",
		[3486] = "",
		[3487] = "",
	},
	[3481] = {
		[3475] = "",
		[3476] = "",
		[3477] = "",
		[3480] = "",
		[3482] = "",
		[3486] = "",
		[3487] = "",
		[3488] = "",
	},
	[3482] = {
		[3476] = "",
		[3477] = "",
		[3481] = "",
		[3483] = "",
		[3487] = "",
		[3488] = "",
		[3489] = "",
	},
	[3483] = {
		[3477] = "",
		[3482] = "",
		[3488] = "",
		[3489] = "",
		[3540] = "",
	},
	[3484] = {
		[2171] = "",
		[2174] = "",
		[2177] = "",
		[3478] = "",
		[3479] = "",
		[3485] = "",
		[3490] = "",
		[3491] = "",
	},
	[3485] = {
		[3478] = "",
		[3479] = "",
		[3480] = "",
		[3484] = "",
		[3486] = "",
		[3490] = "",
		[3491] = "",
		[3492] = "",
	},
	[3486] = {
		[3479] = "",
		[3480] = "",
		[3481] = "",
		[3485] = "",
		[3487] = "",
		[3491] = "",
		[3492] = "",
		[3493] = "",
	},
	[3487] = {
		[3480] = "",
		[3481] = "",
		[3482] = "",
		[3486] = "",
		[3488] = "",
		[3492] = "",
		[3493] = "",
		[3494] = "",
	},
	[3488] = {
		[3481] = "",
		[3482] = "",
		[3483] = "",
		[3487] = "",
		[3489] = "",
		[3493] = "",
		[3494] = "",
		[3495] = "",
	},
	[3489] = {
		[3482] = "",
		[3483] = "",
		[3488] = "",
		[3494] = "",
		[3495] = "",
		[3540] = "",
	},
	[3490] = {
		[2168] = "",
		[2171] = "",
		[2173] = "",
		[2174] = "",
		[3484] = "",
		[3485] = "",
		[3491] = "",
		[3496] = "",
		[3497] = "",
	},
	[3491] = {
		[3484] = "",
		[3485] = "",
		[3486] = "",
		[3490] = "",
		[3492] = "",
		[3496] = "",
		[3497] = "",
		[3498] = "",
	},
	[3492] = {
		[3485] = "",
		[3486] = "",
		[3487] = "",
		[3491] = "",
		[3493] = "",
		[3497] = "",
		[3498] = "",
		[3499] = "",
	},
	[3493] = {
		[3486] = "",
		[3487] = "",
		[3488] = "",
		[3492] = "",
		[3494] = "",
		[3498] = "",
		[3499] = "",
		[3500] = "",
	},
	[3494] = {
		[3487] = "",
		[3488] = "",
		[3489] = "",
		[3493] = "",
		[3495] = "",
		[3499] = "",
		[3500] = "",
		[3501] = "",
	},
	[3495] = {
		[3488] = "",
		[3489] = "",
		[3494] = "",
		[3500] = "",
		[3501] = "",
		[3540] = "",
	},
	[3496] = {
		[2171] = "",
		[2173] = "",
		[3490] = "",
		[3491] = "",
		[3497] = "",
		[3502] = "",
		[3503] = "",
		[3604] = "",
	},
	[3497] = {
		[3490] = "",
		[3491] = "",
		[3492] = "",
		[3496] = "",
		[3498] = "",
		[3502] = "",
		[3503] = "",
		[3504] = "",
	},
	[3498] = {
		[3491] = "",
		[3492] = "",
		[3493] = "",
		[3497] = "",
		[3499] = "",
		[3503] = "",
		[3504] = "",
		[3505] = "",
	},
	[3499] = {
		[3492] = "",
		[3493] = "",
		[3494] = "",
		[3498] = "",
		[3500] = "",
		[3504] = "",
		[3505] = "",
		[3506] = "",
	},
	[3500] = {
		[3493] = "",
		[3494] = "",
		[3495] = "",
		[3499] = "",
		[3501] = "",
		[3505] = "",
		[3506] = "",
		[3507] = "",
	},
	[3501] = {
		[3494] = "",
		[3495] = "",
		[3500] = "",
		[3506] = "",
		[3507] = "",
		[3540] = "",
	},
	[3502] = {
		[2168] = "",
		[2171] = "",
		[3496] = "",
		[3497] = "",
		[3503] = "",
		[3508] = "",
		[3509] = "",
	},
	[3503] = {
		[3496] = "",
		[3497] = "",
		[3498] = "",
		[3502] = "",
		[3504] = "",
		[3508] = "",
		[3509] = "",
		[3510] = "",
	},
	[3504] = {
		[3497] = "",
		[3498] = "",
		[3499] = "",
		[3503] = "",
		[3505] = "",
		[3509] = "",
		[3510] = "",
		[3511] = "",
	},
	[3505] = {
		[3498] = "",
		[3499] = "",
		[3500] = "",
		[3504] = "",
		[3506] = "",
		[3510] = "",
		[3511] = "",
		[3512] = "",
	},
	[3506] = {
		[3499] = "",
		[3500] = "",
		[3501] = "",
		[3505] = "",
		[3507] = "",
		[3511] = "",
		[3512] = "",
	},
	[3507] = {
		[3500] = "",
		[3501] = "",
		[3506] = "",
		[3512] = "",
		[3517] = "",
		[3540] = "",
		[3595] = "Jump1",
	},
	[3508] = {
		[2168] = "",
		[3502] = "",
		[3503] = "",
		[3509] = "",
		[3513] = "",
		[3514] = "",
		[3604] = "",
	},
	[3509] = {
		[3502] = "",
		[3503] = "",
		[3504] = "",
		[3508] = "",
		[3510] = "",
		[3513] = "",
		[3514] = "",
		[3515] = "",
	},
	[3510] = {
		[3503] = "",
		[3504] = "",
		[3505] = "",
		[3509] = "",
		[3511] = "",
		[3514] = "",
		[3515] = "",
		[3516] = "",
	},
	[3511] = {
		[3504] = "",
		[3505] = "",
		[3506] = "",
		[3510] = "",
		[3512] = "",
		[3515] = "",
		[3516] = "",
		[3517] = "",
	},
	[3512] = {
		[3505] = "",
		[3506] = "",
		[3507] = "",
		[3511] = "",
		[3516] = "",
		[3517] = "",
	},
	[3513] = {
		[2157] = "",
		[3508] = "",
		[3509] = "",
		[3514] = "",
		[3518] = "",
		[3519] = "",
		[3604] = "",
	},
	[3514] = {
		[3508] = "",
		[3509] = "",
		[3510] = "",
		[3513] = "",
		[3515] = "",
		[3518] = "",
		[3519] = "",
		[3520] = "",
	},
	[3515] = {
		[3509] = "",
		[3510] = "",
		[3511] = "",
		[3514] = "",
		[3516] = "",
		[3519] = "",
		[3520] = "",
		[3521] = "",
	},
	[3516] = {
		[3510] = "",
		[3511] = "",
		[3512] = "",
		[3515] = "",
		[3517] = "",
		[3520] = "",
		[3521] = "",
	},
	[3517] = {
		[3507] = "",
		[3511] = "",
		[3512] = "",
		[3516] = "",
		[3521] = "",
		[3525] = "",
		[3529] = "",
		[3586] = "Jump1",
		[3592] = "Jump1",
	},
	[3518] = {
		[2158] = "",
		[3513] = "",
		[3514] = "",
		[3519] = "",
		[3522] = "",
		[3523] = "",
	},
	[3519] = {
		[3513] = "",
		[3514] = "",
		[3515] = "",
		[3518] = "",
		[3520] = "",
		[3522] = "",
		[3523] = "",
		[3524] = "",
		[3604] = "",
	},
	[3520] = {
		[3514] = "",
		[3515] = "",
		[3516] = "",
		[3519] = "",
		[3521] = "",
		[3523] = "",
		[3524] = "",
		[3525] = "",
	},
	[3521] = {
		[3515] = "",
		[3516] = "",
		[3517] = "",
		[3520] = "",
		[3524] = "",
		[3525] = "",
	},
	[3522] = {
		[2154] = "",
		[2158] = "",
		[3518] = "",
		[3519] = "",
		[3523] = "",
		[3526] = "",
		[3527] = "",
	},
	[3523] = {
		[3518] = "",
		[3519] = "",
		[3520] = "",
		[3522] = "",
		[3524] = "",
		[3526] = "",
		[3527] = "",
		[3528] = "",
	},
	[3524] = {
		[3519] = "",
		[3520] = "",
		[3521] = "",
		[3523] = "",
		[3525] = "",
		[3527] = "",
		[3528] = "",
		[3529] = "",
	},
	[3525] = {
		[3517] = "",
		[3520] = "",
		[3521] = "",
		[3524] = "",
		[3528] = "",
		[3529] = "",
	},
	[3526] = {
		[2154] = "",
		[2158] = "",
		[3522] = "",
		[3523] = "",
		[3527] = "",
		[3530] = "",
		[3531] = "",
	},
	[3527] = {
		[3522] = "",
		[3523] = "",
		[3524] = "",
		[3526] = "",
		[3528] = "",
		[3530] = "",
		[3531] = "",
		[3532] = "",
	},
	[3528] = {
		[3523] = "",
		[3524] = "",
		[3525] = "",
		[3527] = "",
		[3529] = "",
		[3531] = "",
		[3532] = "",
	},
	[3529] = {
		[3517] = "",
		[3524] = "",
		[3525] = "",
		[3528] = "",
		[3532] = "",
		[3535] = "",
		[3572] = "Jump1",
	},
	[3530] = {
		[2150] = "",
		[2154] = "",
		[2158] = "",
		[3526] = "",
		[3527] = "",
		[3531] = "",
		[3533] = "",
		[3534] = "",
	},
	[3531] = {
		[3526] = "",
		[3527] = "",
		[3528] = "",
		[3530] = "",
		[3532] = "",
		[3533] = "",
		[3534] = "",
		[3535] = "",
	},
	[3532] = {
		[3527] = "",
		[3528] = "",
		[3529] = "",
		[3531] = "",
		[3534] = "",
		[3535] = "",
	},
	[3533] = {
		[2146] = "",
		[2150] = "",
		[2154] = "",
		[3530] = "",
		[3531] = "",
		[3534] = "",
		[3536] = "",
		[3537] = "",
	},
	[3534] = {
		[3530] = "",
		[3531] = "",
		[3532] = "",
		[3533] = "",
		[3535] = "",
		[3536] = "",
		[3537] = "",
	},
	[3535] = {
		[3529] = "",
		[3531] = "",
		[3532] = "",
		[3534] = "",
		[3537] = "",
		[3539] = "",
		[3563] = "Jump1",
	},
	[3536] = {
		[2146] = "",
		[2150] = "",
		[2154] = "",
		[3533] = "",
		[3534] = "",
		[3537] = "",
		[3538] = "",
		[3539] = "",
	},
	[3537] = {
		[3533] = "",
		[3534] = "",
		[3535] = "",
		[3536] = "",
		[3538] = "",
		[3539] = "",
	},
	[3538] = {
		[2146] = "",
		[2150] = "",
		[3536] = "",
		[3537] = "",
		[3539] = "",
	},
	[3539] = {
		[3535] = "",
		[3536] = "",
		[3537] = "",
		[3538] = "",
	},
	[3540] = {
		[3483] = "",
		[3489] = "",
		[3495] = "",
		[3501] = "",
		[3507] = "",
	},
	[3541] = {
		[1398] = "Jump1",
		[3542] = "",
		[3553] = "",
		[3554] = "",
	},
	[3542] = {
		[1397] = "Jump1",
		[1398] = "Jump1",
		[3541] = "",
		[3543] = "",
		[3553] = "",
		[3554] = "",
		[3555] = "",
	},
	[3543] = {
		[1397] = "Jump1",
		[3542] = "",
		[3544] = "",
		[3554] = "",
		[3555] = "",
		[3556] = "",
	},
	[3544] = {
		[1396] = "Jump1",
		[1397] = "Jump1",
		[3543] = "",
		[3545] = "",
		[3555] = "",
		[3556] = "",
		[3557] = "",
	},
	[3545] = {
		[1395] = "Jump1",
		[1396] = "Jump1",
		[3544] = "",
		[3546] = "",
		[3556] = "",
		[3557] = "",
		[3558] = "",
	},
	[3546] = {
		[1394] = "Jump1",
		[1395] = "Jump1",
		[1396] = "Jump1",
		[3545] = "",
		[3547] = "",
		[3557] = "",
		[3558] = "",
		[3559] = "",
	},
	[3547] = {
		[1393] = "Jump1",
		[1394] = "Jump1",
		[1395] = "Jump1",
		[1396] = "Jump1",
		[3546] = "",
		[3548] = "",
		[3558] = "",
		[3559] = "",
		[3560] = "",
	},
	[3548] = {
		[1393] = "Jump1",
		[1394] = "Jump1",
		[1395] = "Jump1",
		[3547] = "",
		[3549] = "",
		[3559] = "",
		[3560] = "",
		[3561] = "",
	},
	[3549] = {
		[1392] = "Jump1",
		[1393] = "Jump1",
		[1394] = "Jump1",
		[3548] = "",
		[3550] = "",
		[3560] = "",
		[3561] = "",
		[3562] = "",
	},
	[3550] = {
		[1391] = "Jump1",
		[1392] = "Jump1",
		[1393] = "Jump1",
		[3549] = "",
		[3551] = "",
		[3561] = "",
		[3562] = "",
		[3563] = "",
	},
	[3551] = {
		[1390] = "Jump1",
		[1391] = "Jump1",
		[1392] = "Jump1",
		[1393] = "Jump1",
		[3550] = "",
		[3552] = "",
		[3562] = "",
		[3563] = "",
	},
	[3552] = {
		[3534] = "",
		[3537] = "",
		[3539] = "",
		[3551] = "",
		[3563] = "",
	},
	[3553] = {
		[3541] = "",
		[3542] = "",
		[3554] = "",
		[3564] = "",
	},
	[3554] = {
		[3541] = "",
		[3542] = "",
		[3543] = "",
		[3553] = "",
		[3555] = "",
		[3564] = "",
		[3565] = "",
	},
	[3555] = {
		[3542] = "",
		[3543] = "",
		[3544] = "",
		[3554] = "",
		[3556] = "",
		[3564] = "",
		[3565] = "",
		[3566] = "",
	},
	[3556] = {
		[3543] = "",
		[3544] = "",
		[3545] = "",
		[3555] = "",
		[3557] = "",
		[3565] = "",
		[3566] = "",
	},
	[3557] = {
		[3544] = "",
		[3545] = "",
		[3546] = "",
		[3556] = "",
		[3558] = "",
		[3566] = "",
		[3568] = "",
	},
	[3558] = {
		[3545] = "",
		[3546] = "",
		[3547] = "",
		[3557] = "",
		[3559] = "",
		[3568] = "",
		[3569] = "",
	},
	[3559] = {
		[3546] = "",
		[3547] = "",
		[3548] = "",
		[3558] = "",
		[3560] = "",
		[3568] = "",
		[3569] = "",
		[3570] = "",
	},
	[3560] = {
		[3547] = "",
		[3548] = "",
		[3549] = "",
		[3559] = "",
		[3561] = "",
		[3569] = "",
		[3570] = "",
		[3571] = "",
	},
	[3561] = {
		[3548] = "",
		[3549] = "",
		[3550] = "",
		[3560] = "",
		[3562] = "",
		[3570] = "",
		[3571] = "",
		[3572] = "",
	},
	[3562] = {
		[3549] = "",
		[3550] = "",
		[3551] = "",
		[3561] = "",
		[3563] = "",
		[3571] = "",
		[3572] = "",
		[3600] = "",
	},
	[3563] = {
		[3535] = "",
		[3550] = "",
		[3551] = "",
		[3552] = "",
		[3562] = "",
		[3600] = "",
	},
	[3564] = {
		[3553] = "",
		[3554] = "",
		[3555] = "",
		[3565] = "",
		[3573] = "",
	},
	[3565] = {
		[3554] = "",
		[3555] = "",
		[3556] = "",
		[3564] = "",
		[3566] = "",
		[3573] = "",
		[3574] = "",
	},
	[3566] = {
		[3555] = "",
		[3556] = "",
		[3557] = "",
		[3565] = "",
		[3573] = "",
		[3574] = "",
	},
	[3568] = {
		[3557] = "",
		[3558] = "",
		[3559] = "",
		[3569] = "",
		[3576] = "",
		[3577] = "",
	},
	[3569] = {
		[3558] = "",
		[3559] = "",
		[3560] = "",
		[3568] = "",
		[3570] = "",
		[3576] = "",
		[3577] = "",
		[3578] = "",
	},
	[3570] = {
		[3559] = "",
		[3560] = "",
		[3561] = "",
		[3569] = "",
		[3571] = "",
		[3577] = "",
		[3578] = "",
		[3579] = "",
	},
	[3571] = {
		[3560] = "",
		[3561] = "",
		[3562] = "",
		[3570] = "",
		[3572] = "",
		[3578] = "",
		[3579] = "",
		[3580] = "",
	},
	[3572] = {
		[3529] = "",
		[3561] = "",
		[3562] = "",
		[3571] = "",
		[3579] = "",
		[3580] = "",
		[3600] = "",
	},
	[3573] = {
		[3564] = "",
		[3565] = "",
		[3566] = "",
		[3574] = "",
		[3581] = "",
	},
	[3574] = {
		[3565] = "",
		[3566] = "",
		[3573] = "",
		[3581] = "",
	},
	[3576] = {
		[3568] = "",
		[3569] = "",
		[3577] = "",
		[3583] = "",
		[3584] = "",
	},
	[3577] = {
		[3568] = "",
		[3569] = "",
		[3570] = "",
		[3576] = "",
		[3578] = "",
		[3583] = "",
		[3584] = "",
		[3585] = "",
	},
	[3578] = {
		[3569] = "",
		[3570] = "",
		[3571] = "",
		[3577] = "",
		[3579] = "",
		[3584] = "",
		[3585] = "",
		[3586] = "",
	},
	[3579] = {
		[3570] = "",
		[3571] = "",
		[3572] = "",
		[3578] = "",
		[3580] = "",
		[3585] = "",
		[3586] = "",
		[3587] = "",
	},
	[3580] = {
		[3571] = "",
		[3572] = "",
		[3579] = "",
		[3586] = "",
		[3587] = "",
		[3600] = "",
	},
	[3581] = {
		[3573] = "",
		[3574] = "",
		[3588] = "",
	},
	[3583] = {
		[3576] = "",
		[3577] = "",
		[3584] = "",
		[3588] = "",
		[3589] = "",
		[3590] = "",
	},
	[3584] = {
		[3576] = "",
		[3577] = "",
		[3578] = "",
		[3583] = "",
		[3585] = "",
		[3589] = "",
		[3590] = "",
		[3591] = "",
	},
	[3585] = {
		[3577] = "",
		[3578] = "",
		[3579] = "",
		[3584] = "",
		[3586] = "",
		[3590] = "",
		[3591] = "",
		[3592] = "",
	},
	[3586] = {
		[3517] = "",
		[3578] = "",
		[3579] = "",
		[3580] = "",
		[3585] = "",
		[3587] = "",
		[3591] = "",
		[3592] = "",
	},
	[3587] = {
		[3516] = "",
		[3520] = "",
		[3521] = "",
		[3524] = "",
		[3579] = "",
		[3580] = "",
		[3586] = "",
	},
	[3588] = {
		[3581] = "",
		[3583] = "",
		[3589] = "",
		[3593] = "",
	},
	[3589] = {
		[3583] = "",
		[3584] = "",
		[3588] = "",
		[3590] = "",
		[3593] = "",
		[3594] = "",
	},
	[3590] = {
		[3583] = "",
		[3584] = "",
		[3585] = "",
		[3589] = "",
		[3591] = "",
		[3593] = "",
		[3594] = "",
		[3595] = "",
	},
	[3591] = {
		[3584] = "",
		[3585] = "",
		[3586] = "",
		[3590] = "",
		[3592] = "",
		[3594] = "",
		[3595] = "",
		[3596] = "",
	},
	[3592] = {
		[3517] = "",
		[3585] = "",
		[3586] = "",
		[3591] = "",
		[3595] = "",
		[3596] = "",
	},
	[3593] = {
		[3588] = "",
		[3589] = "",
		[3590] = "",
		[3594] = "",
		[3597] = "",
	},
	[3594] = {
		[3589] = "",
		[3590] = "",
		[3591] = "",
		[3593] = "",
		[3595] = "",
		[3597] = "",
		[3598] = "",
	},
	[3595] = {
		[3507] = "",
		[3590] = "",
		[3591] = "",
		[3592] = "",
		[3594] = "",
		[3596] = "",
		[3598] = "",
	},
	[3596] = {
		[3500] = "",
		[3501] = "",
		[3506] = "",
		[3511] = "",
		[3516] = "",
		[3591] = "",
		[3592] = "",
		[3595] = "",
	},
	[3597] = {
		[3593] = "",
		[3594] = "",
		[3598] = "",
		[3599] = "",
	},
	[3598] = {
		[3594] = "",
		[3595] = "",
		[3597] = "",
		[3599] = "",
	},
	[3599] = {
		[3483] = "",
		[3488] = "",
		[3489] = "",
		[3494] = "",
		[3500] = "",
		[3506] = "",
		[3597] = "",
		[3598] = "",
	},
	[3600] = {
		[3523] = "",
		[3524] = "",
		[3527] = "",
		[3528] = "",
		[3531] = "",
		[3532] = "",
		[3534] = "",
		[3535] = "",
		[3537] = "",
		[3562] = "",
		[3563] = "",
		[3572] = "",
		[3580] = "",
	},
	[3601] = {
		[865] = "",
		[866] = "",
		[867] = "",
		[868] = "",
		[3602] = "",
		[3603] = "",
	},
	[3602] = {
		[866] = "",
		[867] = "",
		[868] = "",
		[3601] = "",
		[3603] = "",
	},
	[3603] = {
		[3601] = "",
		[3602] = "",
	},
	[3604] = {
		[2168] = "",
		[2169] = "",
		[3470] = "",
		[3471] = "",
		[3508] = "Jump1",
		[3513] = "Jump1",
		[3519] = "Jump1",
		[3605] = "",
	},
	[3605] = {
		[2168] = "",
		[2169] = "",
		[3470] = "",
		[3471] = "",
		[3604] = "",
		[3622] = "Jump1",
	},
	[3606] = {
		[1437] = "",
		[1438] = "",
		[1439] = "",
		[1445] = "",
		[1448] = "",
		[1453] = "",
		[1456] = "",
		[1461] = "",
		[1462] = "",
		[1463] = "",
		[1464] = "",
	},
	[3607] = {
		[1323] = "",
		[3608] = "",
	},
	[3608] = {
		[1323] = "",
		[1334] = "",
		[3607] = "",
		[3609] = "",
	},
	[3609] = {
		[1323] = "",
		[1334] = "",
		[3608] = "",
		[3610] = "",
	},
	[3610] = {
		[1334] = "",
		[1345] = "",
		[3609] = "",
		[3611] = "",
	},
	[3611] = {
		[1334] = "",
		[1345] = "",
		[1356] = "",
		[3610] = "",
		[3612] = "",
	},
	[3612] = {
		[1345] = "",
		[1356] = "",
		[1367] = "",
		[3611] = "",
		[3613] = "",
	},
	[3613] = {
		[1356] = "",
		[1367] = "",
		[3612] = "",
		[3614] = "",
	},
	[3614] = {
		[1356] = "",
		[1367] = "",
		[1378] = "",
		[3613] = "",
		[3615] = "",
	},
	[3615] = {
		[1367] = "",
		[1378] = "",
		[1389] = "",
		[3614] = "",
		[3616] = "",
	},
	[3616] = {
		[1378] = "",
		[1389] = "",
		[3615] = "",
		[3617] = "",
	},
	[3617] = {
		[1378] = "",
		[1389] = "",
		[1400] = "",
		[3616] = "",
		[3618] = "",
	},
	[3618] = {
		[1389] = "",
		[1400] = "",
		[3617] = "",
	},
	[3619] = {
		[2796] = "",
		[2797] = "",
		[2798] = "",
		[2802] = "",
		[2845] = "",
	},
	[3620] = {
		[806] = "",
		[813] = "",
		[2061] = "",
		[2065] = "",
		[2069] = "",
		[2073] = "",
		[2173] = "",
		[2176] = "",
		[2843] = "",
		[3621] = "",
	},
	[3621] = {
		[806] = "",
		[813] = "",
		[820] = "",
		[2066] = "",
		[2070] = "",
		[2840] = "",
		[2843] = "",
		[3620] = "",
	},
	[3622] = {
		[2168] = "",
		[3605] = "",
		[3623] = "",
		[3625] = "",
		[3626] = "",
		[3627] = "",
	},
	[3623] = {
		[2168] = "",
		[2170] = "",
		[2171] = "",
		[2173] = "",
		[3622] = "",
		[3624] = "",
		[3625] = "",
		[3626] = "",
		[3627] = "",
	},
	[3624] = {
		[2170] = "",
		[2173] = "",
		[2176] = "",
		[3620] = "",
		[3623] = "",
		[3625] = "",
		[3627] = "",
	},
	[3625] = {
		[2057] = "",
		[2061] = "",
		[2065] = "",
		[2069] = "",
		[3622] = "",
		[3623] = "",
		[3624] = "",
		[3626] = "",
	},
	[3626] = {
		[2061] = "",
		[2062] = "",
		[2065] = "",
		[3622] = "",
		[3623] = "",
		[3625] = "",
		[3627] = "",
	},
	[3627] = {
		[3622] = "",
		[3623] = "",
		[3624] = "",
		[3626] = "",
		[3628] = "",
	},
	[3628] = {
		[2056] = "",
		[2100] = "",
		[3627] = "Jump1",
		[3629] = "",
	},
	[3629] = {
		[3628] = "",
		[3630] = "",
	},
	[3630] = {
		[2051] = "",
		[2052] = "",
		[2055] = "",
		[3629] = "",
		[3631] = "Jump1",
	},
	[3631] = {
		[2051] = "",
		[2052] = "",
		[2096] = "",
		[2097] = "",
		[3468] = "",
		[3630] = "",
		[3632] = "Jump1",
		[3633] = "",
	},
	[3632] = {
		[1987] = "",
		[2047] = "",
		[2096] = "",
		[2097] = "",
		[2100] = "",
		[2103] = "",
		[3631] = "",
		[3634] = "",
	},
	[3633] = {
		[1987] = "",
		[3631] = "",
		[3634] = "",
	},
	[3634] = {
		[1946] = "",
		[1950] = "",
		[1954] = "",
		[1955] = "",
		[3633] = "",
	},
	[3635] = {
		[2052] = "Jump1",
	},
	[3636] = {
		[3631] = "",
		[3632] = "",
	},
	[3637] = {
		[2487] = "",
		[2488] = "",
		[2489] = "",
		[3638] = "",
		[3639] = "",
		[3641] = "",
		[3642] = "",
		[3643] = "",
		[3663] = "",
	},
	[3638] = {
		[3637] = "",
		[3640] = "",
		[3641] = "",
	},
	[3639] = {
		[2488] = "",
		[2489] = "",
		[2490] = "",
		[2491] = "",
		[3637] = "",
		[3642] = "",
		[3643] = "",
		[3663] = "",
	},
	[3640] = {
		[668] = "",
		[678] = "",
		[688] = "",
		[698] = "",
		[708] = "",
		[2488] = "",
		[2489] = "",
		[3638] = "",
		[3641] = "",
	},
	[3641] = {
		[648] = "",
		[658] = "",
		[668] = "",
		[678] = "",
		[688] = "",
		[2386] = "",
		[2487] = "",
		[2488] = "",
		[2489] = "",
		[3637] = "",
		[3638] = "",
		[3640] = "",
	},
	[3642] = {
		[3637] = "",
		[3639] = "",
		[3643] = "",
		[3644] = "",
		[3645] = "",
		[3646] = "",
		[3647] = "",
		[3663] = "",
	},
	[3643] = {
		[3637] = "",
		[3639] = "",
		[3642] = "",
		[3644] = "",
		[3645] = "",
		[3646] = "",
		[3647] = "",
		[3663] = "",
	},
	[3644] = {
		[3642] = "",
		[3643] = "",
		[3645] = "",
		[3646] = "",
		[3647] = "",
	},
	[3645] = {
		[3642] = "",
		[3643] = "",
		[3644] = "",
		[3646] = "",
		[3647] = "",
	},
	[3646] = {
		[3642] = "",
		[3643] = "",
		[3644] = "",
		[3645] = "",
		[3647] = "",
		[3649] = "Jump1",
	},
	[3647] = {
		[3642] = "",
		[3643] = "",
		[3644] = "",
		[3645] = "",
		[3646] = "",
		[3648] = "Jump1",
	},
	[3648] = {
		[3647] = "",
		[3649] = "",
		[3650] = "",
		[3651] = "",
	},
	[3649] = {
		[3646] = "",
		[3648] = "",
		[3650] = "",
		[3651] = "",
	},
	[3650] = {
		[3648] = "",
		[3649] = "",
		[3651] = "",
		[3652] = "Jump1",
	},
	[3651] = {
		[3648] = "",
		[3649] = "",
		[3650] = "",
		[3653] = "Jump1",
	},
	[3652] = {
		[3650] = "",
		[3653] = "",
		[3654] = "",
		[3655] = "",
	},
	[3653] = {
		[3651] = "",
		[3652] = "",
		[3654] = "",
		[3655] = "",
	},
	[3654] = {
		[3652] = "",
		[3653] = "",
		[3655] = "",
		[3657] = "Jump1",
	},
	[3655] = {
		[3652] = "",
		[3653] = "",
		[3654] = "",
		[3656] = "Jump1",
	},
	[3656] = {
		[3655] = "",
		[3657] = "",
		[3658] = "",
		[3659] = "",
	},
	[3657] = {
		[3654] = "",
		[3656] = "",
		[3658] = "",
		[3659] = "",
	},
	[3658] = {
		[3656] = "",
		[3657] = "",
		[3659] = "",
		[3660] = "Jump1",
	},
	[3659] = {
		[3656] = "",
		[3657] = "",
		[3658] = "",
		[3661] = "Jump1",
	},
	[3660] = {
		[3658] = "",
		[3661] = "",
		[3662] = "",
	},
	[3661] = {
		[3659] = "",
		[3660] = "",
		[3662] = "",
	},
	[3662] = {
		[3660] = "",
		[3661] = "",
		[3663] = "",
	},
	[3663] = {
		[2488] = "",
		[3637] = "",
		[3639] = "",
		[3642] = "",
		[3643] = "",
	},
	[3664] = {
		[3665] = "",
	},
	[3665] = {
		[3664] = "",
		[3666] = "",
		[3671] = "",
	},
	[3666] = {
		[3665] = "",
		[3667] = "",
		[3668] = "",
		[3671] = "",
	},
	[3667] = {
		[3666] = "",
		[3668] = "",
		[3671] = "",
	},
	[3668] = {
		[3666] = "",
		[3667] = "",
		[3669] = "",
		[3671] = "",
	},
	[3669] = {
		[3668] = "",
		[3670] = "",
		[3671] = "",
	},
	[3670] = {
		[3669] = "",
	},
	[3671] = {
		[3665] = "",
		[3666] = "",
		[3667] = "",
		[3668] = "",
		[3669] = "",
		[3672] = "Jump1",
		[3673] = "",
		[3675] = "",
	},
	[3672] = {
		[3671] = "",
		[3674] = "",
		[3676] = "",
		[3679] = "",
	},
	[3673] = {
		[3671] = "",
		[3674] = "Jump1",
		[3678] = "",
	},
	[3674] = {
		[3672] = "",
		[3673] = "",
		[3679] = "",
	},
	[3675] = {
		[3671] = "",
		[3676] = "Jump1",
		[3677] = "",
	},
	[3676] = {
		[3672] = "",
		[3675] = "",
		[3679] = "",
	},
	[3677] = {
		[3675] = "",
		[3679] = "",
	},
	[3678] = {
		[3673] = "",
		[3679] = "",
	},
	[3679] = {
		[3672] = "",
		[3674] = "",
		[3676] = "",
		[3677] = "",
		[3678] = "",
	},
	[3681] = {
		[1785] = "",
		[1790] = "",
		[2996] = "",
		[2997] = "",
	},
	[3682] = {
		[127] = "",
		[136] = "",
		[137] = "",
	},
	[3686] = {
		[1965] = "",
		[1969] = "",
		[2031] = "",
		[2039] = "",
		[3292] = "",
	},
	[3689] = {
		[2649] = "",
		[2664] = "",
		[2805] = "",
		[2807] = "",
	},
}
end a.av=function()local ab=a.cache.av if not ab then ab={c=aa()}a.cache.av=ab end return ab.c end end do local function aa()
return {
	RequiresDecorationsDestroyed = {
		{
			From = 1301,
			To = 2441,
		},
		{
			From = 1301,
			To = 2432,
		},
		{
			From = 1301,
			To = 2423,
		},
		{
			From = 1290,
			To = 2432,
		},
		{
			From = 1290,
			To = 2423,
		},
		{
			From = 1290,
			To = 2414,
		},
	},
	Requires35Bees = {
		{
			From = 2048,
			To = 2105,
		},
		{
			From = 2054,
			To = 2050,
		},
		{
			From = 2053,
			To = 2050,
		},
		{
			From = 2049,
			To = 2106,
		},
		{
			From = 2049,
			To = 2050,
		},
		{
			From = 2049,
			To = 2105,
		},
		{
			From = 2059,
			To = 3468,
		},
	},
}
end a.aw=function()local ab=a.cache.aw if not ab then ab={c=aa()}a.cache.aw=ab end return ab.c end end do local function aa()
return {
	RequiresDecorationsDestroyed = {
		3263,
		3264,
		3265,
	},
}
end a.ax=function()local ab=a.cache.ax if not ab then ab={c=aa()}a.cache.ax=ab end return ab.c end end do local function aa()
return {
	[382] = {
		[2725] = "BluePortal",
	},
	[1916] = {
		[2726] = "RedPortal",
	},
	[2798] = {
		[70] = "Bamboo Field",
		[326] = "Blue Flower Field",
		[361] = "Blue HQ",
		[411] = "Badge Guild",
		[438] = "Pine Tree Forest",
		[570] = "Pumpkin Patch",
		[577] = "Cactus Field",
		[685] = "Clover Field",
		[777] = "Brown Bear",
		[973] = "Mountain Top Field",
		[1617] = "Honey Bee",
		[1737] = "Pineapple Patch",
		[1792] = "Treat Dispenser",
		[1876] = "Rose Field",
		[2426] = "Spider Field",
		[2489] = "Star Hall",
		[2524] = "Strawberry Field",
		[2584] = "Stump Field",
		[2743] = "20BeeGate",
		[3176] = "Polar Bear",
		[3367] = "Mythic Meteor Shower",
	},
	[2799] = {
		[70] = "Bamboo Field",
		[326] = "Blue Flower Field",
		[361] = "Blue HQ",
		[411] = "Badge Guild",
		[438] = "Pine Tree Forest",
		[570] = "Pumpkin Patch",
		[577] = "Cactus Field",
		[685] = "Clover Field",
		[777] = "Brown Bear",
		[973] = "Mountain Top Field",
		[1617] = "Honey Bee",
		[1737] = "Pineapple Patch",
		[1792] = "Treat Dispenser",
		[1876] = "Rose Field",
		[2426] = "Spider Field",
		[2489] = "Star Hall",
		[2524] = "Strawberry Field",
		[2584] = "Stump Field",
		[2743] = "20BeeGate",
		[3176] = "Polar Bear",
		[3367] = "Mythic Meteor Shower",
	},
	[2800] = {
		[70] = "Bamboo Field",
		[326] = "Blue Flower Field",
		[361] = "Blue HQ",
		[411] = "Badge Guild",
		[438] = "Pine Tree Forest",
		[570] = "Pumpkin Patch",
		[577] = "Cactus Field",
		[685] = "Clover Field",
		[777] = "Brown Bear",
		[973] = "Mountain Top Field",
		[1617] = "Honey Bee",
		[1737] = "Pineapple Patch",
		[1792] = "Treat Dispenser",
		[1876] = "Rose Field",
		[2426] = "Spider Field",
		[2489] = "Star Hall",
		[2524] = "Strawberry Field",
		[2584] = "Stump Field",
		[2743] = "20BeeGate",
		[3176] = "Polar Bear",
		[3367] = "Mythic Meteor Shower",
	},
	[2801] = {
		[70] = "Bamboo Field",
		[326] = "Blue Flower Field",
		[361] = "Blue HQ",
		[411] = "Badge Guild",
		[438] = "Pine Tree Forest",
		[570] = "Pumpkin Patch",
		[577] = "Cactus Field",
		[685] = "Clover Field",
		[777] = "Brown Bear",
		[973] = "Mountain Top Field",
		[1617] = "Honey Bee",
		[1737] = "Pineapple Patch",
		[1792] = "Treat Dispenser",
		[1876] = "Rose Field",
		[2426] = "Spider Field",
		[2489] = "Star Hall",
		[2524] = "Strawberry Field",
		[2584] = "Stump Field",
		[2743] = "20BeeGate",
		[3176] = "Polar Bear",
		[3367] = "Mythic Meteor Shower",
	},
	[2861] = {
		[1782] = "Slingshot",
	},
	[3075] = {
		[2252] = "YellowCannon",
	},
	[3288] = {
		[714] = "BlueCannon",
	},
}
end a.ay=function()local ab=a.cache.ay if not ab then ab={c=aa()}a.cache.ay=ab end return ab.c end end do local function aa()
return {
	[334] = {
		[166] = "Jump1",
	},
	[344] = {
		[174] = "Jump1",
	},
	[1213] = {
		[152] = "Jump1",
	},
	[1224] = {
		[152] = "Jump1",
		[157] = "Jump1",
	},
	[1235] = {
		[152] = "Jump1",
		[157] = "Jump1",
		[162] = "Jump1",
	},
	[1246] = {
		[157] = "Jump1",
		[162] = "Jump1",
		[2903] = "Jump1",
	},
	[1257] = {
		[162] = "Jump1",
		[2902] = "Jump1",
		[2903] = "Jump1",
	},
	[1268] = {
		[2902] = "Jump1",
		[2903] = "Jump1",
	},
	[1279] = {
		[2902] = "Jump1",
	},
	[1290] = {
		[2414] = "Jump1",
		[2423] = "Jump1",
		[2432] = "Jump1",
	},
	[1301] = {
		[2423] = "Jump1",
		[2432] = "Jump1",
		[2441] = "Jump1",
	},
	[2200] = {
		[2367] = "Jump1",
		[2368] = "Jump1",
	},
	[2201] = {
		[2368] = "Jump1",
		[2369] = "Jump1",
	},
	[2381] = {
		[642] = "Jump1",
		[643] = "Jump1",
	},
	[2383] = {
		[644] = "Jump1",
		[645] = "Jump1",
	},
	[2628] = {
		[3242] = "Jump1",
	},
	[2629] = {
		[3244] = "Jump1",
	},
	[2630] = {
		[3244] = "Jump1",
		[3246] = "Jump1",
	},
	[2631] = {
		[3246] = "Jump1",
		[3248] = "Jump1",
	},
	[2632] = {
		[3248] = "Jump1",
		[3250] = "Jump1",
	},
	[2633] = {
		[3243] = "Jump1",
		[3250] = "Jump1",
	},
	[2737] = {
		[2792] = "Jump1",
	},
	[2792] = {
		[2743] = "Jump",
	},
}
end a.az=function()local ab=a.cache.az if not ab then ab={c=aa()}a.cache.az=ab end return ab.c end end do local function aa()a.b()

const b = a.f()
const c = a.h().State

const d = a.ai()
const e = a.aj()
const f = a.ar()
const g = a.an().GetRoute

const h = a.au()
const i = h.Find
const j = h.HasObstacle

const k = a.E()
const l = k.HorizontalDistanceSquared
const m = k.Stopped
const n = k.InAir
const o = k.Jump
const p = k.WalkRoute

const q = a.a()
const r = q.WaitWhile
const s = q.LocalPlayer

const t= a.at()
const u = (a.av() )
const v = (a.aw() )
const w = (a.ax() )
const x = (a.ay() )
const y = (a.az() )

local z = false
local A = false

const function B(C, D)
	for E, F in C do
		const G = u[E]

for H, I in F do
			G[H] = if D then I else nil
		end
	end
end

const function C(
	D,
	E,
	F,
	G,
	H,
	I
)
if not I then
		const J = F == true
		if z ~= J then
			z = J
			B(x, J)
		end

const K = G == true
		if A ~= K then
			A = K
			B(y, K)
		end
	end

const J = H or t
	const K = I or u
	const L = if not I then e(v, w) else nil

const M, N = i(D, E, J, L and L.Nodes)
	if not M or not N then return nil end

const O = if F and not I then x else nil
	const P = if not I
		then function(P)
return j(D, P)
		end
		else nil

return d(J, K, M, N, D, E, O, L, P)
end

const function D(E, F, G)
const H = b.Character
	const I = b.Humanoid
	const J = b.Root

k.WaitUntilLanded(H, I)
	if m(I) then return false end

const K = G or C(J.Position, E, c.cannon, c.jump_shortcuts)
	if not K then
		const L = b.Notify
L("No path found", F or "<no name>", { Type = "error" })

if l(J.Position, s.SpawnPos.Value.Position) > 81 then
			I.Health = 0
			s.CharacterAdded:Wait()

b.Context.Cancelled = nil
		end

task.wait(1)
		return false
	end

const L = nil

const M = if c.glider then g(J.Position, K) else K
	const N = if L then L.Draw(J.Position, M) else nil
	local O = true

for P, Q in M do
		if m(I) then
			O = false
			break
		end

const R = Q.Label
		const S = R == "Jump" or R == "Jump1"

if R ~= "" and not S then
			if f(R, Q.Position) == false then
				O = false
				break
			end
		else
			const T = Q.Position
			const U = J.Position.Y

if S then
				if R == "Jump1" and I.WalkSpeed > 55 then
					task.wait(0.1)
				end

local V

r(function()
					V = l(J.Position, T)
					return V > 16 and not m(I) and n(H, I)
				end, 4)

if m(I) then
					O = false
					break
				end

if V > 16 or math.abs(U - T.Y) > 2 then
					o()
				end
			end

const V = M[P + 1]
			if not p(I, J, T, V and V.Position, U) then
				O = false
				break
			end
		end
	end

I:Move(Vector3.zero, false)

if L then
		L.Clear(N)
	end
	return O
end

return {
	GetPath = C,
	Pathfind = D,
}
end a.aA=function()local ab=a.cache.aA if not ab then ab={c=aa()}a.cache.aA=ab end return ab.c end end do local function aa()a.b()

const b = a.x().Items

const c = a.f()
const d = c.Context

const e = a.a()
const f = e.RunService
const g = e.LocalPlayer
const h = e.WaitWhile

const i = a.d()
const j = a.ag()

const k = a.aA().Pathfind
const l = a.E()
const m = l.Stopped

const n = a.A()
const o = n.DoDialog
const p = n.Dialog

const q = 500
const r = Vector3.new(-2, 0, 8)

const s = RaycastParams.new()
s.IncludeInstances = { workspace.Cave }

local t
local u

const function v(w, x, y, z)
if x == "Glue Dispenser" or x == "Gummy Mask" or x == "Gummyballer" then
		return u(w)
	end

if not z and (c.Root.Position - w).Magnitude > 9 and not t() then
		return false
	end

const A = c.Root
	if (A.Position - w).Magnitude > 9 then
		if not k(w, x, y) then
			return false
		end

h(function()
			return A.AssemblyLinearVelocity.Magnitude > 0.1
		end, 2)

if (A.Position - w).Magnitude > 9 then
			return false
		end
	end
	return true
end

u = function(w)
const x = c.Character
	const y = c.Humanoid
	const z = c.Root

if (z.Position - w).Magnitude > q then
		const A = workspace.Toys:FindFirstChild"Gummy Bee Claimer"
const B = if A then A:FindFirstChild"Platform"else nil

if
			not B
			or not B:IsA"BasePart"
or not v(B.Position + r, "Gummy Bee Claimer", nil, true)
		then
			return false
		end

const C = workspace:GetServerTimeNow()
		const D = i.Cache().PlayerActiveTimes.Gumdrops
		local E = if type(D) == "number" then math.clamp(2 - (C - D), 0, 2) else 0

while E > 0 and not m(y) do
			E -= f.Heartbeat:Wait()
		end

if not l.WaitUntilLanded(x, y) then
			return false
		end

l.Jump()
		const F = os.clock() + 4

while not b.GummyBee and os.clock() < F and f.Heartbeat:Wait() do
			if m(y) then
				return false
			end
		end

i.Event.PlayerActivesCommand{
			Name = "Gumdrops",
		}

if
			not h(function()
				return not m(y) and (z.Position - w).Magnitude > q
			end, 4) or m(y)
		then
			return false
		end

if not l.WaitUntilLanded(x, y) then
			return false
		end
	end

return l.WalkTo(y, z, w, 8, true)
end

t = function()
if (c.Root.Position - j.GummyBearShop).Magnitude >= q then
		return true
	end

if table.find(i.Cache().Accessories, "Gummy Mask") then
		const w = workspace.NPCs["Gummy Bear"]
		if not v(w.Platform.Position, "Gummy Bear", nil, true) then
			return false
		end

i.Button("NPCs", nil, g, w)
		const x = h(function() return not p.Visible end, 4)

if not x then
			return false
		end

const y = c.Root
		const z = o()

if not z then
			return false
		end

if
			not h(function()
				return (y.Position - w.Platform.Position).Magnitude < q
			end, 4)
		then
			return false
		end
	else
		c.Humanoid.Health = 0
		g.CharacterAdded:Wait()
		task.wait(1)
	end

return not d.Cancelled
end

const w = {
	"Cloud Boost",
	"Cloud Boost+",
}

const function x(
	y,
	z,
	A,
	B,
	C,
	D,
	E,
	F
)
const G = c.Root
	const H = c.Humanoid

const I = z * z
	const J = os.clock()

local K, L = G.Position
local M = 0

while true do
		if d.Cancelled or d.Cancelled2 or A and B and not A[B] then
			return false
		end

const N = G.Position
		const O = if E then y.Position else y

const P = O.X - N.X
		const Q = O.Z - N.Z
		const R = P * P + Q * Q

if R < I then
			if F then
				const S = workspace:GetServerTimeNow()
				for T, U in w do
					const V = i.GetBuffInfo(U)
					if V and S - V < 1 then
						F = nil
						break
					end
				end

if not (L and R > 9) then
					L = nil
					f.Heartbeat:Wait()
					continue
				end
			else
				if D and B then
					b.PreciseCollected[B] = true
				elseif C and A and B then
					A[B] = nil
				end

return true
			end
		end

L = true
		H:Move(Vector3.new(P, 0, Q).Unit, false)
		const S = f.PreRender:Wait()

if os.clock() - J > 0.2 and (G.Position - K).Magnitude < 0.1 then
			M += S
			if M > 0.1 then
				return false
			end
		else
			K = G.Position
			M = 0
		end
	end
end

return {
	Move = v,
	GummyLeave = t,
	FarmParticle = x,
}
end a.aB=function()local ab=a.cache.aB if not ab then ab={c=aa()}a.cache.aB=ab end return ab.c end end do local function aa()
const ab = a.h().State

const b= {
	anomalies = "Combat",
	bosses = "Combat",
	planters = "Planters",
	planter_field = "Planters",
	quests = "Quests",
	claim_quests = "Quests",
	toys = "Toys",
}

const function c(d)
if ab.toys_interrupt ~= true then
		return false
	end

const e = ab.toys_int_wl
	if type(e) ~= "table" or next(e) == nil then
		return true
	end

return e[d] == true
end

const function d(e)
const f = b[e]
	return if f then c(f) else true
end

return {
	Allowed = c,
	AllowedTask = d,
	CATEGORIES = b,
}
end a.aC=function()local ab=a.cache.aC if not ab then ab={c=aa()}a.cache.aC=ab end return ab.c end end do local function aa()a.b()

const b = a.h().State

const c = a.f()
const d = c.Context

const e = a.g()
const f = e.EnabledTasks
const g = e.Queue
const h = e.Fallback
const i = a.aC()

const j = a.d()
.IsPlayerFrozen
const k = a.D()

const l = a.a()
const m = l.LocalPlayer
const n = l.RunService

const o = 1
const p= {}

const function q(r)	for s, t in r do
		if d[t] then
			return true
		end
	end

return false
end

const function r()
return c.Active and b.autofarm and c.Humanoid.Health > 0
end

const function s(t, u)
d.Cancelled = nil
	d.Cancelled2 = nil

if u then
		c.Task2 = t
		const v = e.Priorities.movetofield

if v and t.Priority > v then
			c.Status = "farm"
		end
	else
		c.Task1 = t
		c.Task2 = nil
	end

const v = getthreadidentity()

const w, x = xpcall(t.FN, function(w)
		return debug.traceback(tostring(w), 2)
	end, d)

setthreadidentity(v)
	c.Status = nil

if u then
		c.Task2 = nil
		d.Priority = nil
	end

if w then
		return x
	end

const y = os.clock()
	const z = p[t.Name]

if not z or y - z >= o then
		p[t.Name] = y

const A, B = pcall(function()
			const A = c.Notify
A(`Task Error: {t.Name}`, tostring(x), { Type = "error", Persistent = true })
		end)

if not A then
			warn("Task Error:", t.Name, x, "(not shown:", B, ")")
		end
	end

return nil
end

const function t()
for u, v in h do
		if not r() or d.Cancelled then
			return false
		end

if
			f[v.Name]
			and not (v.SkipConditions and q(v.SkipConditions))
			and not s(v, true)
		then
			return false
		end
	end
	return true
end

const function u(v)
table.clear(d)

if v then
		for w, x in v do
			d[w] = x
		end
	end

return t()
end

const function v()
	k.Add("farm", function()
		while n.Heartbeat:Wait() do
			if c.Humanoid.Health == 0 then
				m.CharacterAdded:Wait()
				task.wait(1)
				continue
			end

if r() then
				table.clear(d)

for w, x in g do
					if not r() then
						break
					end

if
						f[x.Name]
						and i.AllowedTask(x.Name)
						and (x.Name == "menus" or not j())
						and not (x.SkipConditions and q(x.SkipConditions))
					then

const y = s(x, false)
						if y == "farm" then t() end
						c.Task1 = nil

if not y or y == "farm" or d.Cancelled then
							break
						end
					end
				end
			else
				task.wait(0.05)
			end
		end
	end)
end

return {
	Farm = u,
	Start = v,
}
end a.aD=function()local ab=a.cache.aD if not ab then ab={c=aa()}a.cache.aD=ab end return ab.c end end do local function aa()a.b()

const b = a.h().Values
const c = a.x().Items

const d = a.f()
const e = d.Context

const f = a.af()
const g = f.State
const h = f.RetryAt

const i = a.a()
const j = i.RunService.Heartbeat
const k = i.WaitWhile

const l = a.d()
const m = l.PlanterTypes

const n = a.j()
const o = a.aB().Move
const p = a.aD().Farm

const q= {
	Ticket = true,
	Sticker = true,
	Festive = true,
}

const function r(s)
const t = m[s.Type]
	return if t then t.DisplayName else s.Type
end

const function s(t)
return {
		AtPercentage = b[t .. "harvest_at_percentage"] == true,
		Percentage = b[t .. "harvest_at"] ,
		AfterTime = b[t .. "harvest_after_time"] == true,
		Hours = b[t .. "time_to_harvest"] ,
		IgnoreSmoking = b[t .. "ignore_smoking"] == true,
	}
end

const function t(u)
return u.Puffshroom or u.BulbPart.PuffshroomSpores.Enabled
end

const function u(v, w)
const x = v.GrowthPercent
	if x >= 1 then
		return true
	end

if w.AtPercentage and x * 100 >= w.Percentage then
		return true
	end

if w.AfterTime then
		const y = m[v.Type]

if y then
			const z = x * y.MaxGrowth / 3600
			return z >= w.Hours
		end
	end

return false
end

const function v(w, x)
if x.IgnoreSmoking and t(w) then
		return false
	end

if q[w.Type] then
		return w.GrowthPercent >= 1
	end

return true
end

const function w(x)
if e.Cancelled or os.clock() < (h[x.ActorID] or 0) then
		return false
	end

const y = r(x)
	const z = n.Find(x.Pos)

if not z then
		const A = d.Console
A.Warn("Failed to find field for", y)

h[x.ActorID] = os.clock() + 60
		return false
	end

const A = d.Console
A.Status(nil, "Harvesting", y, "in", z)

if not o(x.Pos, y) then
		if not e.Cancelled then
			h[x.ActorID] = os.clock() + 60
			A.Warn("Failed to reach", y, "in", z)
		end

return false
	end

if x.Active then
		x.Collected = true
		l.Event.PlanterModelCollect(x.ActorID)

k(function()
			return not e.Cancelled and x.Active == true
		end, 10)
	end

if x.Active then
		if not e.Cancelled then
			h[x.ActorID] = os.clock() + 60
			A.Warn("Failed to harvest", y, "in", z)
		end

x.Collected = nil
		return false
	end

g.LastFields[y] = z
	g.QuestFields[x.Type] = nil
	const B = f.GetNectar(z)

if B then
		g.LastFields[B] = z
	end

f.SaveState()
	n.Set(z)

const C= {
		NoFarm = true,
		LootOnly = true,
		LootTreats = true,
		IgnorePrioBuff = true,

SkipFlower = true,
		SkipMask = true,
		SkipMats = true,
		SkipConvert = true,
		SkipStatus = true,
	}

const D = c.Field[z]
const E = os.clock() + 8
	local F

while not e.Cancelled and os.clock() < E do
		if next(D.Sticker) or next(D.ItemToken) then
			F = os.clock()
		elseif F and os.clock() - F > 0.5 then
			break
		end

p(C)
		j:Wait()
	end

return true
end

return {
	GetName = r,
	GetConfig = s,

IsSmoking = t,
	IsGrown = u,
	FullyGrownOnly = q,

CanHarvest = v,
	Harvest = w,
}
end a.aE=function()local ab=a.cache.aE if not ab then ab={c=aa()}a.cache.aE=ab end return ab.c end end do local function aa()a.b()

const b = a.a()
.WaitWhile
const c = a.aB().Move

const d = a.f()
const e = d.Context

const f = a.d()
const g = f.PlanterTypes

const h = a.af().RetryAt
const i = a.j()

const function j()	return not e.Cancelled and #f.GetPlanters() < 3 and os.clock() >= (h.Plant or 0)
end

const function k(l)
for m, n in f.GetPlanters() do
		if n.Type == l then
			return true
		end
	end

return false
end

const function l(m, n, o)
const p = (workspace.FlowerZones:FindFirstChild(n) )
local q = p.Position

if n == "Coconut Field" then
		q += Vector3.new(0, 0, -10)
	end

const r = d.Console
const s = g[m].DisplayName
	r.Status(nil, "Planting", s, "in", n, if o then `({o})` else "")
	c(q, n)

if not e.Cancelled and i.Find(d.Root.Position) == n then
		f.Event.PlayerActivesCommand{
			Name = s,
		}

b(function()
			return not e.Cancelled and not k(m)
		end, 10)
	end

if k(m) then
		return true
	elseif not e.Cancelled then
		h.Plant = os.clock() + 60
		h[n] = os.clock() + 300
		r.Warn("Failed to plant", s, "in", n)
	end

return false
end

return {
	CanPlant = j,
	Plant = l,
}
end a.aF=function()local ab=a.cache.aF if not ab then ab={c=aa()}a.cache.aF=ab end return ab.c end end do local function aa()a.b()

const b= {
	Gumdrops = {
		{ Planter = "Candy", Fields = { "Blue Flower Field", "Strawberry Field", "Pineapple Patch" } },
		{ Planter = "Plenty" },
		{ Planter = "Candy" },
		{ Fields = { "Stump Field" } },
	},
	Blueberry = {
		{ Fields = { "Blue Flower Field", "Bamboo Field", "Stump Field", "Pine Tree Forest" } },
	},
	Strawberry = {
		{ Fields = { "Mushroom Field", "Strawberry Field", "Rose Field", "Pepper Patch" } },
	},
	Pineapple = {
		{ Fields = { "Pineapple Patch" } },
	},
	SunflowerSeed = {
		{ Planter = "Tacky" },
		{ Fields = { "Sunflower Field" } },
	},
	Honeysuckle = {
		{ Planter = "Blue Clay" },
		{ Fields = { "Sunflower Field", "Blue Flower Field", "Rose Field" } },
	},
	Stinger = {
		{ Planter = "Heat-Treated", Fields = { "Cactus Field" } },
		{ Fields = { "Cactus Field", "Rose Field" } },
	},
	Whirligig = {
		{ Fields = { "Pine Tree Forest" } },
	},
	["Micro-Converter"] = {
		{ Planter = "Plenty" },
		{ Planter = "Blue Clay", Fields = { "Spider Field" } },
	},
	JellyBeans = {
		{ Planter = "Plenty" },
		{ Planter = "Petal" },
		{ Planter = "Candy" },
	},
	BlueExtract = {
		{ Planter = "Hydroponic" },
	},
	RedExtract = {
		{ Planter = "Heat-Treated" },
		{ Planter = "Red Clay" },
	},
	Glue = {
		{ Planter = "Candy", Fields = { "Stump Field" } },
	},
	Oil = {
		{ Planter = "Hydroponic", Fields = { "Sunflower Field" } },
		{ Planter = "Hydroponic" },
		{ Fields = { "Sunflower Field" } },
	},
	Enzymes = {
		{ Planter = "Heat-Treated", Fields = { "Pineapple Patch" } },
		{ Planter = "Heat-Treated" },
		{ Fields = { "Pineapple Patch" } },
	},
	Neonberry = {
		{ Planter = "Plenty" },
		{ Planter = "Pesticide" },
	},
}

return b
end a.aG=function()local ab=a.cache.aG if not ab then ab={c=aa()}a.cache.aG=ab end return ab.c end end do local function aa()a.b()

const b = a.h().State
const c = a.j()

const d = a.d()
const e = d.PlanterTypes
const f = d.GetPlanters

const g = a.af()
const h = g.State.QuestFields

const i = a.aE()
const j = a.aF()

const k = a.aG()
const l = a.ae()

const function m(n, o)
const p = c.Find(n.Pos)

if o.Type == "Planter Items" then
		const q = if o.Item then k[o.Item] else nil

if q then
			for r, s in q do
				if
					(not s.Planter or s.Planter == n.Type)
					and (not s.Fields or p and table.find(s.Fields, p))
				then
					return true
				end
			end
		end
	elseif o.Type == "Planter Tokens" then
		const q = o.Planter
		const r = e[n.Type]

const s = not o.Field or o.Field == p
		const t = not q or q == "Planter" or r ~= nil and r.DisplayName == q

return s and t
	elseif o.Type == "Planter Nectar" then
		return p ~= nil and g.GetNectar(p) == o.NectarType
	end

return false
end

const function n(o)
return o.GrowthPercent >= 1
		and not (b.quest_planters_ignore_smoking and i.IsSmoking(o))
end

const function o(p, q)

return m(p, q)
		or q.Type == "Planter Tokens" and n(p)
end

const function p(q, r)
for s, t in r do
		if o(q, t) then
			return true
		end
	end

return false
end

const function q(r)
for s, t in r do
		for u, v in f() do
			if n(v) and o(v, t) and i.Harvest(v) then
				return true
			end
		end
	end

for s, t in f() do
		const u = h[t.Type]

if u and u == c.Find(t.Pos) and n(t) and i.Harvest(t) then
			return true
		end
	end

return false
end

const function r(s, t)
const u = k[s]
	if not u then
		return nil, nil
	end

for v, w in u do
		const x = w.Planter
		const y = w.Fields or c.AllFields
		const z = if x then { [x] = t[x] } else t

const A, B = g.FindBest(z, y)
		if A then
			return A, B
		end
	end

return nil, nil
end

const function s(
	t,
	u
)
const v, w = t.NectarType, t.Progress
	const x = if v then l[v] else nil

if not v or not w or not x then
		return nil, nil
	end

local y = w[3] - w[2]

for z, A in f() do
		const B = e[A.Type]

if B and m(A, t) then
			const C = B.NectarMultipliers[v] or 1
			y -= B.MaxGrowth * C
		end
	end

if y <= 0 then
		return nil, nil
	end

return g.FindBest(u, x, v)
end

const function t(
	u,
	v
)
local w, x
	local y

if u.Type == "Planter Items" and u.Item then
		y = u.Item
		w, x = r(u.Item, g.GetAvailable(v))
	elseif u.Type == "Planter Tokens" then
		local z = v
		const A = u.Planter

if A and A ~= "Planter" then
			z = { [A ] = v[A] }
		end

const B = g.GetAvailable(z)
		const C = if u.Field then { u.Field } else c.AllFields

y = "Tokens"
		w, x = g.FindBest(B, C)
	elseif u.Type == "Planter Nectar" and u.NectarType then
		y = u.NectarType
		w, x = s(u, g.GetAvailable(v))
	end

return w, x, y
end

const function u(v)
for w, x in v do
		for y = 1, if x.Type == "Planter Nectar" then 3 else 1 do
			if not j.CanPlant() then
				return true
			end

const z, A, B = t(x, b.quest_allowed_planters)
			if not z or not A then
				break
			end

if not j.Plant(z, A, `{x.Title}: {B}`) then
				return false
			end

h[z] = A
			g.SaveState()
		end
	end

return true
end

return {
	IsForQuests = p,
	Harvest = q,
	Plant = u,
}
end a.aH=function()local ab=a.cache.aH if not ab then ab={c=aa()}a.cache.aH=ab end return ab.c end end do local function aa()a.b()

const b = a.Y().FormatTime

const c = a.h()
const d = c.State
const e = c.Values

const f = a.d()
.PlanterTypes
const g = a.j()

const h = a.af().State
const i = a.aE()

const j = a.y()
const k = a.aH()

const function l(m)	const n = d.planters_method

if n == "Nectar" then
		return i.GetConfig"planters_nectar_"
elseif n == "Manual" then
		const o = i.GetName(m)

for p = 1, 3 do
			const q = `planters_manual_planter{p}_`
			if e[q .. "harvest"] and e[q .. "planter"] == o then
				return i.GetConfig(q)
			end
		end
	end

return nil
end

const function m(n)
if not d.planters_enabled then
		return nil
	end

if
		d.quest_enabled
		and d.quest_planters
		and k.IsForQuests(n, j.State.Planters)
	then
		return nil
	end

if d.planters_method == "Cycles" then
		const o, p = h.Cycle, h.CycleStarted
		if not o or not p then
			return nil
		end

const q = i.GetConfig(`planters_cycles_cycle{o}_`)
		if not q.AfterTime or q.IgnoreSmoking and i.IsSmoking(n) then
			return nil
		end

return math.max(q.Hours * 3600 - (os.time() - p), 0)
	end

const o = l(n)
	const p = f[n.Type]

if not o or not o.AfterTime or not p then
		return nil
	end

if o.IgnoreSmoking and i.IsSmoking(n) then
		return nil
	end

if i.CanHarvest(n, o) and i.IsGrown(n, o) then
		return nil
	end

const q = i.FullyGrownOnly[n.Type] == true
	local r = if q then p.MaxGrowth else math.min(o.Hours * 3600, p.MaxGrowth)

if o.AtPercentage and not q then
		r = math.min(r, p.MaxGrowth * o.Percentage / 100)
	end

return math.max(r - n.GrowthPercent * p.MaxGrowth, 0)
end

return function(n)
const o = i.GetName(n)
	const p = g.Find(n.Pos) or "Unknown Field"
	const q = m(n)

if q then
		return `{o}: {b(q)} left ({p})`
	end

const r = math.floor(n.GrowthPercent * 1000) / 10
	return `{o}: {string.format("%.1f", r)}% ({p})`
end
end a.aI=function()local ab=a.cache.aI if not ab then ab={c=aa()}a.cache.aI=ab end return ab.c end end do local function aa()

const ab = a.f()
const b = a.h().State
const c = a.D()
const d = a.a()
const e = d.HttpService
const f = d.LocalPlayer

const g = a.ab()
const h = a.ac()
const i = a.ad().GetUrl
const j = a.Y()
const k = a.d()
const l = a.aI()

const m = request or http_request
const n = os.clock()

const o = {
	"Ticket",
	"RoyalJelly",
	"StarJelly",
	"Gumdrops",
	"Stinger",
	"Enzymes",
	"Oil",
	"Glue",
	"TropicalDrink",
	"RedExtract",
	"BlueExtract",
	"Micro-Converter",
	"MagicBean",
	"FieldDice",
	"SmoothDice",
	"LoadedDice",
	"CloudVial",
	"Neonberry",
	"Bitterberry",
	"JellyBeans",
	"Cog",
	"RoboPass",
	"AntPass",
	"Snowflake",
	"GingerbreadBear",
	"Slot-Swapper",
}

local p = -math.huge

const function q(r, s, t)
	const u = ab.Notify
	if u then
		u(r, s, { Type = if t then "success" else "error" })
	end
end

const function r(s, t)
const u = if s then s:FindFirstChild(t) else nil
	if u and (u:IsA"NumberValue"or u:IsA"IntValue") then
		const v = u.Value
		if v == v and math.abs(v) < math.huge then
			return j.FormatNum(v)
		end
	end
	return nil
end

const function s()
if not b.webhook_quest_done then
		return nil
	end
	const t, u = pcall(function()
		return table.clone(k.Cache().Quests.Completed)
	end)
	return if t then u else nil
end

const function t(u)
	const v= {}

const function w(x, y, z)
		if y and y ~= "" then
			table.insert(v, { name = x, value = y, inline = not z })
		end
	end

if b.webhook_balloon then
		const x, y = pcall(function()
			const x = k.Cache().HiveBalloon
			return if x then x.Pollen else 0
		end)
		if x and type(y) == "number" and y >= 0 and y < math.huge then
			w("Hive Balloon Pollen", j.FormatNum(y))
		end
	end

if b.webhook_nectars then
		const x = {}
		const y = workspace:GetServerTimeNow()
		for z, A in { "Comforting", "Invigorating", "Motivating", "Refreshing", "Satisfying" } do
			const B, C = pcall(k.GetBuffTile, A .. " Nectar")
			if B and C and type(C.TimerStart) == "number" and type(C.TimerDur) == "number" then
				const D = C.TimerStart + C.TimerDur - y
				if D > 0 and D < math.huge then
					table.insert(x, A .. ": " .. j.FormatTime(D))
				end
			end
		end
		w("Active Nectars", h.Lines(x), true)
	end

if b.webhook_planters then
		const x, y = pcall(function()
			return k.GetPlanters()
		end)
		const z = {}
		if x then
			for A, B in y do
				const C, D = pcall(l, B)
				if C and type(D) == "string" then
					table.insert(z, D)
				end
			end
		end
		w("Planters", h.Lines(z), true)
	end

if b.webhook_items then
		const x, y = pcall(function()
			const x = k.Cache().Eggs
			const y = {}
			for z, A in o do
				const B = x[A] or 0
				const C = k.EggTypes[A]
				if B > 0 and C then
					table.insert(y, `{C.DisplayName}: {j.FormatNum(B)}`)
				end
			end
			return y
		end)
		w("Items", h.Lines(if x then y else {}), true)
	end

if b.webhook_drives then
		const x, y = pcall(function()
			const x = k.Cache().Eggs
			const y = {}
			for z, A in { "Red", "Blue", "White", "Glitched" } do
				const B = x[`{A}Drive`] or 0
				if B > 0 then
					table.insert(y, `{A}: {B}`)
				end
			end
			return y
		end)
		w("Drives", h.Lines(if x then y else {}), true)
	end

if b.webhook_stickers then
		const x, y = pcall(function()
			const x = k.Cache().Stickers
			return `{#x.Book} in the book, {#x.Inbox} in the inbox`
		end)
		w("Stickers", if x then y else nil)
	end

if b.webhook_beequips then
		const x, y = pcall(function()
			const x = k.Cache().Beequips
			return `{#x.Case} in the case, {#x.Storage} in storage`
		end)
		w("Beequips", if x then y else nil)
	end

w("Quests Completed", u, true)
	return v
end

const function u(v, w)
const x = f:FindFirstChild"CoreStats"
const y = h.Build{
		Player = f.Name,
		Extra = t(w),
		Uptime = j.FormatTime(os.clock() - n),
		Honey = r(x, "Honey"),
		Pollen = r(x, "Pollen"),
		Capacity = r(x, "Capacity"),
		Field = ab.FieldName,
		Timestamp = DateTime.now():ToIsoDate(),
		Icon = i"icon.png",
		Test = v,
	}

return g.Send(m, b.webhook_url, e:JSONEncode(y))
end

const function v()
	c.Cancel"webhook"

if not ab.Active or not ab.Notify or not b.webhook then
		return
	end

if not g.ValidateUrl(b.webhook_url) then
		q("Webhook", "Enter a valid Discord webhook URL.", false)
		return
	end

c.Add("webhook", function()
		local w = 0
		local x = s()

while ab.Active and b.webhook do
			const y = math.clamp(b.webhook_interval, 1, 60)
			task.wait(y * 60)

if not ab.Active or not b.webhook then
				break
			end

const z = s()
			const A, B = u(false, h.Completed(x, z))
			if A then
				x = z or x
				w = 0
			else
				w += 1
				const C = ab.Console
				if C then
					C.Warn("Webhook:", B)
				end

if w >= 3 then
					q("Webhook paused", "Three requests failed. Check the URL and re-enable the webhook.", false)
					return
				end
			end
		end
	end)
end

const function w()
	if not ab.Active or not ab.Notify or c.Get"webhook_test"then
		return
	end

const x = os.clock()
	if x - p < 5 then
		q("Webhook", "Please wait before sending another test.", false)
		return
	end
	p = x

c.Add("webhook_test", function()
		const y, z = u(true, nil)
		if ab.Active then
			q("Webhook test", if y then "Test message sent." else z or "Webhook request failed.", y)
		end
	end)
end

return {
	Refresh = v,
	Test = w,
}
end a.aJ=function()local ab=a.cache.aJ if not ab then ab={c=aa()}a.cache.aJ=ab end return ab.c end end do local function aa()
const ab = a.h().OnChange
const b = a.aJ()

ab("webhook", b.Refresh)
ab("webhook_url", b.Refresh)
ab("webhook_interval", b.Refresh)
ab("webhook_quest_done", b.Refresh)
ab("webhook_test", b.Test)

return b.Refresh
end a.aK=function()local ab=a.cache.aK if not ab then ab={c=aa()}a.cache.aK=ab end return ab.c end end do local function aa()
const ab = "https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId=4731371541"
const b = "rbxassetid://10734950309"
const c = "rbxassetid://10709812485"

local d = Color3.fromRGB(41, 74, 122)
const e = d

const f = Color3.fromRGB(21, 22, 23)
const g = Color3.fromRGB(27, 27, 29)
const h = Color3.fromRGB(30, 30, 30)
const i = Color3.fromRGB(33, 33, 33)
const j = Color3.fromRGB(42, 42, 42)
const k = Color3.fromRGB(52, 53, 56)
const l = Color3.fromRGB(65, 67, 71)

const function m(n, o)
	const p = Instance.new"UICorner"
p.CornerRadius = UDim.new(0, o)
	p.Parent = n
	return p
end

const function n(o, p)
	const q = Instance.new"UIListLayout"
q.SortOrder = Enum.SortOrder.LayoutOrder
	q.Padding = UDim.new(0, p)
	q.Parent = o
	return q
end

const function o(p, q)
	const r = Instance.new"UIPadding"
if q.Top then    r.PaddingTop = UDim.new(0, q.Top) end
	if q.Bottom then r.PaddingBottom = UDim.new(0, q.Bottom) end
	if q.Left then   r.PaddingLeft = UDim.new(0, q.Left) end
	if q.Right then  r.PaddingRight = UDim.new(0, q.Right) end
	r.Parent = p
	return r
end

const function p(q, r)
return UDim2.fromOffset(
		math.max(8, (q.X - r.X) / 2),
		math.max(8, (q.Y - r.Y) / 2)
	)
end

const q

= setmetatable({}, { __mode = "k" })

const function r(s)
	s.BackgroundColor3 = d
	q[s] = true

s.Destroying:Once(function()
		q[s] = nil
	end)
end

const function s(t)
	if t ~= d then
		d = t

for u in q do
			u.BackgroundColor3 = t
		end
	end
end

return {
	Indicator = ab,
	SettingsIcon = b,
	IndentIcon = c,

OriginalColor = e,
	BackgroundColor = f,
	ModalBackgroundColor = g,
	TabsBackColor = h,
	ModalTabsBackColor = i,
	FolderColor = j,
	ObjectColor = k,
	ObjectLightColor = l,

MainColor = function()
		return d
	end,

SetMainColor = s,
	BindMainColor = r,

AddCorner = m,
	AddListLayout = n,
	AddPadding = o,
	CenteredPosition = p,

Tween08 = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Tween10 = TweenInfo.new(0.10, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Tween12 = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Tween16 = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	LayoutTween = TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
}
end a.aL=function()local ab=a.cache.aL if not ab then ab={c=aa()}a.cache.aL=ab end return ab.c end end do local function aa()
const ab = a.h().State
const b = a.i()
const c = a.D()

const d = a.j()
const e = d.FieldNames

const f = a.ad()
const g = f.Req
const h = f.GetUrl

const i = a.f()
const j = i.Context

const k = a.a()
const l = k.Players
const m = k.LocalPlayer
const n = k.HttpService

local o

const function p(q)
	if not o then
		return
	end

task.spawn(function()
		const r = n:JSONEncode(q)

if o then
			o:Send(r)
		end
	end)
end

d.OnFollow(function(q)
	p{ type = "farm_field", field = q }
end)

const function q()
	if not o then
		return
	end

const r = ab.follow
	const s = if r ~= "None" then l:FindFirstChild(r) else nil

p{
		type = "follow",
		data = if r ~= "None" and s and s:IsA"Player"then s.UserId else nil,
	}
end

const function r()
	b.Field = nil
	b.Following = nil
	b.Followed = nil

const s = i.Task1
	if s and s.Name == "set_field" then
		j.Cancelled = true
	end
end

const function s()
	const t = os.clock()
	const u, v = pcall(WebSocket.connect, h(tostring(m.UserId), "websocket"))

if not i.Active then
		return false
	end

const w = i.Console
if u then
		w.Log("Connected to websocket in", math.floor((os.clock() - t) * 100) / 100, "seconds")
		o = v
	else
		w.Error("Failed to connect to websocket:", v)
		task.wait(15)

s()
		return false
	end

o.OnMessage:Connect(function(x)

if not i.Active then return end
		const y = string.sub(x, 1, 1)

if y == "{" then

const z, A = pcall(n.JSONDecode, n, x)
			if not z or not A.type then
				return
			end

if A.type == "farm_field" then
				b.Following = true

const B = i.Task1
				if B and B.Name == "set_field" then
					j.Cancelled = true
				end

if e[A.field] and not ab.follow_fields_bl[A.field] then
					b.Field = A.field
				end
			elseif A.type == "follow_stop" then
				b.Following = nil
			elseif A.type == "followed" then
				b.Followed = A.value
			elseif A.type == "planter_times" then

end

if o then
				o:Send(n:JSONEncode{
					_id = A._id,
					type = "ack",
				})
			end
		elseif y == "g" then
			const z = n:JSONEncode{
				username = "Atlas BSS",
				avatar_url = h"icon.png",
				embeds = {
					{
						author = {
							name = `{if string.sub(x, 2, 2) == "t" then "Webhook Test" else "Atlas BSS"} - {identifyexecutor()}`,
							icon_url = h"icon.png",
						},
						image = {
							url = "attachment://image.png",
						},
					},
				},
			}

const A = '--boundary\nContent-Disposition: form-data; name="payload_json"\n\n'
				.. z
				.. "\n"
				.. '--boundary\nContent-Disposition: form-data; name="file[0]"; filename="image.png"\n'
				.. "Content-Type: image/png\n\n"
				.. string.sub(x, 3)
				.. "\n--boundary--"

g({
				Method = "POST",
				Url = ab.webhook_graph_url,
				Headers = { ["Content-Type"] = "multipart/form-data; boundary=boundary" },
				Body = A,
			}, "Failed to send graph:")
		end
	end)

o.OnClose:Connect(function()

if o ~= v then return end
		o = nil

if not i.Active then
			return
		end

w.Warn"Connection to websocket closed"
r()

c.Add("websocket", function()
			task.wait(15)
			s()
		end)
	end)

q()
	return true
end

const function t()
	const u = o
	if u then
		o = nil
		u:Close()
		r()
	end
end

const function u()
	c.Cancel"websocket"
t()

if ab.enable_websocket then
		c.Add("websocket", s)
	end
end

return {
	Close = t,
	Connect = u,
	FollowPlayer = q,
	Send = p,
}
end a.aM=function()local ab=a.cache.aM if not ab then ab={c=aa()}a.cache.aM=ab end return ab.c end end do local function aa()a.b()

const b = a.h().State

const c = a.f()
const d = c.Context

const e = a.d()
const f = e.LocalAnimation
const g = e.Events

const h = a.x()
const i = h.List
const j = h.Items

const k = getconnections(g.FlyingEntityMove.OnClientEvent)[1].Function
const l = getconnections(g.FlyingEntityMoveToPart.OnClientEvent)[1].Function
const m = getconnections(g.FlyingEntityCreate.OnClientEvent)[1].Function
const n = getconnections(g.FlyingEntityDestroy.OnClientEvent)[1].Function

const o = j.RbcMobsIdToBucket
const p = j.GoldCog

const q = j.Cog
const r = j.CogTurret
const s = j.Mech
const t = j.MegaMech
const u = j.PartyCog
const v = j.PartyCogTurret
const w = j.PartyMech
const x = j.PartyMegaMech

const function y(z, ...)
	local A = e.FlyingEntitiesByID[z]
if A then
		const B = A.TypeName
		if B ~= "Bee" or not b.hide_bees then

(A ):MoveTo(...)
		end

if (B == "Cogmower" or B == "Cogturret") and c.Status == "farm" then
			const C = c.Task1
			if C and C.Name == "rbc" then
				d.Cancelled2 = true
			end
		end
	end
end

const function z(
	A,
	B,
	C,
	D,
	E,
	...
)
	local F = e.FlyingEntitiesByID[A]
if F then
		const G = F.TypeName
		if G ~= "Bee" or not b.hide_bees then

(F ):MoveToPart(B, C, E, D, ...)
		end

if (G == "Cogmower" or G == "Cogturret") and c.Status == "farm" then
			const H = c.Task1
			if H and H.Name == "rbc" then
				d.Cancelled2 = true
			end
		end
	end
end

const function A(B, C, D, E)

const F = e.CreateLocalFlyingEntity(B, C, D, E)
	local G = E.TypeName

if G ~= "Bee" then
		local H = E.ClientParams

local I = (
			G == "Cogmower" and (H and (H.Gold and p or (H.Party and u)) or q)
			or G == "Cogturret" and (H and (H.Party and v) or r)
			or G == "Mechsquito" and (H and (H.Party and w or s) or s)
			or G == "Mega Mechsquito" and (H and (H.Party and x or t) or t)
		)

if I then
			I[B] = F
			o[B] = I
		end
	end
end

const function B(C)
local D = e.FlyingEntitiesByID[C]
if D then
		if D.TypeName ~= "Bee" then
			local E = o[C]
			if E then
				E[C] = nil
				o[C] = nil
			end
		end

(D ):Destroy()
	end
end

const C, D = {}, {
	"LocalCogmowers",
	"LocalCogturrets",
	"LocalMechsquitos",
	"LocalMegaMechsquitos",
}

for E, F in D do
	const G = (require )((f )[F])
	C[F] = debug.getupvalue(G.Init, 1)
end

const function E()
	for F, G in C do
		for H, I in G do
			const J = I.Model.Name
			const K = string.find(J, "Party")
			const L = string.find(J, "Gold")

const M = (
				string.find(J, "Cogmower") and (L and p or (K and u) or q)
				or string.find(J, "Cogturret") and (K and v or r)
				or string.find(J, "Mechsquito") and (K and w or s)
				or string.find(J, "Mega Mechsquito") and (K and x or t)
			)

if M then
				const N = I.Entity.ID
				M[N] = I
				o[N] = M
			end
		end
	end
end

return function(F)
	if k and l and m and n then
		const G = isfunctionhooked(k)

if not F then
			if G then
				for H, I in { k, l, m, n } do
					restorefunction(I)
					i[I] = nil
				end
			end

table.clear(o)
			table.clear(p)

table.clear(q)
			table.clear(r)
			table.clear(s)
			table.clear(t)

table.clear(u)
			table.clear(v)
			table.clear(w)
			table.clear(x)
		elseif not G then
			E()

hookfunction(k, newcclosure(y))
			i[k] = true

hookfunction(l, newcclosure(z))
			i[l] = true

hookfunction(m, newcclosure(A))
			i[m] = true

hookfunction(n, newcclosure(B))
			i[n] = true
		end
	end
end
end a.aN=function()local ab=a.cache.aN if not ab then ab={c=aa()}a.cache.aN=ab end return ab.c end end do local function aa()
const ab = a.aL()
const b = a.h()
const c = b.OnChange
const d = b.State
const e = a.e()
const f = a.x().List

const g = a.a()
const h = g.Players
const i = g.LocalPlayer
const j = g.RunService
const k = g.Lighting

const l = a.d()
const m = l.SecureCall
const n = a.a()
.ReplicatedStorage.LocalBees

const o = a.aM()
const p = a.aN()

c("enable_websocket", o.Connect)

const function q(r)
	if not j or not j.Set3dRenderingEnabled then
		return
	end
	pcall(function()
		j:Set3dRenderingEnabled(r)
	end)
end

c("hide_3d_rendering", function(r)
	q(r ~= true)
end)
q(d.hide_3d_rendering ~= true)

c("color", function(r)
	if type(r) == "string" then
		ab.SetMainColor(Color3.fromHex(r))
	end
end)

do
	c("hide_bees", function(r)
		p(r)
		const s = l.LocalBees
		const t = s.UpdateAppearance

if r and not e.Get"hide_bees"then
			const u = workspace.Bees.ChildAdded:Connect(function(u)
				j.Heartbeat:Wait()
				u:Destroy()
			end)

workspace.Bees:ClearAllChildren()
			e.Add("hide_bees", u)

if not isfunctionhooked(t) then
				hookfunction(t, function() end)
				f[t] = true
			end
		elseif not r then
			e.Disconnect"hide_bees"
			if isfunctionhooked(t) then
				restorefunction(t)
				f[t] = nil

for u, v in m(s.GetOwnerBeeArrays, n) do
					for w, x in v do
						if x.Body and not x.Body.Parent then
							m(s.CreateBody, n, x)
						end
					end
				end
			end
		end
	end)

c("hide_flowers", function(r)
		if r then
			local s = workspace:FindFirstChild"Flowers"
if s then
				s:Destroy()
			end

local t = l.UpdateFieldBoostParticles
			if not isfunctionhooked(t) then
				hookfunction(t, function() end)
			end
		end
	end)

c("hide_balloons", function(r)
		if r then
			local s = workspace.Balloons:FindFirstChild"FieldBalloons"
if s then
				s:Destroy()
			end
		end
	end)

c("hide_other_players", function(r)
		if r and not e.Get"hide_other_players"then
			const function s(t)
				if t ~= i then
					const u = t.Character
					if u then
						u:Destroy()
					end

e.Add(t.Name, t.CharacterAdded:Connect(function(v)
						v:Destroy()
					end))
				end
			end

for t, u in h:GetPlayers() do
				s(u)
			end

e.Add("hide_other_players", h.PlayerAdded:Connect(s))
		elseif not r then
			e.Disconnect"hide_other_players"

for s, t in h:GetPlayers() do
				e.Disconnect(t.Name)
			end
		end
	end)

c("hide_bss_ui", function(r)
		i.PlayerGui.ScreenGui.Enabled = not r
	end)

local r
local s
local t

c("hide_main", function(u)
		if u and not e.Get"hide_main"then
			const v = l.Cache()
			const w = workspace.Terrain

s = settings().Rendering.QualityLevel
			settings().Rendering.QualityLevel = Enum.QualityLevel.Level01

t = v.Settings.PollenPopUps ~= false
			if t then
				v.Settings.PollenPopUps = false
				l.Event.PlayerSettingsEvent("PollenPopUps", false)
			end

r = {
				[w] = {
					WaterWaveSize = w.WaterWaveSize,
					WaterWaveSpeed = w.WaterWaveSpeed,
					WaterReflectance = w.WaterReflectance,
					WaterTransparency = w.WaterTransparency,
				},
				[k] = {
					GlobalShadows = k.GlobalShadows,
					FogEnd = k.FogEnd,
					FogStart = k.FogStart,
					Brightness = k.Brightness,
				},
			}

w.WaterWaveSize = 0
			w.WaterWaveSpeed = 0
			w.WaterReflectance = 0
			w.WaterTransparency = 0

k.GlobalShadows = false
			k.FogEnd = math.huge
			k.FogStart = math.huge
			k.Brightness = 0

e.Add("hide_main", k.Changed:Connect(function()
				k.GlobalShadows = false
				k.FogEnd = math.huge
				k.FogStart = math.huge
				k.Brightness = 0
			end))
		elseif not u and r and s and t ~= nil then
			e.Disconnect"hide_main"

for v, w in r do
				for x, y in w do
					(v )[x] = y
				end
			end

r = nil
			settings().Rendering.QualityLevel = s

const v = l.Cache()
			if v.Settings.PollenPopUps ~= t then
				v.Settings.PollenPopUps = t
				l.Event.PlayerSettingsEvent("PollenPopUps", t)
			end
		end
	end)
end
return true
end a.aO=function()local ab=a.cache.aO if not ab then ab={c=aa()}a.cache.aO=ab end return ab.c end end do local function aa()
const ab = a.f()
const b = a.h()

const c = a.a()
const d = c.LocalPlayer
const e = c.HttpService

const f = "default"
const g = "atlas/_autoload.json"
const h = tostring(d.UserId)

if not isfile(`atlas/{f}.json`) then
	const i, j = b.WriteConfig(f, "{}")
	if not i then warn(`Failed to create default config: {j}`) end
end

local i= {}

if isfile(g) then
	const j, k = pcall(function()
		return e:JSONDecode(readfile(g))
	end)

if j and type(k) == "table" then
		for l, m in k do
			if type(l) == "string" and l ~= "" and type(m) == "table" then
				const n, o = m[1], m[2]
				if type(n) == "string" and n ~= "" and type(o) == "string" and o ~= "" then
					i[l] = { n, o }
				end
			end
		end
	end
end

const j = i[h]
const k = i[d.Name]

const function l(m)
const n, o = pcall(function()
		writefile(g, e:JSONEncode(m))
	end)

return n, if n then nil else tostring(o)
end

if not j or j[2] ~= d.Name or k then
	const m = j or k

i[h] = {
		if m then m[1] else f,
		d.Name,
	}

if k then
		i[d.Name] = nil
	end

const n, o = l(i)
	if not n then warn(`Failed to save autoload map: {o}`) end
end

const function m()
const n = {}
	for o, p in i do
		table.insert(n, p[2])
	end
	return n
end

const function n(o)
const p, q = l(o)
	if p then
		i = o
	end
	return p, q
end

const function o(p, q)
const r = table.clone(i)
	r[p] = q
	return n(r)
end

const function p(q)
if q == "" then
		return false, "Username cannot be empty"
	elseif q == d.Name then
		return false, "Cannot add your own username"
	elseif i[q] then
		return false, "Username already added"
	else
		for r, s in i do
			if s[2] == q then
				return false, "Username already added"
			end
		end
	end

const r = ab.SelectedConfig
	const s, t = o(q, { r, q })
	if not s then return false, t end

ab.SelectedProfile = {
		UserId = nil,
		Username = q,
		Autoload = r,
	}

return true, nil
end

const function q()
const r = ab.SelectedProfile
	const s = r.UserId or r.Username

if s == h then
		return false, "Cannot delete your own autoload profile"
	end

const t, u = o(s, nil)
	if not t then return false, u end

const v = i[h]
	ab.SelectedProfile = {
		UserId = h,
		Username = d.Name,
		Autoload = if v then v[1] else ab.ActiveConfig,
	}

return true, nil
end

const function r(s)
for t, u in i do
		if u[2] == s then
			ab.SelectedProfile = {
				UserId = t,
				Username = s,
				Autoload = u[1],
			}
			return true, nil
		end
	end

return false, `Autoload not found for {s}`
end

const function s()
const t = ab.SelectedConfig
	const u = ab.SelectedProfile
	const v = u.UserId or u.Username

const w, x = o(v, { t, u.Username })
	if not w then return false, x end

u.Autoload = t
	return true, nil
end

const function t(u)

const v = i[h]
	if not v then return end

const w = v[1]
	const x, y = u(w)
	if x then
		ab.SelectedProfile.Autoload = w
		ab.SelectedConfig = w
		return
	else
		warn(`Failed to load autoload config: {y}`)
	end

const z, A = u(f)
	if not z then warn(`Failed to load default config: {A}`) end
end

const function u(v, w)
const x = i
	local y

for z, A in x do
		if A and A[1] == v then
			const B = y or table.clone(x)
			B[z] = { w, A[2] }
			y = B
		end
	end

if y then
		if not isfile(`atlas/{w}.json`) then
			return false, "Cannot redirect to a missing config"
		end

const z, A = n(y)
		if not z then return false, A end
	end

const z = ab.SelectedProfile
	const A, B = pcall(delfile, `atlas/{v}.json`)

if not A and y then
		const C, D = n(x)
		if not C then
			if z.Autoload == v then
				z.Autoload = w
			end

return false, `{B}\n{D}`
		end
	elseif A and y and z.Autoload == v then
		z.Autoload = w
	end

return A, if A then nil else `Failed to delete config file: {B}`
end

return {
	GetMap = m,
	Add = p,
	Delete = q,

Select = r,
	Set = s,

LoadPlayerConfig = t,
	Redirect = u,
}
end a.aP=function()local ab=a.cache.aP if not ab then ab={c=aa()}a.cache.aP=ab end return ab.c end end do local function aa()
const ab = a.f()
const b = a.h()

const c = a.aP()
const d = a.j()
.FieldNames
const e = a.a()
.HttpService

const f = b.Values
const g = b.Defaults
const h = b.Sliders

const i = b.WriteConfig
const j = "default"

const function k()	if not isfolder"atlas"then
		return { j }
	end

const l, m = pcall(listfiles, "atlas")
	if not l or type(m) ~= "table" then return { j } end

const n = {}
	for o, p in m do
		const q = p:match"([^/\\]+)%.json$"		if q and q:sub(1, 1) ~= "_" then
			table.insert(n, q)
		end
	end

if #n == 0 then
		table.insert(n, j)
	end

return n
end

const function l(m)
if m:sub(1, 1) == "_" then
		return false, "Config name cannot start with an underscore"
	elseif m:match"[/\\]"then
		return false, "Config name cannot contain slashes"
	elseif m:match"%.json$"then
		return false, "Config name cannot end with .json"
	elseif m == "" then
		return false, "Config name cannot be empty"
	end

return true, nil
end

const function m(n)
if isfile(`atlas/{n}.json`) then
		return false, "Config already exists"
	end

const o, p = l(n)
	if not o then return false, p end

const q, r = i(n, "{}")
	if not q then return false, r end

ab.SelectedConfig = n
	return true, nil
end

const function n(o)
if o == ab.ActiveConfig then
		return false, "Cannot delete the active config"
	end

const p = `atlas/{o}.json`
	if not isfile(p) then return false, "Config file not found" end

const q, r = c.Redirect(o, ab.ActiveConfig)
	if not q then return false, r end

ab.SelectedConfig = ab.ActiveConfig
	return true, nil
end

const function o(p, q)

const r = `atlas/{p}.json`
	if not isfile(r) then return nil, "Config file not found" end

if q then

const s, t = b.SaveConfig(true)
		if not s then return nil, t end
	end

const s, t = pcall(readfile, r)
	if not s then return nil, `Failed to read config file: {t}` end

return t, nil
end

const function p(q, r)
const s, t = o(q, q == ab.ActiveConfig)

if s == nil then
		return false, t
	end

return i(r, s)
end

const function q(r)
local s = `{r}_copy`
	while isfile(`atlas/{s}.json`) do
		s = `{s}_copy`
	end

const t, u = p(r, s)
	if not t then return false, u end

ab.SelectedConfig = s
	return true, nil
end

const function r(s, t)
if isfile(`atlas/{t}.json`) then
		return false, "Config already exists"
	end

const u, v = l(t)
	if not u then return false, v end

const w, x = p(s, t)
	if not w then return false, x end

const y, z = c.Redirect(s, t)
	if not y then return false, z end

if ab.ActiveConfig == s then
		ab.ActiveConfig = t
	end

ab.SelectedConfig = t
	return true, nil
end

const function s(t)
if not isfile(`atlas/{t}.json`) then
		return false, "Config file not found"
	end

return i(t)
end

const function t(u, v)

const w, x = pcall(e.JSONDecode, e, u)
	if not w or type(x) ~= "table" then return false, `Failed to decode JSON: {x}` end

if v then
		ab.ActiveConfig = v
	end

const y

= {}

for z, A in g do
		const B = f[z]
		const C= x[z]
		local D = A

if type(C) == "table" and type(A) == "table" then
			const E= {}

for F, G in C do
				if type(F) == "string" and G == true then
					E[F] = true
				end
			end

D = E
		elseif type(C) == "number" and type(A) == "number" and C == C then
			const E = h[z]
			if E then
				const F = if E.Options then E.Options.Step else nil
				D = b.GetSliderValue(C, E.Min, E.Max, F)
			else
				D = C
			end
		elseif type(C) == "string" and type(A) == "string" then
			if z == "field" then
				if d[C] then
					D = C
				end
			elseif z ~= "color" or pcall(Color3.fromHex, C) then
				D = C
			end
		elseif type(C) == "boolean" and type(A) == "boolean" then
			D = C
		end

if b.Set(z, D, true) then
			table.insert(y, {
				Id = z,
				Value = D,
				Old = B,
			})
		end
	end

for z, A in y do
		task.spawn(b.RunLoadedAction, A.Id, A.Value, A.Old)
	end

if not v then
		return b.SaveConfig(true, true)
	end

return true, nil
end

const function u(v)
const w, x = o(v, true)

if w == nil then
		return false, x
	end

return t(w, v)
end

return {
	ListConfigs = k,
	CreateConfig = m,
	DeleteConfig = n,

DuplicateConfig = q,
	RenameConfig = r,

SaveToConfig = s,
	ImportJSON = t,
	LoadConfig = u,
}
end a.aQ=function()local ab=a.cache.aQ if not ab then ab={c=aa()}a.cache.aQ=ab end return ab.c end end do local function aa()
const ab = a.f()
const b = a.h()
const c = b.GetUpdateEvent
const d = b.OnChange

const e = a.aP()
const f = a.aQ()

const function g()
	b.Set("config_select", ab.SelectedConfig, true)
	b.Set("profile_select", ab.SelectedProfile.Username, true)

const h = c"config_loaded"
const i = c"profile_current"

if h and i then
		h(`Loaded config: {ab.ActiveConfig}`)
		i(`Config to autoload: {ab.SelectedProfile.Autoload}`)
	end
end

const function h(i, j, k, l)
	const m = ab.Notify
if not j then
		m("Error", k or "Config action failed", { Type = "error" })
		return
	end

if l then
		const n = l.CloseDropdown
		if n then
			const o = b.Events[n]
			const p = if o then o.DropdownClose else nil

if p then
				p()
			end
		end

const o = l.Message
		if o then
			m(i, if type(o) == "string" then o else o(), {
				Type = "success",
			})
		end
	end

if not (l and l.SkipRefresh) then
		g()
	end
end

const function i(j, k, l, m)
	d(j, function()
		const n, o = l()
		h(k, n, o, m)
	end)
end

const function j(
	k,
	l,
	m,
	n
)
	d(k, function(o)
		if type(o) == "string" then
			const p, q = m(o)
			h(l, p, q, n)
		end
	end)
end

d("config_select", function(k)
	if type(k) == "string" then
		ab.SelectedConfig = k
		g()
	end
end)

i("config_load", "Config Loaded", function()
	return f.LoadConfig(ab.SelectedConfig)
end, {
	Message = function()
		return `Loaded config: {ab.ActiveConfig}`
	end,
})

i("config_duplicate", "Config Duplicated", function()
	return f.DuplicateConfig(ab.SelectedConfig)
end, { CloseDropdown = "config_select" })

i("config_save", "Config Saved", function()
	return f.SaveToConfig(ab.SelectedConfig)
end, {
	Message = function()
		return `Saved to config: {ab.SelectedConfig}`
	end,
})

i("config_delete", "Config Deleted", function()
	return f.DeleteConfig(ab.SelectedConfig)
end, { Message = "Deleted config", CloseDropdown = "config_select" })

j("config_create", "Config Created", f.CreateConfig, { CloseDropdown = "config_select" })

j("config_rename", "Config Renamed", function(k)
	return f.RenameConfig(ab.SelectedConfig, k)
end, { CloseDropdown = "config_select" })

i("config_export", "Config Exported", function()
	setclipboard(b.Export())
	return true, nil
end, { Message = "Copied config to clipboard", SkipRefresh = true })

j("config_import", "Config Imported", function(k)
	return f.ImportJSON(k)
end, {
	Message = "Imported config from JSON",
	SkipRefresh = true,
})

j("profile_select", "Profile Selected", e.Select)
j("profile_add", "Profile Added", e.Add, { CloseDropdown = "profile_select" })
i("profile_set", "Profile Set", e.Set, { Message = "Set config for profile" })

i(
	"profile_delete",
	"Profile Deleted",
	e.Delete,
	{ Message = "Deleted autoload profile", CloseDropdown = "profile_select" }
)

return g
end a.aR=function()local ab=a.cache.aR if not ab then ab={c=aa()}a.cache.aR=ab end return ab.c end end do local function aa()
const ab = a.aL()
const b = ab.AddCorner

const c = a.a()
const d = c.TweenService
const e = c.RunService.PreRender

local f

const function g()
	if f then
		return f:Clone()
	end

const h = (Instance.new"Frame")
h.Name = "Bar"
	h.Active = true
	h.BorderSizePixel = 0
	h.ClipsDescendants = true
	const i = b(h, 4)
	i.BottomLeftRadius = UDim.new(0, 0)
	i.BottomRightRadius = UDim.new(0, 0)
	h.Size = UDim2.new(1, 0, 0, 25)

const j = Instance.new"TextLabel"
j.BackgroundTransparency = 1
	j.Font = Enum.Font.GothamBold
	j.TextColor3 = Color3.new(1, 1, 1)
	j.TextSize = 14
	j.TextXAlignment = Enum.TextXAlignment.Left
	j.Position = UDim2.fromOffset(10, -1.5)
	j.Size = UDim2.new(1, -45, 1, 0)
	j.Parent = h

const k = Instance.new"ImageButton"
k.BackgroundTransparency = 1
	k.Image = ab.Indicator
	k.Rotation = 90
	k.Position = UDim2.new(1, -25, 0, 2.5)
	k.Size = UDim2.fromOffset(20, 20)
	k.Parent = h

f = h
	return h:Clone()
end

return function(h, i, j)
	const k = g()
	ab.BindMainColor(k)

const l = k.TextLabel
	l.Text = i

do
		const m = Instance.new"UIDragDetector"
m.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		m.Parent = k

local n
local o
local p

const function q(r)
if n and o then
				const s = r - n
				return o + UDim2.fromOffset(s.X, s.Y)
			end
			return nil
		end

const function r()
			if p then
				h.Position = p
				p = nil
			end
		end

m.DragStart:Connect(function(s)
			n = s
			o = h.Position
			p = nil
		end)

m.DragContinue:Connect(function(s)
			const t = p ~= nil
			p = q(s)

if p and not t then
				e:Once(r)
			end
		end)

m.DragEnd:Connect(function(s)
			p = q(s)
			r()

n = nil
			o = nil
		end)
	end

local m = false
	const n = k.UICorner
	const o = k.ImageButton

const function p(q)

if m == q then return end
		m = q

d:Create(o, ab.Tween12, {
			Rotation = if m then 180 else 90,
		}):Play()

n.BottomLeftRadius = UDim.new(0, if m then 4 else 0)
		n.BottomRightRadius = UDim.new(0, if m then 4 else 0)
		j(m)
	end

o.Activated:Connect(function()
		p(not m)
	end)

k.Parent = h
	return k, p
end
end a.aS=function()local ab=a.cache.aS if not ab then ab={c=aa()}a.cache.aS=ab end return ab.c end end do local function aa()
const ab = a.a()
.TweenService
const b = a.aS()
const c = a.aL()

const function d(e, f, g)	const h = math.max(120, e.X - 16)
	const i = math.max(120, e.Y - 16)
	const j = math.min(f.X, h)
	const k = math.min(f.Y, i)

return Vector2.new(
		math.clamp(g.X, j, h),
		math.clamp(g.Y, k, i)
	)
end

return function(
	e,
	f,
	g,
	h,
	i,
	j
)
	local k = d(g.AbsoluteSize, i, h)
	local l = false

const function m()
return UDim2.fromOffset(k.X, if l then 25 else k.Y)
	end

const n = if j then j.OnSizeChanged else nil
	e.Size = m()

const o = Instance.new"Frame"
o.AnchorPoint = Vector2.new(1, 1)
	o.BackgroundTransparency = 1
	o.Position = UDim2.fromScale(1, 1)
	o.Size = UDim2.fromOffset(20, 20)
	o.Parent = e

const p, q = b(e, f, function(p)
		l = p
		o.Visible = not l

const q = ab:Create(e, c.Tween10, {
			Size = m(),
		})

q:Play()
		return q
	end)

const function r(s, t)
k = d(g.AbsoluteSize, i, Vector2.new(s, t))
		e.Size = m()

if n then n(k) end
		return k
	end

const s = Instance.new"UIDragDetector"
s.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
	s.Parent = o

local t
local u

s.DragStart:Connect(function(v)
		t = v
		u = e.AbsoluteSize
	end)

s.DragContinue:Connect(function(v)
		const w = u + (v - t)
		r(w.X, w.Y)
	end)

const function v()
return k
	end

return {
		Bar = p,
		SetCollapsed = q,

SetSize = r,
		GetExpandedSize = v,
	}
end
end a.aT=function()local ab=a.cache.aT if not ab then ab={c=aa()}a.cache.aT=ab end return ab.c end end do local function aa()
const ab = a.aL()
local b

return function(c, d, e)
	if not b then
		const f = Instance.new"TextButton"
b = f

f.AutoButtonColor = true
		f.BackgroundColor3 = ab.ObjectColor
		f.BackgroundTransparency = 0.35
		f.BorderSizePixel = 0
		f.Font = Enum.Font.GothamBold
		f.TextColor3 = Color3.new(1, 1, 1)
		f.TextSize = 12
		f.Size = UDim2.new(0, 60, 0.8, 0)
		ab.AddCorner(f, 4)
	end

const f = b:Clone()
	f.Text = d
	f.Position = e
	f.Parent = c
	return f
end
end a.aU=function()local ab=a.cache.aU if not ab then ab={c=aa()}a.cache.aU=ab end return ab.c end end do local function aa()
const ab = a.a()
const b = ab.GuiService

const c = a.aL()
const d = c.AddCorner
const e = c.AddPadding
const f = c.AddListLayout

const g = a.aT()
const h = a.aU()

const i = 8
local j

const function k()
	if not j then
		const l = Instance.new"Frame"
l.Name = "Modal"
		l.Active = true
		l.BackgroundColor3 = c.ModalBackgroundColor
		l.BorderSizePixel = 0
		l.ClipsDescendants = true
		d(l, 4)

const m = Instance.new"ScrollingFrame"
m.AutomaticCanvasSize = Enum.AutomaticSize.Y
		m.BackgroundTransparency = 1
		m.BorderSizePixel = 0
		m.CanvasSize = UDim2.new()
		m.ScrollBarThickness = 6
		m.ScrollingDirection = Enum.ScrollingDirection.Y
		m.Size = UDim2.fromScale(1, 1)

const n = f(m, 4)
		n.HorizontalAlignment = Enum.HorizontalAlignment.Center

e(m, { Left = 10, Right = 10, Top = 35, Bottom = 10 })
		m.Parent = l

const o = Instance.new"TextBox"
o.BackgroundColor3 = c.ObjectColor
		o.BorderSizePixel = 0
		o.ClearTextOnFocus = true
		o.Font = Enum.Font.GothamBold
		o.TextColor3 = Color3.new(1, 1, 1)
		o.TextSize = 13
		o.PlaceholderText = "Search"
		o.Text = ""
		o.Size = UDim2.fromOffset(150, 20)
		d(o, 4)
		e(o, { Bottom = 4 })
		o.Parent = m

j = l
	end

return (j

):Clone()
end

return function(l, m, n, o)
	const p = k()
	const q = p.ScrollingFrame

const r = Vector2.new(300, if m then m.AbsoluteSize.Y else 520)
	const s = g(p, n, l, r, o or Vector2.new(300, 200))
	const t = s.GetExpandedSize().X

const u = l.AbsoluteSize
	local v = if m then m.AbsolutePosition.X + m.AbsoluteSize.X + i else i

if v + t > u.X then
		v = math.max(8, u.X - t - i)
	end

const w = if m then m.AbsolutePosition.Y + b:GetGuiInset().Y else i
	p.Position = UDim2.fromOffset(v, w)
	p.Parent = l

const x = h(s.Bar, "Close", UDim2.new(1, -90, 0, 3.5))
	x.Activated:Once(function()
		p:Destroy()
	end)

return {
		Instance = p,
		Box = q,
		Bar = s.Bar,
	}
end
end a.aV=function()local ab=a.cache.aV if not ab then ab={c=aa()}a.cache.aV=ab end return ab.c end end do local function aa()a.b()

const b = a.h()
const c = a.a()
.TweenService
const d = a.aL()

const e= setmetatable({}, { __mode = "k" })

const function f(g, h, i)
	const j = g.Parent
	const k = if j then e[j] else nil

if k then
		k(g, h, i)
	else
		g.Visible = h
	end
end

const function g(h, i, j)
	if not i then
		return
	end

const k = i.Id
	const l = if i.Value ~= nil then i.Value else true

const function m(n, o)
		if j then
			j(n)
		else
			f(h, n, o)
		end
	end

if type(k) == "boolean" then
		m(k == l, false)
	else
		m(b.Values[k] == l, false)
		h.Destroying:Once(b.Subscribe(k, function(n)
			m(n == l, true)
		end))
	end
end

const function h(i, j)
	const k= {}

const function l(m)
		const n = m.Animation
		m.Animation = nil

if n then
			n.Tween:Cancel()
			n.Tween:Destroy()
		end
	end

const function m(n)
		const o = k[n]
		if not o then
			return
		end

k[n] = nil
		l(o)

n.ClipsDescendants = o.Clipped
		n.Size = o.Size
		n.Visible = o.Visible
	end

e[i] = function(n, o, p)
		const q = k[n]

if not p then
			if q then
				q.Visible = o
				m(n)
			elseif n.Visible ~= o then
				n.Visible = o
			else
				return
			end
		elseif q then
			if q.Visible == o then
				return
			end

q.Visible = o
		elseif n.Visible ~= o then
			k[n] = {
				Visible = o,
				Size = n.Size,
				Clipped = n.ClipsDescendants,
			}
		else
			return
		end

j()
	end

const function n(o)
const p = k[o]

return if p
			then if p.Visible then p.Size.Y.Offset else nil
			else if o.Visible then o.Size.Y.Offset else nil
	end

const function o(p)
		for q, r in k do
			if not p or q.Parent ~= i then
				m(q)
				continue
			end

const s = r.Visible
			const t = r.Animation
			const u = if t then t.Visible else q.Visible

if u == s then
				if not t then
					m(q)
				end
				continue
			end

l(r)
			const v = UDim2.new(r.Size.X.Scale, r.Size.X.Offset, 0, 0)
			q.ClipsDescendants = true

if not q.Visible then
				q.Size = v
				q.Visible = true
			end

const w = c:Create(q, d.LayoutTween, {
				Size = if s then r.Size else v,
			})

w.Completed:Once(function()
				const x = r.Animation

if x and x.Tween == w and r.Visible == s then
					r.Animation = nil
					w:Destroy()
					m(q)
				end
			end)

r.Animation = { Tween = w, Visible = s }
			w:Play()
		end
	end

i.ChildAdded:Connect(j)
	i.ChildRemoved:Connect(function(p)
		if p:IsA"GuiObject"then
			m(p)
		end

j()
	end)

i.Destroying:Once(function()
		e[i] = nil
		o(false)
	end)

return {
		GetTargetHeight = n,
		ApplyPending = o,
		FinishTransition = m,
	}
end

return {
	Bind = g,
	Track = h,
	SetVisible = f,
}
end a.aW=function()local ab=a.cache.aW if not ab then ab={c=aa()}a.cache.aW=ab end return ab.c end end do local function aa()a.b()

const b = a.h()
const c = b.GetSliderValue

const d = a.aW()
const e = a.aL()
const f = e.AddCorner

const g = 56
local h

const function i()
	if not h then
		const j = Instance.new"Frame"
h = j

j.BackgroundColor3 = e.ObjectColor
		j.BorderSizePixel = 0
		j.Size = UDim2.new(1, -15, 0, 20)
		f(j, 4)

const k = Instance.new"Frame"
k.BackgroundColor3 = e.ObjectLightColor
		k.BorderSizePixel = 0
		k.Size = UDim2.fromOffset(0, 20)
		f(k, 4)
		k.Parent = j

const l = Instance.new"TextLabel"
l.Name = "Title"
		l.BackgroundTransparency = 1
		l.Font = Enum.Font.GothamBold
		l.TextColor3 = Color3.fromRGB(200, 200, 200)
		l.TextSize = 13
		l.TextXAlignment = Enum.TextXAlignment.Left
		l.Position = UDim2.new(0, 0, 0.5, -10)
		l.Size = UDim2.fromOffset(0, 20)
		l.Parent = j

const m = l:Clone()
		m.Name = "Value"
		m.TextXAlignment = Enum.TextXAlignment.Right
		m.Text = "0"
		m.Position = UDim2.new(1, -50, 0.5, -10)
		m.Size = UDim2.fromOffset(45, 20)
		m.Parent = j

const n = Instance.new"Frame"
n.Name = "Drag"
		n.BackgroundTransparency = 1
		n.Size = UDim2.fromScale(1, 1)
		n.Parent = j

const o = Instance.new"UIDragDetector"
o.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		o.DragStyle = Enum.UIDragDetectorDragStyle.TranslateLine
		o.Parent = n

const p = Instance.new"TextBox"
p.BackgroundColor3 = e.ObjectLightColor
		p.BorderSizePixel = 0
		p.ClearTextOnFocus = false
		p.Font = l.Font
		p.TextColor3 = l.TextColor3
		p.TextSize = l.TextSize
		p.Size = UDim2.fromOffset(g - 4, 16)
		p.Position = UDim2.new(1, -g + 2, 0, 2)
		f(p, 4)
		p.Parent = j
	end

return (h

):Clone()
end

return function(
	j,
	k,
	l,
	m,
	n,
	o,
	p,
	q
)
	const r = i()
	const s = r.Frame
	const t = r.Value

const u = r.Drag
	const v = r.TextBox

const w = r.Title
	w.Text = `   {k}`

const x = if q then q.Indent else nil
	const y = if q then q.Scale else nil
	const z = if q then q.Step else nil

local A
local B = 0

const function C()
		if y then
			s.Size = UDim2.new(B, u.Size.X.Offset * B, 0, 20)
		else
			s.Size = UDim2.fromOffset(B * u.AbsoluteSize.X, 20)
		end
	end

const function D(E, F)

const G = c(E, m, n, z)
		if G == A then return end

A = G
		t.Text = tostring(G)
		v.Text = t.Text

const H = if G == n then 1 else math.clamp((G - m) / (n - m), 0, 1)
		B = H
		C()

if F and p then
			p(l, G)
		end
	end

const E = u.UIDragDetector
	local F, G

E.DragStart:Connect(function()
		F = u.AbsolutePosition.X
		G = u.AbsoluteSize.X
	end)

E.DragContinue:Connect(function(H)
		if F and G and G > 0 then
			const I = math.clamp((H.X - F) / G, 0, 1)
			D(m + I * (n - m), true)
		end
	end)

v.FocusLost:Connect(function()
		const H = tonumber(v.Text)
		if H and math.abs(H) < math.huge then
			D(H, true)
		end
		v.Text = t.Text
	end)

if not y then
		u:GetPropertyChangedSignal"AbsoluteSize":Connect(C)
	end
	D(o)

if not (q and q.NoTextBox) then
		const function H(I)
			const J = I == true
			u.Size = UDim2.new(1, if J then -g - 2 else 0, 1, 0)

t.Visible = not J
			v.Visible = J
			C()
		end

H(b.State.slider_text_boxes)
		r.Destroying:Once(b.Subscribe("slider_text_boxes", H))
	end

b.BindUpdate(r, l, function(H)
		if type(H) == "number" then
			D(H)
		end
	end)

local H= r
	if x then
		H = Instance.new"Frame"
H.BackgroundTransparency = 1
		H.Size = r.Size

const I = Instance.new"ImageLabel"
I.BackgroundTransparency = 1
		I.Image = e.IndentIcon
		I.Position = UDim2.fromOffset(5, 4)
		I.Size = UDim2.fromOffset(12, 12)
		I.Parent = H

r.Position = UDim2.fromOffset(22, 0)
		r.Size = UDim2.new(1, -22, 1, 0)
		r.Parent = H
	end

d.Bind(H, q and q.ShowIf)
	H.Parent = j
	return H
end
end a.aX=function()local ab=a.cache.aX if not ab then ab={c=aa()}a.cache.aX=ab end return ab.c end end do local function aa()a.b()

const b = a.f()

return function(c, d, e)
local f = 0

return function(g)
if (e == "Enable" and g == false) or (e == "Disable" and g == true) then
			f = 0
			return true
		end

const h = if type(d) == "function" then d() else d
		const i = os.clock()

if i < f then
			f = 0
			return true
		end

f = i + 4
		const j = b.Notify
j(c, h, { Type = "warning" })
		return false
	end
end
end a.aY=function()local ab=a.cache.aY if not ab then ab={c=aa()}a.cache.aY=ab end return ab.c end end do local function aa()a.b()

const b = a.f()
const c = a.d()
.Cache
const d = a.a()
.TweenService

const e = a.h()const f = e.State

const g = a.aY()
const h = a.aW()
const i = a.aL()
const j = i.AddCorner

const k = 3982592
local l
const function m()
	if not l then
		const n = Instance.new"Frame"
l = n

n.BackgroundTransparency = 1
		n.Size = UDim2.new(1, -20, 0, 20)

const o = Instance.new"TextButton"
o.AutoButtonColor = false
		o.BackgroundTransparency = 0.4
		o.BorderSizePixel = 0
		o.Font = Enum.Font.SourceSans
		o.TextColor3 = Color3.new(1, 1, 1)
		o.TextSize = 18
		o.Size = UDim2.fromOffset(20, 20)
		j(o, 4)
		o.Parent = n

const p = Instance.new"TextLabel"
p.BackgroundTransparency = 1
		p.Font = Enum.Font.GothamMedium
		p.TextColor3 = Color3.fromRGB(200, 200, 200)
		p.TextSize = 13
		p.TextXAlignment = Enum.TextXAlignment.Left
		p.Position = UDim2.fromOffset(25, 0)
		p.Size = UDim2.fromOffset(0, 20)
		p.Parent = o
	end

return (l

):Clone()
end

return function(
	n,
	o,
	p,
	q,
	r,
	s
)
	const t = m()
	local u = q == true

const v = if s then s.Confirm else nil
	const w = if s then s.ConfirmOn else nil
	const x = if v then g(o, v, w) else nil

const y = t.TextButton
	i.BindMainColor(y)

const z = y.TextLabel
	z.Text = o

const A = if s then s.Indent else nil
	const B = if s then s.Tooltip else nil
	const C = if s then s.Settings else nil

if A then
		const D = Instance.new"ImageLabel"
D.BackgroundTransparency = 1
		D.Image = i.IndentIcon
		D.Position = UDim2.fromOffset(5, 4)
		D.Size = UDim2.fromOffset(12, 12)
		D.Parent = t
		y.Position = UDim2.fromOffset(22, 0)
	end

if B then
		const D = Instance.new"ImageButton"
D.AutoButtonColor = false
		D.BackgroundTransparency = 1
		D.Image = "rbxassetid://10723415903"
		D.ImageTransparency = 0.5
		D.Position = UDim2.new(1, if C then -39 else -15, 0, 2.5)
		D.Size = UDim2.fromOffset(15, 15)
		D.Parent = t

D.Activated:Connect(function()
			const E = b.Notify
E(o, B)
		end)
	end

if C then
		const D = if A then 47 else 25
		const E = if B then 43 else 24
		z.Position = UDim2.fromOffset(D, 0)
		z.Size = UDim2.new(1, -D - E, 0, 20)
		z.Parent = t

const F = Instance.new"TextButton"
F.AutoButtonColor = false
		F.BackgroundColor3 = i.ObjectColor
		F.BackgroundTransparency = 0.35
		F.BorderSizePixel = 0
		F.Text = ""
		F.Position = UDim2.new(1, -13, 0, 0)
		F.Size = UDim2.fromOffset(20, 20)
		j(F, 4)
		F.Parent = t

const G = Instance.new"ImageLabel"
G.BackgroundTransparency = 1
		G.Image = i.SettingsIcon
		G.ImageColor3 = Color3.fromRGB(200, 200, 200)
		G.Position = UDim2.fromOffset(3, 3)
		G.Size = UDim2.fromOffset(14, 14)
		G.Parent = F

F.Activated:Connect(function()
			e.RunAction(C)
		end)

F.MouseEnter:Connect(function()
			d:Create(F, i.Tween16, {
				BackgroundColor3 = i.ObjectLightColor,
				BackgroundTransparency = 0,
			}):Play()
		end)

F.MouseLeave:Connect(function()
			d:Create(F, i.Tween16, {
				BackgroundColor3 = i.ObjectColor,
				BackgroundTransparency = 0.35,
			}):Play()
		end)
	end

const function D() y.Text = if u then utf8.char(10003) else "" end
	D()

const function E()
if not s then
			return true
		end

local F

if s.Cannon and not f.cannon then
			F = "You must enable the red cannon"
		elseif s.Bee then

elseif s.Group then
			local G

for H, I in c().Groups do
				if I == k then
					G = true
					break
				end
			end

if not G then
				F = "You must join the bss group"
			end
		end

if F then
			const G = b.Notify
G(o, F, { Type = "warning" })
			return false
		end

return true
	end

const function F(G, H)
		if u == G or G and H and not E() then
			return
		end

u = G
		D()

if H and r then
			r(p, u)
		end
	end

y.Activated:Connect(function()
		const G = not u
		if not x or x(G) then
			F(G, true)
		end
	end)

e.BindUpdate(t, p, function(G)
		if type(G) == "boolean" then
			F(G)
		end
	end)

h.Bind(t, s and s.ShowIf)
	t.Parent = n
	return t
end
end a.aZ=function()local ab=a.cache.aZ if not ab then ab={c=aa()}a.cache.aZ=ab end return ab.c end end do local function aa()a.b()

const b = a.h()
const c = a.aW()
const d = a.aL()

local e

return function(f, g, h, i)
	if not e then
		const j = Instance.new"TextLabel"
e = j

j.BackgroundTransparency = 1
		j.Font = Enum.Font.GothamMedium
		j.TextColor3 = Color3.new(1, 1, 1)
		j.TextSize = 13
		j.TextXAlignment = Enum.TextXAlignment.Left
		j.Size = UDim2.new(1, 0, 0, 17)
	end

const j = e:Clone()
	j.Text = g

if h then
		b.GetEvents(h).Update = function(k)
			if type(k) == "string" then
				j.Text = k
			end
		end
	end

local k = j
	if i and i.Indent then
		k = Instance.new"Frame"
k.BackgroundTransparency = 1
		k.Size = j.Size

const l = Instance.new"ImageLabel"
l.BackgroundTransparency = 1
		l.Image = d.IndentIcon
		l.Position = UDim2.fromOffset(5, 2.5)
		l.Size = UDim2.fromOffset(12, 12)
		l.Parent = k

j.Position = UDim2.fromOffset(22, 0)
		j.Size = UDim2.new(1, -22, 1, 0)
		j.Parent = k
	end

c.Bind(k, i and i.ShowIf)
	k.Parent = f
	return j
end
end a.a_=function()local ab=a.cache.a_ if not ab then ab={c=aa()}a.cache.a_=ab end return ab.c end end do local function aa()a.b()

const b = a.h()

const c = a.aV()
const d = a.aX()
const e = a.aZ()
const f = a.a_()

const g = a.aW()
const h = a.aL()
const i = h.AddListLayout

const j = 4

const function k(l, m, n)
	b.Set(l, m, n)
end

return function(l, m)
	local n

return function(o)
		if n then
			n:Destroy()
			n = nil
			return
		end

const p = c(o.Screen, o.Main, l.Title)
		n = p.Instance

const q = p.Box
		q.TextBox:Destroy()

for r, s in l.Children do
			const t = s.Children

if not t or #t == 0 then
				continue
			end

const u = Instance.new"Frame"
u.AutomaticSize = Enum.AutomaticSize.Y
			u.BackgroundTransparency = 1
			u.Size = UDim2.new(1, -20, 0, 0)
			i(u, j)
			u.Parent = q

if r == 1 then
				const v = f(u, m or "Higher priority is farmed first.")
				if m then
					v.AutomaticSize = Enum.AutomaticSize.Y
					v.TextWrapped = true
				end
			end

for v, w in t do
				const x = w.Kind

if x == "switch" or x == "slider" then
					const y = w.ID
					const z = b.Values[y]
					local A

if x == "switch" then

A = e(u, w.Title, y, z == true, k, w.Options)
					elseif x == "slider" then

const B = if type(z) == "number" then z else w.Default or w.Min
						A = d(u, w.Title, y, w.Min, w.Max, B, k, w.Options)
					end

A.Size = UDim2.new(1, 0, 0, 20)
				end
			end

local v
local w = false

const function x()
				if w then
					return
				end

w = true
				task.defer(function()
					w = false

if u.Parent then
						v(true)
					end
				end)
			end

v = g.Track(u, x).ApplyPending
		end

p.Instance.Destroying:Once(function()
			n = nil
		end)
	end
end
end a.a0=function()local ab=a.cache.a0 if not ab then ab={c=aa()}a.cache.a0=ab end return ab.c end end do local function aa()
return {
	{
		Version = "v1.3.0",
		Changes = {
			"Initial release - basically all features are missing",
		},
	},
}
end a.a1=function()local ab=a.cache.a1 if not ab then ab={c=aa()}a.cache.a1=ab end return ab.c end end do local function aa()a.b()

const b = a.aV()
const c = a.a1()

const function d(e, f, g)
	const h = Instance.new"TextLabel"
h.AutomaticSize = Enum.AutomaticSize.Y
	h.BackgroundTransparency = 1
	h.Font = if g then Enum.Font.GothamBold else Enum.Font.GothamMedium
	h.TextColor3 = Color3.new(1, 1, 1)
	h.TextSize = if g then 14 else 13
	h.TextXAlignment = Enum.TextXAlignment.Left
	h.TextWrapped = true
	h.Text = f
	h.Size = UDim2.new(1, 0, 0, if g then 22 else 17)
	h.Parent = e
end

local e

return function(f)
	if e then
		e:Destroy()
		e = nil
		return
	end

const g = b(f.Screen, f.Main, "Changelogs")
	e = g.Instance

const h = g.Box
	h.TextBox:Destroy()

for i, j in c do
		d(h, j.Version, true)

for k, l in j.Changes do
			d(h, `• {l}`, false)
		end
	end
end
end a.a2=function()local ab=a.cache.a2 if not ab then ab={c=aa()}a.cache.a2=ab end return ab.c end end do local function aa()a.b()

const b = a.h()
const c = a.aV()
const d = a.aZ()

const e = a.R()
local f

return function(g)
	if f then
		f:Destroy()
		f = nil
		return
	end

const h = b.State.duped_tokens_wl
	const i = c(g.Screen, g.Main, "Allowed Duped Tokens")
	f = i.Instance

const j = i.Box
	const k = j.TextBox

const l= {}
	const m= {}

for n, o in e do
		const p = o.Name
		const q = `duped_tokens_wl_{p}`
		const r = type(h) == "table" and h[p] == true

const s = d(j, p, q, r, function(s, t)
			const u = table.clone(b.State.duped_tokens_wl)
			u[p] = if t then true else nil
			b.Set("duped_tokens_wl", u)
		end)

m[p] = b.GetUpdateEvent(q)
		l[s] = string.lower(p)
	end

k:GetPropertyChangedSignal"Text":Connect(function()
		const n = string.lower(k.Text)

for o, p in l do
			o.Visible = string.find(p, n, 1, true) ~= nil
		end
	end)

const n = b.Subscribe("duped_tokens_wl", function(n)
		if type(n) == "table" then
			for o, p in m do
				p(n[o] == true)
			end
		end
	end)

i.Instance.Destroying:Once(function()
		f = nil
		n()
	end)
end
end a.a3=function()local ab=a.cache.a3 if not ab then ab={c=aa()}a.cache.a3=ab end return ab.c end end do local function aa()a.b()

const b = a.f()

const c = a.a()
const d = c.TweenService

const e = a.aW()
const f = a.aL()
const g = f.AddCorner
const h = f.AddPadding
const i = f.AddListLayout

local j
const function k()
	if not j then
		const l = Instance.new"Frame"
j = l

l.BackgroundColor3 = f.TabsBackColor
		l.BackgroundTransparency = 1
		l.BorderSizePixel = 0
		l.ClipsDescendants = true
		l.Size = UDim2.new(1, 0, 0, 23)
		g(l, 4)

const m = Instance.new"TextButton"
m.AutoButtonColor = false
		m.BackgroundColor3 = f.FolderColor
		m.BorderSizePixel = 0
		m.ClipsDescendants = true
		m.Size = UDim2.new(1, 0, 0, 23)
		g(m, 4)
		m.Parent = l

const n = Instance.new"TextLabel"
n.BackgroundTransparency = 1
		n.Font = Enum.Font.GothamBold
		n.TextColor3 = Color3.fromRGB(200, 200, 200)
		n.TextSize = 13
		n.TextXAlignment = Enum.TextXAlignment.Left
		n.Position = UDim2.fromOffset(9, 0)
		n.Size = UDim2.new(1, -38, 1, 0)
		n.Parent = m

const o = Instance.new"ImageLabel"
o.BackgroundTransparency = 1
		o.Image = f.Indicator
		o.Rotation = 180
		o.Position = UDim2.new(1, -25, 0, 1)
		o.Size = UDim2.fromOffset(20, 20)
		o.Parent = m

const p = Instance.new"Frame"
p.Name = "Box"
		p.BackgroundTransparency = 1
		p.ClipsDescendants = true
		p.Position = UDim2.fromOffset(0, 21)
		p.Size = UDim2.new(1, 0, 1, -21)
		p.Visible = false
		g(p, 4)
		i(p, 4)
		h(p, { Top = 12, Left = 12 })
		p.Parent = l
	end

return (j

):Clone()
end

return function(
	l,
	m,
	n,
	o,
	p
)
	const q = k()
	const r = q.Box
	const s = r.UIPadding
	const t = r.UIListLayout

const u = q.TextButton
	const v = u.UICorner
	const w = u.ImageLabel

const x = if p then p.Right else nil
	const y = if p then p.Enabled else nil
	const z = if p then p.Enabled_D else nil

u.TextLabel.Text = m
	q.Parent = if b.Desktop and x then o else n

local A = false
	const B= {}
	setmetatable(B, { __mode = "k" })

const function C(D, E)
		const F = d:Create(q, f.LayoutTween, {
			Size = UDim2.new(1, 0, 0, D),
			BackgroundTransparency = if E then 1 else 0,
		})

if E then
			F.Completed:Once(function(G)
				if G == Enum.PlaybackState.Completed and not A then
					r.Visible = false
					v.BottomLeftRadius = UDim.new(0, 4)
					v.BottomRightRadius = UDim.new(0, 4)
				end
			end)
		end

F:Play()
	end

local D

const E = e.Track(r, function()
		D()
	end)

const function F()
local G = 31+ s.PaddingTop.Offset + s.PaddingBottom.Offset
		local H = 0

for I, J in r:GetChildren() do
			if J:IsA"GuiObject"then
				const K = E.GetTargetHeight(J)
				if K ~= nil then
					G += B[J] or K
					H += 1
				end
			end
		end

if H > 1 then
			G += (H - 1) * t.Padding.Offset
		end

return G
	end

local G = false

D = function()

if G then return end
		G = true

task.defer(function()
			G = false

if A and q.Parent then
				const H = F()
				E.ApplyPending(true)
				C(H)
			else
				E.ApplyPending(false)
			end
		end)
	end

const function H(I, J)
		E.FinishTransition(I)
		B[I] = J
		D()
	end

const function I(J)
		q.Parent = if b.Desktop and x then o else n
	end

const function J(K)

if A == K then return end
		A = K

if K then
			r.Visible = true
			v.BottomLeftRadius = UDim.new(0, 0)
			v.BottomRightRadius = UDim.new(0, 0)
		end

C(if K then F() else 23, not K)

d:Create(w, f.Tween08, {
			Rotation = if K then 90 else 180,
		}):Play()
	end

u.Activated:Connect(function()
		J(not A)
	end)

if y or z and b.Desktop then
		J(true)
	end

local K = false
	local L = false
	local M

const function N(O)
		M = O
	end

const function O()
return K
	end

const function P(Q)
		L = Q
		q.Visible = not K and not L
	end

e.Bind(q, p and p.ShowIf, function(Q)
		const R = K == Q
		K = not Q
		q.Visible = not K and not L

if R and M then
			M()
		end
	end)

const Q= {
		Instance = q,
		Box = r,
		IsHidden = O,
		OnAvailabilityChanged = N,
		SetFiltered = P,
		SetLayout = I,
		SetOpen = J,
		SetChildHeight = H,
	}

if l then
		table.insert(l.Folders, Q)
	end
	return Q
end
end a.a4=function()local ab=a.cache.a4 if not ab then ab={c=aa()}a.cache.a4=ab end return ab.c end end do local function aa()

const ab= {
	{ Name = "Impale", Icon = "2319083910" },
	{ Name = "Festive Nymph Blessing", Icon = "6299503651" },
	{ Name = "Festive Blessing", Icon = "2652424740", Default = true },
	{ Name = "Beesmas Cheer", Icon = "2652364563", Default = true },
}

const b= {
	{ Name = "Ticket", Icon = "1674871631" },
	{ Name = "Cog", Icon = "11804999942" },
	{ Name = "Snowflake", Icon = "6087969886" },
	{ Name = "Gingerbread Bear", Icon = "6077173317" },

{ Name = "Silver Egg", Icon = "1471848094" },
	{ Name = "Gold Egg", Icon = "1471849394" },
	{ Name = "Diamond Egg", Icon = "1471850677" },
	{ Name = "Mythic Egg", Icon = "4520739302", Default = true },

{ Name = "Gifted Silver Egg", Icon = "1987253833" },
	{ Name = "Gifted Gold Egg", Icon = "1987255318" },
	{ Name = "Gifted Diamond Egg", Icon = "1987257040", Default = true },
	{ Name = "Gifted Mythic Egg", Icon = "6134473023", Default = true },

{ Name = "Star Jelly", Icon = "2319943273" },
	{ Name = "Star Treat", Icon = "2028603146", Default = true },

{ Name = "Hard Wax", Icon = "8277780065" },
	{ Name = "Caustic Wax", Icon = "8277781666" },
	{ Name = "Swirled Wax", Icon = "8277783113" },
	{ Name = "Turpentine", Icon = "8310376128", Default = true },

{ Name = "Marshmallow Bee", Icon = "3027672238", Default = true },
	{ Name = "Red Extract", Icon = "2495935291" },
	{ Name = "Blue Extract", Icon = "2495936060" },
	{ Name = "Glue", Icon = "2504978518" },
	{ Name = "Oil", Icon = "2545746569" },
	{ Name = "Enzymes", Icon = "2584584968" },
	{ Name = "Glitter", Icon = "2542899798" },
	{ Name = "Magic Bean", Icon = "2529092020" },
	{ Name = "Cloud Vial", Icon = "3030569073" },
	{ Name = "Smooth Dice", Icon = "8054996680" },
}

const c= {
	{ Name = "Sunflower Seed", Icon = "1952682401" },
	{ Name = "Strawberry", Icon = "1952740625" },
	{ Name = "Pineapple", Icon = "1952796032" },
	{ Name = "Blueberry", Icon = "2028453802" },
	{ Name = "Coconut", Icon = "3012679515" },
	{ Name = "Neonberry", Icon = "4483267595" },
	{ Name = "Bitterberry", Icon = "4483236276" },
	{ Name = "Moon Charm", Icon = "2306224708" },
}

return {
	Ability = ab,
	Loot = b,
	Treats = c,
}
end a.a5=function()local ab=a.cache.a5 if not ab then ab={c=aa()}a.cache.a5=ab end return ab.c end end do local function aa()a.b()

const b = a.h()

const c = a.aW()
const d = a.aL()
const e = a.aV()
const f = a.a4()
const g = a.aZ()

const h = a.R()
const i = a.a5()

const j = {
	{ Title = "Ability Tokens", Lists = { h, i.Ability }, Icons = false },
	{ Title = "Loot", Lists = { i.Loot }, Icons = true },
	{ Title = "Treats", Lists = { i.Treats }, Icons = true },
}

local k

return function(l)
	if k then
		k:Destroy()
		k = nil
		return
	end

const m = b.State.priority_tokens
	const n = e(l.Screen, l.Main, "Priority Tokens")
	k = n.Instance

const o = n.Box
	const p = o.TextBox

const q= {}
	const r= {}

for s, t in j do
		const u = f(nil, t.Title, o, nil, { Enabled = true })
		u.Instance.BackgroundColor3 = d.ModalTabsBackColor
		u.Instance.LayoutOrder = s

for v, w in t.Lists do
			for x, y in w do
				const z = y.Name
				const A = `priority_tokens_{z}`
				const B = type(m) == "table" and m[z] == true

const C = g(u.Box, z, A, B, function(C, D)
					const E = table.clone(b.State.priority_tokens)
					E[z] = if D then true else nil
					b.Set("priority_tokens", E)
				end)

if t.Icons then
					const D = Instance.new"ImageLabel"
D.BackgroundTransparency = 1
					D.Image = `rbxassetid://{y.Icon}`
					D.Position = UDim2.fromOffset(25, 0)
					D.Size = UDim2.fromOffset(20, 20)
					D.Parent = C

const E = C.TextButton.TextLabel
					E.Position = UDim2.fromOffset(50, 0)
				end

r[z] = b.GetUpdateEvent(A)
				q[C] = string.lower(z)
			end
		end
	end

p:GetPropertyChangedSignal"Text":Connect(function()
		const s = string.lower(p.Text)

for t, u in q do
			c.SetVisible(t, string.find(u, s, 1, true) ~= nil, false)
		end
	end)

const s = b.Subscribe("priority_tokens", function(s)
		if type(s) == "table" then
			for t, u in r do
				u(s[t] == true)
			end
		end
	end)

n.Instance.Destroying:Once(function()
		k = nil
		s()
	end)
end
end a.a6=function()local ab=a.cache.a6 if not ab then ab={c=aa()}a.cache.a6=ab end return ab.c end end do local function aa()a.b()

const b = a.f()
const c = a.h().Values

const d = a.d()
const e = d.GetBuffInfo

const f= {
	{ Name = "Gumdrops", DefaultInterval = 2, Seconds = 2 },
	{ Name = "Stinger", DefaultInterval = 30, Seconds = 10 },
	{ Name = "Enzymes", DefaultInterval = 10 },
	{ Name = "Glue", DefaultInterval = 10 },
	{ Name = "Oil", DefaultInterval = 10 },
	{ Name = "Snowflake", DefaultInterval = 3, Seconds = 3 },
	{ Name = "Blue Extract", DefaultInterval = 10 },
	{ Name = "Red Extract", DefaultInterval = 10 },
	{ Name = "Jelly Beans", DefaultInterval = 1 },
	{ Name = "Cloud Vial", DefaultInterval = 3 },
	{ Name = "Tropical Drink", DefaultInterval = 10 },
	{ Name = "Purple Potion", DefaultInterval = 15 },
	{ Name = "Super Smoothie", DefaultInterval = 20 },
}

const function g(h)
return (string.gsub(h, " ", ""))
end

const function h(i)
return "materials_" .. string.lower(g(i))
end

const i = {}
for j, k in f do
	const l = h(k.Name)

i[j] = {
		Name = k.Name,
		EggType = g(k.Name),
		Seconds = if k.Seconds then 1 else 60,
		DefaultInterval = k.DefaultInterval,

Enabled = l,
		Interval = l .. "_interval",
		UseAfterInterval = l .. "_after_interval",

StarSaw = l .. "_star_saw",
		Pop = l .. "_pop",
		Scorch = l .. "_scorch",
		Gummy = l .. "_gummy",
	}
end

const function j(k)
if k == "Cloud Vial" then
		return e"Cloud Boost"~= nil or e"Cloud Boost+"~= nil
	elseif k == "Snowflake" then
		return e"Cool Breeze"~= nil
	end

return e(k) ~= nil
end

const function k(
	l,
	m,
	n,
	o
)
const p = n or d.Cache()
	const q = p.PlayerActiveTimes

const r = c.materials and not (m and m.Skip)
	const s = p.Abilities and p.Abilities["Star Saw"] ~= nil

const t = workspace:GetServerTimeNow()
	local u, v, w

for x, y in i do
		if (p.Eggs[y.EggType] or 0) <= 0 then
			continue
		end

const z = y.Name
		const A = q[z]

const B = if A then t - A else math.huge
		local C = false

if z == "Gumdrops" and B > 2.5 then
			C = (m and m.Gumdrops) or e"Unlimited Gumdrops"~= nil
		elseif z == "Stinger" and m then
			C = (m.Stingers and B > 29) or (m.StarSaw and s and B > 10)
		elseif z == "Enzymes" and m then
			C = m.Enzymes and B > 600
		elseif z == "Oil" and m then
			C = m.Oil and B > 600
		end

if not C and r and c[y.Enabled] then
			const D = c[y.Interval]
			const E = if type(D) == "number" then D else y.DefaultInterval

const F = E * y.Seconds
			C = if c[y.UseAfterInterval] then B >= F else nil

const G = z == "Stinger" and s
				and c[y.StarSaw] == true

const H = c[y.Pop] == true
			const I = c[y.Scorch] == true
			const J = c[y.Gummy] == true

if
				not C
				and B >= (if G then 10 else F)
				and (G or H or I or J)
			then
				if u == nil then
					u = e"Pop Star Aura"~= nil
					v = e"Scorching Star Aura"~= nil
					w = e"Gummy Star Aura"~= nil
				end

if G then
					C = u or v or w
				elseif (H and u) or (I and v) or (J and w) then
					C = not j(z)
				end
			end
		end

if C then
			const D = b.Console
D.Log("Using material:", z)

d.Event.PlayerActivesCommand{ Name = z }
q[z] = t
		end
	end

return true
end

return {
	List = f,
	EggType = g,
	ConfigPrefix = h,
	Run = k,
}
end a.a7=function()local ab=a.cache.a7 if not ab then ab={c=aa()}a.cache.a7=ab end return ab.c end end do local function aa()a.b()

const function b(
	c,
	d,
	e
)
return {
		Kind = "tab",
		Title = c,
		Icon = d,
		Children = e,
	}
end

const function c(d, e)
return {
		Kind = "navbar",
		Title = d,
		Children = e,
	}
end

const function d(
	e,
	f,
	g
)
return {
		Kind = "folder",
		Title = e,
		Children = f,
		Options = g,
	}
end

const function e(f)
return {
		Kind = "space",
		Height = f,
	}
end

const function f(g, h, i)
return {
		Kind = "label",
		Text = g,
		ID = h,
		Options = i,
	}
end

const function g(h, i, j)
return {
		Kind = "button",
		Title = h,
		ID = i,
		Options = j,
	}
end

const function h(i, j, k, l)
return {
		Kind = "switch",
		Title = i,
		ID = j,
		Default = k,
		Options = l,
	}
end

const function i(
	j,
	k,
	l,
	m,
	n
)
return {
		Kind = "dropdown",
		Title = j,
		ID = k,
		Values = l,
		Default = m,
		Options = n,
	}
end

const function j(
	k,
	l,
	m,
	n,
	o,
	p
)
return {
		Kind = "slider",
		Title = k,
		ID = l,
		Min = m,
		Max = n,
		Default = o,
		Options = p,
	}
end

const function k(
	l,
	m,
	n,
	o
)
return {
		Kind = "textbox",
		Title = l,
		ID = m,
		Default = n,
		Options = o,
	}
end

const function l(
	m,
	n,
	o,
	p
)
return {
		Kind = "colorpicker",
		Title = m,
		ID = n,
		Default = o,
		Options = p,
	}
end

return {
	Tab = b,
	NavBar = c,
	Folder = d,
	Space = e,
	Label = f,
	Button = g,
	Switch = h,
	Dropdown = i,
	Slider = j,
	TextBox = k,
	ColorPicker = l,
}
end a.a8=function()local ab=a.cache.a8 if not ab then ab={c=aa()}a.cache.a8=ab end return ab.c end end do local function aa()a.b()

const b = a.a8()
const c = a.a7()

const d = {
	{ Suffix = "pop", Name = "Pop Star" },
	{ Suffix = "scorch", Name = "Scorching Star" },
	{ Suffix = "gummy", Name = "Gummy Star" },
}

const e= {}

for f, g in c.List do
	const h = g.Name
	const i = c.ConfigPrefix(h)
	const j = if g.Seconds then "secs" else "mins"

const k= {
		b.Switch(h, i, false),
		b.Slider(`Interval ({j})`, i .. "_interval", g.Seconds or 1, 60, g.DefaultInterval, {
			Scale = true,
		}),
		b.Switch("Use After Interval", i .. "_after_interval", false),
	}

if h == "Stinger" then

table.insert(k, b.Switch("Auto Star Saw", i .. "_star_saw", false, {
			Tooltip = "Uses stingers when you have Star Saw and another SSA passive active.",
		}))
	else
		for l, m in d do
			table.insert(k, b.Switch("Use When " .. m.Name, `{i}_{m.Suffix}`, false))
		end
	end

table.insert(e, b.Folder(h, k))
end

return b.Tab("Materials", "", e)
end a.a9=function()local ab=a.cache.a9 if not ab then ab={c=aa()}a.cache.a9=ab end return ab.c end end do local function aa()a.b()

const b = a.h()
const c = a.a7()
const d = a.a9().Children
const e = a.a()
.ReplicatedStorage.EggTypes

const f = a.aV()
const g = a.aX()
const h = a.aZ()

const i = a.aL()
const j = i.AddListLayout

const k = 4
local l
const function m(n, o, p)
	b.Set(n, o, p)
end

return function(n)
	if l then
		l:Destroy()
		l = nil
		return
	end

const o = f(n.Screen, n.Main, "Materials")
	l = o.Instance

const p = o.Box
	const q = p.TextBox

const r = {}

for s, t in d do
		const u = c.List[s]
		const v = t.Children

if not v or #v == 0 then
			continue
		end

const w = Instance.new"Frame"
w.BackgroundColor3 = i.ObjectColor
		w.BorderSizePixel = 0
		w.Size = UDim2.new(1, -20, 0, 2)
		w.Visible = s ~= 1
		w.Parent = p

const x = Instance.new"Frame"
x.BackgroundTransparency = 1
		x.Size = UDim2.new(1, -20, 0, #v * (20 + k) - k)
		j(x, k)
		x.Parent = p

table.insert(r, {
			Name = string.lower(t.Title),
			Divider = w,
			Frame = x,
		})

for y, z in v do
			const A = z.Kind

if A == "switch" or A == "slider" then
				const B = z.ID
				const C = b.Values[B]
				local D

if A == "switch" then
					const E = h(x, z.Title, B, C == true, m, z.Options)
					D = E

if y == 1 then
						const F = c.EggType(u.Name)
						const G = e:FindFirstChild(F .. "Icon")

if G and G:IsA"Decal"then
							const H = Instance.new"ImageLabel"
H.BackgroundTransparency = 1
							H.Image = G.Texture
							H.Position = UDim2.fromOffset(25, 0)
							H.Size = UDim2.fromOffset(20, 20)
							H.Parent = E

const I = E.TextButton.TextLabel
							I.Position = UDim2.fromOffset(50, 0)
						end
					end
				elseif A == "slider" then
					const E = if type(C) == "number" then C else z.Default or z.Min
					D = g(x, z.Title, B, z.Min, z.Max, E, m, z.Options)
				end

D.Size = UDim2.new(1, 0, 0, 20)
			end
		end
	end

q:GetPropertyChangedSignal"Text":Connect(function()
		const s = string.lower(q.Text)
		local t = true

for u, v in r do
			const w = string.find(v.Name, s, 1, true) ~= nil
			v.Frame.Visible = w
			v.Divider.Visible = w and not t

if w then
				t = false
			end
		end
	end)

o.Instance.Destroying:Once(function()
		l = nil
	end)
end
end a.ba=function()local ab=a.cache.ba if not ab then ab={c=aa()}a.cache.ba=ab end return ab.c end end do local function aa()a.b()

const b = a.h()
const c = a.a()
.ReplicatedStorage.EggTypes

const d = a.d()
const e = d.MemoryMatchGameTypes
const f = d.StickerTypes

const g = a.aW()
const h = a.aL()
const i = a.aV()
const j = a.a4()
const k = a.aZ()

const l = {
	Basic = "Memory Match",
	BadgeGuild = "Mega Memory Match",
	Night = "Night Memory Match",
	["35Zone"] = "Extreme Memory Match",
	Winter = "Winter Memory Match",
}

const m = {
	"Basic",
	"BadgeGuild",
	"Night",
	"35Zone",
	"Winter",
}

local n
return function(o)
	if n then
		n:Destroy()
		n = nil
		return
	end

const p = i(o.Screen, o.Main, "Memory Match Items Blacklist")
	n = p.Instance

const q = p.Box
	const r = q.TextBox

const s= {}
	const t= {}

for u, v in e do
		const w = l[u]
		if not w then
			continue
		end

const x = j(
			nil,
			w,
			q,
			nil,
			if u == "Basic"
				then {
					Enabled = true,
				}
				else nil
		)

const y = x.Box
		x.Instance.BackgroundColor3 = h.ModalTabsBackColor
		x.Instance.LayoutOrder = table.find(m, u) or 10

const z = `memorymatch_bl_{u}`
		const A = b.Values[z]
		const B= {}

for C, D in v.Pool do
			const E = D.Name
			const F = `memorymatch_bl_{u}_{E}`
			const G = type(A) == "table" and A[E] == true

const H = k(y, E, F, G, function(H, I)
				const J = b.Values[z]
local _=type(J) == "table"

const K = table.clone(J)
				K[E] = if I then true else nil
				b.Set(z, K)
			end)

const I = D.Prize.Category
			const J = if I == "Sticker" then f[D.Prize.Type ] else nil
			const K = if I == "Eggs" then c:FindFirstChild(D.Prize.Type .. "Icon") else nil

const L = if J
				then J.Image
				elseif K and K:IsA"Decal"then K.Texture
				else nil

if L then
				const M = Instance.new"ImageLabel"
M.BackgroundTransparency = 1
				M.Image = L
				M.Position = UDim2.fromOffset(25, 0)
				M.Size = UDim2.fromOffset(20, 20)
				M.Parent = H

const N = H.TextButton.TextLabel
				N.Position = UDim2.fromOffset(50, 0)
			end

s[H] = string.lower(D.Prize.Type) .. string.lower(u)
			B[E] = b.GetUpdateEvent(F)
		end

const C = b.Subscribe(z, function(C)
			if type(C) == "table" then
				for D, E in B do
					E(C[D] == true)
				end
			end
		end)

table.insert(t, C)
	end

r:GetPropertyChangedSignal"Text":Connect(function()
		const u = string.lower(r.Text)

for v, w in s do
			g.SetVisible(v, string.find(w, u, 1, true) ~= nil, false)
		end
	end)

p.Instance.Destroying:Once(function()
		n = nil
		for u, v in t do
			v()
		end
	end)
end
end a.bb=function()local ab=a.cache.bb if not ab then ab={c=aa()}a.cache.bb=ab end return ab.c end end do local function aa()a.b()

const b = a.h()

const c = a.a()
const d = c.TweenService

const e = a.aW()
const f = a.aL()
const g = f.AddCorner
const h = f.AddPadding
const i = f.AddListLayout

local j
local k

const l = `  {utf8.char(10003)}  `

const m = {
	["Dandelion Field"] = "rbxassetid://2908769047",
	["Sunflower Field"] = "rbxassetid://2908769405",
	["Mushroom Field"] = "rbxassetid://2908769124",
	["Clover Field"] = "rbxassetid://2908768973",
	["Blue Flower Field"] = "rbxassetid://2908768899",
	["Bamboo Field"] = "rbxassetid://2908768829",
	["Spider Field"] = "rbxassetid://2908769301",
	["Strawberry Field"] = "rbxassetid://2908769330",
	["Pineapple Patch"] = "rbxassetid://2908769153",
	["Stump Field"] = "rbxassetid://2908769372",
	["Cactus Field"] = "rbxassetid://2908768937",
	["Pumpkin Patch"] = "rbxassetid://2908769220",
	["Pine Tree Forest"] = "rbxassetid://2908769190",
	["Rose Field"] = "rbxassetid://2908818982",
	["Mountain Top Field"] = "rbxassetid://2908769086",
	["Coconut Field"] = "rbxassetid://2908769010",
	["Pepper Patch"] = "http://www.roblox.com/asset/?id=3835712489",
	None = "rbxassetid://10747384394",
}

const n = {
	["Paper Planter"] = "rbxassetid://8310368347",
	["Ticket Planter"] = "rbxassetid://8346910600",
	["Sticker Planter"] = "rbxassetid://15742519363",
	["Festive Planter"] = "rbxassetid://8310370747",
	["Plastic Planter"] = "rbxassetid://8284642158",
	["Candy Planter"] = "rbxassetid://8284643507",
	["Red Clay Planter"] = "rbxassetid://8284644329",
	["Blue Clay Planter"] = "rbxassetid://8284645953",
	["Tacky Planter"] = "rbxassetid://8284648621",
	["Pesticide Planter"] = "rbxassetid://8284650236",
	["Petal Planter"] = "rbxassetid://8284657454",
	["Heat-Treated Planter"] = "rbxassetid://8284652694",
	["Hydroponic Planter"] = "rbxassetid://8284655951",
	["The Planter Of Plenty"] = "rbxassetid://8310373847",
	None = "rbxassetid://10747384394",
}

const o = {
	Blue = "rbxassetid://11782096305",
	Red = "rbxassetid://11782094454",
	White = "rbxassetid://11782092199",
	Glitched = "rbxassetid://11782097887",
}

const function p()
	if not j then
		const q = Instance.new"Frame"
j = q

q.BackgroundTransparency = 1
		q.ClipsDescendants = false
		q.Size = UDim2.fromOffset(200, 20)

const r = Instance.new"TextButton"
r.AutoButtonColor = false
		r.BackgroundColor3 = f.ObjectColor
		r.BorderSizePixel = 0
		r.Font = Enum.Font.GothamBold
		r.TextColor3 = Color3.fromRGB(200, 200, 200)
		r.TextSize = 13
		r.TextXAlignment = Enum.TextXAlignment.Left
		r.Size = UDim2.new(1, 0, 0, 20)
		g(r, 4)
		r.Parent = q

const s = Instance.new"ImageLabel"
s.BackgroundTransparency = 1
		s.Image = f.Indicator
		s.Rotation = 180
		s.Position = UDim2.new(1, -20, 0, 3)
		s.Size = UDim2.fromOffset(15, 15)
		s.Parent = r

const t = Instance.new"Frame"
t.AnchorPoint = Vector2.new(1, 0.5)
		t.AutomaticSize = Enum.AutomaticSize.X
		t.BackgroundColor3 = f.ObjectLightColor
		t.BorderSizePixel = 0
		t.Position = UDim2.new(1, -25, 0.5, 0)
		t.Size = UDim2.fromOffset(0, 14)
		t.Visible = false
		g(t, 4)
		h(t, { Left = 5, Right = 5 })
		t.Parent = r

const u = Instance.new"TextLabel"
u.AutomaticSize = Enum.AutomaticSize.X
		u.BackgroundTransparency = 1
		u.Font = Enum.Font.GothamBold
		u.TextColor3 = Color3.fromRGB(200, 200, 200)
		u.TextSize = 11
		u.Text = "0/0"
		u.Size = UDim2.new(1, 0, 1, 0)
		u.Parent = t

const v = Instance.new"Frame"
v.BackgroundColor3 = f.ObjectColor
		v.BorderSizePixel = 0
		v.Position = UDim2.fromOffset(0, 24)
		v.Size = UDim2.new(1, 0, 1, -20)
		g(v, 4)
		v.Parent = q

const w = Instance.new"TextBox"
w.BackgroundColor3 = f.ObjectLightColor
		w.BorderSizePixel = 0
		w.Font = Enum.Font.GothamMedium
		w.PlaceholderColor3 = Color3.fromRGB(165, 165, 165)
		w.PlaceholderText = "Search..."
		w.TextColor3 = Color3.fromRGB(200, 200, 200)
		w.TextSize = 13
		w.TextXAlignment = Enum.TextXAlignment.Left
		w.Text = ""
		w.Position = UDim2.fromOffset(4, 4)
		w.Size = UDim2.new(1, -8, 0, 20)
		w.Visible = false
		g(w, 4)
		h(w, { Left = 7 })
		w.Parent = v

const x = Instance.new"ScrollingFrame"
x.BackgroundTransparency = 1
		x.BorderSizePixel = 0
		x.CanvasSize = UDim2.new()
		x.ScrollBarThickness = 6
		x.ScrollingDirection = Enum.ScrollingDirection.Y
		x.ScrollingEnabled = false
		x.Size = UDim2.fromScale(1, 1)
		x.Visible = false
		g(x, 4)
		i(x, 0)
		x.Parent = v
	end

return (j

):Clone()
end

const function q()
	if k then
		return k:Clone()
	end

const r = Instance.new"TextButton"
r.AutoButtonColor = false
	r.BackgroundTransparency = 1
	r.BorderSizePixel = 0
	r.Font = Enum.Font.GothamBold
	r.TextColor3 = Color3.fromRGB(200, 200, 200)
	r.TextSize = 14
	r.TextXAlignment = Enum.TextXAlignment.Left
	r.Size = UDim2.new(1, 0, 0, 20)
	g(r, 4)

k = r
	return r:Clone()
end

const function r(s, t)
const u= {}
	const v = {}

if type(s) == "table" then
		const w = #s > 0

for x, y in s do
			const z = if w then y else x
			if type(z) == "string" and not u[z] then
				u[z] = true
				table.insert(v, z)
			end
		end

if not w then
			table.sort(v)
		end
	end

if t and not u[t] then
		table.insert(v, 1, t)
	end

return v
end

return function(
	s,
	t,
	u,
	v,
	w,
	x,
	y,
	z
)
	const A= y or {}
	local B = r(v, A.Start)

if #B == (A.Start and 1 or 0) and A.Values then
		B = r(A.Values(), A.Start)
	end

const C = A.Indent == true
	const D = A.Multiple == true or A.Blacklist == true
	const E = A.Blacklist == true
	const F = A.Clear == true

const G = p()
	e.Bind(G, A.ShowIf)

const H = G.TextButton
	const I = H.ImageLabel
	const J = H.Frame
	const K = J.TextLabel

const L = G.Frame
	const M = L.ScrollingFrame

const N = L.TextBox

if A.Full then
		G.Size = UDim2.new(1, -20, 0, 20)
	elseif A.Width then
		G.Size = UDim2.fromOffset(A.Width, 20)
	end

if C then
		const O = Instance.new"ImageLabel"
O.BackgroundTransparency = 1
		O.Image = f.IndentIcon
		O.Position = UDim2.fromOffset(5, 4)
		O.Size = UDim2.fromOffset(12, 12)
		O.Parent = G

L.Position = UDim2.fromOffset(22, 24)
		H.Position = UDim2.fromOffset(22, 0)
	end

local O = false
	local P = ""
	local Q = if F then nil else w

const R= {}
	const S= {}

const function T(U)
if D then
			const V = type(Q) == "table" and Q[U] == true
			return if E then not V else V
		end

return Q == U
	end

const function U()
		if D then
			local V = 0
			for W, X in B do
				if T(X) then
					V += 1
				end
			end

J.Visible = true
			K.Text = `{V}/{#B}`
			H.Text = `   {t}`
		else
			const V = if type(Q) == "string" then Q else nil
			H.Text = if V then `   {t}: {V}` else `   {t}`
		end

for V, W in R do
			const X = W.Name
			const Y = T(X)
			const Z = W:FindFirstChildOfClass"ImageLabel"

const _ = if Y then l else "      "
			const ac = if Z and Y then "     " else ""
			W.Text = _ .. ac .. X

if Z then
				Z.Position = UDim2.new(0, if Y then 20 else 5, 0.5, -7.5)
			end
		end
	end

local ac = 0
	const function V()
		ac = 0

for W, X in R do
			const Y = P == "" or string.find(S[W], P, 1, true) ~= nil
			X.Visible = Y

if Y then
				ac += 1
			end
		end
	end

const function W(X, Y)
		const Z = math.max(0, X - Y)
		M.CanvasSize = UDim2.fromOffset(0, X)
		M.ScrollingEnabled = Z > 0
		M.CanvasPosition = Vector2.new(0, math.clamp(M.CanvasPosition.Y, 0, Z))
	end

const function X(Y)

if O == Y then return end
		O = Y

if not Y then
			P = ""
			N.Text = ""

if N:IsFocused() then
				N:ReleaseFocus()
			end
		end

d:Create(I, f.Tween08, {
			Rotation = if Y then 90 else 180,
		}):Play()

const Z = #B > 8
		const _ = if Y then ac * 20 else 0
		const ad = math.min(_, 160)
		M.Size = UDim2.new(1, 0, 0, ad)
		W(_, ad)

M.Position = UDim2.fromOffset(0, if Z then 28 else 0)
		N.Visible = Y and Z
		M.Visible = Y

const ae = (if Z then 28 else 0) + ad
		L.Size = UDim2.new(1, 0, 0, if Y then ae else 0)

const af = if Y then 24 + ae else 20
		if z then z(af) end

const ag = d:Create(G, f.LayoutTween, {
			Size = UDim2.new(G.Size.X.Scale, G.Size.X.Offset, 0, af),
		})
		ag:Play()
	end

const function ad(ae, af)
		if Q ~= ae then
			Q = ae
			U()
		end

if af and x then
			x(u, ae)
		end
	end

const function ae(af)
		const ag = T(af)

if D then
			const Y = if type(Q) == "table" then table.clone(Q) else {}
			Y[af] = if E == ag then true else nil
			ad(Y, true)
		else
			X(false)

if F then
				if x then
					x(u, af)
				end
			elseif not ag then
				ad(af, true)
			end
		end
	end

if A.Values or #B > 8 then
		N:GetPropertyChangedSignal"Text":Connect(function()
			if O then
				P = string.lower(N.Text)
				V()
				W(ac * 20, M.Size.Y.Offset)
			end
		end)

N.FocusLost:Connect(function(af)
			if af and O and not D then
				for ag, Y in R do
					if Y.Visible then
						ae(B[ag])
						break
					end
				end
			end
		end)
	end

U()
	local af = true

H.Activated:Connect(function()
		if O then
			X(false)
			return
		end

if A.Values then
			const ag = A.Values()
			const Y = r(ag, A.Start)

local Z = #Y ~= #B
			if not Z then
				for _, ah in Y do
					if B[_] ~= ah then
						Z = true
						break
					end
				end
			end

if Z then
				B = Y
				af = true
			end
		end

if af then
			const ag = #B > 8
			const ah= {}

for Y, Z in R do
				ah[Z.Name] = Z
			end

table.clear(R)
			table.clear(S)

for Y, Z in B do
				if ag then
					S[Y] = string.lower(Z)
				end

const _ = ah[Z]
				if _ then
					_.LayoutOrder = Y
					R[Y] = _
					ah[Z] = nil
				else
					const ai = q()
					R[Y] = ai

ai.Name = Z
					f.BindMainColor(ai)
					ai.LayoutOrder = Y
					ai.Parent = M

if A.Field or A.Planter or A.Drives then

const aj = if A.Field then m[Z]
							elseif A.Planter then n[Z]
							else o[Z]

if aj then
							const ak = Instance.new"ImageLabel"
ak.BackgroundTransparency = 1
							ak.Image = aj
							ak.Position = UDim2.new(0, if T(Z) then 20 else 5, 0.5, -7.5)
							ak.Size = UDim2.fromOffset(15, 15)
							ak.ZIndex = 2
							ak.Parent = ai
						end
					end

ai.MouseEnter:Connect(function() ai.BackgroundTransparency = 0 end)
					ai.MouseLeave:Connect(function() ai.BackgroundTransparency = 1 end)

ai.Activated:Connect(function()
						ae(Z)
					end)
				end
			end

for ai, aj in ah do aj:Destroy() end
			af = false
			U()
		end

if #B > 0 then
			V()
			X(true)
		end
	end)

const ag = b.GetEvents(u)

ag.Update = function(ah)
		if not F then
			ad(ah)
		end
	end
	ag.DropdownClose = function()
		X(false)
	end

G.Parent = s
	return G
end
end a.bc=function()local ab=a.cache.bc if not ab then ab={c=aa()}a.cache.bc=ab end return ab.c end end do local function aa()a.b()

const ac = a.h()
const ad = a.d()
.StickerTypes

const ae = a.aL()
const af = a.aV()
const ag = a.bc()

const ah = a.a()
const ai = ah.TextService
const aj = ah.TweenService
const ak = ah.GuiService

const b = 4
const c = UDim2.fromScale(1, 1)
const d = UDim2.fromScale(1.3, 1.3)
local e = 0
const f= {}

return function(g, h)
	const i = f[h]
	if i then
		i:Destroy()
		f[h] = nil
		return
	end

const j = h == "stacker"
	const k = if j then "stacker_stickers" else "discard_stickers"

const l = g.Screen
	const m = af(l, g.Main, if j then "Stacker Stickers" else "Discard Stickers")
	f[h] = m.Instance

const n = m.Box
	const o = n.TextBox

const p= {}
	for q, r in ad do
		if
			r.CosmeticType == "Sticker"
			and not (r.Test or r.System or r.HiddenFromIndex)
			and not string.find(q, "Star Sign", 1, true)
			and (not j or r.StackBuffDesc)
		then
			table.insert(p, q)
		end
	end

table.sort(p, function(q, r)
		const s = ad[q].SortID or math.huge
		const t = ad[r].SortID or math.huge
		return if s == t then q < r else s < t
	end)

const q = Instance.new"Frame"
q.AutomaticSize = Enum.AutomaticSize.XY
	q.BackgroundTransparency = 1
	q.LayoutOrder = 2
	q.Parent = n

const r = Instance.new"UIGridLayout"
r.CellSize = UDim2.fromOffset(52, 52)
	r.CellPadding = UDim2.fromOffset(4, 4)
	r.FillDirectionMaxCells = 20
	r.HorizontalAlignment = Enum.HorizontalAlignment.Center
	r.SortOrder = Enum.SortOrder.LayoutOrder
	r.Parent = q

const s = Instance.new"TextLabel"
s.BackgroundColor3 = Color3.fromRGB(1, 1, 1)
	s.BackgroundTransparency = 0.3
	s.BorderSizePixel = 0
	s.Font = Enum.Font.Highway
	s.TextColor3 = Color3.new(1, 1, 1)
	s.TextSize = 20
	s.TextWrapped = true
	s.Visible = false
	s.ZIndex = 10
	ae.AddCorner(s, 4)
	ae.AddPadding(s, { Left = 5, Right = 5, Top = 3, Bottom = 3 })
	s.Parent = l

const function t(u)
		aj:Create(u.Icon, ae.Tween10, { Size = c }):Play()
		s.Visible = false
	end

const function u(v)
		aj:Create(v.Icon, ae.Tween16, {
			Size = d,
		}):Play()

const w = if v.Buff then `{v.Name}\n{v.Buff}` else v.Name
		const x = ai:GetTextSize(w, s.TextSize, s.Font, Vector2.new(500, 200))
		s.Size = UDim2.fromOffset(x.X + 10, x.Y + 6)

const y = v.Button
		const z = ak:GetGuiInset()
		const A = y.AbsolutePosition + z

s.Position = UDim2.fromOffset(
			A.X + y.AbsoluteSize.X / 2 - s.Size.X.Offset / 2,
			A.Y - s.Size.Y.Offset - b
		)

s.Text = w
		s.Visible = true
	end

const v= {}
	local w = "All"

const function x()
		const y = ac.Values[k]
local _=type(y) == "table"

const z = string.lower(o.Text)

for A, B in v do
			const C = y[B.Name] == true
			const D = string.find(B.SearchName, z, 1, true) ~= nil

const E = D
				and (w == "All" or w == "Enabled" and C or w == "Disabled" and not C)

B.Check.Visible = C
			B.Button.Visible = E
		end
	end

e += 1
	const y = `sticker_modal_filter_{e}`

ag(n, "Filter", y, { "All", "Enabled", "Disabled" }, w, function(z, A)
		if type(A) == "string" then
			w = A
			n.CanvasPosition = Vector2.zero
			x()
		end
	end, { Width = 150 })

for z, A in ad do
		if
			A.CosmeticType ~= "Sticker"
			or A.Test
			or A.System
			or A.HiddenFromIndex
			or string.find(z, "Star Sign", 1, true)
		then
			continue
		end

const B = Instance.new"ImageButton"
B.BackgroundTransparency = 1
		B.LayoutOrder = A.SortID

const C = Instance.new"ImageLabel"
C.AnchorPoint = Vector2.new(0.5, 0.5)
		C.BackgroundTransparency = 1
		C.Image = A.Image
		C.Position = UDim2.fromScale(0.5, 0.5)
		C.Size = c
		C.Parent = B

const D = Instance.new"TextLabel"
D.AnchorPoint = Vector2.new(1, 1)
		D.BackgroundTransparency = 1
		D.TextScaled = true
		D.Text = "✅"
		D.Position = UDim2.fromScale(1, 1)
		D.Size = UDim2.fromScale(0.3, 0.3)
		D.Parent = B
		D.ZIndex = 2

const E= {
			Button = B,
			Icon = C,
			Check = D,

Name = z,
			SearchName = string.lower(z),
			Buff = A.StackBuffDesc,
		}

v[z] = E
		B.Parent = q

B.MouseEnter:Connect(function()
			u(E)
		end)

B.MouseLeave:Connect(function()
			t(E)
		end)

B.Activated:Connect(function()
			const F = ac.Values[k]
local _=type(F) == "table"

const G = table.clone(F)
			G[z] = not G[z] or nil
			ac.Set(k, G)
		end)
	end

o:GetPropertyChangedSignal"Text":Connect(function()
		n.CanvasPosition = Vector2.zero
		x()
	end)

const z = ac.Subscribe(k, x)
	x()

m.Instance.Destroying:Once(function()
		f[h] = nil
		z()
		s:Destroy()
	end)
end
end a.bd=function()local ab=a.cache.bd if not ab then ab={c=aa()}a.cache.bd=ab end return ab.c end end do local function aa()
return {
	"Red",
	"Blue",
	"White",
	"Green",
	"Black",
	"Yellow",
	"Scarlet",
	"Cyan",
	"Grey",
	"Violet",
	"Pink",
	"Merigold",
	"Periwinkle",
}
end a.be=function()local ab=a.cache.be if not ab then ab={c=aa()}a.cache.be=ab end return ab.c end end do local function aa()a.b()

const ac = a.a8()

const ad = a.be()
const ae = #ad

const af= {}
const ag = "blooms_"

for ah, ai in ad do
	const aj = string.lower(ai)

const ak= {
		ac.Switch(ai, ag .. aj, true),

ac.Slider("Priority", ag .. aj .. "_prio", 1, ae, 1, {
			Scale = true,
			Indent = true,
			ShowIf = { Id = ag .. aj },
		}),
	}

table.insert(af, ac.Folder(ai, ak))
end

return ac.Tab("Bloom Priorities", "", af)
end a.bf=function()local ab=a.cache.bf if not ab then ab={c=aa()}a.cache.bf=ab end return ab.c end end do local function aa()
const ab= {
	{ Name = "Inspire", Icon = "rbxassetid://2000457501" },
	{ Name = "Glob", Icon = "rbxassetid://177997841" },

{ Name = "Red Boost", Icon = "rbxassetid://1442859163" },
	{ Name = "Blue Boost", Icon = "rbxassetid://1442863423" },
	{ Name = "White Boost", Icon = "http://www.roblox.com/asset/?id=3877732821" },

{ Name = "Buzz Bomb", Icon = "rbxassetid://1442725244" },
	{ Name = "Buzz Bomb+", Icon = "rbxassetid://1442725244" },
	{ Name = "Red Bomb", Icon = "" },
	{ Name = "Red Bomb+", Icon = "" },
	{ Name = "Blue Bomb", Icon = "" },
	{ Name = "Blue Bomb+", Icon = "" },

{ Name = "Focus", Icon = "rbxassetid://1629649299" },
	{ Name = "Rage", Icon = "rbxassetid://1442700745" },
	{ Name = "Honey Gift", Icon = "rbxassetid://1472135114" },

{ Name = "SnowFlake", Icon = "rbxassetid://6087969886" },
	{ Name = "Treats", Icon = "rbxassetid://2028574353" },
}

return ab
end a.bg=function()local ab=a.cache.bg if not ab then ab={c=aa()}a.cache.bg=ab end return ab.c end end do local function aa()a.b()

const ac = a.a8()

const ad = a.bg()
const ae = #ad

const af= {}
const ag = "lobs_"

for ah, ai in ad do
	const aj = ai.Name
	const ak = aj:gsub(" ", "_"):lower()

const b= {
		ac.Switch(aj, ag .. ak, true),

ac.Slider("Priority", ag .. ak .. "_prio", 1, ae, 1, {
			Scale = true,
			Indent = true,
			ShowIf = { Id = ag .. ak },
		}),
	}

table.insert(af, ac.Folder(aj, b))
end

return ac.Tab("Lob Priorities", "", af)
end a.bh=function()local ab=a.cache.bh if not ab then ab={c=aa()}a.cache.bh=ab end return ab.c end end do local function aa()a.b()

const ac = a.a8()

const ad = a.be()
const ae = #ad

const af= {}
const ag = "petals_"

for ah, ai in ad do
	const aj = string.lower(ai)

const ak= {
		ac.Switch(ai, ag .. aj, true),

ac.Slider("Priority", ag .. aj .. "_prio", 1, ae, 1, {
			Scale = true,
			Indent = true,
			ShowIf = { Id = ag .. aj },
		}),
	}

table.insert(af, ac.Folder(ai, ak))
end

return ac.Tab("Petal Priorities", "", af)
end a.bi=function()local ab=a.cache.bi if not ab then ab={c=aa()}a.cache.bi=ab end return ab.c end end do local function aa()

const ab= {
	{ title = "Bear morph", value = "morph" },
	{ title = "Baby love", value = "love" },
	{ title = "Scorching star aura", value = "scorching" },
	{ title = "Inspire", value = "inspire" },
	{ title = "Focus", value = "focus" },
	{ title = "Red boost", value = "red" },
	{ title = "Blue boost", value = "blue" },
	{ title = "Duped tokens in field", value = "duped" },
	{ title = "Marks in field", value = "marks" },
}

return ab
end a.bj=function()local ab=a.cache.bj if not ab then ab={c=aa()}a.cache.bj=ab end return ab.c end end do local function aa()a.b()

const ac = a.a8()
const ad = a.bj()

const ae= {}
const af = "smiley_"

for ag, ah in ad do
	const ai = ah.title
	const aj = ah.value

const ak= {
		ac.Switch(ai, af .. aj, false),
	}

if aj ~= "love" and aj ~= "morph" then
		const b = if aj == "scorching" then 1 else 0
		const c = if aj == "scorching" then 250 else 10
		const d = if aj == "scorching" then 100 else 2

table.insert(ak, ac.Slider("Minimum", af .. aj .. "_min", b, c, d, {
			Scale = true,
			Indent = true,
			ShowIf = { Id = af .. aj }
		}))
	end

table.insert(ae, ac.Folder(ai, ak))
end

return ac.Tab("Smiley Conditions", "", ae)
end a.bk=function()local ab=a.cache.bk if not ab then ab={c=aa()}a.cache.bk=ab end return ab.c end end do local function aa()
const ab = a.a8()
const ac = a.R()

const ad= {}
const ae= {}

for af, ag in ac do
	table.insert(ad, ag.Name)

if ag.Default then
		ae[ag.Name] = true
	end
end

return ab.Tab("Duped Tokens", "", {
	ab.Folder("Duped Tokens", {
		ab.Dropdown("Allowed Duped Tokens", "duped_tokens_wl", ad, ae, {
			Multiple = true,
		}),
	}),
})
end a.bl=function()local ab=a.cache.bl if not ab then ab={c=aa()}a.cache.bl=ab end return ab.c end end do local function aa()a.b()

const ac = a.a8()
const ad = a.d()
.MemoryMatchGameTypes

const ae= {}

for af, ag in ad do
	const ah = ac.Folder(af, {
		ac.Dropdown("Blacklisted Items", `memorymatch_bl_{af}`, {}, nil, {
			Multiple = true,
			Width = 250,
		}),
	})

table.insert(ae, ah)
end

return ac.Tab("Memory Match Items Blacklist", "", ae)
end a.bm=function()local ab=a.cache.bm if not ab then ab={c=aa()}a.cache.bm=ab end return ab.c end end do local function aa()const ab = a.a8()
const ac = a.R()
const ad = a.a5()

const ae= {}
const af= {}

for ag, ah in { ac, ad.Ability, ad.Loot, ad.Treats } do
	for ai, aj in ah do
		table.insert(ae, aj.Name)

if aj.Default then
			af[aj.Name] = true
		end
	end
end

return ab.Tab("Priority Tokens", "", {
	ab.Folder("Priority Tokens", {
		ab.Dropdown("Priority Tokens", "priority_tokens", ae, af, {
			Multiple = true,
		}),
	}),
})
end a.bn=function()local ab=a.cache.bn if not ab then ab={c=aa()}a.cache.bn=ab end return ab.c end end do local function aa()
const ab = a.a8()

return ab.Tab("Stickers", "", {
	ab.Folder("Stickers", {
		ab.Dropdown("Stacker Stickers", "stacker_stickers", {}, nil, { Multiple = true }),
		ab.Dropdown("Discard Stickers", "discard_stickers", {}, nil, { Multiple = true }),
	}),
})end a.bo=function()local ab=a.cache.bo if not ab then ab={c=aa()}a.cache.bo=ab end return ab.c end end do local function aa()
const ab = a.a0()

return {

Changelogs = a.a2(),

DupedTokens = a.a3(),
	PriorityTokens = a.a6(),

Materials = a.ba(),
	MemoryMatch = a.bb(),
	Stickers = a.bd(),

Blooms = ab(a.bf()),
	Lobs = ab(a.bh()),
	Petals = ab(a.bi()),
	Smiley = ab(
a.bk(),
		"Will always collect if smiley expires in less than 6 seconds"
	),

Schemas = {
a.bf(),
a.bl(),
a.bh(),
a.a9(),
a.bm(),
a.bi(),
a.bn(),
a.bk(),
a.bo(),
	},
}
end a.bp=function()local ab=a.cache.bp if not ab then ab={c=aa()}a.cache.bp=ab end return ab.c end end do local function aa()a.b()

const ac = a.bp()

const ad = a.h()
const ae = ad.State
const af = ad.OnChange

return function(ag)
	const function ah(ai)
		ag.SetTitle(if type(ai) == "string" then ai else nil)
	end

af("window_title", ah)
	ah(ae.window_title)

const function ai(aj)
		ag.SetMobileToggle(aj == true)
	end

af("mobile_toggle", ai)
	ai(ae.mobile_toggle)

if ae.mobile_toggle and ae.start_minimized then
		ag.Main.Visible = false
	end

af("duped_tokens_open", function()
		ac.DupedTokens(ag)
	end)

af("priority_tokens_open", function()
		ac.PriorityTokens(ag)
	end)

af("smiley_open", function()
		ac.Smiley(ag)
	end)

af("blooms_open", function()
		ac.Blooms(ag)
	end)

af("petals_open", function()
		ac.Petals(ag)
	end)

af("lobs_open", function()
		ac.Lobs(ag)
	end)

af("memorymatch_bl_open", function()
		ac.MemoryMatch(ag)
	end)

af("materials_open", function()
		ac.Materials(ag)
	end)

af("sticker_stacker_open", function()
		ac.Stickers(ag, "stacker")
	end)

af("sticker_discard_open", function()
		ac.Stickers(ag, "discard")
	end)

af("changelogs_open", function()
		ac.Changelogs(ag)
	end)
end
end a.bq=function()local ab=a.cache.bq if not ab then ab={c=aa()}a.cache.bq=ab end return ab.c end end do local function aa()a.C()
a.V()
a.W()
a.X()
a._()
a.aa()
a.aK()
a.aO()
a.aR()

return a.bq()
end a.br=function()local ab=a.cache.br if not ab then ab={c=aa()}a.cache.br=ab end return ab.c end end do local function aa()const ab = a.a8()

return ab.Tab("Home", "rbxassetid://10723415903", {
	ab.Folder("Home", {
		ab.Label("Uptime: 00:00:00", "uptime"),
		ab.Label("Server Uptime: 00:00:00", "server_uptime"),
		ab.Label("Session Honey: 0?", "session_honey"),
		ab.Label("Honey Per Hour: 0?", "honey_per_hour"),
		ab.Label("Honey Last Hour: 0?", "honey_last_hour"),
		ab.Button("Reset stats", "reset_stats"),
	}, { Enabled = true }),

ab.Folder("Anomalies", {
		ab.Label("Server Anomalies: checking...", "anomaly_status_summary"),
		ab.Label("Worker: Idle", "anomaly_status_worker"),
		ab.Label("Bamboo: Idle", "anomaly_status_bamboo"),
		ab.Label("Bamboo Rune: checking...", "anomaly_status_bamboo_rune"),
		ab.Label("Sunflower: Idle", "anomaly_status_sunflower"),
		ab.Label("Sunflower Rune: checking...", "anomaly_status_sunflower_rune"),
		ab.Label("Rose: Idle", "anomaly_status_rose"),
		ab.Label("Rose Rune: checking...", "anomaly_status_rose_rune"),
	}, { Enabled = true }),

ab.Folder("Credits", {
		ab.Label"Script by chris12089",
		ab.Label"Dashboard by rosegoldisntgay",
		ab.Label"Thanks to everyone who donated!",
		ab.Button("Copy Discord", "discord_copy"),
	}, { Right = true, Enabled = true }),
})
end a.bs=function()local ab=a.cache.bs if not ab then ab={c=aa()}a.cache.bs=ab end return ab.c end end do local function aa()const ab = a.a8()
const ac = a.j()
const ad = a.d()
.IsBeesmas

const ae = a.a()
const af = ae.Players
const ag = ae.LocalPlayer

const function ah()	const ai = {}
	for aj, ak in af:GetPlayers() do
		if ak ~= ag then
			table.insert(ai, ak.Name)
		end
	end
	return ai
end

return ab.Tab("Farming", "rbxassetid://10723407389", {
	ab.NavBar("Features", {
		ab.Folder("Farming", {
			ab.Dropdown("Field", "field", nil, "Dandelion Field", {
				Field = true,
				Values = ac.List,
			}),
			ab.Switch("Autofarm", "autofarm", false),
			ab.Switch("Auto Farm Anomalies", "anomalies_enabled", false, {
				Tooltip = "Plays active Bamboo Shoots, Sunflower Beams and Rose Bud Brambles. Requires Autofarm.",
			}),
			ab.Switch("Activate Ready Runes", "anomalies_activate", true, {
				Indent = true,
				ShowIf = { Id = "anomalies_enabled" },
				Tooltip = "Only presses a ready rune when a matching Hive Combo is already active. Does not change your hive or use Rune Shards.",
			}),
			ab.Switch("Prioritise Tenacious Brambles", "anomalies_tenacious", true, {
				Indent = true,
				ShowIf = { Id = "anomalies_enabled" },
			}),
		}, { Enabled = true }),

ab.Folder("Face Settings", {
			ab.Switch("Face Balloons During Tidal Surge", "face_balloons", false),
			ab.Switch("Face Golden Balloons During Tidal Surge", "face_gballoons", false),

ab.Switch("Face Bubbles", "face_bubbles", false),
			ab.Switch("Face Golden Bubbles", "face_gbubbles", false),

ab.Switch("Face Blooms", "face_blooms", false),
			ab.Switch("Face Center", "face_center", false),

ab.Switch("Face Direction", "face_direction", false),
			ab.Dropdown("Direction To Face", "face_direction_dir", { "North", "West", "South", "East" }, "North", {
				ShowIf = { Id = "face_direction" },
			}),

ab.Switch("Face Fires", "face_fires", false),
			ab.Switch("Refresh Flames", "face_refresh", false, { Indent = true }),
			ab.Dropdown("Face Method", "face_method", { "Shift Lock", "BodyGyro" }, "Shift Lock"),
		}, { Right = true, Enabled_D = true }),

ab.Folder("Guiding Star Settings", {
			ab.Switch("Farm Guiding Star", "guiding", false),
			ab.Dropdown(
				"Allowed Fields",
				"guidingfieldsbl",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true, Width = 250 }
			),
		}, { Enabled_D = true }),

ab.Folder("Follow Player", {
			ab.Label"This will not work if both are true:",
			ab.Label"- Hide other players is enabled",
			ab.Label"- Websocket is disabled",

ab.Dropdown("Follow Player", "follow", nil, "None", { Start = "None", Values = ah }),
			ab.Dropdown(
				"Allowed Fields",
				"follow_fields_bl",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			ab.Switch("Place Sprinkler Only", "follow_sprinkler_only", false),
		}),

ab.Folder("Badges", {
			ab.Switch("Farm Badges", "badges", false),
			ab.Dropdown(
				"Allowed Badges",
				"badges_bl",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			ab.Dropdown("Priority", "badges_prio", {
				"Highest Level",
				"Lowest Level",
				"Lowest Pollen Needed",
			}, "Lowest Pollen Needed"),
			ab.Switch("Auto Claim Badges", "badges_claim", false),
		}),
	}),
	ab.NavBar("Tokens", {
		ab.Folder("Tokens", {
			ab.Switch("Farm Digital Smiley", "smiley", true, { Settings = "smiley_open" }),
			ab.Switch("Farm Digital Duped Tokens", "duped_tokens", false, { Settings = "duped_tokens_open" }),

ab.Switch("Farm Honey Tokens", "honey_tokens", false),
			ab.Button("Priority Tokens", "priority_tokens_open"),
		}, { Enabled = true }),

ab.Folder("Farm Settings", {
			ab.Switch("Auto Gummy Star", "gummy_star", true),

ab.Switch("Farm Blooms", "blooms", false, { Settings = "blooms_open" }),
			ab.Switch("Farm Petals", "petals", true, { Settings = "petals_open" }),
			ab.Switch("Farm Lobs", "lobs", true, { Settings = "lobs_open" }),

ab.Switch("Farm Fuzz Bombs", "fuzzbombs", false),
			ab.Switch("Farm Leaves", "leaves", false),
			ab.Switch("Farm Marks", "marks", false),

ab.Switch("Farm Under Clouds", "clouds", true),
			ab.Switch("Farm Under Balloons", "balloons", false),
		}, { Right = true, Enabled_D = true }),

ab.Folder("Red", {
			ab.Switch("Auto Scorching Star (0 = no limit)", "scorching", true),
			ab.Slider("Maximum Scorching Score", "scorching_score", 0, 250, 250, {
				Indent = true,
				ShowIf = { Id = "scorching" },
			}),

ab.Switch("Auto Line Up X-Flame (When >= 18)", "xflame", false),
			ab.Slider("Minimum Scorching Tokens To Line Up", "xflame_tokens", 0, 29, 25, {
				Indent = true,
				ShowIf = { Id = "xflame" },
			}),

ab.Switch("Farm Fires", "flames", false),
			ab.Switch("Farm Precise", "precise", true),

ab.Switch("Farm Precise Mark", "precise_mark", true, {
				Indent = true,
				ShowIf = { Id = "precise" },
			}),
			ab.Switch("Stand In Mark To Build Scorching Boost Tokens", "precise_mark_stand", false, {
				Indent = true,
				ShowIf = { Id = "precise" },
			}),
		}, { Enabled_D = true }),

ab.Folder("Blue", {
			ab.Switch("Auto Pop Star", "pop_star", true),
			ab.Switch("Farm Bubbles", "bubbles", false),
		}, { Enabled_D = true }),

ab.Folder("Coconuts & Showers", {
			ab.Switch("Farm Combo Coconuts", "combo", true),
			ab.Switch("Change Field (Alt)", "combo_field", false, { Indent = true }),
			ab.Slider("Maximum Combo Amount", "combo_amount", 1, 100, 100),
			ab.Label"Set this to 100 to always farm",

ab.Switch("Farm Coconuts", "coconuts", true),
			ab.Switch("Farm Showers", "showers", true),
		}, { Right = true, Enabled_D = true }),
	}),

ab.NavBar("Convert", {
		ab.Folder("Convert Settings", {
			ab.Switch("Convert Honey", "convert_honey", true),
			ab.Slider("Convert Honey At", "convert_honey_at", 1, 100, 100, {
				Indent = true,
				ShowIf = { Id = "convert_honey" },
			}),

ab.Switch("Wait Before Converting", "convert_wait", false),
			ab.Slider("Time To Wait (seconds)", "convert_wait_time", 1, 60, 15, {
				Indent = true,
				ShowIf = { Id = "convert_wait" },
			}),

ab.Switch("Stand In Precise Crosshair", "convert_precise_stand", true),
			ab.Slider("Stand In Precise Crosshair At", "convert_precise_stand_at", 1, 100, 75, {
				Indent = true,
				ShowIf = { Id = "convert_precise_stand" },
			}),

ab.Switch("Stand In Coconut To Convert", "convert_coconut_stand", false),
			ab.Slider("Stand In Coconut At", "convert_coconut_stand_at", 1, 100, 85, {
				Indent = true,
				ShowIf = { Id = "convert_coconut_stand" },
			}),
			ab.Switch("Use Coconuts", "convert_coconut_use", false, {
				Indent = true,
				ShowIf = { Id = "convert_coconut_stand" },
			}),
			ab.Slider("Use Coconut At", "convert_coconut_use_at", 1, 100, 85, {
				Indent = true,
				ShowIf = { Id = "convert_coconut_stand" },
			}),

ab.Switch("Instant Convert", "convert_instant", false),
			ab.Dropdown("Instant Convert Type", "convert_allowed_instants", {
				"Honey Wreath",
				"Micro Converter",
				"Ticket Converters",
				"Whirligig",
			}, nil, { Multiple = true, Width = 250, ShowIf = { Id = "convert_instant" } }),

ab.Switch("Collect Festive Blessing", "convert_festive_gift", false),
			ab.Switch("Convert Only When In Field", "convert_field", false),
			ab.Switch("Reset When Converting", "convert_reset", false),
		}, { Enabled = true }),

ab.Folder("Balloon Settings", {
			ab.Switch("Convert Hive Balloon", "convert_balloon", false),
			ab.Slider("Convert Balloon At (blessing minutes)", "convert_balloon_at", 5, 55, 30),
			ab.Switch("Use Enzymes For Converting Balloon", "convert_enzymes", false),

ab.Switch("Convert Balloon When Bag Full", "convert_balloon_bag", false),
			ab.Switch("Require Max Bubble Bloat", "convert_balloon_bloat", false, {
				Indent = true,
				ShowIf = { Id = "convert_balloon_bag" },
			}),

ab.Switch("Auto Honey Mask For Balloon", "convert_honey_mask", false),
			ab.Switch("Auto Honey Mask For Honey Wreath", "convert_honey_mask_wreath", false, {
				Tooltip = "Instant Convert also needs to be enabled with Honey Wreath selected",
				ShowIf = { Id = ad },
			}),

ab.Dropdown("Default Mask", "convert_default_mask", {
				"Demon Mask",
				"Diamond Mask",
				"Gummy Mask",
				"Bubble Mask",
				"Fire Mask",
			}, "Diamond Mask", { Width = 250 }),
		}, { Right = true, Enabled_D = true }),

ab.Folder("Beesmas Settings", {
			ab.Switch("Maintain Cool Breeze When Converting", "convert_cool_breeze", false),
			ab.Switch("Use Snowflake To Convert", "convert_snowflake", false),
			ab.Slider("Use Snowflake At", "convert_snowflake_at", 1, 100, 95, {
				Indent = true,
				ShowIf = { Id = "convert_snowflake" },
			}),
		}, { Right = true, Enabled_D = true, ShowIf = { Id = ad } }),
	}),

ab.NavBar("Sprouts & Puffs", {
		ab.Folder("Sprout Settings", {
			ab.Switch("Farm Sprouts", "sprouts_enabled", false),
			ab.Dropdown(
				"Allowed Fields",
				"sprouts_fields_bl",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			ab.Dropdown("Sprout Rarity", "sprouts_rarity_bl", {
				"Basic",
				"Rare",
				"Moon",
				"Gummy",
				"Epic+",
			}, nil, { Multiple = true, Blacklist = true }),

ab.Switch("Auto Plant Sprouts", "sprouts_plant", false),
			ab.Switch("Day Only", "sprouts_plant_day", false, { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
			ab.Switch("Night Only", "sprouts_plant_night", false, { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
			ab.Switch("Collect Tokens", "sprouts_collect", true, { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
			ab.TextBox("Amount To Plant", "sprouts_amount", nil, {
				Number = true,
				Clear = true,
				Width = 178,
				Indent = true,
				ShowIf = { Id = "sprouts_plant" },
			}),
			ab.Label("Amount Left: 0?", "sprouts_left", { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
		}, { Enabled = true }),

ab.Folder("Puffshrooms", {
			ab.Switch("Farm Puffshrooms", "puffs_enabled", false),
			ab.Switch("High Level Priority", "puffs_high_lvl_priority", false),
			ab.Switch("Maintain 100x Blessing", "puffs_maintain", false),
			ab.Slider("Minimum Level", "puffs_min_lvl", 1, 30, 1),
			ab.Slider("Maximum Level", "puffs_max_lvl", 1, 30, 15),
			ab.Slider("Minimum Time (seconds)", "puffs_min_time", 1, 60, 30),

ab.Dropdown("Minimum Rarity", "puffs_min_rarity", {
				"Common",
				"Rare",
				"Epic",
			}, "Common"),

ab.Dropdown(
				"Allowed Fields",
				"puffs_fields_bl",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			ab.Dropdown(
				"Priority Fields",
				"puffs_priority_fields",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true }
			),
		}, { Right = true, Enabled_D = true }),
	}),
})
end a.bt=function()local ab=a.cache.bt if not ab then ab={c=aa()}a.cache.bt=ab end return ab.c end end do local function aa()const ab = a.a8()
const ac = a.d()
.IsBeesmas

return ab.Tab("Combat", "rbxassetid://10734975692", {
	ab.Folder("Combat", {

ab.Switch("Auto Stingers", "stingers", false),
		ab.Dropdown("Stingers Whitelist", "stingers_wl", {
			"Ant Challenge",
			"Coconut Crab",
			"Commando Chick",
			"King Beetle",
			"Mondo Chick",
			"Robo Party",
			"Snowbear",
			"Stick Bug",
			"Stump Snail",
			"Tunnel Bear",
		}, nil, { Multiple = true, Indent = true, ShowIf = { Id = "stingers" } }),

ab.Switch("Auto Star Saw", "starsaw", false),
		ab.Dropdown("Star Saw Whitelist", "starsaw_wl", {
			"Ant Challenge",
			"Commando Chick",
			"Mondo Chick",
			"Robo Party",
			"Snowbear",
			"Stick Bug",
			"Stump Snail",
		}, nil, { Multiple = true, Indent = true, ShowIf = { Id = "starsaw" } }),
	}, { Enabled = true }),

ab.Folder("Boss Timers", {
		ab.Label("Commando Chick: ...", "boss_timer_commando"),
		ab.Label("Coconut Crab: ...", "boss_timer_coconut"),
		ab.Label("Tunnel Bear: ...", "boss_timer_tunnel"),
		ab.Label("King Beetle: ...", "boss_timer_king"),
		ab.Label("Stump Snail: ...", "boss_timer_stump"),
	}, { Right = true, Enabled_D = true }),

ab.Folder("Bosses", {
		ab.Switch("Wait For Baby Love", "baby_love", false),
		ab.Switch("Farm Baby Love", "baby_love_farm", false, { Indent = true }),
		ab.Switch("Auto Kill Tunnel Bear", "tunnel_bear", false),
		ab.Switch("Auto Kill King Beetle", "king_beetle", false),
		ab.Switch("Auto King Beetle Amulet", "amulet_kb", false),
		ab.Switch("Auto Keep Old", "amulet_kb_old", false),
		ab.Button("Configure Amulet", "amulet_kb_open"),
	}),

ab.Folder("Monsters", {
		ab.Switch("Auto Avoid Mobs", "avoid_mobs", true),
		ab.Switch("Auto Kill Aphid", "aphid", true),
		ab.Switch("Auto Kill Ladybug", "ladybug", false),
		ab.Switch("Auto Kill Rhino Beetle", "beetle", false),
		ab.Switch("Auto Kill Spider", "spider", false),
		ab.Switch("Auto Kill Mantis", "mantis", false),
		ab.Switch("Auto Kill Scorpion", "scorpion", false),
		ab.Switch("Auto Kill Werewolf", "werewolf", false),
	}),

ab.Folder("Vicious Bee", {
		ab.Switch("Auto Kill Vicious Bee", "vicious", false),
		ab.Switch("Daily Reward Only", "vicious_daily", false, { Indent = true }),
		ab.Switch("Gifted Vicious Only", "vicious_gifted", false, { Indent = true }),
		ab.Switch("Ignore Daily If Gifted", "vicious_ignore", false, { Indent = true }),
		ab.Slider("Min Level", "vicious_min", 1, 12, 1),
		ab.Slider("Max Level", "vicious_max", 1, 12, 12),
	}),

ab.Folder("Windy Bee", {
		ab.Label"This is not done yet",
		ab.Switch("Auto Kill Windy Bee", "windy", false),
		ab.Slider("Min Level", "windy_min", 1, 25, 1),
		ab.Slider("Max Level", "windy_max", 1, 25, 25),
		ab.Switch("Stop Farming Degraded Loot", "windy_degrade", false),
		ab.Slider("Max Daily Kills", "windy_max_kills", 1, 20, 5),
		ab.Switch("Auto Donate Cloud Vials", "vials_donate", false, { Tooltip = "Auto toys also needs to be enabled" }),
		ab.Slider("Min Amount To Donate", "vials_min", 1, 10, 5),
	}, { Right = true }),

ab.Folder("Coconut Crab", {
		ab.Switch("Auto Kill Coconut Crab", "crab", false),
		ab.Switch("Auto Oil", "crab_oil", false),
	}),

ab.Folder("Commando Chick", {
		ab.Switch("Auto Kill Commando Chick", "commando", false),
	}),

ab.Folder("Mondo Chick", {
		ab.Switch("Auto Kill Mondo Chick", "mondo", false),
		ab.Switch("Collect Mondo Chick Loot", "mondo_loot", false),
		ab.Slider("Time To Kill Mondo Chick At (minutes)", "mondo_time", 1, 15, 15),
		ab.Switch("Prepare To Kill Mondo Chick", "mondo_prep", false),
		ab.Slider("Time Before Spawning (seconds)", "mondo_prep_time", 1, 60, 20),
	}),

ab.Folder("Stump Snail", {
		ab.Switch("Train Stump Snail", "snail", false),
		ab.Switch("Auto Shell Amulet", "amulet_snail", false),
		ab.Switch("Auto Keep Old", "amulet_snail_old", false),
		ab.Button("Configure Amulet", "amulet_snail_open"),
	}, { Right = true }),

ab.Folder("Ant Challenge", {
		ab.Switch("Auto Ant Challenge", "ant", false),
		ab.Switch("Auto Buy Ant Pass", "ant_buy_pass", false),
		ab.Switch("Auto Ant Amulet", "amulet_ant", false),
		ab.Switch("Auto Keep Old", "amulet_ant_old", false),
		ab.Button("Configure Amulet", "amulet_ant_open"),
	}, { Right = true }),

ab.Folder("Beesmas", {
		ab.Switch("Auto Snowbear", "snowbear", false),
		ab.Switch("Auto Robo Party", "roboparty", false),
		ab.Switch("Auto Spawn Robo Party", "roboparty_spawn", false),
		ab.Dropdown("Mobs To Kill", "roboparty_mobs_bl", {
			"Party Cogmower",
			"Party Cogturret",
			"Party Mechsquito",
			"Party Mega Mechsquito",
		}, nil, { Multiple = true, Blacklist = true }),
	}, { Right = true, ShowIf = { Id = ac } }),
})
end a.bu=function()local ab=a.cache.bu if not ab then ab={c=aa()}a.cache.bu=ab end return ab.c end end do local function aa()
return {
	"Paper Planter",
	"Plastic Planter",
	"Candy Planter",
	"Red Clay Planter",
	"Blue Clay Planter",
	"Tacky Planter",
	"Pesticide Planter",
	"Petal Planter",
	"Heat-Treated Planter",
	"Hydroponic Planter",
	"The Planter Of Plenty",
}
end a.bv=function()local ab=a.cache.bv if not ab then ab={c=aa()}a.cache.bv=ab end return ab.c end end do local function aa()
const ab = a.a8()
const ac = a.j()
const ad = a.bv()
const ae = a.d()
.IsBeesmas

return ab.Tab("Quests", "rbxassetid://10709781824", {
	ab.Folder("Quests", {
		ab.Switch("Auto Complete Quests", "quest_enabled", false),
		ab.Dropdown("Auto Claim Quests", "quest_claim", {
			"Bee Bear",
			"Black Bear",
			"Brown Bear",
			"Bucko Bee",
			"Dapper Bear",
			"Honey Bee",
			"Mother Bear",
			"Onett",
			"Panda Bear",
			"Polar Bear",
			"Riley Bee",
			"Science Bear",
			"Spirit Bear",
		}, nil, { Multiple = true }),
	}, { Enabled = true }),

ab.Folder("Quest Settings", {
		ab.Dropdown("Best Blue Field", "quest_best_blue_field", nil, "Auto", {
			Field = true,
			Start = "Auto",
			Width = 250,
			Values = ac.ListBlue,
		}),
		ab.Dropdown("Best Red Field", "quest_best_red_field", nil, "Auto", {
			Field = true,
			Start = "Auto",
			Width = 250,
			Values = ac.ListRed,
		}),
		ab.Dropdown("Best White Field", "quest_best_white_field", nil, "Auto", {
			Field = true,
			Start = "Auto",
			Width = 250,
			Values = ac.ListWhite,
		}),

ab.Dropdown("Goo Method", "quest_goo_method", {
			"Passive",
			"Gumdrops",
		}, "Gumdrops"),

ab.Switch("Do Xmas Quests", "quest_xmas", false, { ShowIf = { Id = ae } }),
		ab.Switch("Prioritise Xmas Quests", "quest_xmas_prio", false, { ShowIf = { Id = ae } }),
		ab.Switch("Farm Pollen", "quest_pollen", true),
		ab.Switch("Farm Goo", "quest_goo", true),
		ab.Switch("Farm Mobs", "quest_mobs", true),
		ab.Switch("Farm Ants", "quest_ants", false, { Tooltip = "This uses the settings in Combat > Ant Challenge" }),
		ab.Switch("Farm Rage Tokens", "quest_rage_tokens", true),
		ab.Switch("Farm Puffshrooms", "quest_puffs", true),

ab.Switch("Farm Petals", "quest_petals", false),
		ab.Switch("Farm Near Blooms", "quest_near_blooms", false, { Indent = true, ShowIf = { Id = "quest_petals" } }),

ab.Switch("Do Duped Tokens", "quest_duped_tokens", false),
		ab.Switch("Do Wind Shrine", "quest_windshrine", false),
		ab.Switch("Do Memory Match", "quest_memory_match", true),
		ab.Switch("Share Jelly Beans", "quest_share_beans", false),
		ab.Switch("Craft Items", "quest_craft", false),
		ab.Switch("Use Items", "quest_items", false),
		ab.Switch("Use Toys", "quest_toys", false),
		ab.Switch("Use Tools", "quest_tools", false),

ab.Switch("Plant Planters", "quest_planters", false),
		ab.Dropdown("Allowed Planters", "quest_allowed_planters", ad, nil, {
			ShowIf = { Id = "quest_planters" },
			Planter = true,
			Multiple = true,
			Width = 250,
		}),
		ab.Switch("Don't Harvest Smoking", "quest_planters_ignore_smoking", false, {
			ShowIf = { Id = "quest_planters" },
		}),

ab.Switch("Prioritise Bears", "quest_bear_priority", false),
		ab.Button("Configure Bear Priority", "quest_bear_priority_open"),
	}, { Right = true, Enabled_D = true }),

ab.Folder("Main Quest Toggles", {
		ab.Switch("Auto Bee Bear", "quest_beebear", false, { ShowIf = { Id = ae } }),
		ab.Switch("Auto Gummy Bear", "quest_gummybear", false, { ShowIf = { Id = ae } }),

ab.Switch("Auto Black Bear", "quest_blackbear", false),
		ab.Switch("Auto Mother Bear", "quest_motherbear", false),
		ab.Switch("Auto Panda Bear", "quest_pandabear", false),
		ab.Switch("Auto Science Bear", "quest_sciencebear", false),
		ab.Switch("Auto Dapper Bear", "quest_dapperbear", false),
		ab.Switch("Auto Onett", "quest_onett", false),
		ab.Switch("Auto Spirit Bear", "quest_spiritbear", false),
	}),

ab.Folder("Repeatable Quest Toggles", {
		ab.Switch("Auto Black Bear", "quest_blackbear2", false),
		ab.Switch("Auto Brown Bear", "quest_brownbear", false),
		ab.Switch("Auto Bucko Bee", "quest_buckobee", false),
		ab.Switch("Auto Riley Bee", "quest_rileybee", false),
		ab.Switch("Auto Honey Bee", "quest_honeybee", false),
		ab.Switch("Auto Polar Bear", "quest_polarbear", false),
	}),

ab.Folder("Feed Settings", {
		ab.Switch("Feed Bees", "quest_feed_bees", false),
		ab.Switch("Level Up Bees", "quest_level_bees", false),
		ab.Switch("Purchase Treats To Level Up", "quest_treats", false),
		ab.Switch("Use Royal Jelly", "quest_rj", false),

ab.Dropdown("Allowed Bees To RJ", "quest_rj_bee_bl", {
			"BasicBee",
			"BomberBee",
			"BraveBee",
			"BumbleBee",
			"CoolBee",
			"HastyBee",
			"LookerBee",
			"RadBee",
			"RascalBee",
			"StubbornBee",
		}, nil, { Multiple = true, Blacklist = true }),
	}, { Right = true }),
})
end a.bw=function()local ab=a.cache.bw if not ab then ab={c=aa()}a.cache.bw=ab end return ab.c end end do local function aa()return {
	"Comforting",
	"Motivating",
	"Satisfying",
	"Refreshing",
	"Invigorating",
}
end a.bx=function()local ab=a.cache.bx if not ab then ab={c=aa()}a.cache.bx=ab end return ab.c end end do local function aa()
return {
	"Paper Planter",
	"Ticket Planter",
	"Sticker Planter",
	"Festive Planter",
	"Plastic Planter",
	"Candy Planter",
	"Red Clay Planter",
	"Blue Clay Planter",
	"Tacky Planter",
	"Pesticide Planter",
	"Petal Planter",
	"Heat-Treated Planter",
	"Hydroponic Planter",
	"The Planter Of Plenty",
}
end a.by=function()local ab=a.cache.by if not ab then ab={c=aa()}a.cache.by=ab end return ab.c end end do local function aa()
return {
	"Plastic Planter",
	"Candy Planter",
	"Red Clay Planter",
	"Blue Clay Planter",
	"Tacky Planter",
	"Pesticide Planter",
	"Heat-Treated Planter",
	"Hydroponic Planter",
	"Petal Planter",
}
end a.bz=function()local ab=a.cache.bz if not ab then ab={c=aa()}a.cache.bz=ab end return ab.c end end do local function aa()a.b()

const ac = a.a8()
const ad = a.j()

const ae = a.bx()
const af = a.by()
const ag = a.bz()

const ah = { "None" }
for ai, aj in af do
	table.insert(ah, aj)
end

const function ai(aj, ak, b)
	if b then
		return ac.Dropdown(aj, ak, nil, "Dandelion Field", { Field = true, Width = 250, Values = ad.List })
	end

return ac.Dropdown(aj, ak, nil, "None", { Field = true, Start = "None", Width = 250, Values = ad.List })
end

const function aj(ak)
	local b = `planters_manual_planter{ak}_`
	local c= {
		ac.Switch("Auto Harvest", b .. "harvest", false),
		ac.Switch("Auto Plant", b .. "plant", false),
	}

if ak == 1 then
		table.insert(c, ac.Switch("Farm In Field", "planters_manual_farm_field", false))
	end

table.insert(c, ac.Switch("Don't Harvest Smoking", b .. "ignore_smoking", false))
	table.insert(
		c,
		ac.Dropdown("Planter", b .. "planter", af, "Plastic Planter", { Planter = true, Width = 250 })
	)

for d = 1, 4 do
		table.insert(
			c,
			ai(`Field {d}`, b .. "field" .. d, d == 1)
		)
	end

table.insert(c, ac.Switch("Harvest At Percentage", b .. "harvest_at_percentage", true))
	table.insert(c, ac.Slider("Harvest At", b .. "harvest_at", 1, 100, 100))
	table.insert(c, ac.Switch("Harvest After Time", b .. "harvest_after_time", false))
	table.insert(c, ac.Slider("Time To Harvest (hours)", b .. "time_to_harvest", 1, 16, 4))

return ac.Folder(`Planter {ak}`, c, {
		ShowIf = { Id = "planters_method", Value = "Manual" },
	})
end

const function ak(b)
	local c = `planters_cycles_cycle{b}_`
	local d= {
		ac.Switch("Harvest At Percentage", c .. "harvest_at_percentage", true),
		ac.Slider("Harvest At", c .. "harvest_at", 1, 100, 100),
		ac.Switch("Harvest After Time", c .. "harvest_after_time", false),
		ac.Slider("Time To Harvest (hours)", c .. "time_to_harvest", 1, 6, 2),
		ac.Switch("Don't Harvest Smoking", c .. "ignore_smoking", false),
	}

for e = 1, 3 do
		table.insert(d, ac.Space(5))
		table.insert(d, ac.Label(`Planter {e}`))
		table.insert(
			d,
			ac.Dropdown("Planter", c .. "planter" .. e, ah, "None", {
				Planter = true,
				Width = 250,
			})
		)
		table.insert(d, ai("Field", c .. "field" .. e, true))
	end

return ac.Folder(`Cycle {b}`, d, {
		ShowIf = { Id = "planters_method", Value = "Cycles" },
	})
end

return ac.Tab("Planters", "rbxassetid://10747362748", {
	ac.Folder("Planters", {
		ac.Switch("Auto Planters", "planters_enabled", false),
		ac.Dropdown("Method", "planters_method", { "Manual", "Nectar", "Cycles" }, "Manual", { Width = 250 }),
	}, { Enabled = true }),

ac.Folder("Planter Timers", {
		ac.Label("Planter 1: 0?", "planter_timer1"),
		ac.Label("Planter 2: 0?", "planter_timer2"),
		ac.Label("Planter 3: 0?", "planter_timer3"),
	}, { Right = true, Enabled_D = true }),

ac.Folder(
		"Nectar",
		(function()
			local b= {
				ac.Switch("Farm In Field", "planters_nectar_farm_field", false),
				ac.Switch("Don't Harvest Smoking", "planters_nectar_ignore_smoking", false),
				ac.Switch("Ignore Field Degradation", "planters_nectar_ignore_field_degradation", true),
				ac.Dropdown("Preset", "planters_nectar_preset", { "Blue", "Red", "White", "Custom" }, "Custom", {
					Width = 250,
				}),
				ac.Dropdown("Allowed Planters", "planters_nectar_allowed_planters", af, nil, {
					Multiple = true,
					Width = 250,
				}),
				ac.Dropdown("Allowed Fields", "planters_nectar_fields_bl", ad.AllFields, nil, {
					Field = true,
					Multiple = true,
					Blacklist = true,
					Width = 250,
				}),
				ac.Switch("Harvest At Percentage", "planters_nectar_harvest_at_percentage", false),
				ac.Slider("Harvest At", "planters_nectar_harvest_at", 1, 100, 100),
				ac.Switch("Harvest After Time", "planters_nectar_harvest_after_time", true),
				ac.Slider("Time To Harvest (hours)", "planters_nectar_time_to_harvest", 1, 6, 2),
			}

for c, d in ae do
				local e = string.lower(d)
				table.insert(b, ac.Switch(`Farm {d} Nectar`, `planters_nectar_{e}`, false))
				table.insert(b, ac.Slider("Priority", `planters_nectar_{e}_p`, 1, 5, c))
				table.insert(b, ac.Slider("Minimum (hours)", `planters_nectar_{e}_min`, 1, 24, 16))
			end

table.insert(b, ac.Label"Priority 1 is more important")
			return b
		end)(),
		{
			ShowIf = { Id = "planters_method", Value = "Nectar" },
			Enabled_D = true,
		}
	),

ac.Folder("Monthly Rewards", {
		ac.Label"This is not done yet",
		ac.Switch("Auto Monthly Rewards", "planters_rewards_enabled", false),
		ac.Switch("Farm Swirled Wax", "planters_rewards_swirled", false),
		ac.Dropdown("Swirled Wax Planters", "planters_rewards_swirled_p", ag, nil, {
			Planter = true,
			Multiple = true,
		}),
		ac.Switch("Farm Caustic Wax", "planters_rewards_caustic", false),
		ac.Dropdown("Caustic Wax Planters", "planters_rewards_caustic_p", ag, nil, {
			Planter = true,
			Multiple = true,
		}),
		ac.Button("Configure Rewards", "planters_rewards_open"),
		ac.Button("Print Timers", "planters_rewards_print_timers"),
	}, { Right = true, Enabled_D = true }),

aj(1),
	aj(2),
	aj(3),
	ak(1),
	ak(2),
	ak(3),
	ak(4),
	ak(5),
})
end a.bA=function()local ab=a.cache.bA if not ab then ab={c=aa()}a.cache.bA=ab end return ab.c end end do local function aa()
const ab = a.a8()
const ac = a.j()
const ad = a.bx()
const ae = a.d()
.IsBeesmas

return ab.Tab("Toys", "rbxassetid://10747361919", {
	ab.NavBar("Toys", {
		ab.Folder("Toys", {
			ab.Switch("Auto Toys", "toys_enabled", false),
			ab.Switch("Allow Gather Interrupt", "toys_interrupt", true, {
				Tooltip = "Let the selected activities stop gathering when they are ready.",
			}),
			ab.Dropdown("Gather Interrupt Whitelist", "toys_int_wl", {
				"Combat",
				"Planters",
				"Quests",
				"Toys",
			}, nil, {
				Multiple = true,
				Width = 250,
			}),
			ab.Label"Empty whitelist allows all categories.",
			ab.Switch("Auto Honeystorm", "honeystorm", false),
			ab.Switch("Auto Wealth Clock", "wealth_clock", false),
			ab.Switch("Auto Sprout Summoner", "sprout_summoner", false),
			ab.Switch("Auto Meteor Shower", "meteor", false, { Cannon = true }),
		}, { Enabled = true }),

ab.Folder("Dispensers", {
			ab.Switch("Auto Blueberry Dispenser", "dispenser_blueberry", false, { Group = true }),
			ab.Switch("Auto Honey Dispenser", "dispenser_honey", false, { Group = true }),
			ab.Switch("Auto Strawberry Dispenser", "dispenser_strawberry", false, { Group = true }),
			ab.Switch("Auto Treat Dispenser", "dispenser_treat", false, { Group = true }),
			ab.Switch("Auto Coconut Dispenser", "dispenser_coconut", false),
			ab.Switch("Auto Ant Pass Dispenser", "dispenser_antpass", false),
			ab.Switch("Auto Robo Pass Dispenser", "dispenser_robopass", false),
			ab.Switch("Auto Royal Jelly Dispenser", "dispenser_royaljelly", false, { Cannon = true }),
			ab.Switch("Auto Glue Dispenser", "dispenser_glue", false),
		}, { Right = true, Enabled_D = true }),

ab.Folder("Beesmas", {
			ab.Switch("Auto Beesmas Feast", "beesmas_feast", false, { ShowIf = { Id = ae } }),
			ab.Switch("Auto Candles", "candles", false),
			ab.Switch("Auto Gingerbread House", "gingerbread_house", false),
			ab.Switch("Auto Onett's Lid Art", "onett_lid_art", false),
			ab.Switch("Auto Samovar", "samovar", false),
			ab.Switch("Auto Stockings", "stockings", false),
			ab.Switch("Auto Snow Machine", "snow_machine", false),
			ab.Button("Check Gingerbread House", "check_gingerbread_house"),
		}, { Right = true }),

ab.Folder("Memory Match", {
			ab.Switch("Auto Memory Match", "memorymatch_basic", false),
			ab.Switch("Auto Mega Memory Match", "memorymatch_mega", false),
			ab.Switch("Auto Night Memory Match", "memorymatch_night", false),
			ab.Switch("Auto Extreme Memory Match", "memorymatch_extreme", false),
			ab.Switch("Auto Winter Memory Match", "memorymatch_winter", false, { ShowIf = { Id = ae } }),
			ab.Button("Configure Item Blacklist", "memorymatch_bl_open"),
		}),

ab.Folder("Gummy Beacon", {
			ab.Switch("Auto Gummy Beacon", "gummy_beacon", false),
			ab.Switch("Auto Activate", "gummy_beacon_activate", false),
			ab.Dropdown("Allowed Fields", "gummy_beacon_fields_bl", nil, {}, {
				Field = true,
				Multiple = true,
				Blacklist = true,
				Values = ac.List,
			}),
		}, { Right = true }),
	}),
	ab.NavBar("Field Boosts", {
		ab.Folder("Boosters", {
			ab.Switch("Auto Boosters", "boosters_enabled", false),
			ab.Switch(
				"Require Field Booster",
				"boosters_required",
				false,
				{ Tooltip = "Requires a field booster before using any other boosters" }
			),
			ab.Dropdown(
				"Allowed Fields",
				"boosters_fields_bl",
				nil,
				{},
				{ Field = true, Multiple = true, Blacklist = true, Values = ac.List }
			),
			ab.Dropdown("Allowed Boosters", "boosters_allowed", {
				"Field Booster",
				"Blue Field Booster",
				"Red Field Booster",
				"Loaded Dice",
				"Smooth Dice",
				"Field Dice",
				"Glitter",
			}, nil, { Multiple = true }),

ab.Slider("Minimum Field Boost To Farm", "boosters_min", 1, 4, 1),
			ab.Slider("Wanted Field Boost", "boosters_wanted", 1, 4, 1),
			ab.Slider("Min Time Left To Roll Dice", "boosters_dice_time", 0, 120, 90),
		}, { Enabled = true }),

ab.Folder("Wind Shrine", {
			ab.Switch("Auto Wind Shrine", "windshrine", false),
			ab.Switch("Farm Winds", "winds_farm", false),
			ab.Switch("Ignore Quests", "winds_ignore_quests", false, {
				Tooltip = "Farms fields with winds before doing quests",
				Indent = true,
				ShowIf = { Id = "winds_farm" },
			}),
			ab.Dropdown(
				"Allowed Fields",
				"winds_fields_bl",
				nil,
				{},
				{ Field = true, Multiple = true, Blacklist = true, Values = ac.List }
			),
			ab.TextBox("Item Name", "windshrine_item", "Gumdrops", { Width = 200 }),
			ab.TextBox("Amount", "windshrine_amount", 1, { Width = 200, Number = true }),
			ab.Button("Check Favour", "windshrine_check_favour"),
		}, { Right = true, Enabled_D = true }),
	}),
	ab.NavBar("Items", {
		ab.Folder("Stickers", {
			ab.Switch("Auto Sticker Stacker", "stacker", false),
			ab.Switch("Use Tickets If No Sticker", "stacker_tickets", true),
			ab.Button("Configure Stickers", "sticker_stacker_open"),

ab.Switch("Auto Discard Stickers", "stacker_discard", false, {
				Confirm = "Permanently discard unplaced stickers selected in Configure Stickers (Discard)?",
			}),
			ab.Button("Configure Stickers (Discard)", "sticker_discard_open"),

ab.Switch("Auto Sticker Printer", "printer", false),
			ab.Dropdown("Egg Types", "printer_eggs", {
				"Basic Egg",
				"Silver Egg",
				"Gold Egg",
				"Diamond Egg",
				"Mythic Egg",
				"Star Egg",
				"Gifted Silver Egg",
				"Gifted Gold Egg",
				"Gifted Diamond Egg",
				"Gifted Mythic Egg",
			}, nil, { Multiple = true }),
		}, { Enabled = true }),

ab.Folder("Dapper Bear Shop", {
			ab.Switch("Auto Buy Beequips", "dapper", false),
			ab.Slider("Allowed Slots", "dapper_slots", 1, 5, 5),
			ab.Button("Beequips To Buy", "bqs_buy_open"),

ab.Switch("Auto Delete Beequips", "bq_del", false),
			ab.Button("Configure Delete", "bqs_del_open"),

ab.Switch("Show Real Potential", "bq_real_pot", false),
			ab.Switch("Show Wax Predictor", "bq_wax_predictor", false),
		}, { Right = true, Enabled_D = true }),
	}),

ab.NavBar("Crafting", {
		ab.Folder("Materials", {
			ab.Switch("Auto Materials", "materials", false),
			ab.Button("Configure Materials", "materials_open"),
		}, { Enabled = true }),

ab.Folder("Nectar Condenser", {
			ab.Switch("Auto Nectar Condenser", "condenser", false),
			ab.Dropdown("Nectars", "condenser_nectars", ad, nil, { Multiple = true }),
		}, { Right = true, Enabled_D = true }),

}),

})
end a.bB=function()local ab=a.cache.bB if not ab then ab={c=aa()}a.cache.bB=ab end return ab.c end end do local function aa()
const ab = a.a8()
const ac = a.j()

return ab.Tab("RBC", "rbxassetid://113324128574355", {
	ab.Folder("Robo Bear Challenge", {
		ab.Switch("Auto RBC", "rbc_enabled", false),
		ab.Dropdown("Preset", "rbc_preset", {
			"Blue",
			"Red",
			"White",
		}, "Red"),
		ab.Dropdown("Drives To Buy", "rbc_buy_drives", {
			"Blue",
			"Red",
			"White",
			"Glitched",
		}, nil, { Drives = true, Multiple = true }),
		ab.Switch("Quit When Reached Round", "rbc_quit_at_round", false),
		ab.Switch(
			"Disable RBC When Reached Round",
			"rbc_disable_at_round",
			false,
			{ Tooltip = "This is useful for when you want to do the next round manually" }
		),
		ab.Slider("Minimum Round", "rbc_disable_at_round_min", 4, 25, 15),
		ab.Switch("Auto Buy Robo Pass", "rbc_buy_pass", false),
		ab.Slider("Purchase Cooldown (mins)", "rbc_pass_cooldown", 0, 120, 0),
		ab.Switch("Maintain 10x Precision", "rbc_precise", false, { Remote = true }),
		ab.Slider("Minimum Round (Precision)", "rbc_precise_min", 1, 15, 5),
		ab.Switch("Reroll Bees For Digital", "rbc_reroll_bees", false),
		ab.Slider("Maximum Rerolls (Bees)", "rbc_reroll_bees_max", 0, 5, 2),
		ab.Switch("Kill Gold Cogmowers", "rbc_gold_cog", true),
		ab.Slider("Maximum Round (Gold Cog)", "rbc_gold_cog_max", 1, 22, 6),
		ab.Switch("Auto Use Materials", "rbc_materials", false),
		ab.Button("Configure Materials (RBC)", "rbc_materials_open"),
		ab.Button("Configure Bee Priority", "rbc_beepriority_open"),
	}, { Enabled = true }),

ab.Folder("Toys", {
		ab.Switch("Auto Boosters", "rbc_boosters", false),
		ab.Switch("Only Use Boosters During RBC", "rbc_booster_srbc", false, { Indent = true }),
		ab.Slider("Minimum Round (Boosters)", "rbc_boosters_round", 1, 25, 20),
		ab.Switch("Auto Sticker Stacker", "rbc_stacker", false),
		ab.Switch("Only Use Stacker During RBC", "rbc_stacker_rbc", false, { Indent = true }),
		ab.Slider("Minimum Round (Stacker)", "rbc_stacker_round", 1, 25, 20),
	}, { Enabled_D = true }),

ab.Folder("Quest Settings", {
		ab.Dropdown(
			"Best Blue Field",
			"rbc_best_blue_field",
			nil,
			"None",
			{ Field = true, Start = "None", Width = 250, Values = ac.ListBlue }
		),
		ab.Dropdown(
			"Best Red Field",
			"rbc_best_red_field",
			nil,
			"None",
			{ Field = true, Start = "None", Width = 250, Values = ac.ListRed }
		),
		ab.Dropdown(
			"Best White Field",
			"rbc_best_white_field",
			nil,
			"None",
			{ Field = true, Start = "None", Width = 250, Values = ac.ListWhite }
		),
		ab.Dropdown("Goo Method", "rbc_goo_method", { "Passive", "Gumdrops" }, "Gumdrops"),
		ab.Switch("Auto Homepage", "rbc_homepage", false),
		ab.Slider("Minimum Level (Homepage)", "rbc_homepage_min", 1, 10, 1),
		ab.Switch("Choose Highest Cog Quest", "rbc_highest_cog", false),
		ab.Switch("Allow Convert Quests", "rbc_cog_convert", false, { Indent = true }),
		ab.Slider("Maximum Round For Cog Quest", "rbc_cog_max_round", 1, 15, 9),

ab.Switch("Reroll If Hive Color Not Met", "rbc_reroll_quests", false),
		ab.Slider("Minimum Round For Reroll", "rbc_reroll_quests_min", 4, 25, 10),
	}, { Right = true, Enabled_D = true }),

ab.Folder("Upgrade Settings", {
		ab.Switch("Buy Cog Upgrades", "rbc_cog_upgrades", true),
		ab.Switch("Reroll After Buying", "rbc_reroll_upgrades", false),
		ab.Slider("Maximum Rerolls (Upgrades)", "rbc_reroll_upgrades_max", 0, 5, 2),
		ab.Switch("Buy Custom Upgrades", "rbc_upgrades", false),
		ab.Button("Configure Upgrades", "rbc_upgrades_open"),
	}, { Right = true }),

ab.Folder("Equipment Settings", {
		ab.Switch("Auto Equip Mask", "rbc_mask", false),
		ab.Slider("Minimum Round (Mask)", "rbc_mask_min_round", 4, 25, 5),
		ab.Dropdown(
			"Best Blue Mask",
			"rbc_blue_mask",
			{ "Diamond Mask", "Bubble Mask", "Demon Mask", "Fire Mask", "Gummy Mask", "Honey Mask" },
			"Diamond Mask",
			{ Width = 250 }
		),
		ab.Dropdown(
			"Best Red Mask",
			"rbc_red_mask",
			{ "Diamond Mask", "Bubble Mask", "Demon Mask", "Fire Mask", "Gummy Mask", "Honey Mask" },
			"Demon Mask",
			{ Width = 250 }
		),
		ab.Dropdown(
			"Best White Mask",
			"rbc_white_mask",
			{ "Diamond Mask", "Bubble Mask", "Demon Mask", "Fire Mask", "Gummy Mask", "Honey Mask" },
			"Gummy Mask",
			{ Width = 250 }
		),
		ab.Switch("Auto Equip Tool", "rbc_tool", false),
		ab.Slider("Minimum Round (Tool)", "rbc_tool_min_round", 4, 25, 4),
		ab.Dropdown(
			"Best Blue Tool",
			"rbc_blue_tool",
			{ "Dark Scythe", "Gummyballer", "Tide Popper", "Petal Wand" },
			"Tide Popper",
			{ Width = 250 }
		),
		ab.Dropdown(
			"Best Red Tool",
			"rbc_red_tool",
			{ "Dark Scythe", "Gummyballer", "Tide Popper", "Petal Wand" },
			"Dark Scythe",
			{ Width = 250 }
		),
		ab.Dropdown(
			"Best White Tool",
			"rbc_white_tool",
			{ "Dark Scythe", "Gummyballer", "Tide Popper", "Petal Wand" },
			"Gummyballer",
			{ Width = 250 }
		),
	}, { Right = true }),

ab.Folder("Amulet Settings", {
		ab.Switch("Auto Cog Amulet", "amulet_cog", false),
		ab.Switch("Auto Keep Old", "amulet_cog_old", false),
		ab.Button("Configure Amulet (Cog)", "amulet_cog_open"),
	}, { Right = true }),
})
end a.bC=function()local ab=a.cache.bC if not ab then ab={c=aa()}a.cache.bC=ab end return ab.c end end do local function aa()
const ab = a.a8()

return ab.Tab("Webhook", "rbxassetid://10723426722", {
	ab.Folder("Webhook", {
		ab.Label"Periodic embeds: player, uptime, honey and pollen.",
		ab.Switch("Enable Webhook", "webhook", false),
		ab.TextBox("Webhook URL", "webhook_url", ""),
		ab.Slider("Webhook Interval (minutes)", "webhook_interval", 1, 60, 5),
		ab.Button("Send Test", "webhook_test"),
	}, { Enabled = true }),

ab.Folder("Webhook Settings", {
		ab.Label"Choose what the status messages contain.",
		ab.Switch("Send Balloon Pollen", "webhook_balloon", true),
		ab.Switch("Send Nectars", "webhook_nectars", true),
		ab.Switch("Send Planters", "webhook_planters", true),
		ab.Switch("Send Items", "webhook_items", true),
		ab.Switch("Send Quest Done", "webhook_quest_done", false),
		ab.Switch("Send Stickers", "webhook_stickers", false),
		ab.Switch("Send Beequips", "webhook_beequips", false),
		ab.Switch("Send Digital Bee Drives", "webhook_drives", true),
	}, { Right = true, Enabled_D = true }),

ab.Folder("Graph Settings", {
		ab.Label"The honey of the last hour, drawn with text.",
		ab.Switch("Enabled", "webhook_graph", false),
		ab.TextBox("Webhook URL (empty: same)", "webhook_graph_url", ""),
		ab.Slider("Graph Interval (minutes)", "webhook_graph_interval", 10, 120, 60),
		ab.Button("Send Test (Graph)", "webhook_graph_test"),
	}),

ab.Folder("Dashboard", {
		ab.Label"gumtune.net dashboard sync is not implemented in this build.",
		ab.Label"The Discord webhook above is active.",
	}),
})
end a.bD=function()local ab=a.cache.bD if not ab then ab={c=aa()}a.cache.bD=ab end return ab.c end end do local function aa()
const ab = a.a8()
const ac = a.aL()

return ab.Tab("Settings", ac.SettingsIcon, {
	ab.Folder("Movement", {
		ab.Switch("Use Red Cannon", "cannon", false),
		ab.Switch("Use Jump Shortcuts", "jump_shortcuts", false),
		ab.Switch("Use Glider", "glider", false),
	}, { Enabled = true }),

ab.Folder("Settings", {
		ab.Switch("Anonymous Mode", "anonymous", false, {
			Tooltip = "This hides names at hives and alerts (client side)",
		}),
		ab.Switch("Auto Rejoin", "auto_rejoin", false),
		ab.Switch("Enable Websocket", "enable_websocket", true, {
			Confirm = "This will disable graphs and live field updates when following other atlas players.",
			ConfirmOn = "Disable",
		}),
		ab.Button("Open Changelogs", "changelogs_open"),
	}, { Enabled_D = true }),

ab.Folder("User Interface", {
		ab.Switch("Slider Text Boxes", "slider_text_boxes", false),
		ab.Switch("Mobile Toggle Button", "mobile_toggle", false),
		ab.Switch("Start Minimized", "start_minimized", false, { Indent = true, ShowIf = { Id = "mobile_toggle" } }),

ab.TextBox("Window Title", "window_title", ""),
		ab.TextBox("Window Background", "window_background", ""),
		ab.TextBox("Window Scale", "window_scale", nil, { Number = true }),
		ab.ColorPicker("Configure Color", "color", `#{ac.OriginalColor:ToHex()}`),
	}, { Enabled_D = true }),

ab.Folder("Anti Lag", {
		ab.Switch("Hide Tokens", "hide_tokens", false),
		ab.Switch("Only Hide Honey Tokens", "hide_honey_tokens", false, { Indent = true }),

ab.Switch("Hide Particles", "hide_particles", false),
		ab.Dropdown("Hidden Particles", "hide_particles_bl", {
			"Precise Targets",
			"Flames",
			"Combo Coconuts",
			"Coconuts",
			"Lobs",
			"Bubbles",
			"Showers",
			"Star Saw",
			"Petals",
			"Triangulate",
		}, nil, { Multiple = true, Blacklist = true, Width = 250 }),

ab.Switch("Hide Duped Tokens", "hide_duped_tokens", false),
		ab.Switch("Hide Blooms", "hide_blooms", false),
		ab.Switch("Hide Marks", "hide_marks", false),
		ab.Switch("Destroy Bees", "hide_bees", false),
		ab.Switch("Destroy Flowers", "hide_flowers", false),
		ab.Switch("Destroy Balloons", "hide_balloons", false),
		ab.Switch("Destroy Textures", "hide_textures", false, {
			Confirm = "Turn this off and rejoin to restore textures. Press again within 4 seconds to confirm.",
			ConfirmOn = "Enable",
		}),
		ab.Switch("Destroy Decorations", "hide_decorations", false, {
			Confirm = "Turn this off and rejoin to restore decorations. Press again within 4 seconds to confirm.",
			ConfirmOn = "Enable",
		}),
		ab.Switch("Disable 3D Rendering", "hide_3d_rendering", false),
		ab.Switch("Hide Other Players", "hide_other_players", false),
		ab.Switch("Hide BSS UI", "hide_bss_ui", false),
		ab.Switch("Anti Lag", "hide_main", false),
	}, { Right = true, Enabled_D = true }),
})
end a.bE=function()local ab=a.cache.bE if not ab then ab={c=aa()}a.cache.bE=ab end return ab.c end end do local function aa()
const ab = a.a8()
const ac = a.f()

const ad = a.aP()
const ae = a.aQ()

return ab.Tab("Config", "rbxassetid://10747372167", {
	ab.Folder("Config", {
		ab.Label("Loaded config: ?", "config_loaded"),
		ab.Dropdown("Select config", "config_select", nil, nil, { Values = ae.ListConfigs }),
		ab.Button("Load config", "config_load"),
		ab.Button("Duplicate config", "config_duplicate"),
		ab.Button("Save to config", "config_save", {
			Confirm = function()
				return `Press again to save to {ac.SelectedConfig}`
			end,
		}),
		ab.Button("Delete config", "config_delete", {
			Confirm = function()
				return `Press again to delete {ac.SelectedConfig}`
			end,
		}),
	}, { Enabled = true }),

ab.Folder("Create & Rename", {
		ab.TextBox("Create new config", "config_create", nil, { Clear = true }),
		ab.TextBox("Rename selected config", "config_rename", nil, { Clear = true }),
	}, { Enabled = true }),

ab.Folder("Autoload", {
		ab.Label("Autoload profile: ?", "profile_current"),
		ab.Dropdown("Select profile", "profile_select", nil, nil, { Values = ad.GetMap }),
		ab.TextBox("Add profile (username)", "profile_add", nil, { Clear = true }),
		ab.Button("Set config for profile", "profile_set"),
		ab.Button("Delete profile", "profile_delete", {
			Confirm = function()
				return `Press again to delete {ac.SelectedProfile.Username}`
			end,
		}),
	}, { Right = true, Enabled_D = true }),

ab.Folder("Import & Export", {
		ab.Label"Not saved/imported:",
		ab.Label"- Webhook URL, Dashboard API key",
		ab.Label"- Sticker discard and bq discard",
		ab.Button("Export config to clipboard", "config_export"),
		ab.Label"This will replace your loaded config",
		ab.TextBox("Import config", "config_import", nil, { Clear = true }),
	}, { Right = true, Enabled_D = true }),
})
end a.bF=function()local ab=a.cache.bF if not ab then ab={c=aa()}a.cache.bF=ab end return ab.c end end do local function aa()
return {
a.bs(),
a.bt(),
a.bu(),
a.bw(),
a.bA(),
a.bB(),
a.bC(),
a.bD(),
a.bE(),
a.bF(),
nil,
}
end a.bG=function()local ab=a.cache.bG if not ab then ab={c=aa()}a.cache.bG=ab end return ab.c end end do local function aa()
return "Atlas v1.3.0"
end a.bH=function()local ab=a.cache.bH if not ab then ab={c=aa()}a.cache.bH=ab end return ab.c end end do local function aa()
const ab = a.aL()

const ac = Color3.fromRGB(44, 47, 61)
const ad = 8

const function ae(af, ag, ah, ai)
const aj = Instance.new"TextLabel"
aj.Name = ag
	aj.BackgroundTransparency = 1
	aj.Font = ah
	aj.TextColor3 = Color3.new(1, 1, 1)
	aj.TextSize = ai
	aj.TextXAlignment = Enum.TextXAlignment.Left
	aj.TextYAlignment = Enum.TextYAlignment.Top
	aj.Text = ""
	aj.Parent = af
	return aj
end

const function af(ag, ah, ai)
const aj = Instance.new"Frame"
aj.Name = ah
	aj.BackgroundTransparency = 1
	aj.BorderSizePixel = 0
	aj.Size = UDim2.new(1, 0, 0, ai)
	aj.Parent = ag
	return aj
end

local ag
const function ah()
	if not ag then
		const ai = Instance.new"Frame"
ag = ai

ai.Active = true
		ai.AutomaticSize = Enum.AutomaticSize.Y
		ai.BackgroundColor3 = ab.BackgroundColor
		ai.BackgroundTransparency = 0.05
		ai.BorderSizePixel = 0
		ai.Size = UDim2.fromScale(1, 0)
		ab.AddCorner(ai, 10)
		ab.AddPadding(ai, { Top = 14, Bottom = 14, Left = 14, Right = 14 })
		ab.AddListLayout(ai, 8)

const aj = af(ai, "Message", 0)
		aj.AutomaticSize = Enum.AutomaticSize.Y
		ab.AddListLayout(aj, 3)

const ak = af(aj, "Header", 18)
		ak.AutomaticSize = Enum.AutomaticSize.Y

const b = ae(ak, "Title", Enum.Font.GothamBold, 14)
		b.AutomaticSize = Enum.AutomaticSize.Y
		b.Size = UDim2.fromScale(1, 0)
		b.TextWrapped = true

const c = ae(ak, "Countdown", Enum.Font.GothamMedium, 11)
		c.AnchorPoint = Vector2.new(1, 0)
		c.TextXAlignment = Enum.TextXAlignment.Right
		c.TextYAlignment = Enum.TextYAlignment.Center
		c.Position = UDim2.new(1, -20, 0, -3)
		c.Size = UDim2.fromOffset(56, 18)

const d = Instance.new"ImageButton"
d.AnchorPoint = Vector2.new(1, 0)
		d.BackgroundTransparency = 1
		d.Image = ab.Indicator
		d.Rotation = 90
		d.Position = UDim2.fromScale(1, 0)
		d.Size = UDim2.fromOffset(16, 16)
		d.Parent = ak

const e = ae(aj, "Description", Enum.Font.Gotham, 12)
		e.AutomaticSize = Enum.AutomaticSize.Y
		e.Size = UDim2.fromScale(1, 0)
		e.TextWrapped = true

const f = af(ai, "Actions", 30)
		ab.AddListLayout(f, ad).FillDirection = Enum.FillDirection.Horizontal

const g = af(ai, "Progress", 3)
		g.BackgroundColor3 = ac
		g.BackgroundTransparency = 0
		ab.AddCorner(g, 2)

const h = af(g, "Fill", 3)
		h.BackgroundTransparency = 0
		ab.AddCorner(h, 2)
	end

return (ag

):Clone()
end

const function ai(aj, ak, b)
const c = Instance.new"TextButton"
c.AutoButtonColor = true
	c.BackgroundColor3 = if ak == 1 then ab.OriginalColor else ac
	c.BorderSizePixel = 0
	c.Font = Enum.Font.GothamMedium
	c.TextColor3 = Color3.new(1, 1, 1)
	c.TextSize = 12
	c.Text = aj
	c.TextTruncate = Enum.TextTruncate.AtEnd

const d = ad * (b - 1)
	c.Size = UDim2.new(1 / b, -d / b, 1, 0)
	ab.AddCorner(c, 6)
	return c
end

return {
	CloneNotification = ah,
	CreateAction = ai,
}
end a.bI=function()local ab=a.cache.bI if not ab then ab={c=aa()}a.cache.bI=ab end return ab.c end end do local function aa()
const ab = a.bI()
const ac = a.a()
.RunService
const ad = a.aL()

const ae = {
	info = ad.OriginalColor,
	success = Color3.fromRGB(94, 196, 139),
	warning = Color3.fromRGB(240, 177, 79),
	error = Color3.fromRGB(234, 107, 112),
}

return function(af)
const ag = Instance.new"Frame"
ag.AnchorPoint = Vector2.new(0, 1)
	ag.BackgroundTransparency = 1
	ag.Position = UDim2.new(0, 12, 1, -12)
	ag.Size = UDim2.new(1, -24, 1, -24)
	ag.Parent = af

const ah = Instance.new"UISizeConstraint"
ah.MaxSize = Vector2.new(390, math.huge)
	ah.Parent = ag

const ai = Instance.new"UIListLayout"
ai.VerticalAlignment = Enum.VerticalAlignment.Bottom
	ai.HorizontalAlignment = Enum.HorizontalAlignment.Left
	ai.SortOrder = Enum.SortOrder.LayoutOrder
	ai.Padding = UDim.new(0, 8)
	ai.Parent = ag

const function aj(ak, b, c)
const d = ab.CloneNotification()
		const e = d.Progress
		const f = e.Fill

const g = (c and c.Type) or "info"
		f.BackgroundColor3 = ae[g] or ae.info

const h = if c then c.Actions else nil
		const i = if h then #h else 0
		d.Actions.Visible = i > 0

const j = (c and c.Duration) or 4
		const k = not (c and c.Persistent) and j > 0 and j < math.huge
		e.Visible = k

const l = d.Message
		l.Description.Text = b
		l.Description.Visible = b ~= ""

const m = l.Header
		m.Title.Text = ak
		m.Title.Size = UDim2.new(1, if k then -84 else -23, 0, 18)
		m.Countdown.Visible = k

const function n()
			if d.Parent then
				d:Destroy()
			end
		end

if h then
			for o, p in h do
				const q = ab.CreateAction(p.Text, o, i)
				q.Parent = d.Actions

q.Activated:Once(function()
					n()
					const r, s = pcall(p.Callback)

if not r then
						aj("Action Failed", `Notification action failed: {s}`, { Type = "error" })
					end
				end)
			end
		end

if k then
			const o = os.clock() + j
			local p = math.ceil(j)
			m.Countdown.Text = `{p}s`

const q = ac.Heartbeat:Connect(function()
				const q = o - os.clock()
				if q <= 0 then
					n()
					return
				end

f.Size = UDim2.fromScale(q / j, 1)
				const r = math.ceil(q)

if r ~= p then
					p = r
					m.Countdown.Text = `{p}s`
				end
			end)

d.Destroying:Once(function()
				q:Disconnect()
			end)
		end

m.ImageButton.Activated:Once(n)
		d.Parent = ag
		return n
	end

return aj
end
end a.bJ=function()local ab=a.cache.bJ if not ab then ab={c=aa()}a.cache.bJ=ab end return ab.c end end do local function aa()
const ab = a.aL()
const ac = a.aU()

local ad

const function ae(af, ag, ah)
const ai = ac(af, ag, UDim2.fromOffset(ah, 2))
	ai.Name = ag .. "Button"
	ai.BackgroundTransparency = 0
	ai.Size = UDim2.fromOffset(60, 20)
	return ai
end

const function af()
	const ag = Instance.new"Frame"
ag.Active = true
	ag.BackgroundColor3 = ab.BackgroundColor
	ag.BackgroundTransparency = 0.05
	ag.BorderSizePixel = 0
	ag.ClipsDescendants = true
	ag.Visible = false
	ab.AddCorner(ag, 5)

const ah = Instance.new"Frame"
ah.Name = "Controls"
	ah.BackgroundTransparency = 1
	ah.Position = UDim2.fromOffset(5, 29)
	ah.Size = UDim2.new(1, -10, 0, 24)
	ah.Parent = ag

const ai = Instance.new"ScrollingFrame"
ai.AutomaticCanvasSize = Enum.AutomaticSize.XY
	ai.BackgroundTransparency = 1
	ai.BorderSizePixel = 0
	ai.CanvasSize = UDim2.new()
	ai.ElasticBehavior = Enum.ElasticBehavior.Never
	ai.ScrollBarThickness = 6
	ai.ScrollingDirection = Enum.ScrollingDirection.XY
	ai.Position = UDim2.fromOffset(5, 58)
	ai.Size = UDim2.new(1, -10, 1, -63)
	const aj = ab.AddListLayout(ai, 4)
	ai.Parent = ag

return {
		Main = ag,
		Box = ai,
		Layout = aj,
		CopyButton = ae(ah, "Copy", 0),
		ClearButton = ae(ah, "Clear", 64),
	}
end

const function ag()

const ah = ad
	if ah then return ah:Clone() end

const ai = Instance.new"TextLabel"
ai.AutomaticSize = Enum.AutomaticSize.X
	ai.BackgroundTransparency = 1
	ai.Font = Enum.Font.Ubuntu
	ai.RichText = true
	ai.TextSize = 14
	ai.TextXAlignment = Enum.TextXAlignment.Left
	ai.Size = UDim2.fromOffset(0, 15)

ad = ai
	return ai:Clone()
end

return {
	CreateConsole = af,
	CloneLogLabel = ag,
}
end a.bK=function()local ab=a.cache.bK if not ab then ab={c=aa()}a.cache.bK=ab end return ab.c end end do local function aa()

local ab = { spaces = 4, highlighting = true }
local ac = clonefunction
local ad = string
local ae = game
local af = ac(ad.sub)
local ag = ac(ad.format)
local ah = ac(ad.rep)
local ai = ac(ad.byte)
local aj = ac(ad.match)
local ak = ac(ae.GetFullName)
local b = ac(debug.getinfo)
local c = math.huge
local d = ac(typeof)
local e = ac(pairs)
local f = ac(assert)
local g = ac(tostring)
local h = ac(table.concat)
local i = ac(getmetatable)
local j = ac(rawget)
local k = ac(rawset)
local l = ah(" ", ab.spaces or 4)
local m

local n = {
	Axes = true,
	BrickColor = true,
	CatalogSearchParams = true,
	CFrame = true,
	Color3 = true,
	ColorSequence = true,
	ColorSequenceKeypoint = true,
	DateTime = true,
	DockWidgetPluginGuiInfo = true,
	Enum = true,
	Faces = true,
	Instance = true,
	NumberRange = true,
	NumberSequence = true,
	NumberSequenceKeypoint = true,
	OverlapParams = true,
	PathWaypoint = true,
	PhysicalProperties = true,
	Random = true,
	Ray = true,
	RaycastParams = true,
	RaycastResult = true,
	Rect = true,
	Region3 = true,
	Region3int16 = true,
	TweenInfo = true,
	UDim = true,
	UDim2 = true,
	Vector2 = true,
	Vector2int16 = true,
	Vector3 = true,
	Vector3int16 = true,
}

local function o(p)
	local q, r, s = i(p)
	if not q or d(q) ~= "table" then
		return g(p)
	end

s = j(q, "__tostring")
	k(q, "__tostring", nil)
	r = g(p)
	k(q, "__tostring", s)
	return r
end

local function p(...)
	local q = {}

for r, s in e{ ... }do
		local t = d(s)
		local u = #q + 1
		if t == "string" then
			q[u] = ag('<font color="#00ff00">"%s"</font>', s)
		elseif t == "table" then
			q[u] = m(s, 0)
		else
			q[u] = o(s)
		end
	end

return h(q, ", ")
end

local function q(r)
	if b then
		local s = b(r)
		local t = {}

if s.nparams then
			for u = 1, s.nparams do
				t[u] = ag("p%d", u)
			end
			if s.isvararg then
				t[#t + 1] = "..."
			end
		end

return ag(
			'function (%s) --[[ Function Name: "%s" ]] end',
			h(t, ", "),
			s.namewhat or s.name or ""
		)
	end
	return "function () end"
end

local function r(s)
	local t = 1
	local u = {}
	while t <= #s do
		local v = af(s, t, t)
		if v == "\n" then
			u[t] = "\\n"
		elseif v == "\t" then
			u[t] = "\\t"
		elseif v == '"' then
			u[t] = '\\"'
		else
			local w = ai(v)
			if w < 32 or w > 126 then
				u[t] = ag("\\%d", w)
			else
				u[t] = v
			end
		end
		t = t + 1
	end
	return h(u)
end

local function s(t)
	if t == c then
		return "math.huge"
	elseif t == -c then
		return "-math.huge"
	end
	return o(t)
end

local function t(u, v)
	local w = d(u)
	local x = u

if w == "string" then
		if aj(u, "[^_%a%d]+") then
			x =
				ag(ab.highlighting and '<font color="#00ff00">"%s"</font>' or '"%s"', r(u))
		else
			return u
		end
	elseif w == "table" then
		v = v + 1
		x = m(u, v)
	elseif w == "number" or w == "boolean" then
		if ab.highlighting then
			x = ag('<font color="#ffff00">%s</font>', s(u))
		else
			x = s(u)
		end
	elseif w == "function" then
		x = q(u)
	elseif w == "Instance" then
		x = ak(u)
	else
		x = o(u)
	end

return ag("[%s]", x)
end

m = function(u, v, w)
	w = w or {}

if w[u] then
		return ag('"%s -- recursive table"', o(u))
	end

w[u] = true
	v = v or 0

local x = {}
	local y = ah(l, v)
	local z = ah(l, v + 1)

local A = 0
	for B, C in e(u) do
		local D = A + 1 ~= B
		local E = ag(D and "%s = " or "", t(B, v))
		local F = d(C)
		local G = #x + 1

if F == "string" then
			x[G] = ag(
				ab.highlighting and '%s%s<font color="#00ff00">"%s"</font>,\n' or '%s%s"%s",\n',
				z,
				E,
				r(C)
			)
		elseif F == "number" or F == "boolean" then
			x[G] = ag(
				ab.highlighting and '%s%s<font color="#ffff00">%s</font>,\n' or "%s%s%s,\n",
				z,
				E,
				s(C)
			)
		elseif F == "table" then
			x[G] =
				ag("%s%s%s,\n", z, E, m(C, v + 1, w))
		elseif F == "userdata" then
			x[G] = ag("%s%s newproxy(),\n", z, E)
		elseif F == "function" then
			x[G] = ag("%s%s%s,\n", z, E, q(C))
		elseif F == "Instance" then
			x[G] = ag("%s%s%s,\n", z, E, ak(C))
		elseif n[F] then
			x[G] = ag("%s%s%s.new(%s),\n", z, E, F, o(C))
		else
			x[G] = ag('%s%s"%s",\n', z, E, o(C))
		end

A = A + 1
	end

local B = x[#x]
	if B then
		x[#x] = `{af(B, 0, -3)}\n`
	end

if A > 0 then
		if v < 1 then
			return ag("{\n%s}", h(x))
		else
			return ag("{\n%s%s}", h(x), y)
		end
	else
		return "{}"
	end
end

local u = {}

u.Serialize=function(v)
if d(v) ~= "table" then
		error"invalid argument #1 to 'Serialize' (table expected)"
end
	f(d(v) == "table", "")
	return m(v)
end

u.FormatArguments=function(...)
return p(...)
end

u.FormatString=function(v)
if d(v) ~= "string" then
		error"invalid argument #1 to 'FormatString' (string expected)"
end
	return r(v)
end

u.UpdateConfig=function(v)
f(d(v) == "table", "invalid argument #1 to 'UpdateConfig' (table expected)")
	ab.spaces = v.spaces or 4
	ab.highlighting = v.highlighting
	l = ah(" ", ab.spaces or 4)
end

return u
end a.bL=function()local ab=a.cache.bL if not ab then ab={c=aa()}a.cache.bL=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.a()
.RunService

const ad = a.bL()
const ae = a.bK()

const af = 30
const ag = Color3.new(1, 1, 1)
const ah = Color3.fromRGB(255, 230, 30)
const ai = Color3.fromRGB(255, 0, 0)
const aj = Color3.fromRGB(200, 200, 255)

const function ak(...)
	const b = select("#", ...)
	if b == 1 then return tostring((...)) end

const c = table.create(b)

for d = 1, b do
		c[d] = tostring(select(d, ...))
	end

return table.concat(c, " ")
end

return function(b, c)
	const d= {}
	const e= {}

local f
local g
local h = false

const function i()
return table.remove(d) or ae.CloneLogLabel()
	end

local j = true
	local k = false

const function l()
return b.CanvasPosition.Y >= b.AbsoluteCanvasSize.Y - b.AbsoluteWindowSize.Y - 1
	end

b:GetPropertyChangedSignal"CanvasPosition":Connect(function()
		j = l()
	end)

const function m()
		if k then
			return
		end

k = true
		ac.Heartbeat:Once(function()
			k = false
			const n = math.max(0, c.AbsoluteContentSize.Y - b.AbsoluteWindowSize.Y)
			b.CanvasPosition = Vector2.new(b.CanvasPosition.X, n)
			j = true
		end)
	end

const function n()
return j or l()
	end

const function o()
		for p, q in e do
			q.Parent = nil
			table.insert(d, q)
		end
		table.clear(e)

if f then
			f.Parent = nil
			table.insert(d, f)
			f = nil

g = nil
			h = false
		end
	end

const function p()
		const q = ab.Notify
const r = table.create(#e)

for s, t in e do
			local u = string.gsub(t.Text, '<font color="#00ff00">', "")
			u = string.gsub(u, '<font color="#ffff00">', "")
			u = string.gsub(u, "</font>", "")
			r[s] = u
		end

if #r == 0 then
			q("Console", "There is nothing to copy", { Type = "warning" })
			return
		end

const s, t = pcall(setclipboard, table.concat(r, "\n"))
		if s then
			q("Console", "Console output copied", { Type = "success" })
		else
			q("Console", `Copy failed: {t}`, { Type = "error" })
		end
	end

const function q(r, s)
		const t = n()
		local u = if #e == 0 then 1 else e[#e].LayoutOrder + 1

for v, w in r do
			const x = if #e == af then table.remove(e, 1) else nil
			const y = x or i()

y.LayoutOrder = u
			u += 1

y.TextColor3 = s
			y.Text = w

if not x then y.Parent = b end
			table.insert(e, y)
		end

if f then
			f.LayoutOrder = u
		end

if t then
			m()
		end
	end

const function r(s, t, ...)
		const u = `[{os.date"%X"}] [{s}] `
		const v = ak(...):split"\n"
v[1] = u .. v[1]
		q(v, t)
	end

const function s(...)

const t = select("#", ...)
		if t == 0 then return end

const u = `[{os.date"%X"}] [Table] `
		const v= {}

for w = 1, t do
			const x = select(w, ...)
			const y = tostring(if type(x) == "table" then ad.Serialize(x) else x)
			const z = y:split"\n"
z[1] = u .. z[1]

if #z >= af then

table.move(z, #z - af + 1, #z, 1, v)
			else
				const A = math.max(0, #v + #z - af)
				const B = #v - A

if A > 0 then

table.move(v, A + 1, #v, 1)
				end

table.move(z, 1, #z, B + 1, v)
			end
		end

q(v, aj)
	end

const function t(u, ...)
		const v = ak(...)
		if f and g == v then
			h = not u
			return
		end

if h and g then
			r("Info", ag, g)
		end

const w = f or i()
		if not f then
			w.LayoutOrder = if #e == 0 then 1 else e[#e].LayoutOrder + 1
			w.TextColor3 = ag
			f = w
		end

w.Text = v
		h = not u
		g = v

if not w.Parent then
			const x = n()
			w.Parent = b

if x then
				m()
			end
		end
	end

return {
		Clear = o,
		Copy = p,
		Log = function(...) r("Info", ag, ...) end,
		Warn = function(...) r("Warn", ah, ...) end,
		Error = function(...) r("Error", ai, ...) end,
		Table = s,
		Status = t,
	}
end
end a.bM=function()local ab=a.cache.bM if not ab then ab={c=aa()}a.cache.bM=ab end return ab.c end end do local function aa()
const ab = a.aT()
const ac = a.bK()
const ad = a.bM()

const ae = a.a()
const af = ae.GuiService
const ag = 8

return function(ah, ai)
const aj = ac.CreateConsole()
	const ak = aj.Main

const b = Vector2.new(450, ai.AbsoluteSize.Y)
	const c = ab(ak, "Atlas Console", ah, b, Vector2.new(300, 180))

const d = ad(aj.Box, aj.Layout)
	aj.CopyButton.Activated:Connect(d.Copy)
	aj.ClearButton.Activated:Connect(d.Clear)

const function e()
		if ak.Visible then
			ak.Visible = false
		else
			const f = c.SetSize(c.GetExpandedSize().X, ai.AbsoluteSize.Y)
			const g = f.X

const h = ah.AbsoluteSize
			const i = ai.AbsolutePosition.X + ai.AbsoluteSize.X + ag
			const j = math.clamp(i, ag, math.max(ag, h.X - g - ag))

ak.Position = UDim2.fromOffset(j, ai.AbsolutePosition.Y + af:GetGuiInset().Y)
			ak.Visible = true
		end
	end

const f= {
		Toggle = e,

Log = d.Log,
		Warn = d.Warn,
		Error = d.Error,
		Table = d.Table,
		Status = d.Status,
	}

ak.Parent = ah
	return f
end
end a.bN=function()local ab=a.cache.bN if not ab then ab={c=aa()}a.cache.bN=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.a()
.TweenService

const ae = a.aL()
const af = ae.AddCorner
const ag = ae.AddPadding
const ah = ae.AddListLayout

const ai = 95
const aj = 30
const ak = 23

local b
local c

local d
local e

const function f()
	if b then
		return b:Clone()
	end

const g = (Instance.new"TextButton")
g.AutoButtonColor = false
	g.BackgroundColor3 = Color3.new(1, 1, 1)
	g.BackgroundTransparency = 0.96
	g.BorderSizePixel = 0
	g.Text = ""
	g.Size = UDim2.new(1, 0, 0, 23)
	af(g, 4)

const h = Instance.new"ImageLabel"
h.BackgroundTransparency = 1
	h.Position = UDim2.fromOffset(6, 6)
	h.Size = UDim2.fromOffset(12, 12)
	h.Parent = g

const i = Instance.new"TextLabel"
i.BackgroundTransparency = 1
	i.Font = Enum.Font.GothamBold
	i.TextColor3 = Color3.fromRGB(237, 237, 237)
	i.TextSize = 11.5
	i.TextXAlignment = Enum.TextXAlignment.Left
	i.Position = UDim2.fromOffset(22, 0)
	i.Size = UDim2.new(1, -24, 1, 0)
	i.Parent = g

b = g
	return g:Clone()
end

const function g()
	if c then
		return c:Clone()
	end

const h = (Instance.new"ScrollingFrame")
h.AutomaticCanvasSize = Enum.AutomaticSize.Y
	h.BackgroundTransparency = 1
	h.BorderSizePixel = 0
	h.CanvasSize = UDim2.new()
	h.ScrollBarThickness = 5
	h.ScrollBarImageTransparency = 1
	h.ScrollingDirection = Enum.ScrollingDirection.Y
	h.VerticalScrollBarInset = Enum.ScrollBarInset.None
	h.Position = UDim2.fromOffset(ai, aj)
	h.Size = UDim2.new(1, -ai, 1, -aj)
	ag(h, { Bottom = 5 })

const i = Instance.new"Frame"
i.BackgroundTransparency = 1
	i.BorderSizePixel = 0
	i.Size = UDim2.new(1, -5, 1, 0)
	ah(i, 5)
	i.Parent = h

c = h
	return h:Clone()
end

const function h()
if d then
		return d:Clone()
	end

const i = Instance.new"Frame"
i.BackgroundTransparency = 1
	i.BorderSizePixel = 0
	i.ClipsDescendants = true
	i.Position = UDim2.fromOffset(ai, aj)
	i.Size = UDim2.new(1, -ai - 5, 0, ak)
	i.Visible = false
	ah(i, 4).FillDirection = Enum.FillDirection.Horizontal

d = i
	return i:Clone()
end

const function i()
if e then
		return e:Clone()
	end

const j = Instance.new"TextButton"
j.AutoButtonColor = false
	j.AutomaticSize = Enum.AutomaticSize.X
	j.BackgroundColor3 = ae.FolderColor
	j.BorderSizePixel = 0
	j.Font = Enum.Font.GothamBold
	j.TextColor3 = Color3.fromRGB(237, 237, 237)
	j.TextSize = 12
	j.Size = UDim2.fromOffset(0, ak)
	af(j, 4)
	ag(j, { Left = 9, Right = 9 })

e = j
	return j:Clone()
end

const function j(k, l)

if not k.Parent then
		return
	end

ad:Create(k, ae.Tween16, {
		BackgroundTransparency = l,
	}):Play()
end

const function k(l, m, n)
	l.Visible = n
	l.Parent = if n then m else nil
end

return function(l, m, n, o, p)
	const q = f()
	q.TextLabel.Text = m
	q.ImageLabel.Image = n or ""
	q.Parent = l.TabButtons

const r = l.Tabs
	const s = #r + 1

const t = if p then h() else nil
	const u = if t then aj + ak + 4 else aj

if t then
		t.Parent = l.Main
	end

const v= {}
	const w= {}
	const x= {}
	local y

const z = g()
	z.Position = UDim2.fromOffset(ai, u)
	z.Size = UDim2.new(1, -ai, 1, -u)
	z.Visible = false
	local A

if o then
		const B = g()
		B.Visible = false
		A = B
	end

l.Main.Destroying:Once(function()
		z:Destroy()
		if A then
			A:Destroy()
		end
	end)

q.MouseEnter:Connect(function()
		const B = ac.SelectedTab
		if not B or B.Index ~= s then
			j(q, 0.9)
		end
	end)

q.MouseLeave:Connect(function()
		const B = ac.SelectedTab
		if not B or B.Index ~= s then
			j(q, 0.96)
		end
	end)

const function B(C)
		if not A then
			return
		end

const D = C == true
		const E = ai / 2
		z.Size = if D
			then UDim2.new(0.5, -E, 1, -u)
			else UDim2.new(1, -ai, 1, -u)

A.Position = UDim2.new(0.5, E, 0, u)
		A.Size = UDim2.new(0.5, -E, 1, -u)
		k(A, l.Main, z.Visible and D)

for F, G in v do
			G.SetLayout(D)
		end
	end

const function C(D)

if y == D then return end
		y = D

for E, F in x do
			const G = D == F
			F.Button.BackgroundColor3 = if G then ae.ObjectLightColor else ae.FolderColor
			F.Button.BackgroundTransparency = 0

for H, I in F.Folders do
				I.SetFiltered(not G)
			end
		end

z.CanvasPosition = Vector2.new()
		if A then
			A.CanvasPosition = Vector2.new()
		end
	end

const function D()
		for E, F in x do
			if F.Button.Visible then
				C(F)
				return
			end
		end

C(nil)
	end

const function E(F, G)
		const H = i()
		H.Text = F
		H.Parent = t

const I= { Button = H, Folders = G }
		table.insert(x, I)

H.MouseEnter:Connect(function()
			if y ~= I then
				ad:Create(H, ae.Tween16, {
					BackgroundColor3 = ae.ObjectLightColor,
					BackgroundTransparency = 0.3,
				}):Play()
			end
		end)

H.MouseLeave:Connect(function()
			if y ~= I then
				ad:Create(H, ae.Tween16, {
					BackgroundColor3 = ae.FolderColor,
					BackgroundTransparency = 0,
				}):Play()
			end
		end)

const function J()
			local K = false
			for L, M in G do
				if not M.IsHidden() then
					K = true
					break
				end
			end

H.Visible = K
			if (not K and y == I) or (K and not y) then
				D()
			end
		end

for K, L in G do
			w[L] = I
			L.SetFiltered(true)
			L.OnAvailabilityChanged(J)
		end
		J()

H.Activated:Connect(function()
			C(I)
		end)
	end

const function F(G)
		const H = w[G]

if H and not G.IsHidden() then
			C(H)
		end
	end

const function G(H)
		if t then
			t.Visible = H
		end

if A then
			k(A, l.Main, H and ac.Desktop == true)
		end

k(z, l.Main, H)
		j(q, if H then 0.85 else 0.96)
	end

const function H()
		const I = ac.SelectedTab
		B(ac.Desktop)

if I then
			if I.Index ~= s then
				const J = r[I.Index]

if J then
					J.SetVisible(false)
				end
			end

I.Name = m
			I.Index = s
		else
			ac.SelectedTab = {
				Name = m,
				Index = s,
			}
		end

G(true)
	end

if #r == 1 then H() end
	q.Activated:Connect(H)

const I= {
		Folders = v,
		Button = q,
		Left = z,
		Right = A,

AddNavGroup = E,
		SelectGroup = F,

SetVisible = G,
		SetLayout = B,
		Select = H,
	}

B(ac.Desktop)
	table.insert(r, I)
	return I
end
end a.bO=function()local ab=a.cache.bO if not ab then ab={c=aa()}a.cache.bO=ab end return ab.c end end do local function aa()
const ab = a.aL()
const ac = ab.AddCorner
const ad = ab.AddPadding
local ae

const function af(ag)
	const ah = Instance.new"TextBox"
ah.BackgroundColor3 = ab.ObjectColor
	ah.BorderSizePixel = 0
	ah.ClearTextOnFocus = false
	ah.Font = Enum.Font.GothamMedium
	ah.PlaceholderColor3 = Color3.fromRGB(200, 200, 200)
	ah.PlaceholderText = "Search"
	ah.TextColor3 = Color3.fromRGB(200, 200, 200)
	ah.TextSize = 13
	ah.TextXAlignment = Enum.TextXAlignment.Left
	ah.Size = UDim2.new(1, -15, 0, 30)
	ac(ah, 4)
	ad(ah, { Left = 7 })
	ah.Parent = ag

const ai = Instance.new"TextLabel"
ai.BackgroundTransparency = 1
	ai.Font = Enum.Font.GothamMedium
	ai.TextColor3 = Color3.fromRGB(200, 200, 200)
	ai.TextSize = 13
	ai.TextXAlignment = Enum.TextXAlignment.Left
	ai.Text = "Search settings by name or section."
	ai.Size = UDim2.new(1, -15, 0, 16)
	ai.Parent = ag

return {
		TextBox = ah,
		TextLabel = ai,
	}
end

const function ag()
	if not ae then
		const ah = Instance.new"TextButton"
ah.AutoButtonColor = false
		ah.BackgroundColor3 = ab.FolderColor
		ah.BackgroundTransparency = 0
		ah.BorderSizePixel = 0
		ah.Text = ""
		ah.Size = UDim2.new(1, -15, 0, 48)
		ac(ah, 4)

const ai = Instance.new"UIStroke"
ai.Name = "SelectionOutline"
		ai.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		ai.Thickness = 2
		ai.Enabled = false
		ai.Parent = ah

const aj = Instance.new"TextLabel"
aj.Name = "Title"
		aj.BackgroundTransparency = 1
		aj.Font = Enum.Font.GothamMedium
		aj.TextColor3 = Color3.fromRGB(200, 200, 200)
		aj.TextSize = 15
		aj.TextTruncate = Enum.TextTruncate.AtEnd
		aj.TextXAlignment = Enum.TextXAlignment.Left
		aj.Position = UDim2.fromOffset(10, 5)
		aj.Size = UDim2.new(1, -190, 0, 18)
		aj.Parent = ah

const ak = Instance.new"TextLabel"
ak.Name = "Path"
		ak.BackgroundTransparency = 1
		ak.Font = Enum.Font.Gotham
		ak.TextColor3 = Color3.fromRGB(165, 165, 165)
		ak.TextTransparency = 0.1
		ak.TextSize = 13
		ak.TextTruncate = Enum.TextTruncate.AtEnd
		ak.TextXAlignment = Enum.TextXAlignment.Left
		ak.Position = UDim2.fromOffset(10, 25)
		ak.Size = UDim2.new(1, -190, 0, 16)
		ak.Parent = ah

const b = Instance.new"TextLabel"
b.Name = "Value"
		b.BackgroundColor3 = ab.ObjectLightColor
		b.BorderSizePixel = 0
		b.Font = Enum.Font.GothamMedium
		b.TextColor3 = Color3.fromRGB(200, 200, 200)
		b.TextSize = 14
		b.TextTruncate = Enum.TextTruncate.AtEnd
		b.Position = UDim2.new(1, -182, 0.25, 0)
		b.Size = UDim2.new(0, 146, 0.5, 0)
		ac(b, 4)
		b.Parent = ah

const c = Instance.new"TextButton"
c.Name = "Back"
		c.AutoButtonColor = false
		c.BackgroundTransparency = 1
		c.Text = ""
		c.Position = UDim2.new(1, -26, 0.5, -8)
		c.Size = UDim2.fromOffset(16, 16)
		c.Parent = ah

for d = 1, 2 do
			const e = Instance.new"Frame"
e.Name = "Stroke"
			e.AnchorPoint = Vector2.new(0.5, 0.5)
			e.BackgroundColor3 = Color3.fromRGB(165, 170, 178)
			e.BorderSizePixel = 0
			e.Rotation = if d == 1 then 231 else 129
			e.Position = UDim2.fromOffset(8, if d == 1 then 6 else 10)
			e.Size = UDim2.fromOffset(6, 1)
			e.Parent = c
		end

ae = ah
	end

return (ae

):Clone()
end

return {
	CreateContents = af,
	CloneResult = ag,
}
end a.bP=function()local ab=a.cache.bP if not ab then ab={c=aa()}a.cache.bP=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.h().Values

const ae = a.a()
.UserInputService
const af = a.e()

const ag = a.bO()
const ah = a.a4()

const ai = a.aL()
const aj = a.bP()

const ak = 50

const function b()
const c = ac.SelectedTab
	return c ~= nil and c.Name == "Search"
end

return function(c)
const d = ag(c, "Search")
	d.Button:Destroy()

const e = d.Left
	const f = ah(d, "Search Results", e.Frame, nil, { Enabled = true })

const g = f.Box
	const h = aj.CreateContents(g)
	const i = h.TextLabel
	const j = h.TextBox

const k= {}
	const l= {}
	local m= {}

local n
local o, p = "", 0
	local q = 0

const function r(s)
		const t = p
		p = s

if t ~= 0 then
			k[t].SelectionOutline.Enabled = false
		end

if s ~= 0 then
			const u = k[s]
			u.SelectionOutline.Color = ai.MainColor()
			u.SelectionOutline.Enabled = true

const v = e.AbsoluteWindowSize.Y
			const w = u.AbsolutePosition.Y - e.AbsolutePosition.Y
			const x = w + u.AbsoluteSize.Y

if w < 0 or x > v then
				const y = if w < 0 or u.AbsoluteSize.Y >= v then w else x - v
				const z = math.max(0, e.AbsoluteCanvasSize.Y - v)

const A = e.CanvasPosition
				e.CanvasPosition = Vector2.new(A.X, math.clamp(A.Y + y, 0, z))
			end
		end
	end

const function s(t)
		const u = l[t]
		if u and u.IsAvailable() then
			j:ReleaseFocus()
			u.NavigateTo()
		end
	end

const function t()
		r(0)
		e.CanvasPosition = Vector2.new()

const u = q
		q = 0

if o == "" then
			i.Text = "Search settings by name or section"
		else
			local v = 0
			for w, x in m do
				if not x.IsAvailable() or not x.SearchText:find(o, 1, true) then
					continue
				end

v += 1
				if v > ak then
					continue
				end

q = v
				const y = q
				local z = k[y]

if not z then
					const A = aj.CloneResult()
					z = A

A.LayoutOrder = y + 2
					A.Parent = g
					k[y] = A

const function B()
						s(y)
					end

A.Activated:Connect(B)
					A.Back.Activated:Connect(B)

A.MouseEnter:Connect(function()
						A.BackgroundTransparency = 0.4
					end)
					A.MouseLeave:Connect(function()
						A.BackgroundTransparency = 0
					end)
				end

if l[y] ~= x then
					l[y] = x
					z.Visible = true
					z.Path.Text = x.Path
					z.Title.Text = x.Title
				end

const A = x.ID
				const B = if A then ad[A] else nil

if B == nil then
					z.Value.Text = x.Kind
				elseif type(B) == "boolean" then
					z.Value.Text = if B then "On" else "Off"
				elseif type(B) == "table" then
					const C = {}
					for D, E in B do
						if E then
							table.insert(C, D)
						end
					end

table.sort(C)
					const D = table.concat(C, ", ")

if x.Blacklist then
						z.Value.Text = if D == "" then "All" else `All except {D}`
					else
						z.Value.Text = if D == "" then "None" else D
					end
				else
					z.Value.Text = tostring(B)
				end
			end

i.Text = if q == 0
				then "No matching pages or settings"
				elseif v > q then `{q} of {v} result(s)`
				else `{v} result(s) across the menu`
		end

for v = q + 1, u do
			k[v].Visible = false
			l[v] = nil
		end
	end

const function u()
		j:ReleaseFocus()
		if b() and n then
			const v = n
			n = nil
			v.Select()
		end
	end

j.FocusLost:Connect(function(v)
		const w = if p == 0 then 1 else p
		r(0)

if v and b() then
			s(w)
		end
	end)

af.Add("search_navigation", ae.InputBegan:Connect(function(v)
		if v.KeyCode == Enum.KeyCode.Tab and b() and j:IsFocused() then
			const w = q

if w > 0 then
				const x = ae:IsKeyDown(Enum.KeyCode.LeftShift)
					or ae:IsKeyDown(Enum.KeyCode.RightShift)

if x then
					r(if p <= 1 then w else p - 1)
				else
					r(p % w + 1)
				end
			end
		end
	end))

j:GetPropertyChangedSignal"Text":Connect(function()
		const v = j.Text
		const w, x = v:gsub("\t", "")

if x > 0 then
			const y = j.CursorPosition
			j.Text = w

if y > 0 then
local z, A =v:sub(1, y - 1):gsub("\t", "")
				j.CursorPosition = y - A
			end
		end

const y = string.lower(w:match"^%s*(.-)%s*$"or "")
		if y ~= o then
			o = y
			t()
		end
	end)

const function v()
		if b() then
			u()
		else
			const w = ac.SelectedTab
			n = if w then c.Tabs[w.Index] else nil
			d.Select()

j.Text = ""
			j:CaptureFocus()
		end
	end

const function w(x)
		m = x
		t()
	end

return {
		TextBox = j,
		IsOpen = b,
		Close = u,

Toggle = v,
		SetItems = w,
	}
end
end a.bQ=function()local ab=a.cache.bQ if not ab then ab={c=aa()}a.cache.bQ=ab end return ab.c end end do local function aa()
const ab = a.aL()

return function(ac, ad)
const ae = Instance.new"ImageButton"
ae.BackgroundTransparency = 1
	ae.Image = "rbxasset://textures/ui/TopBar/iconBase.png"
	ae.Position = UDim2.new(0.5, -22, 0, 12)
	ae.Size = UDim2.fromOffset(44, 44)
	ae.Visible = false
	ab.AddCorner(ae, 6)

const af = Instance.new"ImageLabel"
af.BackgroundTransparency = 1
	af.Image = "rbxassetid://120901539385431"
	af.Position = UDim2.fromOffset(8, 8)
	af.Size = UDim2.fromOffset(28, 28)
	af.Parent = ae

const ag = Instance.new"UIDragDetector"
ag.Parent = ae

local ah

ag.DragStart:Connect(function(ai)
		ah = ai
	end)

ag.DragEnd:Connect(function(ai)
		if ah and (ai - ah).Magnitude < 4 then
			ad.Visible = not ad.Visible
		end

ah = nil
	end)

ae.Parent = ac

return function(ai)

if ae.Visible and not ai then
			ad.Visible = true
		end

ae.Visible = ai
	end
end
end a.bR=function()local ab=a.cache.bR if not ab then ab={c=aa()}a.cache.bR=ab end return ab.c end end do local function aa()
const ab = a.a()
.TweenService
const ac = a.aL()

return function(ad)
	const ae = Instance.new"UIStroke"	ae.Name = "SearchHighlight"
	ae.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	ae.Color = ac.MainColor()
	ae.Thickness = 3
	ae.Parent = ad

task.delay(0.9, function()
		if not ae.Parent then
			return
		end

const af = ab:Create(ae, ac.Tween16, {
			Transparency = 1,
		})

af.Completed:Once(function() ae:Destroy() end)
		af:Play()
	end)
end
end a.bS=function()local ab=a.cache.bS if not ab then ab={c=aa()}a.cache.bS=ab end return ab.c end end do local function aa()
local ab

return function(ac, ad)
	if not ab then
		const ae = Instance.new"Frame"
ab = ae

ae.BackgroundTransparency = 1
		ae.Size = UDim2.new(1, 0, 0, 20)
	end

const ae = ab:Clone()
	if ad then
		ae.Size = UDim2.new(1, 0, 0, ad)
	end

ae.Parent = ac
	return ae
end
end a.bT=function()local ab=a.cache.bT if not ab then ab={c=aa()}a.cache.bT=ab end return ab.c end end do local function aa()a.b()

const ac = a.h()

const ad = a.aW()
const ae = a.aL()
const af = ae.AddCorner
local ag

const function ah()
	if not ag then
		const ai = Instance.new"Frame"
ag = ai

ai.BackgroundColor3 = ae.ObjectColor
		ai.BorderSizePixel = 0
		ai.Size = UDim2.new(1, -15, 0, 20)
		af(ai, 4)

const aj = Instance.new"TextBox"
aj.BackgroundTransparency = 1
		aj.ClearTextOnFocus = false
		aj.Font = Enum.Font.GothamBold
		aj.MultiLine = false
		aj.PlaceholderColor3 = Color3.fromRGB(200, 200, 200)
		aj.TextColor3 = Color3.fromRGB(200, 200, 200)
		aj.TextSize = 13
		aj.TextXAlignment = Enum.TextXAlignment.Left
		aj.Text = ""
		aj.Position = UDim2.fromOffset(10, 0)
		aj.Size = UDim2.new(1, -10, 1, 0)
		aj.Parent = ai
	end

return (ag

):Clone()
end

return function(
	ai,
	aj,
	ak,
	b,
	c,
	d
)
	const e = ah()
	const f = e.TextBox

const g = if d then d.Width else nil
	const h = if d then d.Number else nil
	const i = if d then d.Clear else nil

if g then
		e.Size = UDim2.fromOffset(g, 20)
	end

local j = if b == nil then "" else tostring(b)

const function k(l)
		f.Text = if l then j elseif j == "" then aj else `{aj}: {j}`
	end

k(false)
	f.Focused:Connect(function() k(true) end)

f.FocusLost:Connect(function()
		const l = if h then tonumber(f.Text) else f.Text
		if l then
			j = tostring(l)
			if c then
				c(ak, l)
			end
		end

if i then j = "" end
		k(false)
	end)

ac.BindUpdate(e, ak, function(l)
		if i then
			return
		end

if l == nil then
			j = ""
		elseif h then
			const m = tonumber(l)
			j = if m then tostring(m) else ""
		else
			j = tostring(l)
		end

k(f:IsFocused())
	end)

local l = e
	if d and d.Indent then
		l = Instance.new"Frame"
l.BackgroundTransparency = 1
		l.Size = if g then UDim2.fromOffset(g + 22, 20) else e.Size

const m = Instance.new"ImageLabel"
m.BackgroundTransparency = 1
		m.Image = ae.IndentIcon
		m.Position = UDim2.fromOffset(5, 4)
		m.Size = UDim2.fromOffset(12, 12)
		m.Parent = l

e.Position = UDim2.fromOffset(22, 0)
		e.Size = UDim2.new(1, -22, 1, 0)
		e.Parent = l
	end

ad.Bind(l, d and d.ShowIf)
	l.Parent = ai
	return l
end
end a.bU=function()local ab=a.cache.bU if not ab then ab={c=aa()}a.cache.bU=ab end return ab.c end end do local function aa()a.b()

const ac = a.h()

const ad = a.a()
const ae = ad.TextService
const af = ad.TweenService

const ag = a.aY()
const ah = a.aW()
const ai = a.aL()
const aj = ai.AddCorner

const ak = "rbxassetid://266543268"
local b

return function(c, d, e, f)
	if not b then
		const g = Instance.new"TextButton"
b = g

g.AutoButtonColor = false
		g.BorderSizePixel = 0
		g.ClipsDescendants = true
		g.Font = Enum.Font.GothamBold
		g.TextColor3 = Color3.new(1, 1, 1)
		g.TextSize = 13
		g.Size = UDim2.fromOffset(91, 20)
		aj(g, 4)
	end

const g = b:Clone()
	ai.BindMainColor(g)
	g.Text = d

const h = if f then f.Confirm else nil
	const i = if h then ag(d, h) else nil

const j = ae:GetTextSize(d, 13, Enum.Font.GothamBold, Vector2.new(300, 0)).X + 20
	g.Size = UDim2.fromOffset(j, 20)

g.Activated:Connect(function()
		const k = Instance.new"ImageLabel"
k.BackgroundTransparency = 1
		k.ImageTransparency = 0.5
		k.Image = ak
		k.Parent = g

const l = ad.UserInputService:GetMouseLocation()
		k.Position = UDim2.fromOffset(l.X - k.AbsolutePosition.X, l.Y - k.AbsolutePosition.Y)

const m = g.AbsoluteSize.X * 1.5
		const n = af:Create(k, ai.Tween16, {
			Size = UDim2.fromOffset(m, m),
			Position = UDim2.new(0.5, -m / 2, 0.5, -m / 2),
			ImageTransparency = 1,
		})

n.Completed:Once(function() k:Destroy() end)
		n:Play()

if e and (not i or i()) then
			ac.RunAction(e)
		end
	end)

ah.Bind(g, f and f.ShowIf)
	g.Parent = c
	return g
end
end a.bV=function()local ab=a.cache.bV if not ab then ab={c=aa()}a.cache.bV=ab end return ab.c end end do local function aa()a.b()

const ac = a.h()

const ad = a.a()
const ae = ad.GuiService

const af = a.aU()
const ag = a.bV()
const ah = a.aV()
const ai = a.aX()
const aj = a.bT()
const ak = a.bU()

const b = a.aW()
const c = a.aL()
const d = c.OriginalColor
local e

const function f(g)
return string.format("%d, %d, %d", math.round(g.R * 255), math.round(g.G * 255), math.round(g.B * 255))
end

const function g()
	if not e then
		const h = Instance.new"Frame"
e = h

h.BackgroundTransparency = 1
		h.BorderSizePixel = 0
		h.Size = UDim2.fromOffset(180, 180)

const i = Instance.new"UIDragDetector"
i.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		i.Parent = h

const j = Instance.new"ImageLabel"
j.BackgroundTransparency = 1
		j.Image = "rbxassetid://102199950536953"
		j.Size = UDim2.fromScale(1, 1)
		j.Parent = h

const k = Instance.new"ImageLabel"
k.AnchorPoint = Vector2.new(0.5, 0.5)
		k.BackgroundTransparency = 1
		k.Image = "rbxassetid://93079291196574"
		k.Size = UDim2.fromOffset(20, 20)
		k.Parent = j
	end

return (e

):Clone()
end

return function(
	h,
	i,
	j,
	k,
	l,
	m,
	n
)
	const o, p = pcall(Color3.fromHex, l)
	const q = if o then p else c.MainColor()

const r = ag(i, j)
	b.Bind(r, n and n.ShowIf)

local s
local t

local u = q
	local v, w, x = q:ToHSV()

const y = `colorpicker:{k}:brightness`
	const z = `colorpicker:{k}:hex`
	const A = `colorpicker:{k}:rgb`

r.Activated:Connect(function()
		if t then
			t:Destroy()
			t = nil

s = nil
			return
		end

const B = ah(h.Screen, h.Main, "Color Picker")
		t = B.Instance

B.Box.TextBox:Destroy()
		aj(B.Box, 10)

B.Instance.Destroying:Once(function()
			t = nil
			s = nil
		end)

const C = ae:GetGuiInset()
		local D
local E

const F = g()
		const G = F.ImageLabel.ImageLabel
		F.Parent = B.Box

const H = ai(B.Box, "", y, 0, 1, x, function(H, I)
			if s then
				s(v, w, I, true)
			end
		end, { Step = 0.01, NoTextBox = true })

const I = ac.GetUpdateEvent(y)
		H.BackgroundColor3 = Color3.new(1, 1, 1)

for J, K in H:GetChildren() do
			if K:IsA"GuiObject"and K.Name ~= "Drag" then
				K.Visible = false
			end
		end

ak(B.Box, "Hex", z, "", function(J, K)
			if s and type(K) == "string" then
				const L, M = pcall(Color3.fromHex, K)

if L then
					const N, O, P = M:ToHSV()
					s(N, O, P, true)
				else
					D(`#{u:ToHex()}`)
				end
			end
		end)

ak(B.Box, "RGB", A, "", function(J, K)
			if s and type(K) == "string" then
				local L, M, N = K:match"^(%d+),%s*(%d+),%s*(%d+)$"
L, M, N = tonumber(L), tonumber(M), tonumber(N)

if L and M and N and L <= 255 and M <= 255 and N <= 255 then
					const O = Color3.fromRGB(L, M, N)
					const P, Q, R = O:ToHSV()
					s(P, Q, R, true)
				else
					E(f(u))
				end
			end
		end)

D = ac.GetUpdateEvent(z)
E = ac.GetUpdateEvent(A)

ac.Events[y] = nil
		ac.Events[z] = nil
		ac.Events[A] = nil

const J = Instance.new"ImageLabel"
J.AnchorPoint = Vector2.new(0.5, 0.5)
		J.BackgroundTransparency = 1
		J.Image = "rbxassetid://15702060640"
		J.Size = UDim2.fromOffset(20, 20)
		J.Parent = H

const K = Instance.new"UIGradient"
K.Parent = H

s = function(L, M, N, O)
			v, w, x = L, M, N
			const P = Color3.fromHSV(L, M, N)
			u = P

K.Color = ColorSequence.new(Color3.new(), Color3.fromHSV(L, M, 1))
			J.Position = UDim2.fromScale(N, 0.5)

const Q = M / 2
			const R = L * 2 * math.pi - math.pi
			G.Position = UDim2.fromScale(0.5 + math.cos(R) * Q, 0.5 - math.sin(R) * Q)

if I then
				I(N)
			end

const S = `#{P:ToHex()}`
			D(S)
			E(f(P))

if O and m then
				m(k, S)
			end
		end

F.UIDragDetector.DragContinue:Connect(function(L)
			if s then
				const M = (L - C - F.AbsolutePosition) / F.AbsoluteSize - Vector2.new(0.5, 0.5)
				const N = M * Vector2.new(1, -1)

const O = (math.atan2(N.Y, N.X) + math.pi) / (2 * math.pi)
				const P = math.min(N.Magnitude * 2, 1)
				s(O, P, x, true)
			end
		end)

s(v, w, x)
		const L = af(B.Bar, "Reset", UDim2.new(1, -155, 0, 3.5))

L.Activated:Connect(function()
			if s then
				const M, N, O = d:ToHSV()
				s(M, N, O, true)
			end
		end)
	end)

ac.GetEvents(k).Update = function(B)
		if type(B) == "string" then
			const C, D = pcall(Color3.fromHex, B)

if C and D:ToHex() ~= u:ToHex() then
				u = D
				v, w, x = D:ToHSV()

if s then
					s(v, w, x)
				end
			end
		end
	end

return r
end
end a.bW=function()local ab=a.cache.bW if not ab then ab={c=aa()}a.cache.bW=ab end return ab.c end end do local function aa()a.b()

const ac = a.h()
const ad = a.aL()

const ae = a.bS()
const af = a.bO()
const ag = a.a4()
const ah = a.bT()
const ai = a.a_()
const aj = a.aZ()
const ak = a.bc()
const b = a.aX()
const c = a.bU()
const d = a.bV()
const e = a.bW()

const function f(g, h, i)
	ac.Set(g, h, i)
end

const function g(
	h,
	i,
	j,
	k,
	l,
	m,
	n,
	o
)
const function p()
return m.Visible and not o.IsHidden()
	end

const function q()
		n.Select()
		n.SelectGroup(o)
		o.SetOpen(true)

task.delay(0.12, function()
			local r = m.Parent
			while r and not r:IsA"ScrollingFrame"do
				r = r.Parent
			end

if not r or not r:IsA"ScrollingFrame"then
				return
			end

const s = m.AbsolutePosition.Y - r.AbsolutePosition.Y + r.CanvasPosition.Y - 12
			const t = math.max(0, r.AbsoluteCanvasSize.Y - r.AbsoluteWindowSize.Y)
			r.CanvasPosition = Vector2.new(0, math.clamp(s, 0, t))
			ae(m)
		end)
	end

return {
		Title = h,
		Path = i,
		Kind = j,
		ID = k,
		Blacklist = l,
		SearchText = string.lower(`{h}{k or ""}`),
		IsAvailable = p,
		NavigateTo = q,
	}
end

return function(h, i)
const j = {}

for k, l in i do
		local m = false
		local n = false

const o= {}
		const p= {}

for q, r in l.Children do
			if r.Kind == "navbar" then
				m = true
				p[r] = {}

for s, t in r.Children do
					table.insert(o, {
						Data = t,
						Group = r,
					})
				end
			else
				table.insert(o, {
					Data = r,
				})
			end
		end

for q, r in o do
			const s = r.Data.Options
			if s and s.Right then
				n = true
				break
			end
		end

const q = af(h, l.Title, l.Icon, n, m)

for r, s in o do
			const t = s.Data
			const u = s.Group

const v = ag(
				q,
				t.Title,
				q.Left.Frame,
				if q.Right then q.Right.Frame else nil,
				t.Options
			)

if u then
				table.insert(p[u], v)
			end

if not t.Children then
				continue
			end

const w = if u and u.Title ~= t.Title
				then `{l.Title} / {u.Title} / {t.Title}`
				else `{l.Title} / {t.Title}`

for x, y in t.Children do
				local z
local A
local B = false

if y.Kind == "label" then
					ai(v.Box, y.Text, y.ID, y.Options)
					continue
				elseif y.Kind == "space" then
					ah(v.Box, y.Height)
					continue
				elseif y.Kind == "button" then
					z = d(v.Box, y.Title, y.ID, y.Options)
					A = "Button"
				elseif y.Kind == "switch" then
					const C = ac.Values[y.ID]
					const D = if type(C) == "boolean" then C else y.Default

z = aj(v.Box, y.Title, y.ID, D, f, y.Options)
					A = "Switch"
				elseif y.Kind == "dropdown" then
					const C = ac.Values[y.ID]
					const D = if C ~= nil then C else y.Default

const E = y.Options
					const F = if E and E.Clear then ac.RunAction else f
					B = E ~= nil and E.Blacklist == true

local G
G = ak(
						v.Box,
						y.Title,
						y.ID,
						y.Values,
						D,
						F,
						E,
						function(H)
							v.SetChildHeight(G, H)
						end
					)

z = G
					A = "Dropdown"
				elseif y.Kind == "slider" then
					A = "Slider"
					const C = ac.Values[y.ID]

const D = if type(C) == "number"
							and C <= y.Max
							and C >= y.Min
						then C
						else (y.Default or y.Min)

z = b(
						v.Box,
						y.Title,
						y.ID,
						y.Min,
						y.Max,
						D,
						f,
						y.Options
					)
				elseif y.Kind == "textbox" then
					const C = ac.Values[y.ID]
					const D = if C ~= nil then C else y.Default
					const E = y.Options

const F= if E and E.Clear
						then ac.RunAction
						else f

z = c(v.Box, y.Title, y.ID, D, F, E)
					A = "TextBox"
				elseif y.Kind == "colorpicker" then
					const C = ac.Values[y.ID]

const D = if type(C) ~= "string"
						then (y.Default or `#{ad.OriginalColor:ToHex()}`)
						else C

z = e(h, v.Box, y.Title, y.ID, D, f, y.Options)
					A = "ColorPicker"
				else
					warn(`Unknown item kind: {y.Kind}`)
					continue
				end

table.insert(
					j,
					g(y.Title, w, A, y.ID, B, z, q, v)
				)
			end
		end

for r, s in l.Children do
			if s.Kind == "navbar" then
				q.AddNavGroup(s.Title, p[s])
			end
		end
	end

return j
end
end a.bX=function()local ab=a.cache.bX if not ab then ab={c=aa()}a.cache.bX=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()

const ad = a.a()
const ae = ad.CoreGui
const af = ad.UserInputService
const ag = ad.WaitWhile

const ah = a.e()
const ai = a.D()
const aj = a.x().List
const ak = a.aM()
.Close

const b = a.aL()
const c = b.AddCorner
const d = b.AddPadding
const e = b.AddListLayout

const f = a.aU()
const g = a.bJ()
const h = a.bN()
const i = a.bQ()
const j = a.bR()

const k = a.aT()
const l = a.bX()

return function(m)	if _G.atlas then
		_G.atlas:Destroy()

ag(function()
			return _G.atlas ~= nil
		end, 3)
	end

const n = Instance.new"ScreenGui"
n.DisplayOrder = -1
n.ScreenInsets = Enum.ScreenInsets.None
	n.Parent = if gethui then gethui() else ae
	_G.atlas = n

const o = n.AbsoluteSize.X >= 850 and n.AbsoluteSize.Y >= 500
	ac.Desktop = o

const p = if o then Vector2.new(750, 407) else Vector2.new(450, 280)
	const q= {}

const r = (Instance.new"Frame")
r.Active = true
	r.BackgroundColor3 = b.BackgroundColor
	r.BorderSizePixel = 0
	r.ClipsDescendants = true
	c(r, 5)
	r.Parent = n

const s = Instance.new"Frame"
s.BackgroundColor3 = b.TabsBackColor
	s.BorderSizePixel = 0
	s.Position = UDim2.fromOffset(0, 25)
	s.Size = UDim2.new(0, 90, 1, -25)
	c(s, 5)
	s.Parent = r

const t = Instance.new"ScrollingFrame"
t.AutomaticCanvasSize = Enum.AutomaticSize.Y
	t.BackgroundTransparency = 1
	t.BorderSizePixel = 0
	t.CanvasSize = UDim2.new()
	t.ScrollBarThickness = 0
	t.ScrollingDirection = Enum.ScrollingDirection.Y
	t.Position = UDim2.fromOffset(5, 5)
	t.Size = UDim2.new(1, -5, 1, -10)
	d(t, { Right = 10, Bottom = 10 })
	e(t, 4)
	t.Parent = s

const function u(v)
		const w = v.X >= 700 and v.Y >= 350

if w ~= ac.Desktop then
			ac.Desktop = w

const x = ac.SelectedTab
			const y = if x then q[x.Index] else nil

if y then
				y.SetLayout(w)
			end
		end
	end

const v = k(r, m, n, p, Vector2.new(450, 280), {
		OnSizeChanged = u,
	})

const w = v.Bar
	const x = w.TextLabel

const function y(z)

const A = if z and z:match"%S"then z else nil
		x.Text = A or m
	end

r.Position = b.CenteredPosition(n.AbsoluteSize, v.GetExpandedSize())
	const z = j(n, r)

ac.Notify = g(n)
	local A

const B = h(n, r)
	const C = f(w, "Console", UDim2.new(1, -90, 0.1, 0))
	C.Activated:Connect(B.Toggle)
	ac.Console = B

ah.Add("keybinds", af.InputBegan:Connect(function(D)
		if D.KeyCode == Enum.KeyCode.Semicolon then
			if af:GetFocusedTextBox() then
				return
			end

r.Visible = not r.Visible
			return
		end

if A then
			if D.KeyCode == Enum.KeyCode.Escape and A.IsOpen() then
				A.Close()
				return
			end

if D.KeyCode == Enum.KeyCode.F and (
				af:IsKeyDown(Enum.KeyCode.LeftControl)
				or af:IsKeyDown(Enum.KeyCode.RightControl)
			) then
				const E = af:GetFocusedTextBox()
				if not E or E == A.TextBox then
					r.Visible = true
					v.SetCollapsed(false)
					A.Toggle()
				end
			end
		end
	end))

n.Destroying:Connect(function()
		ac.Active = false
		ak()
		if ad.RunService.Set3dRenderingEnabled then
			pcall(function()
				ad.RunService:Set3dRenderingEnabled(true)
			end)
		end

ah.DisconnectAll()
		ai.CancelAll()

const D = ac.Gyro
		const E = ac.Root

if D then
			D:Destroy()
			ac.Gyro = nil
		end

ag(function()
			return E.AssemblyLinearVelocity.Magnitude > 0.1
		end, 2)

for F in aj do
			restorefunction(F)
		end

if _G.atlas == n then
			_G.atlas = nil
		end
	end)

const D= function(D, E)
		A = i(D)
		const F = f(w, "Search", UDim2.new(1, -155, 0.1, 0))
		F.Activated:Connect(A.Toggle)

const G = l(D, E)
		A.SetItems(G)
	end

return {
		Screen = n,
		Main = r,
		TabButtons = t,
		Tabs = q,

SetTitle = y,
		SetMobileToggle = z,
		Load = D,
	}
end
end a.bY=function()local ab=a.cache.bY if not ab then ab={c=aa()}a.cache.bY=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.a()

const ad = ac.RunService
const ae = ac.LocalPlayer

const af = ac.WaitWhile
const ag = a.d()
.Button
const ah = a.aB().Move

const function ai(aj)
const ak = (workspace.Honeycombs:FindFirstChild(`Hive{aj}`) )

if ak and not ak.Owner.Value then
		for b = 1, 4 do
			if ae:FindFirstChild"Honeycomb"then
				return true
			end
			if ak.Owner.Value then
				break
			end

if ab.Humanoid.Health == 0 then
				ae.CharacterAdded:Wait()
				task.wait(1)
			end

table.clear(ab.Context)
			const c = ak.Platform.Value

if c and ah(ak.patharrow.Base.Position, `Hive{aj}`) then
				const d, e = ag("Hives", true, ae, c)

if d == "Claim Hive" and e ~= "Red" then
					ag("Hives", nil, ae, c)

af(function()
						return not ae:FindFirstChild"Honeycomb"
end, 4)

if ae:FindFirstChild"Honeycomb"then
						return true
					end
				end
			end
		end
	end
	return false
end

return function()
	if _G.disable_hive then
		return
	end

const aj = _G.hive
	local ak, b, c = 6, 1, -1

if aj then
		ak, b, c = 1, 6, 1
	end

while not ae:FindFirstChild"Honeycomb"and ad.Heartbeat:Wait() do
		if aj and ai(aj) then
			break
		end

for d = ak, b, c do
			if ae:FindFirstChild"Honeycomb"or ai(d) then
				break
			end
		end

if ae:FindFirstChild"Honeycomb"then
			break
		end
	end

af(function()
		return ae.SpawnPos.Value.Position.Y < 0
	end, 4)
end
end a.bZ=function()local ab=a.cache.bZ if not ab then ab={c=aa()}a.cache.bZ=ab end return ab.c end end do local function aa()a.b()

const ac = a.h().State
const ad = a.x().Items

const ae = a.f()
const af = ae.Context

const ag = a.g()
const ah = ag.EnabledTasks

const ai = a.a()
.LocalPlayer
const aj = a.e()
const ak = a.j()
.Find

const b = ad.Mob
const c= {}

const d= {
	["Coconut Crab (Lvl 12)"] = "CocoCrab",
	["King Beetle (Lvl 7)"] = "KingBeetle",
	["Stump Snail (Lvl 6)"] = "StumpSnail",
	["Tunnel Bear (Lvl 9)"] = "TunnelBear",
}
const e= {
	Stick = ad.StickBug,
	Snowbear = ad.Snowbear,
	["Windy Bee"] = ad.WindyMob,
	["Commando Chick"] = ad.Commando,
}

const function f(g)	for h, i in e do
		if string.find(g, h, 1, true) then
			return i
		end
	end

return nil
end

const function g(h, i)
	ad[h] = i

if h == "StumpSnail" then
		ah.avoidsnail = if i then true else nil
	end
end

const function h(i)
	if not i:IsA"Model"then
		return
	end

const j = i.Name
	if j == "Mondo Chick (Lvl 8)" then
		ad.Mondo = i
		ah.avoidmondo = true

if ae.Task1 and ah.mondo then
			af.Cancelled = true
		elseif ae.Task2 then
			af.Cancelled2 = true
		end

return
	end

const k = d[j]
	if k then
		const l = i:WaitForChild("Target", 2)
		if not l or not l:IsA"ObjectValue"or not i.Parent or not aj.Get"monsters1"then
			return
		end

if l.Value == ai then
			c[i] = k
			g(k, i)
		end

return
	end

const l = f(j)
	if l then
		l[i] = true
		return
	end

const m = string.find(j, "Vicious", 1, true) ~= nil
	const n = not m and string.find(j, "Aphid", 1, true) ~= nil

if m or n then
		if n and not ac.aphid then
			return
		end

const o = i:WaitForChild("HumanoidRootPart", 2)
		if not o or not o:IsA"BasePart"or not i.Parent or not aj.Get"monsters1"then
			return
		end

const p = ak(o.Position)
		if not p then
			return
		end

if m then
			ad.Vicious = {
				Instance = i,
				Gifted = string.find(j, "Gifted Vicious", 1, true) ~= nil,
				Lvl = tonumber(string.match(j, "%d+")) or 1,
				Field = p,
				Root = o,
			}

ah.vicious = ac.vicious
			ah.avoidvicious = true
		else
			ad.Aphid[i] = { Field = p, Root = o }
			ah.avoidaphid = true
		end
	else
		b[i] = true
		const o = ae.Task1

if o and o.Name == "antchallenge" then
			af.Cancelled = true
		end

if
			ac.avoid_mobs
			and (
				string.find(j, "Ladybug", 1, true)
				or string.find(j, "Rhino", 1, true)
				or j == "Spider (Lvl 4)"
				or string.find(j, "Mantis", 1, true)
				or string.find(j, "Scorpion", 1, true)
				or j == "Werewolf (Lvl 7)"
			)
		then
			const p = i:WaitForChild("Target", 2)
			if p and p:IsA"ObjectValue"and i.Parent and aj.Get"monsters1"then
				const q = p.Value

if q and q.Name == ai.Name then
					ag.Cancel("avoidmobs", true, ae.Task2, "Cancelled2", true)
				end
			end
		end
	end
end

const function i(j)
	const k = c[j]
	const l = ad.Vicious

if k then
		c[j] = nil
		g(k, nil)
	elseif ad.Mondo == j then
		ad.Mondo = nil
		ah.avoidmondo = nil
	elseif l and l.Instance == j then
		ad.Vicious = nil
		ah.avoidvicious = nil
		ah.vicious = nil
	elseif ad.Aphid[j] then
		ad.Aphid[j] = nil
		if not next(ad.Aphid) then
			ah.avoidaphid = nil
		end
	elseif b[j] then
		b[j] = nil
	elseif j:IsA"Model"then
		const m = f(j.Name)

if m then
			m[j] = nil
		end
	end
end

const j = workspace.Monsters
aj.Add("monsters1", j.ChildAdded:Connect(h))
aj.Add("monsters2", j.ChildRemoved:Connect(i))

for k, l in j:GetChildren() do
	task.spawn(h, l)
end

return true
end a.b_=function()local ab=a.cache.b_ if not ab then ab={c=aa()}a.cache.b_=ab end return ab.c end end do local function aa()
const ab = a.h().State
const ac = a.x().Items
const ad = a.e()

const ae = a.f()
const af = ae.Context

const ag = a.g()
const ah = ag.EnabledTasks
const ai = ag.Cancel
const aj = ag.CancelTask2

const ak = ac.Avoid
const b = ac.Guiding
const c = ac.Fuzzbomb

const d = os.clock
const e = task.delay
local f = d() - 10

const function g(h)
	if not h:IsA"BasePart"and not h:IsA"Folder"then
		return
	end

const i = h.Name
	if i == "WarningDisk" then
		if h.Size.X == 10 then
			ak[h.Position] = 8

if ae.Status == "farm" then
				const j = d()
				if j - f > 1 then
					f = j
					af.Cancelled2 = true
				end
			end
		end
	elseif i == "Guiding Star" then
		b[h] = {}
		ai("guiding", ab.guiding, ae.Task1, "Cancelled", true)
	elseif i == "DustBunnyInstance" and ab.fuzzbombs and h:IsA"BasePart"then
		const j = h:WaitForChild("Plane", 2)

if j and j:IsA"BasePart"and h.Parent and ad.Get"particles1"then
			c[h] = {
				Plane = j,
			}

ah.fuzzbombs = true
			aj"fuzzbombs"
end
	end
end

const function h(i)
	if not i:IsA"BasePart"and not i:IsA"Folder"then
		return
	end

const j = i.Name
	if j == "WarningDisk" then
		if i.Size.X == 10 then
			const k = i.Position
			e(2, function()
				ak[k] = nil
			end)
		end
	elseif j == "Guiding Star" then
		b[i] = nil
	elseif j == "DustBunnyInstance" then
		c[i] = nil
	end
end

const i = workspace.Particles
ad.Add("particles1", i.ChildAdded:Connect(g))
ad.Add("particles2", i.ChildRemoved:Connect(h))
return true
end a.b0=function()local ab=a.cache.b0 if not ab then ab={c=aa()}a.cache.b0=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.d()
.Events

const ad = a.x()const ae = ad.List
const af = ad.Items

const ag = getconnections(ac.ReceiveAlert.OnClientEvent)[1].Function
local ah

const function ai(aj, ...)
if aj == "The Gummy Bee wants Gumdrops" then
		af.GummyBee = os.clock()

task.spawn(function()
			const ak = ab.Root
			const b = workspace.Toys:FindFirstChild"Gummy Bee Claimer"
const c = if b then b:FindFirstChild"Platform"else nil

if c and c:IsA"BasePart"then
				while (ak.Position - c.Position).Magnitude < 50 do
					task.wait(1)
				end
			end

af.GummyBee = nil
		end)
	end

return ah(aj, ...)
end

if ag then
	ah = hookfunction(ag, newcclosure(ai))
	ae[ag] = true
end
return true
end a.b1=function()local ab=a.cache.b1 if not ab then ab={c=aa()}a.cache.b1=ab end return ab.c end end do local function aa()a.b()

const ac = a.h().State

const ad = a.x()
const ae = ad.List
const af = ad.Items.KillTime

const ag = a.d()
.Events
const ah = getconnections(ag.ServerMonsterEvent.OnClientEvent)[1].Function
local ai
const function aj(ak, ...)
const b = ak.Action

if b == "Kill" then

const c = ak.Spawner
		const d = ak.KillTime

if c and d then
			af[c] = d
		end
	elseif b == "Damage" and ac.hide_main then
		return
	end

return ai(ak, ...)
end

if ah then
	ai = hookfunction(ah, newcclosure(aj))
	ae[ah] = true
end

return true
end a.b2=function()local ab=a.cache.b2 if not ab then ab={c=aa()}a.cache.b2=ab end return ab.c end end do local function aa()
const ab = a.f()
.Context
const ac = a.x().List

const ad = a.d()
.CameraTools.DisablePlayerMovement
local ae
const function af()
	ab.Cancelled = true
	return ae()
end

if ad then
	ae = hookfunction(ad, newcclosure(af))
	ac[ad] = true
end
return true
end a.b3=function()local ab=a.cache.b3 if not ab then ab={c=aa()}a.cache.b3=ab end return ab.c end end do local function aa()a.b()
const ac = a.g()
const ad = a.h().State
const ae = a.a()
.LocalPlayer

const af = a.f()
const ag = af.Context

const ah = a.j()
const ai = ah.FieldNames
const aj = ah.Find

const ak = a.x()const b = ak.List
const c = ak.Items

const d = a.N()
const e = ac.EnabledTasks
const f = ac.CancelTask1
const g = ac.CancelTask2

const h = c.Shower
const i = c.Meteor
const j = c.Lob
const k = c.Bubble
const l = c.CogSaw
const m = c.Flame

const n = c.CrabCoconut
const o = c.ComboCoconut
const p = c.Coconut

const q = c.Precise
const r = c.PreciseGroup

const s = c.Field
const t = workspace.ServerTime
const u = os.clock

const v = a.d()
.Events
const w = getconnections(v.LocalFX.OnClientEvent)[1].Function
local x
const y = {
	AquaWave = true,
	BeamShot = true,
	BubbleBloatCollect = true,
	CCRocket = true,
	CCRocketCrosshairs = true,
	CCRocketCrosshairsOld = true,
	DiamondDrain = true,
	EggShield = true,
	FallingCoal = true,
	FallingSnowflake = true,
	FieldRectPulses = true,
	GoldenRake = true,
	Gummyball = true,
	GummyStar = true,
	HoneyHammer = true,
	InspireStar = true,
	JellyBeanToss = true,
	KickableCoconut = true,
	KickedComboCoconut = true,
	MechsquitoShot = true,
	OrbExplode = true,
	PartyPopper = true,
	PetalShuriken = true,
	PopStar = true,
	PorcelainDipperAbility = true,
	["Precise Shot"] = true,
	RectPulse = true,
	RingPulse = true,
	ScorchingStar = true,
	SnowballThrow = true,
	SnowflakeBreeze = true,
	SpitBubble = true,
	SpotlightBeam = true,
	StarShowerGuide = true,
	StickerTokenBeam = true,
	SweepArch = true,
	WaterRipple = true,
}

const function z(A)
return ad.hide_particles and not ad.hide_particles_bl[A]
end

const function A(B, C)
if B == "FallingStar" or B == "BeesmasLightsFallingStar" then
		const D = C

if D.Target == ae and ad.showers then
			const E = u()
			h[D.Pos] = {
				Start = E,
				End = E + 2,
			}

e.showers = true
			g"showers"
end

if z"Showers"then
			return
		end
	elseif B == "PluckedPetal" then
		const D = C

if (ad.petals or ad.quest_petals) and ai[D.ZoneName] then
			local E = s[D.ZoneName]
E.Petal[D.GoalPos] = {
				End = u() + D.Duration,
				Color = D.Color,
			}

e.petals = true
			g"petals"
end

if z"Petals"then
			return
		end
	elseif B == "Lob" then
		const D = C

if D.Caught then
			j[D.Caught] = nil
		elseif ad.lobs and not D.Bounce and D.ID and D.Start and D.Goal and D.Icon then
			const E = workspace:GetServerTimeNow()
			const F = D.StartTime or E

j[D.ID] = {
				End = u() + (F + (D.FlightTime or 2) - E),
				Icon = D.Icon,
				Pos = D.Goal,
			}

e.lobs = true
			g"lobs"
end

if z"Lobs"then
			return
		end
	elseif B == "Bubble" then
		const D = C
const E = D.Action or "Spawn"

if E == "Pop" then
			k[D.ID] = nil
		elseif E == "TurnGold" then
			const F = k[D.ID]
			if F then
				F.Gold = true
			end
		elseif
			E == "Spawn"
			and (ad.bubbles or ad.pop_star or ad.face_bubbles or ad.face_gbubbles)
		then
			k[D.ID] = {
				Position = D.Pos,
				Gold = D.Gold,
				End = u() + (D.Dur or 4),
			}

e.bubbles = true
			g"bubbles"
end

if z"Bubbles"then
			return
		end
	elseif B == "CogSawProjectile" then
		const D = C

const E = {
			Start = D.Pos1,
			EndPos = D.Pos2,
			End = u() + (D.EndTime - t.Value),
		}

l[E] = true
		const F = af.Task1

if af.Status == "farm" and F and F.Name == "rbc" then
			ag.Cancelled2 = true
		end
	elseif B == "FallingCoconut" then
		const D = C
const E = D.Radius

if D.Target == ae or D.Combo then
			if E == 20 then
				n[D.Pos] = {
					Start = u(),
					End = u() + D.FallDuration,
				}

if af.Status == "farm" then
					ag.Cancelled2 = true
				end
			elseif E == 13 and D.Friendly then
				if D.Points and ad.combo then
					o[D.Pos] = {
						End = u() + D.Dur,
						Points = D.Points,
					}

e.combo = true
					if ad.combo_field then
						e.combococonutfield = true
						f"combococonutfield"
else
						g"combo"
end
				elseif ad.coconuts or ad.convert_coconut_stand then
					p[D.Pos] = {
						Start = u(),
						End = u() + D.Dur,
					}

e.coconuts = true
					g"coconuts"
end
			end
		end

if E ~= 20 and z(D.Combo and "Combo Coconuts" or "Coconuts") then
			return
		end
	elseif B == "PrecisionPopUp" then
		const D = C

if D.Player ~= ae or z"Precise Targets"then
			return
		end
	elseif B == "LocalTargetPracticeBeam" then
		const D = C
const E = D.Action

if E == "Make" then
			if
				D.Player == ae
				and (
					ad.precise
					or ad.precise_mark
					or ad.convert_precise_stand
					or ad.xflame
				)
			then
				local F = D.Pos
				local G = aj(F)

if G then
					local H = D.ID
					r[H] = D.FEID

q[H] = {
						Field = G,
						Position = F,
						End = u() + 2.5,
						Mark = D.Mark,
					}

e.precise = true
					e.preciseavoid = true
					e.precisemaintain = true
					g"preciseavoid"
end
			end

if D.Player ~= ae or z"Precise Targets"then
				return
			end
		elseif E == "Touch" then
			const F = q[D.ID]
			if F then
				F.Touched = true
			end

if z"Precise Targets"then
				return
			end
		elseif E == "TurnPurple" and z"Precise Targets"then
			return
		end
	elseif B == "LocalFlames" then
		const D = C

if D.PID == ae.UserId and (ad.flames or ad.scorching or ad.face_fires) then
			const E = D.P
			const F = m[E]
			const G = u() + math.min(D.T, 12)

if not F then
				m[E] = {
					Active = true,
					Position = E,

Dark = D.D,
					End = G,
				}

e.flames = true
				if ad.scorching then
					g"xflame"
end
				g"flames"
else
				F.Active = true
				F.Dark = D.D
				F.End = G
			end
		end

if z"Flames"then
			return
		end
	elseif B == "PuffshroomSporeThrow" and ad.puffs_enabled then
		const D = C
const E, F = D.Start, D.End

for G, H in c.Puffshroom do
			if H.Pos.X ~= E.X or H.Pos.Z ~= E.Z then
				continue
			end

const I = aj(F)
			if I and d.IsAllowed(H) and d.IsFieldAllowed(I) then

const J = math.pow((F - E).Magnitude, 0.7) / 6 + 0.2

c.PuffshroomSpore[F] = {
					End = u() + J,
					Field = I,
				}

e.puffshrooms = true
				f"puffshrooms"
end

break
		end
	elseif B == "MythicMeteor" then
		const D = C
if ad.showers and typeof(D.Pos) == "Vector3" then
			const E = u()
			const F = if type(D.Delay) == "number" then D.Delay else 2.5
			const G = if type(D.Dur) == "number" then D.Dur else 0.8
			const H = E + F + G

i[D.Pos] = {
				Start = E,
				Impact = H,
				End = H + 0.35,
				Radius = if type(D.Radius) == "number" then D.Radius else 4,
				Rank = D.Rank,
			}

e.showers = true
			g"showers"
end
	elseif B == "Triangulate" then

if z"Triangulate"then
			return
		end
	elseif B == "StarSaw" then
		if z"Star Saw"then
			return
		end
	elseif y[B] and ad.hide_particles then
		return
	end

return x(B, C)
end

if w then
	x = hookfunction(w, newcclosure(A))
	b[w] = true
end
return true
end a.b4=function()local ab=a.cache.b4 if not ab then ab={c=aa()}a.cache.b4=ab end return ab.c end end do local function aa()a.b()

const ac = a.h().State

const ad = a.j()
.Find
const ae = a.S()

const af = a.R()
const ag = a.a5()

const ah = a.x()const ai = ah.List
const aj = ah.Items

const ak = aj.Field
const b = aj.TokensIdMap

const c= {}
for d, e in { af, ag.Ability, ag.Loot, ag.Treats } do
	for f, g in e do
		c[`rbxassetid://{g.Icon}`] = g.Name
		c[`http://www.roblox.com/asset/?id={g.Icon}`] = g.Name
	end
end

const d= {}
for e, f in ae do
	d[f] = true
end

const e= {}
const f = a.a()
.ReplicatedStorage

const function g(h)
	if not h then
		return
	end
	for i, j in h:GetDescendants() do
		if j:IsA"Decal"then
			e[j.Texture] = true
		elseif j:IsA"ImageLabel"then
			e[j.Image] = true
		end
	end
end

g(f.EggTypes)

const h = f:FindFirstChild"Beequips"const i = h and h:FindFirstChild"BeequipTypes"
g(i and i:FindFirstChild"Icons")
g(f:FindFirstChild"Collectibles")

const j= {
	["rbxassetid://1629649299"] = "Focus",
	["rbxassetid://1472256444"] = "Baby Love",
	["rbxassetid://4097473201"] = "Dark Heat",
	["http://www.roblox.com/asset/?id=253828517"] = "Melody",
	["http://www.roblox.com/asset/?id=4528208186"] = "Flame Fuel",
	["rbxassetid://8173559749"] = "Precision",
	["rbxassetid://1442859163"] = "Red Boost",
	["rbxassetid://1442863423"] = "Blue Boost",
}

const k = "rbxassetid://1472135114"
const l = "rbxassetid://2028574353"
const m = "rbxassetid://1629547638"

const n = a.d()
.Events
const o = getconnections(n.CollectibleEvent.OnClientEvent)[1].Function
local p
const function q(r, s)
if r == "Spawn" then
		const t = s
const u, v, w, x = t.Dur, t.Pos, t.ID, t.Icon
		const y = t.Rainbow

if not u or not v or not w or not x then
			return p(r, t)
		end

const z = ad(v) or "None"
		const A = ak[z]

if A then
			local B= A.Token
			local C
local D= v

if x == k or x == l then
				B = A.TreatToken
			elseif x == m then
				B = A.TokenLink
			elseif y then
				B = A.PriorityToken
				C = A.Sticker
			elseif d[x] then
				B = A.PriorityToken
			else
				const E = j[x]
				local F = c[x]

if F and ac.priority_tokens[F] then
					B = A.PriorityToken
				elseif E then
					B = A.BuffToken
					D = { Pos = v, Name = E }
				end

if e[x] then
					C = A.ItemToken
				end
			end

B[w] = D
			if C then
				C[w] = v
			end

b[w] = {
				End = os.clock() + u,
				Bucket1 = B,
				Bucket2 = C,
			}
		end

if not ac.hide_tokens or ac.hide_honey_tokens and x ~= k then
			return p(r, t)
		end
	elseif r == "Collect" then
		const t = s
const u = t.ID
		const v = b[u]

if v then
			b[u] = nil
			v.Bucket1[u] = nil

const w = v.Bucket2
			if w then
				w[u] = nil
			end
		end
	end

if r ~= "Spawn" then
		return p(r, s)
	end
end

if o then
	p = hookfunction(o, newcclosure(q))
	ai[o] = true
end
return true
end a.b5=function()local ab=a.cache.b5 if not ab then ab={c=aa()}a.cache.b5=ab end return ab.c end end do local function aa()
const ab = a.x().Items
const ac = a.e()
const ad = a.D()

const ae = a.a()
const af = ae.LocalPlayer

const ag = {
	ab.Shower,
	ab.Meteor,
	ab.Bubble,
	ab.CrabCoconut,
	ab.ComboCoconut,
	ab.Coconut,
	ab.Lob,
	ab.PuffshroomSpore,
}

ac.Add("antiafk", af.Idled:Connect(function()
	ae.VirtualUser:ClickButton2(Vector2.new())
end))

ad.Add("items", function()
	const ah = os.clock
	const ai = task.wait
	const aj = math.min
	const ak = math.clamp

const b = ab.DupedIdMap
	const c = ab.TokensIdMap
	const d = ab.Field

const e = ab.Precise
	const f = ab.PreciseGroup
	const g = ab.PreciseCollected

const h = ab.Flame
	const i = ab.CogSaw

while true do
		const j = ah()
		local k = 1

for l, m in h do
			const n = m.End - j

if n <= 0 then
				h[l] = nil
			elseif n <= 1 then
				m.Active = false
				k = aj(k, n)
			else
				k = aj(k, n - 1)
			end
		end

for l, m in c do
			const n = m.End - j

if n <= 0 then
				c[l] = nil
				m.Bucket1[l] = nil

const o = m.Bucket2
				if o then
					o[l] = nil
				end
			else
				k = aj(k, n)
			end
		end

for l, m in e do
			const n = m.End - j

if n <= 0 then
				e[l] = nil
				f[l] = nil
				g[l] = nil
			else
				k = aj(k, n)
			end
		end

for l, m in b do
			const n = m.End - j

if n <= 0 then
				b[l] = nil
				m.Bucket[l] = nil
			else
				k = aj(k, n)
			end
		end

for l, m in ag do
			for n, o in m do
				const p = o.End - j

if p <= 0 then
					m[n] = nil
				else
					k = aj(k, p)
				end
			end
		end

for l in i do
			const m = l.End - j

if m <= 0 then
				i[l] = nil
			else
				k = aj(k, m)
			end
		end

for l, m in d do
			const n = m.Petal
			for o, p in n do
				const q = p.End - j

if q <= 0 then
					n[o] = nil
				else
					k = aj(k, q)
				end
			end
		end

ai(ak(k, 0.05, 1))
	end
end)
a.b_()
a.b0()
a.b1()
a.b2()
a.b3()
a.b4()
a.b5()

const ah = a.K()
ah()

const ai = a.U()
ai()

const aj = a.M()
aj()

const ak = a.T()
ak()

const b = a.aM()
b.Connect()
return true
end a.b6=function()local ab=a.cache.b6 if not ab then ab={c=aa()}a.cache.b6=ab end return ab.c end end do local function aa()
const ab = a.a()
.LocalPlayer
const ac = a.D()

const ad = a.h()const ae = ad.GetUpdateEvent
const af = ad.OnChange

const ag = a.Y()
const ah = ag.FormatNum
const ai = ag.FormatTime

const aj = ae"uptime"
const ak = ae"server_uptime"
const b = ae"session_honey"
const c = ae"honey_per_hour"
const d = ae"honey_last_hour"

if not aj or not ak or not b or not c or not d then
	return false
end

const e = ab.CoreStats.Honey
const f = workspace.ServerTime

const g = 3600
const h= {}
const i= {}

local j = 1
local k = 0

local l = 0
local m = e.Value

local n = 0
local o = os.clock()

ac.Add("home", function()
	while true do
		const p = os.clock()
		const q = p - o

const r = e.Value
		const s = r - m
		m = r

if s > 0 then
			k += 1
			h[k] = p
			i[k] = s
			l += s
			n += s
		end

const t = p - g
		while j <= k and h[j] <= t do
			l -= i[j]
			h[j] = nil
			i[j] = nil
			j += 1
		end

if j > k then
			j = 1
			k = 0
			l = 0
		end

aj(`Uptime: {ai(q)}`)
		ak(`Server Uptime: {ai(f.Value)}`)
		b(`Session Honey: {ah(n)}`)
		c(`Honey Per Hour: {ah(n / math.max(q, 1) * 3600)}`)
		d(`Honey Last Hour: {ah(math.max(0, l))}`)
		task.wait(1)
	end
end)

af("reset_stats", function()
	l = 0
	n = 0

o = os.clock()
	m = e.Value

table.clear(h)
	table.clear(i)

j = 1
	k = 0
end)

return true
end a.b7=function()local ab=a.cache.b7 if not ab then ab={c=aa()}a.cache.b7=ab end return ab.c end end do local function aa()a.b()

const ac = a.D()
const ad = a.g()

const ae = a.h()
const af = ae.State

const ag = a.f()
const ah = ag.Context

const ai = a.d()
const aj = ai.SecureCall

const ak = ai.LocalCollect
const b = a.a()
.ReplicatedStorage.ClickManager

const function c(d)
	ah.Cancelled = true

if type(d) == "boolean" then
		ad.Cancel("sprinklers", d, ag.Task2, "Cancelled2", true)
	end

if d and not ac.Get"autodig"then
		ac.Add("autodig", function()
			while true do
				if ag.StopDig then
					task.wait(0.1)
					continue
				end

aj(ak.Run, b)
				const e = aj(ak.GetCollectorCooldown, b)
				task.wait(e)
			end
		end)
	elseif not d then
		ac.Cancel"autodig"	end
end

ae.OnChange("autofarm", c)
c(af.autofarm)

return true
end a.b8=function()local ab=a.cache.b8 if not ab then ab={c=aa()}a.cache.b8=ab end return ab.c end end do local function aa()
const ab = a.D()
const ac = a.h().GetUpdateEvent

const ad = a.d()
.GetPlanters
const ae = a.aI()

const af = {
	ac"planter_timer1",
	ac"planter_timer2",
	ac"planter_timer3",
}

ab.Add("planter_timers", function()
	while true do
		const ag = ad()

for ah, ai in af do
			const aj = ag[ah]
			ai(if aj then ae(aj) else `Planter {ah}: 0?`)
		end

task.wait(1)
	end
end)

return true
end a.b9=function()local ab=a.cache.b9 if not ab then ab={c=aa()}a.cache.b9=ab end return ab.c end end do local function aa()const ab = a.aK()
ab()
return true
end a.ca=function()local ab=a.cache.ca if not ab then ab={c=aa()}a.cache.ca=ab end return ab.c end end do local function aa()a.b()

const ac = a.a()
.LocalPlayer
const ad = a.d()
.Events

const ae = a.h()const af = ae.State

const function ag(ah)
	if not ah then
		return
	end

const ai = ac.Honeycomb.Value
	const aj = workspace:FindFirstChild"Collectibles"	const ak = workspace.Particles
	const b = workspace.Planters
	const c = workspace.Sprouts
	const d = workspace.Toys

for e, f in workspace:GetDescendants() do
		if
			f:IsA"BasePart"
or f:IsA"Part"
or f:IsA"WedgePart"
or f:IsA"TrussPart"
or f:IsA"UnionOperation"
or f:IsA"SpawnLocation"
then
			if f.CollisionGroup == "BoostBallBarrier" then
				f:Destroy()
			else
				f.Material = Enum.Material.Plastic
				f.Reflectance = 0
			end
		elseif
			(f:IsA"Decal"or f:IsA"Texture")
			and f.Texture ~= "rbxassetid://3581259086"
			and not f:IsDescendantOf(d)
			and (not ai or not f:IsDescendantOf(ai))
			and (not aj or not f:IsDescendantOf(aj))
			and not f:IsDescendantOf(ak)
		then
			f:Destroy()
		elseif
			f.ClassName == "ParticleEmitter"
			and f.Name ~= "PuffshroomSpores"
			and not f:IsDescendantOf(ak)
			and not f:IsDescendantOf(b)
			and not f:IsDescendantOf(c)
		then
			f:Destroy()
		end
	end
end

const function ah(ai)
	if not ai then
		return
	end

for aj, ak in getconnections(ad.LocalAmuletEvent.OnClientEvent) do
		ak:Disable()
	end

for aj, ak in
		{
			"Amulets",
			"Shell Amulets",
			"Stickbug Amulets",
			"BallArrowFolder",
			"BoostBalls",
			"Campsite",
			"ClassicMinigame",
			"Cubs",
			"Faces",
			"FieldDecos",
			"Frame",
			"Frogs",
			"Goo",
			"Paths",
			"Invisible Walls",
			"Leaderboards",
			"Territories",
			"TheGamesEvent",
			"TheGames_WideBanners",
			"Bee Bear Hive",
			"Noob Bear",
			"OnettNPC",
			"Pro Bear",
			"Top Bear",
			"BuckoAtHQ",
			"RileyAtHQ",
			"Honey",
			"Lion",
		}
	do
		const b = workspace:FindFirstChild(ak)
		if b then
			b:Destroy()
		end
	end

const aj = workspace:FindFirstChild"Map"
const ak = if aj then aj:FindFirstChild"Fences"else nil

if ak then
		ak:Destroy()
	end

const b = workspace:FindFirstChild"HiveDeco"
const c = if b then b:FindFirstChild"HiveModels"else nil

if c then
		c:Destroy()
	end

const d = workspace:FindFirstChild"HivePlatforms"
if d then
		for e, f in d:GetChildren() do
			for g, h in f:GetChildren() do
				if h.Name == "Platform" and h:IsA"Part"then
					h.CanCollide = false
				elseif h.Name ~= "Hive" and h.Name ~= "PlayerRef" then
					h:Destroy()
				end
			end
		end
	end

const e = workspace:FindFirstChild"Decorations"
if e then
		const f = e:FindFirstChild"Misc"
if f then
			for g, h in f:GetChildren() do
				if
					string.find(h.Name, "Blue Flower", 1, true)
					or h.Name == "Bamboo"
					or h.Name == "Bush"
					or h.Name == "Mushroom"
				then
					h:Destroy()
				end
			end
		end

for g, h in
			{
				"35ZoneCave",
				"BubbleWandChimney",
				"TreatBooth",
				"Coconut Field",
				"Pepper Patch",
				"Pine Tree",
				"SpiderCave",
				"Petal Shop",
				"JumpGames",
				"PEggMaze",
			}
		do
			const i = e:FindFirstChild(h)
			if i then
				i:Destroy()
			end
		end

for g, h in e:GetChildren() do
			const i = h.Name
			if
				i == "ShopWord"
				or string.find(i, "Dandelion", 1, true)
				or string.find(i, "Clover", 1, true)
				or string.find(i, "Rose", 1, true)
				or string.find(i, "Sign", 1, true)
				or string.find(i, "Glider", 1, true)
			then
				h:Destroy()
			end
		end
	end

for f, g in workspace:GetChildren() do
		if g:IsA"Part"and g.CollisionGroup == "BoostBallBarrier" then
			g:Destroy()
		end
	end
end

ae.OnChange("hide_textures", ag)
ag(af.hide_textures)

ae.OnChange("hide_decorations", ah)
ah(af.hide_decorations)
return nil
end a.cb=function()local ab=a.cache.cb if not ab then ab={c=aa()}a.cache.cb=ab end return ab.c end end do local function aa()
const ab = a.aR()
ab()
return true
end a.cc=function()local ab=a.cache.cc if not ab then ab={c=aa()}a.cache.cc=ab end return ab.c end end do local function aa()

const ab = 60

const ac = 2
const ad= { "▁", "▂", "▃", "▄", "▅", "▆", "▇", "█" }

const function ae()
return { Minutes = {}, Honey = 0, Boost = false, Since = nil }
end

const function af(ag, ah, ai, aj)
const ak = ag.Since or ah
	ag.Since = ak
	ag.Honey += math.max(ai, 0)
	ag.Boost = ag.Boost or aj
	if ah - ak < 60 then
		return false
	end

const b = math.min(math.floor((ah - ak) / 60), ab)
	for c = 1, b do
		table.insert(ag.Minutes, { Honey = ag.Honey / b, Boost = ag.Boost })
		if #ag.Minutes > ab then
			table.remove(ag.Minutes, 1)
		end
	end
	ag.Honey, ag.Boost = 0, false
	ag.Since = ah - (ah - ak) % 60
	return true
end

const function ag(ah, ai)
local aj, ak = 0, 0
	for b = math.max(ai - ac, 1), math.min(ai + ac, #ah) do
		aj += ah[b].Honey
		ak += 1
	end
	return aj / ak
end

const function ah(ai, aj)
const ak = ai.Minutes
	const b = ab / aj
	const c= {}
	local d = 0
	for e = 1, aj do
		const f = #ak - math.floor((aj - e) * b)
		const g = #ak - math.floor((aj - e + 1) * b) + 1
		if f < 1 then
			continue
		end
		local h, i, j = 0, 0, false
		for k = math.max(g, 1), f do
			h += ag(ak, k)
			i += 1
			j = j or ak[k].Boost
		end
		const k = h / math.max(i, 1)
		d = math.max(d, k)
		table.insert(c, { Height = k, Boost = j })
	end
	for e, f in c do
		f.Height = if d > 0 then f.Height / d else 0
	end
	return c
end

const function ai(aj, ak)
const b= {}
	for c = ak, 1, -1 do
		local d = ""
		for e, f in aj do

const g = if f.Height > 0 then math.max(math.round(f.Height * ak * #ad), 1) else 0
			const h = g - (c - 1) * #ad
			d ..= if h <= 0 then " " else ad[math.min(h, #ad)]
		end
		table.insert(b, d)
	end
	return table.concat(b, "\n")
end

const function aj(ak)
const b = ak.Minutes
	local c, d = 0, 0
	for e, f in b do
		c = math.max(c, ag(b, e))
		d += f.Honey
	end
	return c, if #b > 0 then d / #b * 60 else 0
end

return { New = ae, Add = af, Bars = ah, Text = ai, Summary = aj }
end a.cd=function()local ab=a.cache.cd if not ab then ab={c=aa()}a.cache.cd=ab end return ab.c end end do local function aa()

const ab = a.cd()
return ab.New()
end a.ce=function()local ab=a.cache.ce if not ab then ab={c=aa()}a.cache.ce=ab end return ab.c end end do local function aa()

const ab = a.f()
const ac = a.h().State
const ad = a.D()
const ae = a.a()
const af = ae.HttpService

const ag = a.ab()
const ah = a.ac()
const ai = a.ad().GetUrl
const aj = a.Y().FormatNum
const ak = a.cd()
const b = a.ce()

const c = request or http_request
const d, e = 30, 5
const f = 3
local g = -math.huge

const function h()
const i = ac.webhook_graph_url
	return if i ~= "" then i else ac.webhook_url
end

const function i(j, k, l)
	const m = ab.Notify
	if m then
		m(j, k, { Type = if l then "success" else "error" })
	end
end

const function j(k)
const l, m = ak.Summary(b)
	const n = ah.Graph{
		Graph = ak.Text(ak.Bars(b, d), e),
		Minutes = #b.Minutes,
		Best = aj(l),
		Hour = aj(m),
		Timestamp = DateTime.now():ToIsoDate(),
		Icon = ai"icon.png",
		Test = k,
	}
return ag.Send(c, h(), af:JSONEncode(n))
end

const function k()
	ad.Cancel"webhook_graph"
if not ab.Active or not ab.Notify or not ac.webhook_graph then
		return
	elseif not ag.ValidateUrl(h()) then
		i("Graph", "Enter a valid Discord webhook URL, here or above.", false)
		return
	end

ad.Add("webhook_graph", function()
		local l = 0
		while ab.Active and ac.webhook_graph do
			task.wait(math.clamp(ac.webhook_graph_interval, 10, 120) * 60)
			if not ab.Active or not ac.webhook_graph then
				break
			end
			const m, n = j(false)
			l = if m then 0 else l + 1
			const o = ab.Console
			if not m and o then
				o.Warn("Graph:", n)
			end
			if l >= f then
				i("Graph paused", "Three requests failed. Check the URL and turn it on again.", false)
				return
			end
		end
	end)
end

const function l()
	if not ab.Active or ad.Get"webhook_graph_test"then
		return
	elseif os.clock() - g < 5 then
		i("Graph", "Please wait before sending another test.", false)
		return
	end
	g = os.clock()
	ad.Add("webhook_graph_test", function()
		const m, n = j(true)
		if ab.Active then
			i("Graph test", if m then "Test graph sent." else n or "Webhook request failed.", m)
		end
	end)
end

return { Refresh = k, Test = l }
end a.cf=function()local ab=a.cache.cf if not ab then ab={c=aa()}a.cache.cf=ab end return ab.c end end do local function aa()

const ab = a.D()
const ac = a.f()
const ad = a.h()
const ae = a.cd()
const af = a.ce()
const ag = a.a()
.LocalPlayer
const ah = a.cf()

const ai = 2

ab.Add("honey_graph", function()
	const aj = ag.CoreStats.Honey
	local ak = aj.Value
	while ac.Active do
		const b = aj.Value

ae.Add(af, os.clock(), math.max(b - ak, 0), false)
		ak = b
		task.wait(ai)
	end
end)

ah.Refresh()
ad.OnChange("webhook_graph", ah.Refresh)
ad.OnChange("webhook_graph_url", ah.Refresh)
ad.OnChange("webhook_graph_interval", ah.Refresh)
ad.OnChange("webhook_graph_test", ah.Test)
return true
end a.cg=function()local ab=a.cache.cg if not ab then ab={c=aa()}a.cache.cg=ab end return ab.c end end do local function aa()a.b()
const ac = a.g()

const ad = a.h().State

const ae = a.f()
const af = ae.Context

const ag = a.x().Items
const ah = ag.Sprout

const ai = a.a()
const aj = ai.Lighting
const ak = ai.RunService
const b = ai.LocalPlayer
const c = ai.WaitWhile

const d = a.d()
const e = d.IsMobReady
const f = d.Cache

const g = a.j()
const h = g.Find
const i = g.Set

const j = a.aB()
const k = a.aA().Pathfind

const l = a.aD().Farm
const m = a.h()

local n = 0

const function o()
	const p = m.GetUpdateEvent"sprouts_left"
if p then
		p(`Amount Left: {n}`)
	end
end

m.OnChange("sprouts_amount", function(p)
	if type(p) == "number" and p >= 0 and p % 1 == 0 then
		n = p
		o()

if p > 0 and ad.sprouts_plant then
			ac.EnabledTasks.sprouts = true
		end
	end
end)

const function p()
	local q = 0
	for r in ah do
		q += 1
	end
	return q
end

const function q(r)
for s, t in ah do
		if t.Field == r then
			return true
		end
	end
	return false
end

const function r(s, t, u)
i(t.Field, true)

while s.Parent and ak.Heartbeat:Wait() and not af.Cancelled do
		l()
	end

if af.Cancelled then
		return false
	end

ag.SproutLooting = true
	af.Priority = 0

const v = ag.Field[t.Field]
local w = os.clock()
	local x, y

const z= {
		NoFarm = true,
	}

while not af.Cancelled and os.clock() - w < 20 and ak.Heartbeat:Wait() do
		if ae.Humanoid.Health == 0 then
			af.Cancelled = nil
			b.CharacterAdded:Wait()
			task.wait(1)
			continue
		end

if not u or ad.sprouts_collect then
			const A = next(v.Sticker) ~= nil or next(v.ItemToken) ~= nil
			z.SkipFlower = A

z.LootOnly = A
			z.IgnorePrioBuff = A
			z.IgnoreTokenLink = A

if A then
				x = os.clock()
			elseif x and os.clock() - x > 3 then
				break
			end

l(z)
		end

if y then
			for A, B in ah do
				if B.Field == t.Field then
					ag.SproutLooting = nil
					ag.SproutCurrent = A

const C = ae.Console
C.Status(nil, "Farming", B.RarityName, "Sprout in", B.Field)
					return r(A, B, true)
				end
			end
		end

if
			ad.sprouts_plant
			and ad.field == t.Field
			and n > 0
			and (t.Field ~= "Stump Field" or not e"StumpSnail")
			and (t.Field ~= "Coconut Field" or not e"CoconutCrab")
			and (t.Field ~= "Mountain Top Field" or not ag.Mondo)
			and (not ad.sprouts_plant_day and not ad.sprouts_plant_night or ad.sprouts_plant_night and (aj.ClockTime >= 19 or aj.ClockTime <= 5) or ad.sprouts_plant_day and aj.ClockTime < 19 and aj.ClockTime > 5)
			and not q(t.Field)
		then
			const A = f()
			const B = A.PlayerActiveTimes["Magic Bean"]
			const C = A.Eggs.MagicBean

if C and C > 0 and (not B or workspace:GetServerTimeNow() - B > 5) then
				n -= 1
				o()

d.Event.PlayerActivesCommand{
					Name = "Magic Bean",
				}

const D = ae.Console
D.Log("Planting sprout in", t.Field)

w = os.clock()
				x = nil
				y = true
			end
		end
	end

ag.SproutLooting = nil
	return true
end

const function s()
const t = f()
	const u = t.Eggs.MagicBean
	local v = p()

if u and u > 0 then
		const w = ae.Console
w.Status(nil, "Planting sprout in", ad.field)
		i(ad.field)

if h(ae.Root.Position) ~= ad.field then
			if not j.GummyLeave() then
				return false
			end

if not k(ae.FieldPosition, ad.field) then
				return false
			end
		end

const x = t.PlayerActiveTimes["Magic Bean"]
		if x and workspace:GetServerTimeNow() - x < 5 then
			c(function()
				return not af.Cancelled and p() <= v
			end, 5)

if af.Cancelled then
				return false
			end

if p() > v then
				return true
			end
		end

n -= 1
		o()

d.Event.PlayerActivesCommand{
			Name = "Magic Bean",
		}

c(function()
			return not af.Cancelled and p() <= v
		end, 5)

if af.Cancelled then
			return false
		end

if p() > v then
			return true
		end
	end

return true
end

const function t()
local u
	local v, w
	const x = ae.Root.Position

for y, z in ah do
		const A = z.Field
		const B = z.Rarity

if
			(
				A == ad.field
				or ad.sprouts_enabled and not ad.sprouts_rarity_bl[z.RarityName]
			)
			and not (
				A ~= ad.field and ad.sprouts_fields_bl[A]
				or A == "Stump Field" and e"StumpSnail"
or A == "Coconut Field" and e"CoconutCrab"
or A == "Mountain Top Field" and ag.Mondo
			)
		then
			const C = z.Pos
			const D = C.X - x.X
			const E = C.Z - x.Z
			const F = D * D + E * E

if
				not v
				or not w
				or B > v.Rarity
				or B == v.Rarity and F < w
			then
				u = y
				v = z
				w = F
			end
		end
	end

return u, v
end

ac.Add("sprouts", function(u)
	if not next(ah) and not (ad.sprouts_plant and n > 0) then
		ac.EnabledTasks.sprouts = nil
		return true
	end

local v = ag.SproutCurrent
	local w = if v then ah[v] else nil
	const x = w == nil

if not w then
		v, w = t()
		ag.SproutCurrent = v
	end

if v and w then
		if x then

const y = ae.Console
y.Status(nil, "Farming", w.RarityName, "Sprout in", w.Field)
		end

return r(v, w)
	end

if
		ad.sprouts_plant
		and n > 0
		and (ad.field ~= "Stump Field" or not e"StumpSnail")
		and (ad.field ~= "Coconut Field" or not e"CoconutCrab")
		and (ad.field ~= "Mountain Top Field" or not ag.Mondo)
		and (
			not ad.sprouts_plant_day and not ad.sprouts_plant_night
			or ad.sprouts_plant_night and (aj.ClockTime >= 19 or aj.ClockTime <= 5)
			or ad.sprouts_plant_day and aj.ClockTime < 19 and aj.ClockTime > 5
		)
	then
		return s()
	end

return true
end)
return nil
end a.ch=function()local ab=a.cache.ch if not ab then ab={c=aa()}a.cache.ch=ab end return ab.c end end do local function aa()a.b()

const ac = a.g()

const ad = a.f()
const ae = ad.Context

const af = a.h().State
const ag = a.a()
.RunService

const ah = a.y()
const ai = a.N()

const aj = a.j()
.Set
const ak = a.aD().Farm

const b = a.x().Items
const c = b.Puffshroom
const d = b.PuffshroomSpore

const function e(f)	const g = ad.Root.Position
	const h = f.X - g.X
	const i = f.Z - g.Z
	return h * h + i * i
end

const function f(g, h)	if g.Rarity ~= h.Rarity then
		return g.Rarity > h.Rarity
	end

const i = ai.IsPriorityField(g.Field)
	const j = ai.IsPriorityField(h.Field)

if i ~= j then
		return i
	end

if af.puffs_high_lvl_priority and g.Level ~= h.Level then
		return g.Level > h.Level
	end

return e(g.Pos) < e(h.Pos)
end

const function g()
local h
	local i

for j, k in c do
		if ai.IsAllowed(k) and (not i or f(k, i)) then
			h = j
			i = k
		end
	end

return h, i
end

const function h()
local i
local j

for k, l in d do
		const m = e(k)

if (not j or m < j) and ai.IsFieldAllowed(l.Field) then
			i = l.Field
			j = m
		end
	end

return i
end

const function i(j)
	const k= {
		Origin = j.Pos,
		SkipFlower = true,

NoFarm = true,
		LootOnly = true,
		IgnorePrioBuff = true,
		IgnoreTokenLink = true,
	}

const l = b.Field[j.Field]
local m = os.clock() + 4
	local n

while not ae.Cancelled and os.clock() < m and ag.Heartbeat:Wait() do
		const o = next(l.Sticker) ~= nil
		k.Range = if o then nil else 25

if o or next(l.ItemToken) then
			n = os.clock()
		elseif n and os.clock() - n > 3 then
			break
		end

ak(k)
	end
end

const function j(k, l)
	const m = ad.Console
m.Status(nil, `Farming lvl {l.Level} {string.lower(l.RarityName)} puffshroom in {l.Field}`)
	aj(l.Field, true)

const n= {
		OneSprinkler = true,
		Origin = l.Pos,
		Range = 25,
	}

while k.Parent and not ae.Cancelled and ag.Heartbeat:Wait() do
		ak(n)
	end

if ae.Cancelled then
		return
	end

b.PuffshroomLooting = true
	i(l)
	b.PuffshroomLooting = nil
end

ac.Add("puffshrooms", function()
	if not next(c) and not next(d) then
		ac.EnabledTasks.puffshrooms = nil
		return true
	end

if af.quest_enabled and af.quest_puffs then
		ah.Refresh()
	end

local k = b.PuffshroomCurrent
	local l = if k then c[k] else nil

if not l then
		k, l = g()
		b.PuffshroomCurrent = k
	end

if k and l then
		j(k, l)
		return false
	end

const m = h()

if m then
		aj(m, true)
		return "farm"
	end

return true
end)
return nil
end a.ci=function()local ab=a.cache.ci if not ab then ab={c=aa()}a.cache.ci=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.x().Items
const af = a.d()
.GetBuffInfo

ab.Add("interrupt", function(ag)
	const ah = ac.FarmingField
	const ai = ac.Root

if not ah or (ai.Position - ah.Position).Magnitude > 200 then
		return true
	end

if
		ad.scorching and (ae.Scorching and ae.Scorching >= 26 or af"Scorching Star Aura")
		or ad.pop_star and af"Pop Star Aura"		or ad.gummy_star and af"Gummy Star Aura"
then
		ag.Passive = true
		return true
	end

return true
end)

ab.EnabledTasks.interrupt = ad.scorching or ad.pop_star or ad.gummy_star or nil
return nil
end a.cj=function()local ab=a.cache.cj if not ab then ab={c=aa()}a.cache.cj=ab end return ab.c end end do local function aa()

const ab= {
	Blue = {
		{ Name = "Comforting", Minimum = 18 },
		{ Name = "Motivating", Minimum = 18 },
		{ Name = "Satisfying", Minimum = 18 },
		{ Name = "Refreshing", Minimum = 15 },
		{ Name = "Invigorating", Minimum = 10 },
	},
	Red = {
		{ Name = "Invigorating", Minimum = 18 },
		{ Name = "Refreshing", Minimum = 18 },
		{ Name = "Motivating", Minimum = 18 },
		{ Name = "Satisfying", Minimum = 15 },
		{ Name = "Comforting", Minimum = 10 },
	},
	White = {
		{ Name = "Satisfying", Minimum = 18 },
		{ Name = "Motivating", Minimum = 18 },
		{ Name = "Refreshing", Minimum = 18 },
		{ Name = "Comforting", Minimum = 15 },
		{ Name = "Invigorating", Minimum = 10 },
	},
}

return ab
end a.ck=function()local ab=a.cache.ck if not ab then ab={c=aa()}a.cache.ck=ab end return ab.c end end do local function aa()a.b()

const ac = a.j()
const ad = a.d()
.GetPlanters

const ae = a.h()const af = ae.State
const ag = ae.Values

const ah = a.af()
const ai = ah.State

const aj = a.aE()
const ak = a.aF()

const b = a.ae()
const c = a.bx()

const function d()
if not next(af.planters_nectar_allowed_planters) then
		return "You must select at least one planter"
	end

if not af.planters_nectar_harvest_at_percentage and not af.planters_nectar_harvest_after_time then
		return "You must select a harvest condition"
	end

for e, f in c do
		if ag[`planters_nectar_{string.lower(f)}`] then
			return nil
		end
	end

return "You must select at least one nectar type"
end

const function e(f)
const g = {
		AtPercentage = af.planters_nectar_harvest_at_percentage,
		Percentage = af.planters_nectar_harvest_at,
		AfterTime = af.planters_nectar_harvest_after_time,
		Hours = af.planters_nectar_time_to_harvest,
		IgnoreSmoking = af.planters_nectar_ignore_smoking,
	}

for h, i in f do
		if
			aj.CanHarvest(i, g)
			and aj.IsGrown(i, g)
			and aj.Harvest(i)
		then
			return true
		end
	end

return false
end

const function f()
const g= {}

for h, i in c do

const j = `planters_nectar_{string.lower(i)}`
		if not ag[j] then continue end

local k = 0
		for l, m in ad() do
			const n = ac.Find(m.Pos)

if n and ah.GetNectar(n) == i then
				k += 1
			end
		end

const l = ah.GetNectarHours(i)
		const m = l < (ag[j .. "_min"] )

if k == 0 or k == 1 and m then
			table.insert(g, {
				Name = i,
				Hours = l,
				Low = m,
				Priority = ag[j .. "_p"] ,
			})
		end
	end

table.sort(g, function(h, i)
		if h.Low ~= i.Low then
			return h.Low
		elseif h.Low and h.Priority ~= i.Priority then
			return h.Priority < i.Priority
		end

return h.Hours < i.Hours
	end)

const h = ah.GetAvailable(af.planters_nectar_allowed_planters)

for i, j in g do
		const k = j.Name
		const l = {}

for m, n in b[k] or {} do
			if
				not af.planters_nectar_fields_bl[n]
				and (af.planters_nectar_ignore_field_degradation or ai.LastFields[k] ~= n)
			then
				table.insert(l, n)
			end
		end

const m, n = ah.FindBest(h, l, k)
		if m and n then
			return m, n, k
		end
	end

return nil, nil, nil
end

const function g()
while ak.CanPlant() do
		const h, i, j = f()
		if not h or not i then
			break
		end

if not ak.Plant(h, i, j) then
			return false
		end
	end

return true
end

return {
	Check = d,
	Harvest = e,
	Plant = g,
}
end a.cl=function()local ab=a.cache.cl if not ab then ab={c=aa()}a.cache.cl=ab end return ab.c end end do local function aa()a.b()

const ac = a.h().Values

const ad = a.af()
const ae = ad.State

const af = a.aE()
const ag = a.aF()

const ah = 5
local ai

const function aj(ak, b)
const c = ac[`planters_cycles_cycle{ak}_planter{b}`]
	return if type(c) == "string" and c ~= "None" then c else nil
end

const function ak(b)
for c = 1, 3 do
		if aj(b, c) then
			return true
		end
	end

return false
end

const function b(c)
local d = c

for e = 1, ah do
		d = d % ah + 1

if ak(d) then
			return d
		end
	end

return nil
end

const function c(d, e)
const f = af.GetConfig(`planters_cycles_cycle{d}_`)

if f.AfterTime and os.time() - (ae.CycleStarted or 0) > f.Hours * 3600 then
		return true
	elseif not f.AtPercentage then
		return false
	end

for g, h in e do
		if h.GrowthPercent * 100 < f.Percentage then
			return false
		end
	end

return true
end

const function d()
if not b(0) then
		return "You must select at least one planter"
	end

for e = 1, ah do
		const f = af.GetConfig(`planters_cycles_cycle{e}_`)

if ak(e) and not f.AtPercentage and not f.AfterTime then
			return `You must select a harvest condition for cycle {e}`
		end
	end

return nil
end

const function e(f)
const g = ae.Cycle
	const h = if g and ak(g) then g else nil

const i = not h or c(h, f)
	ai = if i then b(g or 0) else h

const j = h or ai
	if not i or not j then
		return false
	end

const k = af.GetConfig(`planters_cycles_cycle{j}_`)
	for l, m in f do
		if
			af.CanHarvest(m, k)
			and (h or af.IsGrown(m, k))
			and af.Harvest(m)
		then
			return true
		end
	end

return false
end

const function f()
const g = ai
	if not g then
		return true
	end

for h = 1, 3 do
		if not ag.CanPlant() then
			break
		end

const i = aj(g, h)
		const j = ac[`planters_cycles_cycle{g}_field{h}`]

if not i or type(j) ~= "string" then
			continue
		end

const k, l = ad.FindSpecific(i, j)
		if not k or not l then
			continue
		end

if not ag.Plant(k, l, `Cycle {g}`) then
			return false
		end

ae.Cycle = g
		ae.CycleStarted = os.time()
		ad.SaveState()
	end

return true
end

return {
	Check = d,
	Harvest = e,
	Plant = f,
}
end a.cm=function()local ab=a.cache.cm if not ab then ab={c=aa()}a.cache.cm=ab end return ab.c end end do local function aa()a.b()

const ac = a.h().Values

const ad = a.af()
const ae = ad.State

const af = a.aE()
const ag = a.aF()

const function ah()
local ai, aj = false, false

for ak = 1, 3 do
		const b = `planters_manual_planter{ak}_`
		aj = aj or ac[b .. "plant"] == true

if ac[b .. "harvest"] then
			const c = af.GetConfig(b)
			if not c.AtPercentage and not c.AfterTime then
				return `You must select a harvest condition for planter {ak}`
			end
			ai = true
		end
	end

if not ai then
		return "You must enable at least one planter to harvest"
	elseif not aj then
		return "You must enable at least one planter to plant"
	end
	return nil
end

const function ai(aj)
for ak = 1, 3 do
		const b = `planters_manual_planter{ak}_`
		if not ac[b .. "harvest"] then
			continue
		end

const c = ac[b .. "planter"]
		const d = af.GetConfig(b)

for e, f in aj do
			if
				af.GetName(f) == c
				and af.CanHarvest(f, d)
				and af.IsGrown(f, d)
				and af.Harvest(f)
			then
				return true
			end
		end
	end

return false
end

const function aj()
for ak = 1, 3 do
		if not ag.CanPlant() then
			break
		end

const b = `planters_manual_planter{ak}_`
		const c = ac[b .. "planter"]

if not ac[b .. "plant"] or type(c) ~= "string" then
			continue
		end

const d= {}
		for e = 1, 4 do
			const f = ac[`{b}field{e}`]
			if type(f) == "string" and f ~= "None" then
				table.insert(d, f)
			end
		end

const e = ae.LastFields[c]
		const f = if e then table.find(d, e) else nil

const g = d[(f or 0) + 1] or d[1]
		if not g then continue end

const h, i = ad.FindSpecific(c, g)
		if h and i and not ag.Plant(h, i) then
			return false
		end
	end

return true
end

return {
	Check = ah,
	Harvest = ai,
	Plant = aj,
}
end a.cn=function()local ab=a.cache.cn if not ab then ab={c=aa()}a.cache.cn=ab end return ab.c end end do local function aa()a.b()

const ac = a.g()

const ad = a.f()
const ae = ad.Context

const af = a.h()
const ag = af.State

const ah = a.d()
.GetPlanters
const ai = a.af().RetryAt

const aj = a.y()
const ak = a.aH()

const b = a.bx()
const c = a.ck()

const d= {
	Nectar = a.cl(),
	Cycles = a.cm(),
	Manual = a.cn(),
}

const e = 1
local f = 0

const function g(h, i, j)
	af.Set(h, false)
	const k = ad.Notify
k(i, j)
end

ac.Add("planters", function()
	if os.clock() < f then
		return true
	end

const h = if ag.planters_enabled then d[ag.planters_method] else nil
	const i = ag.quest_enabled and ag.quest_planters

const j = if h then h.Check() else nil

if j then
		g("planters_enabled", "Auto Planters", j)
		return false
	end

if i and not next(ag.quest_allowed_planters) then
		g("quest_planters", "Auto Quest Planters", "You must select at least one planter")
		return false
	end

local k= {}
	if i then
		aj.Refresh()
		k = aj.State.Planters
	end

if ak.Harvest(k) then
		return false
	end

if h then
		const l= {}
		for m, n in ah() do
			if not ak.IsForQuests(n, k) then
				table.insert(l, n)
			end
		end

if h.Harvest(l) then
			return false
		end
	end

if not ak.Plant(k) or h and not h.Plant() or ae.Cancelled then
		return false
	end

f = os.clock() + e
	return true
end, nil, { "Passive" })

const function h()
	f = 0
	table.clear(ai)

const i = ag.planters_enabled
	const j = ag.planters_method

const k = j == "Nectar" and ag.planters_nectar_farm_field
		or j == "Manual" and ag.planters_manual_farm_field

const l = ad.Task1
	ac.Cancel("planters", i or ag.quest_planters, l, "Cancelled", true)
	ac.Cancel("planter_field", i and k, l, "Cancelled", true)
end

af.OnChange("quest_planters", h)
af.OnChange("quest_allowed_planters", h)

for i in af.Defaults do
	if
		i == "planters_enabled"
		or i == "planters_method"
		or i:find"planters_manual_"
or i:find"planters_cycles_"
or i:find"planters_nectar_"
then
		af.OnChange(i, h)
	end
end

af.OnChange("planters_nectar_preset", function(i, j, k)
	if not k then
		const l = if type(i) == "string" then c[i] else nil

if l then
			for m, n in l do
				const o = `planters_nectar_{string.lower(n.Name)}`
				af.Set(o, true, true)
				af.Set(o .. "_p", m, true)
				af.Set(o .. "_min", n.Minimum, true)
			end
		end
	end

h()
end)

const function i(j, k, l)
	if not l then
		af.Set("planters_nectar_preset", "Custom", true)
	end

h()
end

for j, k in b do
	const l = `planters_nectar_{string.lower(k)}`
	af.OnChange(l, i)
	af.OnChange(l .. "_p", i)
	af.OnChange(l .. "_min", i)
end

h()
return nil
end a.co=function()local ab=a.cache.co if not ab then ab={c=aa()}a.cache.co=ab end return ab.c end end do local function aa()a.b()

const ac = a.g()

const ad = a.f()
const ae = ad.Context

const af = a.h()
const ag = af.State

const ah = a.a()
const ai = ah.LocalPlayer
const aj = ah.WaitWhile

const ak = a.d()
const b = a.aB().Move
const c = a.A().Dialog

const d = 1
const e = 60

local f = 0
const g= {}

const h= {
	["Panda Bear"] = { Bees = 5 },
	["Science Bear"] = { Bees = 10 },
	["Dapper Bear"] = { Bees = 10, Gate = "Dapper Shop" },
	["Polar Bear"] = { Bees = 15 },
	["Honey Bee"] = { Bees = 15 },
	["Riley Bee"] = { Bees = 15, Gate = "Red HQ" },
	["Bucko Bee"] = { Gate = "Blue HQ" },
	Onett = { Bees = 30 },
	["Spirit Bear"] = { Bees = 35 },
}

const function i(j, k)
const l = h[j]
	if not l then
		return true
	end

if l.Bees and ad.Bees < l.Bees then
		return false
	end

return not l.Gate or ak.IsGateOpen(l.Gate, k)
end

const function j(k)
if k ~= "Bee Bear" then
		return ak.NPCData[k ]
	end

for l, m in ak.NPCData do
		if m.DisplayName == "Bee Bear" and m.Model then
			return m
		end
	end

return nil
end

const function k(l)
const m = ak.QuestData[l]
	const n = if m then m.DisplayName else nil
	return if type(n) == "string" then n else l
end

const function l(m, n)
const o, p = ak.GetNextEventPhase(m.Name, n)
	const q = if o then m.Events[o] else nil

if q and (p == "Start" or p == "Finish") then
		if q.Type == "Single Quest" then
			return p, k(q.Quest)
		elseif q.Type == "Repeat Quest" then
			return p, nil
		end
	end

const r, s = ak.ResolveOverrideEvent(m.Name)
	if r and r.Type == "Single Quest" and (s == "Start" or s == "Finish") then
		return s, k(r.Quest)
	end

return nil, nil
end

const function m(n, o, p, q)
const r = o.Model
	const s = if r then r:FindFirstChild"Platform"else nil

if not r or not s or not s:IsA"BasePart"then
		return false
	end

const t = ad.Console
t.Status(nil, if p == "Start" then "Starting" else "Claiming", q or "quest", "from", n)

if not b(s.Position, n) then
		return false
	end

ak.Button("NPCs", nil, ai, r)
	aj(function()
		return not ae.Cancelled and not c.Visible
	end, 4)

if ae.Cancelled then
		return false
	end

if not c.Visible then
		t.Error("Failed to open", n, "dialog")
		return false
	end

task.wait(0.2)
	return true
end

ac.Add("claim_quests", function(n)
	if os.clock() < f then
		return true
	end

const o = ak.Cache()

for p in ag.quest_claim do
		if os.clock() < (g[p] or 0) or not i(p, o) then
			continue
		end

const q = j(p)
		if not q then
			continue
		end

const r, s = l(q, o)
		if r then
			if not m(p, q, r, s) and not ae.Cancelled then
				g[p] = os.clock() + e
			end

return false
		end
	end

f = os.clock() + d
	return true
end, nil, { "Passive" })

const function n()
	table.clear(g)
	f = 0
	ac.Cancel("claim_quests", next(ag.quest_claim) ~= nil, ad.Task1, "Cancelled", true)
end

n()
af.OnChange("quest_claim", n)

return nil
end a.cp=function()local ab=a.cache.cp if not ab then ab={c=aa()}a.cache.cp=ab end return ab.c end end do local function aa()

const ab = {
	Folders = {
		["Bamboo Field"] = "BambooMinigame",
		["Sunflower Field"] = "SunflowerBeamsAnomaly",
		["Rose Field"] = "BrambleAnomaly",
	},

Fields = {
		BambooMinigame = "Bamboo Field",
		SunflowerBeamsAnomaly = "Sunflower Field",
		BrambleAnomaly = "Rose Field",
	},

Names = {
		BambooMinigame = "Bamboo Shoots",
		SunflowerBeamsAnomaly = "Sunflower Beams",
		BrambleAnomaly = "Rose Bud Brambles",
	},

Order = { "BambooMinigame", "SunflowerBeamsAnomaly", "BrambleAnomaly" },
}

const function ac(ad, ae)
const af, ag = ad.X - ae.X, ad.Z - ae.Z
	return math.sqrt(af * af + ag * ag)
end

const function ad(ae, af)
const ag, ah = ae.Size.X * 0.5, ae.Size.Z * 0.5
	const ai = math.min(af, math.max(0, ag - 1))
	const aj = math.min(af, math.max(0, ah - 1))
	return ag - ai, ah - aj
end

const function ae(af, ag, ah)
const ai, aj = ad(af, ah or 2)
	return math.abs(ag.X - af.Position.X) <= ai and math.abs(ag.Z - af.Position.Z) <= aj
end

const function af(ag, ah)
const ai, aj = ad(ag, 2)
	return Vector3.new(
		math.clamp(ah.X, ag.Position.X - ai, ag.Position.X + ai),
		ag.Position.Y + 3,
		math.clamp(ah.Z, ag.Position.Z - aj, ag.Position.Z + aj)
	)
end

const function ag(ah, ai)
if ai == nil or ah == nil then
		return false
	end
	return ah == ai or tostring(ah) == tostring(ai)
end

const function ah(ai, aj, ak)
for b, c in aj do
		if not ag(c.index, ak) and c.on and ac(ai, c.position) < (c.radius or 13.5) + 3 then
			return false
		end
	end
	return true
end

const function ai(aj, ak, b)
const c = af(aj, ak)
	local d
local e

const function f(g)
		const h = af(aj, g)
		if not b(h) then
			return
		end

const i, j = h.X - c.X, h.Z - c.Z
		const k, l = h.X - ak.X, h.Z - ak.Z
		const m = i * i + j * j + 0.15 * (k * k + l * l)

if not e or m < e then
			d, e = h, m
		end
	end

f(c)
	if d then
		return d
	end

for g, h in { 8, 16, 24, 40 } do
		for i = 0, 15 do
			const j = i * math.pi / 8
			f(
				Vector3.new(
					c.X + math.cos(j) * h,
					c.Y,
					c.Z + math.sin(j) * h
				)
			)
		end
	end

for g = 1, 5 do
		for h = 1, 5 do
			f(
				Vector3.new(
					aj.Position.X + aj.Size.X * (g / 6 - 0.5),
					c.Y,
					aj.Position.Z + aj.Size.Z * (h / 6 - 0.5)
				)
			)
		end
	end

return d
end

const function aj(
	ak,
	b,
	c,
	d,
	e,
	f,
	g
)
const h = f or function()
		return true
	end

local i
local j
local k

const function l(m, n, o)
		if not ae(b, m, 2) or not h(m) then
			return
		end

if not j or n > j then
			i, j, k = m, n, o
		end
	end

if ak == "BambooMinigame" then
		for m, n in d do
			if not n.locked and not n.solid and n.position.Y <= c.Y + 8 then
				const o = (n.meter or 0) / math.max(1, n.need or 1)
				l(
					Vector3.new(n.position.X, c.Y, n.position.Z),
					1000 + o * 30 - ac(c, n.position),
					"Grow Bamboo Shoot"
				)
			end
		end

if not i then
			for m, n in d do
				const o = n.position.Y - c.Y
				if n.solid and not n.locked and o >= -5 and o <= 26 then
					l(
						n.position,
						o * 5 - ac(c, n.position),
						if o > 2 then "Jump to Bamboo Shoot" else "Stand on Bamboo Shoot"
					)
				end
			end
		end
	elseif ak == "BrambleAnomaly" then
		const m = b.Position.Y + 3
		for n, o in d do
			if o.up then
				const p = (o.meter or 0) / math.max(1, o.need or 1)
				const q = if g and o.tenacious then 1000 else 0
				l(
					Vector3.new(o.position.X, m, o.position.Z),
					q + p * 30 - ac(c, o.position),
					"Gather pollen beside " .. (if o.tenacious then "Tenacious Bramble" else "Bramble")
				)
			end
		end
	elseif ak == "SunflowerBeamsAnomaly" then
		const function m(n)
return h(n) and ah(n, d, e)
		end

for n, o in d do
			if ag(o.index, e) and o.on then
				for p = 0, 12 do
					const q = p * math.pi / 6
					const r = if p == 0 then 0 else math.max(0, (o.radius or 13.5) - 5)
					const s = Vector3.new(
						o.position.X + math.cos(q) * r,
						b.Position.Y + 3,
						o.position.Z + math.sin(q) * r
					)
					if m(s) then
						l(s, 100 - ac(c, s), "Gather in white Sunflower Beam")
					end
				end
			end
		end

if not i then
			const n = ai(b, c, m)
			if n then
				l(n, -100, "Avoid red Sunflower Beams")
			end
		end
	end

return i, k
end

const function ak(
	b,
	c,
	d,
	e,
	f,
	g
)
if not ae(b, d, 2) then
		return false
	end

const h = g or function()
		return true
	end
	const i = ac(c, d)
	const j = math.max(1, math.ceil(i / 3))
	const k = e or {}
	local l = false

for m = 0, j do
		const n = m / j
		const o = Vector3.new(c.X + (d.X - c.X) * n, c.Y, c.Z + (d.Z - c.Z) * n)
		const p = h(o) and ah(o, k, f)

if p then
			l = true
		elseif l or m == j then
			return false
		end
	end

return true
end

return {
	Folders = ab.Folders,
	Fields = ab.Fields,
	Names = ab.Names,
	Order = ab.Order,

contains = ae,
	clamp = af,
	point = aj,
	path_clear = ak,
	recover = ai,
}
end a.cq=function()local ab=a.cache.cq if not ab then ab={c=aa()}a.cache.cq=ab end return ab.c end end do local function aa()a.b()

const ac = a.h().State
const ad = a.f()
const ae = a.a()
const af = a.d()
const ag = a.e()
const ah = a.j()

const ai = a.aB()
const aj = a.E()
const ak = a.cq()
local _=
ae.RunService
const c = ae.LocalPlayer
const d = ae.ReplicatedStorage

const e = 240
const f = 55
const g = 60
const h = 10
const i = 2
const j = 25

local k
local l = -math.huge
local m = false
local n = -math.huge
local o = -math.huge
local p = -math.huge
const q= {}
const r= {}
local s = "Idle"

const function t(u)
const v = d:FindFirstChild(u)
	if not v or not v:IsA"ModuleScript"then
		return nil
	end

const w, x = pcall(require, v)
	return if w then x else nil
end

const function u()
	if k then
		return k
	end
	const v = os.clock()
	if v - l < 30 then
		return nil
	end
	l = v

const w = t"Events"
const x = t"Runes"
const y = t"LocalRunes"

if w and x and y then
		k = {
			runes = x,
			localRunes = y,
			events = w,
		}
	end

return k
end

const function v(w)
	const x = os.clock()
	if x - n < h then
		return
	end
	n = x
	pcall(function()
		af.Event.RuneEvent"List"
end)
end

const function w(x)
if m and ag.Get"anomalies_runes"then
		return true
	end

const y = x.events.RuneOwnEvent
	if not y or not y.OnClientEvent then
		return false
	end

const z, A = pcall(function()
		return y.OnClientEvent:Connect(function(z, A)
			if z ~= "List" or type(A) ~= "table" then
				return
			end

table.clear(q)
			for B, C in A do
				if type(C) == "table" and C.ID ~= nil then
					q[C.ID] = C
				end
			end
		end)
	end)

if z and A then
		ag.Add("anomalies_runes", A)
		m = true
		n = -math.huge
		return true
	end

return false
end

const function x(y, z)
const A = u()
	const B= {}
	if not A then
		return B
	end
	const C = os.clock()
	if not z then
		if C - o < i then
			return B
		end
		o = C
	end
	if not w(A) then
		return B
	end
	v(A)

const D, E = pcall(A.runes.GetFolder)
	if not D or not E then
		return B
	end
	const F, G = pcall(function()
		return A.runes.Config.TEXT_BUTTON
	end)
	if not F or type(G) ~= "string" then
		return B
	end

for H, I in E:GetChildren() do
		const J = I:GetAttribute"ID"
if J == nil then
			continue
		end
		const K = q[J]
		if not K or K.Busy or K.Closed or K.Sunk then
			continue
		end
		if (r[J] or 0) > C then
			continue
		end
		const L = K.Field
		if type(L) ~= "string" or not ak.Folders[L] or not ah.FieldNames[L] then
			continue
		end
		if y[L] then
			continue
		end
local
M, N, O, P =pcall(A.localRunes.GetButtonText, c, I)
		const Q, R = pcall(A.localRunes.FindCombo, c, I)
		if not M or N ~= G or P or not Q or not R then
			continue
		end

local S
const T = K.CFrame
		if typeof(T) == "CFrame" then
			S = T.Position
		elseif typeof(K.Position) == "Vector3" then
			S = K.Position
		else
			const U, V = pcall(function()
				return I:GetPivot()
			end)
			if U and typeof(V) == "CFrame" then
				S = V.Position
			end
		end

if S then
			table.insert(B, {
				id = J,
				field = L,
				model = I,
				entry = K,
				position = S,
			})
		end
	end

table.sort(B, function(H, I)
		return tostring(H.id) < tostring(I.id)
	end)
	return B
end

const function y()
const z= {}
	const A = workspace:FindFirstChild"Happenings"
const B = workspace:FindFirstChild"FlowerZones"
if not A or not B then
		return z
	end

local C
local D
local E
local F

for G, H in ak.Order do
		const I = A:FindFirstChild(H)
		const J = ak.Fields[H]
		if I and J then
			z[J] = true
			if not E and ah.FieldNames[J] then
				const K = B:FindFirstChild(J)
				if K and K:IsA"BasePart"then
					C, D, E, F = J, H, I, K
				end
			end
		end
	end

return z, C, D, E, F
end

const function z()
const A= {}
	const B = workspace:FindFirstChild"Happenings"
const C = u()
	const D= {}

if C then
		const E = x({}, true)
		for F, G in E do
			D[G.field] = true
		end
	end

local E = 0
	for F, G in ak.Order do
		const H = ak.Fields[G]
		const I = ak.Names[G]
		const J = if B then B:FindFirstChild(G) else nil
		const K = J ~= nil
		local L = "No active anomaly"
		local M = ""

if J then
			E += 1
			const N = {}
			const O = pcall(function()
				const function O(P)
const Q = J:GetAttribute(P)
					return if type(Q) == "number" then Q else nil
				end

const P = O"Level"
const Q = O"RosebudLevel"
const R = O"Meter"
const S = O"Score"

if Q then
					table.insert(N, `Rosebud {math.floor(Q + 0.5)}`)
				elseif P then
					table.insert(N, `Level {math.floor(P + 0.5)}`)
				end
				if R then
					table.insert(N, `Meter {math.floor(R + 0.5)}`)
				elseif S then
					table.insert(N, `Score {math.floor(S + 0.5)}`)
				end
			end)
			if not O then
				table.clear(N)
			end
			M = table.concat(N, " · ")
			L = if M ~= "" then `{I} · {M}` else I
		end

const N = D[H] == true
		table.insert(A, {
			field = H,
			kind = G,
			name = I,
			active = K,
			summary = L,
			detail = M,
			rune = if N then "Ready" elseif C then "Not ready" else "Unavailable",
			rune_ready = N,
		})
	end

return {
		rows = A,
		worker = s,
		active_count = E,
	}
end

const function A(B, C)
const D= {}
	const E, F = pcall(function()
		for E, F in C:GetChildren() do
			if B == "SunflowerBeamsAnomaly" then
				const G = F:GetAttribute"Pos"
if typeof(G) == "Vector3" then
					local H = G
					const I = F:GetAttribute"Vel"
const J = F:GetAttribute"At"
if typeof(I) == "Vector3" and type(J) == "number" then
						H += I * math.clamp(workspace:GetServerTimeNow() - J, 0, 0.3)
					end
					table.insert(D, {
						position = H,
						index = tonumber(string.match(F.Name, "(%d+)$")),
						on = F:GetAttribute"On"== true,
						radius = F:GetAttribute"Radius",
					})
				end
			else
				const G = if B == "BambooMinigame" then "Platform" else "Top"
				const H = F:FindFirstChild(G)
				if H and H:IsA"BasePart"then
					local I = H.Position
					if B == "BambooMinigame" then
						I += Vector3.new(0, H.Size.X * 0.5 + 3, 0)
					end
					table.insert(D, {
						position = I,
						solid = F:GetAttribute"Solid"== true,
						locked = F:GetAttribute"Locked"== true,
						up = F:GetAttribute"State"== "Up",
						tenacious = F:GetAttribute"Tenacious"== true,
						need = F:GetAttribute"Need",
						meter = F:GetAttribute"Meter",
					})
				end
			end
		end
		return C:GetAttribute"Good"
end)

if not E then
		return nil
	end
	return D, typeof(F) == "number" and F or tonumber(F)
end

const function B(C, D, E)
const F = workspace:FindFirstChild"Happenings"
return F ~= nil and F:FindFirstChild(D) == E
end

const function C(D, E, F, G, H)
	const I = ad.Character
	const J = ad.Humanoid
	const K = ad.Root
	if not I or not J or not K or ad.Character ~= I then
		return
	end

const function L()
return ac.anomalies_enabled == true
			and ac.autofarm == true
			and ad.Active == true
			and not D.Cancelled
			and ad.Character == I
			and J.Health > 0
			and J.Parent ~= nil
			and B(E, F, G)
	end

const M= H
	const N = ad.Console
	const O = ak.Names[F] or F

if not ak.contains(M, K.Position, 2) then
		s = `Travelling to {E}`
		if N then
			N.Status(true, `Anomaly: travelling to {E}`)
		end
		if not ai.Move(H.Position, E, nil, true) or not L() then
			if ad.Character == I and J.Parent then
				J:Move(Vector3.zero, false)
			end
			s = "Idle"
			return
		end
	end

const P = os.clock()
	local Q = -math.huge
	local R = P
	local S

while L() and os.clock() - P < e do
		if K.Position.Y < H.Position.Y - 12 then
			break
		end

const T, U = A(F, G)
		if not T then
			break
		end

const V = {
			tostring(G:GetAttribute"Level"),
			tostring(G:GetAttribute"RosebudLevel"),
			tostring(G:GetAttribute"Meter"),
			tostring(G:GetAttribute"Score"),
		}
		for W, X in T do
			table.insert(V, `{tostring(X.meter)}:{tostring(X.solid)}:{tostring(X.up)}`)
		end
		const W = table.concat(V, "|")
		const X = os.clock()
		if W ~= S then
			S, R = W, X
		elseif X - R > f then
			break
		end

const Y = K.Position
		const Z = function()
			return true
		end
		local _, al = ak.point(
			F,
			M,
			Y,
			T,
			U,
			Z,
			ac.anomalies_tenacious
		)

if
			_
			and not ak.path_clear(
				M,
				Y,
				_,
				if F == "SunflowerBeamsAnomaly" then T else nil,
				U,
				Z
			)
		then
			_, al = nil, "Waiting for a clear anomaly path"
		end

if N then
			N.Status(true, `Anomaly: {al or `waiting for {O} targets`}`)
		end
		s = al or `Waiting for {O} targets`

if _ then
			if
				F == "BambooMinigame"
				and al == "Jump to Bamboo Shoot"
				and J.FloorMaterial ~= Enum.Material.Air
				and X - Q > 1.2
			then
				aj.Jump()
				Q = X
			end
			J:MoveTo(_)
		else
			J:Move(Vector3.zero, false)
		end

task.wait(0.08)
	end

if ad.Character == I and J.Parent then
		J:Move(Vector3.zero, false)
	end
	s = "Idle"
end

const function al(
	D,
	E
)
if not ac.anomalies_activate then
		return nil
	end

const F = u()
	if not F then
		const G = os.clock()
		if G - p > 60 then
			p = G
			const H = ad.Console
			if H then
				H.Warn"Anomalies: Runes modules are unavailable"
end
		end
		return nil
	end

const G = x(D)
	if #G == 0 then
		return nil
	end

const H = G[1]
	r[H.id] = os.clock() + g
	s = `Activating {ak.Names[ak.Folders[H.field] ]} rune`

const I = ad.Console
	if I then
		I.Status(true, `Anomaly: activating {ak.Names[ak.Folders[H.field] ]} rune`)
	end
	if not ai.Move(H.position, "Anomaly Rune", nil, true) or not E() then
		return nil
	end

const J = F.localRunes.FindRune
	const K, L = pcall(J, c)
	if not K or L ~= H.model then
		return nil
	end
local
M, N, O, P =pcall(F.localRunes.GetButtonText, c, H.model)
	const Q, R = pcall(F.localRunes.FindCombo, c, H.model)
	const S = F.runes.Config.TEXT_BUTTON
	if not M or N ~= S or P or not Q or not R then
		return nil
	end

const T, U = pcall(F.localRunes.Press, c, H.model)
	if not T then
		if I then
			I.Warn(`Anomalies: rune press failed: {tostring(U)}`)
		end
		return nil
	end

const V = os.clock() + j
	repeat
		task.wait(0.2)
		if not E() then
			return nil
		end
local W, X, Y, Z, _ =y()
		if X and Y and Z and _ and X == H.field then
			return {
				field = X,
				kind = Y,
				folder = Z,
				zone = _,
			}
		end
	until os.clock() >= V

return nil
end

const function D(E)
s = "Idle"
	const F, G, H, I, J = y()
	if G and H and I and J then
		C(E, G, H, I, J)
		return true
	end

const K = ad.Character
	if not K or ad.Character ~= K then
		return true
	end

const function L()
return ac.anomalies_enabled == true
			and ac.autofarm == true
			and ad.Active == true
			and not E.Cancelled
			and ad.Character == K
			and ad.Humanoid.Health > 0
			and ad.Humanoid.Parent ~= nil
	end

const M = al(F, L)
	if M then
		C(E, M.field, M.kind, M.folder, M.zone)
	else
		s = "Idle"
	end
	return true
end

return {
	Run = D,
	GetRuneAPI = u,
	GetStatus = z,
}
end a.cr=function()local ab=a.cache.cr if not ab then ab={c=aa()}a.cache.cr=ab end return ab.c end end do local function aa()
const ab = a.h()
const ac = a.f()
const ad = a.D()
const ae = a.cr()

const af = {
	summary = "anomaly_status_summary",
	worker = "anomaly_status_worker",
	bamboo = "anomaly_status_bamboo",
	bamboo_rune = "anomaly_status_bamboo_rune",
	sunflower = "anomaly_status_sunflower",
	sunflower_rune = "anomaly_status_sunflower_rune",
	rose = "anomaly_status_rose",
	rose_rune = "anomaly_status_rose_rune",
}

const ag = {
	["Bamboo Field"] = { key = "bamboo", name = "Bamboo" },
	["Sunflower Field"] = { key = "sunflower", name = "Sunflower" },
	["Rose Field"] = { key = "rose", name = "Rose" },
}

const ah= {}
for ai, aj in af do
	const ak = ab.GetUpdateEvent(aj)
	if not ak then
		return false
	end
	ah[ai] = ak
end

const function ai()
	const aj = ae.GetStatus()
	const ak = aj.active_count
	ah.summary(
		if ak == 0
			then "Server Anomalies: none active"
			elseif ak == 1 then "Server Anomalies: 1 active"
			else `Server Anomalies: {ak} active`
	)
	ah.worker(`Worker: {aj.worker}`)

for al, b in aj.rows do
		const c = ag[b.field]
		if not c then
			continue
		end

const d = if b.active and b.detail ~= "" then ` · {b.detail}` else ""
		ah[c.key](`{c.name}: {if b.active then "Active" else "Idle"}{d}`)
		ah[c.key .. "_rune"](`{c.name} Rune: {b.rune}`)
	end
end

ad.Add("anomalies_status", function()
	while ac.Active do
		ai()
		task.wait(0.5)
	end
end)

return true
end a.cs=function()local ab=a.cache.cs if not ab then ab={c=aa()}a.cache.cs=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.h()
const ad = a.f()

const ae = a.cr()
a.cs()

ab.Add("anomalies", function(af)
	return ae.Run(af)
end)

const function af()
	ab.Cancel("anomalies", ac.State.anomalies_enabled, ad.Task1, "Cancelled", true)
end

af()
ac.OnChange("anomalies_enabled", af)
return nil
end a.ct=function()local ab=a.cache.ct if not ab then ab={c=aa()}a.cache.ct=ab end return ab.c end end do local function aa()a.b()

const ac = a.h().State
const ad = a.f()
const ae = a.a()
const af = a.d()
const ag = a.a7()
.Run
const ah = a.j()

const ai = ae.RunService
const aj = ae.LocalPlayer

const ak = "AtlasBossHold"
const al = "AtlasBossGyro"
const b = 25
const c = 30
const d = 0.35
const e = 600

const f= {
	{ key = "coconut", config = "crab", label = "Coconut Crab", match = "Coconut Crab", spawner = "CoconutCrab", field = "Coconut Field", whitelist = true },
	{ key = "tunnel", config = "tunnel_bear", label = "Tunnel Bear", match = "Tunnel Bear", spawner = "TunnelBear", whitelist = true },
	{ key = "king", config = "king_beetle", label = "King Beetle", match = "King Beetle", spawner = "King Beetle Cave", whitelist = true },
	{ key = "commando", config = "commando", label = "Commando Chick", match = "Commando Chick", spawner = "Commando Chick", whitelist = true },
	{ key = "mondo", config = "mondo", label = "Mondo Chick", match = "Mondo Chick", field = "Mountain Top Field", hourly = true, whitelist = true },
	{ key = "vicious", config = "vicious", label = "Vicious Bee", match = "Vicious", thorn = true },
	{ key = "windy", config = "windy", label = "Windy Bee", match = "Windy" },
	{ key = "snail", config = "snail", label = "Stump Snail", match = "Stump Snail", spawner = "StumpSnail", field = "Stump Field", whitelist = true },
}

const g= {}

const function h(i)
return ac[i.config] == true
end

const function i()
for j, k in f do
		if h(k) then
			return true
		end
	end
	return false
end

const function j(k)
const l = string.match(k.Name, "Lvl (%d+)")
	if l then
		return tonumber(l)
	end
	const m = k:GetAttribute"Level"
if type(m) == "number" then
		return m
	end
	const n = k:FindFirstChild"Level"
if n and n:IsA"NumberValue"then
		return n.Value
	end
	return nil
end

const function k(l, m)
if not m then
		return true
	end
	const n = j(m)
	if l.key == "vicious" then
		if not n then
			return true
		end
		return n >= (ac.vicious_min or 1) and n <= (ac.vicious_max or 12)
	elseif l.key == "windy" then
		if not n then
			return true
		end
		return n >= (ac.windy_min or 1) and n <= (ac.windy_max or 25)
	end
	return true
end

const function l(m)
const n = m:FindFirstChild"Target"
if n and n:IsA"ObjectValue"then
		return n.Value == aj
	end
	for o, p in { "Target", "Owner" } do
		const q = m:GetAttribute(p)
		if q ~= nil then
			return q == aj or q == aj.UserId or q == aj.Name
		end
	end
	return n == nil
end

const function m(n)
const o = workspace:FindFirstChild"Monsters"
if not o then
		return nil
	end
	for p, q in o:GetChildren() do
		if
			q:IsA"Model"
and string.find(q.Name, n.match, 1, true)
			and k(n, q)
			and l(q)
		then
			return q
		end
	end
	return nil
end

const function n(o)
const p = workspace:FindFirstChild"Monsters"
if not p then
		return false
	end
	for q, r in p:GetChildren() do
		if r:IsA"Model"and string.find(r.Name, o, 1, true) then
			return true
		end
	end
	return false
end

const function o(p)
const q = p:FindFirstChild"HumanoidRootPart"
if q and q:IsA"BasePart"then
		return q
	end
	const r = p.PrimaryPart
	if r then
		return r
	end
	const s = p:FindFirstChild"Head"
if s and s:IsA"BasePart"then
		return s
	end
	return nil
end

const function p(q)
const r = q:FindFirstChild"Config"
const s = r and r:FindFirstChild"AttackRadius"
return if s and s:IsA"NumberValue"then s.Value else b
end

const function q(r)
if not r then
		return nil
	end
	const s = workspace:FindFirstChild"FlowerZones"
const t = s and s:FindFirstChild(r)
	return if t and t:IsA"BasePart"then t else nil
end

const function r(s)
if not s.spawner then
		return nil
	end
	const t = workspace:FindFirstChild"MonsterSpawners"
const u = t and t:FindFirstChild(s.spawner)
	if not u then
		return nil
	end

const v = af.GetSpawnerCooldown(s.spawner)
	const w = af.Cache()
	const x = w and w.MonsterTimes and tonumber(w.MonsterTimes[s.spawner])
	if v and x and workspace:GetServerTimeNow() < x + v then
		return nil
	end

local y
const z = u:FindFirstChild"Zone"
const A = if z and z:IsA"StringValue"then q(z.Value) else nil
	if A then
		y = A.Position + Vector3.new(0, 7, 0)
	else
		const B = u:FindFirstChild"Territory"
const C = B and B:IsA"ObjectValue"and B.Value
		if C and C:IsA"BasePart"then
			y = C.Position + Vector3.new(0, 6, 0)
		elseif u:IsA"BasePart"then
			y = u.Position + Vector3.new(0, 7, 0)
		end
	end
	return y
end

const function s(t)
	const u = t:FindFirstChild(ak)
	if u then
		u:Destroy()
	end
	const v = t:FindFirstChild(al)
	if v then
		v:Destroy()
	end
end

const function t(u, v, w, x, y)
	const z = u:FindFirstChild(ak) or Instance.new"BodyVelocity"
if not z.Parent then
		z.Name = ak
		z.MaxForce = Vector3.new(y or 1e6, y or 1e6, y or 1e6)
		z.P = 10000
		z.Parent = u
	end

const A = v - u.Position
	const B = A.Magnitude
	z.Velocity = if B > 0.2 then A.Unit * math.min(w, B * 5) else Vector3.zero

const C = x or v
	const D = C - u.Position
	if D.X * D.X + D.Z * D.Z > 1 then
		const E = u:FindFirstChild(al) or Instance.new"BodyGyro"
if not E.Parent then
			E.Name = al
			E.MaxTorque = Vector3.new(0, 400000, 0)
			E.P = 6000
			E.D = 400
			E.Parent = u
		end
		E.CFrame = CFrame.lookAt(u.Position, u.Position + Vector3.new(D.X, 0, D.Z))
	end
end

const function u(v, w, x)
const y = ad.Humanoid
	return h(v)
		and ac.autofarm == true
		and ad.Active == true
		and not x.Cancelled
		and ad.Character == w
		and y ~= nil
		and y.Health > 0
		and y.Parent ~= nil
end

const function v(w, x, y, z, A)
const B = ad.Root
	if not B then
		return false
	end
	const C = os.clock()
	while u(w, x, y) and os.clock() - C < A do
		t(B, z, 80, z, 1000000)
		if (B.Position - z).Magnitude < 4 then
			return true
		end
		ai.Heartbeat:Wait()
	end
	return false
end

const function w(x, y, z, A, B)
const C = ad.Root
	const D = os.clock()
	while u(x, y, z) and os.clock() - D < B do
		if C then
			t(C, A, 30, A, 1000000)
		end
		const E = m(x)
		if E then
			return E
		end
		ai.Heartbeat:Wait()
	end
	return nil
end

const function x(y)
	if not y.whitelist then
		return
	end
	const z = y.key == "coconut" and ac.crab_oil == true
	if not ac.stingers and not ac.starsaw and not z then
		return
	end
	pcall(ag, nil, {
		Skip = true,
		Stingers = ac.stingers and ac.stingers_wl[y.label] or nil,
		StarSaw = ac.starsaw and ac.starsaw_wl[y.label] or nil,
		Oil = z or nil,
	})
end

const function y(z, A, B, C)
	const D = ad.Root
	const E = ad.Humanoid
	if not D or not E then
		return
	end

const F = os.clock()
	local G = 0
	const H = q(z.field)

while u(z, C, B) and os.clock() - F < e do
		if not l(A) or not A.Parent then
			break
		end
		const I = o(A)
		if not I then
			break
		end
		if E.Health / math.max(1, E.MaxHealth) < d then
			g[z.key] = os.clock() + c
			break
		end

const J = I.Position
		local K = p(A) + (if z.key == "mondo" then 30 else 12)

if z.key ~= "tunnel" and z.key ~= "coconut" then
			const L = RaycastParams.new()
			L.FilterType = Enum.RaycastFilterType.Exclude
			L.FilterDescendantsInstances = { A, ad.Character }
			const M = workspace:FindFirstChild"Monsters"
if M then
				table.insert(L.FilterDescendantsInstances, M)
			end
			const N = workspace:Raycast(J, Vector3.new(0, K + 8, 0), L)
			if N then
				K = math.max(4, N.Position.Y - J.Y - 6)
			end
		end

local L = J + Vector3.new(0, K, 0)
		if z.key == "coconut" and H then
			const M = H.Size * 0.5 - Vector3.new(6, 0, 6)
			L = Vector3.new(
				math.clamp(J.X, H.Position.X - M.X, H.Position.X + M.X),
				J.Y + K,
				math.clamp(J.Z, H.Position.Z - M.Z, H.Position.Z + M.Z)
			)
		end

t(D, L, 80, J, 1000000)
		if os.clock() - G > 0.5 then
			G = os.clock()
			x(z)
		end
		ai.Heartbeat:Wait()
	end

if D.Parent then
		s(D)
	end
	if l(A) and A.Parent then
		g[z.key] = math.max(g[z.key] or 0, os.clock() + 5)
	end
end

const function z(A, B, C)
if A.hourly then
		if os.date"%M">= "18" or n(A.match) then
			return false
		end
		const D = q(A.field)
		if not D then
			return false
		end
		const E = D.Position + Vector3.new(0, 8, 0)
		if not v(A, C, B, E, 20) then
			return false
		end
		const F = w(A, C, B, E, 10)
		if F then
			const G = ad.Root
			if G then
				s(G)
			end
			return true
		end
		return false
	end

if A.thorn then
		const D = workspace:FindFirstChild"Particles"
const E = D and D:FindFirstChild"WTs"
if not E then
			return false
		end
		const F = E:FindFirstChild"WaitingThorn"
if not F or not F:IsA"BasePart"then
			return false
		end
		const G = ah.Find(F.Position)
		if not G or not ah.FieldNames[G] then
			return false
		end
		const H = F.Position + Vector3.new(0, 4, 0)
		if not v(A, C, B, H, 20) then
			return false
		end
		const I = ad.Root
		if I then
			s(I)
		end
		const J = ad.Humanoid
		if J then
			J:MoveTo(F.Position + Vector3.new(4, 0, 0))
			task.wait(0.4)
			J:MoveTo(F.Position - Vector3.new(4, 0, 0))
			task.wait(0.6)
		end
		return m(A) ~= nil
	end

const D = r(A)
	if not D then
		return false
	end

if not v(A, C, B, D, 20) then
		return false
	end
	const E = w(A, C, B, D, 12)
	if E then
		const F = ad.Root
		if F then
			s(F)
		end
		return true
	end
	return false
end

const function A(B)
if not i() then
		return true
	end

const C = ad.Character
	const D = ad.Humanoid
	if not C or not D or ad.Character ~= C or D.Health <= 0 then
		return true
	end
	if D.Health / math.max(1, D.MaxHealth) < d then
		return true
	end

for E, F in f do
		if h(F) then
			const G = m(F)
			if G and os.clock() >= (g[F.key] or 0) then
				y(F, G, B, C)
				return true
			end
		end
	end

for E, F in f do
		if h(F) and os.clock() >= (g[F.key] or 0) then
			if z(F, B, C) then
				return true
			end
			const G = ad.Root
			if G then
				s(G)
			end
			g[F.key] = os.clock() + c
		end
	end

return true
end

return {
	Run = A,
	AnyEnabled = i,
	IsOwned = l,
	Bosses = f,
}
end a.cu=function()local ab=a.cache.cu if not ab then ab={c=aa()}a.cache.cu=ab end return ab.c end end do local function aa()
const ab = a.h()
const ac = a.f()
const ad = a.D()
const ae = a.a()
const af = a.d()
const ag = a.Y()

const ah = ae.LocalPlayer

const ai = {
	{ id = "boss_timer_commando", name = "Commando Chick", spawner = "Commando Chick" },
	{ id = "boss_timer_coconut", name = "Coconut Crab", spawner = "CoconutCrab" },
	{ id = "boss_timer_tunnel", name = "Tunnel Bear", spawner = "TunnelBear" },
	{ id = "boss_timer_king", name = "King Beetle", spawner = "King Beetle Cave" },
	{ id = "boss_timer_stump", name = "Stump Snail", spawner = "StumpSnail" },
}

const aj= {}
for ak, al in ai do
	const b = ab.GetUpdateEvent(al.id)
	if not b then
		return false
	end
	aj[al.id] = b
end

const function ak(al)
al = math.max(0, math.ceil(al))
	const b = al // 86400
	const c = ag.FormatTime(al % 86400)
	return if b > 0 then `{b}d {c}` else c
end

const function al(b)
const c = workspace:FindFirstChild"Monsters"
if not c then
		return false
	end

for d, e in c:GetChildren() do
		if not e:IsA"Model"or not string.find(e.Name, b, 1, true) then
			continue
		end
		const f = e:FindFirstChild"Target"
if f and f:IsA"ObjectValue"and f.Value == ah then
			return true
		end
	end
	return false
end

const function b()
	const c = af.Cache()
	const d = c and c.MonsterTimes or {}
	const e = workspace:GetServerTimeNow()

for f, g in ai do
		local h
if al(g.name) then
			h = "Active"
		else
			const i = af.GetSpawnerCooldown(g.spawner)
			const j = tonumber(d[g.spawner])
			if not i then
				h = "Unavailable"
			elseif not j then
				h = "Ready"
			else
				const k = j + i - e
				h = if k > 0 then ak(k) else "Ready"
			end
		end
		aj[g.id](`{g.name}: {h}`)
	end
end

ad.Add("boss_timers", function()
	while ac.Active do
		b()
		task.wait(1)
	end
end)

return true
end a.cv=function()local ab=a.cache.cv if not ab then ab={c=aa()}a.cache.cv=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.h()
const ad = a.f()
const ae = a.cu()

ab.Add("bosses", function(af)
	return ae.Run(af)
end)

const af = {
	"crab",
	"tunnel_bear",
	"king_beetle",
	"commando",
	"mondo",
	"vicious",
	"windy",
	"snail",
}

const function ag()
	ab.Cancel("bosses", ae.AnyEnabled(), ad.Task1, "Cancelled", true)
end

for ah, ai in af do
	ac.OnChange(ai, ag)
end

ag()
a.cv()
return nil
end a.cw=function()local ab=a.cache.cw if not ab then ab={c=aa()}a.cache.cw=ab end return ab.c end end do local function aa()

const function ab(ac, ad)
const function ae(af)
return af.Goal - af.Current
	end

local af
for ag, ah in ac do
		if ae(ah) <= 0 then
			continue
		elseif not af then
			af = ah
			continue
		end

local ai
if ad ~= "Lowest Pollen Needed" and ah.Tier ~= af.Tier then
			ai = if ad == "Highest Level" then ah.Tier > af.Tier else ah.Tier < af.Tier
		elseif ae(ah) ~= ae(af) then
			ai = ae(ah) < ae(af)
		else
			ai = ah.Name < af.Name
		end
		if ai then
			af = ah
		end
	end
	return af
end

return { Choose = ab }
end a.cx=function()local ab=a.cache.cx if not ab then ab={c=aa()}a.cache.cx=ab end return ab.c end end do local function aa()

const ab = a.d()
const ac = a.a()
.ReplicatedStorage
a.cx()

local ae const af = ac:FindFirstChild"Badges"
if af and af:IsA"ModuleScript"then
	const ag, ah = pcall(require, af)
	if ag and type(ah) == "table" then
		ae = ah
	end
end

const function ag(ah, ...)
const ai = getthreadidentity()
	setthreadidentity(2)
	const aj = table.pack(pcall(ah, ...))
	setthreadidentity(ai)
	if not aj[1] then
		error(aj[2], 0)
	end
	return table.unpack(aj, 2, aj.n)
end

const function ah(ai)
	if not ae or type(ae.GetSets) ~= "function" then
		return
	end
	const aj = ab.Cache()
	const ak, al = pcall(ag, ae.GetSets)
	if not ak or not al then
		return
	end
	for b in al do
		const c, d = pcall(
			ab.SecureCall,
			ae.GetSetData,
			ac.ClientStatTools,
			b,
			aj
		)
		if c and type(d) == "table" then
			ai(b, d )
		end
	end
end

const function ai()
const aj = {}
	ah(function(ak, al)
		if al.Collectible then
			table.insert(aj, ak)
		end
	end)
	table.sort(aj)
	return aj
end

const function aj(ak)
	ab.Event.BadgeEvent("Collect", ak)
end

const function ak(al)
const b= {}
	ah(function(c, d)
		const e = if d.Set then d.Set.Task else nil
		const f = if e then e.Zone else nil
		if f and d.NextTier and d.GoalAmount and al(f) then
			table.insert(b, {
				Name = c,
				Field = f,
				Tier = d.LastTier or 0,
				Current = d.CurrentAmount or 0,
				Goal = d.GoalAmount,
			})
		end
	end)
	return b
end

return {
	Available = ae ~= nil,
	Ready = ai,
	Claim = aj,
	InFields = ak,
}
end a.cy=function()local ab=a.cache.cy if not ab then ab={c=aa()}a.cache.cy=ab end return ab.c end end do local function aa()

const ab = a.g()
const ac = a.h()
const ad = ac.State
const ae = a.f()
const af = a.D()
const ag = a.j()
const ah = a.cy()
const ai = a.cx()

const aj = 60
const ak = 60

local al
local b = 0

ab.Add("badges", function()
	if os.clock() >= b then
		b = os.clock() + aj
		al = ai.Choose(
			ah.InFields(function(c)
				return ag.FieldNames[c] == true and not ad.badges_bl[c]
			end),
			ad.badges_prio
		)
	end

const c = al
	if not c then
		return true
	end
	ag.Set(c.Field, true)
	const d = ae.Console
d.Status(true, `Farming {c.Field} for the {c.Name} Badge`)
	return "farm"
end)

const function c()
	for d, e in ah.Ready() do
		if not ad.badges_claim then
			return
		end
		ah.Claim(e)
		const f = ae.Console
		if f then
			f.Log("Claimed the next", e, "Badge")
		end
		task.wait(2)
	end
end

const function d()
	b = 0
	ab.Cancel("badges", ad.badges, ae.Task1, "Cancelled", true)
end

const function e()
	if not ad.badges_claim then
		af.Cancel"badges_claim"
elseif not af.Get"badges_claim"then
		af.Add("badges_claim", function()
			while true do
				c()
				task.wait(ak)
			end
		end)
	end
end

d()
e()
for f, g in { "badges", "badges_bl", "badges_prio" } do
	ac.OnChange(g, d)
end
ac.OnChange("badges_claim", e)
return nil
end a.cz=function()local ab=a.cache.cz if not ab then ab={c=aa()}a.cache.cz=ab end return ab.c end end do local function aa()a.b()

const ac = a.x().Items.Sprout

const ad = a.f()
const ae = ad.Context
const af = a.h().State

const ag = a.d()
const ah = a.Z()
const ai = a.aB()
const aj = a.j()
const ak = a.aD().Farm

const al = a.a()
const b = al.LocalPlayer
const c = al.Lighting
const d = al.RunService.Heartbeat
const e = al.WaitWhile

const f= {}
const g= {}

const h= {
	Samovar = 10,
	["Snow Machine"] = 10,
	["Treat Dispenser"] = 10,
	["Memory Match"] = 10,

["Sprout Summoner"] = 15,
	["Mythic Meteor Shower"] = 15,
	["Mega Memory Match"] = 15,
	["Beesmas Feast"] = 15,
	["Strawberry Dispenser"] = 15,
	["Honeyday Candles"] = 15,

["Glue Dispenser"] = 20,
	["Free Ant Pass Dispenser"] = 20,

["Sticker Printer"] = 25,
	["Onett's Lid Art"] = 30,
	["Night Memory Match"] = 30,
	["Free Robo Pass Dispenser"] = 30,

["Extreme Memory Match"] = 35,
	["Coconut Dispenser"] = 35,
}

const i= {
	["Honey Wreath"] = true,
	["Beesmas Feast"] = true,
	["Honeyday Candles"] = true,
	Samovar = true,
	Stockings = true,
	["Onett's Lid Art"] = true,
}

const function j(k, l)
const m = h[k]
	if m and ad.Bees < m then
		return false
	elseif k == "Coconut Dispenser" and ag.IsMobReady"CoconutCrab"then
		return false
	elseif
		k == "Night Memory Match"
		and (c.ClockTime < 19 and c.ClockTime > 5 or ad.Humanoid.WalkSpeed > 50)
	then
		return false
	elseif
		(k == "Mythic Meteor Shower" or k == "Free Royal Jelly Dispenser" or k == "Gummy Beacon")
		and not af.cannon
	then
		return false
	end

local n
if k == "Strawberry Dispenser" or k == "Honeyday Candles" then
		n = "Red HQ"
	elseif k == "Blueberry Dispenser" then
		n = "Blue HQ"
	end
	if n and not ag.IsGateOpen(n, l) then
		return false
	end

return true
end

const function k(l)
for m in af.printer_eggs do
		const n = m:gsub(" Egg", ""):gsub(" ", "")
		const o = l.Eggs[n] or 0

if o > 0 then
			return m
		end
	end
	return nil
end

const function l(m, n, o)
if not j(m, o) or m == "Glue Dispenser" and (o.Eggs.Gumdrops or 0) <= 0 then
		return 30
	end

if m == "Wind Shrine" then
		return ah.GetCooldown(o)
	end

const p = workspace:GetServerTimeNow()
	if m == "Sticker Printer" then
		const q = o.SystemTimes.StickerPrinter
		if q and p - q < 3600 then
			return 3600 - (p - q)
		end

if not k(o) then
			return 30
		end
	else
		local q = f[m]
		local r = if not q then g[m] else nil

if not q and not r then
			const s = n:FindFirstChild"Cooldown"
const t = if not q then n:FindFirstChild"PlaytimeCooldown"else nil

if s and s:IsA"NumberValue"then
				const u = s.Value
				q = u
				f[m] = u
			elseif t and t:IsA"NumberValue"then
				const u = t.Value
				r = u
				g[m] = u
			else
				return 300
			end
		end

if not q and not r then
			return 300
		end

const s = o.ToyTimes[m]
		if q and s and math.floor(p) - s < q then
			return q - (math.floor(p) - s)
		end

if r then
			const t = ag.StatTools.GetTotalPlaytime(o, true)
			if not t then
				return 30
			end

const u = o.ToyPlaytimes
			const v = t - (u and u[m] or 0)

if v < r then
				return r - v
			end
		end
	end

const q, r = ag.Button("Toys", true, b, n)
	return if q and r ~= "Red" then 0 else 30
end

const function m(n, o)

const p = if n == "Snow Machine" then "Blue Flower Field"
		elseif n == "Honeystorm" then "Clover Field"
		else nil

if p then
		aj.Set(p)
	end

const q= {
		NoFarm = true,
		LootOnly = true,
		LootTreats = n ~= "Snow Machine" and n ~= "Honeystorm",

SkipMask = true,
		SkipMats = true,
		SkipConvert = true,
		SkipSprinklers = true,
		SkipStatus = true,
	}

if not p then
		q.SkipFlower = true
		q.Origin = o
		q.Range = if n == "Wind Shrine" then 50 else 25

q.NoField = true
		q.IgnorePrio = true

if n == "Onett's Lid Art" then
			q.IgnoreHeight = true
		end
	end

const r = table.clone(ae)
	const s = os.clock() + (if p then 35 else 5)

while not ae.Cancelled and ad.Active and af.autofarm and os.clock() < s do
		ak(q)
		d:Wait()
	end

if ae.Cancelled then
		return false
	end

table.clear(ae)

for t, u in r do
		ae[t] = u
	end

return true
end

const function n(o)
	if o == "Stockings" then
		return
	end

const p = tick()
	local q

e(function()
		const r = debug.getupvalue(ag.CameraCutScenes, 3)
		const s = if type(r) == "table" then r[1] else nil

if s and not s.Completed and s.StartTick >= p - 1 then
			if o ~= "Beesmas Feast" or s.ShowDur == 0.41 then
				q = s
				return false
			end
		end

return not ae.Cancelled
	end, if o == "Beesmas Feast" then 10 else 5)

if q then
		e(function()
			return not ae.Cancelled and not q.Completed
		end, 5)
	end
end

const function o(p, q, r)
const s = ad.Console
s.Status(true, "Doing", p)

if not ai.Move(q.Position, p, r, true) then
		return false
	end

const t = ag.Cache()
	const u = q.Instance

if l(p, u, t) > 0 then
		return true
	end

if p == "Wind Shrine" then
		return ah.Donate() and m(p, q.Position)
	elseif p == "Sticker Printer" then
		const v = k(t)
		const w = ag.StickerPrinterAnimator

if v and not w.IsAnimating then
			s.Status(nil, "Doing", p, `({v})`)
			ag.Event.StickerPrinterActivate(v)

e(function()
				return not ae.Cancelled and not w.IsAnimating
			end, 5)
		end

return not ae.Cancelled
	end

const v = p == "Sprout Summoner" and af.sprouts_enabled
	const w= {}

if v then
		for x in ac do
			w[x] = true
		end
	end

s.Status(nil, "Doing", p)
	ag.Button("Toys", false, b, u)

const x = e(function()
		if ae.Cancelled then
			return false
		end
local
x, y =ag.Button("Toys", true, b, u)
		return y ~= "Red"
	end, 5)

if ae.Cancelled then
		return false
	end

if not x then

return true
	end

if i[p] then
		n(p)
		return not ae.Cancelled and m(p, q.Position)
	elseif p == "Snow Machine" or p == "Honeystorm" then
		return m(p, q.Position)
	elseif p:find("Memory Match", 1, true) then
		e(function()
			return not ae.Cancelled
		end, 2)

return false
	elseif v then
		const y = e(function()
			if ae.Cancelled then
				return false
			end

for y in ac do
				if not w[y] then
					return false
				end
			end

return true
		end, 2)

return y and not ae.Cancelled
	end

return true
end

return {
	DoToy = o,
	GetCooldown = l,
}
end a.cA=function()local ab=a.cache.cA if not ab then ab={c=aa()}a.cache.cA=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.d()
const ae = a.Y().FormatTime

const af = "Gingerbread House"

return function()
	const ag = ac.Notify
const ah = ad.Cache()

const ai = workspace.Toys:FindFirstChild(af)
	const aj = if ai then ai:FindFirstChild"PlaytimeCooldown"else nil
	const ak = if ai then ai:FindFirstChild"Requirements"else nil
	const al = ad.StatTools.GetTotalPlaytime(ah, true)

if not aj or not aj:IsA"NumberValue"or not ak or not al then
		ag(af, "Could not be checked", { Type = "error" })
		return
	end

if not ad.StatTools.CheckReqs(ah, (require(ak) )) then
		ag(af, "It is not built yet")
		return
	end

const b = al - (if ah.ToyPlaytimes then ah.ToyPlaytimes[af] or 0 else 0)
	if b < aj.Value then
		ag(af, `Ready in {ae(aj.Value - b)}`)
		return
	end

const c = ah.SystemTimes.GingerbreadPlaytime or al
	const d = (al - c + 10) / aj.Value + (ah.Totals.GBCRem or 0)

const e = math.max(d // 1, 1)
	const f = ae((e + 1 - d) * aj.Value)

ag(af, `Gingerbread Bears ready: {e}\nNext one in {f}`)
end
end a.cB=function()local ab=a.cache.cB if not ab then ab={c=aa()}a.cache.cB=ab end return ab.c end end do local function aa()a.b()

const ac = a.g()
const ad = a.f()

const ae = a.h()
const af = ae.State

const ag = a.aB()
const ah = a.aA().GetPath
const ai = a.ag()

const aj = a.d()
const ak = a.cA()
const al = a.Z()

local b, c = 0, 0
local d

const e= {}
const f= {}

const function g(h)
	const i = (e[h] or 0) + 1
	e[h] = i
	f[h] = os.clock() + math.min(60 * 2 ^ (i - 1), 1800)
end

const h= {
	["Wealth Clock"] = "wealth_clock",
	Honeystorm = "honeystorm",
	["Sprout Summoner"] = "sprout_summoner",
	["Mythic Meteor Shower"] = "meteor",

["Beesmas Feast"] = "beesmas_feast",
	["Honeyday Candles"] = "candles",
	["Gingerbread House"] = "gingerbread_house",
	["Onett's Lid Art"] = "onett_lid_art",
	Samovar = "samovar",
	Stockings = "stockings",
	["Snow Machine"] = "snow_machine",

["Blueberry Dispenser"] = "dispenser_blueberry",
	["Honey Dispenser"] = "dispenser_honey",
	["Strawberry Dispenser"] = "dispenser_strawberry",
	["Treat Dispenser"] = "dispenser_treat",
	["Coconut Dispenser"] = "dispenser_coconut",
	["Free Ant Pass Dispenser"] = "dispenser_antpass",
	["Free Robo Pass Dispenser"] = "dispenser_robopass",
	["Free Royal Jelly Dispenser"] = "dispenser_royaljelly",
	["Glue Dispenser"] = "dispenser_glue",

["Memory Match"] = "memorymatch_basic",
	["Mega Memory Match"] = "memorymatch_mega",
	["Night Memory Match"] = "memorymatch_night",
	["Extreme Memory Match"] = "memorymatch_extreme",
	["Winter Memory Match"] = "memorymatch_winter",
	["Sticker Printer"] = "printer",
	["Wind Shrine"] = "windshrine",

}

const i = {
	["Wealth Clock"] = h["Wealth Clock"],
}

const function j(k, l)
const m = {}
	local n = 300
	const o = if l then i else h

for p, q in o do
		if not ae.Values[q] then
			continue
		end

const r = if p == "Wind Shrine"
			then workspace.NPCs:FindFirstChild(p)
			else workspace.Toys:FindFirstChild(p)
		const s = if r then r:FindFirstChild"Platform"else nil
		const t = if s and s:IsA"BasePart"then s else nil

if r and t then
			const u = (f[p] or 0) - os.clock()
			const v = math.max(ak.GetCooldown(p, r, k), u)

if v > 0 then
				n = math.min(n, v)
			else
				m[p] = {
					Instance = r,
					Position = t.Position,
				}
			end
		end
	end

return m, n
end

const function k(l)
const m = ad.Root.Position
	local n
local o = math.huge

for p, q in l do
		const r = p == "Glue Dispenser"
		const s = r and (m - q.Position).Magnitude > 500

if s and not d then
			const t = workspace.Toys:FindFirstChild"Gummy Bee Claimer"
const u = if t then t:FindFirstChild"Platform"else nil

if u and u:IsA"BasePart"then
				d = u
			else
				continue
			end
		end

const t = if s and d then assert(d).Position else q.Position
		const u = (m - t).Magnitude

local v
local w = u

if u > 9 and not (r and t == q.Position) then
			v = ah(m, t, af.cannon, af.jump_shortcuts)

if not v then
				g(p)
				l[p] = nil
				continue
			end

w = 0
			local x = m

for y, z in v do
				w += (z.Position - x).Magnitude
				x = z.Position
			end
		end

if p == "Night Memory Match" then
			return {
				Name = p,
				Waypoints = v,
			}
		end

if w < o then
			const x= {
				Name = p,
				Waypoints = if r then nil else v,
			}

o = w
			n = x
		end
	end

return n
end

ac.Add("toys", function(l, m)
	const n = m == true
	const o = if n then c else b

if os.clock() < o then
		return true
	end

const p = aj.Cache()
	const q, r = j(p, n)

while next(q) and not l.Cancelled do
		const s = (ad.Root.Position - ai.GummyBearShop).Magnitude < 500
		if s and not q["Glue Dispenser"] and not ag.GummyLeave() then
			return false
		end

const t= if s and q["Glue Dispenser"]
			then { Name = "Glue Dispenser" }
			else k(q)

if not t then
			break
		end

const u = q[t.Name]
		const v = t.Name
		q[v] = nil

if not ak.DoToy(v, u, t.Waypoints) then
			if not l.Cancelled then
				g(v)
			end
			return false
		end
		e[v] = nil
	end

if l.Cancelled then
		return false
	end

if n then
		c = os.clock() + r
	else
		b = os.clock() + r
	end

return true
end, nil, { "Passive" })

const function l(m, n, o)
	if m == true and not o then
		ae.Set("toys_enabled", true, true)
	end

table.clear(e)
	table.clear(f)

b, c = 0, 0
	ac.Cancel("toys", af.toys_enabled, ad.Task1, "Cancelled", true)
end

l()
ae.OnChange("toys_enabled", l)

for m, n in h do
	ae.OnChange(n, l)
end

const function m()
	b, c = 0, 0
	ac.Cancel("toys", af.toys_enabled, ad.Task1, "Cancelled", true)
end

ae.OnChange("printer_eggs", m)
ae.OnChange("windshrine_amount", m)

ae.OnChange("windshrine_item", function(n, o, p)
	const q = ad.Notify
	if not p and q and not al.FindItem() then
		q("Wind Shrine", `"{n}" can't be donated`, { Type = "error" })
	end
	m()
end)

ae.OnChange("check_gingerbread_house", a.cB())

return nil
end a.cC=function()local ab=a.cache.cC if not ab then ab={c=aa()}a.cache.cC=ab end return ab.c end end do local function aa()a.b()
local _=a.h()
.State

const ad = a.f()
const ae = ad.Context

const af = a.d()
const ag = a.ag()
const ah = a.aB().Move

const ai = {
	["Gummy Mask"] = ag.GummyBearShop,
Gummyballer=ag.GummyBearShop,
	["Bubble Mask"] = ag.BlueHQ,
	["Tide Popper"] = ag.BlueHQ,
	["Fire Mask"] = ag.RedHQ,
	["Dark Scythe"] = ag.RedHQ,
	["Diamond Mask"] = ag.DiamondMaskShop,
	["Demon Mask"] = ag.LavaShop,
	["Honey Mask"] = ag.MasterRoomShop,
	["Petal Wand"] = ag["Petal Shop"],
}

const aj

= {}

const function ak(al, b)
const c = aj[al]
	if c then
		if os.clock() < c then
			return true
		end

aj[al] = nil
	end

const d = ai[al]
	local e

if not d then
		return true
	end

const f = af.Cache()
	const g = string.find(al, "Mask") ~= nil
	const h = if g then f.Accessories else f.Collectors

for i, j in h do
		if j == al then
			e = true
			break
		end
	end

if not e then
		return true
	end

if not b then
		const i = ad.Console
i.Status(nil, "Equiping", al)
	end

for i = 1, 4 do
		if ah(ai[al], al) then
			task.wait(0.25)
			break
		end

if ae.Cancelled or ae.Cancelled2 then
			return false
		end

if i == 4 then
			aj[al] = os.clock() + 60
			return true
		end
	end

const i= {
		Type = al,
		Category = if g then "Accessory" else "Collector",
	}

if af.Event.ItemPackageEvent("Equip", i) then
		task.wait(0.25)
		return true
	else
		const j = ad.Console
j.Error("Failed to equip", al)

aj[al] = os.clock() + 60
		return true
	end
end

return {
	Equip = ak,

}
end a.cD=function()local ab=a.cache.cD if not ab then ab={c=aa()}a.cache.cD=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.h().State
const ad = a.f()

const ae = a.d()
.Cache
const af = a.cA()
const ag = a.cD().Equip
const ah = a.aB().GummyLeave

const ai = "Honey Wreath"
const aj = 60

local ak = 0

const function al()	const b = workspace.Toys:FindFirstChild(ai)
	const c = if b then b:FindFirstChild"Platform"else nil

if b and c and c:IsA"BasePart"then
		return { Instance = b, Position = c.Position }
	end
	return nil
end

const function b()
if not ac.convert_instant or not ac.convert_allowed_instants[ai] or os.clock() < ak then
		return false
	end

const c = al()
	return c ~= nil and af.GetCooldown(ai, c.Instance, ae()) <= 0
end

ab.Add("wreath", function(c)
	ab.EnabledTasks.wreath = nil

const d = al()
	if not d or not b() then
		return true
	end

if
		ac.convert_honey_mask_wreath
		and not ad.Character:FindFirstChild"Honey Mask"
and not ag"Honey Mask"
then
		return false
	end

const e = ah() and af.DoToy(ai, d)

if not c.Cancelled then
		ak = os.clock() + aj
	end

return e
end, nil, { "Passive" })

return {
	Ready = b,
}
end a.cE=function()local ab=a.cache.cE if not ab then ab={c=aa()}a.cache.cE=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.g()
const ad = a.j()

const ae = a.h()
const af = ae.State

const ag = a.a()
.Players
const ah = a.i()
const ai = a.aM()

ac.Add("follow", function(aj)
	if not ah.Field or not ah.Following then
		const ak = ag:FindFirstChild(af.follow)
		const al = if ak and ak:IsA"Player"then ak.Character else nil
		const b = if al then al:FindFirstChild"HumanoidRootPart"else nil
		const c = if b and b:IsA"BasePart"then ad.Find(b.Position) else nil

if c and c ~= ah.Field and not af.follow_fields_bl[c] then
			ah.Field = c
		end
	end

const ak = ah.Field
	if ak then
		if not af.follow_sprinkler_only or ab.SprinklersField ~= ak then
			if ak ~= ab.FieldName then
				ad.Set(ak, true)
			end

const al = ab.Console			al.Status(true, "Following player in", ak)

return "farm"
		elseif af.follow_sprinkler_only then
			aj.SkipSprinklers = true
		end
	end

return true
end)

const function aj()
	ac.Cancel("follow", af.follow ~= "None", ab.Task1, "Cancelled", true)
end

aj()
ae.OnChange("follow", function()
	ah.Field = nil
	ah.Following = nil

aj()
	ai.FollowPlayer()
end)

return nil
end a.cF=function()local ab=a.cache.cF if not ab then ab={c=aa()}a.cache.cF=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()
const ad = a.h().State

const ae = a.d()
const af = a.j()

ab.Add("planter_field", function()
	const ag = ad.planters_method == "Nectar"
	const ah = ad.planters_manual_planter1_planter

for ai, aj in ae.GetPlanters() do
		const ak = ae.PlanterTypes[aj.Type]

if aj.GrowthPercent < 1 and ak and (ag or ak.DisplayName == ah) then
			const al = af.Find(aj.Pos)

if al then
				if al ~= ac.FieldName then
					af.Set(al, true, true)
				end

const b = ac.Console
b.Status(true, `Farming {al} ({ak.DisplayName})`)
				return "farm"
			end
		end
	end

return true
end)

return nil
end a.cG=function()local ab=a.cache.cG if not ab then ab={c=aa()}a.cache.cG=ab end return ab.c end end do local function aa()
const ab = a.j()
.FieldNames
const ac = a.x().Items
const ad = a.d()
.IsMobReady

return function(ae)	return ab[ae] == true
		and (ae ~= "Stump Field" or not ad"StumpSnail")
		and (ae ~= "Coconut Field" or not ad"CoconutCrab")
		and (ae ~= "Mountain Top Field" or not ac.Mondo)
end
end a.cH=function()local ab=a.cache.cH if not ab then ab={c=aa()}a.cache.cH=ab end return ab.c end end do local function aa()const ab = a.f()
const ac = a.h().State

const ad = a.j()
.FieldNames
const ae = a.cH()
const af = a.d()
.GetBuffTile

const ag = 60

const function ah(ai, aj)	const ak = af(`{ai} Winds`)
	if not ak then
		return 0, 0
	end

const al = ak.TimerDur - (aj - ak.TimerStart)
	return if al > 0 then ak.Combo or 1 else 0, al
end

return function()	const ai = workspace:GetServerTimeNow()
	const aj = ac.winds_fields_bl
	const ak = ac.field

local al, b = if aj[ak] then 0 else ah(ak, ai), math.huge
	local c = if al > 0 then ak else nil

for d in ad do
		if d == ak or aj[d] then
			continue
		end

const e, f = ah(d, ai)

if
			e == 0
			or e < al
			or e == al and f <= b
			or f < ag and d ~= ab.FieldName
			or not ae(d)
		then
			continue
		end

c, al, b = d, e, f
	end

return c, al
end
end a.cI=function()local ab=a.cache.cI if not ab then ab={c=aa()}a.cache.cI=ab end return ab.c end end do local function aa()
const ab= {

White = { "Dandelion Field", "Spider Field", "Coconut Field" },
	Red = { "Pepper Patch", "Mushroom Field", "Strawberry Field", "Rose Field" },
	Blue = { "Pine Tree Forest", "Bamboo Field", "Blue Flower Field", "Stump Field" },
	Green = { "Cactus Field", "Clover Field" },
	Pink = { "Strawberry Field" },
	Black = { "Cactus Field" },
	Yellow = { "Sunflower Field", "Pineapple Patch" },
	Grey = { "Dandelion Field", "Rose Field", "Pumpkin Patch" },
	Cyan = { "Stump Field", "Pumpkin Patch", "Pineapple Patch", "Blue Flower Field" },
	Scarlet = { "Pepper Patch", "Mountain Top Field", "Rose Field" },
	Violet = { "Rose Field", "Clover Field" },
	Merigold = { "Sunflower Field", "Mountain Top Field" },
}

return ab
end a.cJ=function()local ab=a.cache.cJ if not ab then ab={c=aa()}a.cache.cJ=ab end return ab.c end end do local function aa()a.b()

const ac = a.g()
const ad = a.f()

const ae = a.h()
const af = ae.State

const ag = a.y()
const ah = ag.State
const ai = ah.Tasks

const aj = a.j()
const ak = aj.FieldNames

const al = a.cH()
const b = a.cI()
const c = a.cJ()

const d= {
	["Stump Field"] = { "Pine Tree Forest", "Bamboo Field" },
	["Coconut Field"] = { "Spider Field" },
}

const function e(f)
if f then
		for g, h in f do
			if al(h) then
				return h
			end
		end
	end

return nil
end

const function f(g)
local h
local i

if g == "Blue" then
		h, i = af.quest_best_blue_field, aj.ListBlue()
	elseif g == "Red" then
		h, i = af.quest_best_red_field, aj.ListRed()
	elseif g == "White" then
		h, i = af.quest_best_white_field, aj.ListWhite()
	else
		return nil
	end

if not ak[h] then
		h = i[#i]
	end

if not h then
		return nil
	end

return if al(h) then h else e(d[h])
end

const function g(h)
const i = h.Field
	if i then
		return if al(i) then i else nil
	end

const j = h.Color
	if not j then
		return nil
	end

if h.Type ~= "Petals" then
		return f(j)
	end

return if j == "Any" then af.field else e(c[j])
end

const function h(i)
if i.Type == "Duped" then
		return "duped tokens"
	elseif i.Type == "Goo" then
		return "goo"
	end

const j = if i.Type == "Petals" then "petals" else "pollen"
	return if i.Color then `{string.lower(i.Color)} {j}` else j
end

ac.Add("quests", function(i)
	ag.Refresh()
	table.clear(ai)

if af.winds_farm and af.winds_ignore_quests and b() then
		ah.Current = nil
		return true
	end

for j, k in ah.List do
		const l = g(k)
		if not l then
			continue
		end

if l ~= ad.FieldName then
			aj.Set(l, true, true)
		end

if k.Type == "Duped" then
			ai.DupedTokens = true
		elseif k.Type == "Petals" then
			ai.Petals = true
			ai.Blooms = af.quest_near_blooms or nil
		elseif k.Type == "Goo" and af.quest_goo_method == "Gumdrops" then
			i.Gumdrops = true
			ac.EnabledTasks.materials = true
		end

ah.Current = k
		const m = ad.Console
m.Status(true, `Auto Quest: Collecting {h(k)} in {l} ({k.Title})`)
		return "farm"
	end

ah.Current = nil
	return true
end)

const i = a.L()
ae.OnChange("quest_ants", i)
i()

const j = a.Q()
ae.OnChange("quest_near_blooms", j)
j()

const k = a.O()
ae.OnChange("quest_puffs", k)
k()

const function l()
	ag.Reset()
	ac.Cancel("quests", af.quest_enabled, ad.Task1, "Cancelled", true)
end

for m, n in
	{
		"quest_best_blue_field",
		"quest_best_red_field",
		"quest_best_white_field",
		"quest_goo_method",
		"quest_xmas",
		"quest_xmas_prio",
		"quest_pollen",
		"quest_goo",
		"quest_petals",
	}
do
	ae.OnChange(n, l)
end

ae.OnChange("quest_enabled", function()
	l()
	k()
end)

l()
return nil
end a.cK=function()local ab=a.cache.cK if not ab then ab={c=aa()}a.cache.cK=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.h()

const ad = a.f()
const ae = a.j()
const af = a.cI()

ab.Add("winds", function()
	const ag, ah = af()
	if not ag then
		return true
	end

if ag ~= ad.FieldName then
		ae.Set(ag, true, true)
	end

const ai = ad.Console
ai.Status(true, `Farming {ag} (winds x{ah})`)
	return "farm"
end)

const function ag()
	ab.Cancel("winds", ac.State.winds_farm, ad.Task1, "Cancelled", true)
end

ag()
ac.OnChange("winds_farm", ag)
return nil
end a.cL=function()local ab=a.cache.cL if not ab then ab={c=aa()}a.cache.cL=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.h().State
const ad = a.j()
const ae = a.f()

ab.Add("set_field", function()
	const af = ac.field

if af ~= ae.FieldName then
		ad.Set(af, true, true)
	end

const ag = ae.Console
ag.Status(true, `Farming {af}`)
	return "farm"
end)

ab.EnabledTasks.set_field = true
return true
end a.cM=function()local ab=a.cache.cM if not ab then ab={c=aa()}a.cache.cM=ab end return ab.c end end do local function aa()a.b()

const ac = a.g()
const ad = a.h().State

const ae = a.d()
const af = ae.Cache

const ag = a.ag()
const ah = a.a7()
.Run
const ai = a.j()
.Find
const aj = a.cD().Equip
const ak = a.aB().Move
const al = a.cE()
.Ready

const b = a.f()
const c = b.Context

const d = a.a()
const e = d.WaitWhile
const f = d.RunService
const g = d.LocalPlayer

local h const function i()	const j = g.CoreStats.Pollen.Value
	const k = g.CoreStats.Capacity.Value
	const l = j / k * 100

if ad.convert_wait then
		const m = math.min(ad.convert_honey_at, 95)

if not h and l >= m then
			h = os.clock()
		elseif l < m then
			h = nil
		end
	end

return l
end

const function j()
	b.Humanoid.Health = 0
	g.CharacterAdded:Wait()
	c.Cancelled = nil
	task.wait(1)
end

const function k(l)	const m = g.SpawnPos.Value.Position
	const n = b.Root

const o = workspace:GetServerTimeNow()
	const p = l.Whirligig

if (not p or o - p > 180) and (m - n.Position).Magnitude > 9 then
		ae.Event.PlayerActivesCommand{
			Name = "Whirligig",
		}

const function q()
			if c.Cancelled or c.Cancelled2 then
				return false
			end

const r = m.X - n.Position.X
			const s = m.Z - n.Position.Z
			const t = r * r + s * s
			return t >= 81
		end

if not e(q, 4) or c.Cancelled or c.Cancelled2 then
			return false
		end
	end

return true
end

const function l()
if not ad.convert_balloon_bag then
		return false
	elseif not ad.convert_balloon_bloat then
		return true
	end

const m = ae.GetBuffTile"Bubble Bloat"
const n = if m then m.Obj:FindFirstChild"BG"else nil
	const o = if n then n:FindFirstChild"Bar"else nil
	return o ~= nil and o:IsA"Frame"and o.Size.Y.Scale > 0.8
end

const function m(
	n,
	o,
	p,
	q,
	r
)
const s = b.FieldName
	if not s or ae.GetBuffInfo"Festive Blessing"then
		return false
	end

const t = n.Eggs

const u = ad.convert_snowflake
		and p >= ad.convert_snowflake_at
		and (t.Snowflake or 0) > 0
		and (not o.Snowflake or q - o.Snowflake> 3)
		and not ae.GetBuffInfo"Cool Breeze"

const v = ad.convert_coconut_stand
		and ad.convert_coconut_use
		and p >= ad.convert_coconut_use_at
		and (t.Coconut or 0) > 0
		and (not o.Coconut or q - o.Coconut> 10)

if not (u or v) or ai(r.Position) ~= s then
		return false
	end

if u then
		ae.Event.PlayerActivesCommand{ Name = "Snowflake" }
o.Snowflake= q
		return true
	end

if v then
		ae.Event.PlayerActivesCommand{ Name = "Coconut" }
o.Coconut= q
		return true
	end

return false
end

const function n(o, p, q)
if
		o
		and ad.convert_honey_mask
		and not p:FindFirstChild"Honey Mask"
and not aj"Honey Mask"
then
		return "restart"
	end

if o and ad.convert_reset then
		j()
	elseif o and ad.convert_instant and ad.convert_allowed_instants.Whirligig then
		k(q or af().PlayerActiveTimes)
	end

return "balloon"
end

const function o()
const p = b.Task1
	const q = ac.Priorities.wreath
	return p ~= nil and q ~= nil and p.Priority > q and not c.Passive and al()
end

const function p(q, r)
if c.Cancelled or c.Cancelled2 then
		return nil
	end

const s = i()
	const t = if q then af() else nil
	const u = if t then t.PlayerActiveTimes else nil
	const v = workspace:GetServerTimeNow()

if u then
		const w = u["Micro-Converter"]
		const x = u.Coconut

if w and v - w < 5 or x and v - x < 10 then
			return nil
		end
	end

const w = b.Character
	const x = b.Root

if t and u and m(t, u, s, v, x) then
		return nil
	end

if
		q
		and (
			ad.pop_star and (ae.GetBuffInfo"Pop Star Aura"or ae.GetBuffInfo"Tidal Surge")
			or ad.scorching and ae.GetBuffInfo"Scorching Star Aura"
or ad.gummy_star and ae.GetBuffInfo"Gummy Star Aura"
or ae.GetBuffInfo"Festive Blessing"
)
	then
		return nil
	end

if r and s > 0 then
		return "honey"
	end

const y = if ad.convert_balloon then af().HiveBalloon else nil

if r and y and l() then
		return "balloon"
	end

if y then
		const z = ae.GetBuffInfo"Balloon Blessing"
if not z or 3600 - (v - z) <= ad.convert_balloon_at * 60 then
			return n(q, w, u)
		end
	end

if ad.convert_wait and (not h or os.clock() - h < ad.convert_wait_time) then
		return nil
	end

if
		(y or ad.convert_honey)
		and s >= ad.convert_honey_at
		and (
			not ad.convert_field
			or h == 0
			or b.FieldName and ai(x.Position) == b.FieldName
			or (x.Position - ag.MasterRoomShop).Magnitude < 20
		)
	then
		if y and l() then
			return n(q, w, u)
		end

if ad.convert_honey and not ae.GetBuffInfo"Festive Blessing"then
			if q and o() then
				return "wreath"
			end

if ad.convert_reset then
				j()
			end

return "honey"
		end
	end

return nil
end

local q

ac.Add("convert", function(r, s)
	if not q then
		q = g.Honeycomb.Value
	end

if not q or (not s and not ad.convert_honey and not ad.convert_balloon) then
		return true
	end

const t = q.Phase
	const u = q.Platform.Value
	const v = p(true, t.Value ~= "Idle")

if not v and not s then
		return true
	elseif v == "restart" then
		return false
	elseif v == "wreath" and not s then
		ac.EnabledTasks.wreath = true
		return false
	end

const w = b.Console
w.Status(true, "Converting", if s then "honey for rbc" else v)

while p(nil, true) and f.Heartbeat:Wait() do
		if not ak(g.SpawnPos.Value.Position, "Hive") then
			return false
		end

if ad.convert_balloon and ad.convert_enzymes and af().HiveBalloon then
			ah(r, { Skip = true, Enzymes = true })
		end

if ad.convert_cool_breeze and not ae.GetBuffInfo"Cool Breeze"then
			const x = af()
			const y = x.PlayerActiveTimes
			const z = workspace:GetServerTimeNow()

if (x.Eggs.Snowflake or 0) > 0 and (not y.Snowflake or z - y.Snowflake> 3) then
				ae.Event.PlayerActivesCommand{ Name = "Snowflake" }
y.Snowflake= z
			end
		end

if u and t.Value == "Idle" then
			ae.Button("Hives", nil, g, u)

e(function()
				return t.Value == "Idle"
			end, 2)

if t.Value == "Idle" then
				w.Error"Failed to press convert button"
end
		end

if ad.convert_festive_gift then

end

e(function()
			return not c.Cancelled
		end, 1)
	end

e(function()
		return not c.Cancelled
	end, 5)

return not c.Cancelled
end, true, { "ComboField", "NoField", "SkipConvert" })

ac.EnabledTasks.convert = true
return nil
end a.cN=function()local ab=a.cache.cN if not ab then ab={c=aa()}a.cache.cN=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.cD().Equip

const ad = a.f()
const ae = a.h()
const af = ae.State

ab.Add("mask", function(ag)
	const ah = af.convert_default_mask
	const ai = ad.Character

const aj = not ai:FindFirstChild(ah) and not ac(ah)
	return not aj
end, true, { "ComboField", "SkipMask" })

const function ag()
	const ah = af.convert_honey_mask or af.convert_honey_mask_wreath
	ab.Cancel("mask", ah, ad.Task2, "Cancelled2", true)
end

ag()
ae.OnChange("convert_honey_mask", ag)
ae.OnChange("convert_honey_mask_wreath", ag)
return nil
end a.cO=function()local ab=a.cache.cO if not ab then ab={c=aa()}a.cache.cO=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.aB()
const ae = a.aA().Pathfind
const af = a.j()

ab.Add("movetofield", function(ag)
	const ah = ac.Root
	const ai = ah.Position

const aj = ac.FieldName
	local ak = ac.FieldPosition

if not aj or not ak then
		return false
	end

if af.Find(ai) == aj then
		return true
	end

if not ad.GummyLeave() then
		return false
	end

const al = ag.Origin
	if al and af.Find(al) == aj then
		ak = al
	elseif aj == "Coconut Field" then
		ak += Vector3.new(0, 0, -10)
	end

if not ae(ak, aj) then
		return false
	end

return af.Find(ah.Position) == aj
end, true, { "NoField" })

ab.EnabledTasks.movetofield = true
return nil
end a.cP=function()local ab=a.cache.cP if not ab then ab={c=aa()}a.cache.cP=ab end return ab.c end end do local function aa()a.b()

return function(ac)
const ad = ac.Avoid or {}
	ac.Avoid = ad

ac.SkipMask = true
	ac.SkipMats = true
	ac.SkipConvert = true
	ac.SkipSprinklers = true
	ac.SkipAvoidMobs = true
	ac.SkipStatus = true

return ad
end
end a.cQ=function()local ab=a.cache.cQ if not ab then ab={c=aa()}a.cache.cQ=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.x().Items

const af = a.a7()
.Run
const ag = a.cQ()

local ah
ab.Add("avoidmondo", function(ai)
	if ac.FieldName ~= "Mountain Top Field" then
		ah = nil
		return true
	end

const aj = ae.Mondo
	if not aj then
		ab.EnabledTasks.avoidmondo = nil
		ah = nil
		return true
	end

if not ah or not ah.Parent then
		const ak = aj:FindFirstChild"HumanoidRootPart"
ah = if ak and ak:IsA"BasePart"then ak else nil
	end

if not ah then
		return true
	end

const ak = if ad.stingers then ad.stingers_wl["Mondo Chick"] else nil
	const al = if ad.starsaw then ad.starsaw_wl["Mondo Chick"] else nil

if ak or al then
		af(ai, {
			Skip = true,
			Stingers = ak,
			StarSaw = al,
		})
	end

const b = ag(ai)
	b[ah] = 40

ai.Range = nil
	return true
end, true, { "NoField" })
return nil
end a.cR=function()local ab=a.cache.cR if not ab then ab={c=aa()}a.cache.cR=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()
const ad = a.h().State
const ae = a.x().Items
const af = a.a()
.LocalPlayer

const ag = a.a7()
.Run
const ah = a.cQ()

local ai
ab.Add("avoidsnail", function(aj)
	const ak = ae.StumpSnail

if not ak then
		ab.EnabledTasks.avoidsnail = nil
		ai = nil
		return true
	end

if ac.FieldName ~= "Stump Field" then
		ai = nil
		return true
	end

if ai and not ai.Parent then
		ai = nil
	end

if not ai then
		const al = ak:FindFirstChild"Target"		const b = ak:FindFirstChild"HumanoidRootPart"

if b and b:IsA"BasePart"and al and al:IsA"ObjectValue"then
			const c = al.Value

if c and c.Name == af.Name then
				ai = b
			end
		end
	end

if not ai then
		return true
	end

local al = if ad.stingers then ad.stingers_wl["Stump Snail"] else nil
	local b = if ad.starsaw then ad.starsaw_wl["Stump Snail"] else nil

if al or b then
		ag(aj, {
			Skip = true,
			Stingers = al,
			StarSaw = b,
		})
	end

const c = ah(aj)
	c[ai] = 25

aj.Range = nil
	return true
end, true, { "NoField" })
return nil
end a.cS=function()local ab=a.cache.cS if not ab then ab={c=aa()}a.cache.cS=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.x().Items
const ae = a.cQ()

ab.Add("avoidvicious", function(af)
	const ag = ad.Vicious

if not ag then
		ab.EnabledTasks.avoidvicious = nil
		return true
	end

if ag.Field ~= ac.FieldName then
		return true
	end

const ah = ae(af)
	for ai, aj in ad.Avoid do
		ah[ai] = aj
	end

af.Origin = ag.Root.Position
	af.Range = 30

local ai = workspace.Particles.WTs:FindFirstChild"WaitingThorn"
if ai and ai:IsA"BasePart"then
		af.NoFarm = true
		af.Origin = ai.Position + Vector3.new(0, 0, 5)
		af.Range = 6
	end

return true
end, true, { "NoField" })
return nil
end a.cT=function()local ab=a.cache.cT if not ab then ab={c=aa()}a.cache.cT=ab end return ab.c end end do local function aa()a.b()

const ac = a.g()
const ad = a.f()

const ae = a.cQ()
const af = a.x().Items.Aphid

local ag
local ah

ac.Add("avoidaphid", function(ai)
	if ag and ah and (not ag.Parent or ah.Field ~= ad.FieldName) then
		ag = nil
		ah = nil
	end

if not ag then
		for aj, ak in af do
			if ak.Field == ad.FieldName then
				ag = aj
				ah = ak
				break
			end
		end
	end

const aj = ag
	const ak = ah

if not aj or not ak then
		return true
	end

const al = ae(ai)
	al[ak.Root] = 20

ai.Origin = ak.Root.Position
	ai.Range = 60

return true
end, true, { "NoField" })
return nil
end a.cU=function()local ab=a.cache.cU if not ab then ab={c=aa()}a.cache.cU=ab end return ab.c end end do local function aa()

return nil
end a.cV=function()local ab=a.cache.cV if not ab then ab={c=aa()}a.cache.cV=ab end return ab.c end end do local function aa()a.b()

return function(ac, ad, ae)
const af, ag, ah = ad.X, ad.Y, ad.Z
	const ai = ae.X - af
	const aj = ae.Y - ag
	const ak = ae.Z - ah

const al = ai * ai + aj * aj + ak * ak

for b, c in ac do
		const d = if typeof(b) == "Vector3" then b else b.Position
		const e = c * c

const f, g, h = d.X - af, d.Y - ag, d.Z - ah

const i, j, k = f - ai, g - aj, h - ak
		if i * i + j * j + k * k < e then return true end

const l = f * f + g * g + h * h
		if l <= e then continue end

const m = f * ai + g * aj + h * ak

if m > 0 and m < al then
			const n = m / al

const o = f - ai * n
			const p = g - aj * n
			const q = h - ak * n

if o * o + p * p + q * q < e then
				return true
			end
		end
	end

return false
end
end a.cW=function()local ab=a.cache.cW if not ab then ab={c=aa()}a.cache.cW=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.a()
.RunService

return function(
	ae,
	af,
	ag,
	ah,
	ai)
const aj, ak = ac.Root, ac.Humanoid
	local al = aj.Position

const b = os.clock()
	local c = 0

while true do
		if ae.Cancelled or ae.Cancelled2 or not af[ag] then
			return false
		end

const d = aj.Position
		const e = ag.X - d.X
		const f = ag.Z - d.Z
		const g = e * e + f * f

if g < ah then
			break
		end

ak:Move(Vector3.new(e, 0, f).Unit, false)
		const h = ad.PreRender:Wait()

const i = aj.Position
		const j = i - al

if os.clock() - b > 0.2 and j:Dot(j) < 0.01 then
			c += h
			if c > 0.1 then
				return true
			end
		else
			al = i
			c = 0
		end
	end

while not ae.Cancelled and not ae.Cancelled2 and af[ag] do
		if ai then
			ak:Move(Vector3.zero, false)
			ad.PreRender:Wait()
		else
			ad.Heartbeat:Wait()
		end
	end

return true
end
end a.cX=function()local ab=a.cache.cX if not ab then ab={c=aa()}a.cache.cX=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.x().Items.ComboCoconut

const af = a.G()
const ag = a.cW()

const ah = a.d()
.GetBuffInfo
const ai = a.cX()

ab.Add("combo", function(aj, ak)
	if not next(ae) then
		ab.EnabledTasks.combo = nil
		return true
	end

const al = ac.FieldName
	if not al then return false end

if ad.combo_amount < 100 then
		const b, c = ah"Coconut Combo"
		if b and c and workspace:GetServerTimeNow() - b < 10 and c >= ad.combo_amount then
			return true
		end
	end

const b = ac.Humanoid.WalkSpeed
	const c = ac.Root.Position

const d = os.clock()
	local e

for f, g in ae do
		if af(f, g, ae, f) ~= al then
			continue
		end

if ak then
			const h = f.X - c.X
			const i = f.Z - c.Z
			const j = h * h + i * i

const k = math.sqrt(j) / b
			const l = d + k

if g.End - l > 1 then
				continue
			end
		end

if aj.Avoid and ag(aj.Avoid, c, f) then
			continue
		end

e = f
		break
	end

if not e then
		return true
	end

return ai(aj, ae, e, 64, ak)
end, true, { "NoFarm", "NoWait" })
return nil
end a.cY=function()local ab=a.cache.cY if not ab then ab={c=aa()}a.cache.cY=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()
const ad = a.h().State
const ae = a.i()

const af = a.E()
const ag = a.aB().FarmParticle

const ah = a.d()
const ai = ah.Event
const aj = ah.Cache

const ak= {
	["Silver Soakers"] = {
		Vector3.new(-12, 0, -12),
		Vector3.new(12, 0, 12),
	},
	["Golden Gushers"] = {
		Vector3.new(12, 0, -12),
		Vector3.new(-16, 0, -12),
		Vector3.new(0, 0, 12),
	},
	["Diamond Drenchers"] = {
		Vector3.new(-16, 0, 0),
		Vector3.new(16, 0, 0),
		Vector3.new(0, 0, 16),
		Vector3.new(0, 0, -16),
	},
}

ab.Add("sprinklers", function(al)
	const b = ac.FieldName
	const c = ac.FieldPosition

if not b or not c then
		return true
	end

const d = ad.follow ~= "None" and ad.follow_sprinkler_only
	if ac.SprinklersField == b or d and ae.Field ~= b then
		return true
	end

const e = aj().EquippedSprinkler
	local f

if al.OneSprinkler and al.Origin then
		f = { al.Origin }
	elseif e == "The Supreme Saturator" or e == "Basic Sprinkler" then
		f = { c }
	else

const g = if e then ak[e] else nil
		if not g then return true end

f = {}
		for h, i in g do
			f[h] = c + i
		end
	end

const g = #f
	for h, i in f do
		if al.Cancelled or al.Cancelled2 or not ag(i, 4) then
			return false
		end

task.wait(0.1)
		if h > 1 then
			af.Jump()
			task.wait(0.2)
		end

af.WaitUntilLanded(ac.Character, ac.Humanoid)
		if al.Cancelled or al.Cancelled2 then
			return false
		end

ai.PlayerActivesCommand{
			Name = "Sprinkler Builder",
		}

if h < g then
			task.wait(0.8)
		end
	end

ac.SprinklersField = b
	return true
end, true, { "ComboField", "NoFarm", "SkipSprinklers" })
return nil
end a.cZ=function()local ab=a.cache.cZ if not ab then ab={c=aa()}a.cache.cZ=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.a7()
.Run

const ad = a.f()
const ae = a.h()const af = ae.State

ab.Add("materials", function(ag)
	if not af.materials and not ag.Gumdrops then
		ab.EnabledTasks.materials = nil
		return true
	end

return ac(ag, {
		Gumdrops = ag.Gumdrops,
	})
end, true, { "SkipMats" })

const function ag()
	ab.Cancel("materials", af.materials, ad.Task2, "Cancelled2", true)
end

ag()
ae.OnChange("materials", ag)
return nil
end a.c_=function()local ab=a.cache.c_ if not ab then ab={c=aa()}a.cache.c_=ab end return ab.c end end do local function aa()
return function(ab, ac, ad)
	if ac and ad then
		const ae = ab.X - ac.X
		const af = ab.Z - ac.Z
		const ag = ae * ae + af * af

if ag > ad * ad then
			return false
		end
	end

return true
end
end a.c0=function()local ab=a.cache.c0 if not ab then ab={c=aa()}a.cache.c0=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.x().Items
const ae = ad.Flame

const af = a.G()
const ag = a.c0()
const ah = a.cW()

const ai = a.h().State
const aj = a.d()
.GetBuffInfo
const ak = a.aB().FarmParticle

const al = 15
const b = al * al

ab.Add("xflame", function(c)
	const d = ac.FieldName
	const e = ac.FieldPosition
	const f = ac.FieldSize

if not d or not e or not f then
		return false
	end
local g, h =aj"Scorching Star Aura"
if not h or ai.scorching_score ~= 0 and h > ai.scorching_score then
		return true
	end

const i, j = aj"Precision"
const k = i and ai.precise and j == 10 and workspace:GetServerTimeNow() - i > 40

if k then

if ab.EnabledTasks.precise then
			const l = ad.Precise
			const m = ad.PreciseCollected

if not next(l) then
				ab.EnabledTasks.preciseavoid = nil
				ab.EnabledTasks.precisemaintain = nil
				ab.EnabledTasks.precise = nil
			else
				const n = ac.Humanoid.WalkSpeed
				const o = ac.Root.Position

local p
				local q, r

for s, t in l do
					if t.Touched or t.Field ~= d or m[s] then
						continue
					end

const u = t.Position
					const v = u.X - o.X
					const w = u.Z - o.Z
					const x = v * v + w * w

if t.End - os.clock() - 0.5 < math.sqrt(x) / n then
						continue
					end

if r and x >= r or c.Avoid and ah(c.Avoid, o, u) then
						continue
					end

p = s
					q = u
					r = x
				end

if q then
					ak(q, 6, l, p, nil, true)
					return false
				end
			end
		end

const l = ad.Field[d]
		if not l then
			return false
		end

const m = l.BuffToken
		const n = ac.Root.Position

local o
		local p, q

for r, s in m do
			const t = s.Pos
			if s.Name ~= "Precision" or not c.IgnoreHeight and math.abs(t.Y - n.Y) > 6 then
				continue
			end

const u = t.X - n.X
			const v = t.Z - n.Z
			const w = u * u + v * v

if q and w >= q or c.Avoid and ah(c.Avoid, n, t) then
				continue
			end

o = r
			p = t
			q = w
		end

if p and not ak(p, 4, m, o, true) then
			return true
		end
	end

const l = {}

for m, n in ae do

if af(m, n, ae, m) ~= d
			or not ag(m, c.Origin, c.Range)
		then
			continue
		end

l[m] = true
	end

const m = ac.Root.Position
	const n = m.Y

const o = f.X * 0.5
	const p = f.Z * 0.5

local q = 0
	local r, s

for t = e.X - o, e.X + o, 3 do
		for u = e.Z - p, e.Z + p, 3 do
			local v = 0
			local w = 0

for x in l do
				const y = x.X - t
				const z = x.Z - u
				const A = y * y + z * z

if A <= b then
					v += 1
					w += A
				end
			end

if
				(v > q or s and v == q and v > 0 and w < s)
				and not (c.Avoid and ah(c.Avoid, m, Vector3.new(t, n, u)))
			then
				s = w
				q = v
				r = Vector3.new(t, 0, u)
			end
		end
	end

return if r then ak(r, 5) else true
end, true, { "NoFarm" })
return nil
end a.c1=function()local ab=a.cache.c1 if not ab then ab={c=aa()}a.cache.c1=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.x().Items
const ae = ad.Precise

const af = a.h().State
const ag = a.cW()

const ah = a.aB().FarmParticle
const ai = a.d()
.GetBuffInfo
const aj = a.a()
.WaitWhile

ab.Add("xflamelineup", function(ak)
	const al = ac.FieldName
	const b = ac.FieldPosition

if not al or not b then
		return false
	end

const c = ad.XFlame
	const d = ad.Scorching

if
		not c or c < 18
		or not ai"Scorching Star Aura"and (not d or d < af.xflame_tokens)
	then
		return true
	end

const e = if c >= 22 then 30 else 40
	ak.Range = e

ak.Origin = b
	ak.XFlame = true

if not ab.EnabledTasks.precise then
		return true
	end

if not next(ae) then
		ab.EnabledTasks.preciseavoid = nil
		ab.EnabledTasks.precisemaintain = nil
		ab.EnabledTasks.precise = nil
		return false
	end

const f = ac.Humanoid.WalkSpeed
	const g = ac.Root.Position

local h
	local i, j

for k, l in ae do
		if l.Field ~= al then
			continue
		end

const m = l.Position
		const n = m.X - b.X
		const o = m.Z - b.Z
		const p = n * n + o * o

const q = Vector3.new(m.X - g.X, 0, m.Z - g.Z).Magnitude

if l.End - os.clock() - 0.5 < q / f then
			continue
		end

if
			j and p >= j
			or p > e * e
			or ak.Avoid and ag(ak.Avoid, g, m)
		then
			continue
		end

h = k
		i = m
		j = p
	end

if not i or not ah(i, 6, ae, h, nil, true) then
		return true
	end

aj(function()
		return not ak.Cancelled and not ak.Cancelled2 and h ~= nil and ae[h] ~= nil
	end, 4)

return true
end, true, { "Avoid", "NoFarm", "Range", "Origin" })
return nil
end a.c2=function()local ab=a.cache.c2 if not ab then ab={c=aa()}a.cache.c2=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.d()
.GetBuffInfo

const af = a.x().Items
const ag = af.PreciseCollected
const ah = af.PreciseGroup
const ai = af.Precise

const aj = a.c0()
const ak = a.cW()

const al = a.a()
const b = al.LocalPlayer.CoreStats
const c = b.Capacity
const d = b.Pollen

ab.Add("preciseavoid", function(e)
	if not next(ai) then
		ab.EnabledTasks.preciseavoid = nil
		ab.EnabledTasks.precisemaintain = nil
		ab.EnabledTasks.precise = nil
		return false
	end

const f = ac.FieldName
	if not f then return false end

const g = ad.convert_precise_stand
		and d.Value / c.Value * 100 >= ad.convert_precise_stand_at

if not ad.precise and not g then
		return true
	end

const h, i = ae"Precision"

local j = if ad.scorching then ae"Scorching Star Aura"else nil

if j then
		local k = 0
		for l in af.PreciseMark do
			k += 1
		end

if k < 3 then
			j = false
		end
	end

const k = h
		and not j
		and ad.precise_mark
		and i == 10
		and workspace:GetServerTimeNow() - h < 30

const l = ac.Humanoid.WalkSpeed
	const m = ac.Root.Position

local n, o
	local p, q

for r, s in ai do
		if s.Touched or s.Field ~= f or ag[r] then
			continue
		end

local t = "Collect"
		if k then
			t = nil
			local u = 0
			const v = ah[r]

for w, x in ah do
				if v == x then
					u += 1
					const y = ai[w]

if y and not y.Mark and y.Touched then
						t = "Collect"
					end
				end
			end

if not t then
				if u == 3 and s.Mark then
					t = "Purple"
				else
					const w = e.Avoid or {}
					e.Avoid = w

w[s.Position] = 8
				end
			end
		end

if t then
			const u = s.Position
			const v = u.X - m.X
			const w = u.Z - m.Z
			const x = v * v + w * w

if s.End - os.clock() - 0.5 < math.sqrt(x) / l then
				continue
			end

if
				q and x >= q
				or e.XFlame and not aj(u, e.Origin, e.Range)
				or e.Avoid and ak(e.Avoid, m, u)
			then
				continue
			end

n = r
			p = u
			q = x
			o = t
		end
	end

if n and o and p then
		e.Precise = {
			ID = n,
			Action = o,
			Pos = p,
		}
	end

return true
end, true, { "NoFarm" })
return nil
end a.c3=function()local ab=a.cache.c3 if not ab then ab={c=aa()}a.cache.c3=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()
const ad = a.d()
.GetBuffInfo

ab.Add("precisemaintain", function(ae)
	if not ae.Precise then
		return true
	end

const af, ag = ad"Precision"	if af and ag and ag >= 10 and workspace:GetServerTimeNow() - af <= 40 then
		return true
	end

for ah, ai in ab.Fallback do
		if ai.Name == "precise" then
			ac.Task2 = ai
			return ai.FN(ae)
		end
	end

return true
end, true, { "NoFarm" })
return nil
end a.c4=function()local ab=a.cache.c4 if not ab then ab={c=aa()}a.cache.c4=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.cX()
const ae = a.G()
const af = a.c0()
const ag = a.cW()

const function ah(ai, aj)
const ak, al = aj.X - ai.X, aj.Z - ai.Z
	return math.sqrt(ak * ak + al * al)
end

const function ai(aj, ak, al)
return ak < aj.ArriveTime and (not al or aj.EndTime - ak <= 1)
end

const function aj(ak, al, b, c)
return ak > b or (ak == b and al < c)
end

return function(
	ak,
	al,
	b,
	c,
	d,
	e,
	f,
	g
)
const h = math.sqrt(d)

while not ak.Cancelled and not ak.Cancelled2 do
		const i = ac.Root.Position
		const j = ac.Humanoid.WalkSpeed

const k = os.clock()
		const l = ak.Avoid
		const m= {}

for n, o in al do
			const p = math.min(o.Start + c, o.End)
			if p <= k or (e and not af(n, ak.Origin, ak.Range)) then
				continue
			end

if ae(n, o, al, n) == b then
				m[#m + 1] = { Pos = n, ArriveTime = p, EndTime = o.End }
			end
		end

table.sort(m, function(n, o)
			return n.EndTime < o.EndTime
		end)

const n = #m
		local o, p, q = 0, math.huge, math.huge

const r = table.create(n, 1)
		const s = table.create(n, 0)
		local t

for u = n, 1, -1 do
			const v = m[u]
			const w = v.Pos

local x = v.EndTime
			local y = 1

if j > 0 then
				for z = u + 1, n do
					const A = m[z]
					if A.ArriveTime <= v.EndTime then
						continue
					end

const B = 1 + r[z]
					const C = s[z]

if not aj(B, C, y, x) then
						continue
					end

const D = ah(w, A.Pos)
					const E = v.EndTime + D / j

if
						not ai(A, E, f)
						or l and ag(l, w, A.Pos)
					then
						continue
					end

y = B
					x = C
				end
			end

r[u] = y
			s[u] = x

if aj(o, p, y, x) then
				continue
			end

const z = o == y and p == x
			const A = ah(i, w)

const B = if A < h
				then k
				elseif j > 0 then k + (A - h + 0.1) / j
				else math.huge

if
				not ai(v, B, f)
				or (z and B >= q)
				or l and ag(l, i, w)
			then
				continue
			end

t = w
			o = y
			p = x
			q = B
		end

if not t then
			return true
		end

if g then
			ak.Priority = g
		end

if not ad(ak, al, t, d, f) then
			return false
		end
	end

return true
end
end a.c5=function()local ab=a.cache.c5 if not ab then ab={c=aa()}a.cache.c5=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.x().Items.Shower
const ae = a.x().Items.Meteor
const af = a.c5()
const ag = a.cX()
const ah = a.j()

ab.Add("showers", function(ai, aj)
	if not next(ad) and not next(ae) then
		ab.EnabledTasks.showers = nil
		return true
	end

local ak = ac.FieldName
	if not ak then return false end

const al = os.clock()
	const b = ac.Root
	const c = math.max(1, ac.Humanoid.WalkSpeed)
	local d, e

for f, g in ae do
		const h = g and g.Impact
		if not h or h <= al + 0.1 then
			continue
		end

const i, j = f.X - b.Position.X, f.Z - b.Position.Z
		const k = math.sqrt(i * i + j * j) / c
		if al + k > h - 0.15 then
			continue
		end

if not e or h < e.Impact then
			d, e = f, g
		end
	end

if d and e then
		const f = ah.Find(d)
		if f then
			if f ~= ak then
				ah.Set(f, true)
			end
			const g = math.clamp(tonumber(e.Radius) or 4, 1.5, 12)
			return ag(ai, ae, d, math.max(4, (g - 0.75) ^ 2), true)
		end
	end

return af(ai, ad, ak, 1.75, 25, true, aj)
end, true, { "NoFarm", "NoWait" })
return nil
end a.c6=function()local ab=a.cache.c6 if not ab then ab={c=aa()}a.cache.c6=ab end return ab.c end end do local function aa()a.b()

const ac = 3
const ad = (ac * 2) ^ 2
const ae = 1

const function af(ag, ah, ai)
	ag[ah][ai] = ""
	ag[ai][ah] = ""
end

const function ag(ah, ai)
const aj = if ai > ac then ai - ac else ai
	const ak = aj // ac
	const al = ah - (ak * ac) * 0.5
	return al, ak + 1
end

const function ah(ai, aj)
const ak, al, b = aj.X, aj.Y, aj.Z

for c, d in ai do
		const e = d.X - ak
		const f = d.Y - al
		const g = d.Z - b

if e * e + f * f + g * g < d.RadiusSquared then
			return true
		end
	end

return false
end

return function(ai, aj, ak)
	const al, b = ag(ai.X, aj.X)
	const c, d = ag(ai.Z, aj.Z)
	const e = math.floor(ai.Y - aj.Y * 0.5 + ae)

const f= {}
	const g= {}

const h= {}
	const i= {}

if ak then
		for j, k in ak do
			const l = if typeof(j) == "Vector3" then j else j.Position

table.insert(i, {
				X = l.X,
				Y = l.Y,
				Z = l.Z,
				RadiusSquared = k * k,
			})
		end
	end

const j = #i > 0
	local k = 1

for l = 1, b do
		const m = math.floor(al + ac * (l - 1))
		const n= {}

for o = 1, d do
			const p = math.floor(c + ac * (o - 1))
			const q = Vector3.new(m, e, p)

if not j or not ah(i, q) then
				const r = k
				k += 1

f[r] = q
				g[r] = {}
				n[o] = r
			end
		end

h[l] = n
	end

for l = 1, b do
		const m = h[l - 1]
		const n = h[l]
		const o = h[l + 1]

for p = 1, d do

const q = n[p]
			if not q then continue end

const r = n[p + 1]
			if r then
				af(g, q, r)
			end

if o then
				const s = o[p]
				if s then
					af(g, q, s)
				end

const t = o[p + 1]
				if t then
					af(g, q, t)
				end
			end

if m then
				const s = m[p + 1]
				if s then
					af(g, q, s)
				end
			end
		end
	end

const l= {}
	local m = 0

for n = 1, b do
		const o = h[n]
		const p = n == 1 or n == b

for q = 1, d do

const r = o[q]
			if not r then continue end

if not next(g[r]) then
				f[r] = nil
				g[r] = nil
			elseif p or q == 1 or q == d then
				m += 1
				l[m] = r
			end
		end
	end

for n = 1, m - 1 do
		const o = l[n]
		const p = g[o]
		const q = f[o]
		const r, s, t = q.X, q.Y, q.Z

for u = n + 1, m do
			const v = l[u]

if not p[v] then
				const w = f[v]
				const x = w.X - r
				const y = w.Y - s
				const z = w.Z - t

if x * x + y * y + z * z < ad then
					af(g, o, v)
				end
			end
		end
	end

return f, g
end
end a.c7=function()local ab=a.cache.c7 if not ab then ab={c=aa()}a.cache.c7=ab end return ab.c end end do local function aa()a.b()

const ac = a.c7()

local ad

const function ae(af, ag, ah, ai)
if af.FieldPosition ~= ag or af.FieldSize ~= ah then
		return false
	end

local aj = 0

if ai then
		for ak, al in ai do
			aj += 1

if
				af.Avoid[ak] ~= al
				or typeof(ak) ~= "Vector3" and af.Positions[ak] ~= ak.Position
			then
				return false
			end
		end
	end

return aj == af.AvoidCount
end

return function(af, ag, ah)
const ai = ad
	if ai and ae(ai, af, ag, ah) then
		return ai
	end

const aj= {}
	local ak = 0

if ah then
		for al in ah do
			ak += 1
			if typeof(al) ~= "Vector3" then
				aj[al] = al.Position
			end
		end
	end

const al, b = ac(af, ag, ah)
	const c = {}

for d in al do
		table.insert(c, d)
	end

const d= {
		FieldPosition = af,
		FieldSize = ag,
		Avoid = if ah then table.clone(ah) else {},
		Positions = aj,
		AvoidCount = ak,
		Waypoints = al,
		Connections = b,
		PointIds = c,
	}

ad = d
	return d
end
end a.c8=function()local ab=a.cache.c8 if not ab then ab={c=aa()}a.cache.c8=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.aB().FarmParticle
const af = a.cW()

const ag = a.x().Items
const ah = ag.Precise
const ai = ag.PreciseCollected

const aj = a.c8()
const ak = a.aA().GetPath
const al = a.d()
.GetBuffInfo

const b = a.a()
const c = b.RunService
const d = b.WaitWhile

const e = b.LocalPlayer.CoreStats
const f = e.Capacity
const g = e.Pollen

ab.Add("precise", function(h)
	const i = h.Precise
	if not i then
		return true
	end

local j = ad.convert_precise_stand
		and g.Value / f.Value * 100 >= ad.convert_precise_stand_at

local k = i.ID
	local l = i.Pos

if i.Action == "Purple" then
		const m = ac.FieldPosition
		const n = ac.FieldSize

if not m or not n then
			return true
		end

const o = aj(m, n, h.Avoid)
		const p = ak(ac.Root.Position, l, nil, nil, o.Waypoints, o.Connections)

if h.Cancelled or h.Cancelled2 then
			return false
		elseif not p then
			const q = ac.Console			q.Warn"No path to precise found"

ai[k] = true
			return false
		else
			for q, r in p do
				if not ae(r.Position, 4, ah, k) then
					return false
				end
			end

j = ad.convert_precise_stand
				and g.Value / f.Value * 100 >= ad.convert_precise_stand_at

ai[k] = true

if j or ad.convert_precise_stand and not al"Scorching Star Aura"then
				h.Priority = ab.Priorities.preciseavoid
				const q = os.clock() + 4

while not h.Cancelled and not h.Cancelled2 and ah[k] and os.clock() < q do
					c.Heartbeat:Wait()
				end
			end

return true
		end
	elseif j then

const m = ac.FieldName
		if not m then return false end

const n = ac.Root
		const o = ac.Humanoid.WalkSpeed
		const p = os.clock() + 4

while l and os.clock() < p and c.Heartbeat:Wait() do
			if not ae(l, 6, ah, k, nil, true) then
				return false
			end

local q, r = 0, 0
			local s, t, u

for v, w in ah do
				r += 1

if
					not w.Touched
					and w.Field == m
					and not ai[v]
					and not (h.Avoid and af(h.Avoid, n.Position, w.Position))
				then
					const x = w.Position.X - n.Position.X
					const y = w.Position.Z - n.Position.Z
					const z = x * x + y * y

if w.End - os.clock() - 0.5 < math.sqrt(z) / o then
						continue
					end

q += 1
					if not u or z < u then
						t = w.Position
						u = z
						s = v
					end
				end
			end

if r > 2 and q == 0 then
				h.Priority = ab.Priorities.preciseavoid

d(function()
					return not h.Cancelled and not h.Cancelled2 and k ~= nil and ah[k] ~= nil
				end, 4)

return true
			else
				l = t
				k = s
			end
		end
	elseif not ae(l, 6, ah, k, nil, true) then
		return true
	end

return true
end, true, { "NoFarm" })
return nil
end a.c9=function()local ab=a.cache.c9 if not ab then ab={c=aa()}a.cache.c9=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.h()
const ad = a.f()

const ae = a.x().Items
const af = ae.DupedSmiley

const ag = a.bj()
const ah = a.S()

const ai = a.aB().FarmParticle
const aj = a.d()
.GetBuffInfo

const ak = a.G()
const al = a.c0()
const b = a.cW()

const c = a.a()
const d = c.RunService
const e = c.WaitWhile

const f = {
	scorching = "Scorching Star Aura",
	inspire = "Inspire",
	focus = "Focus",
	red = "Red Boost",
	blue = "Blue Boost",
}

ab.Add("dupedsmiley", function(g)
	if not next(af) then
		ab.EnabledTasks.dupedsmiley = nil
		return false
	end

const h = ad.FieldName
	if not h then return false end

local i = true
	if ac.State.smiley then
		for j, k in ag do
			const l = k.value
			if not ac.Values[`smiley_{l}`] then
				continue
			end

if l == "morph" then
				for m in ah do
					if aj(m) then
						i = false
						break
					end
				end

if not i then
					break
				end
			elseif l == "love" and not aj"Baby Love"then
				i = false
				break
			elseif f[l] then
				const m = ac.Values[`smiley_{l}_min`]
				if type(m) ~= "number" then
					continue
				end
local n, o =aj(f[l])
				if not o or o < m then
					i = false
					break
				end
			elseif l == "duped" then
				local m = 0

for n in ae.DupedIdMap do
					m += 1
				end

if m < ac.State.smiley_duped_min then
					i = false
					break
				end
			elseif l == "marks" then
				local m = 0

for n in ae.Mark do
					m += 1
				end

if m < ac.State.smiley_marks_min then
					i = false
					break
				end
			end
		end
	end

const j = ad.Root.Position

local k
	local l, m

for n, o in af do
		if not i and o.End - os.clock() > 6 then
			continue
		end

const p = o.Position
		if ak(p, o, af, n) ~= h then
			continue
		end

const q = p.X - j.X
		const r = p.Z - j.Z
		const s = q * q + r * r

if
			m and s >= m
			or g.XFlame and not al(p, g.Origin, g.Range)
			or g.Avoid and b(g.Avoid, j, p)
		then
			continue
		end

k = n
		l = o
		m = s
	end

if not l then
		return true
	end

if not ai(l.Position, 4, af, k) then
		return false
	end

e(function()
		return not g.Cancelled
			and not g.Cancelled2
			and l ~= nil
			and not l.ChargeStart
			and k ~= nil
			and af[k] ~= nil
	end, 1.5)

while
		not g.Cancelled
		and not g.Cancelled2
		and l.ChargeStart
		and os.clock() - l.ChargeStart < 1
	do
		d.Heartbeat:Wait()
	end

return not g.Cancelled and not g.Cancelled2
end, true, { "NoFarm" })
return nil
end a.da=function()local ab=a.cache.da if not ab then ab={c=aa()}a.cache.da=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.y()
.State.Tasks

const af = a.x().Items.DupedBear
const ag = a.S()

const ah = a.aB().FarmParticle
const ai = a.d()
.GetBuffInfo

const aj = a.G()
const ak = a.c0()
const al = a.cW()

const b = a.a()
const c = b.RunService
const d = b.WaitWhile

const e = {}
for f, g in ag do
	e[g] = f
end

ab.Add("dupedbear", function(f)
	if not next(af) then
		ab.EnabledTasks.dupedbear = nil
		return false
	end

if not ad.duped_tokens and not ae.DupedTokens then
		return true
	end

const g = ac.FieldName
	if not g then return false end

const h = ac.Root.Position

local i
	local j, k

for l, m in af do
		if m.End - os.clock() > 6 and ai(e[m.Icon]) then
			continue
		end

const n = m.Position
		if aj(n, m, af, l) ~= g then
			continue
		end

const o = n.X - h.X
		const p = n.Z - h.Z
		const q = o * o + p * p

if
			k and q >= k
			or f.XFlame and not ak(n, f.Origin, f.Range)
			or f.Avoid and al(f.Avoid, h, n)
		then
			continue
		end

i = l
		j = m
		k = q
	end

if not j then
		return true
	end

if not ah(j.Position, 4, af, i) then
		return false
	end

d(function()
		return not f.Cancelled
			and not f.Cancelled2
			and j ~= nil
			and not j.ChargeStart
			and i ~= nil
			and af[i] ~= nil
	end, 1.5)

while
		not f.Cancelled
		and not f.Cancelled2
		and j.ChargeStart
		and os.clock() - j.ChargeStart < 1
	do
		c.Heartbeat:Wait()
	end

return true
end, true, { "NoFarm" })
return nil
end a.db=function()local ab=a.cache.db if not ab then ab={c=aa()}a.cache.db=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.h().Values
const ad = a.f()

const ae = a.y()
.State.Tasks
const af = a.x().Items.Field
const ag = a.aB().FarmParticle

const ah = a.c0()
const ai = a.cW()

ab.Add("petals", function(aj)
	const ak = ae.Petals
	if not ac.petals and not ak then
		return true
	end

const al = ad.FieldName
	const b = if al then af[al] else nil
	const c = if b then b.Petal else nil

if not c then
		return false
	end

const d = ad.Root
	const e = d.Position

local f
	local g, h
	local i = -1
	for j, k in c do
		const l = if k.Color then string.lower(k.Color) else nil
		if l and not ak and not ac[`petals_{l}`] then
			continue
		end

const m = if l then ac[`petals_{l}_prio`] else nil
		const n = if type(m) == "number" then m else 0

const o = j.X - e.X
		const p = j.Z - e.Z
		const q = o * o + p * p

if
			n < i
			or (n == i and h and q >= h)
			or not ah(j, aj.Origin, aj.Range)
			or aj.Avoid and ai(aj.Avoid, e, j)
		then
			continue
		end

f = j
		g = j
		i = n
		h = q
	end

return if g and f then ag(g, 5, c, f, true) else true
end, true, { "NoFarm" })
return nil
end a.dc=function()local ab=a.cache.dc if not ab then ab={c=aa()}a.cache.dc=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.y()
.State.Tasks
const ae = a.x().Items.DupedTokens

const af = a.aB().FarmParticle
const ag = a.h().State

const ah = a.G()
const ai = a.c0()
const aj = a.cW()

const ak = a.a()
const al = ak.RunService
const b = ak.WaitWhile

ab.Add("dupedtokens", function(c)
	if not next(ae) then
		ab.EnabledTasks.dupedtokens = nil
		return true
	end

if not ag.duped_tokens and not ad.DupedTokens then
		return true
	end

const d = ac.FieldName
	if not d then return false end

const e = ac.Root.Position

local f
	local g, h

for i, j in ae do
		if not ad.DupedTokens then
			const k = j.Name
			if not k or not ag.duped_tokens_wl[k] then
				ae[i] = nil
				continue
			end
		end

const k = j.Position
		if ah(k, j, ae, i) ~= d then
			continue
		end

const l = k.X - e.X
		const m = k.Z - e.Z
		const n = l * l + m * m

if
			h and n >= h
			or c.XFlame and not ai(k, c.Origin, c.Range)
			or c.Avoid and aj(c.Avoid, e, k)
		then
			continue
		end

f = i
		g = j
		h = n
	end

if not g then
		return true
	end

if not af(g.Position, 4, ae, f) then
		return false
	end

b(function()
		return not c.Cancelled
			and not c.Cancelled2
			and g ~= nil
			and not g.ChargeStart
			and f ~= nil
			and ae[f] ~= nil
	end, 1.5)

while
		not c.Cancelled
		and not c.Cancelled2
		and g.ChargeStart
		and os.clock() - g.ChargeStart < 1
	do
		al.Heartbeat:Wait()
	end

return true
end, true, { "NoFarm" })
return nil
end a.dd=function()local ab=a.cache.dd if not ab then ab={c=aa()}a.cache.dd=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.x().Items.Coconut

const af = a.c5()

const ag = a.a()
const ah = ag.LocalPlayer.CoreStats
const ai = ah.Capacity
const aj = ah.Pollen

ab.Add("coconuts", function(ak)
	if not next(ae) then
		ab.EnabledTasks.coconuts = nil
		return false
	end

const al = ac.FieldName
	if not al then return false end

const b = ad.convert_coconut_stand
		and aj.Value / ai.Value * 100 >= ad.convert_coconut_stand_at

if not b and not ad.coconuts then
		return true
	end

return af(
		ak,
		ae,
		al,
		2.5,
		64,
		ak.XFlame == true,
		nil,
		if b then ab.Priorities.preciseavoid else nil
	)
end, true, { "NoFarm", "NoWait" })
return nil
end a.de=function()local ab=a.cache.de if not ab then ab={c=aa()}a.cache.de=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.x().Items.Lob
const ae = a.bg()

const af = a.a()
.WaitWhile
const ag = a.aB().FarmParticle
const ah = a.h().Values

const ai = a.G()
const aj = a.c0()
const ak = a.cW()

const al= {}
for b, c in ae do
	al[c.Icon] = c.Name:gsub(" ", "_"):lower()
end

ab.Add("lobs", function(b)
	if not next(ad) then
		ab.EnabledTasks.lobs = nil
		return true
	end

const c = ac.FieldName
	if not c then return false end

const d = ac.Root
	const e = d.Position

local f
	local g, h
	local i = -1
	for j, k in ad do
		const l = if k.Icon then al[k.Icon] else nil
		if not l or not ah[`lobs_{l}`] then
			ad[j] = nil
			continue
		end

const m = k.Pos

if ai(m, k, ad, j) ~= c then
			continue
		end

const n = ah[`lobs_{l}_prio`]
		const o = if type(n) == "number" then n else 0

const p = m.X - e.X
		const q = m.Z - e.Z
		const r = p * p + q * q

if
			o < i
			or (o == i and h and r >= h)
			or not aj(m, b.Origin, b.Range)
			or b.Avoid and ak(b.Avoid, e, m)
		then
			continue
		end

f = j
		g = m
		i = o
		h = r
	end

if g and f then
		if not ag(g, 4, ad, f) then
			return false
		end

af(function()
			return not b.Cancelled and not b.Cancelled2 and f ~= nil and ad[f] ~= nil
		end, 4)
	end

return not b.Cancelled and not b.Cancelled2
end, true, { "NoFarm" })
return nil
end a.df=function()local ab=a.cache.df if not ab then ab={c=aa()}a.cache.df=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.aB().FarmParticle
const ae = a.c0()
const af = a.cW()

const ag = a.x().Items
const ah = ag.Field
const ai = ag.TokensIdMap

ab.Add("tokenlink", function(aj)
	const ak = ac.FieldName
	const al = if ak then ah[ak] else nil
	const b = if al then al.TokenLink else nil

if not b then
		return false
	end

const c = ac.Root
	const d = c.Position

const e = ac.Humanoid.WalkSpeed
	const f = os.clock()

local g, h
	local i

for j, k in b do
		if not aj.IgnoreHeight and math.abs(k.Y - d.Y) > 6 then
			continue
		end

const l = k.X - d.X
		const m = k.Z - d.Z
		const n = l * l + m * m

if
			i and n >= i
			or aj.XFlame and not ae(k, aj.Origin, aj.Range)
			or aj.Avoid and af(aj.Avoid, d, k)
		then
			continue
		end

const o = ai[j]
		if o and o.End - f - 0.5 < math.sqrt(n) / e then
			continue
		end

g = j
		h = k
		i = n
	end

return if h and g then ad(h, 4, b, g, true) else true
end, true, { "IgnoreTokenLink" })

ab.EnabledTasks.tokenlink = true
return nil
end a.dg=function()local ab=a.cache.dg if not ab then ab={c=aa()}a.cache.dg=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.aB().FarmParticle
const ae = a.c0()
const af = a.cW()
const ag = a.d()
.GetBuffTile

const ah = a.x().Items
const ai = ah.Field
const aj = ah.TokensIdMap

ab.Add("prioritytoken", function(ak)
	const al = ac.FieldName
	const b = if al then ai[al] else nil

if not b then
		return false
	end

const c = ac.Root
	const d = c.Position

const e = ac.Humanoid.WalkSpeed
	const f = os.clock()

local g
	local h, i, j

if not ak.IgnorePrio then
		const k = b.Sticker
		for l, m in k do
			if not ak.IgnoreHeight and math.abs(m.Y - d.Y) > 6 then
				continue
			end

const n = m.X - d.X
			const o = m.Z - d.Z
			const p = n * n + o * o

if
				j and p >= j
				or ak.XFlame and not ae(m, ak.Origin, ak.Range)
				or ak.Avoid and af(ak.Avoid, d, m)
			then
				continue
			end

const q = aj[l]
			if q and q.End - f - 0.5 < math.sqrt(p) / e then
				continue
			end

g = k
			h = l
			i = m
			j = p
		end

const l = ak.LootOnly
		const m = b.PriorityToken
		const n = b.ItemToken

for o, p in m do
			if l and not n[o] then
				continue
			end

if not ak.IgnoreHeight and math.abs(p.Y - d.Y) > 6 then
				continue
			end

const q = p.X - d.X
			const r = p.Z - d.Z
			const s = q * q + r * r

if
				j and s >= j
				or ak.XFlame and not ae(p, ak.Origin, ak.Range)
				or ak.Avoid and af(ak.Avoid, d, p)
			then
				continue
			end

const t = aj[o]
			if t and t.End - f - 0.5 < math.sqrt(s) / e then
				continue
			end

g = m
			h = o
			i = p
			j = s
		end
	end

if not ak.IgnorePrio and not ak.IgnorePrioBuff then
		const k = b.BuffToken
		local l, m

const n = workspace:GetServerTimeNow()
		const o = j

for p, q in k do
			const r = q.Pos
			if not ak.IgnoreHeight and math.abs(r.Y - d.Y) > 6 then
				continue
			end

const s = r.X - d.X
			const t = r.Z - d.Z
			const u = s * s + t * t

if o and u >= o then
				continue
			end

const v = ag(q.Name)
			const w = if v then (v.TimerDur - (n - v.TimerStart)) else 0
			const x = if v then (w / v.TimerDur) else 0

if
				w > 4
				or l and x > l
				or l and x == l and m and u >= m
				or not ae(r, ak.Origin, ak.Range)
				or ak.Avoid and af(ak.Avoid, d, r)
			then
				continue
			end

const y = aj[p]
			if y and y.End - f - 0.5 < math.sqrt(u) / e then
				continue
			end

l = x
			m = u

g = k
			h = p
			i = r
			j = u
		end
	end

return if i and h then ad(i, 4, g, h, true) else true
end, true)

ab.EnabledTasks.prioritytoken = true
return nil
end a.dh=function()local ab=a.cache.dh if not ab then ab={c=aa()}a.cache.dh=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.x().Items.Cloud
const ae = a.G()
const af = a.c0()
const ag = a.cW()

const ah = a.aB().FarmParticle
const ai = a.d()
.GetBuffInfo

const function aj()	const ak = workspace:GetServerTimeNow()
	const al = ai"Cloud Boost"

if al and ak - al < 3 then
		return true
	end

const b = ai"Cloud Boost+"
return b ~= nil and ak - b < 3
end

ab.Add("clouds", function(ak)
	if not next(ad) then
		ab.EnabledTasks.clouds = nil
		return true
	end

const al = ac.FieldName
	if not al or aj() then return true end

const b = ac.Root
	const c = b.Position

local d
	local e, f

for g, h in ad do
		const i = h.Plane.Position

if ae(i, h, ad, g) ~= al then
			continue
		end

const j = i.X - c.X
		const k = i.Z - c.Z
		const l = j * j + k * k

if
			f and l >= f
			or not af(i, ak.Origin, ak.Range)
			or ak.Avoid and ag(ak.Avoid, c, i)
		then
			continue
		end

d = g
		e = h.Plane
		f = l
	end

return if e and d then ah(e, 8, ad, d, nil, nil, true, true) else true
end, true, { "NoFarm" })
return nil
end a.di=function()local ab=a.cache.di if not ab then ab={c=aa()}a.cache.di=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.y()
.State.Tasks
const ae = a.x().Items.Bloom
const af = a.h().Values

const ag = a.G()
const ah = a.cW()

const function ai(aj)	if not aj or #aj == 0 then
		return 0
	end

local ak
for al, b in aj do
		const c = string.lower(b)
		if not af[`blooms_{c}`] then
			continue
		end

const d = af[`blooms_{c}_prio`]
		const e = if type(d) == "number" then d else 1

if not ak or e > ak then
			ak = e
		end
	end

return ak
end

ab.Add("blooms", function(aj)
	if not next(ae) then
		ab.EnabledTasks.blooms = nil
		return true
	end

if not af.blooms and not ad.Blooms then
		return true
	end

const ak = ac.FieldName
	if not ak then return false end

const al = ac.Root
	const b = al.Position
	local c, d
	local e = -1

for f, g in ae do
		const h = g.Position

if ag(h, g, ae, f) ~= ak then
			continue
		end

const i = ai(g.Petals)
		if not i then
			continue
		end

const j = h.X - b.X
		const k = h.Z - b.Z
		const l = j * j + k * k

if
			i < e
			or (i == e and d and l >= d)
			or aj.Avoid and ah(aj.Avoid, b, h)
		then
			continue
		end

c = h
		e = i
		d = l
	end

if c then
		aj.Origin = c
		aj.Range = 25
	end

return true
end, true, { "Avoid", "NoFarm", "Range", "Origin", "Passive" })
return nil
end a.dj=function()local ab=a.cache.dj if not ab then ab={c=aa()}a.cache.dj=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.G()
const ae = a.c0()
const af = a.cW()

const ag = a.x().Items.Fuzzbomb
const ah = a.aB().FarmParticle

ab.Add("fuzzbombs", function(ai)
	if not next(ag) then
		ab.EnabledTasks.fuzzbombs = nil
		return true
	end

const aj = ac.Root
	const ak = aj.Position

const al = ac.FieldName
	if not al then return false end

local b
	local c, d

for e, f in ag do
		const g = f.Plane.Position

if ad(g, f, ag, e) ~= al then
			continue
		end

const h = g.X - ak.X
		const i = g.Z - ak.Z
		const j = h * h + i * i

if
			d and j >= d
			or not ae(g, ai.Origin, ai.Range)
			or ai.Avoid and af(ai.Avoid, ak, g)
		then
			continue
		end

b = e
		c = f.Plane
		d = j
	end

return if c and b then ah(c, 2, ag, b, true, nil, true) else true
end, true, { "NoFarm" })
return nil
end a.dk=function()local ab=a.cache.dk if not ab then ab={c=aa()}a.cache.dk=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.x().Items.Bubble
const ae = a.h().State

const af = a.aB().FarmParticle
const ag = a.d()
.GetBuffInfo

const ah = a.G()
const ai = a.c0()
const aj = a.cW()

const ak = 8.5

ab.Add("bubbles", function(al)
	if not next(ad) then
		ab.EnabledTasks.bubbles = nil
		return true
	end

const b = ac.FieldName
	if not b then return false end

if
		not ae.bubbles
		and not (ae.pop_star and (ag"Pop Star Aura"or ag"Tidal Surge"))
	then
		return true
	end

const c = ac.Root
	const d = c.Position

const e = ac.Humanoid.WalkSpeed
	const f = os.clock()

local g
	local h, i

for j, k in ad do
		const l = k.Position

if ah(l, k, ad, j) ~= b then
			continue
		end

const m = l.X - d.X
		const n = l.Z - d.Z
		const o = m * m + n * n

if
			i and o >= i
			or k.End - f < (math.sqrt(o) - ak) / e
			or not ai(l, al.Origin, al.Range)
			or al.Avoid and aj(al.Avoid, d, l)
		then
			continue
		end

g = j
		h = l
		i = o
	end

return if h and g then af(h, ak, ad, g, true) else true
end, true, { "NoFarm" })
return nil
end a.dl=function()local ab=a.cache.dl if not ab then ab={c=aa()}a.cache.dl=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.x().Items.Flame
const ae = a.h().State

const af = a.G()
const ag = a.c0()
const ah = a.cW()

const ai = a.d()
.GetBuffInfo
const aj = a.aB().FarmParticle

const ak = 15
const al = ak * ak

ab.Add("flames", function(b)
	if not next(ad) then
		ab.EnabledTasks.flames = nil
		return true
	end

const c = ac.FieldName
	const d = ac.FieldPosition
	const e = ac.FieldSize

if not c or not d or not e then
		return false
	end

const f = if ae.flames then ai"Flame Heat"else nil
	local g, h

if ae.scorching then
		g, h = ai"Scorching Star Aura"	end

if
		(not f or workspace:GetServerTimeNow() - f <= 4)
		and (not h or ae.scorching_score ~= 0 and h >= ae.scorching_score)
	then
		return true
	end

const i = {}

for j, k in ad do

if af(j, k, ad, j) ~= c
			or not ag(j, b.Origin, b.Range)
		then
			continue
		end

i[j] = true
	end

const j = ac.Root.Position
	const k = j.Y

const l = e.X * 0.5
	const m = e.Z * 0.5

local n = 0
	local o, p

for q = d.X - l, d.X + l, 3 do
		for r = d.Z - m, d.Z + m, 3 do
			local s = 0
			local t = 0

for u in i do
				const v = u.X - q
				const w = u.Z - r
				const x = v * v + w * w

if x <= al then
					s += 1
					t += x
				end
			end

if
				(s > n or p and s == n and s > 0 and t < p)
				and not (b.Avoid and ah(b.Avoid, j, Vector3.new(q, k, r)))
			then
				p = t
				n = s
				o = Vector3.new(q, 0, r)
			end
		end
	end

return if o then aj(o, 5) else true
end, true, { "NoFarm" })
return nil
end a.dm=function()local ab=a.cache.dm if not ab then ab={c=aa()}a.cache.dm=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.G()

const af = a.x().Items
const ag = af.Balloon
const ah = af.Mark

const ai = 10
const aj = 0.25

local ak
local al = 0

const function b(c, d)
local e = math.huge
	const f = c.X
	const g = c.Z

for h, i in d do
		const j = i.x - f
		const k = i.z - g
		const l = j * j + k * k

if l < e then
			e = l
		end
	end

return e
end

const function c(d, e, f)
	const g = d.count + 1
	d.count = g
	d.x[g] = e.X
	d.z[g] = e.Z
	d.r[g] = f
	d.counts[g] = 1
end

const function d(e)
const f = {
		x = {},
		z = {},
		r = {},
		counts = {},
		count = 0,
	}

if ad.balloons then
		for g, h in ag do
			const i = h.Body.Position
			if ae(i, h, ag, g) == e then
				c(f, i, ai)
			end
		end
	end

if ad.marks then
		for g, h in ah do
			const i = h.Position
			if ae(i, h, ah, g) == e then
				c(f, i, h.Radius)
			end
		end
	end

return f
end

const function e(f, g, h)
const i, j, k = f.x, f.z, f.r
	const l = i[g]
	const m = j[g]
	const n = k[g]

const o = {
		{ x = l, z = m, radius_sq = n * n },
	}

if h <= 1 then
		return o
	end

local p = 1
	for q = 1, f.count do
		if q == g then
			continue
		end

const r = l - i[q]
		const s = m - j[q]
		const t = r * r + s * s

const u = k[q]
		const v = n + u

if t < v * v then
			p += 1
			o[p] = { x = i[q], z = j[q], radius_sq = u * u }
		end
	end

return o
end

const function f(g)
const h = g.count
	if h == 0 then
		return nil
	end

const i = g.x
	const j = g.z
	const k = g.r
	const l = g.counts

if h == 1 then
		const m = k[1]
		return { { x = i[1], z = j[1], radius_sq = m * m } }
	end

local m = 0
	local n = 1
	local o = 0

for p = 1, h do
		const q = i[p]
		const r = j[p]
		const s = k[p]
		local t = l[p]

for u = p + 1, h do
			const v = q - i[u]
			const w = r - j[u]
			const x = v * v + w * w
			const y = s + k[u]

if x < y * y then
				t += 1
				l[u] += 1
			end
		end

l[p] = t

if t > m then
			m = t
			n = p
			o = 1
		elseif t == m then
			o += 1
		end
	end

if o == 1 then
		return e(g, n, m)
	end

const p = ac.Root.Position
	local q = math.huge
	local r

for s = 1, h do
		if l[s] ~= m then
			continue
		end

const t = e(g, s, m)
		const u = b(p, t)

if not r or u < q then
			q = u
			r = t
		end
	end

return r
end

const function g(h)
if not ak then
		return true
	end

const i = h.X
	const j = h.Z

for k, l in ak do
		const m = i - l.x
		const n = j - l.z

if m * m + n * n < l.radius_sq then
			return true
		end
	end

return false
end

ab.Add("overlap", function()
const h = os.clock()
	if h < al then
		return true
	end

al = h + aj
	const i = ac.FieldName

if not i then
		return false
	end

ak = f(d(i))
	return true
end, true, { "NoFarm" })

return g
end a.dn=function()local ab=a.cache.dn if not ab then ab={c=aa()}a.cache.dn=ab end return ab.c end end do local function aa()a.b()

const ac = a.g()
const ad = a.f()

const ae = a.h().State
const af = a.dn()
const ag = a.c0()
const ah = a.aB().FarmParticle
const ai = a.cW()

const aj = a.x().Items
const ak = aj.Field
const al = aj.TokensIdMap

const function b(
	c,
	d,
	e,
	f,
	g,
	h
)
local i
local j, k

const l = c.NoFarm or c.Avoid
		or not ae.balloons and not ae.marks

const m= {
		if c.LootOnly then d.ItemToken else d.Token,
	}

if c.LootTreats or ae.honey_tokens then
		table.insert(m, d.TreatToken)
	end

if not c.LootOnly then
		table.insert(m, d.BuffToken)
	end

for n, o in m do
		for p, q in o do
			const r = if typeof(q) == "Vector3" then q else q.Pos

if not c.IgnoreHeight and math.abs(r.Y - f.Y) > 6 then
				continue
			end

const s = r.X - f.X
			const t = r.Z - f.Z
			const u = s * s + t * t

if
				e and u >= e
				or not ag(r, c.Origin, c.Range)
				or c.Avoid and ai(c.Avoid, f, r)
			then
				continue
			end

if l or af(r) then
				const v = al[p]
				if v and v.End - h - 0.5 < math.sqrt(u) / g then
					continue
				end

i = o
				j = p
				k = r
				e = u
			end
		end
	end

if not c.LootOnly and (c.IgnorePrio or c.IgnorePrioBuff or c.IgnoreTokenLink) then

const n= {}

if c.IgnorePrio then
			table.insert(n, d.PriorityToken)
			table.insert(n, d.Sticker)
		end

if c.IgnorePrio or c.IgnorePrioBuff then
			table.insert(n, d.BuffToken)
		end

if c.IgnorePrio or c.IgnoreTokenLink then
			table.insert(n, d.TokenLink)
		end

for o, p in n do
			for q, r in p do
				if not c.IgnoreHeight and math.abs(r.Y - f.Y) > 6 then
					continue
				end

const s = r.X - f.X
				const t = r.Z - f.Z
				const u = s * s + t * t

if
					e and u >= e
					or not ag(r, c.Origin, c.Range)
					or c.Avoid and ai(c.Avoid, f, r)
				then
					continue
				end

const v = al[q]
				if v and v.End - h - 0.5 < math.sqrt(u) / g then
					continue
				end

i = p
				j = q
				k = r
				e = u
			end
		end
	end

return i, j, k, e
end

ac.Add("token", function(c)
	const d = ad.Root
	const e = d.Position

const f = ad.Humanoid.WalkSpeed
	const g = os.clock()

local h
	local i, j, k

if c.NoField then
		for l, m in ak do
			const n, o, p, q = b(c, m, k, e, f, g)

if p then
				h, i, j, k = n, o, p, q
			end
		end
	else
		const l = ad.FieldName
		const m = if l then ak[l] else nil

if not m then
			return false
		end

h, i, j, k = b(c, m, k, e, f, g)
	end

return if j and i then ah(j, 4, h, i, true) else true
end, true)

ac.EnabledTasks.token = true
return nil
end a.dp=function()local ab=a.cache.dp if not ab then ab={c=aa()}a.cache.dp=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.x().Items.Leaves
const ae = a.h().State

const af = a.aB().FarmParticle
const ag = a.a()
.RunService

const ah = a.dn()
const ai = a.c0()

const aj = a.G()
const ak = a.cW()

ab.Add("leaves", function(al)
	if not next(ad) then
		ab.EnabledTasks.leaves = nil
		return true
	end

const b = ac.FieldName
	if not b then return false end

const c = ac.Root
	const d = c.Position

local e
	local f, g

const h = al.NoFarm or al.Avoid
		or not ae.balloons and not ae.marks

for i, j in ad do
		const k = i.Position

if aj(k, j, ad, i) ~= b then
			continue
		end

const l = k.X - d.X
		const m = k.Z - d.Z
		const n = l * l + m * m

if
			g and n >= g
			or not ai(k, al.Origin, al.Range)
			or al.Avoid and ak(al.Avoid, d, k)
		then
			continue
		end

if h or ah(k) then
			e = i
			f = k
			g = n
		end
	end

if not f then
		return true
	end

if not af(f, 4, ad, e) then
		return false
	end

while not al.Cancelled and not al.Cancelled2 and e and ad[e] do
		ag.Heartbeat:Wait()
	end

return true
end, true, { "NoFarm" })
return nil
end a.dq=function()local ab=a.cache.dq if not ab then ab={c=aa()}a.cache.dq=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.dn()
const ae = a.c0()
const af = a.a()
.WaitWhile

const ag = a.c8()
const ah = a.aA().GetPath
const ai = a.aB().FarmParticle

const aj = a.h().State
const ak = 100

ab.Add("flower", function(al)
	const b = ac.FieldName
	const c = ac.FieldPosition
	const d = ac.FieldSize

if not b or not c or not d then
		return false
	end

const e = ac.Root.Position
	const f, g = d.X, d.Z

if al.Avoid then
		const h = ag(c, d, al.Avoid)
		const i = h.PointIds
		const j = #i

if j > 0 then
			for k = 1, ak do
				const l = h.Waypoints[i[math.random(1, j)] ]
				const m = l.X - e.X
				const n = l.Z - e.Z
				const o = m * m + n * n

if o < 36 or not ae(l, al.Origin, al.Range) then
					continue
				end

const p = ah(e, l, nil, nil, h.Waypoints, h.Connections)

if al.Cancelled or al.Cancelled2 then
					return false
				end

if not p then
					continue
				end

for q, r in p do
					if not ai(r.Position, 4) then
						return false
					end
				end

return true
			end
		end
	else
		const h = if al.Origin then al.Range else nil
		const i = if h then h * h else math.huge

const j = if h then al.Origin or e else e
		const k = al.NoFarm or not aj.balloons and not aj.marks
		const l, m = f / 2, g / 2

for n = 1, ak do
			const o = c.X + math.random(-l, l)
			const p = c.Z + math.random(-m, m)

const q = o - j.X
			const r = p - j.Z
			const s = q * q + r * r

if s > 36 and s < i then
				const t = Vector3.new(o, 0, p)
				if k or ad(t) then
					return ai(t, 4)
				end
			end
		end
	end

al.Priority = ab.Priorities.preciseavoid
	af(function()
		return not al.Cancelled and not al.Cancelled2
	end, 0.25)

return true
end, true, { "SkipFlower" })

ab.EnabledTasks.flower = true
return nil
end a.dr=function()local ab=a.cache.dr if not ab then ab={c=aa()}a.cache.dr=ab end return ab.c end end do local function aa()a.b7()
a.b8()
a.b9()
a.ca()
a.cb()
a.cc()
a.cg()
a.A()a.ch()
a.ci()
a.cj()
a.co()
a.cp()
a.ct()
a.cw()
a.cz()
a.cC()
a.cE()
a.cF()
a.cG()
a.cK()
a.cL()
a.cM()
a.cN()
a.cO()
a.cP()
a.cR()
a.cS()
a.cT()
a.cU()
a.cV()
a.cY()
a.cZ()
a.c_()
a.c1()
a.c2()
a.c3()
a.c4()
a.c6()
a.c9()
a.da()
a.db()
a.dc()
a.dd()
a.de()
a.df()
a.dg()
a.dh()
a.di()
a.dj()
a.dk()
a.dl()
a.dm()
a.dn()
a.dp()
a.dq()
a.dr()

return true
end a.ds=function()local ab=a.cache.ds if not ab then ab={c=aa()}a.cache.ds=ab end return ab.c end end end

while not game:IsLoaded() do
	task.wait()
end

const aa = a.a()
const ab = aa.LocalPlayer

aa.WaitWhile(function()
	const ac = ab.PlayerGui:FindFirstChild"LoadingScreenGui"
const ad = if ac then ac:FindFirstChild"LoadingMessage"else nil
	return not ad or ad:IsA"GuiObject"and ad.Visible
end, 10)

if _G.loading then return end
_G.loading = true

if not a.B()() then
	return
end

const ac = a.br()
a.j()
.Load()

const ad = a.bG()
const ae = a.h()ae.GenerateDefaults(ad)
ae.GenerateDefaults(a.bp()
.Schemas)
a.aP()
.LoadPlayerConfig(a.aQ()
.LoadConfig)

const af = a.bH()
const ag = a.bY()(af)
ag:Load(ad)
ac(ag)
_G.loading = nil

const ah = a.bZ()
ah()
a.b6()
a.ds()
a.aD().Start()
