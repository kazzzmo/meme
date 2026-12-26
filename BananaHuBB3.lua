-- ==========================================================================
--  Banana HuBB3  *  runtime layer for Banana Cat Hub v2 (Blox Fruits)
--  1. doi ten menu            -> Banana HuBB3 - Blox Fruits
--  2. nut VI / EN moi         -> animation muot, gradient gold dung theme hub
--  3. tat thong bao chu mau   -> do / xanh / vang khi chay script
--  4. hop server tu chay lai  -> queue_on_teleport
-- ==========================================================================

local CFG = {
	hubUrl      = "https://raw.githubusercontent.com/kazzzmo/meme/refs/heads/main/banana",
	-- URL cua chinh file nay (dung de tu chay lai sau khi hop server)
	selfUrl     = "https://raw.githubusercontent.com/kazzzmo/meme/refs/heads/main/banana_hubb3",
	titleTo     = "Banana HuBB3",
	titleSuffix = "- Blox Fruits",
	killSpam    = true,
	startLang   = "VI",
	scanRate    = 0.40,
}

-- ============================ services / helpers ==========================
local Players          = game:GetService("Players")
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local LP               = Players.LocalPlayer

local function safe(fn, ...)
	local ok, a = pcall(fn, ...)
	if ok then return a end
	return nil
end

