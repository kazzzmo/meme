--=====================================================================--
--  BANANA HuBB3  -  Blox Fruits                                          --
--  Hub banana (Luraph v15.2) + lop giao dien tieng Viet                  --
--                                                                       --
--  1. doi ten menu   ->  Banana HuBB3 - Blox Fruits                     --
--  2. nut VI / EN moi: truot muot, gradient gold dung theme hub          --
--  3. tat sach thong bao do / xanh / vang + splash 30s che kin man hinh --
--  4. hop server xong tu dong chay lai script (queue_on_teleport)        --
--                                                                       --
--  Dung: copy toan bo file -> dan vao executor -> Execute.               --
--=====================================================================--

local SRC = [====[
-- ==========================================================================
--  Banana HuBB3  *  runtime layer for Banana Cat Hub v2 (Blox Fruits)
--  1. doi ten menu            -> Banana HuBB3 - Blox Fruits
--  2. nut VI / EN moi         -> animation muot, gradient gold dung theme hub
--  3. tat thong bao chu mau   -> do / xanh / vang khi chay script
--  4. hop server tu chay lai  -> queue_on_teleport
--  5. splash 30s che man hinh -> VI + EN, thanh loading vang dong
--  6. chan hoan toan chu thong bao do/xanh/vang cua hub (an ca Drawing)
-- ==========================================================================

local CFG = {
	hubUrl      = "https://raw.githubusercontent.com/kazzzmo/meme/refs/heads/main/banana",
	titleTo     = "Banana HuBB3",
	titleSuffix = "- Blox Fruits",
	killSpam    = true,
	startLang   = "VI",
	scanRate    = 0.40,
	splash      = true,
	splashTime  = 30,
	noticeGuard = true,
	guardTime   = 45,
	fastScan    = 0.15,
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
	if not out then
		out = core:gsub("[%a][%a'’]*", function(w)
			local m = WORDS[string.lower(w)]
			return m or w
		end)
	end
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

-- ================ chan han chu thong bao khi script khoi dong =============
-- 4 dong quang cao cua hub (do / xanh / vang o giua man hinh, khong khung)
local BOOT_T = os.clock()

local NOTICE_KEYS = {
	"free",
	"key",
	"discord",
	"youtube",
	"tiktok",
	"subscribe",
	"subcribe",
	"thông báo",
	"thong bao",
	"liên hệ",
	"lien he",
	"theo dõi",
	"theo doi",
	"telegram",
	"t.me/",
	"zalo",
	"facebook",
	"nhóm",
	"group",
	"script",
	"loading",
	"loaded",
	"please wait",
	"update",
	"admin",
}

local function looksLikeNoticeText(t)
	if type(t) ~= "string" then return false end
	local n = #t
	if n < 4 or n > 220 then return false end
	local low = string.lower(t)
	if string.find(low, "banana", 1, true) then return false end
	if string.find(low, "blox fruit", 1, true) then return false end
	if string.find(low, "hubb3", 1, true) then return false end
	for i = 1, #NOTICE_KEYS do
		if string.find(low, NOTICE_KEYS[i], 1, true) then return true end
	end
	return false
end

local function inGuard()
	if CFG.noticeGuard == false then return false end
	return (os.clock() - BOOT_T) <= (tonumber(CFG.guardTime) or 45)
end

-- chi an khi ca cum la chu troi (khong co nut) -> khong pha menu hub
local hiddenNotice = setmetatable({}, { __mode = "k" })

local function hideNoticeBox(lbl)
	local node, top = lbl, lbl
	for _ = 1, 10 do
		local p = node.Parent
		if not p then break end
		if p:IsA("ScreenGui") or p:IsA("CoreGui") or p:IsA("PlayerGui") then break end
		top = p
		node = p
	end
	local hasButton = false
	pcall(function()
		local list = top:GetDescendants()
		for i = 1, #list do
			local d = list[i]
			if d:IsA("TextButton") or d:IsA("ImageButton") or d:IsA("ScrollingFrame") or d:IsA("TextBox") then
				hasButton = true
				break
			end
		end
	end)
	if hasButton then return false end
	hiddenNotice[top] = true
	hiddenNotice[lbl] = true
	pcall(function()
		top.Visible = false
		top.BackgroundTransparency = 1
	end)
	pcall(function()
		lbl.Visible = false
		lbl.TextTransparency = 1
		lbl.TextStrokeTransparency = 1
	end)
	return true
end

-- chan tan goc: hub ghi lai Text moi frame -> hook __newindex, khong cho ghi
local textBlocked = setmetatable({}, { __mode = "k" })

local function hookTextWrite()
	local function patched(old)
		return newcclosure(function(self, k, v)
			if k == "Text" and type(v) == "string" and isSpamText(v) then
				textBlocked[self] = true
				pcall(function()
					self.Visible = false
					self.TextTransparency = 1
					self.TextStrokeTransparency = 1
				end)
				return
			end
			if k == "Visible" and v == true and textBlocked[self] then
				return
			end
			return old(self, k, v)
		end)
	end

	-- uu tien hookmetamethod (an toan hon getrawmetatable)
	if type(hookmetamethod) == "function" and type(newcclosure) == "function" then
		local done = pcall(function()
			local orig
			local wrapped = newcclosure(function(self, k, v)
				if k == "Text" and type(v) == "string" and isSpamText(v) then
					textBlocked[self] = true
					pcall(function()
						self.Visible = false
						self.TextTransparency = 1
						self.TextStrokeTransparency = 1
					end)
					return
				end
				if k == "Visible" and v == true and textBlocked[self] then
					return
				end
				if type(orig) ~= "function" then return end
				return orig(self, k, v)
			end)
			orig = hookmetamethod(game, "__newindex", wrapped)
			if type(orig) ~= "function" then error("no original __newindex") end
		end)
		if done then return true end
	end

	-- du phong: sua thang metatable
	if type(getrawmetatable) ~= "function" or type(setreadonly) ~= "function" or type(newcclosure) ~= "function" then
		return false
	end
	local mt = nil
	pcall(function() mt = getrawmetatable(game) end)
	if not mt or not mt.__newindex then return false end
	local old = mt.__newindex
	local ok = pcall(function()
		setreadonly(mt, false)
		mt.__newindex = patched(old)
		setreadonly(mt, true)
	end)
	return ok
end

-- neu hub ve bang Drawing API thi ScreenGui khong che duoc -> boc Drawing
local function guardDrawing()
	local env = (type(getgenv) == "function" and getgenv()) or _G
	local D = env and env.Drawing
	if type(D) ~= "table" or type(D.new) ~= "function" then return false end
	local realNew = D.new
	local wrapped = {}
	for k, v in pairs(D) do wrapped[k] = v end
	wrapped.new = function(kind, ...)
		local real = realNew(kind, ...)
		if real == nil then return real end
		local isText = type(kind) == "string" and string.lower(kind) == "text"
		if not isText then return real end
		local st = { on = false }
		local function kill()
			pcall(function()
				real.Visible = false
				real.Transparency = 1
			end)
		end
		return setmetatable({}, {
			__index = function(_, kk)
				local v = real[kk]
				if type(v) == "function" then
					return function(_, ...) return v(real, ...) end
				end
				return v
			end,
			__newindex = function(_, kk, vv)
				if kk == "Text" and type(vv) == "string" then
					if isSpamText(vv) or (inGuard() and looksLikeNoticeText(vv)) then
						st.on = true
					end
				end
				if st.on and (kk == "Visible" or kk == "Transparency") then
					kill()
					return
				end
				pcall(function() real[kk] = vv end)
				if st.on then kill() end
			end,
		})
	end
	env.Drawing = wrapped
	return true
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
		if MINE[node] or node.Name == "BananaHuBB3_LangUI" or node.Name == "BananaHuBB3_Splash" then return true end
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

local function suppressLabel(o)
	if not CFG.killSpam or isMine(o) then return false end
	local txt = o.Text
	if isSpamText(txt) then
		if textBlocked[o] then
			pcall(function()
				o.Visible = false
				o.TextTransparency = 1
			end)
		else
			hideChain(o)
		end
		return true
	end
	if o.ClassName == "TextLabel" and inGuard() and looksLikeNoticeText(txt) then
		if hideNoticeBox(o) then return true end
	end
	return false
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
					if not suppressLabel(o) then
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
		if not suppressLabel(obj) then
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

	local holder = ui(gui, "holder", {
		Size = UDim2.fromOffset(W, H),
		Position = UDim2.fromOffset(savedX or 14, savedY or 96),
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
		holder.Position = UDim2.new(
			startPos.X.Scale, startPos.X.Offset + delta.X,
			startPos.Y.Scale, startPos.Y.Offset + delta.Y
		)
	end)

	paint(false)
	return Toggle
end

-- ================================ splash =================================
-- bang thong bao che kin man hinh ~10s moi khi chay script (VI + EN)
local SPLASH_NAME = "BananaHuBB3_Splash"

local SPLASH_STATUS = {
	{ "Đang kết nối máy chủ...",     "Connecting to server..." },
	{ "Đang kiểm tra phiên bản...",  "Checking version..." },
	{ "Đang nạp lõi hub...",         "Loading hub core..." },
	{ "Đang dịch giao diện VI / EN...", "Applying VI / EN translation..." },
	{ "Sắp xong rồi, chờ xíu nữa...", "Almost done, hang on..." },
}

local GOLD_SEQ = ColorSequence.new({
	ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 240, 190)),
	ColorSequenceKeypoint.new(0.30, Color3.fromRGB(255, 208, 74)),
	ColorSequenceKeypoint.new(0.68, Color3.fromRGB(255, 150, 22)),
	ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 206, 96)),
})

