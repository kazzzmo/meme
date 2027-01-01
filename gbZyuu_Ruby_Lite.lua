-- gbZyuu hub | Blox Fruits | VI / EN · Ruby
-- UI translation layer. The external loader runs separately and can change.
-- Use TARGET_GUI_NAME only if you know the exact name of the hub's ScreenGui.
-- Start network I/O while the local interface is being built.
local session=getgenv and getgenv() or _G
local marker="GbZyuuRubyLiteActive"
if session[marker] then return end
session[marker]=true
local fetched,source
task.spawn(function()
    fetched,source=pcall(function() return game:HttpGet("https://gbzyuu.pages.dev/loader") end)
end)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
local env = getgenv and getgenv() or _G
-- Release a previous UI from this translation series when switching in the same session.
local previous={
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
local CLEANUP = "GbZyuuRubyLanguageCleanup"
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
-- gbZyuu hub captions. Keep the same lookups for labels that are shared with earlier menus.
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
 ["gbZyuu hub"]="gbZyuu hub",["Farming"]="Cày cấp",["Setting Farm"]="Cài đặt cày cấp",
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
-- Frequently updated gbZyuu hub counters bypass the phrase loop and the string cache.
local fields={level="Cấp",kills="Đã hạ",exp="KN",beli="Beli"}
local function liveCaption(s,lower)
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
            if name=="christmas" or name=="tree elf" or name=="krampus" then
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
local tracked,targets,connections={},{},{}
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
    if #v>512 then return end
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
        local untilTime=os.clock()+.00055
        local stop=math.min(head+13,tail)
        repeat
            local r=queue[head]
            queue[head]=nil
            head=head+1
            r.queued=false
            apply(r.obj,r)
        until head>stop or os.clock()>=untilTime
        task.wait()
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
local navigation={quests=true,relics=true,crafts=true,upgrade=true,["sea events"]=true,
 islands=true,dojo=true,fish=true,["prehistoric island"]=true,lair=true,["frozen dimension"]=true,
 ["leviathan crew"]=true,["mirage island"]=true,["auto lair"]=true,["lair settings"]=true,
 ["search all..."]=true,["search islands..."]=true}
local function plain(s)
    return (s:gsub("<[^>]+>",""):gsub("%s+"," "):match("^%s*(.-)%s*$")):lower()
end
local function brand(s)
    local clean=s:gsub("[^%w]","")
    return clean=="gbzyuu" or clean:match("^gbzyuuhub")~=nil or clean=="gbzyuugui"
end
local checked=setmetatable({},{__mode="k"})
local function checkNotice(label)
    if checked[label] or not isText(label) or #label.Text>160 or not label.Text:find("[Gg][Bb][Zz]") then return end
    local function matches()
        return plain(label.Text):gsub("[^%w]","")=="gbzyuuisfreeithasnokey"
    end
    if not matches() then return end
    checked[label]=true
    local done=false
    local function hide()
        if done or not active or not label.Parent or not matches() then return end
        local panel=label.Parent
        for depth=1,4 do
            if not panel or not panel:IsA("GuiObject") then return end
            local copy,official=false,false
            local nodes=panel:GetDescendants()
            if #nodes>180 then return end
            for _,v in ipairs(nodes) do
                if isText(v) then
                    local s=plain(tracked[v] and tracked[v].original or v.Text)
                    if brand(s) or s=="dashboard" or s=="report bug" or navigation[s] then return end
                    if s=="copy official script" then copy=true end
                    if s=="copy discord link" or s=="the only official script:" then official=true end
                end
            end
            if copy and official then
                local overlay=panel.Parent
                -- Include the dimmer only if the dialog is its only content.
                if overlay and overlay:IsA("GuiObject") and not overlay:IsA("ScrollingFrame") then
                    local isolated=true
                    for _,child in ipairs(overlay:GetChildren()) do
                        if child~=panel and child:IsA("GuiObject") then isolated=false; break end
                    end
                    if isolated and (overlay.BackgroundTransparency<1 or overlay:IsA("GuiButton")) then
                        overlay.Visible=false
                    end
                end
                panel.Visible=false
                done=true
                return
            end
            panel=panel.Parent
        end
    end
    task.defer(hide)
    for _,delay in ipairs({.08,.3,1,3}) do task.delay(delay,hide) end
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
        if #value<160 and value:find("[Gg][Bb][Zz]") then checkNotice(o) end
        if not vietnamese or #value>512 or not value:find("%a") or r.queued or r.waiting then return end
        local now=os.clock()
        if now<(r.nextUpdate or 0) then
            r.waiting=true
            task.delay(.35,function()
                r.waiting=false
                if active and vietnamese and tracked[o]==r then enqueue(r) end
            end)
        else
            r.nextUpdate=now+.35
            enqueue(r)
        end
    end)
    if vietnamese and r.original~="" then enqueue(r) end