local function new(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do
		pcall(function() o[k] = v end)
	end
	if parent then o.Parent = parent end
	return o
end

local function tween(obj, dur, style, dir, goal)
	local t = TweenService:Create(
		obj,
		TweenInfo.new(dur or 0.25, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out),
		goal
	)
	t:Play()
	return t
end

local function corner(o, r)
	return new("UICorner", { CornerRadius = UDim.new(0, r or 8) }, o)
end

local function stroke(o, color, thick, trans)
	return new("UIStroke", {
		Color = color or Color3.fromRGB(255, 208, 74),
		Thickness = thick or 1,
		Transparency = trans or 0.45,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	}, o)
end

local function ui(parent, name, props)
	local p = {
		Name = name or "Frame",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		Active = false,
	}
	for k, v in pairs(props or {}) do p[k] = v end
	return new("Frame", p, parent)
end

-- ================================ palette =================================
-- lay tu giao dien hub: nen than chi, vien vang dong #ffd24a, chu trang
local PAL = {
	bg     = Color3.fromRGB(20, 20, 23),
	gold   = Color3.fromRGB(255, 208, 74),
	gold2  = Color3.fromRGB(255, 168, 32),
	text   = Color3.fromRGB(245, 245, 248),
	muted  = Color3.fromRGB(148, 148, 158),
	dark   = Color3.fromRGB(24, 18, 4),
}

-- ============================== state / store =============================
local function loadState()
	local ok, data = pcall(function()
		if type(readfile) == "function" and type(isfile) == "function" and isfile("BananaHuBB3.cfg") then
			return readfile("BananaHuBB3.cfg")
		end
	end)
	if ok and type(data) == "string" then
		return data:match("lang=(%a+)"),
			tonumber(data:match("x=(-?%d+)")),
			tonumber(data:match("y=(-?%d+)"))
	end
	return nil, nil, nil
end

local function saveState(lang, x, y)
	pcall(function()
		if type(writefile) == "function" then
			writefile("BananaHuBB3.cfg", string.format("lang=%s\nx=%d\ny=%d\n",
				tostring(lang), math.floor(x or 0), math.floor(y or 0)))
		end
	end)
end

local savedLang, savedX, savedY = loadState()
local STATE = {
	lang = (savedLang == "VI" or savedLang == "EN") and savedLang or CFG.startLang,
}

-- ============================== dictionary ================================
-- moi dong:  tu-khoa-tieng-anh=ban-dich   (khong phan biet hoa thuong)
local RAW_DICT = [==[
shop=Cửa hàng
misc shop=Cửa hàng khác
search section or function=Tìm mục hoặc chức năng
search section or function...=Tìm mục hoặc chức năng...
status and server=Trạng thái & Máy chủ
status & server=Trạng thái & Máy chủ
localplayer=Người chơi
local player=Người chơi
setting farm=Cài đặt Farm
settings farm=Cài đặt Farm
hold and select skill=Giữ & chọn kỹ năng
hold & select skill=Giữ & chọn kỹ năng
stack farming=Farm chồng
farming other=Farm khác
fruit and raid, dungeon=Trái & Raid, Dungeon
redeem code=Nhập code
teleport old world=Dịch chuyển Thế Giới Cũ
teleport new world=Dịch chuyển Thế Giới Mới
teleport third sea=Dịch chuyển Biển Thứ 3
teleport second sea=Dịch chuyển Biển Thứ 2
teleport first sea=Dịch chuyển Biển Thứ 1
buy dual flintlock=Mua Dual Flintlock
buy cannon=Mua Đại Bác
click=Bấm
menu=Menu
show the gui=Hiện giao diện
hide the gui=Ẩn giao diện
secret levels available!=Đã có level bí mật!
safe zone=Vùng an toàn
pvp disabled=PvP đã tắt
health=Máu
energy=Năng lượng
settings=Cài đặt
setting=Cài đặt
config=Cấu hình
player=Người chơi
players=Người chơi
player list=Danh sách người chơi
server=Máy chủ
server hop=Đổi máy chủ
hop server=Đổi máy chủ
server list=Danh sách máy chủ
switch server=Chuyển máy chủ
rejoin=Vào lại
rejoin server=Vào lại máy chủ
status=Trạng thái
information=Thông tin
info=Thông tin
version=Phiên bản
credits=Tác giả
discord=Discord
close=Đóng
exit=Thoát
hide=Ẩn
show=Hiện
search=Tìm kiếm
search...=Tìm kiếm...
language=Ngôn ngữ
main=Chính
home=Trang chủ
back=Quay lại
next=Tiếp
confirm=Xác nhận
cancel=Hủy
yes=Có
no=Không
save=Lưu
load=Tải
refresh=Làm mới
update=Cập nhật
copy=Sao chép
copied=Đã sao chép
amount=Số lượng
quantity=Số lượng
time=Thời gian
delay=Độ trễ
delay (ms)=Độ trễ (ms)
distance=Khoảng cách
range=Phạm vi
radius=Bán kính
height=Độ cao
speed=Tốc độ
jump=Nhảy
reset=Đặt lại
stats=Chỉ số
stat reset=Đặt lại chỉ số
toggle=Bật / Tắt
on=Bật
off=Tắt
enable=Bật
disable=Tắt
enabled=Đang bật
disabled=Đang tắt
all=Tất cả
none=Không có
nearest=Gần nhất
other=Khác
others=Khác
select=Chọn
select all=Chọn tất cả
select weapon=Chọn vũ khí
select skill=Chọn kỹ năng
select fruit=Chọn trái
select team=Chọn đội
select island=Chọn đảo
buy=Mua
sell=Bán
buy now=Mua ngay
code=Code
codes=Code
redeem=Nhập
use=Dùng
equip=Trang bị
unequip=Bỏ trang bị
drop=Vứt
store=Kho
open=Mở
farm=Farm
farming=Farm
auto farm=Tự động farm
auto farming=Tự động farm
auto bounty=Tự động bounty
chest farm=Farm rương
boss farm=Farm boss
raid=Raid
dungeon=Dungeon
raid & dungeon=Raid & Dungeon
event=Sự kiện
events=Sự kiện
quest=Nhiệm vụ
quests=Nhiệm vụ
level=Cấp độ
levels=Cấp độ
money=Tiền
beli=Beli
fragment=Mảnh
fragments=Mảnh
mastery=Mastery
bounty=Bounty
bounty hunt=Săn bounty
kill=Diệt
attack=Tấn công
hit=Đánh
aim=Ngắm
aimbot=Aimbot
esp=ESP
bring=Kéo
bring mobs=Kéo mob
bring chest=Kéo rương
bring boss=Kéo boss
mob=Mob
mobs=Mob
boss=Boss
bosses=Boss
npc=NPC
chest=Rương
chests=Rương
fruit=Trái
fruits=Trái
devil fruit=Trái ác quỷ
blox fruit=Blox Fruit
fruit sniper=Săn trái
awaken=Thức tỉnh
awakening=Thức tỉnh
cursed=Bị nguyền
weapon=Vũ khí
weapons=Vũ khí
sword=Kiếm
swords=Kiếm
gun=Súng
guns=Súng
melee=Cận chiến
defense=Phòng thủ
race=Chủng tộc
skill=Kỹ năng
skills=Kỹ năng
observation=Quan sát (Ken)
armament=Vũ trang (Buso)
observation haki=Haki quan sát
armament haki=Haki vũ trang
fighting style=Võ thuật
fight style=Võ thuật
team=Đội
marine=Hải quân
marines=Hải quân
pirate=Hải tặc
pirates=Hải tặc
teleport=Dịch chuyển
teleport to=Dịch chuyển tới
world=Thế giới
old world=Thế giới cũ
new world=Thế giới mới
third sea=Biển thứ 3
second sea=Biển thứ 2
first sea=Biển thứ 1
island=Đảo
islands=Đảo
event island=Đảo sự kiện
sea=Biển
heal=Hồi máu
health=Máu
damage=Sát thương
trade=Giao dịch
item=Vật phẩm
items=Vật phẩm
weapon skin=Skin vũ khí
fps=FPS
ping=Ping
]]==]

