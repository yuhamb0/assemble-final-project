INCLUDE Irvine32.inc
INCLUDELIB user32.lib
INCLUDELIB kernel32.lib

MYRECT STRUCT
    left   DWORD ?
    top    DWORD ?
    right  DWORD ?
    bottom DWORD ?
MYRECT ENDS

MYWNDCLASS STRUCT
    cbSize        DWORD ?
    style         DWORD ?
    lpfnWndProc   DWORD ?
    cbClsExtra    DWORD ?
    cbWndExtra    DWORD ?
    hInstance     DWORD ?
    hIcon         DWORD ?
    hCursor       DWORD ?
    hbrBackground DWORD ?
    lpszMenuName  DWORD ?
    lpszClassName DWORD ?
    hIconSm       DWORD ?
MYWNDCLASS ENDS

MYMSG STRUCT
    hwnd    DWORD ?
    message DWORD ?
    wParam  DWORD ?
    lParam  DWORD ?
    time    DWORD ?
    pt_x    DWORD ?
    pt_y    DWORD ?
MYMSG ENDS

MYPAINTSTRUCT STRUCT
    hdc         DWORD ?
    fErase      DWORD ?
    rcPaint     MYRECT <>
    fRestore    DWORD ?
    fIncUpdate  DWORD ?
    rgbReserved BYTE 32 dup(?)
MYPAINTSTRUCT ENDS

GetModuleHandleA PROTO STDCALL :DWORD
LoadLibraryA PROTO STDCALL :DWORD
GetProcAddress PROTO STDCALL :DWORD,:DWORD
BeginPaint PROTO STDCALL :DWORD,:DWORD
EndPaint PROTO STDCALL :DWORD,:DWORD
InvalidateRect PROTO STDCALL :DWORD,:DWORD,:DWORD
UpdateWindow PROTO STDCALL :DWORD
AdjustWindowRect PROTO STDCALL :DWORD,:DWORD,:DWORD
SetTimer PROTO STDCALL :DWORD,:DWORD,:DWORD,:DWORD
KillTimer PROTO STDCALL :DWORD,:DWORD
LoadIconA PROTO STDCALL :DWORD,:DWORD
LoadCursorA PROTO STDCALL :DWORD,:DWORD
RegisterClassExA PROTO STDCALL :DWORD
CreateWindowExA PROTO STDCALL :DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD
GetMessageA PROTO STDCALL :DWORD,:DWORD,:DWORD,:DWORD
TranslateMessage PROTO STDCALL :DWORD
DispatchMessageA PROTO STDCALL :DWORD
DefWindowProcA PROTO STDCALL :DWORD,:DWORD,:DWORD,:DWORD
PostQuitMessage PROTO STDCALL :DWORD

SafeTextOutU8 PROTO :DWORD,:DWORD,:DWORD,:DWORD
SpawnFloatingText PROTO :DWORD,:DWORD,:DWORD,:DWORD
ApplyDraftCard PROTO :DWORD
DrawProgressBar PROTO :DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD
RenderSkillVFX PROTO :DWORD,:DWORD,:DWORD
RenderFrame PROTO :DWORD

CS_HREDRAW          equ 0002h
CS_VREDRAW          equ 0001h
IDI_APPLICATION     equ 32512
IDC_ARROW           equ 32512
WS_OVERLAPPED       equ 00000000h
WS_CAPTION          equ 00C00000h
WS_SYSMENU          equ 00080000h
WS_MINIMIZEBOX      equ 00020000h
WS_MAXIMIZEBOX      equ 00010000h
WS_THICKFRAME       equ 00040000h
WS_VISIBLE          equ 10000000h
WS_OVERLAPPEDWINDOW equ WS_OVERLAPPED or WS_CAPTION or WS_SYSMENU or WS_THICKFRAME or WS_MINIMIZEBOX or WS_MAXIMIZEBOX
CW_USEDEFAULT       equ 80000000h
WM_DESTROY          equ 0002h
WM_SIZE             equ 0005h
WM_PAINT            equ 000Fh
WM_ERASEBKGND       equ 0014h
WM_KEYDOWN          equ 0100h
WM_TIMER            equ 0113h
WM_MOUSEMOVE        equ 0200h
WM_LBUTTONDOWN      equ 0201h
VK_PAUSE            equ 0013h
TRANSPARENT         equ 1
SRCCOPY             equ 00CC0020h
HALFTONE            equ 4
FW_NORMAL           equ 400
FW_BOLD             equ 700
CHINESEBIG5_CHARSET equ 136
OUT_DEFAULT_PRECIS  equ 0
CLIP_DEFAULT_PRECIS equ 0
CLEARTYPE_QUALITY   equ 5
DEFAULT_PITCH       equ 0

WIN_W               equ 1200
WIN_H               equ 960
BOARD_X             equ 300
BOARD_Y             equ 90
CELL_SIZE           equ 48
BOARD_COLS          equ 10
BOARD_ROWS          equ 16

STATE_MENU          equ 0
STATE_CLASS_SELECT  equ 1
STATE_PLAY          equ 2
STATE_UPGRADE       equ 3
STATE_GAMEOVER      equ 4
STATE_PAUSED        equ 5
STATE_VICTORY       equ 6

MODE_EXPEDITION     equ 0
MODE_ADVENTURE      equ 1

CLASS_WARRIOR       equ 0
CLASS_MAGE          equ 1
CLASS_ROGUE         equ 2

.data
    szUser32                db "user32.dll", 0
    szGdi32                 db "gdi32.dll", 0
    szKernel32              db "kernel32.dll", 0

    fnFillRect              db "FillRect", 0
    fnwsprintfA             db "wsprintfA", 0
    fnGetClientRect         db "GetClientRect", 0
    fnSetProcessDPIAware    db "SetProcessDPIAware", 0
    fnSetWindowTextW        db "SetWindowTextW", 0
    fnMultiByteToWideChar   db "MultiByteToWideChar", 0

    fnCreateFontA           db "CreateFontA", 0
    fnCreateSolidBrush      db "CreateSolidBrush", 0
    fnCreateCompatibleDC    db "CreateCompatibleDC", 0
    fnCreateCompatibleBmp   db "CreateCompatibleBitmap", 0
    fnSelectObject          db "SelectObject", 0
    fnDeleteObject          db "DeleteObject", 0
    fnDeleteDC              db "DeleteDC", 0
    fnSetBkMode             db "SetBkMode", 0
    fnSetTextColor          db "SetTextColor", 0
    fnTextOutW              db "TextOutW", 0
    fnBitBlt                db "BitBlt", 0
    fnStretchBlt            db "StretchBlt", 0
    fnSetStretchBltMode     db "SetStretchBltMode", 0

    szClassName             db "RogueTetrisWinClass", 0
    szAppTitle              db "方塊地牢", 0
    szFontName              db "Microsoft JhengHei", 0

    szMenuTitle             db "方塊地牢", 0
    szBtnStart              db "開始地牢遠征  [ENTER]", 0
    szBtnAdventure          db "冒險模式 (5層 BOSS) [M]", 0
    szBtnQuit               db "離開遊戲      [ESC]", 0

    szClsHeader             db "選擇你的英雄職業", 0
    szClsSubExp             db "【遠征模式】無盡攀升挑戰，每位英雄擁有專屬絕技 [E] 與彈反 [F]", 0
    szClsSubAdv             db "【冒險模式】第 5 層迎戰大 Boss：深淵主宰‧瑪爾戈斯！", 0
    szCls1Tag               db "先鋒戰士", 0
    szCls1Name              db "狂戰士", 0
    szCls1Stat              db "生命: 120 | 攻擊: 12", 0
    szCls1Skill             db "絕技：裂地重斬", 0
    szCls1Desc              db "重擊並粉碎底部方塊", 0
    szCls1Key               db "[ 1 ] 選擇職業", 0

    szCls2Tag               db "奧術師", 0
    szCls2Name              db "大法師", 0
    szCls2Stat              db "生命: 85  | 攻擊: 15", 0
    szCls2Skill             db "絕技：隕星新星", 0
    szCls2Desc              db "4倍轟炸+凍結+長條", 0
    szCls2Key               db "[ 2 ] 選擇職業", 0

    szCls3Tag               db "暗影刺客", 0
    szCls3Name              db "影舞者", 0
    szCls3Stat              db "生命: 95  | 攻擊: 14", 0
    szCls3Skill             db "絕技：幻影連刺", 0
    szCls3Desc              db "快速3倍連擊+吸血", 0
    szCls3Key               db "[ 3 ] 選擇職業", 0

    szClassBadgeWar         db "【狂戰士】", 0
    szClassBadgeMag         db "【大法師】", 0
    szClassBadgeRog         db "【影舞者】", 0
    szClassBadges           dd offset szClassBadgeWar, offset szClassBadgeMag, offset szClassBadgeRog

    szHeroStateIdle         db "狀態：待機備戰", 0
    szHeroStateAtk          db "狀態：發動猛攻！", 0
    szHeroStateHurt         db "狀態：遭受重擊！", 0
    szHeroStateParry        db "狀態：完美彈反！！", 0
    szHeroStateGuard        db "狀態：舉盾防禦中", 0

    szHeroComboFmt          db "連擊加成: +%d%%", 0
    szHeroGuideTitle        db "【動作指令】", 0
    szHeroGuide1            db "[C] 瞬影衝刺", 0
    szHeroGuide2            db "[F] 舉盾 / 彈反", 0
    szHeroGuide3            db "[Space] 雷霆重砸", 0
    szHeroGuide4            db "[E] 絕技  [P] 暫停", 0

    szSkillNameWar          db "絕技：裂地重斬", 0
    szSkillNameMag          db "絕技：隕星新星", 0
    szSkillNameRog          db "絕技：幻影連刺", 0
    szSkillNames            dd offset szSkillNameWar, offset szSkillNameMag, offset szSkillNameRog

    szSkillReady            db "能量已滿！按 [E] 施放", 0
    szSkillChargeFmt        db "絕技能量: %d / %d", 0
    szSkillCastBanner       db ">>> 英雄絕技發動！ <<<", 0

    szStageFmt              db "第 %d 層", 0
    szAdvStageFmt           db "冒險 第 %d / 5 層", 0
    szEliteBadge            db "【菁英】", 0
    szBossBadge             db "【最終 BOSS】", 0
    szEnemyNames            dd offset szEnemy1, offset szEnemy2, offset szEnemy3
    szEnemy1                db "劇毒史萊姆王", 0
    szEnemy2                db "骸骨恐懼騎士", 0
    szEnemy3                db "深淵毀滅魔王", 0
    szBigBossName           db "深淵主宰‧瑪爾戈斯", 0
    szBigBossAffix          db "深淵裂隙 ‧ 審判重壓 ‧ 狂暴降臨", 0
    szBossRiftPopup         db "BOSS 深淵裂隙！", 0

    szEliteNames            dd offset szElite1, offset szElite2, offset szElite3
    szElite1                db "腐蝕酸液領主", 0
    szElite2                db "冥界骨王統帥", 0
    szElite3                db "深淵災厄魔王", 0

    szAffixNames            dd offset szAffix1, offset szAffix2, offset szAffix3
    szAffix1                db "詞綴：酸蝕空洞 ＆ 重力加速", 0
    szAffix2                db "詞綴：骨牢障礙 ＆ 亂向干擾", 0
    szAffix3                db "詞綴：深淵湧升 ＆ 極限重壓", 0

    szElitePopup1           db "菁英干擾：酸蝕方塊！", 0
    szElitePopup2           db "菁英干擾：骨牢封鎖！", 0
    szElitePopup3           db "菁英干擾：深淵湧升！", 0

    szHeroHpLabel           db "英雄生命", 0
    szHpFmt                 db "生命: %d / %d", 0
    szAtkFmt                db "攻擊: %d", 0
    szCdFmt                 db "行動倒數: %d 回合", 0
    szTelegraphWarn         db "敵人蓄力！按 [F] 彈反！", 0
    szShieldReady           db "護盾就緒 [F]", 0
    szShieldActive          db "舉盾防禦中！", 0
    szShieldCdFmt           db "護盾冷卻: %d", 0
    szComboFmt              db "動作連擊 x%d！", 0
    szFeverFmt              db "狂熱連擊 x%d！！", 0
    szControls              db "[A/D]移動 [W]旋轉 [S]速降 [Space]重砸 [C]衝刺 [F]彈反 [E]絕技 [P]暫停", 0

    szPausedTitle           db "遊戲已暫停", 0
    szPausedHint            db "[P] / [Enter] 繼續戰鬥    [ESC] 返回主菜單", 0

    szVictoryTitle          db "冒險通關！深淵主宰已隕落", 0
    szVictorySub            db "你成功征服了方塊地牢第 5 層的終極試煉！", 0
    szVictoryHint           db "[R] 再次冒險    [ESC] 返回主菜單", 0

    szDmgPopupFmt           db "-%d", 0
    szParryPopup            db "完美彈反！", 0
    szGuardPopup            db "格擋減傷！", 0
    szSlamPopup             db "重砸衝擊！", 0
    szHitPopup              db "遭受重擊！", 0

    szUpgHeader             db "關卡勝利！選擇戰利品遺物", 0
    szUpgSub                db "品階越高數值越強，包含通用強化與職業專屬絕技強化", 0

    szTier0                 db "普通", 0
    szTier1                 db "稀有", 0
    szTier2                 db "史詩", 0
    szTier3                 db "傳說", 0
    szTierNames             dd offset szTier0, offset szTier1, offset szTier2, offset szTier3
    tier_colors             dd 00A8A8B5h, 00F09525h, 00E545B5h, 0020C8FFh

    szCatGeneral            db "【通用遺物】", 0
    szCatExclusive          db "【職業專屬】", 0

    szCardTitle0            db "淬火利刃", 0
    szCardTitle1            db "生命之心", 0
    szCardTitle2            db "時光沙漏", 0
    szCardTitle3            db "奧術核心", 0
    szCardTitle4            db "絕技增幅", 0
    szCardTitle5            db "絕技專精", 0
    szCardTitle6            db "極限充能", 0
    szCardTitles            dd offset szCardTitle0, offset szCardTitle1, offset szCardTitle2, offset szCardTitle3
                            dd offset szCardTitle4, offset szCardTitle5, offset szCardTitle6

    szFmtAtkUp              db "+%d 基礎攻擊力", 0
    szFmtHpUp               db "+%d 最大生命並治療", 0
    szFmtTimeUp             db "治療 %d 與 +%d 回合", 0
    szFmtBatUp              db "-%d 絕技能量上限", 0
    szFmtPowUp              db "+%dx 絕技傷害倍率", 0
    szFmtMasWar             db "+%d 粉碎底部行數", 0
    szFmtMasMag             db "+%d 凍結敵人回合", 0
    szFmtMasRog             db "+%d 絕技吸血量", 0
    szFmtChgUp              db "+%d 消行獲得能量", 0

    szDescSub0              db "永久提升武器傷害", 0
    szDescSub1              db "強化英雄生存上限", 0
    szDescSub2              db "延緩敵人攻擊節奏", 0
    szDescSub3              db "立即獲得 +30 能量", 0
    szDescSub4              db "大幅強化 [E] 爆發", 0
    szDescSub5War           db "施放絕技額外回 10 血", 0
    szDescSub5Mag           db "額外 +4 基礎攻擊力", 0
    szDescSub5Rog           db "額外 +4 基礎攻擊力", 0
    szDescSub6              db "立即補滿絕技能量！", 0

    szCardKey1              db "[ 1 ] 領取遺物", 0
    szCardKey2              db "[ 2 ] 領取遺物", 0
    szCardKey3              db "[ 3 ] 領取遺物", 0
    szCardKeys              dd offset szCardKey1, offset szCardKey2, offset szCardKey3
    szMenuTip               db "消除方塊發動連擊，抓準時機按 [F] 彈反敵人攻擊並施放絕技！", 0

    val_tbl_atk             dd 4, 7, 11, 16
    val_tbl_hp              dd 20, 35, 55, 80
    val_tbl_time_hp         dd 15, 25, 40, 60
    val_tbl_time_cd         dd 1, 1, 2, 2
    val_tbl_bat             dd 5, 10, 15, 20
    val_tbl_pow             dd 1, 2, 3, 4
    val_tbl_mas_war         dd 1, 1, 2, 2
    val_tbl_mas_mag         dd 1, 2, 2, 3
    val_tbl_mas_rog         dd 8, 14, 22, 32
    val_tbl_chg             dd 8, 14, 20, 30

    szGameOver              db "你在地牢中力竭倒下了", 0
    szRestart               db "[R] 重新挑戰    [ESC] 返回主菜單", 0

    tetrominoes             dw 0F00h, 2222h, 00F0h, 4444h
                            dw 44C0h, 8E00h, 6440h, 0E20h
                            dw 4460h, 0E80h, 0C440h, 2E00h
                            dw 6600h, 6600h, 6600h, 6600h
                            dw 06C0h, 8C40h, 6C00h, 4620h
                            dw 0E40h, 4C40h, 4E00h, 4640h
                            dw 0C60h, 4C80h, 0C60h, 2640h

    piece_colors            dd 00E5D000h, 00D05520h, 00207AE8h, 0015C8F0h, 0045C525h, 00D53590h, 003535E0h
    piece_dark_colors       dd 00887800h, 00783010h, 00104588h, 000A7088h, 00246E14h, 00781D50h, 001E1E80h
    piece_light_colors      dd 00FFF566h, 00FF9966h, 0075B8FFh, 0075F0FFh, 0088F568h, 00FF80CCh, 008080FFh
    dmg_mult                dd 0, 1, 3, 5, 8

    monster_palette         dd 00000000h, 00120E16h, 00247518h, 0035B828h
                            dd 0072F262h, 00FFFFFFh, 0020E8FFh, 003025E8h
                            dd 00787888h, 00B5B5C5h, 00ECECF5h, 00481838h
                            dd 00352095h, 004835D8h, 0025B8F5h, 00F5D820h

    hero_palette            dd 00000000h, 00120E16h, 006588C8h, 0095B8F2h
                            dd 00253585h, 00FFFFFFh, 0025C8F5h, 00252098h
                            dd 003835D8h, 00686878h, 00B8B8C8h, 00ECECF8h
                            dd 00883518h, 00D86528h, 00287518h, 0045C835h

    sprite_warrior32        dd 00000000h, 00011111h, 00000000h, 00000000h
                            dd 00000000h, 01888881h, 00000000h, 00000000h
                            dd 00000000h, 17888887h, 10000000h, 00000110h
                            dd 00000001h, 88666688h, 10000001h, 01110000h
                            dd 00000017h, 866AA668h, 7100001Bh, 0B5B1000h
                            dd 00000017h, 866AA668h, 710001B5h, 05AB1000h
                            dd 0000019Ah, 0AA66AAAh, 0A9101B5Ah, 0AB51000h
                            dd 0000019Ah, 0AAAAA99h, 0A911B5ABh, 0B511000h
                            dd 00000199h, 11111111h, 111B5AB5h, 00110000h
                            dd 00000199h, 13333333h, 11B5AB10h, 00000000h
                            dd 00000199h, 13653333h, 1B5AB100h, 00000000h
                            dd 00000199h, 13653333h, 1B5AB100h, 00000000h
                            dd 00001199h, 13332233h, 11111000h, 00000000h
                            dd 00017811h, 99332233h, 11100000h, 00000000h
                            dd 00178817h, 88993333h, 11000000h, 00000000h
                            dd 01788817h, 88889999h, 10000000h, 00000000h
                            dd 01788178h, 88668888h, 10000000h, 00000000h
                            dd 17881788h, 88668888h, 10000000h, 00000000h
                            dd 17817888h, 88668888h, 10000000h, 00000000h
                            dd 18178888h, 88888888h, 10000000h, 00000000h
                            dd 18178888h, 88888888h, 10000000h, 00000000h
                            dd 17117888h, 88888887h, 10000000h, 00000000h
                            dd 01001166h, 66666666h, 10000000h, 00000000h
                            dd 00000178h, 88888888h, 71000000h, 00000000h
                            dd 00000178h, 88111188h, 71000000h, 00000000h
                            dd 0000019Ah, 0A100001Ah, 0A9100000h, 00000000h
                            dd 0000019Ah, 0A100001Ah, 0A9100000h, 00000000h
                            dd 0000019Ah, 0A100001Ah, 0A9100000h, 00000000h
                            dd 00001444h, 41000001h, 44410000h, 00000000h
                            dd 00001444h, 41000001h, 44410000h, 00000000h
                            dd 00001111h, 11000000h, 11110000h, 00000000h
                            dd 00000000h, 00000000h, 00000000h, 00000000h

    sprite_mage32           dd 00000000h, 00001111h, 00000000h, 00000000h
                            dd 00000000h, 0001DDD1h, 00000000h, 00011100h
                            dd 00000000h, 001CDDDCh, 00000000h, 01656561h
                            dd 00000000h, 01CDDDDDh, 00000001h, 065FFF56h
                            dd 00000001h, 0CDDDDDDh, 00000001h, 06FF5FF6h
                            dd 0000001Ch, 0DDDD666h, 00000001h, 065FFF56h
                            dd 000001CDh, 0DDDD656h, 00000001h, 01656561h
                            dd 00001CDDh, 0DDDDD66h, 00000000h, 00111100h
                            dd 00111111h, 11111111h, 11100000h, 00016100h
                            dd 00000013h, 33333333h, 31000000h, 00016100h
                            dd 00000013h, 33653333h, 36531000h, 00014100h
                            dd 00000013h, 33653333h, 36531000h, 00014100h
                            dd 00000013h, 33333333h, 31000000h, 00014100h
                            dd 00000013h, 33322333h, 31000000h, 00014100h
                            dd 00000001h, 11111111h, 10000000h, 00014100h
                            dd 0000001Ah, 0BBBBBBBBh, 0A100000h, 00014100h
                            dd 000001CDh, 0BBAAAAAAh, 0BBDC100h, 00014100h
                            dd 0001CDDDh, 0BBAA66AAh, 0BBDC100h, 00014100h
                            dd 001CDDDDh, 0BBA6556Ah, 0ABBDC10h, 00014100h
                            dd 01CDDDDDh, 0BBA6556Ah, 0ABBDC10h, 00014100h
                            dd 01CDDDDDh, 0BBAA66AAh, 0BBDC100h, 00014100h
                            dd 01CDDDDDh, 0BBBBBBBBh, 0BBDC100h, 00014100h
                            dd 0011CDDDh, 0DDDD66DDh, 0DDC1100h, 00014100h
                            dd 0001CDDDh, 0DDDD66DDh, 0DDC1000h, 00014100h
                            dd 0001CDDDh, 0DDDDDDDDh, 0DDDC100h, 00014100h
                            dd 0001CCDDh, 0DDDDDDDDh, 0DDCC100h, 00014100h
                            dd 0001CCDDh, 0DDDDDDDDh, 0DDCC100h, 00014100h
                            dd 0001CCDDh, 0DDCC00CCh, 0DDCC100h, 00014100h
                            dd 00001444h, 41000000h, 01444100h, 00014100h
                            dd 00001444h, 41000000h, 01444100h, 00014100h
                            dd 00001111h, 11000000h, 00111100h, 00011100h
                            dd 00000000h, 00000000h, 00000000h, 00000000h

    sprite_rogue32          dd 00000000h, 00001111h, 11110000h, 00000000h
                            dd 00000000h, 001EFFFFh, 0FFFFE10h, 00000000h
                            dd 00000000h, 01EFFFFFh, 0FFFFFE1h, 00000000h
                            dd 00000001h, 0EFFFFFFh, 0FFFFFE1h, 00000000h
                            dd 00000001h, 0EFFF1111h, 1111FFE1h, 00000000h
                            dd 00000001h, 0EFF13333h, 33331FFEh, 00000000h
                            dd 00000001h, 0EFF13653h, 333651FFh, 00000000h
                            dd 00000001h, 0EFF13653h, 333651FFh, 00000000h
                            dd 00000001h, 0EFF13332h, 233331FFh, 00000000h
                            dd 00000001h, 0EFF13333h, 333331FFh, 00000000h
                            dd 00000001h, 0EFF11111h, 111111FFh, 00000000h
                            dd 00000001h, 0EFFF6666h, 66666FFEh, 00000110h
                            dd 00000178h, 1EFFF666h, 66666FFEh, 0001B5B1h
                            dd 00017887h, 81EFFFF6h, 666FFFE1h, 001B5AB1h
                            dd 01788178h, 881EFFFFh, 0FFFFFE1h, 01B5AB10h
                            dd 01781788h, 881EFFFFh, 0FFFFFE1h, 1B5AB100h
                            dd 00117888h, 881EFFFFh, 0FFFFFE1h, 0B5AB100h
                            dd 00017888h, 881EFFFFh, 0FFFFFE1h, 05AB1000h
                            dd 00001111h, 111EFFFFh, 0FFFFFE1h, 00110000h
                            dd 00000000h, 01EFFFFFh, 0FFFFFE1h, 00000000h
                            dd 00000000h, 01EFFFFFh, 0FFFFFE1h, 00000000h
                            dd 00000000h, 00114444h, 44444411h, 00000000h
                            dd 00000000h, 00144441h, 14444410h, 00000000h
                            dd 00000000h, 01444100h, 00100144h, 00000000h
                            dd 00000000h, 01444100h, 00100144h, 00000000h
                            dd 00000000h, 01444100h, 00100144h, 00000000h
                            dd 00000000h, 01444100h, 00100144h, 00000000h
                            dd 00000000h, 01444100h, 00100144h, 00000000h
                            dd 00000000h, 01444100h, 00100144h, 00000000h
                            dd 00000000h, 01444100h, 00100144h, 00000000h
                            dd 00000000h, 00111100h, 00001111h, 00000000h
                            dd 00000000h, 00000000h, 00000000h, 00000000h

    hero_sprites32          dd offset sprite_warrior32, offset sprite_mage32, offset sprite_rogue32

    sprite_bigboss32        dd 00011000h, 00000000h, 00000000h, 00001100h
                            dd 001EE100h, 00000000h, 00000000h, 001EE100h
                            dd 001DD100h, 00001111h, 11110000h, 001DD100h
                            dd 001CD100h, 001DDDDDh, 0DDDDD10h, 001DC100h
                            dd 0001CD10h, 01DDDDDDh, 0DDDDDD1h, 001CD100h
                            dd 0001CC11h, 0DDDDDDDh, 0DDDDDDDh, 011CC100h
                            dd 00001CCDh, 0DDDDDDDh, 0DDDDDDDh, 0DCC1000h
                            dd 0001BCCDh, 0DDDDDDDh, 0DDDDDDDh, 0DCCB100h
                            dd 0001BCCDh, 0DD11111h, 111111DDh, 0DCCB100h
                            dd 0001BCC1h, 11667711h, 11776611h, 01CCB100h
                            dd 0001BCC1h, 66577111h, 11177566h, 01CCB100h
                            dd 0001BCC1h, 66771111h, 11117766h, 01CCB100h
                            dd 0001BCCDh, 0DDDDDDDh, 0DDDDDDDh, 0DCCB100h
                            dd 0001BCCDh, 0DDDDDDDh, 0DDDDDDDh, 0DCCB100h
                            dd 011BBCCDh, 11111111h, 11111111h, 0DCCBB11h
                            dd 1BB1BBCDh, 15577777h, 77777551h, 0DCB1BB1h
                            dd 1BCDB1BBh, 0CDD11155h, 55111DDCh, 0BB1BDCB1h
                            dd 1BCDDB1Bh, 0BCCDDDDDh, 0DDDDDCCBh, 0B1BDDCB1h
                            dd 1BCCDDB1h, 0BCCDDDDDh, 0DDDDDCCBh, 1BDDCCB1h
                            dd 01BCCDD1Bh, 0CDDDDDDh, 0DDDDDDCh, 0B1DDCCB1h
                            dd 0011BCCD1h, 0CD66666h, 666666DCh, 01DCCB11h
                            dd 0001BBCC1h, 0CD6FFFFh, 0FFFF6DCh, 01CCBB10h
                            dd 00001111h, 00CD6FFFh, 0FFFF6DCh, 00111110h
                            dd 0000001Bh, 0BCC6666h, 66666CCBh, 000B1000h
                            dd 000001BCh, 0BCCCCCCCh, 0CCCCCCCBh, 000CB100h
                            dd 00001BCCh, 0BCCC1111h, 1111CCCBh, 0CCB10000h
                            dd 0001BCCCh, 0BCC1000h, 00001CCCBh, 00CCCB10h
                            dd 0001BBBBh, 00BC1000h, 000001CCBh, 0000BBB1h
                            dd 0001BBBBh, 0000B100h, 0000001BBh, 0000BBB1h
                            dd 0001BBB1h, 00000100h, 00000001h, 0001BBB1h
                            dd 00001111h, 00000000h, 00000000h, 00111110h
                            dd 00000000h, 00000000h, 00000000h, 00000000h

    sprite_slime            dd 00000000h, 00101010h, 00000000h
                            dd 00000000h, 001E1E10h, 00000000h
                            dd 00000000h, 001E7E10h, 00000000h
                            dd 00000000h, 01111111h, 00000000h
                            dd 00000011h, 44433331h, 10000000h
                            dd 00000144h, 55433333h, 31000000h
                            dd 00001445h, 54333333h, 33100000h
                            dd 00014444h, 33333333h, 33310000h
                            dd 00144333h, 33333333h, 33331000h
                            dd 00143333h, 33333333h, 33331000h
                            dd 01433311h, 13333311h, 13333100h
                            dd 01333166h, 13333166h, 13333100h
                            dd 01333165h, 13333165h, 13333100h
                            dd 01333311h, 33333311h, 33333100h
                            dd 13333333h, 31111133h, 33333310h
                            dd 13333333h, 17777713h, 33333310h
                            dd 13333333h, 31111133h, 33333310h
                            dd 12333333h, 33333333h, 33333210h
                            dd 12233333h, 33333333h, 33332210h
                            dd 12222333h, 33333333h, 33222210h
                            dd 01222222h, 22222222h, 22222210h
                            dd 00112222h, 22222222h, 22221100h
                            dd 00001111h, 11111111h, 11110000h
                            dd 00000000h, 00000000h, 00000000h

    sprite_skel             dd 00011000h, 00000000h, 00011000h
                            dd 001AA100h, 00111100h, 001AA100h
                            dd 0019A100h, 019AA910h, 001A9100h
                            dd 00019911h, 19AAAA91h, 11991000h
                            dd 00001999h, 9AEAEA99h, 99910000h
                            dd 00001899h, 99999999h, 99810000h
                            dd 00001811h, 11888811h, 11810000h
                            dd 000011FFh, 71888817h, 0FF110000h
                            dd 00001811h, 118AA811h, 11810000h
                            dd 0000019Ah, 0A11111AAh, 91000000h
                            dd 00000019h, 0A1A1A1A9h, 10000000h
                            dd 00011111h, 11111111h, 11111000h
                            dd 0019AA91h, 89AAAA98h, 19AA9100h
                            dd 019AA981h, 18999981h, 189AA910h
                            dd 01998101h, 0A181181Ah, 10189910h
                            dd 01881001h, 91177119h, 10018810h
                            dd 00110001h, 0A181181Ah, 10001100h
                            dd 00000000h, 199EE991h, 00000000h
                            dd 00000001h, 89911998h, 10000000h
                            dd 00000019h, 0A910019Ah, 91000000h
                            dd 00000019h, 91000019h, 91000000h
                            dd 0000019Ah, 91000019h, 0A9100000h
                            dd 00001999h, 10000001h, 99910000h
                            dd 00001111h, 10000001h, 11110000h

    sprite_demon            dd 01100000h, 00000000h, 00000110h
                            dd 1EE10000h, 00000000h, 00001EE1h
                            dd 1DE10000h, 01111110h, 00001ED1h
                            dd 1CDD1001h, 1DDDDDD1h, 1001DDC1h
                            dd 01CDD11Dh, 0DDDDDDDDh, 0D11DDC10h
                            dd 001CCDDDh, 0DDDDDDDDh, 0DDDCC100h
                            dd 0001CCDDh, 11DDDD11h, 0DDCC1000h
                            dd 0001CC16h, 561DD165h, 61CC1000h
                            dd 0001CC16h, 661DD166h, 61CC1000h
                            dd 0001BCCDh, 0DDDDDDDDh, 0DCCB1000h
                            dd 0011BCCDh, 11111111h, 0DCCB1100h
                            dd 01BB1BCDh, 15777751h, 0DCB1BB10h
                            dd 1BCDB1BCh, 0D115511Dh, 0CB1BDCB1h
                            dd 1BCDDB1Bh, 0CCDDDDCCh, 0B1BDDCB1h
                            dd 1BCCDDB1h, 0CCDDDDCCh, 1BDDCCB1h
                            dd 01BCCDD1h, 0CD6FF6DCh, 1DDCCB10h
                            dd 011BCCD1h, 0CDFFFFDCh, 1DCCB110h
                            dd 0001BBC1h, 0CDD66DDCh, 1CBB1000h
                            dd 00001111h, 0BCCCCCCBh, 11110000h
                            dd 0000001Bh, 0BCC11CCBh, 0B1000000h
                            dd 000001BCh, 0CB1001BCh, 0CB100000h
                            dd 00001BCCh, 0B100001Bh, 0CCB10000h
                            dd 0001BBBBh, 10000001h, 0BBBB1000h
                            dd 00011111h, 10000001h, 11111000h

