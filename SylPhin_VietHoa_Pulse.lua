-- SylPhin Hub | Blox Fruits | VI / EN · Pulse
-- UI translation layer. The external loader runs separately and can change.
-- Use TARGET_GUI_NAME only if you know the exact name of the hub's ScreenGui.
-- Start network I/O while the local interface is being built.
local fetched,source
task.spawn(function()
    fetched,source=pcall(function() return game:HttpGet("https://raw.githubusercontent.com/SylPhinn/SylPhinHub/refs/heads/main/BloxFruits") end)
end)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
local env = getgenv and getgenv() or _G
-- Release a previous UI from this translation series when switching in the same session.
local previous={
    KitsuneMonoLanguage="KitsuneMonoLanguageCleanup",
    GbZyuuRubyLanguage="GbZyuuRubyLanguageCleanup",
    ZenPrismLanguage="ZenPrismLanguageCleanup",
    VoidSilverLanguage="VoidSilverLanguageCleanup",
    TeddyVioletLanguage="TeddyVioletLanguageCleanup",
    AjjansCrimsonLanguage="AjjansCrimsonLanguageCleanup",
    AchaoticLanguageSwitch="AchaoticLanguageCleanup",
    OrcaSilverLanguage="OrcaSilverLanguageCleanup",
    TenzMonoLanguage="TenzMonoLanguageCleanup"
}
for name,cleanup in pairs(previous) do
    if type(env[cleanup])=="function" then pcall(env[cleanup]) end
end
local CLEANUP = "SylPhinPulseLanguageCleanup"
if type(env[CLEANUP]) == "function" then pcall(env[CLEANUP]) end
-- Optional: set this to the exact ScreenGui name if auto-detection misses it.
local TARGET_GUI_NAME = ""
local roots = {playerGui}
local function addRoot(root)
    if typeof(root) ~= "Instance" then return end
    for _, old in ipairs(roots) do if old == root then return end end
    table.insert(roots, root)
end
pcall(function() addRoot(game:GetService("CoreGui")) end)
if type(gethui) == "function" then pcall(function() addRoot(gethui()) end) end
local dict = {
['Info And Status']='Thông tin và trạng thái', ['Farming']='Cày cuốc', ['Setting']='Cài đặt', ['Fishing']='Câu cá', ['Quest And Item']='Nhiệm vụ và vật phẩm', ['Sea Event']='Sự kiện biển', ['Volcano Event']='Sự kiện núi lửa', ['Mirage And Race']='Đảo bí ẩn và tộc', ['Stats And Esp']='Chỉ số và ESP', ['Fruit And Raid']='Trái ác quỷ và Raid', ['Local Player']='Nhân vật', ['Teleport']='Dịch chuyển', ['Shopping']='Cửa hàng', ['Miscellaneous']='Khác', ['Dojo']='Võ đường', ['Droco Trial']='Thử thách Draco', ['Volcano Crafting']='Chế tạo núi lửa', ['Prehistoric Island']='Đảo tiền sử', ['Mirage Island']='Đảo bí ẩn', ['FullMoon Status']='Trạng thái trăng tròn', ['Races V2 And V3']='Tộc V2 và V3', ['Trial Race V4']='Thử thách tộc V4', ['Stats']='Chỉ số', ['Stats Value']='Số điểm cộng', ['Fruit']='Trái ác quỷ', ['Stock Fruit']='Trái đang bán', ['Advance Fruit Stock']='Kho trái nâng cao', ['Normal Fruit Stock']='Kho trái thường', ['Error while retrieving data.']='Lỗi khi lấy dữ liệu.', ['Raid']='Đột kích', ['Dungeon']='Hầm ngục', ['Combat']='Chiến đấu', ['Quest Player']='Nhiệm vụ người chơi', ['Local Player Setting']='Cài đặt nhân vật', ['Sea']='Biển', ['Island']='Đảo', ['Portal']='Cổng', ['Shop']='Cửa hàng', ['Fighting Style']='Võ thuật', ['Accessories']='Phụ kiện', ['Weapon']='Vũ khí', ['Fragment']='Mảnh vỡ', ['Server']='Máy chủ', ['GUI']='Giao diện', ['Boost FPS']='Tăng FPS', ['Other']='Khác', ['ChangeBusoStage']='Đổi cấp Haki vũ trang', ['Turn on Time']='Bật thời gian đã chọn', ['Turn on increase Boats']='Bật tăng tốc thuyền', ['Turn on Low CPU']='Giảm tải CPU', ['Turn on Fast Mode']='Bật chế độ nhanh', ['Turn on RTX Mode']='Bật chế độ RTX', ['Turn on Full Bright']='Bật sáng tối đa', ['Remove Sky Fog']='Xóa sương mù', ['Rain Fruits (Client)']='Mưa trái ác quỷ (hiển thị cục bộ)', ['Set Pirate Team']='Chọn phe hải tặc', ['Set Marine Team']='Chọn phe hải quân', ['Unlock All Portals']='Mở tất cả cổng', ['Select Haki States']='Chọn cấp Haki', ['Turn on Walk on Water']='Bật đi trên nước', ['Turn on Ice Walk']='Bật đi trên băng', ['Disable Leader Board GUI']='Ẩn bảng xếp hạng', ['Redeem All Codes']='Nhập tất cả code', ['Rejoin Server']='Vào lại máy chủ', ['Hop Server']='Đổi máy chủ', ['Hop to Lowest Players']='Đổi sang máy chủ ít người nhất', ['Hop to Lowest Pings Server']='Đổi sang máy chủ ping thấp nhất', ['Input Job Id']='Nhập Job ID', ['Copy Job ID']='Sao chép Job ID', ['Open Awakenings Expert']='Mở chuyên gia thức tỉnh', ['Open Title Selection']='Mở chọn danh hiệu', ['Dash No Cooldown']='Lướt không hồi chiêu', ['Enable Fly']='Bật bay', ['Speed Fly Mode']='Tốc độ bay', ['Ignore Same Teams']='Bỏ qua cùng phe', ['Accept Allies']='Chấp nhận đồng minh', ['Get Fruit In Inventory Below 1M']='Lấy trái dưới 1 triệu trong kho', ['Kill Aura']='Tự diệt quái xung quanh', ['Change Transparency can see']='Điều chỉnh độ trong suốt để dễ nhìn', ['Swap Drago Race']='Đổi tộc Draco', ['Look Moon + Auto V3']='Nhìn trăng và tự bật V3', ['Talk With Stone']='Nói chuyện với phiến đá', ['All Players On Server']='Tất cả người chơi trong máy chủ', ['Aimbot Status']='Trạng thái tự ngắm', ['Aimbot Method Skills']='Tự ngắm kỹ năng', ['Aimbot Camera Closet Players']='Tự ngắm người gần camera', ['Instance Energy [ INF ]']='Năng lượng vô hạn', ['Instance Soru [ INF ]']='Soru vô hạn', ['Instance Mink V3 [ INF ]']='Mink V3 vô hạn', ['Instance Observation Range [ INF ]']='Tầm quan sát vô hạn',
}
local phrases = {
{'Prehistoric Island','Đảo tiền sử'}, {'Mirage Island','Đảo bí ẩn'}, {'Dragon Eggs','trứng rồng'}, {'Dino Bones','xương khủng long'}, {'Volcanic Magnet','nam châm núi lửa'}, {'Volcano Event','sự kiện núi lửa'}, {'Dragon Dojo','võ đường rồng'}, {'Advanced Fruit Dealer','đại lý trái nâng cao'}, {'Highest Point','điểm cao nhất'}, {'Mirage Chest','rương đảo bí ẩn'}, {'Race Doors','cửa tộc'}, {'Temple of Time','đền thời gian'}, {'Ancient Clock','đồng hồ cổ'}, {'Ancient One','người cổ đại'}, {'Legendary Sword','kiếm huyền thoại'}, {'Haki Color','màu Haki'}, {'Sea Event Island','đảo sự kiện biển'}, {'Advanced Dealer','đại lý nâng cao'}, {'Player Quest','nhiệm vụ người chơi'}, {'Select Players','người chơi đã chọn'}, {'Blox Fruit','trái ác quỷ'}, {'Refund Stats','đặt lại chỉ số'}, {'Reroll Race','đổi tộc ngẫu nhiên'}, {'Safe Mode','chế độ an toàn'}, {'Next Island','đảo tiếp theo'}, {'Raid Chip','chip Raid'}, {'Microchip Law','chip Law'}, {'Tween To','di chuyển đến'}, {'Tween to','di chuyển đến'}, {'Teleport To','dịch chuyển đến'}, {'Teleport to','dịch chuyển đến'}, {'Auto','Tự động'}, {'Select','Chọn'}, {'Upgrade','nâng cấp'}, {'Collect','thu thập'}, {'Find','tìm'}, {'Start','bắt đầu'}, {'Complete','hoàn thành'}, {'Train','luyện'}, {'Craft','chế tạo'}, {'Buy','mua'}, {'Kill','tiêu diệt'}, {'Store','cất'}, {'Drop','thả'}, {'Random','quay ngẫu nhiên'}, {'Travel','đến'}, {'Teleport','dịch chuyển'}, {'Tween','di chuyển'}, {'Status','trạng thái'}, {'Esp','ESP'}, {'Player','người chơi'}, {'Chest','rương'}, {'Fruit','trái ác quỷ'}, {'Flower','hoa'}, {'Berry','quả mọng'}, {'Island','đảo'}, {'Melee','võ thuật'}, {'Swords','kiếm'}, {'Sword','kiếm'}, {'Gun','súng'}, {'Defense','phòng thủ'}, {'Gear','bánh răng'}, {'Pull Lever','kéo cần gạt'}, {'Look At Moon','nhìn trăng'}, {'Awakening','thức tỉnh'}, {'Enable','bật'}, {'Get','lấy'}, {'Reset','đặt lại'}, {'False','Không'}, {'True','Có'}, {'Moon','Trăng'}, {'Next Night','Đêm tiếp theo'}, {'Sea','Biển'}, {'Exit','lối thoát'}, {'Spectate','quan sát'}, {'Aim Method','cách ngắm'}, {'Time','thời gian'}, {'Open','mở'}, {'Farm','cày'}, {'Boss','boss'}, {'Mastery','thông thạo'}, {'Level','cấp độ'}, {'Attack','tấn công'}, {'Skill','kỹ năng'}, {'Skills','kỹ năng'}, {'Fast','nhanh'}, {'Speed','tốc độ'}, {'Boat','thuyền'}, {'Fishing','câu cá'}, {'Quest','nhiệm vụ'}, {'Material','nguyên liệu'}, {'Chest','rương'}, {'Hop','đổi máy chủ'}, {'Health','máu'}, {'Distance','khoảng cách'}, {'Weapon','vũ khí'}, {'Refresh','làm mới'}, {'Stop','dừng'}, {'Enable','bật'}, {'Disable','tắt'}, {'Patch','vá'}, {'After','sau'}, {'When','khi'}, {'All','tất cả'}, {'Method','phương thức'}, {'Human','người'}, {'Angel','thiên thần'}, {'FishMan','người cá'}, {'Black Leg','Hắc Cước'}, {'ElectricClaw','Vuốt Điện'}, {'DragonTalon','Long Trảo'}, {'Fishman Karate','Karate Người Cá'}, {'Buso','Haki vũ trang'}, {'Ken','Haki quan sát'}, {'Geppo','nhảy trên không'}, {'Soru','lướt nhanh'},
}

