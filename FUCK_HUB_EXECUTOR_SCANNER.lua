-- FUCK HUB | CLEAN MULTI-LANGUAGE EDITION
-- Place this LocalScript in StarterPlayer > StarterPlayerScripts.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Player = Players.LocalPlayer
local playerGui = Player:WaitForChild("PlayerGui")

local previous = playerGui:FindFirstChild("FUCK_HUB")
if previous then previous:Destroy() end

local Theme = Color3.fromRGB(170, 70, 255)
local Dark = Color3.fromRGB(15, 12, 22)
local Panel = Color3.fromRGB(25, 20, 35)
local Panel2 = Color3.fromRGB(35, 27, 49)
local White = Color3.fromRGB(245, 240, 255)
local Muted = Color3.fromRGB(175, 165, 190)
local function new(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props or {}) do obj[k] = v end
    obj.Parent = parent
    return obj
end
local function corner(parent, radius)
    new("UICorner", {CornerRadius = UDim.new(0, radius or 9)}, parent)
end
local function stroke(parent, color, thickness, transparency)
    return new("UIStroke", {
        Color = color or Theme, Thickness = thickness or 1.5,
        Transparency = transparency or 0
    }, parent)
end
local function tween(obj, time, props, style)
    local t = TweenService:Create(obj, TweenInfo.new(time, style or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), props)
    t:Play()
    return t
end

local Gui = new("ScreenGui", {
    Name = "FUCK_HUB", ResetOnSpawn = false, IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 50
}, playerGui)

local Main = new("Frame", {
    Name = "Main", AnchorPoint = Vector2.new(.5, .5),
    Position = UDim2.fromScale(.5, .5), Size = UDim2.fromOffset(560, 390),
    BackgroundColor3 = Dark, BorderSizePixel = 0, Active = true
}, Gui)
corner(Main, 14)
local MainStroke = stroke(Main, Theme, 2)
local Scale = new("UIScale", {}, Main)
local function resize()
    local cam = workspace.CurrentCamera
    if cam then Scale.Scale = math.min(1, cam.ViewportSize.X / 590, cam.ViewportSize.Y / 430) end
end
resize()
if workspace.CurrentCamera then workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(resize) end

local Header = new("Frame", {
    Name = "Header", Size = UDim2.new(1, 0, 0, 52),
    BackgroundColor3 = Panel2, BorderSizePixel = 0, Active = true, ZIndex = 2
}, Main)
corner(Header, 14)
new("Frame", {
    Position = UDim2.new(0, 0, 1, -14), Size = UDim2.new(1, 0, 0, 14),
    BackgroundColor3 = Panel2, BorderSizePixel = 0, ZIndex = 2
}, Header)
new("TextLabel", {
    BackgroundTransparency = 1, Position = UDim2.fromOffset(16, 0),
    Size = UDim2.new(1, -70, 1, 0), Font = Enum.Font.GothamBold,
    Text = "FUCK HUB", TextColor3 = White, TextSize = 19,
    TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 3
}, Header)
local Close = new("TextButton", {
    AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -12, .5, 0),
    Size = UDim2.fromOffset(30, 30), BackgroundColor3 = Color3.fromRGB(75, 35, 90),
    BorderSizePixel = 0, Text = "×", TextColor3 = White, TextSize = 23,
    Font = Enum.Font.GothamBold, AutoButtonColor = false, ZIndex = 4
}, Header)
corner(Close, 8)

-- Tab bar is above the page container and receives input independently.
local TabBar = new("ScrollingFrame", {
    Name = "Tabs", Position = UDim2.fromOffset(12, 62),
    Size = UDim2.new(1, -24, 0, 38), BackgroundTransparency = 1,
    BorderSizePixel = 0, ScrollBarThickness = 2, ScrollBarImageColor3 = Theme,
    ScrollingDirection = Enum.ScrollingDirection.X, CanvasSize = UDim2.fromOffset(0, 0),
    Active = true, Selectable = false, ClipsDescendants = true, ZIndex = 20
}, Main)
local TabLayout = new("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 7),
    SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center
}, TabBar)