.data?
    hModTmp                 dd ?
    pUserFillRect           dd ?
    pUserWsprintfA          dd ?
    pUserGetClientRect      dd ?
    pUserSetProcessDPIAware dd ?
    pUserSetWindowTextW     dd ?
    pKerMultiByteToWideChar dd ?

    pGdiCreateFontA         dd ?
    pGdiCreateSolidBrush    dd ?
    pGdiCreateCompatibleDC  dd ?
    pGdiCreateCompatibleBmp dd ?
    pGdiSelectObject        dd ?
    pGdiDeleteObject        dd ?
    pGdiDeleteDC            dd ?
    pGdiSetBkMode           dd ?
    pGdiSetTextColor        dd ?
    pGdiTextOutW            dd ?
    pGdiBitBlt              dd ?
    pGdiStretchBlt          dd ?
    pGdiSetStretchBltMode   dd ?

    hInstance               dd ?
    hWndMain                dd ?
    hFontTitle              dd ?
    hFontSub                dd ?
    hFontUI                 dd ?
    hFontSmall              dd ?

    client_w                dd ?
    client_h                dd ?
    vp_x                    dd ?
    vp_y                    dd ?
    vp_w                    dd ?
    vp_h                    dd ?

    game_mode               dd ?
    game_state              dd ?
    hover_item              dd ?
    anim_tick               dd ?

    selected_class          dd ?
    skill_energy            dd ?
    skill_max_energy        dd ?
    skill_power             dd ?
    skill_param             dd ?
    skill_bonus_val         dd ?
    skill_gain_line         dd ?
    skill_cast_timer        dd ?
    skill_cast_class        dd ?

    hero_atk_timer          dd ?
    hero_hurt_timer         dd ?
    hero_parry_timer        dd ?

    mon_type                dd ?
    is_elite                dd ?
    is_big_boss             dd ?
    prev_was_elite          dd ?
    elite_affix             dd ?
    elite_action_cd         dd ?
    elite_vfx_timer         dd ?

    combo_count             dd ?
    combo_timer             dd ?
    enemy_telegraph         dd ?
    parry_active            dd ?
    parry_cd                dd ?
    last_dir                dd ?
    dash_flash_timer        dd ?
    slash_timer             dd ?
    board_shake_x           dd ?
    board_shake_y           dd ?

    float_timer             dd 4 dup(?)
    float_x                 dd 4 dup(?)
    float_y                 dd 4 dup(?)
    float_clr               dd 4 dup(?)
    float_buf               db 192 dup(?)

    card_types              dd 3 dup(?)
    card_rarities           dd 3 dup(?)

    board                   db 160 dup(?)
    cur_piece               dd ?
    cur_rot                 dd ?
    cur_x                   dd ?
    cur_y                   dd ?
    cur_mask                dd ?
    test_x                  dd ?
    test_y                  dd ?
    lines_cleared           dd ?
    rng_seed                dd ?

    stage                   dd ?
    player_hp               dd ?
    player_max_hp           dd ?
    player_atk              dd ?
    enemy_hp                dd ?
    enemy_max_hp            dd ?
    enemy_atk               dd ?
    enemy_cd                dd ?
    hit_flash_timer         dd ?
    gravity_timer           dd ?

    szBuffer                db 128 dup(?)
    szLine1Buf              db 64 dup(?)
    szPopupBuf              db 64 dup(?)
    wideBuf                 dw 128 dup(?)

.code
SafeFillRect PROC hdc:DWORD, pRect:DWORD, hBrush:DWORD
    push hBrush
    push pRect
    push hdc
    call pUserFillRect
    ret
SafeFillRect ENDP

SafeGetClientRect PROC hWnd:DWORD, pRect:DWORD
    push pRect
    push hWnd
    call pUserGetClientRect
    ret
SafeGetClientRect ENDP

SetWindowTitleU8 PROC USES ebx esi edi hWnd:DWORD, lpStr:DWORD
    push 128
    push offset wideBuf
    push -1
    push lpStr
    push 8
    push 65001
    call pKerMultiByteToWideChar
    test eax, eax
    jnz DoSetWinTextW

    push 128
    push offset wideBuf
    push -1
    push lpStr
    push 0
    push 0
    call pKerMultiByteToWideChar
    test eax, eax
    jz DoneSetTitle

DoSetWinTextW:
    push offset wideBuf
    push hWnd
    call pUserSetWindowTextW
DoneSetTitle:
    ret
SetWindowTitleU8 ENDP

Format1Int PROC pBuf:DWORD, pFmt:DWORD, val1:DWORD
    push val1
    push pFmt
    push pBuf
    call pUserWsprintfA
    add esp, 12
    ret
Format1Int ENDP

Format2Int PROC pBuf:DWORD, pFmt:DWORD, val1:DWORD, val2:DWORD
    push val2
    push val1
    push pFmt
    push pBuf
    call pUserWsprintfA
    add esp, 16
    ret
Format2Int ENDP

SafeCreateFontA PROC a1:DWORD,a2:DWORD,a3:DWORD,a4:DWORD,a5:DWORD,a6:DWORD,a7:DWORD,a8:DWORD,a9:DWORD,a10:DWORD,a11:DWORD,a12:DWORD,a13:DWORD,a14:DWORD
    push a14
    push a13
    push a12
    push a11
    push a10
    push a9
    push a8
    push a7
    push a6
    push a5
    push a4
    push a3
    push a2
    push a1
    call pGdiCreateFontA
    ret
SafeCreateFontA ENDP

SafeCreateSolidBrush PROC color:DWORD
    push color
    call pGdiCreateSolidBrush
    ret
SafeCreateSolidBrush ENDP

SafeCreateCompatibleDC PROC hdc:DWORD
    push hdc
    call pGdiCreateCompatibleDC
    ret
SafeCreateCompatibleDC ENDP

SafeCreateCompatibleBitmap PROC hdc:DWORD, w:DWORD, h:DWORD
    push h
    push w
    push hdc
    call pGdiCreateCompatibleBmp
    ret
SafeCreateCompatibleBitmap ENDP

SafeSelectObject PROC hdc:DWORD, obj:DWORD
    push obj
    push hdc
    call pGdiSelectObject
    ret
SafeSelectObject ENDP

SafeDeleteObject PROC obj:DWORD
    push obj
    call pGdiDeleteObject
    ret
SafeDeleteObject ENDP

SafeDeleteDC PROC hdc:DWORD
    push hdc
    call pGdiDeleteDC
    ret
SafeDeleteDC ENDP

SafeSetBkMode PROC hdc:DWORD, mode:DWORD
    push mode
    push hdc
    call pGdiSetBkMode
    ret
SafeSetBkMode ENDP

SafeSetTextColor PROC hdc:DWORD, color:DWORD
    push color
    push hdc
    call pGdiSetTextColor
    ret
SafeSetTextColor ENDP

SafeTextOutU8 PROC USES ebx esi edi hdc:DWORD, x:DWORD, y:DWORD, lpStr:DWORD
    push 128
    push offset wideBuf
    push -1
    push lpStr
    push 8
    push 65001
    call pKerMultiByteToWideChar
    test eax, eax
    jnz DoTextOutW

    push 128
    push offset wideBuf
    push -1
    push lpStr
    push 0
    push 0
    call pKerMultiByteToWideChar
    test eax, eax
    jz TextOutDone

DoTextOutW:
    dec eax
    jle TextOutDone
    push eax
    push offset wideBuf
    push y
    push x
    push hdc
    call pGdiTextOutW
TextOutDone:
    ret
SafeTextOutU8 ENDP

SafeBitBlt PROC hdc:DWORD, x:DWORD, y:DWORD, w:DWORD, h:DWORD, hdcSrc:DWORD, x1:DWORD, y1:DWORD, rop:DWORD
    push rop
    push y1
    push x1
    push hdcSrc
    push h
    push w
    push y
    push x
    push hdc
    call pGdiBitBlt
    ret
SafeBitBlt ENDP

SafeStretchBlt PROC hdc:DWORD, x:DWORD, y:DWORD, w:DWORD, h:DWORD, hdcSrc:DWORD, x1:DWORD, y1:DWORD, w1:DWORD, h1:DWORD, rop:DWORD
    push rop
    push h1
    push w1
    push y1
    push x1
    push hdcSrc
    push h
    push w
    push y
    push x
    push hdc
    call pGdiStretchBlt
    ret
SafeStretchBlt ENDP

SafeSetStretchBltMode PROC hdc:DWORD, mode:DWORD
    push mode
    push hdc
    call pGdiSetStretchBltMode
    ret
SafeSetStretchBltMode ENDP

LoadDynamicAPIs PROC USES ebx esi edi
    INVOKE LoadLibraryA, addr szKernel32
    mov hModTmp, eax
    INVOKE GetProcAddress, hModTmp, addr fnMultiByteToWideChar
    mov pKerMultiByteToWideChar, eax

    INVOKE LoadLibraryA, addr szUser32
    mov hModTmp, eax
    INVOKE GetProcAddress, hModTmp, addr fnFillRect
    mov pUserFillRect, eax
    INVOKE GetProcAddress, hModTmp, addr fnwsprintfA
    mov pUserWsprintfA, eax
    INVOKE GetProcAddress, hModTmp, addr fnGetClientRect
    mov pUserGetClientRect, eax
    INVOKE GetProcAddress, hModTmp, addr fnSetProcessDPIAware
    mov pUserSetProcessDPIAware, eax
    INVOKE GetProcAddress, hModTmp, addr fnSetWindowTextW
    mov pUserSetWindowTextW, eax

    INVOKE LoadLibraryA, addr szGdi32
    mov hModTmp, eax
    INVOKE GetProcAddress, hModTmp, addr fnCreateFontA
    mov pGdiCreateFontA, eax
    INVOKE GetProcAddress, hModTmp, addr fnCreateSolidBrush
    mov pGdiCreateSolidBrush, eax
    INVOKE GetProcAddress, hModTmp, addr fnCreateCompatibleDC
    mov pGdiCreateCompatibleDC, eax
    INVOKE GetProcAddress, hModTmp, addr fnCreateCompatibleBmp
    mov pGdiCreateCompatibleBmp, eax
    INVOKE GetProcAddress, hModTmp, addr fnSelectObject
    mov pGdiSelectObject, eax
    INVOKE GetProcAddress, hModTmp, addr fnDeleteObject
    mov pGdiDeleteObject, eax
    INVOKE GetProcAddress, hModTmp, addr fnDeleteDC
    mov pGdiDeleteDC, eax
    INVOKE GetProcAddress, hModTmp, addr fnSetBkMode
    mov pGdiSetBkMode, eax
    INVOKE GetProcAddress, hModTmp, addr fnSetTextColor
    mov pGdiSetTextColor, eax
    INVOKE GetProcAddress, hModTmp, addr fnTextOutW
    mov pGdiTextOutW, eax
    INVOKE GetProcAddress, hModTmp, addr fnBitBlt
    mov pGdiBitBlt, eax
    INVOKE GetProcAddress, hModTmp, addr fnStretchBlt
    mov pGdiStretchBlt, eax
    INVOKE GetProcAddress, hModTmp, addr fnSetStretchBltMode
    mov pGdiSetStretchBltMode, eax
    ret
LoadDynamicAPIs ENDP

UpdateViewport PROC USES ebx esi edi hWnd:DWORD
    LOCAL rc:MYRECT

    INVOKE SafeGetClientRect, hWnd, addr rc
    mov eax, rc.right
    mov ebx, rc.bottom
    cmp eax, 16
    jl FallbackViewport
    cmp ebx, 16
    jl FallbackViewport

    mov client_w, eax
    mov client_h, ebx

    mov ecx, eax
    imul ecx, WIN_H
    mov edx, ebx
    imul edx, WIN_W
    cmp ecx, edx
    jg PillarboxViewport

    mov vp_w, eax
    mov vp_x, 0
    imul eax, WIN_H
    xor edx, edx
    mov ecx, WIN_W
    div ecx
    mov vp_h, eax
    mov ecx, client_h
    sub ecx, eax
    shr ecx, 1
    mov vp_y, ecx
    ret

PillarboxViewport:
    mov vp_h, ebx
    mov vp_y, 0
    mov eax, ebx
    imul eax, WIN_W
    xor edx, edx
    mov ecx, WIN_H
    div ecx
    mov vp_w, eax
    mov ecx, client_w
    sub ecx, eax
    shr ecx, 1
    mov vp_x, ecx
    ret