-- Common UI labels and alternative spellings.
local extra = {
    ["Main"]="Chính", ["General"]="Chung", ["Settings"]="Cài đặt",
    ["Information"]="Thông tin", ["Info"]="Thông tin", ["Home"]="Trang chủ",
    ["Farm"]="Cày cuốc", ["Auto Farm"]="Tự động cày", ["Auto Farm Level"]="Tự động cày cấp",
    ["Auto Farm Nearest"]="Tự động cày quái gần nhất", ["Select Weapon"]="Chọn vũ khí",
    ["Select Mob"]="Chọn quái", ["Select Boss"]="Chọn boss", ["Select Material"]="Chọn nguyên liệu",
    ["Select Island"]="Chọn đảo", ["Auto Farm Chest"]="Tự động cày rương",
    ["Auto Farm Boss"]="Tự động cày boss", ["Auto Farm Material"]="Tự động cày nguyên liệu",
    ["Fast Attack"]="Đánh nhanh", ["Bring Mobs"]="Gom quái", ["Accept Quests"]="Nhận nhiệm vụ",
    ["UI Scale"]="Kích thước giao diện", ["Normal"]="Bình thường", ["Small"]="Nhỏ", ["Large"]="Lớn",
    ["Sea Events"]="Sự kiện biển", ["Race"]="Tộc", ["Races"]="Các tộc", ["Quests"]="Nhiệm vụ",
    ["Items"]="Vật phẩm", ["Materials"]="Nguyên liệu", ["Players"]="Người chơi",
    ["Fruits"]="Trái ác quỷ", ["Misc"]="Khác", ["Miscellaneous"]="Khác", ["Visuals"]="Hiển thị",
    ["Enabled"]="Đã bật", ["Disabled"]="Đã tắt", ["On"]="Bật", ["Off"]="Tắt",
    ["Search"]="Tìm kiếm", ["Search..."]="Tìm kiếm...", ["Close"]="Đóng", ["Cancel"]="Hủy",
    ["Confirm"]="Xác nhận", ["Save"]="Lưu", ["Loading..."]="Đang tải...", ["Refresh"]="Làm mới",
    ["Select"]="Chọn", ["None"]="Không có", ["Not Found"]="Không tìm thấy", ["Found"]="Đã tìm thấy",
    ["Status"]="Trạng thái", ["Full Moon"]="Trăng tròn", ["Kitsune Island"]="Đảo Kitsune",
    ["Frozen Dimension"]="Không gian băng giá", ["Auto Fishing"]="Tự động câu cá",
    ["Auto Sell Fish"]="Tự động bán cá", ["Select Fishing Rod"]="Chọn cần câu",
    ["Select Bait"]="Chọn mồi câu", ["Auto Buy Bait"]="Tự động mua mồi",
    ["Auto Random Fruit"]="Tự động quay trái", ["Auto Store Fruit"]="Tự động cất trái",
    ["Auto Collect Fruit"]="Tự động nhặt trái", ["Auto Start Raid"]="Tự động bắt đầu Raid",
    ["Auto Awakening"]="Tự động thức tỉnh", ["Auto Train V4"]="Tự động luyện V4",
    ["Auto Pull Lever"]="Tự động kéo cần gạt", ["Auto Complete Trial Race"]="Tự động hoàn thành thử thách tộc",
    ["Server Hop"]="Đổi máy chủ", ["Rejoin"]="Vào lại", ["Copy"]="Sao chép", ["Discord"]="Discord",
    ["Language"]="Ngôn ngữ", ["Theme"]="Giao diện", ["Notifications"]="Thông báo"
}
for k,v in pairs(extra) do dict[k]=v end
local legacyStatusLabels={
    ["Status And Server"]="Trạng thái và máy chủ",
    ["Live world status and server diagnostics"]="Trạng thái thế giới và thông tin máy chủ",
    ["Farm Setup"]="Cài đặt cày cuốc", ["Skill Setup"]="Cài đặt kỹ năng",
    ["MOON PHASE"]="Giai đoạn mặt trăng", ["NEXT NIGHT"]="Đêm tiếp theo",
    ["WORLD"]="Thế giới", ["ELITE HUNTER"]="Thợ săn tinh anh",
    ["TYRANT EYES"]="Mắt Tyrant", ["BOSSES NEARBY"]="Boss gần đây",
    ["NONE VISIBLE"]="Không thấy", ["NOT VISIBLE"]="Không thấy",
    ["NOT FOUND"]="Không tìm thấy", ["WORLD TIMER"]="Thời gian thế giới",
    ["SERVER TIMER"]="Thời gian máy chủ", ["NEXT CHALICE / FIST"]="Chén thánh / Nắm đấm tiếp theo",
    ["Online"]="Trực tuyến", ["Offline"]="Ngoại tuyến", ["Idle"]="Chờ",
    ["BLOX FRUIT · V2"]="BLOX FRUIT · V2"
}
for k,v in pairs(legacyStatusLabels) do dict[k]=v end
local legacyFarmLabels={
 ["Level, Targets & Materials"]="Cấp độ, mục tiêu và nguyên liệu",
 ["Quest, Bring & Positioning"]="Nhiệm vụ, gom quái và vị trí",
 ["Active: Idle"]="Hoạt động: Đang chờ",
 ["Level & Mastery Farm"]="Cày cấp và thông thạo",
 ["Farm Method"]="Phương thức cày", ["Quest Farm..."]="Cày nhiệm vụ...",
 ["Double Quest"]="Nhiệm vụ kép", ["Nearest Distance"]="Khoảng cách gần nhất",
 ["Auto Mastery Farm"]="Tự động cày thông thạo", ["Mastery Health %"]="Ngưỡng máu để cày thông thạo %",
 ["Quest & Enemy Bring"]="Nhiệm vụ và gom quái",
 ["Quest Accept..."]="Nhận nhiệm vụ...", ["Walk to NPC"]="Đi tới NPC",
 ["Auto Set Spawn Point"]="Tự động đặt điểm hồi sinh", ["Bring Enemies"]="Gom quái",
 ["Bring Radius"]="Bán kính gom quái", ["Movement & Positioning"]="Di chuyển và vị trí",
 ["Tween Speed"]="Tốc độ di chuyển", ["Teleport Method"]="Phương thức dịch chuyển",
 ["Use Portal Teleport"]="Dùng cổng dịch chuyển", ["World"]="Thế giới",
 ["Bosses"]="Boss", ["Dragon"]="Rồng", ["Quest"]="Nhiệm vụ", ["Quest Farm"]="Cày nhiệm vụ",
 ["Level, Targets and Materials"]="Cấp độ, mục tiêu và nguyên liệu"
}
for k,v in pairs(legacyFarmLabels) do dict[k]=v end
-- Exact captions have priority over individual words.
local extraFarmLabels={
    ["Blox Fruits"]="Blox Fruits", ["Idle"]="Đang chờ",
    ["Home"]="Trang chủ", ["Farming"]="Cày cuốc", ["Shop"]="Cửa hàng",
    ["Travel"]="Di chuyển", ["Fruit & Raid"]="Trái & Raid", ["Sea Event"]="Sự kiện biển",
    ["Automated level, material, boss & chest farming"]="Tự cày cấp, kiếm nguyên liệu, săn boss và nhặt rương",
    ["Automated level, material, boss and chest farming"]="Tự cày cấp, kiếm nguyên liệu, săn boss và nhặt rương",
    ["Main Farming"]="Cày cuốc chính", ["Auto Farm Level"]="Tự động cày cấp",
    ["Quest progression & nearest mob"]="Theo nhiệm vụ và quái gần nhất",
    ["Auto Farm Cake Prince"]="Tự săn Cake Prince",
    ["Cake Land mobs & Mirror Dimension"]="Quái ở Đảo Bánh và Thế Giới Gương",
    ["Auto Farm Bone"]="Tự farm xương", ["Auto Farm Bones"]="Tự farm xương",
    ["Haunted Castle nearest mob rotation"]="Luân phiên đánh quái gần nhất ở Lâu Đài Ma",
    ["Auto Farm Tyrant of the Skies"]="Tự săn Tyrant of the Skies",
    ["Tiki Outpost mobs & Eagle Boss"]="Quái ở Tiền Đồn Tiki và boss Đại Bàng",
    ["Auto Farm Materials"]="Tự kiếm nguyên liệu", ["Auto Farm Chests"]="Tự nhặt rương",
    ["Auto Farm Bosses"]="Tự săn boss", ["Auto Farm Nearest Mob"]="Tự đánh quái gần nhất",
    ["Boss Farming"]="Săn boss", ["Chest Farming"]="Nhặt rương",
    ["Material Farming"]="Kiếm nguyên liệu", ["Mastery Farming"]="Cày thông thạo",
    ["Fruit & Raids"]="Trái & Raid", ["Nearest Mob"]="Quái gần nhất",
    ["Search..."]="Tìm kiếm...", ["Search…"]="Tìm kiếm…", ["Search features..."]="Tìm chức năng...",
    ["Search features"]="Tìm chức năng", ["No results found"]="Không tìm thấy kết quả",
    ["Configuration"]="Cấu hình", ["Save Config"]="Lưu cấu hình",
    ["Load Config"]="Tải cấu hình", ["Reset Config"]="Đặt lại cấu hình"
}
for k,v in pairs(extraFarmLabels) do dict[k]=v end
-- TENZ HUB. Exact labels take precedence over single-word substitutions.
local tenzLabels={
    ["TENZ HUB"]="TENZ HUB", ["B L O X F R U I T S"]="B L O X F R U I T S",
    ["Items"]="Vật phẩm", ["Melee"]="Cận chiến", ["Fruit"]="Trái ác quỷ",
    ["Boss"]="Boss", ["Race"]="Tộc", ["Sea"]="Biển", ["Prehistoric"]="Đảo tiền sử",
    ["Event"]="Sự kiện", ["Events"]="Sự kiện", ["Fishing"]="Câu cá",
    ["Player & PvP"]="Người chơi & PvP", ["Player &amp; PvP"]="Người chơi &amp; PvP",
    ["Player and PvP"]="Người chơi và PvP", ["Player"]="Người chơi",
    ["Find, buy, raid, awaken"]="Tìm, mua, đột kích và thức tỉnh",
    ["Find, buy, raid & awaken"]="Tìm, mua, đột kích và thức tỉnh",
    ["Find, buy, raid and awaken"]="Tìm, mua, đột kích và thức tỉnh",
    ["Finder"]="Tìm trái", ["Select Fruit"]="Chọn trái", ["Select Fruits"]="Chọn trái",
    ["Auto Find Fruit"]="Tự tìm trái", ["Fruit Spawn Notify"]="Báo khi trái xuất hiện",
    ["Toast when a fruit spawns in the world"]="Hiện thông báo khi có trái mới",
    ["Auto Collect Fruit Spawn"]="Tự nhặt trái mới xuất hiện",
    ["Flies to every fruit that spawns and picks it up"]="Bay đến nhặt từng trái mới xuất hiện",
    ["Bring Fruit"]="Gom trái", ["Picks up every fruit on the map"]="Nhặt tất cả trái trên bản đồ",
    ["Next Fruit Spawn"]="Lần xuất hiện tiếp theo",
    ["Minutes until the next world fruit"]="Số phút còn lại đến khi có trái mới",
    ["Shop"]="Cửa hàng", ["Auto Random Fruit"]="Tự động quay trái",
    ["Rolls the Blox Fruit Gacha whenever the cooldown is ready"]="Quay Gacha ngay khi hết thời gian chờ",
    ["Rolls the Blox Fruit Gacha whenever the cooldown ends"]="Quay Gacha ngay khi hết thời gian chờ",
    ["Rolls the Blox Fruit Gacha whenever the cooldown is up"]="Quay Gacha ngay khi hết thời gian chờ",
    ["Auto Buy Fruit"]="Tự mua trái", ["Auto Store Fruit"]="Tự động cất trái",
    ["Go To Advanced Fruit Dealer"]="Đến đại lý trái cao cấp",
    ["Advanced Fruit Dealer"]="Đại lý trái cao cấp", ["Blox Fruit Dealer"]="Đại lý trái ác quỷ",
    ["Blox Fruit Gacha"]="Gacha trái ác quỷ", ["Snipe Fruits"]="Trái cần canh mua",
    ["Auto Snipe Mirage Dealer"]="Tự canh mua ở đảo Mirage",
    ["Buys picked fruits from the Advanced Fruit Dealer"]="Mua trái đã chọn ở đại lý cao cấp",
    ["Buys picked fruits from the Advanced Fruit Dealer on Mirage Island"]="Mua trái đã chọn ở đại lý trên đảo Mirage",
    ["Eat Priority"]="Ưu tiên ăn", ["Auto Eat Best Fruit"]="Tự ăn trái tốt nhất",
    ["Eats the priciest picked fruit you own"]="Ăn trái đắt nhất bạn có trong danh sách",
    ["Eats the priciest picked fruit you own when available"]="Ăn trái đắt nhất đã chọn khi có sẵn",
    ["Raid"]="Đột kích", ["Raids"]="Đột kích", ["Select Chip"]="Chọn chip",
    ["Buy Chip"]="Mua chip", ["Auto Buy Chip"]="Tự mua chip", ["Raid Chip"]="Chip đột kích",
    ["Select Raid"]="Chọn đợt đột kích", ["Start Raid"]="Bắt đầu đột kích",
    ["Auto Raid"]="Tự đột kích", ["Auto Next Island"]="Tự sang đảo tiếp theo",
    ["Awaken"]="Thức tỉnh", ["Awakening"]="Thức tỉnh", ["Auto Awaken"]="Tự thức tỉnh",
    ["Flame"]="Lửa", ["Ice"]="Băng", ["Sand"]="Cát", ["Dark"]="Bóng tối",
    ["Light"]="Ánh sáng", ["Magma"]="Dung nham", ["Quake"]="Chấn động",
    ["Buddha"]="Phật tổ", ["Phoenix"]="Phượng hoàng", ["Dough"]="Bột",
    ["Stock"]="Đang bán", ["In Stock"]="Còn hàng", ["Out of Stock"]="Hết hàng",
    ["Search menu"]="Tìm trong menu", ["No results"]="Không có kết quả",
    ["Select All"]="Chọn tất cả", ["Clear Selection"]="Bỏ chọn", ["Reset"]="Đặt lại",
    ["None"]="Không có", ["Default"]="Mặc định", ["Apply"]="Áp dụng", ["Ready"]="Sẵn sàng"
}
for k,v in pairs(tenzLabels) do dict[k]=v end
-- Some builds shorten the subtitle string before displaying it.
local clipped={
    ["Flies to every fruit that spawns and picks it"]="Bay đến nhặt từng trái mới xuất hiện",
    ["Rolls the Blox Fruit Gacha whenever the"]="Quay Gacha mỗi khi",
    ["Buys picked fruits from the Advanced Fruit"]="Mua trái đã chọn ở đại lý cao cấp",
    ["Eats the priciest picked fruit you own when"]="Ăn trái đắt nhất đã chọn khi"
}
for k,v in pairs(clipped) do
    dict[k.."..."]=v.."..."
    dict[k.."…"]=v.."…"
