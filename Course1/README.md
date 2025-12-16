# Godot 平台跳躍小範例

這是一個簡單的 2D 平台遊戲範例（Godot 4、GDScript），包含玩家移動、跳躍、緩降（滯空 coyote time）與跳躍緩衝。將專案匯入 Godot 後直接執行即可。

## 資料結構
- `project.godot`：專案設定，主場景指向 `scenes/main.tscn`。
- `scenes/main.tscn`：舞台與平台配置，並載入玩家。
- `scenes/player.tscn`：玩家場景（角色本體 + 碰撞 + 簡單外觀）。
- `scripts/player.gd`：玩家控制腳本（移動、跳躍）。

## 使用方式
1. 開啟 Godot 4，建立或選擇一個空專案資料夾（就是目前這個資料夾）。
2. 點擊「導入」或直接開啟此專案，Godot 會讀取 `project.godot`。
3. 直接執行播放鍵，角色可以左右移動與跳躍：
   - 左右：方向鍵 / A、D（使用預設的 `ui_left`/`ui_right`）
   - 跳躍：空白鍵 / Enter（使用預設的 `ui_accept`）
4. 可在 `scripts/player.gd` 調整速度、重力、跳躍力道、滯空時間等參數。

## 主要機制
- **地面檢測**：透過 `is_on_floor()` 判斷落地。
- **滯空時間 (coyote time)**：允許離地短時間內仍可起跳，讓操作更寬容。
- **跳躍緩衝**：提前按下跳躍鍵會在短時間內排隊，落地時自動跳。
- **移動阻尼**：採用 `move_toward` 平滑加速/減速，避免瞬間停止。 