FallbackViewport:
    mov client_w, WIN_W
    mov client_h, WIN_H
    mov vp_x, 0
    mov vp_y, 0
    mov vp_w, WIN_W
    mov vp_h, WIN_H
    ret
UpdateViewport ENDP

MapMouseToLogical PROC USES ecx edx
    cmp vp_w, 1
    jl MapFallback
    cmp vp_h, 1
    jl MapFallback

    sub ebx, vp_x
    imul ebx, WIN_W
    mov ecx, eax
    mov eax, ebx
    cdq
    idiv vp_w
    mov ebx, eax

    mov eax, ecx
    sub eax, vp_y
    imul eax, WIN_H
    cdq
    idiv vp_h
    ret

MapFallback:
    ret
MapMouseToLogical ENDP

start PROC
    call LoadDynamicAPIs

    cmp pUserSetProcessDPIAware, 0
    je SkipDpiAware
    call pUserSetProcessDPIAware
SkipDpiAware:

    INVOKE GetModuleHandleA, 0
    mov hInstance, eax

    INVOKE SafeCreateFontA, 58, 0, 0, 0, FW_BOLD, 0, 0, 0, CHINESEBIG5_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, CLEARTYPE_QUALITY, DEFAULT_PITCH, addr szFontName
    mov hFontTitle, eax
    INVOKE SafeCreateFontA, 32, 0, 0, 0, FW_BOLD, 0, 0, 0, CHINESEBIG5_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, CLEARTYPE_QUALITY, DEFAULT_PITCH, addr szFontName
    mov hFontSub, eax
    INVOKE SafeCreateFontA, 24, 0, 0, 0, FW_BOLD, 0, 0, 0, CHINESEBIG5_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, CLEARTYPE_QUALITY, DEFAULT_PITCH, addr szFontName
    mov hFontUI, eax
    INVOKE SafeCreateFontA, 19, 0, 0, 0, FW_NORMAL, 0, 0, 0, CHINESEBIG5_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, CLEARTYPE_QUALITY, DEFAULT_PITCH, addr szFontName
    mov hFontSmall, eax

    mov client_w, WIN_W
    mov client_h, WIN_H
    mov vp_x, 0
    mov vp_y, 0
    mov vp_w, WIN_W
    mov vp_h, WIN_H

    mov game_mode, MODE_EXPEDITION
    mov game_state, STATE_MENU
    mov hover_item, 0
    mov anim_tick, 0
    mov selected_class, CLASS_WARRIOR

    call WinMain
    INVOKE ExitProcess, eax
start ENDP

WinMain PROC USES ebx esi edi
    LOCAL wc:MYWNDCLASS
    LOCAL msg:MYMSG
    LOCAL rc:MYRECT

    mov wc.cbSize, sizeof MYWNDCLASS
    mov wc.style, CS_HREDRAW or CS_VREDRAW
    mov wc.lpfnWndProc, offset WndProc
    mov wc.cbClsExtra, 0
    mov wc.cbWndExtra, 0
    mov eax, hInstance
    mov wc.hInstance, eax

    INVOKE LoadIconA, 0, IDI_APPLICATION
    mov wc.hIcon, eax
    mov wc.hIconSm, eax
    INVOKE LoadCursorA, 0, IDC_ARROW
    mov wc.hCursor, eax
    mov wc.hbrBackground, 0
    mov wc.lpszMenuName, 0
    mov wc.lpszClassName, offset szClassName

    lea eax, wc
    INVOKE RegisterClassExA, eax

    mov rc.left, 0
    mov rc.top, 0
    mov rc.right, WIN_W
    mov rc.bottom, WIN_H
    lea eax, rc
    INVOKE AdjustWindowRect, eax, WS_OVERLAPPEDWINDOW, 0

    mov eax, rc.right
    sub eax, rc.left
    mov ebx, rc.bottom
    sub ebx, rc.top

    INVOKE CreateWindowExA, 0, addr szClassName, addr szClassName, WS_OVERLAPPEDWINDOW or WS_VISIBLE, CW_USEDEFAULT, CW_USEDEFAULT, eax, ebx, 0, 0, hInstance, 0
    mov hWndMain, eax

    INVOKE SetWindowTitleU8, hWndMain, addr szAppTitle
    INVOKE UpdateViewport, hWndMain
    INVOKE UpdateWindow, hWndMain
    INVOKE SetTimer, hWndMain, 1, 30, 0

MsgLoop:
    lea eax, msg
    INVOKE GetMessageA, eax, 0, 0, 0
    test eax, eax
    jz EndMsgLoop
    lea eax, msg
    INVOKE TranslateMessage, eax
    lea eax, msg
    INVOKE DispatchMessageA, eax
    jmp MsgLoop

EndMsgLoop:
    mov eax, msg.wParam
    ret
WinMain ENDP

WndProc PROC USES ebx esi edi hWnd:DWORD, uMsg:DWORD, wParam:DWORD, lParam:DWORD
    mov eax, uMsg
    cmp eax, WM_DESTROY
    je OnDestroy
    cmp eax, WM_SIZE
    je OnSize
    cmp eax, WM_ERASEBKGND
    je OnEraseBkgnd
    cmp eax, WM_TIMER
    je OnTimer
    cmp eax, WM_KEYDOWN
    je OnKeyDown
    cmp eax, WM_MOUSEMOVE
    je OnMouseMove
    cmp eax, WM_LBUTTONDOWN
    je OnLButtonDown
    cmp eax, WM_PAINT
    je OnPaint

    INVOKE DefWindowProcA, hWnd, uMsg, wParam, lParam
    ret

OnDestroy:
    INVOKE KillTimer, hWnd, 1
    INVOKE PostQuitMessage, 0
    xor eax, eax
    ret

OnSize:
    INVOKE UpdateViewport, hWnd
    INVOKE InvalidateRect, hWnd, 0, 0
    xor eax, eax
    ret

OnEraseBkgnd:
    mov eax, 1
    ret

OnTimer:
    call UpdateGame
    INVOKE InvalidateRect, hWnd, 0, 0
    xor eax, eax
    ret

OnMouseMove:
    mov eax, lParam
    movzx ebx, ax
    shr eax, 16
    call MapMouseToLogical
    mov hover_item, 0

    cmp game_state, STATE_MENU
    je HoverMenu
    cmp game_state, STATE_CLASS_SELECT
    je HoverCards3
    cmp game_state, STATE_UPGRADE
    je HoverCards3
    jmp MouseMoveDone

HoverMenu:
    cmp ebx, 380
    jl MouseMoveDone
    cmp ebx, 820
    jg MouseMoveDone
    cmp eax, 415
    jl MouseMoveDone
    cmp eax, 505
    jle SetHover1
    cmp eax, 525
    jl MouseMoveDone
    cmp eax, 615
    jle SetHover2
    cmp eax, 635
    jl MouseMoveDone
    cmp eax, 725
    jle SetHover3
    jmp MouseMoveDone

HoverCards3:
    cmp eax, 248
    jl MouseMoveDone
    cmp eax, 725
    jg MouseMoveDone
    cmp ebx, 128
    jl MouseMoveDone
    cmp ebx, 420
    jle SetHover1
    cmp ebx, 454
    jl MouseMoveDone
    cmp ebx, 746
    jle SetHover2
    cmp ebx, 780
    jl MouseMoveDone
    cmp ebx, 1072
    jle SetHover3
    jmp MouseMoveDone

SetHover1:
    mov hover_item, 1
    jmp MouseMoveDone
SetHover2:
    mov hover_item, 2
    jmp MouseMoveDone
SetHover3:
    mov hover_item, 3

MouseMoveDone:
    xor eax, eax
    ret

OnKeyDown:
    mov eax, wParam
    cmp game_state, STATE_MENU
    je KeyMenu
    cmp game_state, STATE_CLASS_SELECT
    je KeyClassSelect
    cmp game_state, STATE_PLAY
    je KeyPlay
    cmp game_state, STATE_PAUSED
    je KeyPaused
    cmp game_state, STATE_UPGRADE
    je KeyUpgrade
    cmp game_state, STATE_GAMEOVER
    je KeyGameOver
    cmp game_state, STATE_VICTORY
    je KeyVictory
    jmp KeyRedraw

KeyMenu:
    cmp eax, 0Dh
    je GotoExpSelect
    cmp eax, 20h
    je GotoExpSelect
    cmp eax, 'M'
    je GotoAdvSelect
    cmp eax, 1Bh
    je DoQuit
    jmp KeyRedraw
GotoExpSelect:
    mov game_mode, MODE_EXPEDITION
    mov hover_item, 0
    mov game_state, STATE_CLASS_SELECT
    jmp KeyRedraw
GotoAdvSelect:
    mov game_mode, MODE_ADVENTURE
    mov hover_item, 0
    mov game_state, STATE_CLASS_SELECT
    jmp KeyRedraw

KeyClassSelect:
    cmp eax, 1Bh
    je BackToMenu
    cmp eax, '1'
    je PickWarrior
    cmp eax, '2'
    je PickMage
    cmp eax, '3'
    je PickRogue
    jmp KeyRedraw
PickWarrior:
    mov selected_class, CLASS_WARRIOR
    call InitGame
    jmp KeyRedraw
PickMage:
    mov selected_class, CLASS_MAGE
    call InitGame
    jmp KeyRedraw
PickRogue:
    mov selected_class, CLASS_ROGUE
    call InitGame
    jmp KeyRedraw

KeyPlay:
    cmp eax, 1Bh
    je BackToMenu
    cmp eax, 'P'
    je DoPauseGame
    cmp eax, VK_PAUSE
    je DoPauseGame
    cmp eax, 25h
    je DoLeft
    cmp eax, 'A'
    je DoLeft
    cmp eax, 27h
    je DoRight
    cmp eax, 'D'
    je DoRight
    cmp eax, 28h
    je DoDown
    cmp eax, 'S'
    je DoDown
    cmp eax, 26h
    je DoRotate
    cmp eax, 'W'
    je DoRotate
    cmp eax, 20h
    je DoHardDrop
    cmp eax, 'E'
    je DoCastSkill
    cmp eax, 'F'
    je DoParry
    cmp eax, 'C'
    je DoDash
    jmp KeyRedraw
DoPauseGame:
    mov game_state, STATE_PAUSED
    jmp KeyRedraw
BackToMenu:
    mov hover_item, 0
    mov game_state, STATE_MENU
    jmp KeyRedraw
DoLeft:
    call TryMoveLeft
    jmp KeyRedraw
DoRight:
    call TryMoveRight
    jmp KeyRedraw
DoDown:
    call MoveDown
    jmp KeyRedraw
DoRotate:
    call TryRotate
    jmp KeyRedraw
DoHardDrop:
    call HardDrop
    jmp KeyRedraw
DoCastSkill:
    call CastClassSkill
    jmp KeyRedraw
DoParry:
    call TriggerParry
    jmp KeyRedraw
DoDash:
    call TryDash
    jmp KeyRedraw

KeyPaused:
    cmp eax, 'P'
    je DoResumeGame
    cmp eax, VK_PAUSE
    je DoResumeGame
    cmp eax, 0Dh
    je DoResumeGame
    cmp eax, 1Bh
    je BackToMenu
    jmp KeyRedraw
DoResumeGame:
    mov game_state, STATE_PLAY
    jmp KeyRedraw

KeyUpgrade:
    cmp eax, '1'
    je DoUpg1
    cmp eax, '2'
    je DoUpg2
    cmp eax, '3'
    je DoUpg3
    jmp KeyRedraw
DoUpg1:
    INVOKE ApplyDraftCard, 0
    jmp KeyRedraw
DoUpg2:
    INVOKE ApplyDraftCard, 1
    jmp KeyRedraw
DoUpg3:
    INVOKE ApplyDraftCard, 2
    jmp KeyRedraw

KeyGameOver:
    cmp eax, 'R'
    je DoRestart
    cmp eax, 1Bh
    je BackToMenu
    jmp KeyRedraw
KeyVictory:
    cmp eax, 'R'
    je DoRestart
    cmp eax, 1Bh
    je BackToMenu
    jmp KeyRedraw
DoRestart:
    call InitGame
    jmp KeyRedraw
DoQuit:
    INVOKE PostQuitMessage, 0

KeyRedraw:
    INVOKE InvalidateRect, hWnd, 0, 0
    xor eax, eax
    ret

OnLButtonDown:
    mov eax, lParam
    movzx ebx, ax
    shr eax, 16
    call MapMouseToLogical

    cmp game_state, STATE_MENU
    je ClickMenu
    cmp game_state, STATE_CLASS_SELECT
    je ClickClassSelect
    cmp game_state, STATE_UPGRADE
    je ClickUpgrade
    jmp LBtnDone

ClickMenu:
    cmp ebx, 380
    jl LBtnDone
    cmp ebx, 820
    jg LBtnDone
    cmp eax, 415
    jl LBtnDone
    cmp eax, 505
    jle DoMenuExpStart
    cmp eax, 525
    jl LBtnDone
    cmp eax, 615
    jle DoMenuAdvStart
    cmp eax, 635
    jl LBtnDone
    cmp eax, 725
    jle DoMenuQuit
    jmp LBtnDone
DoMenuExpStart:
    mov game_mode, MODE_EXPEDITION
    mov hover_item, 0
    mov game_state, STATE_CLASS_SELECT
    jmp ClickRedraw
DoMenuAdvStart:
    mov game_mode, MODE_ADVENTURE
    mov hover_item, 0
    mov game_state, STATE_CLASS_SELECT
    jmp ClickRedraw
DoMenuQuit:
    INVOKE PostQuitMessage, 0
    jmp LBtnDone

ClickClassSelect:
    cmp eax, 248
    jl LBtnDone
    cmp eax, 725
    jg LBtnDone
    cmp ebx, 128
    jl LBtnDone
    cmp ebx, 420
    jle ClickCls1
    cmp ebx, 454
    jl LBtnDone
    cmp ebx, 746
    jle ClickCls2
    cmp ebx, 780
    jl LBtnDone
    cmp ebx, 1072
    jle ClickCls3
    jmp LBtnDone
ClickCls1:
    mov selected_class, CLASS_WARRIOR
    call InitGame
    jmp ClickRedraw
ClickCls2:
    mov selected_class, CLASS_MAGE
    call InitGame
    jmp ClickRedraw
ClickCls3:
    mov selected_class, CLASS_ROGUE
    call InitGame
    jmp ClickRedraw

ClickUpgrade:
    cmp eax, 248
    jl LBtnDone
    cmp eax, 725
    jg LBtnDone
    cmp ebx, 128
    jl LBtnDone
    cmp ebx, 420
    jle ClickUpg1
    cmp ebx, 454
    jl LBtnDone
    cmp ebx, 746
    jle ClickUpg2
    cmp ebx, 780
    jl LBtnDone
    cmp ebx, 1072
    jle ClickUpg3
    jmp LBtnDone
ClickUpg1:
    INVOKE ApplyDraftCard, 0
    jmp ClickRedraw
ClickUpg2:
    INVOKE ApplyDraftCard, 1
    jmp ClickRedraw
ClickUpg3:
    INVOKE ApplyDraftCard, 2
ClickRedraw:
    INVOKE InvalidateRect, hWnd, 0, 0
LBtnDone:
    xor eax, eax
    ret

OnPaint:
    INVOKE RenderFrame, hWnd
    xor eax, eax
    ret
WndProc ENDP

NextRand PROC USES ebx
    mov eax, rng_seed
    imul eax, 1103515245
    add eax, 12345
    mov rng_seed, eax
    shr eax, 16
    ret
NextRand ENDP

SpawnFloatingText PROC USES ebx esi edi px:DWORD, py:DWORD, clr:DWORD, ptrText:DWORD
    xor esi, esi
FindFloatSlot:
    cmp esi, 4
    jge UseSlotZero
    cmp float_timer[esi * 4], 0
    je FoundSlot
    inc esi
    jmp FindFloatSlot
UseSlotZero:
    xor esi, esi
FoundSlot:
    mov float_timer[esi * 4], 28
    mov eax, px
    mov float_x[esi * 4], eax
    mov eax, py
    mov float_y[esi * 4], eax
    mov eax, clr
    mov float_clr[esi * 4], eax

    mov edi, esi
    imul edi, 48
    add edi, offset float_buf
    mov ebx, ptrText
    xor ecx, ecx
CopyFloatStr:
    cmp ecx, 46
    jge EndCopyFloat
    mov al, [ebx + ecx]
    mov [edi + ecx], al
    cmp al, 0
    je DoneFloatCopy
    inc ecx
    jmp CopyFloatStr
EndCopyFloat:
    mov byte ptr [edi + ecx], 0
DoneFloatCopy:
    ret
SpawnFloatingText ENDP

PushGarbageRow PROC USES ebx esi edi
    mov edx, 1
ShiftUpY:
    cmp edx, 16
    jge FillBottomGarbage
    xor edi, edi
ShiftUpX:
    cmp edi, 10
    jge NextUpY
    mov eax, edx
    imul eax, 10
    add eax, edi
    mov bl, board[eax]
    mov eax, edx
    dec eax
    imul eax, 10
    add eax, edi
    mov board[eax], bl
    inc edi
    jmp ShiftUpX
NextUpY:
    inc edx
    jmp ShiftUpY

FillBottomGarbage:
    call NextRand
    xor edx, edx
    mov ebx, 10
    div ebx

    xor edi, edi
GenGarbageCol:
    cmp edi, 10
    jge AdjustCurPieceY
    cmp edi, edx
    je MakeGarbageHole
    mov byte ptr [board + 150 + edi], 1
    jmp NextGarbageCol
MakeGarbageHole:
    mov byte ptr [board + 150 + edi], 0
NextGarbageCol:
    inc edi
    jmp GenGarbageCol

AdjustCurPieceY:
    cmp cur_y, 0
    jle DoneGarbage
    dec cur_y
DoneGarbage:
    ret
PushGarbageRow ENDP

ApplyEliteBoardEffect PROC USES ebx esi edi
    cmp is_big_boss, 0
    je CheckStandardElite

    mov elite_vfx_timer, 24
    call PushGarbageRow
    call NextRand
    xor edx, edx
    mov ebx, 5
    div ebx
    add edx, 10
    imul edx, 10
    mov ecx, edx
    call NextRand
    xor edx, edx
    mov ebx, 10
    div ebx
    add ecx, edx
    mov board[ecx], 6
    mov board_shake_x, 10
    mov board_shake_y, 8
    INVOKE SpawnFloatingText, 410, 350, 003535FFh, addr szBossRiftPopup
    ret

CheckStandardElite:
    cmp is_elite, 0
    je DoneEliteEffect

    mov elite_vfx_timer, 20
    mov eax, elite_affix
    cmp eax, 2
    je EliteBonePrison
    cmp eax, 3
    je EliteAbyssSurge

EliteAcidRain:
    xor esi, esi
AcidLoop:
    cmp esi, 4
    jge DoneAcidRain
    call NextRand
    xor edx, edx
    mov ebx, 10
    div ebx
    add edx, 6
    imul edx, 10
    mov ecx, edx
    call NextRand
    xor edx, edx
    mov ebx, 10
    div ebx
    add ecx, edx
    mov board[ecx], 0
    inc esi
    jmp AcidLoop
DoneAcidRain:
    mov board_shake_y, 5
    INVOKE SpawnFloatingText, 430, 350, 00F565D5h, addr szElitePopup1
    ret

EliteBonePrison:
    xor esi, esi
BoneLoop:
    cmp esi, 2
    jge DoneBonePrison
    call NextRand
    xor edx, edx
    mov ebx, 5
    div ebx
    add edx, 9
    imul edx, 10
    mov ecx, edx
    call NextRand
    xor edx, edx
    mov ebx, 10
    div ebx
    add ecx, edx
    cmp board[ecx], 0
    jne NextBoneIter
    mov board[ecx], 6
NextBoneIter:
    inc esi
    jmp BoneLoop
DoneBonePrison:
    mov board_shake_x, 6
    INVOKE SpawnFloatingText, 430, 350, 004545FFh, addr szElitePopup2
    ret

EliteAbyssSurge:
    call PushGarbageRow
    mov board_shake_x, 8
    mov board_shake_y, 6
    INVOKE SpawnFloatingText, 430, 350, 0020C8FFh, addr szElitePopup3

DoneEliteEffect:
    ret
ApplyEliteBoardEffect ENDP

SetupStageEnemy PROC USES ebx
    mov is_big_boss, 0
    mov is_elite, 0
    mov elite_affix, 0

    cmp game_mode, MODE_ADVENTURE
    jne SetupExpeditionEnemy

    cmp stage, 5
    je SetupBigBossStage

    mov eax, stage
    dec eax
    xor edx, edx
    mov ebx, 3
    div ebx
    inc edx
    mov mon_type, edx
    cmp stage, 3
    jl SetAdvNormalStats
    mov is_elite, 1
    mov elite_affix, edx
    mov elite_action_cd, 2

SetAdvNormalStats:
    mov eax, stage
    imul eax, 55
    add eax, 45
    cmp is_elite, 0
    je StoreAdvHp
    add eax, 80
StoreAdvHp:
    mov enemy_max_hp, eax
    mov enemy_hp, eax

    mov eax, stage
    imul eax, 5
    add eax, 5
    cmp is_elite, 0
    je StoreAdvAtk
    add eax, 4
StoreAdvAtk:
    mov enemy_atk, eax
    ret

SetupBigBossStage:
    mov mon_type, 3
    mov is_big_boss, 1
    mov is_elite, 1
    mov elite_affix, 3
    mov elite_action_cd, 2
    mov enemy_max_hp, 520
    mov enemy_hp, 520
    mov enemy_atk, 22
    ret

SetupExpeditionEnemy:
    mov eax, stage
    dec eax
    xor edx, edx
    mov ebx, 3
    div ebx
    inc edx
    mov mon_type, edx

    cmp stage, 3
    jl RollEliteDone
    cmp prev_was_elite, 0
    jne RollEliteDone

    call NextRand
    xor edx, edx
    mov ebx, 100
    div ebx
    cmp edx, 20
    jge RollEliteDone

    mov is_elite, 1
    mov eax, mon_type
    mov elite_affix, eax
    mov elite_action_cd, 3

RollEliteDone:
    mov eax, is_elite
    mov prev_was_elite, eax

    mov eax, stage
    imul eax, 42
    add eax, 25
    cmp is_elite, 0
    je StoreEnemyHp
    imul eax, 145
    xor edx, edx
    mov ebx, 100
    div ebx
StoreEnemyHp:
    mov enemy_max_hp, eax
    mov enemy_hp, eax

    mov eax, stage
    imul eax, 4
    add eax, 4
    cmp is_elite, 0
    je StoreEnemyAtk
    add eax, 4
StoreEnemyAtk:
    mov enemy_atk, eax
    ret
SetupStageEnemy ENDP