local PHRASES, WORDS = {}, {}
do
	local key, val
	for key, val in RAW_DICT:gmatch("([^\n=]+)=([^\n]+)") do
		local k = string.lower(key:match("^%s*(.-)%s*$") or "")
		local v = val:match("^%s*(.-)%s*$") or ""
		if k ~= "" and v ~= "" then
			PHRASES[k] = v
			if not string.find(k, "%s") then WORDS[k] = v end
		end
	end
end

local cacheTrans = {}

-- ten rieng khong duoc dich (Blox Fruits, Banana, ...)
local KEEP = {
	"Blox Fruits", "Blox Fruit", "blox fruits", "blox fruit",
	"Banana HuBB3", "Banana Cat Hub", "Banana",
}

local function protect(text)
	local store, out = {}, text
	for i = 1, #KEEP do
		local k = KEEP[i]
		local ph = "ZQXZ" .. i .. "ZQXZ"
		local pat = k:gsub("[%p%c]", "%%%0")
		if string.find(out, k, 1, true) then
			out = out:gsub(pat, ph)
			store[ph] = k
		end
	end
	return out, store
end

local function restore(text, store)
	for ph, k in pairs(store) do
		if string.find(text, ph, 1, true) then
			text = string.gsub(text, ph, (k:gsub("%%", "%%%%")))
		end
	end
	return text
end

local function translate(text)
	if STATE.lang ~= "VI" then return text end
	if type(text) ~= "string" or text == "" then return text end
	local hit = cacheTrans[text]
	if hit ~= nil then return hit end

	local lead  = text:match("^%s*") or ""
	local trail = text:match("%s*$") or ""
	local core  = text:match("^%s*(.-)%s*$") or text
	if core == "" then return text end

	local out = PHRASES[string.lower(core)]
	if out then
		local final = lead .. out .. trail
		cacheTrans[text] = final
		return final
	end

	local work, store = protect(core)
	out = work:gsub("[%a][%a'’]*", function(w)
		local m = WORDS[string.lower(w)]
		return m or w
	end)
	out = restore(out, store)

	local final = lead .. out .. trail
	cacheTrans[text] = final
	return final
end

-- ============================== title rename ==============================
local function renameTitle(text)
	if type(text) ~= "string" or text == "" then return text end
	if not string.find(string.lower(text), "banana cat hub", 1, true) then return text end
	local out = text:gsub("Banana Cat Hub%s*[Vv]?%s*2?%s*[-–—:]?%s*Blox%s*Fruits?",
		"Banana HuBB3 " .. CFG.titleSuffix)
	out = out:gsub("Banana Cat Hub", "Banana HuBB3")
	return out
end

-- ============================= spam notification ==========================
-- cac dong chu do / xanh / vang tu dong chay khi load script
local SPAM_KEYS = {
	"balala",
	"luaw",
	"x2rune",
	"discord.gg",
	"no key !",
	"gặp lỗi",
	"theo dõi thông tin",
	"liên hệ discord",
	"hien dang free",
	"đang free",
	"đã free",
}

