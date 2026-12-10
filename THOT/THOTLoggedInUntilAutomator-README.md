# THOT Logged In Until Automator

[中文](#中文) | [English](#english) | [日本語](#日本語)

---

## 中文

### 简介

THOT Logged In Until Automator 是一款浏览器扩展。在您登录 Salesforce 后，它会按照您的设置，每天在指定时间自动更新 **Logged In Until** 时间。

### 下载与安装

| 浏览器 | 安装方式 |
| --- | --- |
| Microsoft Edge | [从 Edge 加载项商店安装](https://microsoftedge.microsoft.com/addons/detail/nkglpgcpgfpiigpkhlfjnndifnpgfngg) |
| Firefox | [从 Firefox 附加组件商店安装](https://addons.mozilla.org/en-US/firefox/addon/thot-logged-in-until-automator/) |
| Google Chrome | 通过变通方法手动加载（见下文） |

本工具未发布到 Chrome 应用商店。Chrome 用户可按以下方法使用：

1. 下载 [THOTAutomator-GetCRX.ps1.txt](https://litbyte.github.io/docs/THOT/THOTAutomator-GetCRX.ps1.txt)，将文件扩展名改为 `.ps1`。
2. 在 PowerShell 中执行该文件，将 Edge 版扩展下载为 `.crx` 文件。
3. 在 Chrome 中载入 `.crx`：
   1. 将 `.crx` 文件解压缩到本地文件夹。
   2. 在地址栏打开 `chrome://extensions`。
   3. 启用右上角的**开发者模式**。
   4. 点击**加载已解压的扩展程序**（Load unpacked），选择解压后的文件夹。

### 设置项

| 设置项 | 说明 |
| --- | --- |
| 界面语言 (UI Language) | 支持中文、英文、日语、韩语、法语、西班牙语和德语。 |
| Salesforce 域名 (My Domain) | 默认值为 `ptc.lightning.force.com`，留空则自动使用默认值。测试时可使用 `ptc--test.sandbox.lightning.force.com`。 |
| 时区选择 | 选择期望生效的目标时区。以下时间和星期均以该时区为准。 |
| Logged In Until 目标时间 | 更新后的 Logged In Until 时间。 |
| 每天自动执行时间 | 每天定时执行更新操作的时间。 |
| 执行日（星期） | 选择每周哪几天执行更新，默认周一至周五。全部不选表示暂停执行。 |
| 自动刷新 Salesforce 标签页 | 每隔多少分钟刷新一次已打开的 Salesforce 标签页，默认 120 分钟。关闭该总开关后，下面的选项和刷新频率会一并变灰。 |
| 仅在非工作时间自动刷新 | 位于“自动刷新 Salesforce 标签页”右侧，默认勾选。勾选后仅在非工作时间刷新，规则见下文。 |

### 执行结果通知

每次执行更新时，浏览器右下角会弹出结果通知：

| 情况 | 通知内容 |
| --- | --- |
| 未登录 Salesforce | 无法找到用户信息 |
| 更新成功 | Logged In Until 时间修改成功 |
| 当前的 Logged In Until 尚未过期 | 提示尚未过期 |
| 当前处于 THOT 中设置的 OOO（Out of Office）时段 | 提示您正处于 OOO |

### 自动刷新的作用

Salesforce 使用 SSO 登录。如果一段时间内没有任何操作，Salesforce 会自动将您登出。**自动刷新 Salesforce 标签页**功能会按指定频率刷新页面，避免您被登出。这样浏览器便可每天自动更新 Logged In Until 时间，无需您每天手动登录 Salesforce。

**“仅在非工作时间自动刷新”的规则：**

- 勾选后，仅在所选时区内，从“Logged In Until 目标时间”到次日“每天自动执行时间”之间刷新，例如 18:00 至次日 09:00。起点包含，终点不包含：18:00 会刷新，09:00 不会。夏令时会自动处理。
- 窗口之外，定时器触发时直接跳过，刷新频率仍按设置的分钟数计时。
- 取消勾选后，恢复为全天按频率刷新。
- 窗口只看时刻，不区分星期，因此周末白天（如周六 09:00 至 18:00）不在窗口内，不会刷新。
- 若目标时间早于或等于执行时间（如 06:00 对 09:00），窗口覆盖全天，会一直刷新。正常设置（目标时间晚于执行时间）不受影响。

### 注意事项

- **请自行确认结果。** 本工具仅用于辅助设置 Logged In Until 时间，请务必确认时间是否已成功设置。
- **休假前请设置 OOO。** 本工具依赖 THOT 的 OOO 设置。请在休假期间按要求设置 OOO 时段，并确保该时段覆盖工具的自动执行时间，以免在休假期间仍被设置 Logged In Until 时间。
- **注意中国节假日调休。** 遇到节假日和调休工作日时，请相应调整 OOO 时段或执行日。

### 版本历史

| 版本 | 更新内容 |
| --- | --- |
| 0.4.4 | 新增“仅在非工作时间自动刷新”选项（Edge 版和 Firefox 版）。 |
| 0.4.3 | 新增“执行日（星期）”设置。 |
| 0.4.1 | 新增自动刷新 Salesforce 标签页功能。 |
| 0.3.0 | 支持按时区设置 Logged In Until 时间。 |

---

## English

### Overview

THOT Logged In Until Automator is a browser extension. Once you are logged in to Salesforce, it automatically updates your **Logged In Until** time every day at the time you choose, based on your settings.

### Download and Installation

| Browser | How to install |
| --- | --- |
| Microsoft Edge | [Install from Edge Add-ons](https://microsoftedge.microsoft.com/addons/detail/nkglpgcpgfpiigpkhlfjnndifnpgfngg) |
| Firefox | [Install from Firefox Add-ons](https://addons.mozilla.org/en-US/firefox/addon/thot-logged-in-until-automator/) |
| Google Chrome | Load manually via a workaround (see below) |

This tool is not published on the Chrome Web Store. Chrome users can use it as follows:

1. Download [THOTAutomator-GetCRX.ps1.txt](https://litbyte.github.io/docs/THOT/THOTAutomator-GetCRX.ps1.txt) and change the file extension to `.ps1`.
2. Run the file in PowerShell to download the Edge extension as a `.crx` file.
3. Load the `.crx` in Chrome:
   1. Unzip the `.crx` file to a local folder.
   2. Enter `chrome://extensions` in the address bar.
   3. Turn on **Developer mode** in the top-right corner.
   4. Click **Load unpacked** and select the unzipped folder.

### Settings

| Setting | Description |
| --- | --- |
| UI Language | Chinese, English, Japanese, Korean, French, Spanish, and German. |
| Salesforce Domain (My Domain) | Defaults to `ptc.lightning.force.com`; the default is used if left blank. For testing, you can use `ptc--test.sandbox.lightning.force.com`. |
| Time Zone | The time zone your settings apply to. All times and weekdays below are based on it. |
| Logged In Until Target Time | The new Logged In Until time to be set. |
| Daily Execution Time | The time of day at which the update runs. |
| Execution Days | The days of the week on which the update runs. Defaults to Monday through Friday. Clearing all days pauses execution. |
| Auto-Refresh Salesforce Tabs | How often, in minutes, open Salesforce tabs are refreshed. Defaults to 120 minutes. Turning this master switch off also greys out the option below and the refresh interval. |
| Auto-Refresh Only Outside Working Hours | Located to the right of "Auto-Refresh Salesforce Tabs" and checked by default. When checked, tabs are refreshed only outside working hours (rules below). |

### Notifications

Each time the update runs, a notification appears in the bottom-right corner of the browser:

| Situation | Notification |
| --- | --- |
| You are not logged in to Salesforce | User information cannot be found |
| The update succeeds | Logged In Until was updated successfully |
| The current Logged In Until time has not expired | It has not expired yet |
| You are in an OOO (Out of Office) period set in THOT | You are currently OOO |

### Why Auto-Refresh?

Salesforce uses single sign-on (SSO) and logs you out automatically after a period of inactivity. **Auto-Refresh Salesforce Tabs** reloads the pages at the interval you set to keep you logged in. This lets the browser update your Logged In Until time every day without you having to log in to Salesforce manually each day.

**Rules for "Auto-Refresh Only Outside Working Hours":**

- When checked, tabs are refreshed only within the selected time zone, from the Logged In Until Target Time to the Daily Execution Time of the next day, for example 18:00 to 09:00 the next day. The start is inclusive and the end is exclusive: 18:00 refreshes, 09:00 does not. Daylight saving time is handled automatically.
- Outside this window, the timer simply skips the refresh, and the refresh interval keeps counting in the configured number of minutes.
- When unchecked, tabs are refreshed all day at the configured interval.
- The window considers the time of day only, not the day of the week. Weekend daytime (for example, Saturday 09:00 to 18:00) falls outside the window, so no refresh happens then.
- If the target time is earlier than or equal to the execution time (for example, 06:00 versus 09:00), the window covers the whole day and tabs are always refreshed. A normal setup, where the target time is later than the execution time, is not affected.

### Important Notes

- **Verify the result.** This tool only assists you in setting the Logged In Until time. Please confirm that it has been set successfully.
- **Set your OOO before taking leave.** The tool relies on the OOO settings in THOT. Set your OOO period as required, and make sure it covers the daily execution time so that Logged In Until is not set while you are away.
- **Watch for holidays in China.** Around public holidays and make-up workdays, adjust your OOO periods or execution days accordingly.

### Version History

| Version | Changes |
| --- | --- |
| 0.4.4 | Added the "Auto-Refresh Only Outside Working Hours" option (Edge and Firefox versions). |
| 0.4.3 | Added the Execution Days setting. |
| 0.4.1 | Added auto-refresh for Salesforce tabs. |
| 0.3.0 | Added time-zone-based setting of the Logged In Until time. |

---

## 日本語

### 概要

THOT Logged In Until Automator はブラウザー拡張機能です。Salesforce にログインした後、ユーザーの設定に従って、毎日指定した時刻に **Logged In Until** の時刻を自動更新します。

### ダウンロードとインストール

| ブラウザー | インストール方法 |
| --- | --- |
| Microsoft Edge | [Edge アドオンからインストール](https://microsoftedge.microsoft.com/addons/detail/nkglpgcpgfpiigpkhlfjnndifnpgfngg) |
| Firefox | [Firefox Add-ons からインストール](https://addons.mozilla.org/en-US/firefox/addon/thot-logged-in-until-automator/) |
| Google Chrome | 回避策で手動読み込み（下記参照） |

本ツールは Chrome ウェブストアでは公開していません。Chrome では次の方法で利用できます。

1. [THOTAutomator-GetCRX.ps1.txt](https://litbyte.github.io/docs/THOT/THOTAutomator-GetCRX.ps1.txt) をダウンロードし、拡張子を `.ps1` に変更します。
2. PowerShell でこのファイルを実行し、Edge 版の拡張機能を `.crx` ファイルとしてダウンロードします。
3. Chrome で `.crx` を読み込みます。
   1. `.crx` ファイルをローカルフォルダーに展開します。
   2. アドレスバーに `chrome://extensions` を入力して開きます。
   3. 右上の**デベロッパー モード**を有効にします。
   4. **パッケージ化されていない拡張機能を読み込む**（Load unpacked）をクリックし、展開したフォルダーを選択します。

### 設定項目

| 設定項目 | 説明 |
| --- | --- |
| 表示言語 (UI Language) | 中国語、英語、日本語、韓国語、フランス語、スペイン語、ドイツ語に対応しています。 |
| Salesforce ドメイン (My Domain) | 既定値は `ptc.lightning.force.com` です。空欄の場合は既定値が使用されます。テストには `ptc--test.sandbox.lightning.force.com` を使用できます。 |
| タイムゾーン | 設定の基準となるタイムゾーンを選択します。以下の時刻と曜日は、すべてこのタイムゾーンが基準です。 |
| Logged In Until の目標時刻 | 更新後の Logged In Until の時刻を指定します。 |
| 毎日の自動実行時刻 | 更新処理を毎日実行する時刻を指定します。 |
| 実行曜日 | 更新を実行する曜日を選択します。既定は月曜日から金曜日です。すべて未選択にすると、実行が一時停止されます。 |
| Salesforce タブの自動更新 | 開いている Salesforce タブを再読み込みする間隔（分）を指定します。既定は 120 分です。このマスタースイッチをオフにすると、下のオプションと更新間隔もグレーアウトされます。 |
| 非勤務時間のみ自動更新 | 「Salesforce タブの自動更新」の右側にあり、既定でオンです。オンの場合、非勤務時間にのみ更新します（ルールは下記）。 |

### 実行結果の通知

更新処理を実行すると、ブラウザーの右下に結果が通知されます。

| 状況 | 通知内容 |
| --- | --- |
| Salesforce にログインしていない | ユーザー情報が見つかりません |
| 更新に成功した | Logged In Until の時刻が正常に更新されました |
| 現在の Logged In Until が期限切れになっていない | まだ期限切れではありません |
| THOT で設定した OOO（不在）期間中である | 現在 OOO 期間中です |

### 自動更新の目的

Salesforce は SSO（シングル サインオン）でログインするため、一定時間操作がないと自動的にログアウトされます。**Salesforce タブの自動更新**は、指定した間隔でページを再読み込みしてログアウトを防ぎます。これにより、毎日手動で Salesforce にログインしなくても、ブラウザーが Logged In Until の時刻を毎日自動更新できます。

**「非勤務時間のみ自動更新」のルール：**

- オンの場合、選択したタイムゾーンで、「Logged In Until の目標時刻」から翌日の「毎日の自動実行時刻」までの間だけ更新します（例：18:00 から翌日 09:00）。開始時刻は含み、終了時刻は含みません。18:00 は更新され、09:00 は更新されません。夏時間は自動的に考慮されます。
- この時間帯の外では、タイマーが作動しても更新をスキップします。更新間隔は設定した分数のまま数え続けます。
- オフにすると、従来どおり終日、設定した間隔で更新します。
- 時間帯は時刻のみで判定し、曜日は区別しません。そのため、週末の日中（例：土曜日 09:00 から 18:00）は対象外となり、更新されません。
- 目標時刻が実行時刻より前、または同じ場合（例：06:00 と 09:00）は、時間帯が終日をカバーし、常に更新されます。通常の設定（目標時刻が実行時刻より後）には影響しません。

### 注意事項

- **結果を必ず確認してください。** 本ツールは Logged In Until の設定を補助するものです。正しく設定されたかどうかは、ご自身で確認してください。
- **休暇前に OOO を設定してください。** 本ツールは THOT の OOO 設定に依存しています。休暇中は所定のとおり OOO 期間を設定し、その期間が自動実行時刻を含むことを確認してください。休暇中に Logged In Until が設定されることを防げます。
- **中国の祝日にご注意ください。** 祝日や振替出勤日には、OOO 期間または実行曜日を適宜調整してください。

### バージョン履歴

| バージョン | 変更内容 |
| --- | --- |
| 0.4.4 | 「非勤務時間のみ自動更新」オプションを追加しました（Edge 版・Firefox 版）。 |
| 0.4.3 | 「実行曜日」の設定を追加しました。 |
| 0.4.1 | Salesforce タブの自動更新機能を追加しました。 |
| 0.3.0 | タイムゾーンを指定して Logged In Until の時刻を設定する機能を追加しました。 |