InitGame PROC USES ebx esi edi
    INVOKE GetTickCount
    mov rng_seed, eax
    mov game_state, STATE_PLAY
    mov hover_item, 0
    mov stage, 1
    mov prev_was_elite, 0
    mov is_big_boss, 0
    mov skill_energy, 40
    mov skill_gain_line, 25
    mov skill_bonus_val, 0
    mov skill_cast_timer, 0
    mov skill_cast_class, 0
    mov elite_vfx_timer, 0

    mov hero_atk_timer, 0
    mov hero_hurt_timer, 0
    mov hero_parry_timer, 0

    mov combo_count, 0
    mov combo_timer, 0
    mov enemy_telegraph, 0
    mov parry_active, 0
    mov parry_cd, 0
    mov last_dir, 1
    mov dash_flash_timer, 0
    mov slash_timer, 0
    mov board_shake_x, 0
    mov board_shake_y, 0

    xor esi, esi
ClearFloatLoop:
    cmp esi, 4
    jge InitClassStats
    mov float_timer[esi * 4], 0
    inc esi
    jmp ClearFloatLoop

InitClassStats:
    mov eax, selected_class
    cmp eax, CLASS_MAGE
    je InitMage
    cmp eax, CLASS_ROGUE
    je InitRogue

InitWarrior:
    mov player_hp, 120
    mov player_max_hp, 120
    mov player_atk, 12
    mov skill_max_energy, 100
    mov skill_power, 3
    mov skill_param, 2
    jmp InitCommon

InitMage:
    mov player_hp, 85
    mov player_max_hp, 85
    mov player_atk, 15
    mov skill_max_energy, 100
    mov skill_power, 4
    mov skill_param, 2
    jmp InitCommon

InitRogue:
    mov player_hp, 95
    mov player_max_hp, 95
    mov player_atk, 14
    mov skill_max_energy, 80
    mov skill_power, 3
    mov skill_param, 14

InitCommon:
    call SetupStageEnemy
    mov enemy_cd, 4
    mov hit_flash_timer, 0
    mov gravity_timer, 0
    call ClearBoard
    call SpawnPiece
    ret
InitGame ENDP

ClearBoard PROC USES edi
    mov edi, offset board
    mov ecx, 160
    xor al, al
    rep stosb
    ret
ClearBoard ENDP

AddSkillEnergy PROC USES ebx amount:DWORD
    mov eax, skill_energy
    add eax, amount
    mov ebx, skill_max_energy
    cmp eax, ebx
    jle StoreEnergy
    mov eax, ebx
StoreEnergy:
    mov skill_energy, eax
    ret
AddSkillEnergy ENDP

TriggerParry PROC USES ebx
    cmp parry_cd, 0
    jg ParryNotReady
    mov parry_active, 14
    mov parry_cd, 40
ParryNotReady:
    ret
TriggerParry ENDP

CheckEnemyDefeatedState PROC USES ebx
    cmp enemy_hp, 0
    jg EnemyStillAlive
    mov enemy_hp, 0

    cmp game_mode, MODE_ADVENTURE
    jne GoUpgradeScreen
    cmp is_big_boss, 0
    je GoUpgradeScreen

    mov game_state, STATE_VICTORY
    ret

GoUpgradeScreen:
    call RollUpgradeCards
    mov hover_item, 0
    mov game_state, STATE_UPGRADE

EnemyStillAlive:
    ret
CheckEnemyDefeatedState ENDP

CastClassSkill PROC USES ebx esi edi
    mov eax, skill_energy
    cmp eax, skill_max_energy
    jl SkillNotReady

    mov skill_energy, 0
    mov hit_flash_timer, 14
    mov slash_timer, 14
    mov hero_atk_timer, 18
    mov skill_cast_timer, 30
    mov eax, selected_class
    mov skill_cast_class, eax

    cmp eax, CLASS_MAGE
    je CastMage
    cmp eax, CLASS_ROGUE
    je CastRogue

CastWarrior:
    mov board_shake_x, 12
    mov board_shake_y, 10
    mov eax, player_atk
    imul eax, skill_power
    sub enemy_hp, eax
    INVOKE Format1Int, addr szPopupBuf, addr szDmgPopupFmt, eax
    INVOKE SpawnFloatingText, 940, 225, 0035E8FFh, addr szPopupBuf

    mov eax, skill_bonus_val
    add player_hp, eax
    mov ebx, player_max_hp
    cmp player_hp, ebx
    jle WarSmash
    mov player_hp, ebx

WarSmash:
    mov ecx, skill_param
SmashLoop:
    cmp ecx, 0
    jle CastDone
    push ecx
    mov edx, 15
WarShiftY:
    cmp edx, 0
    jle WarClearTop
    xor edi, edi
WarShiftX:
    cmp edi, 10
    jge WarNextY
    mov eax, edx
    dec eax
    imul eax, 10
    add eax, edi
    mov bl, board[eax]
    mov eax, edx
    imul eax, 10
    add eax, edi
    mov board[eax], bl
    inc edi
    jmp WarShiftX
WarNextY:
    dec edx
    jmp WarShiftY
WarClearTop:
    xor edi, edi
WarTopX:
    cmp edi, 10
    jge WarNextRowCount
    mov board[edi], 0
    inc edi
    jmp WarTopX
WarNextRowCount:
    pop ecx
    dec ecx
    jmp SmashLoop

CastMage:
    mov board_shake_y, 8
    mov eax, player_atk
    imul eax, skill_power
    sub enemy_hp, eax
    INVOKE Format1Int, addr szPopupBuf, addr szDmgPopupFmt, eax
    INVOKE SpawnFloatingText, 940, 225, 00F5D820h, addr szPopupBuf

    mov eax, skill_param
    add enemy_cd, eax
    mov enemy_telegraph, 0

    xor edi, edi
MagTopLoop:
    cmp edi, 20
    jge MagSetPiece
    mov board[edi], 0
    inc edi
    jmp MagTopLoop
MagSetPiece:
    mov cur_piece, 0
    mov cur_rot, 0
    mov cur_x, 3
    mov cur_y, 0
    jmp CastDone

CastRogue:
    mov board_shake_x, 8
    mov eax, player_atk
    imul eax, skill_power
    sub enemy_hp, eax
    INVOKE Format1Int, addr szPopupBuf, addr szDmgPopupFmt, eax
    INVOKE SpawnFloatingText, 940, 225, 0065F575h, addr szPopupBuf

    mov eax, skill_param
    add player_hp, eax
    mov ebx, player_max_hp
    cmp player_hp, ebx
    jle RogCleanTop
    mov player_hp, ebx

RogCleanTop:
    xor edi, edi
RogTopLoop:
    cmp edi, 40
    jge CastDone
    mov board[edi], 0
    inc edi
    jmp RogTopLoop

CastDone:
    call CheckEnemyDefeatedState

SkillNotReady:
    ret
CastClassSkill ENDP

RollRarity PROC USES ebx
    call NextRand
    xor edx, edx
    mov ebx, 100
    div ebx
    cmp edx, 45
    jl Rarity0
    cmp edx, 75
    jl Rarity1
    cmp edx, 93
    jl Rarity2
    mov eax, 3
    jmp ClampEliteRarity
Rarity0:
    xor eax, eax
    jmp ClampEliteRarity
Rarity1:
    mov eax, 1
    jmp ClampEliteRarity
Rarity2:
    mov eax, 2
ClampEliteRarity:
    cmp is_elite, 0
    je DoneRollRarity
    cmp eax, 1
    jge DoneRollRarity
    mov eax, 1
DoneRollRarity:
    ret
RollRarity ENDP

RollUpgradeCards PROC USES ebx
    call NextRand
    xor edx, edx
    mov ebx, 7
    div ebx
    mov card_types[0], edx

    call NextRand
    xor edx, edx
    mov ebx, 3
    div ebx
    inc edx
    add edx, card_types[0]
    mov eax, edx
    xor edx, edx
    mov ebx, 7
    div ebx
    mov card_types[4], edx

    call NextRand
    xor edx, edx
    mov ebx, 3
    div ebx
    inc edx
    add edx, card_types[4]
    mov eax, edx
    xor edx, edx
    mov ebx, 7
    div ebx
    mov card_types[8], edx

    call RollRarity
    mov card_rarities[0], eax
    call RollRarity
    mov card_rarities[4], eax
    call RollRarity
    mov card_rarities[8], eax
    ret
RollUpgradeCards ENDP

ApplyDraftCard PROC USES ebx esi edi slotIdx:DWORD
    mov ebx, slotIdx
    mov eax, card_types[ebx * 4]
    mov ecx, card_rarities[ebx * 4]

    cmp eax, 0
    je UpgType0
    cmp eax, 1
    je UpgType1
    cmp eax, 2
    je UpgType2
    cmp eax, 3
    je UpgType3
    cmp eax, 4
    je UpgType4
    cmp eax, 5
    je UpgType5
    jmp UpgType6

UpgType0:
    mov edx, val_tbl_atk[ecx * 4]
    add player_atk, edx
    jmp FinishDraft

UpgType1:
    mov edx, val_tbl_hp[ecx * 4]
    add player_max_hp, edx
    add player_hp, edx
    jmp FinishDraft

UpgType2:
    mov edx, val_tbl_time_hp[ecx * 4]
    add player_hp, edx
    mov eax, player_max_hp
    cmp player_hp, eax
    jle Upg2Cd
    mov player_hp, eax
Upg2Cd:
    mov edx, val_tbl_time_cd[ecx * 4]
    add enemy_cd, edx
    jmp FinishDraft

UpgType3:
    mov edx, val_tbl_bat[ecx * 4]
    sub skill_max_energy, edx
    cmp skill_max_energy, 30
    jge Upg3Boost
    mov skill_max_energy, 30
Upg3Boost:
    INVOKE AddSkillEnergy, 30
    jmp FinishDraft

UpgType4:
    mov edx, val_tbl_pow[ecx * 4]
    add skill_power, edx
    jmp FinishDraft

UpgType5:
    mov eax, selected_class
    cmp eax, CLASS_MAGE
    je Upg5Mage
    cmp eax, CLASS_ROGUE
    je Upg5Rogue
    mov edx, val_tbl_mas_war[ecx * 4]
    add skill_param, edx
    add skill_bonus_val, 10
    jmp FinishDraft
Upg5Mage:
    mov edx, val_tbl_mas_mag[ecx * 4]
    add skill_param, edx
    add player_atk, 4
    jmp FinishDraft
Upg5Rogue:
    mov edx, val_tbl_mas_rog[ecx * 4]
    add skill_param, edx
    add player_atk, 4
    jmp FinishDraft

UpgType6:
    mov edx, val_tbl_chg[ecx * 4]
    add skill_gain_line, edx
    mov eax, skill_max_energy
    mov skill_energy, eax

FinishDraft:
    call StartNextStage
    ret
ApplyDraftCard ENDP

UpdateGame PROC USES ebx esi edi
    cmp game_state, STATE_PAUSED
    je UpdateDone

    inc anim_tick
    cmp hit_flash_timer, 0
    jle DecCastTimer
    dec hit_flash_timer
DecCastTimer:
    cmp skill_cast_timer, 0
    jle DecHeroAtkTimer
    dec skill_cast_timer
DecHeroAtkTimer:
    cmp hero_atk_timer, 0
    jle DecHeroHurtTimer
    dec hero_atk_timer
DecHeroHurtTimer:
    cmp hero_hurt_timer, 0
    jle DecHeroParryTimer
    dec hero_hurt_timer
DecHeroParryTimer:
    cmp hero_parry_timer, 0
    jle DecEliteVfxTimer
    dec hero_parry_timer
DecEliteVfxTimer:
    cmp elite_vfx_timer, 0
    jle DecSlashTimer
    dec elite_vfx_timer
DecSlashTimer:
    cmp slash_timer, 0
    jle DecDashTimer
    dec slash_timer
DecDashTimer:
    cmp dash_flash_timer, 0
    jle DecShakeTimer
    dec dash_flash_timer
DecShakeTimer:
    cmp board_shake_x, 0
    jle DecShakeY
    dec board_shake_x
DecShakeY:
    cmp board_shake_y, 0
    jle UpdateFloats
    dec board_shake_y

UpdateFloats:
    xor esi, esi
FloatLoop:
    cmp esi, 4
    jge CheckPlayState
    cmp float_timer[esi * 4], 0
    jle NextFloat
    dec float_timer[esi * 4]
    dec float_y[esi * 4]
NextFloat:
    inc esi
    jmp FloatLoop

CheckPlayState:
    cmp game_state, STATE_PLAY
    jne UpdateDone

    cmp parry_active, 0
    jle DecParryCd
    dec parry_active
DecParryCd:
    cmp parry_cd, 0
    jle DecComboTimer
    dec parry_cd
DecComboTimer:
    cmp combo_timer, 0
    jle CheckEnemyTelegraph
    dec combo_timer
    cmp combo_timer, 0
    jg CheckEnemyTelegraph
    mov combo_count, 0

CheckEnemyTelegraph:
    cmp enemy_telegraph, 0
    jle CheckVictoryDeath
    dec enemy_telegraph
    cmp enemy_telegraph, 0
    jg CheckVictoryDeath

    mov enemy_cd, 4
    cmp parry_active, 6
    jge DoPerfectParry
    cmp parry_active, 0
    jg DoNormalGuard

    mov eax, enemy_atk
    cmp is_big_boss, 0
    je ApplyNormalEnemyHit
    mov ebx, enemy_max_hp
    shr ebx, 1
    cmp enemy_hp, ebx
    jg ApplyNormalEnemyHit
    add eax, 5
ApplyNormalEnemyHit:
    sub player_hp, eax
    mov hero_hurt_timer, 16
    mov board_shake_x, 10
    call PushGarbageRow
    INVOKE SpawnFloatingText, 90, 200, 004545FFh, addr szHitPopup
    jmp CheckVictoryDeath

DoPerfectParry:
    mov eax, player_atk
    shl eax, 1
    cmp is_big_boss, 0
    je ApplyParryDmg
    add eax, player_atk
ApplyParryDmg:
    sub enemy_hp, eax
    INVOKE AddSkillEnergy, 30
    mov hit_flash_timer, 12
    mov slash_timer, 12
    mov hero_parry_timer, 20
    mov parry_active, 0
    mov board_shake_x, 6
    INVOKE SpawnFloatingText, 90, 195, 0035E8FFh, addr szParryPopup
    jmp CheckVictoryDeath

DoNormalGuard:
    mov eax, enemy_atk
    xor edx, edx
    mov ebx, 3
    div ebx
    cmp eax, 1
    jge ApplyGuardDmg
    mov eax, 1
ApplyGuardDmg:
    sub player_hp, eax
    mov hero_hurt_timer, 10
    INVOKE AddSkillEnergy, 15
    INVOKE SpawnFloatingText, 90, 200, 00F0D540h, addr szGuardPopup

CheckVictoryDeath:
    cmp player_hp, 0
    jle TriggerGameOver
    cmp enemy_hp, 0
    jle TriggerEnemyDefeated

    inc gravity_timer
    mov eax, 14
    cmp is_elite, 0
    je CheckBossGravity
    mov eax, 10
CheckBossGravity:
    cmp is_big_boss, 0
    je CheckGravityLimit
    mov eax, 8
CheckGravityLimit:
    cmp gravity_timer, eax
    jl UpdateDone
    mov gravity_timer, 0
    call MoveDown
    jmp UpdateDone

TriggerGameOver:
    mov player_hp, 0
    mov game_state, STATE_GAMEOVER
    jmp UpdateDone

TriggerEnemyDefeated:
    call CheckEnemyDefeatedState

UpdateDone:
    ret
UpdateGame ENDP

SpawnPiece PROC USES ebx
    call NextRand
    xor edx, edx
    mov ebx, 7
    div ebx
    mov cur_piece, edx
    mov cur_rot, 0
    cmp elite_affix, 2
    jne SetSpawnPos
    call NextRand
    and eax, 3
    mov cur_rot, eax
SetSpawnPos:
    mov cur_x, 3
    mov cur_y, 0
    mov eax, cur_x
    mov ebx, cur_y
    mov ecx, cur_rot
    call CheckCollision
    cmp eax, 0
    je SpawnOk
    sub player_hp, 25
    mov hero_hurt_timer, 16
    call ClearBoard
SpawnOk:
    ret
SpawnPiece ENDP

TryMoveLeft PROC USES ebx
    mov last_dir, -1
    mov eax, cur_x
    dec eax
    mov ebx, cur_y
    mov ecx, cur_rot
    call CheckCollision
    cmp eax, 0
    jne DoneLeft
    dec cur_x
DoneLeft:
    ret
TryMoveLeft ENDP

TryMoveRight PROC USES ebx
    mov last_dir, 1
    mov eax, cur_x
    inc eax
    mov ebx, cur_y
    mov ecx, cur_rot
    call CheckCollision
    cmp eax, 0
    jne DoneRight
    inc cur_x
DoneRight:
    ret
TryMoveRight ENDP

TryDash PROC USES ebx esi
    xor esi, esi
DashStepLoop:
    cmp esi, 3
    jge DoneDash
    mov eax, cur_x
    add eax, last_dir
    mov ebx, cur_y
    mov ecx, cur_rot
    call CheckCollision
    cmp eax, 0
    jne DoneDash
    mov eax, last_dir
    add cur_x, eax
    inc esi
    jmp DashStepLoop
DoneDash:
    cmp esi, 0
    je NoDashMoved
    mov dash_flash_timer, 6
    INVOKE AddSkillEnergy, 4
NoDashMoved:
    ret
TryDash ENDP

TryRotate PROC USES ebx
    mov eax, cur_x
    mov ebx, cur_y
    mov ecx, cur_rot
    inc ecx
    and ecx, 3
    call CheckCollision
    cmp eax, 0
    jne DoneRot
    mov eax, cur_rot
    inc eax
    and eax, 3
    mov cur_rot, eax
DoneRot:
    ret
TryRotate ENDP

HardDrop PROC USES ebx esi
    mov esi, cur_y
HardLoop:
    mov eax, cur_x
    mov ebx, cur_y
    inc ebx
    mov ecx, cur_rot
    call CheckCollision
    cmp eax, 0
    jne HitBottom
    inc cur_y
    jmp HardLoop
HitBottom:
    mov eax, cur_y
    sub eax, esi
    cmp eax, 4
    jl DoLockAfterHard
    shl eax, 1
    sub enemy_hp, eax
    mov board_shake_y, 6
    mov hit_flash_timer, 5
    mov hero_atk_timer, 12
    INVOKE SpawnFloatingText, 920, 290, 0045D5FFh, addr szSlamPopup
DoLockAfterHard:
    call MoveDown
    ret
HardDrop ENDP

MoveDown PROC USES ebx
    mov eax, cur_x
    mov ebx, cur_y
    inc ebx
    mov ecx, cur_rot
    call CheckCollision
    cmp eax, 0
    jne LockPiece
    inc cur_y
    ret
LockPiece:
    call MergePiece
    INVOKE AddSkillEnergy, 15
    call ClearLinesAndAttack
    cmp enemy_hp, 0
    jle SkipEnemyTurn

    cmp is_elite, 0
    je NormalEnemyCdTick
    dec elite_action_cd
    cmp elite_action_cd, 0
    jg NormalEnemyCdTick
    mov eax, 3
    cmp is_big_boss, 0
    je StoreEliteCdReset
    mov eax, 2
StoreEliteCdReset:
    mov elite_action_cd, eax
    call ApplyEliteBoardEffect

NormalEnemyCdTick:
    cmp enemy_telegraph, 0
    jg SkipEnemyTurn
    dec enemy_cd
    cmp enemy_cd, 0
    jg SkipEnemyTurn
    mov eax, 45
    cmp is_big_boss, 0
    je StoreTelegraphTicks
    mov eax, 36
StoreTelegraphTicks:
    mov enemy_telegraph, eax
SkipEnemyTurn:
    call SpawnPiece
    ret
MoveDown ENDP

ClearLinesAndAttack PROC USES ebx esi edi
    mov lines_cleared, 0
    mov esi, 15
RowLoop:
    cmp esi, 0
    jl CalcDmg
    xor edi, edi
    mov ecx, 1
ColLoop:
    cmp edi, 10
    jge CheckFull
    mov eax, esi
    imul eax, 10
    add eax, edi
    cmp board[eax], 0
    jne NextCol
    xor ecx, ecx
NextCol:
    inc edi
    jmp ColLoop
CheckFull:
    cmp ecx, 0
    je NextRow
    inc lines_cleared
    mov edx, esi
ShiftDown:
    cmp edx, 0
    jle ClearTop
    xor edi, edi
ShiftCol:
    cmp edi, 10
    jge ShiftNextRow
    mov eax, edx
    dec eax
    imul eax, 10
    add eax, edi
    mov bl, board[eax]
    mov eax, edx
    imul eax, 10
    add eax, edi
    mov board[eax], bl
    inc edi
    jmp ShiftCol
ShiftNextRow:
    dec edx
    jmp ShiftDown
ClearTop:
    xor edi, edi
TopCol:
    cmp edi, 10
    jge RowLoop
    mov board[edi], 0
    inc edi
    jmp TopCol
NextRow:
    dec esi
    jmp RowLoop
CalcDmg:
    mov ebx, lines_cleared
    cmp ebx, 0
    jle DmgDone
    cmp ebx, 4
    jle MultIndexOk
    mov ebx, 4
MultIndexOk:
    inc combo_count
    mov combo_timer, 220

    mov eax, ebx
    imul eax, skill_gain_line
    INVOKE AddSkillEnergy, eax

    mov eax, dmg_mult[ebx * 4]
    imul eax, player_atk

    mov ecx, combo_count
    dec ecx
    imul ecx, 25
    add ecx, 100
    imul eax, ecx
    xor edx, edx
    mov ecx, 100
    div ecx

    sub enemy_hp, eax
    mov hit_flash_timer, 9
    mov slash_timer, 9
    mov hero_atk_timer, 15
    INVOKE Format1Int, addr szPopupBuf, addr szDmgPopupFmt, eax
    INVOKE SpawnFloatingText, 945, 245, 0055E5FFh, addr szPopupBuf
DmgDone:
    ret
ClearLinesAndAttack ENDP

CheckCollision PROC USES ebx esi edi
    mov test_x, eax
    mov test_y, ebx
    mov eax, cur_piece
    shl eax, 2
    add eax, ecx
    movzx edx, tetrominoes[eax * 2]
    mov cur_mask, edx
    xor esi, esi
ChkLoop:
    cmp esi, 16
    jge NoHit
    mov ecx, 15
    sub ecx, esi
    mov edx, cur_mask
    bt edx, ecx
    jnc ChkNext
    mov eax, esi
    and eax, 3
    add eax, test_x
    mov ebx, esi
    shr ebx, 2
    add ebx, test_y
    cmp eax, 0
    jl Hit
    cmp eax, 10
    jge Hit
    cmp ebx, 16
    jge Hit
    cmp ebx, 0
    jl ChkNext
    imul ebx, 10
    add ebx, eax
    cmp board[ebx], 0
    jne Hit
ChkNext:
    inc esi
    jmp ChkLoop