local spamHidden = setmetatable({}, { __mode = "k" })

local function isSpamText(t)
	if type(t) ~= "string" or #t < 6 then return false end
	local low = string.lower(t)
	for i = 1, #SPAM_KEYS do
		if string.find(low, SPAM_KEYS[i], 1, true) then
			-- chi giet khi nó la dong quang cao / thong bao, khong phai nut bam
			return true
		end
	end
	return false
end

local function hideChain(lbl)
	local node, top = lbl, lbl
	for _ = 1, 8 do
		local p = node.Parent
		if not p then break end
		if p:IsA("ScreenGui") or p:IsA("CoreGui") or p:IsA("PlayerGui") or p:IsA("Folder") then break end
		top = p
		node = p
	end
	-- khong giet giao dien chinh cua hub: chi an khi khung do khong co nut bam
	local hasButton = false
	pcall(function()
		for _, d in ipairs(top:GetDescendants()) do
			if d:IsA("TextButton") or d:IsA("ImageButton") or d:IsA("ScrollingFrame") then
				hasButton = true
				break
			end
		end
	end)
	if hasButton then
		pcall(function()
			lbl.Visible = false
			lbl.TextTransparency = 1
			lbl.TextStrokeTransparency = 1
		end)
	else
		if not spamHidden[top] then
			spamHidden[top] = true
			pcall(function() top.Visible = false end)
			pcall(function() top.BackgroundTransparency = 1 end)
		end
		pcall(function()
			lbl.Visible = false
			lbl.TextTransparency = 1
			lbl.TextStrokeTransparency = 1
		end)
	end
end

-- chan toast he thong (SetCore SendNotification)
local function blockCoreNotifs()
	pcall(function()
		if not (getrawmetatable and setreadonly and hookfunction and newcclosure and getnamecallmethod) then
			return
		end
		local mt = getrawmetatable(game)
		if not mt or not mt.__namecall then return end
		local old = mt.__namecall
		setreadonly(mt, false)
		mt.__namecall = newcclosure(function(self, ...)
			if getnamecallmethod() == "SetCore" then
				local a1 = ...
				if a1 == "SendNotification" then return end
			end
			return old(self, ...)
		end)
		setreadonly(mt, true)
	end)
end

-- chan chu mau do / xanh / vang in ra console khi chay script
local function blockConsole()
	local function shouldDrop(args)
		for i = 1, select("#", args) do
			local v = select(i, args)
			if isSpamText(tostring(v)) then return true end
		end
		return false
	end

	local function wrap(orig)
		if type(orig) ~= "function" then return orig end
		return function(...)
			if shouldDrop({ ... }) then return end
			return orig(...)
		end
	end

	local names = { "print", "warn", "rconsoleprint", "rconsolewarn", "rconsoleerr", "rconsolename" }
	local hooked = {}
	for _, n in ipairs(names) do
		local orig = nil
		pcall(function() orig = (getgenv and getgenv() or _G)[n] end)
		if type(orig) == "function" then
			local rep = wrap(orig)
			local ok = pcall(function() (getgenv and getgenv() or _G)[n] = rep end)
			if not ok or (getgenv and getgenv() or _G)[n] ~= rep then
				if hookfunction and newcclosure then
					pcall(function()
						hookfunction(orig, newcclosure(rep))
					end)
				end
			end
			hooked[n] = true
		end
	end
	return hooked
end

-- ============================ translation engine =========================
local ORIG = setmetatable({}, { __mode = "k" })
local MINE = setmetatable({}, { __mode = "k" })

local function roots()
	local out = {}
	local pg = LP and LP:FindFirstChild("PlayerGui")
	if pg then table.insert(out, pg) end
	if type(gethui) == "function" then
		local h = safe(gethui)
		if h and typeof(h) == "Instance" then table.insert(out, h) end
	end
	local cg = safe(function() return game:GetService("CoreGui") end)
	if cg then table.insert(out, cg) end
	return out
end