local Content = new("Frame", {
    Name = "Content", Position = UDim2.fromOffset(12, 108),
    Size = UDim2.new(1, -24, 1, -120), BackgroundColor3 = Panel,
    BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 2
}, Main)
corner(Content, 10)
stroke(Content, Theme, 1, .45)

local Pages, TabButtons = {}, {}
local OpenButton -- forward declaration for theme callbacks
local SelectedTab = "Main"
local function makePage(name, order)
    local page = new("ScrollingFrame", {
        Name = name .. "Page", LayoutOrder = order, Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
        ScrollBarImageColor3 = Theme, CanvasSize = UDim2.fromOffset(0, 0),
        Active = true, Visible = false, ZIndex = 3
    }, Content)
    new("UIPadding", {
        PaddingTop = UDim.new(0, 12), PaddingBottom = UDim.new(0, 12),
        PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)
    }, page)
    local layout = new("UIListLayout", {
        Padding = UDim.new(0, 9), SortOrder = Enum.SortOrder.LayoutOrder
    }, page)
    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.fromOffset(0, layout.AbsoluteContentSize.Y + 26)
    end)
    Pages[name] = page
    return page
end
local function section(parent, text)
    return new("TextLabel", {
        Name = "SectionTitle", Size = UDim2.new(1, 0, 0, 27),
        BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = text,
        TextColor3 = Theme, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 4
    }, parent)
end
local function button(parent, text, callback)
    local b = new("TextButton", {
        Size = UDim2.new(1, 0, 0, 42), BackgroundColor3 = Panel2,
        BorderSizePixel = 0, AutoButtonColor = false, Font = Enum.Font.GothamSemibold,
        Text = text, TextColor3 = White, TextSize = 13, Active = true, ZIndex = 4
    }, parent)
    corner(b, 8)
    local s = stroke(b, Theme, 1, .35)
    b.MouseEnter:Connect(function() tween(b, .14, {BackgroundColor3 = Theme:Lerp(Panel2, .72)}) end)
    b.MouseLeave:Connect(function() tween(b, .14, {BackgroundColor3 = Panel2}) end)
    if callback then b.Activated:Connect(callback) end
    return b, s
end
local function textbox(parent, labelText, default)
    local row = new("Frame", {Size = UDim2.new(1, 0, 0, 52), BackgroundTransparency = 1, ZIndex = 4}, parent)
    local label = new("TextLabel", {
        Size = UDim2.new(.42, 0, 1, 0), BackgroundTransparency = 1,
        Font = Enum.Font.Gotham, Text = labelText, TextColor3 = White,
        TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 5
    }, row)
    local box = new("TextBox", {
        AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, 0, .5, 0),
        Size = UDim2.new(.52, 0, 0, 36), BackgroundColor3 = Panel2,
        BorderSizePixel = 0, Font = Enum.Font.Gotham, Text = default,
        TextColor3 = White, TextSize = 13, ClearTextOnFocus = false, ZIndex = 5
    }, row)
    corner(box, 7)
    stroke(box, Theme, 1, .45)
    return box, label
end

-- Pages: Main, Visual and Misc are intentionally empty.
local MainPage = makePage("Main", 1)
local VisualPage = makePage("Visual", 2)
local MiscPage = makePage("Misc", 3)
local SettingsPage = makePage("Settings", 4)
local CreditsPage = makePage("Credits", 5)
local LanguagePage = makePage("Language", 6)

-- Misc: Executor scanner (results are displayed in GUI labels, not printed).
section(MiscPage, "SCANNER EXECUTOR")

local ExecutorLabel = new("TextLabel", {
    Name = "ExecutorLabel",
    Size = UDim2.new(1, 0, 0, 34),
    BackgroundColor3 = Panel2,
    BorderSizePixel = 0,
    Font = Enum.Font.GothamSemibold,
    Text = "Executor = Unknown",
    TextColor3 = White,
    TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 4
}, MiscPage)
corner(ExecutorLabel, 8)
new("UIPadding", {PaddingLeft = UDim.new(0, 11)}, ExecutorLabel)
stroke(ExecutorLabel, Theme, 1, 0.45)

