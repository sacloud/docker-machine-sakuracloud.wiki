# スタンドアロンモード

## 概要

`docker-machine-driver-sakuracloud`バイナリを直接実行することでスタンドアロンモードで起動します。

このモードでは、`docker-machine create`コマンドで指定するオプションをあらかじめ指定/保持しておくことができます。

## スタンドアロンモードで利用出来るコマンド

| コマンド        | 説明                    |
|----------------|------------------------|
| `list`         | 設定値の一覧表示          |
| `set`          | 値の設定                |
| `clear`        | 値のクリア               |
| `info`         | 設定値、説明などの詳細表示  |


## 各コマンドの詳細

### `list`コマンド

#### 動作

設定可能な値と現在の設定値を一覧表示します。

#### コマンド書式

```bash
docker-machine-driver-sakuracloud list
```

#### 表示項目

  - `NAME` : 項目名、create時のコマンドラインオプションから`--sakuracloud-`を除いた名前となっています。
  - `VALUE FROM` : 現在の設定値がどこで設定されているかを示します。以下の値をとります。
    - `(Default)` : 現在設定されている値はなく、それぞれのオプションのデフォルト値が使われます。
    - `Environment` : 環境変数にて設定されている項目
    - `File` : スタンドアロンモードで設定されている項目 
  - `CURRENT SETTING` : 現在の設定値

### `set`コマンド

#### 動作

指定の項目に値を設定します。

#### コマンド書式

```bash
docker-machine-driver-sakuracloud set [parameter name] [value]
```

[parameter name] : 設定したい項目名
[value]          : 設定値

項目名は`list`コマンドにて確認してください。


### `clear`コマンド

#### 動作

指定の項目の設定値をクリアします。

#### コマンド書式

```bash
docker-machine-driver-sakuracloud clear [parameter name]
```

[parameter name] : 設定したい項目名

項目名は`list`コマンドにて確認してください。

### `info`コマンド

#### 動作

指定の項目の現在の設定値、詳細な説明を表示します。

#### コマンド書式

```bash
docker-machine-driver-sakuracloud info [parameter name]
```

[parameter name] : 設定したい項目名

項目名は`list`コマンドにて確認してください。