local function isMine(obj)
	local node = obj
	for _ = 1, 8 do
		if not node then return false end
		if MINE[node] or node.Name == "BananaHuBB3_LangUI" then return true end
		node = node.Parent
	end
	return false
end

local function handleLabel(lbl)
	if isMine(lbl) then return end
	local base = ORIG[lbl]
	if base == nil then
		base = lbl.Text
		if base == nil or base == "" then return end
		ORIG[lbl] = base
	end
	local want = translate(renameTitle(base))
	if lbl.Text ~= want then
		pcall(function() lbl.Text = want end)
	end
end

local function handleTextBox(tb)
	if isMine(tb) then return end
	local base = ORIG[tb]
	if base == nil then
		base = tb.PlaceholderText
		if base == nil or base == "" then return end
		ORIG[tb] = base
	end
	local want = translate(base)
	if tb.PlaceholderText ~= want then
		pcall(function() tb.PlaceholderText = want end)
	end
end

local function scanOnce()
	for _, root in ipairs(roots()) do
		local list = safe(function() return root:GetDescendants() end)
		if list then
			local seen = 0
			for i = 1, #list do
				local o = list[i]
				local cls = o.ClassName
				if cls == "TextLabel" or cls == "TextButton" then
					if CFG.killSpam and isSpamText(o.Text) then
						hideChain(o)
					else
						handleLabel(o)
					end
					seen = seen + 1
					if seen > 5000 then break end
				elseif cls == "TextBox" then
					handleTextBox(o)
				end
			end
		end
	end
end

local function onDescendant(obj)
	local cls = obj.ClassName
	if cls == "TextLabel" or cls == "TextButton" then
		if CFG.killSpam and isSpamText(obj.Text) then
			hideChain(obj)
		else
			handleLabel(obj)
		end
	elseif cls == "TextBox" then
		handleTextBox(obj)
	end
end

local function hookAll()
	for _, root in ipairs(roots()) do
		pcall(function()
			if CFG.killSpam then
				root.DescendantAdded:Connect(function(o)
					task.defer(onDescendant, o)
				end)
			end
		end)
	end
end

-- ================================ the button ==============================
local Toggle = { body = nil, thumb = nil, lblVI = nil, lblEN = nil, holder = nil }

local function destroyOld()
	local names = { "BananaHuBB3_LangUI" }
	for _, name in ipairs(names) do
		pcall(function()
			if type(gethui) == "function" then
				local h = safe(gethui)
				if h and typeof(h) == "Instance" then
					local o = h:FindFirstChild(name)
					if o then o:Destroy() end
				end
			end
			local cg = safe(function() return game:GetService("CoreGui") end)
			if cg then
				local o = cg:FindFirstChild(name)
				if o then o:Destroy() end
			end
			local pg = LP and LP:FindFirstChild("PlayerGui")
			if pg then
				local o = pg:FindFirstChild(name)
				if o then o:Destroy() end
			end
		end)
	end
end

local function pickParent()
	if type(gethui) == "function" then
		local h = safe(gethui)
		if h and typeof(h) == "Instance" then return h end
	end
	local cg = safe(function() return game:GetService("CoreGui") end)
	if cg then return cg end
	return LP and LP:FindFirstChild("PlayerGui")
end

