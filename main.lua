-- 外部スクリプトURLと保存先を指定
local scriptURL = "https://yourserver.com/cheat1.lua"
local localPath = "/storage/emulated/0/Download/cheat1.lua"

-- ダウンロードコマンド（Termuxや別途wgetが必要）
os.execute("curl -o " .. localPath .. " " .. scriptURL)

-- ファイル読み込み＆実行
local f = loadfile(localPath)
if f then
    f()
else
    gg.alert("スクリプトの読み込みに失敗しました。")
end