local ScanProgressLabel = new("TextLabel", {
    Name = "ScanProgressLabel",
    Size = UDim2.new(1, 0, 0, 30),
    BackgroundTransparency = 1,
    Font = Enum.Font.Gotham,
    Text = "Status: Ready",
    TextColor3 = Muted,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 4
}, MiscPage)

local ProgressBack = new("Frame", {
    Name = "ProgressBack",
    Size = UDim2.new(1, 0, 0, 9),
    BackgroundColor3 = Panel2,
    BorderSizePixel = 0,
    ZIndex = 4
}, MiscPage)
corner(ProgressBack, 5)
local ProgressFill = new("Frame", {
    Name = "ProgressFill",
    Size = UDim2.new(0, 0, 1, 0),
    BackgroundColor3 = Theme,
    BorderSizePixel = 0,
    ZIndex = 5
}, ProgressBack)
corner(ProgressFill, 5)

local ScanButton
local scanBusy = false
local function CheckExecutor()
    local executorName = "Unknown"
    if type(identifyexecutor) == "function" then
        local success, name = pcall(identifyexecutor)
        if success and type(name) == "string" and name ~= "" then
            executorName = name
        end
    end
    return executorName
end

local function runExecutorScan()
    if scanBusy then return end
    scanBusy = true
    ScanButton.Text = "Scanning..."
    ScanButton.Active = false
    ExecutorLabel.Text = "Executor = Checking..."
    ExecutorLabel.TextColor3 = White
    ScanProgressLabel.Text = "Status: Starting scan..."
    ProgressFill.Size = UDim2.new(0, 0, 1, 0)

    for value = 10, 100, 10 do
        task.wait(0.35)
        ScanProgressLabel.Text = "Scanning: " .. value .. "%"
        tween(ProgressFill, 0.2, {Size = UDim2.new(value / 100, 0, 1, 0)})
    end

    local executor = CheckExecutor()
    if executor ~= "Unknown" then
        ExecutorLabel.Text = "Executor = " .. executor
        ExecutorLabel.TextColor3 = Color3.fromRGB(110, 235, 150)
        ScanProgressLabel.Text = "Scanning Success"
    else
        ExecutorLabel.Text = "Executor = Unknown"
        ExecutorLabel.TextColor3 = Color3.fromRGB(255, 185, 95)
        ScanProgressLabel.Text = "Scanning Failed - executor API unavailable"
    end

    ScanButton.Text = "Scan"
    ScanButton.Active = true
    scanBusy = false
end