local function buildToggle(onSwitch)
	destroyOld()
	local parent = pickParent()
	if not parent then return nil end

	local W, H, PAD = 132, 40, 5

	local gui = new("ScreenGui", {
		Name = "BananaHuBB3_LangUI",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		DisplayOrder = 999999,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	}, parent)
	MINE[gui] = true

	local function clampPos(x, y)
		local cam = workspace.CurrentCamera
		local vp = (cam and cam.ViewportSize) or Vector2.new(1280, 720)
		x = math.clamp(x, 6, math.max(6, vp.X - W - 6))
		y = math.clamp(y, 6, math.max(6, vp.Y - H - 6))
		return x, y
	end

	local startX, startY = nil, nil
	if savedX and savedY then
		startX, startY = clampPos(savedX, savedY)
	end

	local holder = ui(gui, "holder", {
		Size = UDim2.fromOffset(W, H),
		Position = startX and UDim2.fromOffset(startX, startY)
			or UDim2.new(1, -(W + 14), 0, 132),
	})

	local shadow = new("Frame", {
		Size = UDim2.new(1, 0, 1, 0),
		Position = UDim2.fromOffset(0, 4),
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 0.62,
		BorderSizePixel = 0,
		ZIndex = 1,
	}, holder)
	corner(shadow, H / 2)

	local glow = new("Frame", {
		Size = UDim2.new(1, 10, 1, 10),
		Position = UDim2.fromOffset(-5, -5),
		BackgroundColor3 = PAL.gold,
		BackgroundTransparency = 0.92,
		BorderSizePixel = 0,
		ZIndex = 1,
	}, holder)
	corner(glow, (H + 10) / 2)

	local body = new("Frame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = PAL.bg,
		BackgroundTransparency = 0.06,
		BorderSizePixel = 0,
		ZIndex = 2,
		ClipsDescendants = true,
	}, holder)
	corner(body, H / 2)
	new("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(36, 36, 42)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(19, 19, 23)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(32, 32, 38)),
		}),
		Rotation = 90,
	}, body)
	local bodyStroke = stroke(body, PAL.gold, 1.4, 0.66)

	local thumbW = (W - PAD * 2) / 2
	local thumb = new("Frame", {
		Size = UDim2.fromOffset(thumbW, H - PAD * 2),
		Position = UDim2.fromOffset(STATE.lang == "VI" and PAD or (PAD + thumbW), PAD),
		BackgroundColor3 = PAL.gold,
		BorderSizePixel = 0,
		ZIndex = 3,
	}, body)
	corner(thumb, (H - PAD * 2) / 2)
	local thumbGrad = new("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 230, 150)),
			ColorSequenceKeypoint.new(0.5, PAL.gold),
			ColorSequenceKeypoint.new(1, PAL.gold2),
		}),
		Rotation = 0,
		Offset = Vector2.new(-0.4, 0),
	}, thumb)
	stroke(thumb, Color3.fromRGB(255, 244, 210), 1, 0.4)

	local shine = new("Frame", {
		Size = UDim2.new(1, -12, 0, 1),
		Position = UDim2.new(0, 6, 0, 3),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BackgroundTransparency = 0.5,
		BorderSizePixel = 0,
		ZIndex = 4,
	}, thumb)
	corner(shine, 1)

	local function mkLabel(txt, xOff)
		return new("TextLabel", {
			Text = txt,
			Size = UDim2.fromOffset(thumbW, H - PAD * 2),
			Position = UDim2.fromOffset(xOff, PAD),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			TextSize = 15,
			TextColor3 = PAL.muted,
			TextTransparency = 0.2,
			ZIndex = 5,
		}, body)
	end
	local lblVI = mkLabel("VI", PAD)
	local lblEN = mkLabel("EN", PAD + thumbW)

	Toggle.gui, Toggle.holder, Toggle.body = gui, holder, body
	Toggle.thumb, Toggle.lblVI, Toggle.lblEN = thumb, lblVI, lblEN
	Toggle.glow, Toggle.stroke, Toggle.grad = glow, bodyStroke, thumbGrad

	-- ------------------------------ effects ------------------------------
	local function ripple(x, y)
		local r = new("Frame", {
			Size = UDim2.fromOffset(8, 8),
			Position = UDim2.fromOffset(x - 4, y - 4),
			BackgroundColor3 = PAL.gold,
			BackgroundTransparency = 0.55,
			BorderSizePixel = 0,
			ZIndex = 6,
		}, body)
		corner(r, 4)
		local t = tween(r, 0.42, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {
			Size = UDim2.fromOffset(160, 160),
			Position = UDim2.fromOffset(x - 80, y - 80),
			BackgroundTransparency = 1,
		})
		t.Completed:Connect(function() r:Destroy() end)
	end

	local function paint(animated)
		local dur = animated and 0.30 or 0
		local targetX = (STATE.lang == "VI") and PAD or (PAD + thumbW)
		if animated then
			tween(thumb, dur, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, {
				Position = UDim2.fromOffset(targetX, PAD),
			})
			tween(thumb, 0.10, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {
				Size = UDim2.fromOffset(thumbW + 10, H - PAD * 2),
			})
			task.delay(0.10, function()
				tween(thumb, 0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {
					Size = UDim2.fromOffset(thumbW, H - PAD * 2),
				})
			end)
		else
			thumb.Position = UDim2.fromOffset(targetX, PAD)
		end

		local viOn = STATE.lang == "VI"
		tween(lblVI, dur, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, {
			TextColor3 = viOn and PAL.dark or PAL.muted,
			TextTransparency = viOn and 0 or 0.28,
		})
		tween(lblEN, dur, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, {
			TextColor3 = (not viOn) and PAL.dark or PAL.muted,
			TextTransparency = (not viOn) and 0 or 0.28,
		})
	end

	-- shine chay qua lai tren con truot
	task.spawn(function()
		while gui.Parent do
			thumbGrad.Offset = Vector2.new(-0.4, 0)
			local t = tween(thumbGrad, 1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut,
				{ Offset = Vector2.new(0.4, 0) })
			t.Completed:Wait()
			task.wait(0.25)
		end
	end)

	-- glow tho nhe lien tuc
	task.spawn(function()
		while gui.Parent do
			local t = tween(glow, 1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut,
				{ BackgroundTransparency = 0.84 })
			t.Completed:Wait()
			local t2 = tween(glow, 1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut,
				{ BackgroundTransparency = 0.94 })
			t2.Completed:Wait()
		end
	end)

	-- hover
	local enterConn, leaveConn
	enterConn = body.MouseEnter:Connect(function()
		tween(holder, 0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, {
			Size = UDim2.fromOffset(W + 4, H + 2),
		})
		tween(bodyStroke, 0.22, nil, nil, { Transparency = 0.18 })
		tween(glow, 0.22, nil, nil, { BackgroundTransparency = 0.72, Size = UDim2.new(1, 16, 1, 16) })
	end)
	leaveConn = body.MouseLeave:Connect(function()
		tween(holder, 0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, {
			Size = UDim2.fromOffset(W, H),
		})
		tween(bodyStroke, 0.26, nil, nil, { Transparency = 0.66 })
		tween(glow, 0.26, nil, nil, { BackgroundTransparency = 0.9, Size = UDim2.new(1, 10, 1, 10) })
	end)

	-- nhan / keo tha
	local dragging, dragStart, startPos = false, nil, nil
	local pressAt = nil

	body.InputBegan:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1
			and input.UserInputType ~= Enum.UserInputType.Touch then
			return
		end
		dragging = true
		Toggle.dragged = false
		dragStart = input.Position
		startPos = holder.Position
		pressAt = input.Position
	end)

	body.InputEnded:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1
			and input.UserInputType ~= Enum.UserInputType.Touch then
			return
		end
		dragging = false
		saveState(STATE.lang, holder.Position.X.Offset, holder.Position.Y.Offset)
		if Toggle.dragged or not pressAt then
			Toggle.dragged = false
			pressAt = nil
			return
		end
		local w = body.AbsoluteSize.X
		local x = math.clamp(input.Position.X - body.AbsolutePosition.X, 0, w)
		ripple(x, body.AbsoluteSize.Y / 2)
		STATE.lang = (STATE.lang == "VI") and "EN" or "VI"
		paint(true)
		saveState(STATE.lang, holder.Position.X.Offset, holder.Position.Y.Offset)
		pressAt = nil
		if onSwitch then
			task.spawn(onSwitch, STATE.lang)
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if not dragging then return end
		if input.UserInputType ~= Enum.UserInputType.MouseMovement
			and input.UserInputType ~= Enum.UserInputType.Touch then
			return
		end
		local delta = input.Position - dragStart
		if math.abs(delta.X) + math.abs(delta.Y) > 6 then Toggle.dragged = true end
		local nx, ny = clampPos(startPos.X.Offset + delta.X, startPos.Y.Offset + delta.Y)
		holder.Position = UDim2.new(0, nx, 0, ny)
	end)

	paint(false)
	return Toggle