end
-- SylPhin Hub captions. Keep the same lookups for labels that are shared with earlier menus.
local ajjansLabels={
    ["Lock"]="Khóa", ["Unlock"]="Mở khóa", ["Locked"]="Đã khóa", ["Unlocked"]="Đã mở khóa",
    ["Main"]="Chính", ["Automation"]="Tự động", ["Events"]="Sự kiện",
    ["Combat"]="Chiến đấu", ["Teleport"]="Dịch chuyển", ["Shop"]="Cửa hàng",
    ["Auto Farm"]="Tự động cày", ["Auto Farm Off"]="Tự cày · Tắt", ["Auto Farm On"]="Tự cày · Bật",
    ["Pick a farm below"]="Chọn mục cày bên dưới",
    ["Fights from above the mob"]="Đánh quái từ trên cao",
    ["Fights from below the mob"]="Đánh quái từ bên dưới",
    ["Fights behind the mob"]="Đánh từ sau lưng quái",
    ["Fights in front of the mob"]="Đánh trực diện",
    ["Level"]="Cấp", ["Kills"]="Đã hạ", ["Kill"]="Hạ", ["EXP"]="KN",
    ["No quest"]="Chưa nhận nhiệm vụ", ["This session"]="phiên này",
    ["Select Weapon"]="Chọn vũ khí", ["Best Stats"]="Chỉ số cao nhất",
    ["Sword"]="Kiếm", ["Gun"]="Súng", ["Blox Fruit"]="Trái ác quỷ",
    ["Quest Priority"]="Ưu tiên nhiệm vụ", ["Farm Priority"]="Ưu tiên cày",
    ["Farm Order"]="Thứ tự cày", ["Priority Order"]="Thứ tự ưu tiên",
    ["Nearest Mobs"]="Quái gần nhất", ["Chests"]="Rương", ["Berries"]="Quả mọng",
    ["Reset Order"]="Đặt lại thứ tự", ["Move Up"]="Đưa lên", ["Move Down"]="Đưa xuống",
    ["The highest farm that is on and has something to do runs. Level always has something to do, so farms under it wait."]=
        "Trong các mục đã bật và có việc, mục trên cùng chạy trước. Cày cấp luôn có việc nên các mục bên dưới phải chờ.",
    ["The highest farm that is on and has something to do runs."]=
        "Trong các mục đã bật và có việc, mục trên cùng chạy trước.",
    ["Level always has something to do, so farms under it wait."]=
        "Cày cấp luôn có việc nên các mục bên dưới phải chờ.",
    ["Current Quest"]="Nhiệm vụ hiện tại", ["Active Quest"]="Nhiệm vụ đang làm",
    ["Farm Mode"]="Chế độ cày", ["Farm Position"]="Vị trí cày", ["Farm Distance"]="Khoảng cách cày",
    ["Above"]="Phía trên", ["Below"]="Phía dưới", ["Behind"]="Phía sau", ["In Front"]="Phía trước",
    ["Auto Quest"]="Tự nhận nhiệm vụ", ["Auto Farm Nearest Mobs"]="Tự đánh quái gần nhất",
    ["Bring Mob"]="Gom quái", ["Auto Haki"]="Tự bật Haki", ["Fighting Styles"]="Võ thuật",
    ["Swords"]="Kiếm", ["Guns"]="Súng", ["Islands"]="Đảo", ["Weapons"]="Vũ khí",
    ["Trading"]="Giao dịch", ["Search settings..."]="Tìm cài đặt...", ["Search anything..."]="Tìm kiếm...",
    ["Loading"]="Đang tải", ["Waiting"]="Đang chờ", ["Running"]="Đang chạy", ["Stopped"]="Đã dừng"
}
for k,v in pairs(ajjansLabels) do dict[k]=v end
local weapons={Sword="KIẾM",Melee="CẬN CHIẾN",Gun="SÚNG",["Blox Fruit"]="TRÁI ÁC QUỶ",
    Fruit="TRÁI ÁC QUỶ",["Best Stats"]="CHỈ SỐ CAO NHẤT"}
