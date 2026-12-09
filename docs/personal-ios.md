# MyRPGPlayer の開発とインストール

MyRPGPlayer は、iPhone と iPad 向けの個人用ゲームプレイヤーです。Empo の非公式な改変版です。Empo の著作権、GPLv3 と追加条項、同梱ライブラリの表示は［設定］→［オープンソースライセンス］から確認できます。

## Windows から iPhone に入れる

1. 非公開の `MyRPGPlayer` リポジトリで［Actions］→［MyRPGPlayer iOS］を開き、`main` から［Run workflow］を実行します。支払い方法の登録がある場合は、GitHub の Billing にある Actions の使用量と超過停止の設定を確認してください。成果物は 3 日間保存されます。[GitHub Actions の課金](https://docs.github.com/en/billing/concepts/product-billing/github-actions)
2. 成功した実行の［Artifacts］から `MyRPGPlayer-ios` をダウンロードして ZIP を展開します。`MyRPGPlayer-ios.ipa` がインストール用ファイルです。`Get-FileHash .\MyRPGPlayer-ios.ipa -Algorithm SHA256` の値を `SHA256SUMS.txt` と比較できます。
3. AltStore Classic の公式手順に沿って Windows に AltServer を導入し、USB で接続した iPhone を信頼します。iPhone で開発者モードを有効にし、Apple Account のサインインと開発者の信頼を端末上で済ませます。[AltStore の Windows 向け手順](https://faq.altstore.io/altstore-classic/how-to-install-altstore-windows)
4. IPA を iPhone の「ファイル」に移し、AltStore Classic の［My Apps］→［＋］から選びます。無料の Apple Account で署名したアプリは 7 日ごとに AltStore で更新します。これは Apple の署名期限で、ゲームのプレイ時間には上限がありません。[AltStore Classic の使い方](https://faq.altstore.io/altstore-classic/your-altstore)

Windows にある IPA を直接入れる場合は、Shift キーを押しながらタスクトレイの AltServer を開き、［Sideload .ipa…］を選べます。この方法では、無料署名の期限が来る前に同じ IPA を再インストールします。[AltServer のリリースノート](https://faq.altstore.io/release-notes/altserver)

## ゲームを取り込む

アプリのライブラリで追加ボタンを押し、デバイス上のゲームフォルダかアーカイブを選びます。フォルダには `Game.exe`、`Data`、`www` など、配布版のディレクトリ構成をそのまま残します。ZIP、7z、RAR、JoiPlay 形式、一部の自己解凍 EXE に対応します。取り込みで開けない EXE は Windows 側で展開し、展開後のフォルダを渡してください。XP・VX・VX Ace で RTP を求められたら［設定］→［RPG Maker ファイル］で、別途取得した必要な RTP を追加します。

ゲームとセーブは本体の「ファイル」→「この iPhone 内」→「MyRPGPlayer」に置かれます。ゲーム終了後に `Games` と `Data`、存在すれば `Rescued Saves` を Windows にコピーすると、端末外にも保管できます。ゲームによってセーブ場所が異なるため、`Games` 内の該当フォルダもコピーしてください。

「ファイル」で ZIP や JGP を共有するときに MyRPGPlayer を選ぶと、ライブラリが開いてから取り込みが始まります。

## ベースの調査結果

| 項目 | 調査結果 |
| --- | --- |
| 初期チェックアウト | `main`、`b492e63`（Empo 0.13.2／ビルド 955）。調査時点で作業ツリーはクリーン。Git の gitlink と `.gitmodules` はなく、サブモジュールはなし。 |
| プロジェクト | `ios/Empo/project.yml` が XcodeGen の定義。iOS の SwiftUI/UIKit、Objective-C と C/C++ のブリッジ、macOS ターゲットを含む。iOS の設定値は 17.0、実機は arm64。各コアと端末の組み合わせは実機で確認する。 |
| ゲームエンジン | XP・VX・VX Ace は mkxp-z と Ruby 1.8／1.9／3.1。PSDK は LiteRGSS2/SFML と Ruby 2.5／3.0／3.2／3.3。MV/MZ は同梱のゲーム JavaScript を WKWebView で実行する。 |
| ビルド依存 | mkxp-z v38、PSDK v8、ANGLE `angle-2026-11-19` は SHA-256 で検証。GameProbe、Json5、libarchive、libmspack のほか、AppAuth、Automerge、Sentry はベースのソースをビルドするための依存として保持。個人版は OAuth や Sentry の設定を IPA に含めない。 |
| 既存の自動化 | 元の CI、リリース、Docs、PR 検査、依存更新、配布用ジョブは `.github/upstream-workflows/` に保存。個人版のワークフローは iOS IPA を［Actions］にアップロードする。 |
| IPA の生成 | macOS ランナーで XcodeGen、Swift テスト、`xcodebuild` の iOS 実機ビルド、アドホック署名、`Payload/Empo.app` の ZIP 化、IPA の監査を行う。内部の Xcode スキームと実行ファイルの名前は `Empo` を利用し、ホーム画面の表示は `MyRPGPlayer`、ID は `app.myrpgplayer.ios` を使う。 |
| Windows で行う作業 | ソース編集、Git 操作、Swift の共通パッケージのテスト、ワークフローの操作、成果物の取得、再署名とインストール。iOS SDK を使うコンパイルと IPA の監査は macOS ランナーで実行する。 |

## 設計と互換性

- ゲームは同梱したコアと端末内のファイルで動きます。個々のゲームやプラグインが独自のサーバーを要求する場合、その部分はゲーム側の実装に従います。
- 個人アカウントで署名する構成に合わせて、App Group とファイルプロバイダ拡張を使わず、アプリ自身の Documents に保存します。これにより、既存の Files 連携で取り込み・持ち出しができます。
- 標準対象は ArkRPG と共通の XP・VX・VX Ace・MV・MZ です。ライブラリの検索や並べ替え、ゲーム別タッチ操作、横画面、コントローラ接続がベースにあります。iOS 16 対応、WebM の取り込み時変換、ウィジェット、MV/MZ プラグイン管理は未実装です。[ArkRPG の機能一覧](https://apps.apple.com/us/app/arkrpg-rpg-maker-game-player/id6757788340)
- RGSS/PSDK の実行後に別の Ruby ゲームへ切り替えるには、アプリスイッチャーで MyRPGPlayer を終了して開き直します。任意の Windows DLL、RPG Maker 2000／2003、配布時の特殊な暗号化、Windows 専用プラグインは別途検証が必要です。

### 実機での確認項目

1. ホーム画面で名前とアイコンを確認し、初回起動からライブラリを開く。
2. XP、VX、VX Ace、MV、MZ の手持ちのタイトルをそれぞれ取り込む。RTP の必要なタイトルでは、本体から RTP を追加する。
3. 機内モードで起動、画面切り替え、音声、タッチ操作、セーブ、完全終了後の再読み込みを確認する。
4. キーボードやコントローラを使うタイトルでは実際に操作する。不具合があれば、ゲーム、エンジン、OS、再現手順とローカルログを記録する。