end

-- ================================== boot ==================================
local G = (type(getgenv) == "function" and getgenv()) or _G

blockCoreNotifs()
blockConsole()

local function rescanAll()
	pcall(scanOnce)
end

-- nut chuyen ngon ngu
pcall(function()
	buildToggle(function()
		rescanAll()
	end)
end)

hookAll()

task.spawn(function()
	while true do
		rescanAll()
		task.wait(CFG.scanRate)
	end
end)

-- ========================= hop server -> chay lai ========================
local OPEN  = "[=" .. "===["
local CLOSE = "]=" .. "===]"

local function armAutoRerun()
	if not CFG.autoRerun then return false end
	local src = G.BH3_SRC
	local payload
	if type(src) == "string" and #src >= 200 and not string.find(src, CLOSE, 1, true) then
		payload = "getgenv().BH3_SRC=" .. OPEN .. "\n" .. src .. "\n" .. CLOSE .. "\n"
			.. "loadstring(getgenv().BH3_SRC, 'BananaHuBB3')()"
	elseif type(CFG.selfUrl) == "string" and #CFG.selfUrl > 12 then
		-- khong co source day du -> tu tai lai chinh file nay tu URL
		G.BananaHuBB3_HubLoaded = nil
		payload = "getgenv().BananaHuBB3_HubLoaded = nil\n"
			.. "loadstring(game:HttpGet('" .. CFG.selfUrl .. "'))()"
	else
		return false
	end

	local candidates = {}
	if type(queue_on_teleport) == "function" then
		table.insert(candidates, function(s) queue_on_teleport(s) end)
	end
	pcall(function()
		if typeof(syn) == "table" and type(syn.queue_on_teleport) == "function" then
			table.insert(candidates, function(s) syn.queue_on_teleport(s) end)
		end
	end)
	pcall(function()
		if typeof(fluxus) == "table" and type(fluxus.queue_on_teleport) == "function" then
			table.insert(candidates, function(s) fluxus.queue_on_teleport(s) end)
		end
	end)
	pcall(function()
		local q = G.queue_on_teleport
		if type(q) == "function" then
			table.insert(candidates, function(s) q(s) end)
		end
	end)

	for i = 1, #candidates do
		if pcall(candidates[i], payload) then
			G.BH3_AutoRerun = true
			return true
		end
	end
	return false