-- Language options and UI translations.
local Languages = {
    ["English"] = {"Main","Visual","Misc","Settings","Credits","Language","THEME COLOR  |  RGB 0-255","Red","Green","Blue","Apply RGB Theme","Save Config","Load Config","Reset Theme","INTERFACE","Unload GUI","SELECT LANGUAGE","Choose a language below. The interface updates immediately."},
    ["Bahasa Indonesia"] = {"Utama","Visual","Lainnya","Pengaturan","Kredit","Bahasa","WARNA TEMA  |  RGB 0-255","Merah","Hijau","Biru","Terapkan Warna RGB","Simpan Config","Muat Config","Atur Ulang Tema","ANTARMUKA","Hapus GUI","PILIH BAHASA","Pilih bahasa di bawah. Tampilan langsung berubah."},
    ["Español"] = {"Inicio","Visual","Varios","Ajustes","Créditos","Idioma","COLOR DEL TEMA  |  RGB 0-255","Rojo","Verde","Azul","Aplicar color RGB","Guardar config","Cargar config","Restablecer tema","INTERFAZ","Cerrar GUI","ELEGIR IDIOMA","Elige un idioma. La interfaz se actualizará."},
    ["Português"] = {"Início","Visual","Diversos","Configurações","Créditos","Idioma","COR DO TEMA  |  RGB 0-255","Vermelho","Verde","Azul","Aplicar cor RGB","Salvar config","Carregar config","Redefinir tema","INTERFACE","Descarregar GUI","ESCOLHER IDIOMA","Escolha um idioma abaixo."},
    ["Français"] = {"Accueil","Visuel","Divers","Paramètres","Crédits","Langue","COULEUR DU THÈME  |  RGB 0-255","Rouge","Vert","Bleu","Appliquer RGB","Enregistrer config","Charger config","Réinitialiser","INTERFACE","Décharger GUI","CHOISIR LA LANGUE","Choisissez une langue ci-dessous."},
    ["Deutsch"] = {"Start","Ansicht","Sonstiges","Einstellungen","Credits","Sprache","THEMENFARBE  |  RGB 0-255","Rot","Grün","Blau","RGB-Farbe anwenden","Config speichern","Config laden","Thema zurücksetzen","OBERFLÄCHE","GUI entfernen","SPRACHE WÄHLEN","Wähle unten eine Sprache."},
    ["Italiano"] = {"Home","Visuale","Varie","Impostazioni","Crediti","Lingua","COLORE TEMA  |  RGB 0-255","Rosso","Verde","Blu","Applica colore RGB","Salva config","Carica config","Ripristina tema","INTERFACCIA","Rimuovi GUI","SCEGLI LINGUA","Scegli una lingua qui sotto."},
    ["日本語"] = {"メイン","ビジュアル","その他","設定","クレジット","言語","テーマカラー  |  RGB 0-255","赤","緑","青","RGB色を適用","設定を保存","設定を読み込む","テーマをリセット","インターフェース","GUIを終了","言語を選択","下から言語を選択してください。"},
    ["한국어"] = {"메인","비주얼","기타","설정","크레딧","언어","테마 색상  |  RGB 0-255","빨강","초록","파랑","RGB 색상 적용","설정 저장","설정 불러오기","테마 초기화","인터페이스","GUI 종료","언어 선택","아래에서 언어를 선택하세요."},
    ["简体中文"] = {"主页","视觉","其他","设置","制作人员","语言","主题颜色  |  RGB 0-255","红色","绿色","蓝色","应用 RGB 颜色","保存配置","加载配置","重置主题","界面","卸载界面","选择语言","请在下方选择语言。"},
    ["العربية"] = {"الرئيسية","مرئي","متنوع","الإعدادات","الاعتمادات","اللغة","لون السمة  |  RGB 0-255","أحمر","أخضر","أزرق","تطبيق لون RGB","حفظ الإعدادات","تحميل الإعدادات","إعادة ضبط السمة","الواجهة","إزالة الواجهة","اختر اللغة","اختر لغة من القائمة أدناه."},
    ["Русский"] = {"Главная","Визуал","Разное","Настройки","Авторы","Язык","ЦВЕТ ТЕМЫ  |  RGB 0-255","Красный","Зелёный","Синий","Применить RGB","Сохранить конфиг","Загрузить конфиг","Сбросить тему","ИНТЕРФЕЙС","Выгрузить GUI","ВЫБРАТЬ ЯЗЫК","Выберите язык ниже."},
    ["Türkçe"] = {"Ana","Görsel","Diğer","Ayarlar","Krediler","Dil","TEMA RENGİ  |  RGB 0-255","Kırmızı","Yeşil","Mavi","RGB rengini uygula","Config kaydet","Config yükle","Temayı sıfırla","ARAYÜZ","GUI'yi kaldır","DİL SEÇ","Aşağıdan bir dil seçin."},
    ["ไทย"] = {"หลัก","ภาพ","อื่นๆ","ตั้งค่า","เครดิต","ภาษา","สีธีม  |  RGB 0-255","แดง","เขียว","น้ำเงิน","ใช้สี RGB","บันทึก Config","โหลด Config","รีเซ็ตธีม","อินเทอร์เฟซ","ปิด GUI","เลือกภาษา","เลือกภาษาจากรายการด้านล่าง"},
    ["हिन्दी"] = {"मुख्य","दृश्य","अन्य","सेटिंग्स","श्रेय","भाषा","थीम रंग  |  RGB 0-255","लाल","हरा","नीला","RGB लागू करें","कॉन्फ़िग सहेजें","कॉन्फ़िग लोड करें","थीम रीसेट","इंटरफ़ेस","GUI हटाएँ","भाषा चुनें","नीचे से भाषा चुनें।"},
    ["Tiếng Việt"] = {"Chính","Hình ảnh","Khác","Cài đặt","Tín dụng","Ngôn ngữ","MÀU CHỦ ĐỀ  |  RGB 0-255","Đỏ","Xanh lá","Xanh dương","Áp dụng RGB","Lưu Config","Tải Config","Đặt lại chủ đề","GIAO DIỆN","Gỡ GUI","CHỌN NGÔN NGỮ","Chọn ngôn ngữ bên dưới."},
    ["Filipino"] = {"Pangunahin","Biswal","Iba pa","Mga Setting","Kredito","Wika","KULAY NG TEMA  |  RGB 0-255","Pula","Berde","Asul","Ilapat ang RGB","I-save ang Config","I-load ang Config","I-reset ang Tema","INTERFACE","Alisin ang GUI","PUMILI NG WIKA","Pumili ng wika sa ibaba."}
}
local CurrentLanguage = "English"
local function tr(index)
    return (Languages[CurrentLanguage] or Languages.English)[index]
