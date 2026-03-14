# pwa-sample

PWA + Tailscale Serve でスマホからアクセスする実験。

## 起動方法

```bash
./serve.sh
```

これだけで:
1. `localhost:3000` で HTTP サーバー起動
2. `tailscale serve` でスマホからアクセス可能に

## スマホでインストール

1. スマホのブラウザで表示された Tailscale URL にアクセス
2. 「ホーム画面に追加」（iOS Safari: 共有ボタン → ホーム画面に追加）
3. ホーム画面のアイコンから起動 → ネイティブアプリっぽく使える