end

armAutoRerun()

-- ============================== load the hub ==============================
local function loadHub()
	if G.BananaHuBB3_HubLoaded then
		rescanAll()
		return true
	end
	G.BananaHuBB3_HubLoaded = true

	local url = CFG.hubUrl
	local function fetch(u)
		local req = (type(http_request) == "function" and http_request)
			or (type(syn) == "table" and type(syn.request) == "function" and syn.request)
			or (type(request) == "function" and request)
		if type(req) == "function" then
			local ok, res = pcall(req, { Url = u, Method = "GET" })
			if ok and type(res) == "table" and type(res.Body) == "string" and #res.Body > 0 then
				return res.Body
			end
		end
		local ok2, body = pcall(function() return game:HttpGet(u) end)
		if ok2 and type(body) == "string" and #body > 0 then return body end
		return nil
	end

	local tries = 0
	local function attempt()
		tries = tries + 1
		local u = url
		if tries > 1 then
			u = url .. (string.find(url, "?", 1, true) and "&" or "?") .. "n=" .. tostring(os.time()) .. tostring(tries)
		end
		return pcall(function()
			local src = fetch(u)
			if type(src) ~= "string" or #src < 32 then
				error("empty source")
			end
			local fn, perr = loadstring(src)
			if not fn then error(perr) end
			fn()
		end)
	end

	local ok = attempt()
	if not ok then
		task.wait(1.5)
		ok = attempt()
	end
	if not ok then
		task.wait(3)
		ok = attempt()
	end

	task.wait(0.8)
	rescanAll()
	armAutoRerun()

	return ok
end

task.spawn(function()
	loadHub()
	-- hub co the tu dat queue_on_teleport rieng -> dat lai cua minh sau do
	task.delay(6, armAutoRerun)
	task.delay(15, armAutoRerun)
end)

return true