Hit:
    mov eax, 1
    ret
NoHit:
    xor eax, eax
    ret
CheckCollision ENDP

MergePiece PROC USES ebx esi
    mov eax, cur_piece
    shl eax, 2
    add eax, cur_rot
    movzx edx, tetrominoes[eax * 2]
    mov cur_mask, edx
    xor esi, esi
MrgLoop:
    cmp esi, 16
    jge MrgDone
    mov ecx, 15
    sub ecx, esi
    mov edx, cur_mask
    bt edx, ecx
    jnc MrgNext
    mov eax, esi
    and eax, 3
    add eax, cur_x
    mov ebx, esi
    shr ebx, 2
    add ebx, cur_y
    cmp ebx, 0
    jl MrgNext
    imul ebx, 10
    add ebx, eax
    mov edx, cur_piece
    inc dl
    mov board[ebx], dl
MrgNext:
    inc esi
    jmp MrgLoop
MrgDone:
    ret
MergePiece ENDP

StartNextStage PROC
    inc stage
    call SetupStageEnemy
    mov enemy_cd, 4
    mov enemy_telegraph, 0
    mov elite_vfx_timer, 0
    mov hero_atk_timer, 0
    mov hero_hurt_timer, 0
    mov hero_parry_timer, 0
    mov hover_item, 0
    call ClearBoard
    call SpawnPiece
    mov game_state, STATE_PLAY
    ret
StartNextStage ENDP

DrawBevelBlock PROC USES ebx esi edi memDC:DWORD, px:DWORD, py:DWORD, pieceIdx:DWORD
    LOCAL rc:MYRECT
    LOCAL hBrush:DWORD
    LOCAL clrMain:DWORD
    LOCAL clrDark:DWORD
    LOCAL clrLight:DWORD

    mov eax, pieceIdx
    mov ecx, piece_colors[eax * 4]
    mov clrMain, ecx
    mov ecx, piece_dark_colors[eax * 4]
    mov clrDark, ecx
    mov ecx, piece_light_colors[eax * 4]
    mov clrLight, ecx

    mov eax, px
    mov rc.left, eax
    add eax, CELL_SIZE
    mov rc.right, eax
    mov eax, py
    mov rc.top, eax
    add eax, CELL_SIZE
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 000D0A0Eh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, px
    add eax, 2
    mov rc.left, eax
    mov eax, px
    add eax, CELL_SIZE - 2
    mov rc.right, eax
    mov eax, py
    add eax, 2
    mov rc.top, eax
    mov eax, py
    add eax, CELL_SIZE - 2
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, clrDark
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, px
    add eax, 2
    mov rc.left, eax
    mov eax, px
    add eax, CELL_SIZE - 6
    mov rc.right, eax
    mov eax, py
    add eax, 2
    mov rc.top, eax
    mov eax, py
    add eax, CELL_SIZE - 6
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, clrLight
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, px
    add eax, 5
    mov rc.left, eax
    mov eax, px
    add eax, CELL_SIZE - 6
    mov rc.right, eax
    mov eax, py
    add eax, 5
    mov rc.top, eax
    mov eax, py
    add eax, CELL_SIZE - 6
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, clrMain
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, px
    add eax, 7
    mov rc.left, eax
    mov eax, px
    add eax, 22
    mov rc.right, eax
    mov eax, py
    add eax, 7
    mov rc.top, eax
    mov eax, py
    add eax, 11
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 00FFFFFFh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    ret
DrawBevelBlock ENDP

DrawGhostBlock PROC USES ebx esi edi memDC:DWORD, px:DWORD, py:DWORD, pieceIdx:DWORD
    LOCAL rc:MYRECT
    LOCAL hBrush:DWORD
    LOCAL clrEdge:DWORD

    mov eax, pieceIdx
    mov ecx, piece_colors[eax * 4]
    mov clrEdge, ecx

    INVOKE SafeCreateSolidBrush, clrEdge
    mov hBrush, eax

    mov eax, px
    add eax, 3
    mov rc.left, eax
    add eax, CELL_SIZE - 6
    mov rc.right, eax
    mov eax, py
    add eax, 3
    mov rc.top, eax
    add eax, 2
    mov rc.bottom, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush

    mov eax, py
    add eax, CELL_SIZE - 5
    mov rc.top, eax
    add eax, 2
    mov rc.bottom, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush

    mov eax, px
    add eax, 3
    mov rc.left, eax
    add eax, 2
    mov rc.right, eax
    mov eax, py
    add eax, 3
    mov rc.top, eax
    add eax, CELL_SIZE - 6
    mov rc.bottom, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush

    mov eax, px
    add eax, CELL_SIZE - 5
    mov rc.left, eax
    add eax, 2
    mov rc.right, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush

    INVOKE SafeDeleteObject, hBrush
    ret
DrawGhostBlock ENDP

DrawHeroSprite32 PROC USES ebx esi edi memDC:DWORD, baseX:DWORD, baseY:DWORD, pixSize:DWORD, classId:DWORD
    LOCAL rc:MYRECT
    LOCAL hBrush:DWORD
    LOCAL ptrSprite:DWORD
    LOCAL row:DWORD
    LOCAL col:DWORD
    LOCAL palIdx:DWORD
    LOCAL drawClr:DWORD

    mov eax, classId
    mov esi, hero_sprites32[eax * 4]
    mov ptrSprite, esi

    mov row, 0
Hero32RowLoop:
    cmp row, 32
    jge DoneHero32Sprite

    mov eax, row
    imul eax, pixSize
    add eax, baseY
    mov rc.top, eax
    add eax, pixSize
    mov rc.bottom, eax

    mov col, 0
Hero32ColLoop:
    cmp col, 32
    jge NextHero32Row

    mov eax, col
    shr eax, 3
    mov ebx, row
    shl ebx, 2
    add ebx, eax
    mov esi, ptrSprite
    mov edx, [esi + ebx * 4]

    mov eax, col
    and eax, 7
    mov ecx, 7
    sub ecx, eax
    shl ecx, 2
    shr edx, cl
    and edx, 0Fh
    mov palIdx, edx

    cmp palIdx, 0
    je SkipHero32Pix

    mov eax, palIdx
    mov ebx, hero_palette[eax * 4]
    mov drawClr, ebx

    cmp palIdx, 1
    je RenderHero32Pix

    cmp hero_hurt_timer, 0
    jle CheckHero32ParryTint
    test hero_hurt_timer, 1
    jz Hero32HurtRed
    mov drawClr, 00FFFFFFh
    jmp RenderHero32Pix
Hero32HurtRed:
    mov drawClr, 003030FFh
    jmp RenderHero32Pix

CheckHero32ParryTint:
    cmp hero_parry_timer, 0
    jle RenderHero32Pix
    test hero_parry_timer, 2
    jz RenderHero32Pix
    mov drawClr, 0045E8FFh

RenderHero32Pix:
    mov eax, col
    imul eax, pixSize
    add eax, baseX
    mov rc.left, eax
    add eax, pixSize
    mov rc.right, eax

    INVOKE SafeCreateSolidBrush, drawClr
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

SkipHero32Pix:
    inc col
    jmp Hero32ColLoop
NextHero32Row:
    inc row
    jmp Hero32RowLoop
DoneHero32Sprite:
    ret
DrawHeroSprite32 ENDP

DrawBigBossSprite32 PROC USES ebx esi edi memDC:DWORD, baseX:DWORD, baseY:DWORD, pixSize:DWORD
    LOCAL rc:MYRECT
    LOCAL hBrush:DWORD
    LOCAL row:DWORD
    LOCAL col:DWORD
    LOCAL palIdx:DWORD
    LOCAL drawClr:DWORD

    mov row, 0
Boss32RowLoop:
    cmp row, 32
    jge DoneBoss32Sprite

    mov eax, row
    imul eax, pixSize
    add eax, baseY
    mov rc.top, eax
    add eax, pixSize
    mov rc.bottom, eax

    mov col, 0
Boss32ColLoop:
    cmp col, 32
    jge NextBoss32Row

    mov eax, col
    shr eax, 3
    mov ebx, row
    shl ebx, 2
    add ebx, eax
    mov esi, offset sprite_bigboss32
    mov edx, [esi + ebx * 4]

    mov eax, col
    and eax, 7
    mov ecx, 7
    sub ecx, eax
    shl ecx, 2
    shr edx, cl
    and edx, 0Fh
    mov palIdx, edx

    cmp palIdx, 0
    je SkipBoss32Pix

    mov eax, palIdx
    mov ebx, monster_palette[eax * 4]
    mov drawClr, ebx

    cmp palIdx, 1
    je RenderBoss32Pix

    cmp hit_flash_timer, 0
    jle RenderBoss32Pix
    test hit_flash_timer, 1
    jz Boss32FlashRed
    mov drawClr, 00FFFFFFh
    jmp RenderBoss32Pix
Boss32FlashRed:
    mov drawClr, 003535FFh

RenderBoss32Pix:
    mov eax, col
    imul eax, pixSize
    add eax, baseX
    mov rc.left, eax
    add eax, pixSize
    mov rc.right, eax

    INVOKE SafeCreateSolidBrush, drawClr
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

SkipBoss32Pix:
    inc col
    jmp Boss32ColLoop
NextBoss32Row:
    inc row
    jmp Boss32RowLoop
DoneBoss32Sprite:
    ret
DrawBigBossSprite32 ENDP

RenderHeroVFX PROC USES ebx esi edi memDC:DWORD, heroX:DWORD, heroY:DWORD
    LOCAL rc:MYRECT
    LOCAL hBrush:DWORD
    LOCAL elapsed:DWORD
    LOCAL radius:DWORD

    cmp parry_active, 0
    jle CheckHeroParryVFX

    mov eax, heroX
    add eax, 174
    mov rc.left, eax
    add eax, 14
    mov rc.right, eax
    mov eax, heroY
    add eax, 28
    mov rc.top, eax
    add eax, 132
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 0025C8F5h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, heroX
    add eax, 178
    mov rc.left, eax
    add eax, 6
    mov rc.right, eax
    mov eax, heroY
    add eax, 36
    mov rc.top, eax
    add eax, 116
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 00FFFFFFh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

CheckHeroParryVFX:
    cmp hero_parry_timer, 0
    jle CheckHeroAtkVFX

    mov eax, 20
    sub eax, hero_parry_timer
    mov elapsed, eax
    imul eax, 5
    add eax, 26
    mov radius, eax

    mov ebx, heroX
    add ebx, 108
    mov ecx, heroY
    add ecx, 88

    mov eax, ebx
    sub eax, radius
    mov rc.left, eax
    mov eax, ebx
    add eax, radius
    mov rc.right, eax
    mov eax, ecx
    sub eax, radius
    mov rc.top, eax
    add eax, 5
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 0035E8FFh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, ebx
    sub eax, radius
    mov rc.left, eax
    mov eax, ebx
    add eax, radius
    mov rc.right, eax
    mov eax, ecx
    add eax, radius
    sub eax, 5
    mov rc.top, eax
    add eax, 5
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 0035E8FFh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, ebx
    sub eax, radius
    mov rc.left, eax
    add eax, 5
    mov rc.right, eax
    mov eax, ecx
    sub eax, radius
    mov rc.top, eax
    mov eax, ecx
    add eax, radius
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 00FFFFFFh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, ebx
    add eax, radius
    sub eax, 5
    mov rc.left, eax
    add eax, 5
    mov rc.right, eax
    mov eax, ecx
    sub eax, radius
    mov rc.top, eax
    mov eax, ecx
    add eax, radius
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 00FFFFFFh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

CheckHeroAtkVFX:
    cmp hero_atk_timer, 0
    jle CheckHeroHurtVFX

    mov eax, 18
    sub eax, hero_atk_timer
    cmp eax, 0
    jge AtkElapsedOk
    xor eax, eax
AtkElapsedOk:
    mov elapsed, eax

    mov eax, selected_class
    cmp eax, CLASS_MAGE
    je HeroAtkMageVFX
    cmp eax, CLASS_ROGUE
    je HeroAtkRogueVFX

HeroAtkWarriorVFX:
    xor esi, esi
WarHeroSlashLoop:
    cmp esi, 6
    jge CheckHeroHurtVFX
    mov eax, esi
    imul eax, 10
    add eax, heroX
    add eax, 152
    mov rc.left, eax
    add eax, 16
    mov rc.right, eax

    mov eax, esi
    imul eax, 20
    add eax, heroY
    add eax, 16
    mov rc.top, eax
    add eax, 18
    mov rc.bottom, eax

    test esi, 1
    jz WarSlashWhite
    INVOKE SafeCreateSolidBrush, 0025C8F5h
    jmp FillWarHeroSlash
WarSlashWhite:
    INVOKE SafeCreateSolidBrush, 00FFFFFFh
FillWarHeroSlash:
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    inc esi
    jmp WarHeroSlashLoop

HeroAtkMageVFX:
    xor esi, esi
MagHeroOrbLoop:
    cmp esi, 3
    jge CheckHeroHurtVFX
    mov eax, elapsed
    imul eax, 6
    add eax, heroX
    add eax, 162
    mov edx, esi
    imul edx, 12
    sub eax, edx
    cmp eax, 245
    jle SetMagOrbX
    mov eax, 245
SetMagOrbX:
    mov rc.left, eax
    add eax, 14
    mov rc.right, eax

    mov eax, esi
    imul eax, 32
    add eax, heroY
    add eax, 44
    mov rc.top, eax
    add eax, 14
    mov rc.bottom, eax

    test esi, 1
    jz MagOrbCyan
    INVOKE SafeCreateSolidBrush, 00F5D820h
    jmp FillMagOrb
MagOrbCyan:
    INVOKE SafeCreateSolidBrush, 00E545B5h
FillMagOrb:
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    inc esi
    jmp MagHeroOrbLoop

HeroAtkRogueVFX:
    xor esi, esi
RogHeroSlashLoop:
    cmp esi, 5
    jge CheckHeroHurtVFX
    mov eax, esi
    imul eax, 11
    add eax, heroX
    add eax, 158
    mov rc.left, eax
    add eax, 18
    mov rc.right, eax

    mov eax, esi
    imul eax, 16
    add eax, heroY
    add eax, 38
    mov rc.top, eax
    add eax, 8
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 0045E865h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, esi
    imul eax, 11
    mov ebx, heroX
    add ebx, 204
    sub ebx, eax
    mov rc.left, ebx
    add ebx, 18
    mov rc.right, ebx
    INVOKE SafeCreateSolidBrush, 00FFFFFFh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    inc esi
    jmp RogHeroSlashLoop

CheckHeroHurtVFX:
    cmp hero_hurt_timer, 0
    jle DoneHeroVFX

    xor esi, esi
HurtSparkLoop:
    cmp esi, 5
    jge DoneHeroVFX
    mov eax, esi
    imul eax, 14
    add eax, heroX
    add eax, 134
    mov rc.left, eax
    add eax, 10
    mov rc.right, eax

    mov eax, esi
    imul eax, 22
    add eax, heroY
    add eax, 36
    mov rc.top, eax
    add eax, 10
    mov rc.bottom, eax

    INVOKE SafeCreateSolidBrush, 003535FFh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    inc esi
    jmp HurtSparkLoop

DoneHeroVFX:
    ret
RenderHeroVFX ENDP

RenderHeroStage PROC USES ebx esi edi memDC:DWORD
    LOCAL rc:MYRECT
    LOCAL hBrush:DWORD
    LOCAL frameClr:DWORD
    LOCAL heroX:DWORD
    LOCAL heroY:DWORD
    LOCAL statePtr:DWORD
    LOCAL stateClr:DWORD
    LOCAL comboPct:DWORD

    mov eax, selected_class
    cmp eax, CLASS_MAGE
    je FrameMageClr
    cmp eax, CLASS_ROGUE
    je FrameRogueClr
    mov frameClr, 003535A8h
    jmp CheckHeroFrameOverride
FrameMageClr:
    mov frameClr, 00B86525h
    jmp CheckHeroFrameOverride
FrameRogueClr:
    mov frameClr, 00359538h

CheckHeroFrameOverride:
    cmp parry_active, 0
    jle CheckFrameParryFlash
    mov frameClr, 00F5D820h
CheckFrameParryFlash:
    cmp hero_parry_timer, 0
    jle CheckFrameHurtFlash
    mov frameClr, 0035E8FFh
CheckFrameHurtFlash:
    cmp hero_hurt_timer, 0
    jle DrawHeroPanelBox
    mov frameClr, 003535FFh

DrawHeroPanelBox:
    mov rc.left, 26
    mov rc.top, 86
    mov rc.right, 274
    mov rc.bottom, 862
    INVOKE SafeCreateSolidBrush, frameClr
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov rc.left, 30
    mov rc.top, 90
    mov rc.right, 270
    mov rc.bottom, 858
    INVOKE SafeCreateSolidBrush, 0022191Ch
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    INVOKE SafeSelectObject, memDC, hFontUI
    INVOKE SafeSetTextColor, memDC, 0075F585h
    mov eax, selected_class
    mov edx, szClassBadges[eax * 4]
    INVOKE SafeTextOutU8, memDC, 88, 108, edx

    cmp hero_hurt_timer, 0
    jg StateIsHurt
    cmp hero_parry_timer, 0
    jg StateIsParry
    cmp hero_atk_timer, 0
    jg StateIsAtk
    cmp parry_active, 0
    jg StateIsGuard

    mov statePtr, offset szHeroStateIdle
    mov stateClr, 00B0B0C0h
    jmp DrawHeroStateLabel
StateIsHurt:
    mov statePtr, offset szHeroStateHurt
    mov stateClr, 004545FFh
    jmp DrawHeroStateLabel
StateIsParry:
    mov statePtr, offset szHeroStateParry
    mov stateClr, 0035E8FFh
    jmp DrawHeroStateLabel
StateIsAtk:
    mov statePtr, offset szHeroStateAtk
    mov stateClr, 0055E5FFh
    jmp DrawHeroStateLabel
StateIsGuard:
    mov statePtr, offset szHeroStateGuard
    mov stateClr, 00F5D820h

DrawHeroStateLabel:
    INVOKE SafeSelectObject, memDC, hFontSmall
    INVOKE SafeSetTextColor, memDC, stateClr
    INVOKE SafeTextOutU8, memDC, 68, 146, statePtr

    mov rc.left, 42
    mov rc.top, 185
    mov rc.right, 258
    mov rc.bottom, 455
    INVOKE SafeCreateSolidBrush, 00140F12h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov rc.left, 42
    mov rc.top, 404
    mov rc.right, 258
    mov rc.bottom, 455
    INVOKE SafeCreateSolidBrush, 002B2226h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov rc.left, 42
    mov rc.top, 404
    mov rc.right, 258
    mov rc.bottom, 408
    INVOKE SafeCreateSolidBrush, 00554540h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov heroX, 62
    mov heroY, 212

    test anim_tick, 16
    jz CheckHeroActionOffsets
    add heroY, 4

CheckHeroActionOffsets:
    cmp hero_parry_timer, 0
    jle CheckHeroAtkOffset
    add heroX, 20
    sub heroY, 4
    jmp DrawHeroShadowAndSprite

CheckHeroAtkOffset:
    cmp hero_atk_timer, 0
    jle CheckHeroHurtOffset
    add heroX, 24
    sub heroY, 6
    jmp DrawHeroShadowAndSprite

CheckHeroHurtOffset:
    cmp hero_hurt_timer, 0
    jle CheckHeroGuardOffset
    sub heroX, 16
    test hero_hurt_timer, 1
    jz HurtShakeLeft
    add heroX, 5
    jmp DrawHeroShadowAndSprite
HurtShakeLeft:
    sub heroX, 5
    jmp DrawHeroShadowAndSprite

CheckHeroGuardOffset:
    cmp parry_active, 0
    jle DrawHeroShadowAndSprite
    add heroX, 8

DrawHeroShadowAndSprite:
    mov eax, heroX
    add eax, 26
    mov rc.left, eax
    add eax, 108
    mov rc.right, eax
    mov rc.top, 398
    mov rc.bottom, 408
    INVOKE SafeCreateSolidBrush, 000B080Ah
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    INVOKE DrawHeroSprite32, memDC, heroX, heroY, 6, selected_class
    INVOKE RenderHeroVFX, memDC, heroX, heroY

    mov rc.left, 46
    mov rc.top, 474
    mov rc.right, 254
    mov rc.bottom, 477
    INVOKE SafeCreateSolidBrush, 00554540h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    INVOKE SafeSelectObject, memDC, hFontUI
    INVOKE SafeSetTextColor, memDC, 0040D0FFh
    INVOKE Format1Int, addr szBuffer, addr szAtkFmt, player_atk
    INVOKE SafeTextOutU8, memDC, 54, 492, addr szBuffer

    mov eax, combo_count
    cmp eax, 0
    jle ZeroComboPct
    dec eax
    imul eax, 25
    jmp ShowComboPct
ZeroComboPct:
    xor eax, eax
ShowComboPct:
    mov comboPct, eax
    INVOKE SafeSelectObject, memDC, hFontSmall
    INVOKE SafeSetTextColor, memDC, 0055E5FFh
    INVOKE Format1Int, addr szBuffer, addr szHeroComboFmt, comboPct
    INVOKE SafeTextOutU8, memDC, 54, 530, addr szBuffer

    cmp parry_active, 0
    jg BarShieldActive
    cmp parry_cd, 0
    jg BarShieldCd

    INVOKE SafeSetTextColor, memDC, 00F5D820h
    INVOKE SafeTextOutU8, memDC, 54, 566, addr szShieldReady
    INVOKE DrawProgressBar, memDC, 54, 594, 192, 16, 40, 40, 00F5D820h
    jmp DrawHeroGuideBox

BarShieldActive:
    INVOKE SafeSetTextColor, memDC, 0035F0FFh
    INVOKE SafeTextOutU8, memDC, 54, 566, addr szShieldActive
    INVOKE DrawProgressBar, memDC, 54, 594, 192, 16, parry_active, 14, 0035F0FFh
    jmp DrawHeroGuideBox

BarShieldCd:
    INVOKE SafeSetTextColor, memDC, 009999AAh
    INVOKE Format1Int, addr szBuffer, addr szShieldCdFmt, parry_cd
    INVOKE SafeTextOutU8, memDC, 54, 566, addr szBuffer
    mov eax, 40
    sub eax, parry_cd
    INVOKE DrawProgressBar, memDC, 54, 594, 192, 16, eax, 40, 00656585h

DrawHeroGuideBox:
    mov rc.left, 46
    mov rc.top, 636
    mov rc.right, 254
    mov rc.bottom, 836
    INVOKE SafeCreateSolidBrush, 00181216h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    INVOKE SafeSelectObject, memDC, hFontSmall
    INVOKE SafeSetTextColor, memDC, 0045D5FFh
    INVOKE SafeTextOutU8, memDC, 58, 650, addr szHeroGuideTitle

    INVOKE SafeSetTextColor, memDC, 00CCCCCCh
    INVOKE SafeTextOutU8, memDC, 62, 688, addr szHeroGuide1
    INVOKE SafeTextOutU8, memDC, 62, 722, addr szHeroGuide2
    INVOKE SafeTextOutU8, memDC, 62, 756, addr szHeroGuide3
    INVOKE SafeTextOutU8, memDC, 62, 790, addr szHeroGuide4
    ret