end

ScanButton = button(MiscPage, "Scan", runExecutorScan)

local SettingsThemeHeader = section(SettingsPage, tr(7))
local SettingsInterfaceHeader

local RedBox, RedLabel = textbox(SettingsPage, tr(8), "170")
local GreenBox, GreenLabel = textbox(SettingsPage, tr(9), "70")
local BlueBox, BlueLabel = textbox(SettingsPage, tr(10), "255")
local Config = {R = 170, G = 70, B = 255}

local ApplyButton = button(SettingsPage, tr(11), function()
    local r = math.clamp(math.floor(tonumber(RedBox.Text) or 170), 0, 255)
    local g = math.clamp(math.floor(tonumber(GreenBox.Text) or 70), 0, 255)
    local b = math.clamp(math.floor(tonumber(BlueBox.Text) or 255), 0, 255)
    Config = {R = r, G = g, B = b}
    Theme = Color3.fromRGB(r, g, b)
    MainStroke.Color = Theme
    TabBar.ScrollBarImageColor3 = Theme
    for _, page in pairs(Pages) do page.ScrollBarImageColor3 = Theme end
    for _, obj in ipairs(Gui:GetDescendants()) do
        if obj:IsA("UIStroke") then obj.Color = Theme end
    end
    ProgressFill.BackgroundColor3 = Theme
    OpenButton.BackgroundColor3 = Theme:Lerp(Dark, .55)
end)
local SaveButton = button(SettingsPage, tr(12), function()
    Config = {
        R = math.clamp(math.floor(tonumber(RedBox.Text) or Config.R), 0, 255),
        G = math.clamp(math.floor(tonumber(GreenBox.Text) or Config.G), 0, 255),
        B = math.clamp(math.floor(tonumber(BlueBox.Text) or Config.B), 0, 255)
    }
    print("FUCK HUB config saved for this session:", Config.R, Config.G, Config.B)
end)
local LoadButton = button(SettingsPage, tr(13), function()
    RedBox.Text, GreenBox.Text, BlueBox.Text = tostring(Config.R), tostring(Config.G), tostring(Config.B)
    Theme = Color3.fromRGB(Config.R, Config.G, Config.B)
    MainStroke.Color = Theme
    TabBar.ScrollBarImageColor3 = Theme
    for _, page in pairs(Pages) do page.ScrollBarImageColor3 = Theme end
    for _, obj in ipairs(Gui:GetDescendants()) do
        if obj:IsA("UIStroke") then obj.Color = Theme end
    end
    ProgressFill.BackgroundColor3 = Theme
    OpenButton.BackgroundColor3 = Theme:Lerp(Dark, .55)
end)
local ResetButton = button(SettingsPage, tr(14), function()
    Config = {R = 170, G = 70, B = 255}
    RedBox.Text, GreenBox.Text, BlueBox.Text = "170", "70", "255"
    Theme = Color3.fromRGB(170, 70, 255)
    MainStroke.Color = Theme
    TabBar.ScrollBarImageColor3 = Theme
    for _, page in pairs(Pages) do page.ScrollBarImageColor3 = Theme end
    for _, obj in ipairs(Gui:GetDescendants()) do
        if obj:IsA("UIStroke") then obj.Color = Theme end
    end
    ProgressFill.BackgroundColor3 = Theme
    OpenButton.BackgroundColor3 = Theme:Lerp(Dark, .55)
end)
SettingsInterfaceHeader = section(SettingsPage, tr(15))
local UnloadButton = button(SettingsPage, tr(16), function()
    tween(Main, .22, {Position = UDim2.new(1.5, 0, .5, 0)})
    task.delay(.24, function() if Gui.Parent then Gui:Destroy() end end)
end)