for _,sep in ipairs({" · "," • "," | "," - "}) do
    dict["No quest"..sep:sub(1,-2)]="Chưa nhận nhiệm vụ"..sep:sub(1,-2)
    dict["Pick a farm below"..sep:sub(1,-2)]="CHỌN MỤC CÀY"..sep:sub(1,-2)
    for weapon,vi in pairs(weapons) do
        dict["Pick a farm below"..sep..weapon]="CHỌN MỤC CÀY"..sep..vi
    end
end
-- Shared legacy captions.
local legacy={
 ["Farming Other"]="Cày cuốc khác", ["Chrismas Event"]="Sự kiện Giáng sinh",
 ["Christmas Event"]="Sự kiện Giáng sinh", ["Auto Christmas"]="Tự động Giáng sinh",
 ["Christmas"]="Giáng sinh", ["Tree Elf"]="Yêu tinh cây", ["No data"]="Chưa có dữ liệu",
 ["Auto Break Gifts & Kill Christmas Mobs"]="Phá quà và diệt quái",
 ["Auto Deliver Gifts via Chimney"]="Giao quà qua ống khói",
 ["Auto Summon & Kill Krampus"]="Triệu hồi và diệt Krampus",
 ["Hop"]="Đổi máy chủ", ["Fruit and Raid, Dungeon"]="Trái, đột kích và hầm ngục",
 ["Fruit & Raid, Dungeon"]="Trái, đột kích và hầm ngục",
 ["Upgrade Race"]="Nâng cấp tộc", ["Get and Upgrade Items"]="Lấy và nâng cấp đồ",
 ["Get & Upgrade Items"]="Lấy và nâng cấp đồ", ["ESP"]="ESP", ["PVP"]="PVP",
 ["Search section or Function"]="Tìm mục hoặc chức năng",
 ["Search section or Functions"]="Tìm mục hoặc chức năng",
 ["Search section or Func"]="Tìm chức năng", ["Search section or Func..."]="Tìm chức năng...",
 ["Auto Hop"]="Tự đổi máy chủ", ["Server List"]="Danh sách máy chủ",
 ["Gifts"]="Quà", ["Chimney"]="Ống khói", ["Time Left"]="Thời gian còn lại"
}
for k,v in pairs(legacy) do
    dict[k]=v
    if k:find("&",1,true) then dict[(k:gsub("&","&amp;"))]=v end