RenderHeroStage ENDP

DrawSprite24 PROC USES ebx esi edi memDC:DWORD, baseX:DWORD, baseY:DWORD, pixSize:DWORD, spriteKind:DWORD, eliteTint:DWORD
    LOCAL rc:MYRECT
    LOCAL hBrush:DWORD
    LOCAL ptrSprite:DWORD
    LOCAL row:DWORD
    LOCAL col:DWORD
    LOCAL palIdx:DWORD
    LOCAL drawClr:DWORD

    mov eax, spriteKind
    cmp eax, 1
    je UseSlime
    cmp eax, 2
    je UseSkel
    mov ptrSprite, offset sprite_demon
    jmp BeginSprite24
UseSlime:
    mov ptrSprite, offset sprite_slime
    jmp BeginSprite24
UseSkel:
    mov ptrSprite, offset sprite_skel

BeginSprite24:
    mov row, 0
Row24Loop:
    cmp row, 24
    jge DoneSprite24

    mov eax, row
    imul eax, pixSize
    add eax, baseY
    mov rc.top, eax
    add eax, pixSize
    mov rc.bottom, eax

    mov col, 0
Col24Loop:
    cmp col, 24
    jge NextRow24

    mov eax, col
    shr eax, 3
    mov ebx, row
    imul ebx, 3
    add ebx, eax
    mov esi, ptrSprite
    mov edx, [esi + ebx * 4]

    mov eax, col
    and eax, 7
    mov ecx, 7
    sub ecx, eax
    shl ecx, 2
    shr edx, cl
    and edx, 0Fh
    mov palIdx, edx

    cmp palIdx, 0
    je SkipPix24

    mov eax, palIdx
    mov ebx, monster_palette[eax * 4]
    mov drawClr, ebx

    cmp eliteTint, 0
    je CheckHitFlash24
    mov eax, palIdx
    cmp eax, 2
    je TintSlimeDark
    cmp eax, 3
    je TintSlimeMid
    cmp eax, 4
    je TintSlimeLight
    cmp eax, 8
    je TintSkelDark
    cmp eax, 9
    je TintSkelMid
    cmp eax, 10
    je TintSkelLight
    cmp eax, 12
    je TintDemonDark
    cmp eax, 13
    je TintDemonLight
    jmp CheckHitFlash24

TintSlimeDark:
    mov drawClr, 00681858h
    jmp CheckHitFlash24
TintSlimeMid:
    mov drawClr, 00A82888h
    jmp CheckHitFlash24
TintSlimeLight:
    mov drawClr, 00F565D5h
    jmp CheckHitFlash24
TintSkelDark:
    mov drawClr, 00252065h
    jmp CheckHitFlash24
TintSkelMid:
    mov drawClr, 003830A8h
    jmp CheckHitFlash24
TintSkelLight:
    mov drawClr, 006565F5h
    jmp CheckHitFlash24
TintDemonDark:
    mov drawClr, 00451035h
    jmp CheckHitFlash24
TintDemonLight:
    mov drawClr, 00951875h

CheckHitFlash24:
    cmp hit_flash_timer, 0
    jle RenderPix24
    cmp palIdx, 1
    je RenderPix24
    test hit_flash_timer, 1
    jz FlashRed24
    mov drawClr, 00FFFFFFh
    jmp RenderPix24
FlashRed24:
    mov drawClr, 003535FFh

RenderPix24:
    mov eax, col
    imul eax, pixSize
    add eax, baseX
    mov rc.left, eax
    add eax, pixSize
    mov rc.right, eax

    INVOKE SafeCreateSolidBrush, drawClr
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

SkipPix24:
    inc col
    jmp Col24Loop
NextRow24:
    inc row
    jmp Row24Loop
DoneSprite24:
    ret
DrawSprite24 ENDP

DrawProgressBar PROC USES ebx esi edi memDC:DWORD, px:DWORD, py:DWORD, pw:DWORD, ph:DWORD, curVal:DWORD, maxVal:DWORD, barColor:DWORD
    LOCAL rc:MYRECT
    LOCAL hBrush:DWORD
    LOCAL fillW:DWORD

    mov eax, px
    sub eax, 2
    mov rc.left, eax
    add eax, pw
    add eax, 4
    mov rc.right, eax
    mov eax, py
    sub eax, 2
    mov rc.top, eax
    add eax, ph
    add eax, 4
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 00554540h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, px
    mov rc.left, eax
    add eax, pw
    mov rc.right, eax
    mov eax, py
    mov rc.top, eax
    add eax, ph
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 00120D0Bh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    cmp curVal, 0
    jle DoneBar
    cmp maxVal, 0
    jle DoneBar

    mov eax, curVal
    imul eax, pw
    xor edx, edx
    div maxVal
    mov fillW, eax

    mov eax, pw
    cmp fillW, eax
    jle DrawFill
    mov fillW, eax

DrawFill:
    mov eax, px
    mov rc.left, eax
    add eax, fillW
    mov rc.right, eax
    mov eax, py
    mov rc.top, eax
    add eax, ph
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, barColor
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
DoneBar:
    ret
DrawProgressBar ENDP

DrawCardIcon PROC USES ebx esi edi memDC:DWORD, boxX:DWORD, boxY:DWORD, iconType:DWORD
    LOCAL rc:MYRECT
    LOCAL hBrush:DWORD

    mov eax, iconType
    cmp eax, 0
    je IconBlade
    cmp eax, 7
    je IconBlade
    cmp eax, 1
    je IconHeart
    cmp eax, 2
    je IconHourglass
    cmp eax, 3
    je IconBattery
    cmp eax, 4
    je IconStarburst
    cmp eax, 5
    je IconCrown
    cmp eax, 6
    je IconBolt
    cmp eax, 8
    je IconStaff
    jmp IconDaggers

IconBlade:
    xor esi, esi
BladeLoop:
    cmp esi, 7
    jge BladeGuard
    mov eax, esi
    imul eax, 7
    mov ebx, boxX
    add ebx, 75
    sub ebx, eax
    mov rc.left, ebx
    add ebx, 12
    mov rc.right, ebx
    mov ebx, boxY
    add ebx, 12
    add ebx, eax
    mov rc.top, ebx
    add ebx, 12
    mov rc.bottom, ebx
    INVOKE SafeCreateSolidBrush, 00F0F0FAh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    inc esi
    jmp BladeLoop
BladeGuard:
    mov eax, boxX
    add eax, 24
    mov rc.left, eax
    add eax, 36
    mov rc.right, eax
    mov eax, boxY
    add eax, 60
    mov rc.top, eax
    add eax, 9
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 0025C0F5h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    mov eax, boxX
    add eax, 21
    mov rc.left, eax
    add eax, 15
    mov rc.right, eax
    mov eax, boxY
    add eax, 69
    mov rc.top, eax
    add eax, 15
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 003525E5h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    ret

IconHeart:
    mov eax, boxX
    add eax, 30
    mov rc.left, eax
    add eax, 24
    mov rc.right, eax
    mov eax, boxY
    add eax, 21
    mov rc.top, eax
    add eax, 24
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 004535E8h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    mov eax, boxX
    add eax, 60
    mov rc.left, eax
    add eax, 24
    mov rc.right, eax
    mov eax, boxY
    add eax, 21
    mov rc.top, eax
    add eax, 24
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 004535E8h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    mov eax, boxX
    add eax, 36
    mov rc.left, eax
    add eax, 42
    mov rc.right, eax
    mov eax, boxY
    add eax, 39
    mov rc.top, eax
    add eax, 24
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 004535E8h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    mov eax, boxX
    add eax, 48
    mov rc.left, eax
    add eax, 18
    mov rc.right, eax
    mov eax, boxY
    add eax, 63
    mov rc.top, eax
    add eax, 15
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 004535E8h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    ret

IconHourglass:
    mov eax, boxX
    add eax, 30
    mov rc.left, eax
    add eax, 54
    mov rc.right, eax
    mov eax, boxY
    add eax, 15
    mov rc.top, eax
    add eax, 9
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 0025B8F5h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    mov eax, boxX
    add eax, 30
    mov rc.left, eax
    add eax, 54
    mov rc.right, eax
    mov eax, boxY
    add eax, 72
    mov rc.top, eax
    add eax, 9
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 0025B8F5h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    mov eax, boxX
    add eax, 39
    mov rc.left, eax
    add eax, 36
    mov rc.right, eax
    mov eax, boxY
    add eax, 24
    mov rc.top, eax
    add eax, 48
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 00F0D540h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    ret

IconBattery:
    mov eax, boxX
    add eax, 42
    mov rc.left, eax
    add eax, 30
    mov rc.right, eax
    mov eax, boxY
    add eax, 15
    mov rc.top, eax
    add eax, 66
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 00F5D820h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    mov eax, boxX
    add eax, 33
    mov rc.left, eax
    add eax, 48
    mov rc.right, eax
    mov eax, boxY
    add eax, 30
    mov rc.top, eax
    add eax, 36
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 00FFFFFFh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    ret

IconStarburst:
    mov eax, boxX
    add eax, 33
    mov rc.left, eax
    add eax, 48
    mov rc.right, eax
    mov eax, boxY
    add eax, 24
    mov rc.top, eax
    add eax, 48
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 003565F5h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    mov eax, boxX
    add eax, 45
    mov rc.left, eax
    add eax, 24
    mov rc.right, eax
    mov eax, boxY
    add eax, 36
    mov rc.top, eax
    add eax, 24
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 0040F0FFh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    ret

IconCrown:
    mov eax, boxX
    add eax, 27
    mov rc.left, eax
    add eax, 60
    mov rc.right, eax
    mov eax, boxY
    add eax, 48
    mov rc.top, eax
    add eax, 24
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 0025C8F5h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    mov eax, boxX
    add eax, 27
    mov rc.left, eax
    add eax, 12
    mov rc.right, eax
    mov eax, boxY
    add eax, 27
    mov rc.top, eax
    add eax, 21
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 0025C8F5h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    mov eax, boxX
    add eax, 51
    mov rc.left, eax
    add eax, 12
    mov rc.right, eax
    mov eax, boxY
    add eax, 21
    mov rc.top, eax
    add eax, 27
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 0025C8F5h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    mov eax, boxX
    add eax, 75
    mov rc.left, eax
    add eax, 12
    mov rc.right, eax
    mov eax, boxY
    add eax, 27
    mov rc.top, eax
    add eax, 21
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 0025C8F5h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    ret

IconBolt:
    mov eax, boxX
    add eax, 54
    mov rc.left, eax
    add eax, 21
    mov rc.right, eax
    mov eax, boxY
    add eax, 15
    mov rc.top, eax
    add eax, 33
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 0035E8FFh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    mov eax, boxX
    add eax, 39
    mov rc.left, eax
    add eax, 21
    mov rc.right, eax
    mov eax, boxY
    add eax, 42
    mov rc.top, eax
    add eax, 36
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 0035E8FFh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    ret

IconStaff:
    mov eax, boxX
    add eax, 52
    mov rc.left, eax
    add eax, 10
    mov rc.right, eax
    mov eax, boxY
    add eax, 33
    mov rc.top, eax
    add eax, 51
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 00306095h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    mov eax, boxX
    add eax, 42
    mov rc.left, eax
    add eax, 30
    mov rc.right, eax
    mov eax, boxY
    add eax, 15
    mov rc.top, eax
    add eax, 27
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 00F5B825h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    ret

IconDaggers:
    mov eax, boxX
    add eax, 33
    mov rc.left, eax
    add eax, 12
    mov rc.right, eax
    mov eax, boxY
    add eax, 18
    mov rc.top, eax
    add eax, 54
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 0065E575h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    mov eax, boxX
    add eax, 69
    mov rc.left, eax
    add eax, 12
    mov rc.right, eax
    mov eax, boxY
    add eax, 18
    mov rc.top, eax
    add eax, 54
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 0065E575h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    ret
DrawCardIcon ENDP

DrawClassCard PROC USES ebx esi edi memDC:DWORD, px:DWORD, classIdx:DWORD
    LOCAL rc:MYRECT
    LOCAL hBrush:DWORD
    LOCAL topY:DWORD
    LOCAL borderClr:DWORD
    LOCAL bodyClr:DWORD
    LOCAL ptrTag:DWORD
    LOCAL ptrName:DWORD
    LOCAL ptrStat:DWORD
    LOCAL ptrSkill:DWORD
    LOCAL ptrDesc:DWORD
    LOCAL ptrKey:DWORD
    LOCAL iconId:DWORD

    mov topY, 248
    mov bodyClr, 00241C20h

    mov eax, classIdx
    cmp eax, 1
    je Cls2Data
    cmp eax, 2
    je Cls3Data

Cls1Data:
    mov borderClr, 003535C8h
    mov ptrTag, offset szCls1Tag
    mov ptrName, offset szCls1Name
    mov ptrStat, offset szCls1Stat
    mov ptrSkill, offset szCls1Skill
    mov ptrDesc, offset szCls1Desc
    mov ptrKey, offset szCls1Key
    mov iconId, 7
    jmp CheckClsHover

Cls2Data:
    mov borderClr, 00E58525h
    mov ptrTag, offset szCls2Tag
    mov ptrName, offset szCls2Name
    mov ptrStat, offset szCls2Stat
    mov ptrSkill, offset szCls2Skill
    mov ptrDesc, offset szCls2Desc
    mov ptrKey, offset szCls2Key
    mov iconId, 8
    jmp CheckClsHover

Cls3Data:
    mov borderClr, 0035A845h
    mov ptrTag, offset szCls3Tag
    mov ptrName, offset szCls3Name
    mov ptrStat, offset szCls3Stat
    mov ptrSkill, offset szCls3Skill
    mov ptrDesc, offset szCls3Desc
    mov ptrKey, offset szCls3Key
    mov iconId, 9

CheckClsHover:
    mov eax, classIdx
    inc eax
    cmp hover_item, eax
    jne DrawClsShadow
    sub topY, 12
    mov borderClr, 0045E0FFh
    mov bodyClr, 0032262Ch

DrawClsShadow:
    mov eax, px
    add eax, 9
    mov rc.left, eax
    add eax, 292
    mov rc.right, eax
    mov eax, topY
    add eax, 9
    mov rc.top, eax
    add eax, 472
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 000B080Ah
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, px
    mov rc.left, eax
    add eax, 292
    mov rc.right, eax
    mov eax, topY
    mov rc.top, eax
    add eax, 472
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, borderClr
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, px
    add eax, 4
    mov rc.left, eax
    add eax, 284
    mov rc.right, eax
    mov eax, topY
    add eax, 4
    mov rc.top, eax
    add eax, 464
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, bodyClr
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, px
    add eax, 9
    mov rc.left, eax
    add eax, 274
    mov rc.right, eax
    mov eax, topY
    add eax, 9
    mov rc.top, eax
    add eax, 36
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, borderClr
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    INVOKE SafeSelectObject, memDC, hFontSmall
    INVOKE SafeSetTextColor, memDC, 00FFFFFFh
    mov ebx, px
    add ebx, 102
    mov ecx, topY
    add ecx, 16
    INVOKE SafeTextOutU8, memDC, ebx, ecx, ptrTag

    mov eax, px
    add eax, 89
    mov rc.left, eax
    add eax, 114
    mov rc.right, eax
    mov eax, topY
    add eax, 60
    mov rc.top, eax
    add eax, 96
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 00141016h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov ebx, px
    add ebx, 89
    mov ecx, topY
    add ecx, 60
    INVOKE DrawCardIcon, memDC, ebx, ecx, iconId

    INVOKE SafeSelectObject, memDC, hFontSub
    INVOKE SafeSetTextColor, memDC, 0055E0FFh
    mov ebx, px
    add ebx, 96
    mov ecx, topY
    add ecx, 172
    INVOKE SafeTextOutU8, memDC, ebx, ecx, ptrName

    INVOKE SafeSelectObject, memDC, hFontSmall
    INVOKE SafeSetTextColor, memDC, 0075F585h
    mov ebx, px
    add ebx, 44
    mov ecx, topY
    add ecx, 222
    INVOKE SafeTextOutU8, memDC, ebx, ecx, ptrStat

    mov eax, px
    add eax, 24
    mov rc.left, eax
    add eax, 244
    mov rc.right, eax
    mov eax, topY
    add eax, 260
    mov rc.top, eax
    add eax, 3
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 004A3D45h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    INVOKE SafeSetTextColor, memDC, 0045D5FFh
    mov ebx, px
    add ebx, 36
    mov ecx, topY
    add ecx, 278
    INVOKE SafeTextOutU8, memDC, ebx, ecx, ptrSkill

    INVOKE SafeSetTextColor, memDC, 00CCCCCCh
    mov ebx, px
    add ebx, 36
    mov ecx, topY
    add ecx, 318
    INVOKE SafeTextOutU8, memDC, ebx, ecx, ptrDesc

    mov eax, px
    add eax, 56
    mov rc.left, eax
    add eax, 180
    mov rc.right, eax
    mov eax, topY
    add eax, 392
    mov rc.top, eax
    add eax, 42
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, borderClr
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    INVOKE SafeSelectObject, memDC, hFontSmall
    INVOKE SafeSetTextColor, memDC, 00101010h
    mov ebx, px
    add ebx, 74
    mov ecx, topY
    add ecx, 402
    INVOKE SafeTextOutU8, memDC, ebx, ecx, ptrKey
    ret
DrawClassCard ENDP

DrawUpgradeCard PROC USES ebx esi edi memDC:DWORD, px:DWORD, slotIdx:DWORD
    LOCAL rc:MYRECT
    LOCAL hBrush:DWORD
    LOCAL topY:DWORD
    LOCAL cType:DWORD
    LOCAL cRar:DWORD
    LOCAL rarClr:DWORD
    LOCAL activeBorder:DWORD
    LOCAL bodyColor:DWORD
    LOCAL ptrTierStr:DWORD
    LOCAL ptrCatStr:DWORD
    LOCAL catClr:DWORD
    LOCAL ptrTitle:DWORD
    LOCAL ptrSub:DWORD
    LOCAL ptrKey:DWORD

    mov ebx, slotIdx
    mov eax, card_types[ebx * 4]
    mov cType, eax
    mov ecx, card_rarities[ebx * 4]
    mov cRar, ecx

    mov eax, tier_colors[ecx * 4]
    mov rarClr, eax
    mov activeBorder, eax
    mov eax, szTierNames[ecx * 4]
    mov ptrTierStr, eax

    mov eax, szCardKeys[ebx * 4]
    mov ptrKey, eax

    mov eax, cType
    mov edx, szCardTitles[eax * 4]
    mov ptrTitle, edx

    mov topY, 262
    mov bodyColor, 00241C20h

    cmp cType, 4
    jge IsExclusiveCard
    mov ptrCatStr, offset szCatGeneral
    mov catClr, 00B5B5C5h
    jmp CheckUpgHover
IsExclusiveCard:
    mov ptrCatStr, offset szCatExclusive
    mov catClr, 0045E5FFh

CheckUpgHover:
    mov eax, slotIdx
    inc eax
    cmp hover_item, eax
    jne DrawUpgShadow
    sub topY, 12
    mov activeBorder, 00FFFFFFh
    mov bodyColor, 0032262Ch

DrawUpgShadow:
    mov eax, px
    add eax, 9
    mov rc.left, eax
    add eax, 292
    mov rc.right, eax
    mov eax, topY
    add eax, 9
    mov rc.top, eax
    add eax, 442
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 000B080Ah
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, px
    mov rc.left, eax
    add eax, 292
    mov rc.right, eax
    mov eax, topY
    mov rc.top, eax
    add eax, 442
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, activeBorder
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, px
    add eax, 4
    mov rc.left, eax
    add eax, 284
    mov rc.right, eax
    mov eax, topY
    add eax, 4
    mov rc.top, eax
    add eax, 434
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, bodyColor
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, px
    add eax, 9
    mov rc.left, eax
    add eax, 274
    mov rc.right, eax
    mov eax, topY
    add eax, 9
    mov rc.top, eax
    add eax, 36
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, rarClr
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    INVOKE SafeSelectObject, memDC, hFontSmall
    INVOKE SafeSetTextColor, memDC, 00101010h
    mov ebx, px
    add ebx, 122
    mov ecx, topY
    add ecx, 16
    INVOKE SafeTextOutU8, memDC, ebx, ecx, ptrTierStr

    INVOKE SafeSetTextColor, memDC, catClr
    mov ebx, px
    add ebx, 82
    mov ecx, topY
    add ecx, 54
    INVOKE SafeTextOutU8, memDC, ebx, ecx, ptrCatStr

    mov eax, px
    add eax, 89
    mov rc.left, eax
    add eax, 114
    mov rc.right, eax
    mov eax, topY
    add eax, 84
    mov rc.top, eax
    add eax, 96
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 00141016h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov ebx, px
    add ebx, 89
    mov ecx, topY
    add ecx, 84
    INVOKE DrawCardIcon, memDC, ebx, ecx, cType

    INVOKE SafeSelectObject, memDC, hFontUI
    INVOKE SafeSetTextColor, memDC, rarClr
    mov ebx, px
    add ebx, 92
    mov ecx, topY
    add ecx, 196
    INVOKE SafeTextOutU8, memDC, ebx, ecx, ptrTitle

    mov eax, px
    add eax, 24
    mov rc.left, eax
    add eax, 244
    mov rc.right, eax
    mov eax, topY
    add eax, 234
    mov rc.top, eax
    add eax, 3
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 004A3D45h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, cType
    mov ecx, cRar
    cmp eax, 0
    je FmtCard0
    cmp eax, 1
    je FmtCard1
    cmp eax, 2
    je FmtCard2
    cmp eax, 3
    je FmtCard3
    cmp eax, 4
    je FmtCard4
    cmp eax, 5
    je FmtCard5
    jmp FmtCard6

FmtCard0:
    mov edx, val_tbl_atk[ecx * 4]
    INVOKE Format1Int, addr szLine1Buf, addr szFmtAtkUp, edx
    mov ptrSub, offset szDescSub0
    jmp DrawCardTexts
FmtCard1:
    mov edx, val_tbl_hp[ecx * 4]
    INVOKE Format1Int, addr szLine1Buf, addr szFmtHpUp, edx
    mov ptrSub, offset szDescSub1
    jmp DrawCardTexts
FmtCard2:
    mov edx, val_tbl_time_hp[ecx * 4]
    mov eax, val_tbl_time_cd[ecx * 4]
    INVOKE Format2Int, addr szLine1Buf, addr szFmtTimeUp, edx, eax
    mov ptrSub, offset szDescSub2
    jmp DrawCardTexts