new("TextLabel", {
    Size = UDim2.new(1, 0, 0, 54), BackgroundTransparency = 1,
    Font = Enum.Font.GothamBold, Text = "This Hub Made By iMidiotbro",
    TextColor3 = White, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 4
}, CreditsPage)

local LanguageHeader = section(LanguagePage, tr(17))
local LanguageDescription = new("TextLabel", {
    Size = UDim2.new(1, 0, 0, 36), BackgroundTransparency = 1,
    Font = Enum.Font.Gotham, Text = tr(18), TextColor3 = Muted,
    TextSize = 12, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 4
}, LanguagePage)

local TabKeys = {"Main", "Visual", "Misc", "Settings", "Credits", "Language"}
local TabTranslationIndex = {1, 2, 3, 4, 5, 6}
local function updateLanguage()
    for _, item in ipairs(TabButtons) do
        item.Button.Text = tr(TabTranslationIndex[item.Index])
    end
    SettingsThemeHeader.Text = tr(7)
    SettingsInterfaceHeader.Text = tr(15)
    RedLabel.Text, GreenLabel.Text, BlueLabel.Text = tr(8), tr(9), tr(10)
    ApplyButton.Text, SaveButton.Text = tr(11), tr(12)
    LoadButton.Text, ResetButton.Text, UnloadButton.Text = tr(13), tr(14), tr(16)
    LanguageHeader.Text = tr(17)
    LanguageDescription.Text = tr(18)
end

local languageNames = {}
for name in pairs(Languages) do table.insert(languageNames, name) end
table.sort(languageNames)
for _, languageName in ipairs(languageNames) do
    local languageButton = button(LanguagePage, languageName, function()
        CurrentLanguage = languageName
        for _, child in ipairs(LanguagePage:GetChildren()) do
            if child:IsA("TextButton") then
                local storedName = child:GetAttribute("LanguageName")
                if storedName then
                    child.Text = storedName .. (storedName == CurrentLanguage and "  ✓" or "")
                end
            end
        end
        updateLanguage()
    end)
    languageButton:SetAttribute("LanguageName", languageName)
    languageButton.Text = languageName .. (languageName == CurrentLanguage and "  ✓" or "")
end