end
local gui=Instance.new("ScreenGui")
gui.Name="GbZyuuRubyLanguage"
gui.ResetOnSpawn=false
gui.IgnoreGuiInset=true
gui.DisplayOrder=1000000
gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
gui.Parent=playerGui
-- One short discovery window, then watch only the selected hub.
local discovery={}
local searching=true
local function stopSearch()
    searching=false
    for _,c in ipairs(discovery) do c:Disconnect() end
    table.clear(discovery)
end
local function attach(root)
    if not active or not searching or not root.Parent or root==gui then return end
    stopSearch()
    targets[root]=true
    pcall(function()
        gui.Parent=root.Parent
        gui.DisplayOrder=math.max(gui.DisplayOrder,math.min(2147483647,root.DisplayOrder+1))
    end)
    local batch={}
    local running=false
    local function register(o)
        if not active or not textProperty(o) then return end
        checkNotice(o)
        batch[#batch+1]=o
        if running then return end
        running=true
        task.defer(function()
            local i=1
            while active and i<=#batch do
                local limit=math.min(i+19,#batch)
                while i<=limit do
                    local item=batch[i]
                    if item:IsDescendantOf(root) then track(item) end
                    i=i+1
                end
                if i<=#batch then task.wait() end
            end
            table.clear(batch)
            running=false
        end)
    end
    connect(root.DescendantAdded,register)
    connect(root.DescendantRemoving,untrack)
    connect(root.Destroying,function()
        targets[root]=nil
        if active and session[CLEANUP] then session[CLEANUP]() end
    end)
    local nodes=root:GetDescendants()
    for i,o in ipairs(nodes) do
        if not active then break end
        register(o)
        if i%120==0 then task.wait() end
    end
end
local function observe(o)
    if not active or not searching or o==gui then return end
    if o:IsA("ScreenGui") then
        if (TARGET_GUI_NAME~="" and o.Name==TARGET_GUI_NAME) or brand(plain(o.Name)) then attach(o) end
    elseif isText(o) then
        local t=o.Text
        if #t>160 or not t:find("[Gg][Bb][Zz]") then return end
        local name=plain(t)
        if brand(name) or name:find("gbzyuu is free",1,true) then
            local root=o:FindFirstAncestorWhichIsA("ScreenGui")
            if root and root.Name~="RobloxGui" then checkNotice(o);attach(root) end
        end
    end
end
local rgb=Color3.fromRGB
local dark,white,ink=rgb(41,9,13),rgb(255,255,255),rgb(19,5,8)
local silver,muted=rgb(255,213,208),rgb(224,183,184)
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
local shell=frame(gui,0,0,52,52,ink,26)
shell.Name="LanguageOrb"
local rim=edge(shell,white,.06)
rim.Thickness=2
local shine=gradient(rim,rgb(255,202,182),rgb(175,11,36))
shine.Rotation=35
local disc=frame(shell,4,4,44,44,white,22)
local face=gradient(disc,rgb(219,37,57),rgb(91,4,23))
local orb=Instance.new("TextButton",shell)
orb.Size=UDim2.fromScale(1,1)
orb.BackgroundTransparency=1
orb.Text="VI"
orb.TextColor3=white
orb.TextSize=16
orb.Font=Enum.Font.GothamBold
orb.AutoButtonColor=false
orb.ZIndex=3
round(orb,26)
local scale=Instance.new("UIScale",disc)
disc.AnchorPoint=Vector2.new(.5,.5)
disc.Position=UDim2.fromScale(.5,.5)
local input=game:GetService("UserInputService")
local anchor=Vector2.new(1,.32)
local function fitSwitch()
    local size=gui.AbsoluteSize
    shell.Position=UDim2.fromOffset(8+math.max(0,size.X-68)*anchor.X,8+math.max(0,size.Y-68)*anchor.Y)
end
fitSwitch()
connect(gui:GetPropertyChangedSignal("AbsoluteSize"),fitSwitch)
local pointer,origin,start,dragged
do local b=orb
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
    anchor=Vector2.new(math.clamp(start.X+d.X/math.max(1,size.X-68),0,1),math.clamp(start.Y+d.Y/math.max(1,size.Y-68),0,1))
    fitSwitch()
end)
connect(input.InputEnded,function(i) if i==pointer then pointer=nil end end)
local ticket=0
connect(orb.Activated,function()
    if dragged or not active then return end
    vietnamese=not vietnamese
    orb.Text=vietnamese and "VI" or "EN"
    ticket=ticket+1
    local id=ticket
    animate(shine,.32,{Rotation=vietnamese and 35 or 215},Enum.EasingStyle.Sine)
    animate(disc,.2,{BackgroundColor3=vietnamese and white or rgb(151,158,182)})
    animate(scale,.075,{Scale=.84})
    task.delay(.075,function()
        if active and ticket==id then animate(scale,.22,{Scale=1},Enum.EasingStyle.Back) end
    end)
    for _,r in pairs(tracked) do
        if vietnamese or r.shown~=r.original then enqueue(r) end
    end
end)
local function startSearch()
    -- Some UI builders set Text shortly after parenting the label.
    local late={}
    local function added(o)
        if not searching or not active then return end
        if isText(o) and (o.Text=="" or o.Text=="Label" or o.Text=="Button") then
            late[#late+1]=o
            if #late==1 then
                task.delay(.35,function()
                    local list=late
                    late={}
                    for _,item in ipairs(list) do
                        if not searching or not active then break end
                        if item.Parent then observe(item) end
                    end
                end)
            end
        else
            observe(o)
        end
    end
    for _,root in ipairs(roots) do
        pcall(function()
            discovery[#discovery+1]=connect(root.DescendantAdded,added)
        end)
    end
    task.delay(45,stopSearch)
end
env[CLEANUP]=function()
    if not active then return end
    active=false; stopSearch(); session[marker]=nil; cancelAnimations()
    table.clear(queue)
    for _,c in ipairs(connections) do c:Disconnect() end
    for o,r in pairs(tracked) do
        if r.connection then r.connection:Disconnect() end
        pcall(function() if o.Parent and o[r.key]~=r.original then o[r.key]=r.original end end)
    end
    table.clear(tracked); gui:Destroy(); env[CLEANUP]=nil
end
-- Only override queue functions in the loader and its nested chunks.
local function restrictQueue(launch)
    assert(type(setfenv)=="function" and type(getfenv)=="function","Missing setfenv/getfenv")
    local base=getfenv(launch)
    local function ignoreQueue() return nil end
    local blocked={queue_on_teleport=ignoreQueue,queueonteleport=ignoreQueue,
        queue_on_tp=ignoreQueue,queueontp=ignoreQueue}
    local function proxy(t)
        local view={}
        for k,v in pairs(blocked) do view[k]=v end
        return setmetatable(view,{__index=t,__newindex=t})
    end
    local scope,sharedView=proxy(base),proxy(env)
    local function compile(...)
        local fn,msg=loadstring(...)
        if fn then setfenv(fn,scope) end
        return fn,msg
    end
    local globalView=proxy(_G)
    for _,view in ipairs({scope,sharedView,globalView}) do
        rawset(view,"loadstring",compile)
        rawset(view,"_G",globalView)
        if getgenv then rawset(view,"getgenv",function() return sharedView end) end
        for _,name in ipairs({"syn","fluxus","krnl"}) do
            local api=base[name] or env[name]
            if type(api)=="table" then rawset(view,name,proxy(api)) end
        end
    end
    setfenv(launch,scope)
end
local success,err=pcall(function()
    while active and fetched==nil do task.wait() end
    if not active then return end
    if not fetched then error(source) end

    local launch,reason=loadstring(source)
    source=nil
    if not launch then error(reason) end
    restrictQueue(launch)
    startSearch()
    launch()
end)
if not success and active then
    env[CLEANUP]()
    warn("gbZyuu hub: "..tostring(err))
end