FmtCard3:
    mov edx, val_tbl_bat[ecx * 4]
    INVOKE Format1Int, addr szLine1Buf, addr szFmtBatUp, edx
    mov ptrSub, offset szDescSub3
    jmp DrawCardTexts
FmtCard4:
    mov edx, val_tbl_pow[ecx * 4]
    INVOKE Format1Int, addr szLine1Buf, addr szFmtPowUp, edx
    mov ptrSub, offset szDescSub4
    jmp DrawCardTexts
FmtCard5:
    mov eax, selected_class
    cmp eax, CLASS_MAGE
    je FmtCard5Mag
    cmp eax, CLASS_ROGUE
    je FmtCard5Rog
    mov edx, val_tbl_mas_war[ecx * 4]
    INVOKE Format1Int, addr szLine1Buf, addr szFmtMasWar, edx
    mov ptrSub, offset szDescSub5War
    jmp DrawCardTexts
FmtCard5Mag:
    mov edx, val_tbl_mas_mag[ecx * 4]
    INVOKE Format1Int, addr szLine1Buf, addr szFmtMasMag, edx
    mov ptrSub, offset szDescSub5Mag
    jmp DrawCardTexts
FmtCard5Rog:
    mov edx, val_tbl_mas_rog[ecx * 4]
    INVOKE Format1Int, addr szLine1Buf, addr szFmtMasRog, edx
    mov ptrSub, offset szDescSub5Rog
    jmp DrawCardTexts
FmtCard6:
    mov edx, val_tbl_chg[ecx * 4]
    INVOKE Format1Int, addr szLine1Buf, addr szFmtChgUp, edx
    mov ptrSub, offset szDescSub6

DrawCardTexts:
    INVOKE SafeSelectObject, memDC, hFontSmall
    INVOKE SafeSetTextColor, memDC, 0075F585h
    mov ebx, px
    add ebx, 36
    mov ecx, topY
    add ecx, 252
    INVOKE SafeTextOutU8, memDC, ebx, ecx, addr szLine1Buf

    INVOKE SafeSetTextColor, memDC, 00CCCCCCh
    mov ebx, px
    add ebx, 36
    mov ecx, topY
    add ecx, 288
    INVOKE SafeTextOutU8, memDC, ebx, ecx, ptrSub

    mov eax, px
    add eax, 56
    mov rc.left, eax
    add eax, 180
    mov rc.right, eax
    mov eax, topY
    add eax, 362
    mov rc.top, eax
    add eax, 42
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, rarClr
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    INVOKE SafeSelectObject, memDC, hFontSmall
    INVOKE SafeSetTextColor, memDC, 00101010h
    mov ebx, px
    add ebx, 74
    mov ecx, topY
    add ecx, 372
    INVOKE SafeTextOutU8, memDC, ebx, ecx, ptrKey
    ret
DrawUpgradeCard ENDP

RenderSkillVFX PROC USES ebx esi edi memDC:DWORD, boardX:DWORD, boardY:DWORD
    LOCAL rc:MYRECT
    LOCAL hBrush:DWORD
    LOCAL elapsed:DWORD
    LOCAL tmpVal:DWORD

    cmp skill_cast_timer, 0
    jle DoneSkillVFX

    mov eax, 30
    sub eax, skill_cast_timer
    mov elapsed, eax

    mov eax, skill_cast_class
    cmp eax, CLASS_MAGE
    je VFXMage
    cmp eax, CLASS_ROGUE
    je VFXRogue

VFXWarrior:
    cmp elapsed, 4
    jge WarPillar
    mov rc.left, 810
    mov rc.top, 90
    mov rc.right, 1170
    mov rc.bottom, 858
    INVOKE SafeCreateSolidBrush, 00203070h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

WarPillar:
    mov eax, 30
    sub eax, elapsed
    imul eax, 3
    add eax, 18
    mov tmpVal, eax

    mov ebx, 990
    mov ecx, eax
    shr ecx, 1
    sub ebx, ecx
    mov rc.left, ebx
    add ebx, eax
    mov rc.right, ebx
    mov rc.top, 112
    mov rc.bottom, 458
    INVOKE SafeCreateSolidBrush, 003025E8h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, tmpVal
    shr eax, 1
    cmp eax, 9
    jl WarDebris
    mov ebx, 990
    mov ecx, eax
    shr ecx, 1
    sub ebx, ecx
    mov rc.left, ebx
    add ebx, eax
    mov rc.right, ebx
    mov rc.top, 120
    mov rc.bottom, 450
    INVOKE SafeCreateSolidBrush, 0035E8FFh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, tmpVal
    shr eax, 2
    cmp eax, 6
    jl WarDebris
    mov ebx, 990
    mov ecx, eax
    shr ecx, 1
    sub ebx, ecx
    mov rc.left, ebx
    add ebx, eax
    mov rc.right, ebx
    mov rc.top, 128
    mov rc.bottom, 442
    INVOKE SafeCreateSolidBrush, 00FFFFFFh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

WarDebris:
    mov eax, boardX
    mov rc.left, eax
    add eax, 480
    mov rc.right, eax
    mov eax, boardY
    add eax, 720
    mov rc.top, eax
    add eax, 48
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 0035B8FFh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    xor esi, esi
DebrisLoop:
    cmp esi, 8
    jge DoneSkillVFX
    mov eax, esi
    imul eax, 57
    add eax, boardX
    add eax, 18
    mov ebx, elapsed
    imul ebx, 4
    test esi, 1
    jz DebrisRight
    sub eax, ebx
    jmp DebrisY
DebrisRight:
    add eax, ebx
DebrisY:
    mov rc.left, eax
    add eax, 14
    mov rc.right, eax

    mov eax, boardY
    add eax, 712
    mov ebx, elapsed
    imul ebx, 7
    sub eax, ebx
    mov rc.top, eax
    add eax, 14
    mov rc.bottom, eax

    INVOKE SafeCreateSolidBrush, 002578F5h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    inc esi
    jmp DebrisLoop

VFXMage:
    xor esi, esi
MeteorLoop:
    cmp esi, 3
    jge MageNovaRing
    mov eax, esi
    shl eax, 2
    mov ebx, elapsed
    sub ebx, eax
    cmp ebx, 0
    jl NextMeteor
    cmp ebx, 16
    jg NextMeteor

    mov tmpVal, ebx
    xor edi, edi
TailLoop:
    cmp edi, 5
    jge NextMeteor
    mov ecx, tmpVal
    sub ecx, edi
    cmp ecx, 0
    jl NextTail

    mov eax, 1140
    mov edx, ecx
    imul edx, 13
    sub eax, edx
    mov edx, esi
    imul edx, 28
    sub eax, edx
    mov rc.left, eax

    mov eax, 27
    sub eax, edi
    sub eax, edi
    sub eax, edi
    add eax, rc.left
    mov rc.right, eax

    mov eax, 68
    mov edx, ecx
    imul edx, 15
    add eax, edx
    mov rc.top, eax

    mov eax, 27
    sub eax, edi
    sub eax, edi
    sub eax, edi
    add eax, rc.top
    mov rc.bottom, eax

    cmp edi, 0
    je MeteorCoreClr
    cmp edi, 2
    jle MeteorMidClr
    INVOKE SafeCreateSolidBrush, 00E545B5h
    jmp DrawMeteorSeg
MeteorCoreClr:
    INVOKE SafeCreateSolidBrush, 00FFFFFFh
    jmp DrawMeteorSeg
MeteorMidClr:
    INVOKE SafeCreateSolidBrush, 003585F5h
DrawMeteorSeg:
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

NextTail:
    inc edi
    jmp TailLoop
NextMeteor:
    inc esi
    jmp MeteorLoop

MageNovaRing:
    mov eax, elapsed
    imul eax, 6
    add eax, 24
    cmp eax, 165
    jle SetNovaRad
    mov eax, 165
SetNovaRad:
    mov tmpVal, eax

    mov eax, 990
    sub eax, tmpVal
    mov rc.left, eax
    mov eax, 990
    add eax, tmpVal
    mov rc.right, eax
    mov eax, 300
    sub eax, tmpVal
    mov rc.top, eax
    add eax, 7
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 00F5D820h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, 990
    sub eax, tmpVal
    mov rc.left, eax
    mov eax, 990
    add eax, tmpVal
    mov rc.right, eax
    mov eax, 300
    add eax, tmpVal
    sub eax, 7
    mov rc.top, eax
    add eax, 7
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 00F5D820h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, 990
    sub eax, tmpVal
    mov rc.left, eax
    add eax, 7
    mov rc.right, eax
    mov eax, 300
    sub eax, tmpVal
    mov rc.top, eax
    mov eax, 300
    add eax, tmpVal
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 00E545B5h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, 990
    add eax, tmpVal
    sub eax, 7
    mov rc.left, eax
    add eax, 7
    mov rc.right, eax
    mov eax, 300
    sub eax, tmpVal
    mov rc.top, eax
    mov eax, 300
    add eax, tmpVal
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 00E545B5h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov rc.left, 833
    mov rc.top, 466
    mov rc.right, 1147
    mov rc.bottom, 504
    INVOKE SafeCreateSolidBrush, 00F5D820h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    ret

VFXRogue:
    mov rc.left, 845
    mov rc.top, 218
    mov rc.right, 881
    mov rc.bottom, 382
    INVOKE SafeCreateSolidBrush, 00256530h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov rc.left, 1099
    mov rc.top, 218
    mov rc.right, 1135
    mov rc.bottom, 382
    INVOKE SafeCreateSolidBrush, 00256530h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    xor esi, esi
RogueSlashLoop:
    cmp esi, 6
    jge RogueLifestealOrbs
    mov eax, esi
    imul eax, 3
    cmp elapsed, eax
    jl NextRogueSlash

    mov ebx, esi
    imul ebx, 33
    add ebx, 195
    mov tmpVal, ebx

    xor edi, edi
SlashStreakLoop:
    cmp edi, 7
    jge NextRogueSlash
    mov eax, edi
    imul eax, 34
    test esi, 1
    jz SlashDiagA
    mov ecx, 1085
    sub ecx, eax
    jmp SetSlashX
SlashDiagA:
    mov ecx, 860
    add ecx, eax
SetSlashX:
    mov rc.left, ecx
    add ecx, 36
    mov rc.right, ecx

    mov eax, edi
    imul eax, 15
    add eax, tmpVal
    mov rc.top, eax
    add eax, 8
    mov rc.bottom, eax

    test edi, 1
    jz SlashClrEmerald
    INVOKE SafeCreateSolidBrush, 00F5E830h
    jmp FillSlashSeg
SlashClrEmerald:
    INVOKE SafeCreateSolidBrush, 0065F575h
FillSlashSeg:
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    inc edi
    jmp SlashStreakLoop
NextRogueSlash:
    inc esi
    jmp RogueSlashLoop

RogueLifestealOrbs:
    xor esi, esi
OrbLoop:
    cmp esi, 5
    jge DoneSkillVFX
    mov eax, esi
    shl eax, 1
    mov ebx, elapsed
    sub ebx, eax
    cmp ebx, 0
    jl NextOrb

    mov eax, 990
    mov ecx, ebx
    imul ecx, 3
    sub eax, ecx
    mov ecx, esi
    imul ecx, 21
    add eax, ecx
    sub eax, 42
    mov rc.left, eax
    add eax, 14
    mov rc.right, eax

    mov eax, 315
    mov ecx, ebx
    imul ecx, 10
    add eax, ecx
    cmp eax, 588
    jle SetOrbY
    mov eax, 588
SetOrbY:
    mov rc.top, eax
    add eax, 14
    mov rc.bottom, eax

    INVOKE SafeCreateSolidBrush, 0055F565h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    add rc.left, 4
    sub rc.right, 4
    add rc.top, 4
    sub rc.bottom, 4
    INVOKE SafeCreateSolidBrush, 00FFFFFFh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

NextOrb:
    inc esi
    jmp OrbLoop

DoneSkillVFX:
    ret
RenderSkillVFX ENDP

RenderMenu PROC USES ebx esi edi memDC:DWORD
    LOCAL rc:MYRECT
    LOCAL hBrush:DWORD
    LOCAL btnY:DWORD
    LOCAL btnClr:DWORD
    LOCAL lineX:DWORD
    LOCAL lineY:DWORD

    mov rc.left, 48
    mov rc.top, 42
    mov rc.right, 1152
    mov rc.bottom, 918
    INVOKE SafeCreateSolidBrush, 003A2B32h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov rc.left, 54
    mov rc.top, 48
    mov rc.right, 1146
    mov rc.bottom, 912
    INVOKE SafeCreateSolidBrush, 001B1216h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov lineX, 102
DrawVLines:
    cmp lineX, 1146
    jge DrawHLines
    mov eax, lineX
    mov rc.left, eax
    add eax, 2
    mov rc.right, eax
    mov rc.top, 48
    mov rc.bottom, 912
    INVOKE SafeCreateSolidBrush, 00261B20h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    add lineX, 48
    jmp DrawVLines

DrawHLines:
    mov lineY, 96
DrawHLinesLoop:
    cmp lineY, 912
    jge MenuDecor
    mov rc.left, 54
    mov rc.right, 1146
    mov eax, lineY
    mov rc.top, eax
    add eax, 2
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 00261B20h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    add lineY, 48
    jmp DrawHLinesLoop

MenuDecor:
    INVOKE DrawBevelBlock, memDC, 110, 190, 1
    INVOKE DrawBevelBlock, memDC, 110, 238, 1
    INVOKE DrawBevelBlock, memDC, 110, 286, 1
    INVOKE DrawBevelBlock, memDC, 158, 286, 1

    INVOKE DrawBevelBlock, memDC, 110, 580, 6
    INVOKE DrawBevelBlock, memDC, 158, 580, 6
    INVOKE DrawBevelBlock, memDC, 158, 628, 6
    INVOKE DrawBevelBlock, memDC, 206, 628, 6

    INVOKE DrawBevelBlock, memDC, 946, 238, 5
    INVOKE DrawBevelBlock, memDC, 994, 238, 5
    INVOKE DrawBevelBlock, memDC, 1042, 238, 5
    INVOKE DrawBevelBlock, memDC, 994, 286, 5

    INVOKE DrawBevelBlock, memDC, 946, 580, 0
    INVOKE DrawBevelBlock, memDC, 994, 580, 0
    INVOKE DrawBevelBlock, memDC, 946, 628, 0
    INVOKE DrawBevelBlock, memDC, 994, 628, 0

    mov rc.left, 300
    mov rc.top, 175
    mov rc.right, 900
    mov rc.bottom, 340
    INVOKE SafeCreateSolidBrush, 004A3842h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov rc.left, 306
    mov rc.top, 181
    mov rc.right, 894
    mov rc.bottom, 334
    INVOKE SafeCreateSolidBrush, 0021161Bh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    INVOKE SafeSelectObject, memDC, hFontTitle
    INVOKE SafeSetTextColor, memDC, 00090608h
    INVOKE SafeTextOutU8, memDC, 488, 232, addr szMenuTitle
    INVOKE SafeSetTextColor, memDC, 0045D5FFh
    INVOKE SafeTextOutU8, memDC, 484, 228, addr szMenuTitle

    mov btnY, 415
    mov btnClr, 00357535h
    cmp hover_item, 1
    jne DrawMenuBtn1
    sub btnY, 4
    mov btnClr, 0055F555h
DrawMenuBtn1:
    mov rc.left, 380
    mov eax, btnY
    mov rc.top, eax
    mov rc.right, 820
    add eax, 90
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 000E0A0Ch
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov rc.left, 384
    mov eax, btnY
    mov rc.top, eax
    mov rc.right, 816
    add eax, 84
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, btnClr
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov rc.left, 388
    mov eax, btnY
    add eax, 4
    mov rc.top, eax
    mov rc.right, 812
    mov eax, btnY
    add eax, 80
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 001C2B1Ch
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    INVOKE SafeSelectObject, memDC, hFontUI
    INVOKE SafeSetTextColor, memDC, 00FFFFFFh
    mov eax, btnY
    add eax, 30
    INVOKE SafeTextOutU8, memDC, 468, eax, addr szBtnStart

    mov btnY, 525
    mov btnClr, 00882578h
    cmp hover_item, 2
    jne DrawMenuBtn2
    sub btnY, 4
    mov btnClr, 00F565D5h
DrawMenuBtn2:
    mov rc.left, 380
    mov eax, btnY
    mov rc.top, eax
    mov rc.right, 820
    add eax, 90
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 000E0A0Ch
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov rc.left, 384
    mov eax, btnY
    mov rc.top, eax
    mov rc.right, 816
    add eax, 84
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, btnClr
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov rc.left, 388
    mov eax, btnY
    add eax, 4
    mov rc.top, eax
    mov rc.right, 812
    mov eax, btnY
    add eax, 80
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 002B1828h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    INVOKE SafeSelectObject, memDC, hFontUI
    INVOKE SafeSetTextColor, memDC, 0035E8FFh
    mov eax, btnY
    add eax, 30
    INVOKE SafeTextOutU8, memDC, 464, eax, addr szBtnAdventure

    mov btnY, 635
    mov btnClr, 00353585h
    cmp hover_item, 3
    jne DrawMenuBtn3
    sub btnY, 4
    mov btnClr, 005555F5h
DrawMenuBtn3:
    mov rc.left, 380
    mov eax, btnY
    mov rc.top, eax
    mov rc.right, 820
    add eax, 90
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 000E0A0Ch
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov rc.left, 384
    mov eax, btnY
    mov rc.top, eax
    mov rc.right, 816
    add eax, 84
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, btnClr
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov rc.left, 388
    mov eax, btnY
    add eax, 4
    mov rc.top, eax
    mov rc.right, 812
    mov eax, btnY
    add eax, 80
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 002B1C1Ch
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    INVOKE SafeSelectObject, memDC, hFontUI
    INVOKE SafeSetTextColor, memDC, 00DDDDDDh
    mov eax, btnY
    add eax, 30
    INVOKE SafeTextOutU8, memDC, 488, eax, addr szBtnQuit

    INVOKE SafeSelectObject, memDC, hFontSmall
    INVOKE SafeSetTextColor, memDC, 009999BBh
    INVOKE SafeTextOutU8, memDC, 345, 810, addr szMenuTip
    ret
RenderMenu ENDP

RenderClassSelect PROC USES ebx esi edi memDC:DWORD
    LOCAL rc:MYRECT
    LOCAL hBrush:DWORD

    mov rc.left, 54
    mov rc.top, 42
    mov rc.right, 1146
    mov rc.bottom, 918
    INVOKE SafeCreateSolidBrush, 004A3A32h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov rc.left, 60
    mov rc.top, 48
    mov rc.right, 1140
    mov rc.bottom, 912
    INVOKE SafeCreateSolidBrush, 00181214h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    INVOKE SafeSelectObject, memDC, hFontSub
    INVOKE SafeSetTextColor, memDC, 0045D8FFh
    INVOKE SafeTextOutU8, memDC, 460, 102, addr szClsHeader

    INVOKE SafeSelectObject, memDC, hFontSmall
    INVOKE SafeSetTextColor, memDC, 00BBBBBBh
    cmp game_mode, MODE_ADVENTURE
    je DrawAdvClsSub
    INVOKE SafeTextOutU8, memDC, 275, 160, addr szClsSubExp
    jmp DrawClsCardsRow
DrawAdvClsSub:
    INVOKE SafeSetTextColor, memDC, 0035E8FFh
    INVOKE SafeTextOutU8, memDC, 315, 160, addr szClsSubAdv

DrawClsCardsRow:
    INVOKE DrawClassCard, memDC, 128, 0
    INVOKE DrawClassCard, memDC, 454, 1
    INVOKE DrawClassCard, memDC, 780, 2
    ret
RenderClassSelect ENDP

RenderFrame PROC USES ebx esi edi hWnd:DWORD
    LOCAL ps:MYPAINTSTRUCT
    LOCAL hdc:DWORD
    LOCAL memDC:DWORD
    LOCAL memBmp:DWORD
    LOCAL oldBmp:DWORD
    LOCAL rc:MYRECT
    LOCAL hBrush:DWORD
    LOCAL shakeX:DWORD
    LOCAL monY:DWORD
    LOCAL skillBarClr:DWORD
    LOCAL boardX:DWORD
    LOCAL boardY:DWORD
    LOCAL borderClr:DWORD
    LOCAL ghostY:DWORD

    INVOKE UpdateViewport, hWnd

    lea eax, ps
    INVOKE BeginPaint, hWnd, eax
    mov hdc, eax

    INVOKE SafeCreateCompatibleDC, hdc
    mov memDC, eax
    INVOKE SafeCreateCompatibleBitmap, hdc, WIN_W, WIN_H
    mov memBmp, eax
    INVOKE SafeSelectObject, memDC, memBmp
    mov oldBmp, eax

    mov rc.left, 0
    mov rc.top, 0
    mov rc.right, WIN_W
    mov rc.bottom, WIN_H
    INVOKE SafeCreateSolidBrush, 00161012h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    INVOKE SafeSetBkMode, memDC, TRANSPARENT

    cmp game_state, STATE_MENU
    jne CheckClassScreen
    INVOKE RenderMenu, memDC
    jmp BlitFinal

CheckClassScreen:
    cmp game_state, STATE_CLASS_SELECT
    jne RenderBattleScene
    INVOKE RenderClassSelect, memDC
    jmp BlitFinal

RenderBattleScene:
    INVOKE RenderHeroStage, memDC

    mov boardX, BOARD_X
    mov boardY, BOARD_Y
    cmp board_shake_x, 0
    jle CheckBoardShakeY
    test board_shake_x, 1
    jz ShakeBoardLeft
    add boardX, 8
    jmp CheckBoardShakeY
ShakeBoardLeft:
    sub boardX, 8
CheckBoardShakeY:
    cmp board_shake_y, 0
    jle DrawComboTopBar
    add boardY, 7

DrawComboTopBar:
    cmp combo_count, 0
    jle DrawBoardFrame
    INVOKE DrawProgressBar, memDC, boardX, 40, 480, 12, combo_timer, 220, 0035D5FFh

    INVOKE SafeSelectObject, memDC, hFontSmall
    cmp combo_count, 3
    jge DrawFeverLabel
    INVOKE SafeSetTextColor, memDC, 0055E5FFh
    INVOKE Format1Int, addr szBuffer, addr szComboFmt, combo_count
    INVOKE SafeTextOutU8, memDC, boardX, 10, addr szBuffer
    jmp DrawBoardFrame
DrawFeverLabel:
    INVOKE SafeSetTextColor, memDC, 003595FFh
    INVOKE Format1Int, addr szBuffer, addr szFeverFmt, combo_count
    INVOKE SafeTextOutU8, memDC, boardX, 10, addr szBuffer

DrawBoardFrame:
    mov borderClr, 004A3F35h
    cmp is_elite, 0
    je CheckComboBorder
    mov borderClr, 00882578h
CheckComboBorder:
    cmp combo_count, 3
    jl CheckShieldFrame
    mov borderClr, 0025C8F5h