-- Tab creation and page switching. Direct visibility switching avoids UIPageLayout
-- swallowing input and ensures tabs work on both touch screens and desktop.
for index, key in ipairs(TabKeys) do
    local tab = new("TextButton", {
        Name = key .. "Tab", LayoutOrder = index, Size = UDim2.fromOffset(92, 34),
        BackgroundColor3 = Panel2, BorderSizePixel = 0, AutoButtonColor = false,
        Font = Enum.Font.GothamSemibold, Text = tr(index), TextColor3 = White,
        TextSize = 12, Active = true, Selectable = true, ZIndex = 22
    }, TabBar)
    corner(tab, 8)
    local tabStroke = stroke(tab, Theme, 1, .4)
    table.insert(TabButtons, {Key = key, Index = index, Button = tab, Stroke = tabStroke})
    tab.Activated:Connect(function()
        SelectedTab = key
        for pageName, page in pairs(Pages) do page.Visible = (pageName == key) end
        for _, item in ipairs(TabButtons) do
            local selected = item.Key == SelectedTab
            item.Button.BackgroundColor3 = selected and Theme:Lerp(Panel2, .55) or Panel2
            item.Stroke.Transparency = selected and 0 or .4
        end
        local left = tab.AbsolutePosition.X - TabBar.AbsolutePosition.X + TabBar.CanvasPosition.X
        local right = left + tab.AbsoluteSize.X
        if left < TabBar.CanvasPosition.X then
            tween(TabBar, .18, {CanvasPosition = Vector2.new(math.max(0, left - 8), 0)})
        elseif right > TabBar.CanvasPosition.X + TabBar.AbsoluteSize.X then
            tween(TabBar, .18, {CanvasPosition = Vector2.new(right - TabBar.AbsoluteSize.X + 8, 0)})
        end
    end)
end
TabLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    TabBar.CanvasSize = UDim2.fromOffset(TabLayout.AbsoluteContentSize.X + 12, 0)
end)

OpenButton = new("TextButton", {
    Name = "FUCK_HUB_Open", AnchorPoint = Vector2.new(.5, .5),
    Position = UDim2.new(1, 80, .5, 0), Size = UDim2.fromOffset(52, 52),
    BackgroundColor3 = Theme:Lerp(Dark, .55), BorderSizePixel = 0,
    Text = "F", TextColor3 = White, TextSize = 24, Font = Enum.Font.GothamBlack,
    Visible = false, AutoButtonColor = false, Active = true, ZIndex = 20
}, Gui)
corner(OpenButton, 13)
local IconStroke = stroke(OpenButton, Theme, 2)

local opened = true
local function closeGui()
    if not opened then return end
    opened = false
    tween(Main, .3, {Position = UDim2.new(1.5, 0, .5, 0)})
    task.delay(.18, function()
        if not Gui.Parent then return end
        OpenButton.Visible = true
        tween(OpenButton, .3, {Position = UDim2.new(1, -42, .5, 0)}, Enum.EasingStyle.Back)
    end)
end
local function openGui()
    if opened then return end
    opened = true
    tween(OpenButton, .2, {Position = UDim2.new(1, 80, .5, 0)})
    task.delay(.15, function()
        if not Gui.Parent then return end
        OpenButton.Visible = false
        Main.Position = UDim2.new(-.5, 0, .5, 0)
        tween(Main, .36, {Position = UDim2.fromScale(.5, .5)}, Enum.EasingStyle.Back)
    end)
end
Close.Activated:Connect(closeGui)
OpenButton.Activated:Connect(openGui)

-- Drag main panel and reopen icon using mouse or touch.
local function makeDraggable(handle, target)
    local dragging, dragStart, startPosition, activeInput = false, nil, nil, nil
    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging, dragStart, startPosition, activeInput = true, input.Position, target.Position, input
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    handle.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            activeInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input == activeInput or input.UserInputType == Enum.UserInputType.MouseMovement) then
            local delta = input.Position - dragStart
            target.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X,
                startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
        end
    end)
end
makeDraggable(Header, Main)
makeDraggable(OpenButton, OpenButton)

task.spawn(function()
    local hue = 0
    while Gui.Parent do
        hue = (hue + .003) % 1
        local color = Color3.fromHSV(hue, .72, 1)
        MainStroke.Color = color
        IconStroke.Color = color
        task.wait(.03)
    end
end)

-- Initial selected tab.
Pages.Main.Visible = true
for _, item in ipairs(TabButtons) do
    local selected = item.Key == "Main"
    item.Button.BackgroundColor3 = selected and Theme:Lerp(Panel2, .55) or Panel2
    item.Stroke.Transparency = selected and 0 or .4
end
updateLanguage()