end
local captions={
 ["Hop Boss SylPhin"]="Đổi máy chủ tìm boss",["Status"]="Trạng thái",
 ["Discord, server, shop stock, player"]="Discord, máy chủ, cửa hàng, người chơi",
 ["Secret Quests"]="Nhiệm vụ ẩn",["Sea 1 island secrets & live event tracker"]="Bí mật đảo Biển 1 và theo dõi sự kiện",
 ["Story, NPC and repeatable quests"]="Cốt truyện, NPC và nhiệm vụ lặp lại",
 ["Events and Candy Shop"]="Sự kiện và cửa hàng kẹo",["Boat, sea beasts and ships"]="Thuyền, quái biển và tàu",
 ["Open"]="Mở",["Open →"]="Mở →",["Open ➜"]="Mở ➜",["Blade Art"]="Kiếm thuật",
 ["Kinetic Edition"]="Phiên bản Kinetic",["Blox Fruits · Ready"]="Blox Fruits · Sẵn sàng",

 ["Control center"]="Trung tâm điều khiển",["Search..."]="Tìm kiếm...",["About"]="Giới thiệu",
 ["Hold and Select Skill"]="Giữ và chọn kỹ năng",["Chrismas Event"]="Sự kiện Giáng sinh",
 ["Fruit Chrismas Event"]="Sự kiện quà trái",["Fruit Christmas Event"]="Sự kiện quà trái",
 ["Auto Break Gifts & Kill Christmas..."]="Tự đập quà và diệt quái Noel",
 ["Auto Present Event"]="Tự nhặt quà",["Auto Open Box"]="Tự mở hộp",["Auto Store Box"]="Tự cất hộp",
 ["Auto Festive Gacha"]="Tự quay thưởng lễ hội",["Festive Gacha"]="Quay thưởng lễ hội",
 ["Present Countdown"]="Đếm ngược nhận quà",["Present Event"]="Sự kiện quà",["No data"]="Chưa có dữ liệu",
 ["Select Zone"]="Chọn khu vực",["Zone Infinite"]="Vùng vô hạn",["Select Sea Events"]="Chọn sự kiện biển",
 ["Select Boat"]="Chọn thuyền",["Select Weapons"]="Chọn vũ khí",["Select Friend"]="Chọn bạn",
 ["Auto Sea Event With Friend"]="Tự làm sự kiện biển cùng bạn",["Auto Repair Ur Ship"]="Tự sửa thuyền",
 ["Auto Sea Event"]="Tự làm sự kiện biển",["Auto Find Mirage"]="Tự tìm đảo ảo",
 ["Use Dragonstorm For Sea Event"]="Dùng Dragonstorm cho sự kiện biển",
 ["Use Click M1 Skull Guitar For Sea Event"]="Dùng M1 Skull Guitar trên biển",
 ["Only Farm Boat and Fish and TerrorShark"]="Chỉ đánh thuyền, cá và TerrorShark",
 ["Only Farm Boat and Seabeast"]="Chỉ đánh thuyền và quái biển",
 ["Kitsune Event"]="Sự kiện Kitsune",["Dungeon Lair"]="Hầm ngục Lair",
 ["Select Account"]="Chọn tài khoản",["Account Buy Boat"]="Tài khoản mua thuyền",
 ["Account Helper Sea Dungeon (Multi)"]="Tài khoản hỗ trợ hầm ngục biển",
 ["Auto Dodge Skill Boss"]="Tự né chiêu boss",

 ["Search all..."]="Tìm tất cả...",["🔍 Search all..."]="🔍 Tìm tất cả...",["Search Islands..."]="Tìm đảo...",
 ["Relics"]="Cổ vật",["Crafts"]="Chế tạo",["Upgrade"]="Nâng cấp",["Sea Events"]="Sự kiện biển",
 ["Islands"]="Đảo",["Fish"]="Câu cá",["Lair"]="Hang ổ",["Frozen Dimension"]="Không gian băng",
 ["Leviathan Crew"]="Đội săn Leviathan",["Auto Lair"]="Tự đi hang",["Lair Settings"]="Cài đặt hang",
 ["Finding the keys"]="Đang tìm chìa",["Keys"]="Chìa",["Lives"]="Mạng",["Rooms"]="Phòng",["Rank"]="Hạng",
 ["Lairs to Enter"]="Chọn hang để vào",["Deselect all"]="Bỏ chọn hết",["Select all"]="Chọn hết",
 ["What to Do in the Lair"]="Hoạt động trong hang",["Burning"]="Lửa",["Crystal"]="Pha lê",
 ["Demonic"]="Ác quỷ",["Heart"]="Trái tim",["North Dragon"]="Bắc Long",["Skyward"]="Thiên không",
 ["Venom"]="Độc",["Online"]="Trực tuyến",["Active"]="Đang bật",

 ["Fruit and Raid, Dungeon"]="Trái, đột kích & hầm ngục",
 ["Fruit and Raid and Dungeon Tab"]="Trái, đột kích & hầm ngục",
 ["Fruit and Raid,..."]="Trái & đột kích",["Fruit and Raid,…"]="Trái & đột kích",
 ["Farming Other"]="Cày khác",["Chrismas Event"]="Giáng sinh",["Sea Event"]="Sự kiện biển",
 ["Devil Fruit"]="Trái ác quỷ",["Random Devil Fruit"]="Quay trái ngẫu nhiên",
 ["Auto Store Fruit"]="Tự cất trái",["Blox Fruit Sniper Shop"]="Săn trái trong cửa hàng",
 ["Buy Blox Fruit Sniper Shop"]="Mua trái đã chọn",["Multi Raid"]="Đột kích nhóm",
 ["Select Player Multi Raid"]="Chọn người cùng đột kích",["Refresh Player"]="Làm mới danh sách",
 ["Account Buy Chip"]="Tài khoản mua chip",["Raids"]="Đột kích",["Select Raid"]="Chọn đột kích",
 ["Get Fruit In Inventory Low Beli"]="Lấy trái trong kho khi ít Beli",
 ["Auto Raid"]="Tự đột kích",["Hop Sever Raid"]="Đổi máy chủ đột kích",
 ["Hop Server Raid"]="Đổi máy chủ đột kích",["Auto Awake Fruit"]="Tự thức tỉnh trái",
 ["Join Dungeon"]="Vào hầm ngục",["Select Account Join"]="Chọn tài khoản tham gia",

 ["SylPhin Hub"]="SylPhin Hub",["Farming"]="Cày cấp",["Setting Farm"]="Cài đặt cày cấp",
 ["Select Method Farm"]="Chọn cách cày",["Farm Tyrant of the Skies"]="Đánh Tyrant of the Skies",
 ["Distance Farm Aura"]="Phạm vi Farm Aura",["Ignore Attack Katakuri"]="Bỏ qua Katakuri",
 ["Hop Find Katakuri"]="Đổi máy chủ tìm Katakuri",["Start Farm"]="Bắt đầu cày",
 ["Auto Quest [Katakuri/Bone/Tyrant]"]="Tự nhận NV [Katakuri/Xương/Tyrant]",
 ["Farming Material"]="Cày nguyên liệu",["Select Material"]="Chọn nguyên liệu",
 ["Mastery Farm"]="Cày thông thạo",["Select Method Farm Mastery"]="Chọn cách cày thông thạo",
 ["Farm Mastery"]="Cày thông thạo",["Health %"]="Máu %",["None"]="Không",
 ["Hold and Select..."]="Giữ và chọn...",["Stack Farming"]="Gom quái",

 ["Home"]="Trang chủ",["Farm"]="Cày cấp",["Quests"]="Nhiệm vụ",["Events"]="Sự kiện",
 ["Sea, Kitsune, volcano, race and raids"]="Biển, Kitsune, núi lửa, tộc và đột kích",
 ["Search controls"]="Tìm chức năng",["Sea"]="Biển",["Christmas"]="Giáng sinh",
 ["Sea Lairs"]="Hang biển",["Volcano"]="Núi lửa",["Mirage & Race"]="Đảo ảo & Tộc",
 ["Candy Farm"]="Thu thập kẹo",["Candy Farm (chimneys + gift boxes)"]="Nhặt kẹo (ống khói + hộp quà)",
 ["Status: Off"]="Trạng thái: Tắt",["Status: On"]="Trạng thái: Bật",["Your Loot"]="Vật phẩm nhận được",
 ["Step By Step"]="Từng bước",["Chimney Deliveries"]="Giao quà qua ống khói",
 ["Krampus & Presents"]="Krampus & Quà",["Auto Krampus"]="Tự đánh Krampus",
 ["Claim Free Presents"]="Nhận quà miễn phí",["Present"]="Quà",
 ["Open It And Store The Fruit"]="Mở và cất trái",["Reset If Fruit Storage Is Full"]="Đặt lại khi kho trái đầy",
 ["Pick Up Candy Spills"]="Nhặt kẹo rơi",["Candy Shop"]="Cửa hàng kẹo",["Item"]="Vật phẩm",
 ["2x EXP (15 mins.)"]="x2 KN (15 phút)",["Candy"]="Kẹo",["Stockings"]="Tất",["Ornaments"]="Đồ trang trí",
 ["Deliveries"]="Lượt giao",["Free Fruit Drop"]="Trái miễn phí"
}
for k,v in pairs(captions) do
    dict[k]=v
    dict[(k:gsub("&","&amp;"))]=v