local EDGE_SEQ = NumberSequence.new({
	NumberSequenceKeypoint.new(0.00, 1),
	NumberSequenceKeypoint.new(0.25, 0.15),
	NumberSequenceKeypoint.new(0.75, 0.15),
	NumberSequenceKeypoint.new(1.00, 1),
})

local function killSplash()
	for _, root in ipairs(roots()) do
		pcall(function()
			local old = root:FindFirstChild(SPLASH_NAME)
			if old then old:Destroy() end
		end)
	end
	local parent = safe(pickParent)
	if parent and typeof(parent) == "Instance" then
		pcall(function()
			local old = parent:FindFirstChild(SPLASH_NAME)
			if old then old:Destroy() end
		end)
	end
end

local function showSplash()
	killSplash()
	local parent = safe(pickParent)
	if not parent or typeof(parent) ~= "Instance" then return nil end

	local DUR = tonumber(CFG.splashTime) or 30

	local function label(par, props)
		local p = {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Font = Enum.Font.Gotham,
			TextSize = 14,
			TextColor3 = PAL.text,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			RichText = false,
			ZIndex = 6,
		}
		for k, v in pairs(props or {}) do p[k] = v end
		return new("TextLabel", p, par)
	end

	local gui = new("ScreenGui", {
		Name = SPLASH_NAME,
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		DisplayOrder = 1000000,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	}, parent)
	MINE[gui] = true

	-- giu splash LUON nam tren cung: hub co the tao ScreenGui DisplayOrder cao hon
	do
		local function maxOrder()
			local m = 0
			for _, rt in ipairs(roots()) do
				local list = safe(function() return rt:GetChildren() end)
				if list then
					for i = 1, #list do
						local o = list[i]
						if o ~= gui and o:IsA("LayerCollector") then
							local d = 0
							pcall(function() d = o.DisplayOrder end)
							if d > m then m = d end
						end
					end
				end
			end
			return m
		end
		task.spawn(function()
			while gui.Parent do
				pcall(function()
					local want = math.min(1000000000, maxOrder() + 5000)
					if gui.DisplayOrder ~= want then gui.DisplayOrder = want end
				end)
				task.wait(0.2)
			end
		end)
	end

	-- nen kin man hinh (duc hoan toan, khong xuyen thay chu thong bao ben duoi)
	local root = new("Frame", {
		Name = "root",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.fromRGB(8, 8, 11),
		BackgroundTransparency = 0,
		BorderSizePixel = 0,
		ZIndex = 1,
	}, gui)

	new("UIGradient", {
		Rotation = 90,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Color3.fromRGB(6, 6, 9)),
			ColorSequenceKeypoint.new(0.58, Color3.fromRGB(11, 10, 13)),
			ColorSequenceKeypoint.new(1.00, Color3.fromRGB(26, 19, 6)),
		}),
	}, root)

	local skip = new("TextButton", {
		Name = "skip",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 2,
	}, root)

	-- the thong bao
	local card = ui(root, "card", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(566, 344),
		BackgroundColor3 = Color3.fromRGB(19, 19, 22),
		BackgroundTransparency = 0.03,
		ZIndex = 3,
	})
	corner(card, 18)
	local cardStroke = stroke(card, PAL.gold, 1.4, 0.62)

	local shade = new("Frame", {
		Size = UDim2.new(1, 0, 1, 0),
		Position = UDim2.fromOffset(0, 8),
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 0.62,
		BorderSizePixel = 0,
		ZIndex = 2,
	}, card)
	corner(shade, 18)

	local topline = ui(card, "topline", {
		Size = UDim2.new(1, -56, 0, 2),
		Position = UDim2.fromOffset(28, 1),
		BackgroundColor3 = PAL.gold,
		ZIndex = 4,
	})
	corner(topline, 2)
	new("UIGradient", { Rotation = 0, Transparency = EDGE_SEQ, Color = GOLD_SEQ }, topline)

	-- responsive cho dien thoai
	local scale = new("UIScale", { Scale = 1 }, card)
	local cam = safe(function() return workspace.CurrentCamera end)
	local vp = (cam and cam.ViewportSize) or Vector2.new(1280, 720)
	local base = math.clamp(math.min((vp.X - 36) / 566, (vp.Y - 110) / 344), 0.60, 1.04)
	scale.Scale = base * 0.93
	tween(scale, 0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out, { Scale = base })

	-- vong xoay loading
	local spin = ui(card, "spin", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 18),
		Size = UDim2.fromOffset(46, 46),
		ZIndex = 5,
	})
	for i = 1, 8 do
		local ang = ((i - 1) / 8) * math.pi * 2
		local dot = new("Frame", {
			Size = UDim2.fromOffset(7, 7),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, math.cos(ang) * 18, 0.5, math.sin(ang) * 18),
			BackgroundColor3 = PAL.gold,
			BackgroundTransparency = 0.10 + (i - 1) * 0.09,
			BorderSizePixel = 0,
			ZIndex = 6,
		}, spin)
		corner(dot, 99)
	end

	-- tieu de
	local title = label(card, {
		Name = "title",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 70),
		Size = UDim2.new(1, -40, 0, 40),
		Font = Enum.Font.GothamBlack,
		TextSize = 34,
		Text = "BANANA HuBB3",
		TextColor3 = PAL.gold,
		ZIndex = 6,
	})
	new("UIGradient", { Rotation = 0, Color = GOLD_SEQ }, title)
	new("UIStroke", { Color = Color3.fromRGB(40, 26, 0), Thickness = 2, Transparency = 0.35 }, title)

	local sub = label(card, {
		Name = "sub",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 110),
		Size = UDim2.new(1, -40, 0, 16),
		Font = Enum.Font.GothamMedium,
		TextSize = 12,
		Text = "BLOX FRUITS  •  HUB v3",
		TextColor3 = PAL.muted,
		TextTransparency = 0.15,
	})

	local line = ui(card, "line", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 134),
		Size = UDim2.new(1, -96, 0, 1),
		BackgroundColor3 = PAL.gold,
		BackgroundTransparency = 0.35,
	})
	new("UIGradient", { Rotation = 0, Transparency = EDGE_SEQ }, line)

	-- dong chu chinh VI
	label(card, {
		Name = "vi",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 142),
		Size = UDim2.new(1, -48, 0, 22),
		Font = Enum.Font.GothamBold,
		TextSize = 19,
		Text = "Đang Chờ Loading Script, Vui Lòng Chờ",
		TextColor3 = PAL.text,
	})

	-- dong chu chinh EN
	label(card, {
		Name = "en",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 164),
		Size = UDim2.new(1, -48, 0, 18),
		Font = Enum.Font.Gotham,
		TextSize = 14,
		Text = "Loading Script, Please Wait...",
		TextColor3 = PAL.muted,
		TextTransparency = 0.05,
	})

	-- cau dua VI
	label(card, {
		Name = "jokeVI",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 188),
		Size = UDim2.new(1, -48, 0, 18),
		Font = Enum.Font.GothamBold,
		TextSize = 14,
		Text = "Đi Mấy Đứa Script Banana Này Hàng Rep 1:1 Nhá :)))",
		TextColor3 = PAL.gold,
	})

	-- cau dua EN
	label(card, {
		Name = "jokeEN",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 207),
		Size = UDim2.new(1, -48, 0, 16),
		Font = Enum.Font.Gotham,
		TextSize = 12,
		Text = "Banana script? 1:1 rep, no cap :)))",
		TextColor3 = PAL.muted,
		TextTransparency = 0.25,
	})

	-- thanh tien trinh
	local barbg = ui(card, "barbg", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 234),
		Size = UDim2.new(1, -48, 0, 9),
		BackgroundColor3 = Color3.fromRGB(42, 42, 50),
		BackgroundTransparency = 0.15,
	})
	corner(barbg, 5)

	local fill = new("Frame", {
		Name = "fill",
		Size = UDim2.new(0, 0, 1, 0),
		BackgroundColor3 = PAL.gold,
		BorderSizePixel = 0,
		ZIndex = 6,
	}, barbg)
	corner(fill, 5)
	new("UIGradient", { Rotation = 0, Color = GOLD_SEQ }, fill)

	local pct = label(card, {
		Name = "pct",
		AnchorPoint = Vector2.new(0, 0),
		Position = UDim2.fromOffset(24, 248),
		Size = UDim2.fromOffset(120, 16),
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		Text = "0%",
		TextColor3 = PAL.gold,
		TextXAlignment = Enum.TextXAlignment.Left,
	})

	local count = label(card, {
		Name = "count",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -24, 0, 248),
		Size = UDim2.fromOffset(230, 16),
		Font = Enum.Font.Gotham,
		TextSize = 12,
		Text = "Còn " .. tostring(DUR) .. "s",
		TextColor3 = PAL.muted,
		TextXAlignment = Enum.TextXAlignment.Right,
	})

	local statVI = label(card, {
		Name = "statVI",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 274),
		Size = UDim2.new(1, -48, 0, 16),
		Font = Enum.Font.Gotham,
		TextSize = 13,
		Text = SPLASH_STATUS[1][1],
		TextColor3 = PAL.text,
		TextTransparency = 0.15,
	})

	local statEN = label(card, {
		Name = "statEN",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 292),
		Size = UDim2.new(1, -48, 0, 15),
		Font = Enum.Font.Gotham,
		TextSize = 11,
		Text = SPLASH_STATUS[1][2],
		TextColor3 = PAL.muted,
		TextTransparency = 0.4,
	})

	local foot = label(card, {
		Name = "foot",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 316),
		Size = UDim2.new(1, -48, 0, 14),
		Font = Enum.Font.GothamMedium,
		TextSize = 11,
		Text = "Banana HuBB3  •  rep 1:1",
		TextColor3 = PAL.gold2,
		TextTransparency = 0.45,
	})

	local hint = label(root, {
		Name = "hint",
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -40),
		Size = UDim2.fromOffset(320, 16),
		Font = Enum.Font.Gotham,
		TextSize = 12,
		Text = "",
		TextColor3 = PAL.muted,
		TextTransparency = 1,
	})

	-- hien dan
	-- nen da duc san, khong tween cho khoi lo chu ben duoi
	root.BackgroundTransparency = 0
	task.delay(1.2, function()
		pcall(function()
			hint.Text = "Chạm để bỏ qua  •  Tap to skip"
			tween(hint, 0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, { TextTransparency = 0.45 })
		end)
	end)

	local spinT = 0
	task.spawn(function()
		while gui.Parent do
			spinT = spinT + 0.03
			pcall(function() spin.Rotation = (spinT * 210) % 360 end)
			task.wait(0.03)
		end
	end)

	-- dong bang
	local t0 = os.clock()
	local closed = false

	local function finish()
		if closed then return end
		closed = true
		local list = safe(function() return gui:GetDescendants() end) or {}
		local info = TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		for _, o in ipairs(list) do
			pcall(function()
				if o:IsA("TextLabel") or o:IsA("TextButton") then
					TweenService:Create(o, info, {
						TextTransparency = 1,
						TextStrokeTransparency = 1,
						BackgroundTransparency = 1,
					}):Play()
				elseif o:IsA("Frame") then
					TweenService:Create(o, info, { BackgroundTransparency = 1 }):Play()
				elseif o:IsA("UIStroke") then
					TweenService:Create(o, info, { Transparency = 1 }):Play()
				elseif o:IsA("UIGradient") then
					TweenService:Create(o, info, { Transparency = NumberSequence.new(1) }):Play()
				elseif o:IsA("UIScale") then
					TweenService:Create(o, info, { Scale = base * 1.06 }):Play()
				end
			end)
		end
		task.delay(0.55, function()
			pcall(function() gui:Destroy() end)
		end)
	end

	skip.MouseButton1Click:Connect(finish)

	task.spawn(function()
		local shownIdx = 1
		while not closed do
			local el = os.clock() - t0
			local p = math.clamp(el / DUR, 0, 1)
			pcall(function()
				fill.Size = UDim2.new(p, 0, 1, 0)
				pct.Text = tostring(math.min(100, math.floor(p * 100))) .. "%"
				local left = math.max(0, math.ceil(DUR - el))
				count.Text = "Còn " .. tostring(left) .. "s  •  " .. tostring(left) .. "s left"
			end)

			local idx = math.min(#SPLASH_STATUS, math.floor(el / (DUR / #SPLASH_STATUS)) + 1)
			if idx ~= shownIdx then
				shownIdx = idx
				pcall(function()
					statVI.Text = SPLASH_STATUS[idx][1]
					statEN.Text = SPLASH_STATUS[idx][2]
				end)
			end

			if el >= DUR then break end
			task.wait(0.05)
		end
		if closed then return end
		pcall(function()
			fill.Size = UDim2.new(1, 0, 1, 0)
			pct.Text = "100%"
			count.Text = "Xong  •  Done"
			statVI.Text = "Hoàn tất! Đang mở hub..."
			statEN.Text = "Complete! Opening hub..."
		end)
		task.wait(0.35)
		finish()
	end)

	return gui
end

-- ================================== boot ==================================
local G = (type(getgenv) == "function" and getgenv()) or _G

blockCoreNotifs()
blockConsole()
guardDrawing()
hookTextWrite()

-- bang thong bao che man hinh 30s (VI + EN)
if CFG.splash ~= false then
	pcall(showSplash)
end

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
		local wait_ = CFG.scanRate
		if inGuard() then
			wait_ = tonumber(CFG.fastScan) or 0.15
		end
		task.wait(wait_)
	end
end)

-- ========================= hop server -> chay lai ========================
local OPEN  = "[=" .. "===["
local CLOSE = "]=" .. "===]"

local function armAutoRerun()
	if not CFG.autoRerun then return false end
	local src = G.BH3_SRC
	if type(src) ~= "string" or #src < 200 then return false end
	if string.find(src, CLOSE, 1, true) then return false end

	local payload = "getgenv().BH3_SRC=" .. OPEN .. "\n" .. src .. "\n" .. CLOSE .. "\n"
		.. "loadstring(getgenv().BH3_SRC, 'BananaHuBB3')()"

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
	local function attempt()
		return pcall(function()
			local src = game:HttpGet(url)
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

]====]

local G = (type(getgenv) == "function" and getgenv()) or _G
G.BH3_SRC = SRC

local chunk, err = loadstring(SRC, "BananaHuBB3")
if not chunk then
	warn("[Banana HuBB3] " .. tostring(err))
	return
end

return chunk()