CheckShieldFrame:
    cmp parry_active, 0
    jle CheckEliteFlashBorder
    mov borderClr, 00F5D820h
CheckEliteFlashBorder:
    cmp elite_vfx_timer, 0
    jle FillBoardBorder
    test elite_vfx_timer, 2
    jz FillBoardBorder
    mov borderClr, 00F565D5h

FillBoardBorder:
    mov eax, boardX
    sub eax, 6
    mov rc.left, eax
    add eax, (BOARD_COLS * CELL_SIZE) + 12
    mov rc.right, eax
    mov eax, boardY
    sub eax, 6
    mov rc.top, eax
    add eax, (BOARD_ROWS * CELL_SIZE) + 12
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, borderClr
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, boardX
    mov rc.left, eax
    add eax, (BOARD_COLS * CELL_SIZE)
    mov rc.right, eax
    mov eax, boardY
    mov rc.top, eax
    add eax, (BOARD_ROWS * CELL_SIZE)
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 00100C0Eh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    xor esi, esi
GridY:
    cmp esi, BOARD_ROWS
    jge DrawDashEffect
    xor edi, edi
GridX:
    cmp edi, BOARD_COLS
    jge NextGridY

    mov eax, edi
    imul eax, CELL_SIZE
    add eax, boardX
    mov rc.left, eax
    add eax, CELL_SIZE - 1
    mov rc.right, eax
    mov eax, esi
    imul eax, CELL_SIZE
    add eax, boardY
    mov rc.top, eax
    add eax, CELL_SIZE - 1
    mov rc.bottom, eax

    mov eax, esi
    add eax, edi
    test eax, 1
    jz TileDark
    INVOKE SafeCreateSolidBrush, 0021191Ch
    jmp FillTileCell
TileDark:
    INVOKE SafeCreateSolidBrush, 001B1417h
FillTileCell:
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    inc edi
    jmp GridX
NextGridY:
    inc esi
    jmp GridY

DrawDashEffect:
    cmp dash_flash_timer, 0
    jle DrawBoardCells
    mov eax, cur_x
    add eax, 1
    cmp eax, 0
    jl DrawBoardCells
    cmp eax, 9
    jg DrawBoardCells
    imul eax, CELL_SIZE
    add eax, boardX
    mov rc.left, eax
    add eax, CELL_SIZE
    mov rc.right, eax
    mov eax, cur_y
    imul eax, CELL_SIZE
    add eax, boardY
    mov rc.top, eax
    add eax, CELL_SIZE * 2
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 00F5D820h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

DrawBoardCells:
    xor esi, esi
CellY:
    cmp esi, BOARD_ROWS
    jge DrawGhostPreview
    xor edi, edi
CellX:
    cmp edi, BOARD_COLS
    jge NextCellY

    mov eax, esi
    imul eax, 10
    add eax, edi
    movzx edx, board[eax]
    cmp edx, 0
    je SkipCell

    dec edx
    mov eax, edi
    imul eax, CELL_SIZE
    add eax, boardX
    mov ecx, esi
    imul ecx, CELL_SIZE
    add ecx, boardY
    INVOKE DrawBevelBlock, memDC, eax, ecx, edx

SkipCell:
    inc edi
    jmp CellX
NextCellY:
    inc esi
    jmp CellY

DrawGhostPreview:
    mov eax, cur_y
    mov ghostY, eax
GhostCalcLoop:
    mov eax, cur_x
    mov ebx, ghostY
    inc ebx
    mov ecx, cur_rot
    call CheckCollision
    cmp eax, 0
    jne GhostPosReady
    inc ghostY
    jmp GhostCalcLoop

GhostPosReady:
    mov eax, ghostY
    cmp eax, cur_y
    jle DrawActivePiece

    mov eax, cur_piece
    shl eax, 2
    add eax, cur_rot
    movzx edx, tetrominoes[eax * 2]
    mov cur_mask, edx
    xor esi, esi
GhostDrawLoop:
    cmp esi, 16
    jge DrawActivePiece
    mov ecx, 15
    sub ecx, esi
    mov edx, cur_mask
    bt edx, ecx
    jnc NextGhostCell

    mov eax, esi
    and eax, 3
    add eax, cur_x
    mov edx, esi
    shr edx, 2
    add edx, ghostY
    cmp edx, 0
    jl NextGhostCell

    imul eax, CELL_SIZE
    add eax, boardX
    imul edx, CELL_SIZE
    add edx, boardY
    INVOKE DrawGhostBlock, memDC, eax, edx, cur_piece
NextGhostCell:
    inc esi
    jmp GhostDrawLoop

DrawActivePiece:
    mov eax, cur_piece
    shl eax, 2
    add eax, cur_rot
    movzx edx, tetrominoes[eax * 2]
    mov cur_mask, edx
    xor esi, esi
ActLoop:
    cmp esi, 16
    jge DrawEliteBoardPulse
    mov ecx, 15
    sub ecx, esi
    mov edx, cur_mask
    bt edx, ecx
    jnc NextAct

    mov eax, esi
    and eax, 3
    add eax, cur_x
    mov edx, esi
    shr edx, 2
    add edx, cur_y
    cmp edx, 0
    jl NextAct

    imul eax, CELL_SIZE
    add eax, boardX
    imul edx, CELL_SIZE
    add edx, boardY
    INVOKE DrawBevelBlock, memDC, eax, edx, cur_piece
NextAct:
    inc esi
    jmp ActLoop

DrawEliteBoardPulse:
    cmp elite_vfx_timer, 0
    jle DrawRightUI
    mov eax, 20
    sub eax, elite_vfx_timer
    imul eax, 36
    add eax, boardY
    mov ecx, boardY
    add ecx, 750
    cmp eax, ecx
    jg DrawRightUI
    mov rc.top, eax
    add eax, 10
    mov rc.bottom, eax
    mov eax, boardX
    mov rc.left, eax
    add eax, 480
    mov rc.right, eax
    INVOKE SafeCreateSolidBrush, 00F565D5h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

DrawRightUI:
    mov rc.left, 810
    mov rc.top, 90
    mov rc.right, 1170
    mov rc.bottom, 858
    INVOKE SafeCreateSolidBrush, 00261C1Ah
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    INVOKE SafeSelectObject, memDC, hFontSub
    INVOKE SafeSetTextColor, memDC, 0045D5FFh
    cmp game_mode, MODE_ADVENTURE
    je DrawAdvStageTitle
    INVOKE Format1Int, addr szBuffer, addr szStageFmt, stage
    jmp PrintStageHeader
DrawAdvStageTitle:
    INVOKE Format1Int, addr szBuffer, addr szAdvStageFmt, stage
PrintStageHeader:
    INVOKE SafeTextOutU8, memDC, 835, 108, addr szBuffer

    cmp is_big_boss, 0
    je CheckRightEliteBadge
    INVOKE SafeSelectObject, memDC, hFontSmall
    INVOKE SafeSetTextColor, memDC, 003535FFh
    INVOKE SafeTextOutU8, memDC, 1030, 114, addr szBossBadge
    jmp DrawHeroClassBadge

CheckRightEliteBadge:
    cmp is_elite, 0
    je DrawHeroClassBadge
    INVOKE SafeSelectObject, memDC, hFontSmall
    INVOKE SafeSetTextColor, memDC, 0020C8FFh
    INVOKE SafeTextOutU8, memDC, 965, 114, addr szEliteBadge

DrawHeroClassBadge:
    INVOKE SafeSelectObject, memDC, hFontSmall
    INVOKE SafeSetTextColor, memDC, 0075F585h
    mov eax, selected_class
    mov edx, szClassBadges[eax * 4]
    INVOKE SafeTextOutU8, memDC, 835, 134, edx

DrawEnemyHeader:
    INVOKE SafeSelectObject, memDC, hFontUI
    cmp is_big_boss, 0
    je CheckRightEliteName
    INVOKE SafeSetTextColor, memDC, 0035E8FFh
    INVOKE SafeTextOutU8, memDC, 835, 160, addr szBigBossName
    INVOKE SafeSelectObject, memDC, hFontSmall
    INVOKE SafeSetTextColor, memDC, 004545FFh
    INVOKE SafeTextOutU8, memDC, 835, 190, addr szBigBossAffix
    jmp CalcMonsterPos

CheckRightEliteName:
    cmp is_elite, 0
    je DrawNormalEnemyName
    INVOKE SafeSetTextColor, memDC, 00F565D5h
    mov eax, mon_type
    dec eax
    mov edx, szEliteNames[eax * 4]
    INVOKE SafeTextOutU8, memDC, 835, 160, edx

    INVOKE SafeSelectObject, memDC, hFontSmall
    INVOKE SafeSetTextColor, memDC, 0020C8FFh
    mov eax, elite_affix
    dec eax
    mov edx, szAffixNames[eax * 4]
    INVOKE SafeTextOutU8, memDC, 835, 190, edx
    jmp CalcMonsterPos

DrawNormalEnemyName:
    INVOKE SafeSetTextColor, memDC, 008585FFh
    mov eax, mon_type
    dec eax
    mov edx, szEnemyNames[eax * 4]
    INVOKE SafeTextOutU8, memDC, 835, 162, edx

CalcMonsterPos:
    mov shakeX, 0
    cmp hit_flash_timer, 0
    jle CheckTelegraphShake
    test hit_flash_timer, 1
    jz ShakeLeft
    mov shakeX, 10
    jmp CalcMonBob
ShakeLeft:
    mov shakeX, -10
    jmp CalcMonBob

CheckTelegraphShake:
    cmp enemy_telegraph, 0
    jle CalcMonBob
    test enemy_telegraph, 2
    jz CalcMonBob
    mov shakeX, 4

CalcMonBob:
    mov rc.left, 918
    mov rc.top, 412
    mov rc.right, 1062
    mov rc.bottom, 424
    INVOKE SafeCreateSolidBrush, 00140E10h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    cmp is_big_boss, 0
    je CheckRightEliteSprite

    mov monY, 214
    test anim_tick, 16
    jz DrawBigBossAura
    add monY, 4
DrawBigBossAura:
    mov eax, 856
    add eax, shakeX
    mov rc.left, eax
    add eax, 268
    mov rc.right, eax
    mov eax, monY
    sub eax, 6
    mov rc.top, eax
    add eax, 204
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 00251855h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, 862
    add eax, shakeX
    INVOKE DrawBigBossSprite32, memDC, eax, monY, 8
    jmp CheckSlashEffect

CheckRightEliteSprite:
    cmp is_elite, 0
    je DrawNormalMonsterSprite

    mov monY, 222
    test anim_tick, 16
    jz DrawEliteAura
    add monY, 4
DrawEliteAura:
    mov eax, 888
    add eax, shakeX
    mov rc.left, eax
    add eax, 204
    mov rc.right, eax
    mov eax, monY
    sub eax, 6
    mov rc.top, eax
    add eax, 204
    mov rc.bottom, eax
    INVOKE SafeCreateSolidBrush, 00681858h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov eax, 894
    add eax, shakeX
    INVOKE DrawSprite24, memDC, eax, monY, 8, mon_type, 1
    jmp CheckSlashEffect

DrawNormalMonsterSprite:
    mov monY, 198
    test anim_tick, 16
    jz DoDrawMonster24
    add monY, 4
DoDrawMonster24:
    mov eax, 882
    add eax, shakeX
    INVOKE DrawSprite24, memDC, eax, monY, 9, mon_type, 0

CheckSlashEffect:
    cmp slash_timer, 0
    jle DrawEnemyBars
    xor esi, esi
SlashLoop:
    cmp esi, 6
    jge DrawEnemyBars
    mov eax, esi
    imul eax, 24
    mov edx, 895
    add edx, eax
    mov rc.left, edx
    add edx, 26
    mov rc.right, edx
    mov edx, 225
    add edx, eax
    mov rc.top, edx
    add edx, 20
    mov rc.bottom, edx
    INVOKE SafeCreateSolidBrush, 00FFFFFFh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush
    inc esi
    jmp SlashLoop

DrawEnemyBars:
    INVOKE DrawProgressBar, memDC, 835, 432, 310, 30, enemy_hp, enemy_max_hp, 003535E5h

    INVOKE SafeSelectObject, memDC, hFontSmall
    INVOKE SafeSetTextColor, memDC, 00FFFFFFh
    INVOKE Format2Int, addr szBuffer, addr szHpFmt, enemy_hp, enemy_max_hp
    INVOKE SafeTextOutU8, memDC, 848, 436, addr szBuffer

    cmp enemy_telegraph, 0
    jg DrawTelegraphBar
    INVOKE SafeSelectObject, memDC, hFontUI
    INVOKE SafeSetTextColor, memDC, 0040B0FFh
    INVOKE Format1Int, addr szBuffer, addr szCdFmt, enemy_cd
    INVOKE SafeTextOutU8, memDC, 835, 474, addr szBuffer
    jmp DrawMidDivider

DrawTelegraphBar:
    mov eax, 45
    sub eax, enemy_telegraph
    INVOKE DrawProgressBar, memDC, 835, 470, 310, 14, eax, 45, 003535FFh
    INVOKE SafeSelectObject, memDC, hFontSmall
    INVOKE SafeSetTextColor, memDC, 0045E8FFh
    INVOKE SafeTextOutU8, memDC, 835, 490, addr szTelegraphWarn

DrawMidDivider:
    mov rc.left, 830
    mov rc.top, 518
    mov rc.right, 1150
    mov rc.bottom, 521
    INVOKE SafeCreateSolidBrush, 00554540h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    INVOKE SafeSelectObject, memDC, hFontUI
    INVOKE SafeSetTextColor, memDC, 0065E575h
    INVOKE SafeTextOutU8, memDC, 835, 534, addr szHeroHpLabel

    INVOKE DrawProgressBar, memDC, 835, 574, 310, 32, player_hp, player_max_hp, 0045C535h

    INVOKE SafeSelectObject, memDC, hFontSmall
    INVOKE SafeSetTextColor, memDC, 00FFFFFFh
    INVOKE Format2Int, addr szBuffer, addr szHpFmt, player_hp, player_max_hp
    INVOKE SafeTextOutU8, memDC, 848, 579, addr szBuffer

    mov rc.left, 830
    mov rc.top, 632
    mov rc.right, 1150
    mov rc.bottom, 822
    INVOKE SafeCreateSolidBrush, 001B141Ah
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    INVOKE SafeSelectObject, memDC, hFontUI
    INVOKE SafeSetTextColor, memDC, 00F5D820h
    mov eax, selected_class
    mov edx, szSkillNames[eax * 4]
    INVOKE SafeTextOutU8, memDC, 846, 648, edx

    mov skillBarClr, 00E58525h
    mov eax, skill_energy
    cmp eax, skill_max_energy
    jl DrawSkillBar
    mov skillBarClr, 0025D8F5h
DrawSkillBar:
    INVOKE DrawProgressBar, memDC, 846, 692, 288, 30, skill_energy, skill_max_energy, skillBarClr

    INVOKE SafeSelectObject, memDC, hFontSmall
    mov eax, skill_energy
    cmp eax, skill_max_energy
    jl DrawEnergyText
    INVOKE SafeSetTextColor, memDC, 0035F0FFh
    INVOKE SafeTextOutU8, memDC, 846, 738, addr szSkillReady
    jmp CheckCastFlash

DrawEnergyText:
    INVOKE SafeSetTextColor, memDC, 00CCCCCCh
    INVOKE Format2Int, addr szBuffer, addr szSkillChargeFmt, skill_energy, skill_max_energy
    INVOKE SafeTextOutU8, memDC, 846, 738, addr szBuffer

CheckCastFlash:
    cmp skill_cast_timer, 0
    jle DrawSkillVFXLayer
    INVOKE SafeSetTextColor, memDC, 0045E5FFh
    INVOKE SafeTextOutU8, memDC, 846, 780, addr szSkillCastBanner

DrawSkillVFXLayer:
    INVOKE RenderSkillVFX, memDC, boardX, boardY

DrawFloatingPopups:
    INVOKE SafeSelectObject, memDC, hFontUI
    xor esi, esi
RenderFloatLoop:
    cmp esi, 4
    jge DrawBottomHint
    cmp float_timer[esi * 4], 0
    jle NextRenderFloat
    INVOKE SafeSetTextColor, memDC, float_clr[esi * 4]
    mov eax, esi
    imul eax, 48
    add eax, offset float_buf
    INVOKE SafeTextOutU8, memDC, float_x[esi * 4], float_y[esi * 4], eax
NextRenderFloat:
    inc esi
    jmp RenderFloatLoop

DrawBottomHint:
    INVOKE SafeSelectObject, memDC, hFontSmall
    INVOKE SafeSetTextColor, memDC, 00AAAAAAh
    INVOKE SafeTextOutU8, memDC, 240, 892, addr szControls

    cmp game_state, STATE_PAUSED
    jne CheckDrawUpgrade

    mov rc.left, 234
    mov rc.top, 340
    mov rc.right, 966
    mov rc.bottom, 550
    INVOKE SafeCreateSolidBrush, 0035D5FFh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov rc.left, 240
    mov rc.top, 346
    mov rc.right, 960
    mov rc.bottom, 544
    INVOKE SafeCreateSolidBrush, 00181218h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    INVOKE SafeSelectObject, memDC, hFontSub
    INVOKE SafeSetTextColor, memDC, 0035D5FFh
    INVOKE SafeTextOutU8, memDC, 520, 392, addr szPausedTitle

    INVOKE SafeSelectObject, memDC, hFontUI
    INVOKE SafeSetTextColor, memDC, 00DDDDDDh
    INVOKE SafeTextOutU8, memDC, 345, 468, addr szPausedHint

CheckDrawUpgrade:
    cmp game_state, STATE_UPGRADE
    jne CheckDrawVictory

    mov rc.left, 84
    mov rc.top, 114
    mov rc.right, 1116
    mov rc.bottom, 771
    INVOKE SafeCreateSolidBrush, 0045B5E5h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov rc.left, 90
    mov rc.top, 120
    mov rc.right, 1110
    mov rc.bottom, 765
    INVOKE SafeCreateSolidBrush, 00161218h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    INVOKE SafeSelectObject, memDC, hFontSub
    INVOKE SafeSetTextColor, memDC, 0045D8FFh
    INVOKE SafeTextOutU8, memDC, 395, 146, addr szUpgHeader

    INVOKE SafeSelectObject, memDC, hFontSmall
    INVOKE SafeSetTextColor, memDC, 00BBBBBBh
    INVOKE SafeTextOutU8, memDC, 325, 194, addr szUpgSub

    INVOKE DrawUpgradeCard, memDC, 128, 0
    INVOKE DrawUpgradeCard, memDC, 454, 1
    INVOKE DrawUpgradeCard, memDC, 780, 2

CheckDrawVictory:
    cmp game_state, STATE_VICTORY
    jne CheckDrawGameOver

    mov rc.left, 184
    mov rc.top, 310
    mov rc.right, 1016
    mov rc.bottom, 590
    INVOKE SafeCreateSolidBrush, 0035E8FFh
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov rc.left, 190
    mov rc.top, 316
    mov rc.right, 1010
    mov rc.bottom, 584
    INVOKE SafeCreateSolidBrush, 00161224h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    INVOKE SafeSelectObject, memDC, hFontSub
    INVOKE SafeSetTextColor, memDC, 0035E8FFh
    INVOKE SafeTextOutU8, memDC, 390, 355, addr szVictoryTitle

    INVOKE SafeSelectObject, memDC, hFontSmall
    INVOKE SafeSetTextColor, memDC, 0095E5B5h
    INVOKE SafeTextOutU8, memDC, 370, 415, addr szVictorySub

    INVOKE SafeSelectObject, memDC, hFontUI
    INVOKE SafeSetTextColor, memDC, 00FFFFFFh
    INVOKE SafeTextOutU8, memDC, 400, 495, addr szVictoryHint

CheckDrawGameOver:
    cmp game_state, STATE_GAMEOVER
    jne BlitFinal

    mov rc.left, 204
    mov rc.top, 340
    mov rc.right, 996
    mov rc.bottom, 560
    INVOKE SafeCreateSolidBrush, 004545D5h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    mov rc.left, 210
    mov rc.top, 346
    mov rc.right, 990
    mov rc.bottom, 554
    INVOKE SafeCreateSolidBrush, 00181020h
    mov hBrush, eax
    INVOKE SafeFillRect, memDC, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

    INVOKE SafeSelectObject, memDC, hFontSub
    INVOKE SafeSetTextColor, memDC, 004545FFh
    INVOKE SafeTextOutU8, memDC, 435, 390, addr szGameOver

    INVOKE SafeSelectObject, memDC, hFontUI
    INVOKE SafeSetTextColor, memDC, 00DDDDDDh
    INVOKE SafeTextOutU8, memDC, 400, 468, addr szRestart

BlitFinal:
    cmp vp_x, 0
    jle CheckLetterboxBars
    INVOKE SafeCreateSolidBrush, 000E0A0Ch
    mov hBrush, eax
    mov rc.left, 0
    mov rc.top, 0
    mov eax, vp_x
    mov rc.right, eax
    mov eax, client_h
    mov rc.bottom, eax
    INVOKE SafeFillRect, hdc, addr rc, hBrush
    mov eax, vp_x
    add eax, vp_w
    mov rc.left, eax
    mov eax, client_w
    mov rc.right, eax
    INVOKE SafeFillRect, hdc, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

CheckLetterboxBars:
    cmp vp_y, 0
    jle DoBlitScreen
    INVOKE SafeCreateSolidBrush, 000E0A0Ch
    mov hBrush, eax
    mov rc.left, 0
    mov rc.top, 0
    mov eax, client_w
    mov rc.right, eax
    mov eax, vp_y
    mov rc.bottom, eax
    INVOKE SafeFillRect, hdc, addr rc, hBrush
    mov eax, vp_y
    add eax, vp_h
    mov rc.top, eax
    mov eax, client_h
    mov rc.bottom, eax
    INVOKE SafeFillRect, hdc, addr rc, hBrush
    INVOKE SafeDeleteObject, hBrush

DoBlitScreen:
    cmp vp_w, WIN_W
    jne DoScaledBlit
    cmp vp_h, WIN_H
    jne DoScaledBlit
    INVOKE SafeBitBlt, hdc, 0, 0, WIN_W, WIN_H, memDC, 0, 0, SRCCOPY
    jmp CleanupPaint

DoScaledBlit:
    INVOKE SafeSetStretchBltMode, hdc, HALFTONE
    INVOKE SafeStretchBlt, hdc, vp_x, vp_y, vp_w, vp_h, memDC, 0, 0, WIN_W, WIN_H, SRCCOPY

CleanupPaint:
    INVOKE SafeSelectObject, memDC, oldBmp
    INVOKE SafeDeleteObject, memBmp
    INVOKE SafeDeleteDC, memDC
    lea eax, ps
    INVOKE EndPaint, hWnd, eax
    ret
RenderFrame ENDP

END start