end
-- Match longer phrases first.
table.sort(phrases,function(a,b) return #a[1]>#b[1] end)
-- Reuse Lua patterns for changing counters and status strings.
for _,pair in ipairs(phrases) do
    local pat=pair[1]:gsub("([^%w])","%%%1")
    pair[3]="%f[%w]"..pat.."%f[%W]"
end
local lowerDict={}
for k,v in pairs(dict) do lowerDict[string.lower(k)]=v end
local cache,cacheCount={},0
local function translatePlain(s)
    if s=="" then return s end
    if cache[s] then return cache[s] end
    local out=dict[s] or lowerDict[string.lower(s)]
    if not out then
        local prefix,counter=s:match("^([^:]+)(:%s*%d.*)$")
        local translated=prefix and lowerDict[prefix:lower()]
        if translated then out=translated..counter end
    end
    if not out and (s:sub(-1)=="." or s:sub(-3)=="…") then
        local stem,suffix=s:match("^(.-)%s*(%.+)$")
        if not stem then stem,suffix=s:match("^(.-)%s*(…)$") end
        local match=stem and lowerDict[stem:lower()]
        if match then out=match..suffix end
    end
    if not out then
        out=s:match("^Full Moon in (.+) · read%-only world status$")
        if out then out="Trăng tròn sau "..out.." · trạng thái thế giới" end
    end
    if not out then
        out=s
        for _,p in ipairs(phrases) do
            if out:find(p[1],1,true) then out=out:gsub(p[3],p[2]) end
        end
    end
    if cacheCount>=1200 then table.clear(cache); cacheCount=0 end
    cache[s]=out; cacheCount=cacheCount+1
    return out
end
-- Frequently updated SylPhin Hub counters bypass the phrase loop and the string cache.
local fields={level="Cấp",kills="Đã hạ",exp="KN",beli="Beli"}
local function liveCaption(s,lower)
    local n=lower:match("^(%d+) active$")
    if n then return n.." đang bật" end
    local idx=lower:match("^farm%s*·%s*(#%d+)$")
    if idx then return "Cày cấp · "..idx end
    local crew=lower:match("^owner%s*|%s*waiting crew%s*(%(%d+/%d+%))$")
    if crew then return "Chủ thuyền | Chờ đội "..crew end
    if lower:match("^sails until an island with a lair appears, beats your clone at the dark mirror") then
        return (s:gsub("^[^,]+,[^,]+","Đi thuyền tìm đảo có hang, hạ bản sao tại Gương Tối",1))
    end
    if lower:match("^%d+m %d+s$") or lower:match("^%d+s$") then return s end
    local n,time=lower:match("^deliveries:%s*(%d+) left, new ones in (.+)$")
    if n then return "Còn "..n.." lượt giao, thêm sau "..time end
    local delay=lower:match("^free fruit drop:%s*in (.+)$")
    if delay then return "Trái miễn phí sau "..delay end
    if lower:match("^krampus: stockings") then
        return (lower:gsub("krampus","Krampus"):gsub("stockings","Tất"):gsub("ornaments","Đồ trang trí"))
    end
    if lower:match("^this session:") then
        return (lower:gsub("this session","Phiên này"):gsub("boxes","hộp"):gsub("box","hộp"):gsub("deliveries","lượt giao"):gsub("delivery","lượt giao"):gsub("krampus wins?","lần hạ Krampus"):gsub("rolls?","lượt quay"))
    end
    local name,total=lower:match("^(%a+):%s*(%d.*)$")
    if name=="candy" or name=="stockings" or name=="ornaments" then
        return lowerDict[name]..": "..total:gsub("this session","phiên này")
    end
    if lower:find("|",1,true) then
        local key,sep,status=s:match("^([^|]-)(%s*|%s*)(.*)$")
        if key then
            local name=key:lower()
            if name=="present countdown" or name=="present event" or name=="festive gacha" or name=="christmas" or name=="tree elf" or name=="krampus" then
                return (lowerDict[name] or key)..sep..(lowerDict[status:lower()] or status)
            end
        end
    end
    local field=lower:match("^(%a+)[%s:]")
    if field=="fps" or field=="ping" or field=="ver" then return s end
    if fields[field] then
        local value=s:sub(#field+1)
        if value:find("^[:%s]+[$%d]") then return fields[field]..value end
    end
    local money=lower:match("^no quest[%s·•|:]+[+%-]?%$")~=nil
    local session=lower:sub(-13)==" this session"
    if money or session then
        if money then s=s:gsub("^%S+%s+%a+","Chưa nhận nhiệm vụ",1) end
        if session then s=s:gsub("%a+%s+%a+$","phiên này",1) end
        return s
    end
end
-- Preserve whitespace and markup. Never translate user-entered text.
local function translate(s,rich)
    if not s:find("%a") or s:match("^%d+%.?%d*%%?$") then return s end
    local function span(value)
        local trimmed=value:match("^%s*(.-)%s*$")
        if trimmed=="" then return value end
        local normal=trimmed:gsub("%s+"," ")
        local lower=normal:lower()
        local out=lowerDict[lower] or liveCaption(trimmed,lower) or translatePlain(trimmed)
        return value:match("^%s*")..out..value:match("%s*$")
    end
    if not rich or not s:find("<",1,true) then return span(s) end
    local chunks,pos={},1
    for left,tag,right in s:gmatch("()(<[^>]+>)()") do
        chunks[#chunks+1]=span(s:sub(pos,left-1))
        chunks[#chunks+1]=tag
        pos=right
    end
    chunks[#chunks+1]=span(s:sub(pos))
    return table.concat(chunks)
end
local active,vietnamese=true,true
local tracked,targets,connections,pending={},{},{},{}
local function connect(signal,fn)
    local c=signal:Connect(fn); table.insert(connections,c); return c
end
local function isText(o) return o:IsA("TextLabel") or o:IsA("TextButton") end
local function textProperty(o)
    if isText(o) then return "Text" end
    if o:IsA("TextBox") then return "PlaceholderText" end
end
-- Coalesce updates and use a limited amount of each frame.
local queue,head,tail,busy={},1,0,false
local function apply(o,r)
    if not active or tracked[o]~=r or not o.Parent then return end
    local current=o[r.key]
    if current~=r.shown then r.original=current end
    local v=r.original
    if vietnamese then
        if r.last~=v then
            r.last=v
            r.vi=dict[v] or translate(v,r.key=="Text" and o.RichText)
        end
        v=r.vi
    end
    r.shown=v
    if current~=v then o[r.key]=v end
end
local function drain()
    while active and head<=tail do
        local untilTime=os.clock()+.001
        local stop=math.min(head+39,tail)
        repeat
            local r=queue[head]
            queue[head]=nil
            head=head+1
            r.queued=false
            apply(r.obj,r)
        until head>stop or os.clock()>=untilTime
        if head<=tail then task.wait() end
    end
    head,tail,busy=1,0,false
end
local function enqueue(r)
    if r.queued then return end
    r.queued=true
    tail=tail+1
    queue[tail]=r
    if not busy then busy=true; task.defer(drain) end
end
local function untrack(o)
    local r=tracked[o]; if not r then return end
    if r.connection then r.connection:Disconnect() end
    tracked[o]=nil
    if o.Parent and o[r.key]~=r.original then o[r.key]=r.original end
end
local function track(o)
    local key=textProperty(o)
    if not active or not key or tracked[o] then return end
    local r={key=key,obj=o,original=o[key],shown=o[key]}
    tracked[o]=r
    r.connection=o:GetPropertyChangedSignal(key):Connect(function()
        if not active or tracked[o]~=r then return end
        local value=o[key]
        if value==r.shown then return end
        r.original=value
        r.shown=value
        if vietnamese and value~="" and value:find("%a") then enqueue(r) end
    end)
    if vietnamese and r.original~="" then enqueue(r) end
end
local gui=Instance.new("ScreenGui")
gui.Name="SylPhinPulseLanguage"
gui.ResetOnSpawn=false
gui.IgnoreGuiInset=true
gui.DisplayOrder=1000000
gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
gui.Parent=playerGui

-- Restrict translation to SylPhin Hub. Common tab names alone never identify a screen.
local anchors={["hop boss sylphin"]=true,["sea 1 island secrets & live event tracker"]=true,
 ["discord, server, shop stock, player"]=true,["story, npc and repeatable quests"]=true,
 ["events and candy shop"]=true,["boat, sea beasts and ships"]=true}
local navigation={["blade art"]=true,["kinetic edition"]=true,["secret quests"]=true,
 ["sea event"]=true,["status"]=true,["quests"]=true,["farm"]=true}
local function plain(s)
    return (s:gsub("<[^>]+>",""):gsub("%s+"," "):match("^%s*(.-)%s*$")):lower()
end
local function brand(s)
    local clean=s:gsub("[^%w]","")
    return clean:match("^sylphinhub")~=nil
end
local function attach(root,items)
    if not active or root==gui or targets[root] then return end
    targets[root]=true
    pcall(function()
        if root.Parent~=playerGui and root.Parent~=gui.Parent then gui.Parent=root.Parent end
        gui.DisplayOrder=math.max(gui.DisplayOrder,math.min(2147483647,root.DisplayOrder+1))
    end)
    connect(root.DescendantAdded,function(o)
        track(o)
    end)
    connect(root.DescendantRemoving,untrack)
    connect(root.Destroying,function() targets[root]=nil end)
    for _,o in ipairs(items or root:GetDescendants()) do track(o) end
end
local function inspect(root)
    if not active or not root.Parent or root==gui or targets[root] then return end
    if TARGET_GUI_NAME~="" then
        if root.Name==TARGET_GUI_NAME then attach(root) end
        return
    end
    if brand(plain(root.Name)) then attach(root); return end
    if root.Name=="RobloxGui" then return end
    local seen,count={},0
    local title,nav=false,false
    local items=root:GetDescendants()
    for _,o in ipairs(items) do
        if textProperty(o) then
            local s=plain(o[textProperty(o)])
            if brand(s) then title=true end
            if navigation[s] then nav=true end
            s=s:gsub("&amp;","&")
            if anchors[s] and not seen[s] then
                seen[s]=true
                count=count+1
            end
            if count>=2 or (title and (nav or count>0)) then attach(root,items); return end
        end
    end
end
local retried=setmetatable({},{__mode="k"})
local function schedule(root)
    if not active or not root or root==gui or targets[root] or pending[root] then return end
    pending[root]=true
    task.delay(.16,function()
        pending[root]=nil
        if active and root.Parent then
            pcall(inspect,root)
            if not targets[root] and not retried[root] and root.Name~="RobloxGui" then
                retried[root]=true
                for _,delay in ipairs({1,4,12}) do
                    task.delay(delay,function()
                        if active and root.Parent and not targets[root] then pcall(inspect,root) end
                    end)
                end
            end
        end
    end)
end
local function observe(o)
    if o:IsA("ScreenGui") then schedule(o)
    elseif textProperty(o) then schedule(o:FindFirstAncestorWhichIsA("ScreenGui")) end
end

local rgb=Color3.fromRGB
local dark,white,ink=rgb(41,9,13),rgb(255,255,255),rgb(19,5,8)
local silver,muted=rgb(210,212,220),rgb(224,183,184)
local function round(o,n) local c=Instance.new("UICorner",o); c.CornerRadius=UDim.new(0,n) end
local function frame(parent,x,y,w,h,color,r)
    local f=Instance.new("Frame",parent); f.Position=UDim2.fromOffset(x,y); f.Size=UDim2.fromOffset(w,h); f.BackgroundColor3=color; f.BorderSizePixel=0; round(f,r); return f
end
local running={}
local function animate(o,d,props,style,direction)
    if running[o] then running[o]:Cancel() end
    local t=TweenService:Create(o,TweenInfo.new(d,style or Enum.EasingStyle.Quart,direction or Enum.EasingDirection.Out),props)
    running[o]=t; t:Play()
end
local function cancelAnimations() for _,t in pairs(running) do t:Cancel() end; table.clear(running) end
-- Circular language control.
local function edge(obj,color,alpha)
    local line=Instance.new("UIStroke",obj)
    line.Color=color
    line.Thickness=1
    line.Transparency=alpha
    return line
end
local function gradient(obj,top,bottom)
    local g=Instance.new("UIGradient",obj)
    g.Color=ColorSequence.new(top,bottom)
    g.Rotation=90
    return g
end
local pink=rgb(255,117,183)
local night=rgb(23,16,31)
local shell=frame(gui,0,0,128,44,white,22)
shell.Name="SylPhinPulse"
gradient(shell,rgb(39,31,48),rgb(12,11,20))
local rim=edge(shell,white,.08)
local light=gradient(rim,pink,rgb(106,66,102))
local tile=frame(shell,4,4,42,36,white,18)
gradient(tile,rgb(255,175,211),rgb(242,90,160))
local bars={}
local heights={5,12,19,9,16,11,5}
for i,h in ipairs(heights) do
    local bar=frame(shell,49+i*4,22,2,h,pink,1)
    bar.AnchorPoint=Vector2.new(.5,.5)
    bars[i]=bar
end
local function tab(text,x)
    local b=Instance.new("TextButton",shell)
    b.Name=text
    b.Text=text
    b.Position=UDim2.fromOffset(x,0)
    b.Size=UDim2.fromOffset(64,44)
    b.BackgroundTransparency=1
    b.AutoButtonColor=false
    b.Font=Enum.Font.GothamBold
    b.TextSize=14
    b.TextColor3=text=="VI" and night or silver
    b.TextXAlignment=text=="VI" and Enum.TextXAlignment.Left or Enum.TextXAlignment.Right
    local pad=Instance.new("UIPadding",b)
    pad.PaddingLeft=UDim.new(0,18)
    pad.PaddingRight=UDim.new(0,15)
    b.ZIndex=4
    return b
end
local vi,en=tab("VI",0),tab("EN",64)
local motion=0
local input=game:GetService("UserInputService")
local anchor=Vector2.new(1,.44)
local function fitSwitch()
    local size=gui.AbsoluteSize
    shell.Position=UDim2.fromOffset(8+math.max(0,size.X-144)*anchor.X,8+math.max(0,size.Y-60)*anchor.Y)
end
fitSwitch()
connect(gui:GetPropertyChangedSignal("AbsoluteSize"),fitSwitch)
local pointer,origin,start,dragged
for _,b in ipairs({vi,en}) do
    connect(b.InputBegan,function(i)
        if pointer or (i.UserInputType~=Enum.UserInputType.Touch and i.UserInputType~=Enum.UserInputType.MouseButton1) then return end
        pointer,origin,start,dragged=i,i.Position,anchor,false
    end)
end
connect(input.InputChanged,function(i)
    if not pointer then return end
    if i~=pointer and not (pointer.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseMovement) then return end
    local d=i.Position-origin
    if not dragged and d.Magnitude<7 then return end
    dragged=true
    local size=gui.AbsoluteSize
    anchor=Vector2.new(math.clamp(start.X+d.X/math.max(1,size.X-144),0,1),math.clamp(start.Y+d.Y/math.max(1,size.Y-60),0,1))
    fitSwitch()
end)
connect(input.InputEnded,function(i) if i==pointer then pointer=nil end end)
local function selectLanguage(value)
    if not active or dragged or value==vietnamese then return end
    vietnamese=value
    motion=motion+1
    local ticket=motion
    animate(tile,.28,{Position=UDim2.fromOffset(value and 4 or 82,4)},Enum.EasingStyle.Quint)
    animate(light,.38,{Rotation=value and 90 or 270},Enum.EasingStyle.Sine)
    animate(vi,.14,{TextColor3=value and night or silver})
    animate(en,.14,{TextColor3=value and silver or night})
    for i,bar in ipairs(bars) do
        task.delay((value and 7-i or i-1)*.019,function()
            if not active or motion~=ticket then return end
            animate(bar,.095,{Size=UDim2.fromOffset(2,26-heights[i]/2),BackgroundColor3=white})
            task.delay(.1,function()
                if active and motion==ticket then
                    animate(bar,.22,{Size=UDim2.fromOffset(2,heights[i]),BackgroundColor3=pink})
                end
            end)
        end)
    end
    for _,r in pairs(tracked) do
        if vietnamese or r.shown~=r.original then enqueue(r) end
    end
end
connect(vi.Activated,function() selectLanguage(true) end)
connect(en.Activated,function() selectLanguage(false) end)

for _,root in ipairs(roots) do
    pcall(function()
        connect(root.DescendantAdded,observe)
        if root:IsA("ScreenGui") then schedule(root) end
        task.defer(function()
            if not active then return end
            for _,o in ipairs(root:GetDescendants()) do if o:IsA("ScreenGui") then schedule(o) end end
        end)
    end)
end
env[CLEANUP]=function()
    if not active then return end
    active=false; cancelAnimations()
    table.clear(queue)
    for _,c in ipairs(connections) do c:Disconnect() end
    for o,r in pairs(tracked) do
        if r.connection then r.connection:Disconnect() end
        pcall(function() if o.Parent and o[r.key]~=r.original then o[r.key]=r.original end end)
    end
    table.clear(tracked); gui:Destroy(); env[CLEANUP]=nil
end

-- Remote code is controlled by its provider.
local success,err=pcall(function()
    while active and fetched==nil do task.wait() end
    if not active then return end
    if not fetched then error(source) end

    local launch,reason=loadstring(source)
    source=nil
    if not launch then error(reason) end
    launch()
end)
if not success and active then
    warn("SylPhin Hub: "..tostring(err))
end
