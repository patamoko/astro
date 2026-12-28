---
title: Vue3 学習ノート
link: vue3-study-notes
sticky: true
catalog: true
lang: ja
date: 2026-03-14 18:30:00
description: 本記事では Vue3 の核心概念、使い方、高度な機能を詳しく紹介します。Vue3 の利点、基本用法、ディレクティブシステム、コンポーネント開発、Composition API、ルーティング、状態管理などを含む、総合的な Vue3 学習ガイドです。
tags:
  - フロントエンド
  - Vue3
  - ノート
categories:
  - ノート
  - フロントエンド
  - Vue3
---


# <span style="color: #1f2937;">1.Vue とは</span>

## <span style="color: pink;">1.1 プログレッシブフレームワークとは</span>

簡単に言うと、コア部分だけを使ってもプロジェクトは完全に作れますが、公式はさらに多くのツールなどを提供しており、自分のニーズに応じて選んで使うことができます

セットメニューと単品注文の違いのようなもので、例えば火鍋のセットを買う場合、プログレッシブフレームワークはまず鍋のスープだけ頼んで、他に食べたいものは後から注文するというイメージです。非プログレッシブな場合はセットをそのまま渡され、食べたいかどうかに関係なく全部出されるようなものです

## <span style="color: pink;">1.2 なぜ Vue を使うのか</span>

1. <span style="color: #FF9800;">**データ駆動**</span>: Vue.js はリアクティブなデータバインディングとコンポーネントシステムを採用しており、DOM 要素を手動で操作するのではなく、アプリケーションの状態を変更することで UI を自動的に更新できます。
2. <span style="color: #FF9800;">**コンポーネント化**</span>: Vue.js は UI を再利用可能なコンポーネントに分割することを推奨しており、コードの構成と管理が容易になります。
3. <span style="color: #FF9800;">**仮想 DOM**</span>: Vue.js は仮想 DOM 技術を利用して実際の DOM とのやり取りを最小化し、レンダリング性能を向上させます。
4. **仮想 DOM**: Vue.js は仮想 DOM 技術を利用して実際の DOM とのやり取りを最小化し、レンダリング性能を向上させます。

## <span style="color: pink;">1.3 Vue のバージョンについて</span>

Vue 2 は <span style="color: #F44336;">**2023 年 12 月 31 日**</span>にサポートを終了しました
Vue 2 は **2023 年 12 月 31 日**にサポートを終了しました

## <span style="color: pink;">1.4 Vue3 フルスタックセット</span>

- <span style="color: #9C27B0;">vue-router (4.x)</span>
- <span style="color: #9C27B0;">Pinia</span>
- <span style="color: #9C27B0;">Vite (5.x)</span>
- <span style="color: #9C27B0;">Element plus</span>
- Element plus

## <span style="color: pink;">1.5 Vue3 にはどんな利点があるのか</span>

- <span style="color: #4CAF50;">性能向上</span>、実行速度は vue2.x の約 1.5 倍
- <span style="color: #4CAF50;">サイズがより小さい</span>、オンデマンドコンパイルのサイズは vue2.x より小さくなります
- <span style="color: #4CAF50;">型推論</span>、Ts（typescript）をよりよくサポート
- <span style="color: #4CAF50;">高度な提供</span>、より低レイヤーの API を公開し、より先進的な組み込みコンポーネントを提供します
- <span style="color: #4CAF50;">Composition API</span>、ロジックをよりよく組織化し、カプセル化し、再利用できます
- Composition API、ロジックをよりよく組織化し、カプセル化し、再利用できます

## <span style="color: pink;">1.6 Vue3 の使用推奨</span>

- ビルドツールチェーン：Vue CLI -> <span style="color: #FF9800;">[Vite](https://vitejs.dev/)</span>
- 状態管理：Vuex -> <span style="color: #FF9800;">[Pinia](https://pinia.vuejs.org/)</span>
- IDE サポート：Vetur -> <span style="color: #FF9800;">[Volar](https://marketplace.visualstudio.com/items?itemName=johnsoncodehk.volar)</span>
- 新しいコマンドライン TypeScript サポート：<span style="color: #FF9800;">[vue-tsc](https://github.com/johnsoncodehk/volar/tree/master/vue-language-tools/vue-tsc)</span>

# <span style="color: #1f2937;">2.使い始める(ファイルを読み込む方式)</span>

ここでディレクティブが必要になります：
+++

```htm
<script src="https://unpkg.com/vue@3/dist/vue.global.js"></script>
```

すべての Vue アプリケーションは **createApp** 関数を通じて新しいアプリケーションインスタンスを作成します

> **createApp：**
>
> アプリケーションインスタンスを作成します。
>
> 最初の引数はルートコンポーネントです。2 番目の引数は省略可能で、ルートコンポーネントに渡す props です。

## <span style="color: pink;">2.1 基本的な使い方</span>

```html
<div id="app"></div>
<script>
  const { createApp } = Vue;
  const App = {
    template: `<h1>{{msg}}</h1>`,
    data() {
      return {
        msg: "hello vue3!",
      };
    },
  };
  createApp(App).mount("#app");
</script>
```

template は省略できます：

ルートコンポーネントに template オプションが設定されていない場合、Vue は自動的にコンテナの innerHTML をテンプレートとして使用します。

```html
<div id="app">{{msg}}</div>
<script>
  const { createApp } = Vue;
  const App = {
    data() {
      return {
        msg: "hello vue3!",
      };
    },
  };
  createApp(App).mount("#app");
</script>
```

もちろん、1 つのプロジェクトに複数の Vue インスタンスを同時に持つこともできます

```js
const app1 = createApp({
  /* ... */
});
app1.mount("#container-1");

const app2 = createApp({
  /* ... */
});
app2.mount("#container-2");
```

## <span style="color: pink;">2.2 テンプレート構文</span>

最も基本的なデータバインディングの形式はテキスト補間で、"Mustache" 構文（つまり二重中括弧）を使用します

```vue
<span>Message: {{ msg }}</span>
```

しかしこの書き方には問題があり、html タグを認識できません。以下のとおりです

```vue
<div id="app">{{ msg }}</div>
<script>
const { createApp, ref } = Vue;
createApp({
  data() {
    return {
      msg: "<h1>hahaha</h1>",
    };
  },
}).mount("#app");
</script>
```

ここでディレクティブが必要になります：

# <span style="color: #1f2937;">3.ディレクティブ</span>

> ディレクティブは `v-` を接頭辞として持ち、Vue が提供する特別な attribute であることを示します

## <span style="color: pink;">3.1 v-html</span>

```vue
    <div id="app" >
        <div v-html="msg"></div> <!--注意不要直接给容器元素加指令，因为挂载操作会替换掉里面的所有内容，包括你尝试插入的任何东西-->
    </div>
    <script>
        const { createApp, ref } = Vue
        createApp({
            data() {
                return {
                    msg: "<h1>hahaha</h1>"
                }
            }
        }).mount('#app')
    </script>
```

## <span style="color: pink;">3.2 v-text</span>

二重中括弧による補間と同等です

## <span style="color: pink;">3.3 v-bind</span>

### <span style="color: #475569;">3.3.1 基本的な使い方</span>

> 1 つまたは複数の attribute を動的にバインドします。コンポーネントの prop でもかまいません。

```vue
    <div id="app" >
        <div v-bind:class="a" v-bind:id="b"></div>
    </div>
    <script>
        const { createApp, ref } = Vue
        createApp({
            data() {
                return {
                   a:"title",
                   b:"box"
                }
            }
        }).mount('#app')
    </script>
```

省略形について：

1.v-bind は次のように省略できます：

```plain
			<div :id="b"></div>
```

2.attribute とバインドする値が同じ名前の場合、値は省略できます ==3.4 バージョンで追加==

```html
<div :id></div>
或者
<div v-bind:id></div>
```

### <span style="color: #475569;">3.3.2 複数の属性を同時にバインド</span>

```vue
    <div id="app" >
        <div v-bind="{id:a,class:b}"></div>
      	<!--
						缩写形式
					 <div :="{id:a,class:b}"></div>
				-->
    </div>
    <script>
        const { createApp, ref } = Vue
        createApp({
            data() {
                return {
                   a:"title",
                   b:"box"
                }
            }
        }).mount('#app')
    </script>
```

### <span style="color: #475569;">3.3.3 class のバインディング</span>

> 1.文字列にバインド

> 2.オブジェクトにバインド

```vue
<div :class="{ active: isActive }"></div>
isActive是布尔值
```

> 3.配列にバインド

```vue
<div :class="[activeClass, errorClass]"></div>
activeClass是字符串名字
```

### <span style="color: #475569;">3.3.4 style のバインディング</span>

> 1.文字列にバインド

> 2.オブジェクトにバインド

```vue
<div :style="{ color: activeColor, fontSize: fontSize + 'px' }"></div>
```

> 3.配列にバインド

```vue
<div :style="[baseStyles, overridingStyles]"></div>
```

### <span style="color: #475569;">3.3.4 動的な属性バインディング</span>

```vue
<!-- 动态 attribute 名 -->
<button v-bind:[key]="value"></button>
```

## <span style="color: pink;">3.4 v-on</span>

> 要素にイベントリスナーをバインドします

```vue
<!-- 方法处理函数 -->
<button v-on:click="doThis"></button>

<!-- 动态事件 -->
<button v-on:[event]="doThis"></button>

<!-- 内联声明 -->
<button v-on:click="doThat('hello', $event)"></button>

<!-- 缩写 -->
<button @click="doThis"></button>

<!-- 使用缩写的动态事件 -->
<button @[event]="doThis"></button>

<!-- 停止传播 -->
<button @click.stop="doThis"></button>

<!-- 阻止默认事件 -->
<button @click.prevent="doThis"></button>

<!-- 不带表达式地阻止默认事件 -->
<form @submit.prevent></form>

<!-- 链式调用修饰符 -->
<button @click.stop.prevent="doThis"></button>

<!-- 按键用于 keyAlias 修饰符-->
<input @keyup.enter="onEnter" />

<!-- 点击事件将最多触发一次 -->
<button v-on:click.once="doThis"></button>

<!-- 对象语法 -->
<button v-on="{ mousedown: doThis, mouseup: doThat }"></button>
```

> イベント修飾子

- `.stop` - `event.stopPropagation()` を呼び出します。
- `.prevent` - `event.preventDefault()` を呼び出します。
- `.capture` - キャプチャモードでイベントリスナーを追加します。
- `.self` - イベントが要素自身から発生した場合のみハンドラーをトリガーします。
- `.{keyAlias}` - 特定のキーが押された場合のみハンドラーをトリガーします。
- `.once` - ハンドラーを最大 1 回だけトリガーします。
- `.left` - マウスの左ボタンでのみハンドラーをトリガーします。
- `.right` - マウスの右ボタンでのみハンドラーをトリガーします。
- `.middle` - マウスの中ボタンでのみハンドラーをトリガーします。
- `.passive` - `{ passive: true }` で DOM イベントを付加します。

> イベントオブジェクトの処理
>
> インラインイベントハンドラー内でネイティブ DOM イベントにアクセスする必要がある場合があります。そのハンドラメソッドに特別な `$event` 変数を渡すか、インラインのアロー関数を使用できます：

> $event はキーワードなので、別の名前にすることはできません

```vue
<!-- 使用特殊的 $event 变量 -->
<button @click="warn('Form cannot be submitted yet.', $event)">
  Submit
</button>

<!-- 使用内联箭头函数 -->
<button @click="(event) => warn('Form cannot be submitted yet.', event)">
  Submit
</button>
```

## <span style="color: pink;">3.5 v-if</span>

> 基本的な使い方

```vue
<div v-if="type === 'A'">
  A
</div>
<div v-else-if="type === 'B'">
  B
</div>
<div v-else-if="type === 'C'">
  C
</div>
<div v-else>
  Not A/B/C
</div>
```

> template 上でも使用できます

```vue
<template v-if="ok">
  <h1>Title</h1>
  <p>Paragraph 1</p>
  <p>Paragraph 2</p>
</template>
```

## <span style="color: pink;">3.6 v-show</span>

違いは、`v-show` は DOM のレンダリング時にその要素を保持し、`v-show` はその要素の `display` という CSS プロパティを切り替えるだけである点です。

v-show は `<template>` 要素での使用をサポートしていません

## <span style="color: pink;">3.7 v-for</span>

> オブジェクトのループ

```vue
<li v-for="(value, key, index) in myObject">
  {{ index }}. {{ key }}: {{ value }}
</li>
```

> 配列のループ

```tsx
<li v-for="(item, index) in items">
  {{ index }} - {{ item.message }}
</li>

const items = ref([{ message: 'Foo' }, { message: 'Bar' }])

```

> 整数のループ

```tsx
<span v-for="n in 10">{{ n }}</span>
```

> template 上で v-for を使用

```vue
<ul>
  <template v-for="item in items">
    <li>{{ item.msg }}</li>
    <li class="divider" role="presentation"></li>
  </template>
</ul>
```

⚠️==`v-if` と `v-for` を同時に使用することは**推奨されません**==

これらが同じノードに同時に存在する場合、`v-if` は `v-for` よりも優先度が高くなります。つまり、`v-if` の条件は `v-for` スコープ内で定義された変数エイリアスにアクセスできません：

```vue
<!--
 这会抛出一个错误，因为属性 todo 此时
 没有在该实例上定义
-->
<li v-for="todo in todos" v-if="!todo.isComplete">
  {{ todo.name }}
</li>
```

✅推奨される方法

```vue
<template v-for="todo in todos">
  <li v-if="!todo.isComplete">
    {{ todo.name }}
  </li>
</template>
```

==[推奨](https://cn.vuejs.org/style-guide/rules-essential.html#use-keyed-v-for) 可能な限り常に `v-for` に `key` attribute を提供する==

> なぜ key を指定するのか？

> 配列の変化の変更について

1.インデックスで直接配列を変更しても問題ありません

2.以下のメソッドで変更しても問題ありません

- `push()`
- `pop()`
- `shift()`
- `unshift()`
- `splice()`
- `sort()`
- `reverse()`

注意：上記のメソッドはすべて元の配列を直接変更できますが、元の配列を直接変更できないメソッドもあります。例えば filter()`、`concat()`と`slice() などで、これらのメソッドはページの更新をトリガーしません

このような場合は、配列全体を能動的に再代入する必要があります

```js
this.items = this.items.slice(1, 3);
```

> オブジェクトの変更については、属性を直接変更したり、属性を追加したりしても問題ありません

## <span style="color: pink;">3.8 v-model</span>

```vue
<input v-model="text" />
```

**特殊なケース**

> 単一のチェックボックス、ブール型の値をバインド

```vue
<input type="checkbox" id="checkbox" v-model="checked" />
<label for="checkbox">{{ checked }}</label>
```

> 複数のチェックボックスを同じ配列または[集合](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Set)の値にバインド

> ラジオボタンを選択項目の値にバインド

> ドロップダウン選択ボックスを選択項目 option の値にバインド

> 特殊なケースとして、チェックボックスでは選択時の値を手動で変更できます

```vue
<input type="checkbox" v-model="toggle" true-value="yes" false-value="no" />
```

> true-value と false-value は Vue 特有の attributes で、v-model と組み合わせてのみ使用できます。ここでは toggle 属性の値が、選択時に 'yes'、選択解除時に 'no' に設定されます。v-bind で他の動的な値にバインドすることもできます：

### <span style="color: #475569;">修飾子</span>

> .lazy

デフォルトでは、v-model は input イベントごとにデータを更新します（IME の変換中の状態は例外）。lazy 修飾子を追加すると、change イベントごとにデータを更新するように変更できます：

```vue
<!-- 在 "change" 事件后同步更新而不是 "input" -->
<input v-model.lazy="msg" />
```

> .number

ユーザーの入力を自動的に数値に変換したい場合は、v-model の後に .number 修飾子を追加して入力を管理できます：

```vue
<input v-model.number="age" />
如果该值无法被 parseFloat() 处理，那么将返回原始值。
```

number 修飾子は、入力ボックスに type="number" がある場合に自動的に有効になります。

> .trim

デフォルトでユーザー入力の前後の空白を自動的に削除したい場合は、v-model の後に .trim 修飾子を追加できます：

```vue
<input v-model.trim="msg" />
```

# <span style="color: #1f2937;">4.算出プロパティ computed</span>

> 算出プロパティの値は、そのリアクティブな依存関係に基づいてキャッシュされます。算出プロパティは、そのリアクティブな依存関係が更新されたときだけ再計算されます

> 算出プロパティの値は直接変更しないでください

```js
export default {
  data() {
    return {
      a: "hello",
      b: "world",
    };
  },
  computed: {
    ab() {
      return this.a + this.b;
    },
  },
};
```

# <span style="color: #1f2937;">5.ウォッチャー watch</span>

```vue
<template>
  <h1>{{ a }}</h1>
  <button @click="fn">按钮</button>
</template>
<script>
export default {
  data() {
    return {
      a: "hello",
    };
  },
  methods: {
    fn() {
      this.a = "aaa";
    },
  },
  watch: {
    a() {
      console.log("a变了");
    },
  },
};
</script>
```

`watch` はデフォルトで浅い（shallow）です：監視されるプロパティは、新しい値が代入されたときにのみコールバック関数がトリガーされ、ネストされたプロパティの変更ではトリガーされません。すべてのネストされた変更を監視したい場合は、ディープウォッチャーが必要です：

```js
export default {
  watch: {
    someObject: {
      handler(newValue, oldValue) {
        // 注意：在嵌套的变更中，
        // 只要没有替换对象本身，
        // 那么这里的 `newValue` 和 `oldValue` 相同
      },
      deep: true,
    },
  },
};
```

# <span style="color: #1f2937;">6.コンポーネント</span>

## <span style="color: pink;">1.グローバル登録</span>

```js
const app = createApp(App);

// 全局注册组件
app.component("MyComponent", MyComponent);

app.mount("#app");
```

## <span style="color: pink;">2.ローカル登録</span>

コンポーネントは使用時にキャメルケースで記述します

```html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <title>Document</title>
    <script src="https://unpkg.com/vue@3/dist/vue.global.js"></script>
  </head>

  <body>
    <div id="app">
      <p>{{msg}}</p>
      <C hild />
    </div>
    <script>
      const { createApp } = Vue;
      const Child = {
        template: `<h1>{{msg}}</h1>`,
        data() {
          return {
            msg: "我是子组件",
          };
        },
      };
      const App = {
        data() {
          return {
            msg: "hello vue3!",
            toggle: false,
          };
        },
        components: {
          Child,
        },
      };
      createApp(App).mount("#app");
    </script>
  </body>
</html>
```

## <span style="color: pink;">3.コンポーネント間の値の受け渡し</span>

> 親から子へは props を通じて

```html
<div id="app">
  <p>{{msg}}</p>
  <child :a="msg" />
</div>
<script>
  const { createApp } = Vue;
  const Child = {
    props: ["a"],
    template: `<h1>{{msg}}{{a}}</h1>`,
    data() {
      return {
        msg: "我是子组件",
      };
    },
  };
  const App = {
    data() {
      return {
        msg: "hello vue3!",
        toggle: false,
      };
    },
    components: {
      Child,
    },
  };
  createApp(App).mount("#app");
</script>
```

> 子から親へはカスタムイベントを通じて

```html
<div id="app">
  <p>我是父组件{{msg}}</p>
  <child @fn="change" />
</div>
<script>
  const { createApp } = Vue;
  const Child = {
    props: ["a"],
    template: `<h1 @click="handle">我是子组件</h1>`,
    data() {
      return {
        msg: "我是子组件的数据",
      };
    },
    methods: {
      handle() {
        this.$emit("fn", this.msg);
      },
    },
  };
  const App = {
    data() {
      return {
        msg: "hello vue3!",
        toggle: false,
      };
    },
    methods: {
      change(data) {
        this.msg = data;
      },
    },
    components: {
      Child,
    },
  };
  createApp(App).mount("#app");
</script>
```

## <span style="color: pink;">3.スロット</span>

コンポーネントを二重タグで書ける以上、コンポーネント内に何かを書きたいと思うでしょう。例えば

```vue
<my-child>hello vue3</my-child>
```

しかしこの書き方は当然有効になりません。my-child コンポーネント自体が一大 HTML 構造を表しているからです。ここでスロットを使う必要があります

> 1.スロットの基本的な使い方

```html
<div id="app">
  <p>{{msg}}</p>
  <child> <h1>hello vue3</h1></child>
</div>
<script>
  const { createApp } = Vue;
  const Child = {
    template: `<h1>
                 <slot></slot>
                我是子组件     
                </h1>`,
  };
  const App = {
    data() {
      return {
        msg: "我是父组件",
      };
    },
    components: {
      Child,
    },
  };
  createApp(App).mount("#app");
</script>
```

slot の中にも内容を書くことができ、コンポーネント呼び出し時に具体的な内容が渡されなかった場合は、slot 内のデフォルトの内容が使用されます

```js
const Child = {
  template: `<h1>
                 <slot>8888</slot>
                我是子组件     
                </h1>`,
};
```

> 2.名前付きスロット

複数のスロットを定義し、コンポーネントタグ内の異なる内容を異なる位置にレンダリングできます

slot に name 属性を設定し、コンポーネントタグ内で template を設定してレンダリングしたい内容を包み、v-slot:name で名前を設定します

デフォルトで名前が指定されていないスロットの名前は default です

```html
<div id="app">
  <p>{{msg}}</p>
  <child>
    <!--v-slot:before可以简写为 #before-->
    <template v-slot:before>
      <h1>hello vue3</h1>
    </template>
    <template v-slot:after>
      <h1>hahahaha</h1>
    </template>
  </child>
</div>
<script>
  const { createApp } = Vue;
  const Child = {
    template: `<h1>
                 <slot name="before"></slot>
                我是子组件     
                <slot name="after"></slot>
                </h1>`,
  };
  const App = {
    data() {
      return {
        msg: "我是父组件",
      };
    },
    components: {
      Child,
    },
  };
  createApp(App).mount("#app");
</script>
```

> 3.条件付きスロット

スロットが存在するかどうかで特定の内容をレンダリングしたい場合があります。

[$slots](https://cn.vuejs.org/api/component-instance.html#slots) プロパティと [v-if](https://cn.vuejs.org/guide/essentials/conditional.html#v-if) を組み合わせて実現します

この方法により、空の HTML タグのレンダリングを避け、DOM 構造を最適化し、ページをよりすっきりさせることができます。条件付きスロットの使用は、ページのパフォーマンス向上にも役立ち、不要なレンダリング計算を避けることができます。

```html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <title>Document</title>
    <script src="https://unpkg.com/vue@3/dist/vue.global.js"></script>
    <style>
      .before {
        color: red;
      }
      .after {
        color: blue;
      }
    </style>
  </head>

  <body>
    <div id="app">
      <p>{{msg}}</p>
      <child>
        <template v-slot:before>
          <h1>hello vue3</h1>
        </template>
        <template v-slot:after>
          <h1>hahahaha</h1>
        </template>
      </child>
    </div>
    <script>
      const { createApp } = Vue;
      const Child = {
        template: `<h1>
                <div v-if="$slots.before" class="before">
                     <slot name="before"></slot>    
                </div>
                
                我是子组件 
                <div v-if="$slots.after" class="after">
                     <slot name="after"></slot>    
                </div>    
               
                </h1>`,
      };
      const App = {
        data() {
          return {
            msg: "我是父组件",
          };
        },
        components: {
          Child,
        },
      };
      createApp(App).mount("#app");
    </script>
  </body>
</html>
```

> 4.動的スロット

```vue
<base-layout>
  <template v-slot:[dynamicSlotName]>
    ...
  </template>

  <!-- 缩写为 -->
  <template #[dynamicSlotName]>
    ...
  </template>
</base-layout>
```

> 5.スコープ付きスロット

下図のように、スロット内でコンポーネント内部の a に直接アクセスすることはできません。ここは親コンポーネントのスコープに属するからです

そのため、スロット内でコンポーネント自身のデータにアクセスしたい場合も、属性のような方法で渡す必要があります

名前なしスロットの書き方でも、template で包む必要があり、v-slot ディレクティブは通常のタグに直接作用することはできません

# <span style="color: #1f2937;">7.スキャフォールドでプロジェクトを作成</span>

> **1.vue-cli**

Vue 3 の場合は、npm で利用可能な Vue CLI v4.5 を @vue/cli として使用する必要があります

アップグレードするには、最新バージョンの @vue/cli をグローバルに再インストールする必要があります：

```bash
npm install -g @vue/cli
# <span style="color: #1f2937;">或</span>
yarn global add @vue/cli
```

> **2.vite**（Vue 公式推奨）
>
> 現在、Vue 3 プロジェクトの新しいビルドツールチェーンとして[Vite](https://vitejs.dev/)を推奨しています。Vite は新しいビルドツールで、非常に高速なサーバー起動とホットアップデート性能を提供します。もともと Vue チームによって作成されましたが、現在はクロスフレームワークのツールです

Vite は Web 開発用のビルドツールで、ネイティブ ES モジュールのインポート方式により、稲妻のようなコールドサーバー起動を実現できます。

**使用：**

```bas
 npm init vue@latest
 //这一指令将会安装并执行 create-vue，它是 Vue 官方的项目脚手架工具
```

## <span style="color: pink;">プロジェクトファイルの解説</span>

**Vue3 のプロジェクトコンポーネントではルートノードを持つ必要はありませんが、ルート要素を追加しないとエディタがデフォルトでエラーを出すため、以下の設定が必要です**

==vue3 の単一ファイルコンポーネントはデフォルトエクスポートです==

操作後にエディタを再起動すれば完了です

App.vue ファイルの内容は今は理解できないかもしれませんが、自分で新しい App.vue を作成し、元のものは一旦 App2.vue と名付けて、後で説明します

# <span style="color: #1f2937;">8.コンポジション API(Composition API)</span>

> Vue のコンポーネントは 2 つの異なるスタイルで書くことができます：**Options API** と **Composition API**。
>
> 私たちが以前使用していた方法は Options API で、vue3 でも引き続き正常に使用できますが、Composition API の使用がより推奨されます

## <span style="color: pink;">1.setup オプション</span>

> setup は vue3 で新しく追加されたライフサイクル関数です
>
> setup は beforeCreate の前に位置し、created と beforeCreate の代わりに使用されます。
>
> setup 関数が実行される時点ではプロジェクトはまだ初期化されていないため、data や methods のデータにアクセスできません
>
> console.log(this) は undefind と表示されます。

vue3 と vue2 の違いは、data、methods などのコードブロックを書く必要がなく、すべてを setup で返すことができる点です

> **1.setup は 2 種類の値を返すことができます：**

1.オブジェクトを返す：オブジェクト内の属性、メソッドはテンプレートで直接使用できます（重要）

```vue
<template>
  <h1>{{ msg }}</h1>
  <button @click="fn">更改</button>
</template>
<script>
export default {
  name: "App",
  setup() {
    let msg = "hello"; //但是注意此时的数据其实不是响应式的数据，我们后面会说
    function fn() {
      alert(msg);
    }
    return {
      msg,
      fn,
    };
  },
};
</script>
```

2.レンダー関数を返す：レンダリング内容をカスタマイズできます（実は render 関数のこと）。注意：レンダー関数は優先度が高く、テンプレート内の他の内容を置き換えます（理解しておく程度）

```vue
<template>
  <h1>{{ msg }}</h1>
  <button @click="fn">更改</button>
</template>
<script>
import { h } from "vue";

export default {
  name: "App",
  setup() {
    return () => h("h1", "我是自定义内容");
  },
};
</script>
```

> **2.vue2 の設定では vue3 の設定内の属性とメソッドを読み取ることができます**

```vue
<template>
  <h1>{{ msg }}</h1>
  <button @click="tips">更改</button>
</template>
<script>
export default {
  name: "App",
  data() {
    return {
      age: 18,
    };
  },
  methods: {
    tips() {
      console.log(this.msg); //正常读取setup中定义的msg
      this.fn(); //正常读取setup中定义的fn
    },
  },
  setup() {
    let msg = "hello";
    function fn() {
      alert(msg);
    }
    return {
      msg,
      fn,
    };
  },
};
</script>

<style></style>
```

> **3.vue3 の設定では vue2 の設定内の属性とメソッドを読み取ることはできません**

```vue
<template>
  <h1>{{ msg }}</h1>
  <button @click="fn">更改</button>
</template>
<script>
export default {
  name: 'App',
  data(){
    return{
      age:18
    }
  }，
  setup(){
    let msg="hello";
    function fn(){
     	console.log(this.age) //undefined 读取不到age
    }
    return {
      msg,fn
    }
  }
}
</script>
```

> 4.setup の引数：最初の引数は props

考えてみてください。通常、コンポーネントで親コンポーネントから渡されたデータを読むときは this.属性名 で props を読み取りますが、setup 関数では this にアクセスできないので、属性を取得できないのでしょうか。そこで setup の最初の引数を通じて属性を取得できます

**props：値はオブジェクトで、コンポーネント外部から渡され、かつコンポーネント内部で受け取ることを宣言した属性を含みます**

```vue
props: { msg: String }, setup(props){ console.log(2,props) }
```

事例：

==App.vue==

```vue
<template>
  <h1>{{ msg }}</h1>
  <child title="666666"></child>
</template>
<script>
import Child from "./Child.vue";
export default {
  setup() {
    let msg = "hello";
    function fn() {
      alert(msg);
    }
    return {
      msg,
      fn,
    };
  },
  components: {
    Child,
  },
};
</script>
```

==Child.vue==

```vue
<template>
  <div>我是子组件</div>
</template>

<script>
export default {
  props: ["title"],
  setup(props) {
    //注意
    console.log("子组件", props.title); //666666
    return {};
  },
};
</script>
```

==props オブジェクトを分割代入すると、分割代入された変数はリアクティブ性を失うことに注意してください。そのため、props.xxx の形式でその中の props を使用することを推奨します。==

==props オブジェクトを分割代入する必要がある場合、またはある prop を外部関数に渡してリアクティブ性を保つ必要がある場合は、toRefs() と toRef() という 2 つのユーティリティ関数を使用できます：==

> 2 番目の引数 context は主に attr slots emit を含みます

このコンテキストオブジェクトは非リアクティブで、安全に分割代入できます：

```vue
export default { setup(props, { attrs, slots, emit, expose }) { ... } }
```

- attrs：
  - この属性は props で受け取ることを宣言していないすべてのオブジェクトです。
    props を使って値を取得する場合、同時に props で取得したい値を宣言していると：取得される値は undefined になります

```js
  // props: {
  //   msg: String
  // },
  setup(props,context){
    console.log(2,context.attrs.msg)//Welcome to Your Vue.js App
  }
```

- slots

```vue
<!--App.vue-->
<template>
  <img alt="Vue logo" src="./assets/logo.png" />
  <HelloWorld msg="Welcome to Your Vue.js App">
    <template v-slot:before>
      <h1>before</h1>
    </template>
    <template v-slot:after>
      <h1>after</h1>
    </template>
  </HelloWorld>
</template>
<!--HelloWorld.vue-->

<template>
  <div>
    <slot name="before"></slot>
    我是子组件
    <slot name="after"></slot>
  </div>
</template>
<script>
setup(props,context){
   console.log(99,context.slots.before())//返回元素对象
}
</script>
```

- emit

```js
  setup(props,context){
    function change(){
      context.emit("myfn")
    }
    return{
      change
    }
  }

//HelloWorld.vue
<HelloWorld msg="Welcome to Your Vue.js App" @myfn="fn"/>
```

==attrs と slots はどちらもステートフルなオブジェクトで、常にコンポーネント自身の更新に伴って更新されます。つまり、それらを分割代入することは避け、常に attrs.x や slots.x の形式でその中の属性を使用すべきです。また、props とは異なり、attrs と slots の属性はリアクティブではないことに注意してください。==

## <span style="color: pink;">2.ref</span>

以下の事例では、age を変更してもページは変化しません。age はこの時点ではリアクティブなデータではないからです

```vue
<template>
  <h1>{{ age }}</h1>
  <button @click="fn">更改</button>
</template>
<script>
export default {
  name: "App",
  setup() {
    let age = 20;
    function fn() {
      age = 30; //点击时，页面无变化。实际上数据已经改了，只是页面没有更新。
      //console.log(age) 结果是30说明数据已经被改了
    }
    return {
      age,
      fn,
    };
  },
};
</script>
```

では、非リアクティブなデータをリアクティブなデータに設定するにはどうすればよいでしょうか？

> ref を使って age をラップします
>
> 変更時は 変数名.value の構文を使用します

> ### <span style="color: #475569;">ref()</span>
>
> 内部の値を受け取り、リアクティブで変更可能な ref オブジェクトを返します。このオブジェクトは内部の値を指す .value という属性を 1 つだけ持ちます。

```vue
<template>
     <h1>{{age}}</h1> <!--在模板中使用 ref 时，我们不需要附加 .value，ref 会自动解包->
     <button @click="fn">更改</button>
</template>
<script>
import { ref } from 'vue';
export default {
  name: 'App',
  setup(){
    let age=ref(20);//经过ref包裹后返回值是一个对象
    function fn(){
      console.log(age)
      //{__v_isShallow: false, dep: Set(1), __v_isRef: true, _rawValue: 20, _value: 20}
      age.value=30; //// 在 JavaScript 中需要 .value
    }
    return {
      age,fn
    }
  }
}
</script>

```

==Tips:==

Vue 3 では、ref 関数の戻り値は確かにラッパーオブジェクトで、このラッパーオブジェクトは以下の属性を持ちます：

- \_\_v_isRef：ブール値で、このオブジェクトが Vue の ref オブジェクトであることを識別します。
- \_value：ref の実際の値を格納する属性。
- dep：Set インスタンスで、この ref を購読している依存項目を追跡します。
- \_\_v_isShallow：ブール値で、浅いプロキシを使用しているかどうかを識別します。
- \_rawValue：ラップされていない元の値（非リアクティブ）を格納します。

これらの追加属性は、Vue が内部的に ref オブジェクトのリアクティブ機能を実現し、依存項目を追跡するために使用します。コンソールで ref オブジェクトを出力するとこれらの属性が表示され、ref の内部実装の詳細をよりよく理解できます。ただし、ユーザーが ref を使用する際は、単純なオブジェクトとして扱い、`.value` を通じてその値を読み書きすればよいだけです。

> 参照データ型の場合、ref でラップできるのでしょうか？検証の結果、可能です
>
> オブジェクトを ref に代入すると、そのオブジェクトは [reactive()](https://cn.vuejs.org/api/reactivity-core.html#reactive) によって深いリアクティブ性を持つオブジェクトに変換されます。

```vue
<template>
  <h1>{{ person.name }}</h1>
  <h1>{{ person.age }}</h1>
  <button @click="fn">更改</button>
</template>
<script>
import { ref } from "vue";
export default {
  name: "App",
  setup() {
    let person = ref({ name: "小明", age: 18 });
    function fn() {
      console.log(person.value); //Proxy{name: '小明',age: 18}
      person.value.name = "小红";
    }
    return {
      person,
      fn,
    };
  },
};
</script>
```

> **ref はその値を深いリアクティブにします**
>
> ネストされたオブジェクトや配列を変更しても、変更は検出されます

==App.vue==

```vue
<template>
  <h1>{{ obj }}</h1>
  <button @click="changeName">更改</button>
</template>
<script>
import { ref } from "vue";
export default {
  setup() {
    let obj = ref({ name: "小明", age: 18, like: ["吃饭", "睡觉"] });
    function changeName() {
      obj.value.name = "小红";
      obj.value.like[0] = "打游戏";
    }
    return {
      obj,
      changeName,
    };
  },
};
</script>
```

> **ref 関数のまとめ**

- 受け取るデータは基本型でもオブジェクト型でもかまいません。
- オブジェクト型のデータ：内部的に Vue3.0 の新しい関数---**reactive 関数**を「頼り」にします。

## <span style="color: pink;">3.reactive</span>

> reactive の引数はオブジェクト(json/arr)でなければなりません
>
> - Vue2 ではリアクティブデータは defineProperty を通じて実現されていました.
> - 一方 Vue3 ではリアクティブデータは ES6 の Proxy を通じて実現されています
> - reactive もデフォルトで深い監視です

```vue
<template>
  <h1>{{ person.name }}</h1>
  <h1>{{ like }}</h1>
  <button @click="fn">更改</button>
  <button @click="fn2">更改爱好</button>
</template>
<script>
import { reactive } from "vue";
export default {
  name: "App",
  setup() {
    let person = reactive({ name: "小明", age: 18 });
    let like = reactive(["唱", "跳", "篮球"]); //对于数组来说也是没问题的
    function fn() {
      console.log(person); //Proxy{name: '小明',age: 18}
      person.name = "小红";
    }
    function fn2() {
      like[0] = "rap"; //可以直接通过角标更改，vue2做不到
    }
    return {
      person,
      fn,
      like,
      fn2,
    };
  },
};
</script>
```

> **ref と reactive の比較**

- **データ定義の観点からの比較：**

​ ref は：基本データ型を定義するために使用
​ reactive は：オブジェクト（または配列）型データを定義するために使用
​ 備考：ref でもオブジェクト（または配列）型データを定義できます。内部的に自動的に reactive を通じてプロキシオブジェクトに変換されます

- **使用の観点からの比較：**

​ ref で定義したデータ：操作するデータには.value が必要で、読み取るときはテンプレート内で直接読み取る場合は.value は不要
​ reactive で定義したデータ：データの操作と読み取り：いずれも.value は不要

reactive にできることは ref にもでき、ref にできることは reactive にはできない場合があります。今後すべて ref を選択しても問題ありません

そのため公式は ref の使用をより推奨しています

> ref の使用を推奨する 3 つの理由

**1.`reactive` の限られた値の型**

**2.オブジェクト全体を置き換えると reactive はリアクティブ性を失う**

```vue
<template>
  <div>
    <h1>我是根组件</h1>
    <div>{{ a }}</div>
    <div>{{ b }}</div>
    <button @click="changeA">changeA</button>
    <button @click="changeB">changeB</button>
  </div>
</template>

<script>
import { ref, reactive } from "vue";
import Child from "./Child.vue";
export default {
  setup() {
    let a = ref({ name: "小明" });
    let b = reactive({ name: "小红" });

    function changeA() {
      a.value = { name: "小1" };
    }
    function changeB() {
      b = { name: "小2" }; //这里修改b视图不会更新
    }

    return {
      a,
      b,
      changeA,
      changeB,
    };
  },
};
</script>
```

> なぜ ref は直接代入してもリアクティブ性を失わず、reactive は失うのか？

**ref と全体代入**
ref は基本データ型を扱うために使用されますが、オブジェクトをラップしてリアクティブにすることもできます。重要な点は、ref が返すのはリアクティブなオブジェクトで、このオブジェクトには元のデータを指す .value 属性があることです。ref でオブジェクトをラップし、その .value 属性を更新すると、例えば a.value = { name: "小 1" } のように、Vue は .value 属性の変更を追跡できます。この方法により、オブジェクト全体を置き換えても、新しいオブジェクトは引き続き ref でラップされ、リアクティブ性が保たれます。

**reactive と全体代入**
reactive はオブジェクトを直接リアクティブオブジェクトに変換し、ref のように .value 属性を通じることはありません。reactive でリアクティブオブジェクトを作成した場合、オブジェクト参照を直接変更すると、例えば b = { name: "小 2" }（b の属性を変更するのではなく、オブジェクト全体を置き換える）のように、Vue はこの「置き換え」操作を追跡できません。reactive が返すのは元のオブジェクトへのリアクティブプロキシであり、オブジェクトを置き換える操作は実質的に元のリアクティブプロキシを捨てることになり、新しいオブジェクトは reactive 処理されていないため、新しいオブジェクトはリアクティブではないからです。

==簡単に言うと、reactive はオブジェクトをリアクティブオブジェクトに変え、ref はデータをリアクティブオブジェクトの中にラップします==

**3.分割代入操作に不向き**

実は ref を使用して分割代入する場合もリアクティブ性を失います

Vue 公式が分割代入の問題を処理するために ref の使用を推奨しているのは、ref がすべての場面でリアクティブ性を保てるという意味ではなく、特定の場面（基本型データの処理やコンポーネント間のデータ受け渡しの媒介として）ではより簡単または直接的であるという意味です。しかしオブジェクト型の場合、分割代入後はやはりリアクティブ性が失われます。

```vue
<template>
  <div>
    <h1>我是根组件</h1>
    <div>{{ a }}</div>
    <div>{{ b }}</div>
    <button @click="changeA">changeA</button>
    <button @click="changeB">changeB</button>
  </div>
</template>

<script>
import { ref, reactive } from "vue";
import Child from "./Child.vue";
export default {
  setup() {
    let a = ref({ name: "小明" });
    let b = reactive({ name: "小红" });

    function changeA() {
      let { name } = a.value;
      name = "小强";
    }
    function changeB() {
      let { name } = b; //更改后页面不会更新
      name = "小刚";
    }

    return {
      a,
      b,
      changeA,
      changeB,
    };
  },
};
</script>
```

## <span style="color: pink;">4.ref の自動アンラップの場面について</span>

> ref はリアクティブオブジェクトの属性としてアクセスまたは変更されるときに自動的にアンラップされます

```vue
<template>
  <div>
    <h1>我是根组件</h1>
    <div>{{ state }}</div>
    <button @click="fn">changeA</button>
  </div>
</template>

<script>
import { ref, reactive } from "vue";
export default {
  setup() {
    const state = reactive({
      count: ref(0),
    });
    function fn() {
      state.count++; //可以生效
    }
    return {
      state,
      fn,
    };
  },
};
</script>
```

==ref のアンラップは、深いリアクティブオブジェクト内にネストされている場合にのみ発生します。[浅いリアクティブオブジェクト](https://cn.vuejs.org/api/reactivity-advanced.html#shallowreactive)の属性としてアクセスされるときはアンラップされません。==

```javascript
const object = { id: ref(1) }; //这种情况不是响应式对象，不会自动解包，所以模板中需要object.id.value访问
```

## <span style="color: pink;">5.shallowRef()</span>

> shallowRef は単純な ref オブジェクトを作成するための関数で、基本データ型のリアクティブ状態を管理できます。ref 関数と異なり、shallowRef は属性を深く観察しません。つまり、shallowRef をオブジェクトや配列に使用すると、オブジェクトや配列自体の変化のみを観察し、その内部の属性や要素の変化は観察しません。

```js
import { shallowRef } from "vue";
export default {
  setup() {
    let test = shallowRef({ a: "a" });
    function change() {
      //  test.value.a = "b"; //这里更改不会导致页面变化
      test.value = { a: "b" }; //这样才会触发更改
    }
    return {
      test,
      change,
    };
  },
};
```

## <span style="color: pink;">6.shallowReactive()</span>

ご存知の通り、reactive でデータをラップすると、オブジェクト内のオブジェクト情報を変更してもビューを更新できます。デフォルトが深い監視だからです。以下のとおりです

```vue
<template>
  <h1>{{ name }} {{ age }} {{ hobby }}</h1>
  <button @click="name = '小红'">改名字</button>
  <button @click="hobby.player = 'james'">改爱好</button>
</template>
<script>
import { reactive, toRefs } from "vue";
export default {
  name: "App",
  setup() {
    let person = reactive({
      name: "小明",
      age: 18,
      hobby: {
        type: "sport",
        player: "kobe",
      },
    });
    return {
      ...toRefs(person),
    };
  },
};
</script>
```

するとまた問題があります。プログラム内でデータが複雑すぎて、このような再帰的な監視のニーズがない場合、このような操作は性能を非常に消費します

そこで VUE は非再帰的な監視の API も提供しています：

> **shallowReactive、第 1 層のデータの変化のみを監視**

```vue
<template>
  <h1>{{ name }} {{ age }} {{ hobby }}</h1>
  <button @click="name = '小红'">改名字</button>
  <button @click="hobby.player = 'james'">改爱好</button>
</template>
<script>
import { shallowReactive, toRefs } from "vue";
export default {
  name: "App",
  setup() {
    let person = shallowReactive({
      name: "小明",
      age: 18,
      hobby: {
        type: "sport",
        player: "kobe", //此时修改player视图不会更新，因为目前只监听第一层数据变化
      },
    });
    return {
      ...toRefs(person),
    };
  },
};
</script>
```

## <span style="color: pink;">8.triggerRef</span>

[浅い ref](https://cn.vuejs.org/api/reactivity-advanced.html#shallowref) に依存する副作用を強制的にトリガーします。これは通常、浅い参照の内部値に対して深い変更を行った後に使用します

> ご存知の通り、value が変更されたときにのみ shallowRef で宣言された変数がビュー上で更新されます
>
> 一方 triggerRef の役割は、shallowRef に関連する副作用を手動で実行し、ビューを強制的に更新することです。

==誰にでも特殊な事情はありますよね。ダイエット中で「食べない食べない」と言っていたけど、今日の料理がいいので特別に一食だけ食べよう、というようなものです==

```vue
<template>
  <div>{{ state }}</div>
  <button @click="shallowRefChange">改变</button>
</template>

<script>
import { shallowRef, triggerRef } from "vue";
export default {
  name: "App",
  setup() {
    const state = shallowRef({
      count: 1,
    });
    function shallowRefChange() {
      state.value.count = 100;
      triggerRef(state); //强制更新，不加这句话肯定不更新
    }
    return {
      state,
      shallowRefChange,
    };
  },
};
</script>
```

## <span style="color: pink;">7.readonly と shallowReadonly()</span>

> **readonly** は ref または reactive で定義されたデータをコピーして読み取り専用のデータにしたもので、変更できません。つまりリアクティブではありません
>
> オブジェクト（リアクティブでも通常でも）または ref を受け取り、元の値の読み取り専用プロキシを返します

```js
let obj = readonly({ name: "小明", age: 18 });
obj.name = "小红"; //不能改
console.log(obj);
```

```vue
<template>
  <div>{{ original }} {{ copy }}</div>
  <button @click="original.count++">改变1</button>
  <button @click="copy.count++">改变2</button>
</template>

<script>
import { reactive, readonly } from "vue";
export default {
  name: "App",
  setup() {
    const original = reactive({ count: 0 }); //可以更改
    const copy = readonly(original); //不能改
    return {
      original,
      copy,
    };
  },
};
</script>
```

> 読み取り専用プロキシは深い：ネストされたどの属性へのアクセスも読み取り専用になります。

```vue
<template>
  <div>{{ original }} {{ copy }}</div>
  <button @click="original.a.b++">改变1</button>
  <button @click="copy.a.b++">改变2</button>
</template>

<script>
import { reactive, readonly } from "vue";
export default {
  name: "App",
  setup() {
    const original = reactive({
      count: 0,
      a: {
        b: 10,
      },
    }); //可以更改
    const copy = readonly(original); //不能改
    return {
      original,
      copy,
    };
  },
};
</script>
```

> shallowReadonly: `readonly()` とは異なり、ここでは深いレベルの変換はなく、ルートレベルの属性のみが読み取り専用になります

```vue
<template>
  <div>{{ original }} {{ copy }}</div>
  <button @click="original.a.b++">改变1</button>
  <button @click="copy.a.b++">改变2</button>
  <!-- <button @click="copy.count++">改变2</button> 不行  -->
</template>

<script>
import { reactive, shallowReadonly } from "vue";
export default {
  name: "App",
  setup() {
    const original = reactive({
      count: 0,
      a: {
        b: 10,
      },
    }); //可以更改
    const copy = shallowReadonly(original); //修改b可以，修改count不可以
    return {
      original,
      copy,
    };
  },
};
</script>
```

## <span style="color: pink;">8.リアクティブ API:ユーティリティ関数</span>

### <span style="color: #475569;">1.isRef()</span>

> **isRef** はオブジェクトが `ref` でラップされたオブジェクトかどうかをチェックします

```js
let a = ref(0);
let b = reactive({
  name: "xm",
});
let c = 100;
console.log(isRef(a), isRef(b), isRef(c)); //true false false
```

==使用場面の例==

Composition API でロジックを書く場合、関数で引数を受け取り、その引数が ref かどうかを判断する必要があることがあります。isRef を使用すると引数の型を検証し、必要に応じて処理できます。例えば：

```js
import { ref, isRef } from "vue";

function increment(value) {
  if (isRef(value)) {
    value.value++;
  } else {
    value++;
  }
}

const count = ref(0);
let number = 1;

increment(count); // count.value 现在为 1

increment(number); // number 现在为 2
```

### <span style="color: #475569;">2.unref()</span>

> **unref** 引数が ref の場合はその value を返し、そうでなければ引数自体を返します。
>
> unref()：は val = isRef(val) ? val.value : val のシンタックスシュガーです。

```js
let a = ref(0);
let b = reactive({
  name: "xm",
});
let c = 100;
console.log(unref(a)); //0
```

### <span style="color: #475569;">3.toRef と toRefs</span>

> **toRef と toRefs**

以前はオブジェクトの属性を取り出すのが面倒なことがありました。そこで多くの人は、オブジェクトの属性値を直接取り出して新しい属性名に代入すればいいのではと思うかもしれません

以下のようにすればよいのではないでしょうか

```vue
<template>
  <h1 @click="changeName">{{ name }} {{ age }} {{ person.name }}</h1>
</template>

<script>
import { reactive } from "vue";

export default {
  name: "HelloWorld",
  setup() {
    let person = reactive({
      name: "张三",
      age: 18,
    });

    function changeName() {
      person.name = "李四";
    }

    return {
      name: person.name, //这里不是响应式的
      age: person.age,
      changeName,
      person, //person是响应式的
    };
  },
};
</script>

<style scoped></style>
```

> しかし上記の状況では、person.name を変更してもページが変化しないことがわかります
>
> なぜ変化しないかというと、return するデータはすでに新しいデータであり、元のデータではないからです

> **toRef**：単一の属性を処理

構文：

```js
toRef(操作对象, 对象属性);
```

```vue
<template>
  <h1 @click="changeName">{{ names }} {{ age }} {{ person.name }}</h1>
</template>
<script>
import { reactive, toRef } from "vue";

export default {
  name: "HelloWorld",
  setup() {
    let person = reactive({
      name: "张三",
      age: 18,
    });
    const names = toRef(person, "name"); //这里的names就等同于person里的name

    function changeName() {
      person.name = "李四";
    }

    return {
      names,
      age: person.age,
      changeName,
      person,
    };
  },
};
</script>

<style scoped></style>
```

person.name の値を直接 ref でラップしてもリアクティブを実現できるのでは、と思うかもしれません。以下のように

しかしこの場合 names は新しいリアクティブデータであり、person を変更しても names の更新は引き起こされません

> **toRefs**：オブジェクト全体を処理
>
> 1.toRefs 関数は各属性を Ref オブジェクトでラップし、新しいオブジェクトを返します。このオブジェクトは元のオブジェクトと同じ属性構造を持ちますが、各属性の値は Ref オブジェクトです
>
> 2.toRefs は実質的にオブジェクト内の各属性をすべて ref で処理します

toRefs の型：

```ts
function toRefs<T extends object>(
  object: T,
): {
  [K in keyof T]: ToRef<T[K]>;
};

type ToRef = T extends Ref ? T : Ref<T>;
```

```vue
<template>
  <h1 @click="changeName">{{ obj }} {{ age }} {{ person.name }}</h1>
</template>

<script>
import { reactive, toRefs } from "vue";
export default {
  setup() {
    let person = reactive({
      name: "张三",
      age: 18,
    });

    function changeName() {
      person.name = "李四";
      person.age = 20;
    }
    let obj = toRefs(person);
    return {
      obj,
      age: person.age, //不是响应式的
      changeName,
      person, //person是响应式的
    };
  },
};
</script>
```

あるいは以下の書き方も可能です：

```vue
<template>
  <h1 @click="changeName">{{ name }} {{ age }}</h1>
</template>

<script>
import { reactive, toRefs } from "vue";

export default {
  name: "HelloWorld",
  setup() {
    let person = reactive({
      name: "张三",
      age: 18,
    });
    function changeName() {
      person.name = "李四";
    }
    return {
      // 如果直接 ...person 这样的数据不是响应式
      ...toRefs(person),
      changeName,
    };
  },
};
</script>
```

なぜ直接分割代入するとデータがリアクティブでなくなるのか、以下の事例で説明できます

```js
let obj = { name: "小红", age: 18 };
let { name } = obj;
//console.log("修改之前",name,obj)//修改之前 小红 {name: '小红', age: 18}
obj.name = "小强";
console.log("修改之后", name, obj); //修改之后 小红 {name: '小强', age: 18}
```

### <span style="color: #475569;">4.toValue()</span>

> 値、refs、getter を値に正規化します。これは unref() に似ていますが、この関数は getter 関数も正規化する点が異なります。
>
> 引数が getter の場合、呼び出されてその戻り値が返されます。
>
> ("getters" は通常、算出プロパティ (computed properties) を指します)

```js
let num = toRef(1);
function changeName() {
  console.log(num); //RefImpl {__v_isShallow: false, dep: undefined, __v_isRef: true, _rawValue: 1, _value: 1}
  console.log(toValue(num)); // 1
  console.log(toValue(() => 1)); // 1
}
```

### <span style="color: #475569;">5.isProxy</span>

> オブジェクトが reactive()、readonly()、shallowReactive() または shallowReadonly() で作成されたプロキシかどうかをチェックします。

```js
import { reactive, readonly, isProxy } from "vue";
const obj = reactive({ name: "John", age: 25 });
const proxy = readonly(obj);
const a = ref(1);
console.log(isProxy(obj)); // true
console.log(isProxy(proxy)); // true
console.log(isProxy({})); // false
console.log(isProxy([])); // false
console.log(isProxy(a)); //false  ref不是基于proxy的
```

### <span style="color: #475569;">6.isReactive()</span>

> オブジェクトが reactive() または shallowReactive() で作成されたプロキシかどうかをチェックします。

```js
const obj = reactive({ name: "John", age: 25 });
const proxy = readonly(obj);
const a = ref(1);
const b = shallowReactive({ a: 1, b: 2 });
console.log(isReactive(obj)); //true
console.log(isReactive(proxy)); //true
console.log(isReactive(a)); //false
console.log(isReactive(b)); //true
```

### <span style="color: #475569;">7.isReadonly()</span>

> 渡された値が読み取り専用オブジェクトかどうかをチェックします

```js
const obj = reactive({ name: "John", age: 25 });
const proxy = readonly(obj);
const b = shallowReadonly({ a: 1, b: 2 });
console.log(isReadonly(obj)); //false
console.log(isReadonly(proxy)); //true
console.log(isReadonly(b)); //true
```

### <span style="color: #475569;">8.toRaw と markRaw</span>

> **toRaw**
>
> Vue が作成したプロキシに基づいてその元のオブジェクトを返します。
>
> toRaw() は reactive()、readonly()、shallowReactive() または shallowReadonly() で作成されたプロキシに対応する元のオブジェクトを返すことができます。

```js
const foo = {};
const reactiveFoo = reactive(foo);

console.log(toRaw(reactiveFoo) === foo); // true
```

> **markRaw** はオブジェクトをマークし、二度とリアクティブオブジェクトにならないようにします。

```js
const foo = markRaw({});
console.log(isReactive(reactive(foo))); // false

// 也适用于嵌套在其他响应性对象
const bar = reactive({ foo });
console.log(isReactive(bar.foo)); // false
```

#### <span style="color: #475569;">markRaw の使用場面</span>

多くの場合、このような場面に出会います。
リアクティブオブジェクト person があります。
このリアクティブオブジェクトには多くの属性があります。
しかし、個別の属性はリアクティブである必要がありません。例えば趣味など

```vue
<template>
  <div>
    <p>姓名： {{ person.name }}</p>
    <p>性别： {{ person.sex }}</p>
    <p>爱好： {{ person.likes }}</p>
    <el-button @click="change">按钮</el-button>
  </div>
</template>

<script lang="ts" setup>
import { reactive, markRaw } from "vue";
let person: any = reactive({
  name: "杨光",
  sex: "男",
});
var likes = ["吃饭", "睡觉"];
// 往响应式对象中新增一个likes属性，该属性是响应式
// 但是我们使用markRaw包裹后这个likes属性值是不具有响应式的
person.likes = markRaw(likes);
// 因此试图是不会更新的
var change = () => {
  person.likes[0] = "我要吃饭";
  person.likes[1] = "我要睡觉";
  console.log(person.likes);
};
</script>
```

## <span style="color: pink;">9.ライフサイクルフック</span>

> `setup` は `beforeCreate` と `created` ライフサイクルフックを中心に実行されるため、それらを明示的に定義する必要はありません。
>
> 言い換えると、これらのフック内で書くコードはすべて `setup` 関数内に直接書くべきです。

beforecate と created（これらは setup メソッド自体に置き換えられます）を除き、setup メソッド内でアクセスできる API ライフサイクルフックは 9 つあります：

**1.onBeforeMount** – マウントが始まる前に呼び出されます：関連する render 関数が初めて呼び出されます。

**2.onMounted** – コンポーネントのマウント時に呼び出されます

**3.onBeforeUpdate** – データ更新時に呼び出され、仮想 DOM のパッチ適用前に発生します。ここは更新前に既存の DOM にアクセスするのに適しており、例えば手動で追加したイベントリスナーを削除する場合などです。

**4.onUpdated** – データの変更による仮想 DOM の再レンダリングとパッチ適用の後に、このフックが呼び出されます。

**5.onBeforeUnmount** – コンポーネントインスタンスをアンマウントする前に呼び出されます。この段階では、インスタンスはまだ完全に正常です。

**6.onUnmounted** – コンポーネントインスタンスのアンマウント後に呼び出されます。このフックが呼び出されると、コンポーネントインスタンスのすべてのディレクティブはバインドが解除され、すべてのイベントリスナーが削除され、すべての子コンポーネントインスタンスがアンマウントされます。

**7.onActivated** – keep-alive でキャッシュされたコンポーネントがアクティブ化されるときに呼び出されます。

**8.onDeactivated** – keep-alive でキャッシュされたコンポーネントが非アクティブ化されるときに呼び出されます。

**9.onErrorCaptured** – 子孫コンポーネントからのエラーをキャプチャしたときに呼び出されます。このフックは 3 つの引数を受け取ります：エラーオブジェクト、エラーが発生したコンポーネントインスタンス、エラーの発生源情報を含む文字列。このフックは false を返してエラーがさらに上へ伝播するのを防ぐことができます。

**使用：**

Composition API ではライフサイクルフックをプロジェクトにインポートしないと使用できません。これによりプロジェクトを軽量に保つのに役立ちます。

```js
setup(){
    onMounted(()=>{
      console.log("onmounted")
    })
  }
```

> onUnmounted は何の役に立つのか？

例えば Demo コンポーネントにタイマーがあるとします

==Demo.vue==

```vue
<template>
  <div>我是demo组件{{ count }}</div>
</template>
<script>
import { onUnmounted, ref } from "vue";
export default {
  setup() {
    let count = ref(0);
    setInterval(() => {
      count.value++;
      console.log(count.value++);
    }, 1000);

    onUnmounted(() => {
      console.log("组件卸载");
    });
    return {
      count,
    };
  },
};
</script>

<style scoped></style>
```

==App.vue==:コンポーネントをアンマウントしても Demo コンポーネントのタイマーはまだ実行中であることがわかります。このような場合はアンマウント時にタイマーをクリアする必要があります

```vue
<template>
  <demo v-if="show"></demo>
  <button @click="hide">卸载</button>
</template>

<script>
import Demo from "./Demo.vue";
import { ref } from "vue";
export default {
  name: "App",
  components: {
    Demo,
  },
  setup() {
    let show = ref(true);
    function hide() {
      show.value = false;
    }
    return {
      show,
      hide,
    };
  },
};
</script>
```

Demo.vue で以下のように変更すれば解決します

```js
onUnmounted(() => {
  console.log("组件卸载");
  clearInterval(timer);
});
```

## <span style="color: pink;">10.computed の使い方</span>

> getter 関数を受け取り、読み取り専用のリアクティブな [ref](https://cn.vuejs.org/api/reactivity-core.html#ref) オブジェクトを返します

==そのため js で算出プロパティにアクセスする場合も.value を付ける必要があります==

まず vue3 でも引き続き vue2 の書き方を使っても問題ありませんが、推奨しません

> Vue2 での算出プロパティの書き方

```vue
<template>
  <h1>{{ c }}</h1>
</template>
<script>
computed:{
  c(){
    return this.a+this.b
  }
},
setup(){
  let a=ref("hello")
  let b=ref("world")
  return{
    a,b
  }
},
</script>
```

> Vue3 での算出プロパティの書き方

```vue
<template>
  <h1 @click="changeA">{{ c }}</h1>
</template>
<script>
import { ref, computed } from "vue";
export default {
  name: "App",
  setup() {
    let a = ref("hello");
    let b = ref("world");
    //计算属性
    let c = computed(() => a.value + b.value);
    //修改a，c发生变化，说明计算属性生效
    function changeA() {
      a.value = "byebye";
    }

    return {
      a,
      b,
      c,
      changeA,
    };
  },
};
</script>
```

> デフォルトでは computed は読み取り専用、つまり変更は許可されていません
>
> しかし get と set 関数を設定することで算出プロパティを変更可能にできます

```vue
<template>
  <h1 @click="changeA">{{ c }}</h1>
</template>
<script>
import { ref, computed } from "vue";
export default {
  name: "App",
  setup() {
    let a = ref("hello");
    let b = ref("world");
    //计算属性
    let c = computed({
      get: () => {
        return a.value + b.value;
      },
      set: (value) => {
        b.value = value;
      },
    });
    function changeA() {
      c.value = "hehe";
    }

    return {
      a,
      b,
      c,
      changeA,
    };
  },
};
</script>
```

## <span style="color: pink;">11.watch の使い方</span>

> **watch はどんなデータを監視できるのか？**
>
> 1. ref で定義したリアクティブデータ（デフォルトは浅い監視）
> 2. reactive で定義したリアクティブデータ（デフォルトは深い監視）
> 3. 算出プロパティを監視（算出プロパティは本質的に ref で定義されたデータでもあるため）こちらも浅い監視

> 1.ref を使って基本型のデータを監視

```js
const index = ref(0);
watch(index, (newValue, oldValue) => {
  console.log("新值是" + newValue, "旧址是" + oldValue);
});
```

> 2.ref を使って複数の基本型のデータを監視

```js
let index = ref(0);
let num = ref(0);
watch([index, num], (newValue, oldValue) => {
  console.log("新值是" + newValue, "旧址是" + oldValue); //返回的是一个数组
});
```

> 3.reactive を使ってオブジェクトを監視、デフォルトは深い監視

```vue
<template>
  <h1 @click="ChangeP">{{ person.name }}</h1>
  <h1>{{ person.age }}</h1>
</template>
<script>
import { reactive, watch } from "vue";
export default {
  name: "App",
  setup() {
    const person = reactive({
      name: "张三",
      age: 18,
      sex: "男",
    });
    watch(person, (newValue, oldValue) => {
      //在嵌套的属性变更时触发
      // 注意：`newValue` 此处和 `oldValue` 是相等的
      // 因为它们是同一个对象！
      console.log(newValue, oldValue);
    });
    function ChangeP() {
      person.name = "李四";
    }
    return {
      person,
      ChangeP,
    };
  },
};
</script>
```

> 4.reactive を使ってオブジェクト内の特定の属性を監視、デフォルトは浅い監視

```javascript
const person = reactive({
  name: "张三",
  age: 18,
  sex: "男",
});
watch(
  () => person.name,
  (newValue, oldValue) => {
    console.log(newValue, oldValue);
  },
);
```

深く監視したい場合は deep:true を追加する必要があります

オブジェクト内の複数の属性を監視したい場合は、配列の形式で書きます

```js
watch([() => person.name, () => person.age], (newValue, oldValue) => {
  console.log(newValue, oldValue);
});
```

> 5.ref を使って参照型のデータを監視、属性を変更するだけでは監視はトリガーされません。デフォルトが浅い監視だからです

```javascript
let arr = ref({ name: "小明" });
watch(arr, () => {
  console.log("触发了");
});
function fn() {
  arr.value.name = "小红"; //不会触发
}
```

全体を置き換えればトリガーできます

```js
let arr = ref({ name: "小明" });
watch(arr, () => {
  console.log("触发了");
});
function fn() {
  arr.value = { name: "小强" }; //可以触发
}
```

属性を変更するだけでトリガーしたい場合は、深い監視を有効にする必要があります

```js
let arr = ref({ name: "小明" });
watch(
  arr,
  () => {
    console.log("触发了");
  },
  {
    deep: true, //开启深度监听
  },
);
function fn() {
  arr.value.name = "小强"; //可以触发
}
```

気づいた人もいるかもしれませんが、深い監視を有効にしなくても、arr.value を直接監視すれば深い監視を有効にできるようです

```js
let arr = ref({ name: "小明" });
watch(arr.value, () => {
  console.log("触发了");
});
function fn() {
  arr.value.name = "小强"; //可以触发
}
```

**なぜでしょうか？**

.value を直接検出しているため、.value を出力してみましょう：

```js
Proxy(Object) {name: '小明'}
```

proxy データであることがわかります。つまり reactive と同じで、ref で参照型のデータを処理すると内部で reactive を頼るからです

そして reactive はデフォルトで深い監視なので、このデータは深い監視を実現しています

==しかしこの書き方は推奨しません。deep:true の方式を推奨します。明示的に `{ deep: true }` を宣言することでコードの可読性と保守性を向上できます。==

> watch で算出プロパティを監視

ご存知の通り、computed も ref に基づいているので浅い監視のはずですが、以下の変更で watch がトリガーされます

```js
const firstName = ref("John");
const lastName = ref("Doe");

const fullName = computed(() => {
  return {
    first: firstName.value,
    last: lastName.value,
  };
});

watch(fullName, (newVal, oldVal) => {
  console.log("Watched changes:", newVal, oldVal);
});

const fn = () => {
  firstName.value = "Jane";
};
```

なぜでしょうか？算出プロパティは関数であり、再計算のたびに新しいオブジェクトが生成されるため、実質的に全体を置き換えることになります。そのためここで属性を変更すると

算出プロパティが再計算され、新しいオブジェクトが返され、watch がトリガーされます

> 6.watch の 3 番目の引数

immediate パラメータを追加すると、ウォッチャーを即座に実行できます

```js
watch(
  num,
  (newVal, oldVal) => {
    console.log("新值：", newVal, "   旧值：", oldVal);
  },
  {
    immediate: true,
  },
);
```

## <span style="color: pink;">12.watchEffect</span>

> 関数を即座に実行し、同時にその依存関係をリアクティブに追跡し、依存関係が変更されたときに再実行します。
>
> デフォルトで immediate が有効になっています

**基本的な使い方**

```js
import { ref, watchEffect } from "vue";

const count = ref(0);
//每次 count.value 改变，watchEffect 会自动运行一次，输出新的 count 值。
watchEffect(() => {
  console.log(`count is ${count.value}`);
});
```

> watch：監視する属性を指定し、監視のコールバックも指定する必要があります。
>
> watchEffect：監視する属性を指定する必要はなく、監視のコールバック内で使用されている属性が監視対象になります。

> watchEffect は computed に少し似ています：
>
> - しかし computed は計算された値（コールバック関数の戻り値）を重視するため、必ず戻り値を書く必要があります。
> - 一方 watchEffect はプロセス（コールバック関数の関数本体）をより重視するため、戻り値を書く必要はありません。

```vue
<template>
  <h1 @click="ChangeP">{{ person.name }} {{ person.age }}</h1>
</template>
<script>
import { reactive, watch, watchEffect } from "vue";
export default {
  name: "App",
  setup() {
    const person = reactive({
      name: "张三",
      age: 18,
      sex: "男",
      like: {
        type: "篮球",
        player: "kobe",
      },
    });
    watch(
      person,
      (newValue, oldValue) => {
        console.log(newValue, oldValue);
      },
      { deep: true },
    );

    watchEffect(() => {
      //修改name的时候函数会执行，修改age就不会执行
      console.log("watchEffect", person.name);
    });
    function ChangeP() {
      person.name = "james";
    }
    return {
      person,
      ChangeP,
    };
  },
};
</script>
```

注意：watchEffect はオブジェクトを監視できません。以下の書き方ではトリガーされません

==watchEffect はほぼ現象級に React の useEffect をコピーしたものです==

> 監視の停止

`watchEffect` を手動で停止する必要がある場合は、その戻り値を保存して呼び出すことができます。これにより、コンポーネントの破棄時や特定の条件下で監視を停止できます：

```vue
<template>
  <div>
    {{ count }}
    <button @click="fn">按钮</button>
    <button @click="count++">按钮2</button>
  </div>
</template>

<script>
import { ref, watchEffect } from "vue";

export default {
  setup() {
    const count = ref(0);
    const stopWatching = watchEffect(() => {
      console.log(`count is ${count.value}`);
    });

    function fn() {
      stopWatching();
    }

    return { count, fn };
  },
};
</script>
```

このコードは 5 秒後に `count.value` の監視を停止します。

> 副作用のクリーンアップ

`watchEffect` のコールバック関数はクリーンアップ関数を返すことができ、この関数はコールバック関数が再実行される前、またはウォッチャーが監視を停止するときに実行され、以前の副作用（タイマーやイベントリスナーの解除など）をクリーンアップまたは取り消すために使用されます：

```vue
<template>
  <div>
    {{ count }}
    <button @click="fn">按钮</button>
    <button @click="count++">按钮2</button>
  </div>
</template>
<script>
import { ref, watchEffect } from "vue";
export default {
  setup() {
    const count = ref(0);
    const stopWatching = watchEffect((onInvalidate) => {
      console.log(`count is ${count.value}`);
      onInvalidate(() => {
        console.log(222);
      });
    });
    function fn() {
      stopWatching();
    }

    return { count, fn };
  },
};
</script>
```

## <span style="color: pink;">13.vscode で ref の value 属性の自動補完を設定</span>

## <span style="color: pink;">14.ショッピングカート総合事例の実践</span>

```vue
<template>
  <div>
    <ul>
      <li v-for="(item, index) in products" :key="item.id">
        <input type="checkbox" v-model="item.checked" />
        <span>{{ item.name }}</span>
        <span>{{ item.price }}</span>
        <button @click="add(index)">+</button>
        <a>{{ item.count }}</a>
        <button @click="minus(index)">-</button>
        <button @click="del(index)">delete</button>
      </li>
    </ul>
    <div>
      <input type="checkbox" v-model="isAllSel" @change="handleChange" />
      <span>已选({{ selNum }})</span>
      <span>总价¥：{{ totalPrice }}</span>
      <button :disabled="!selNum">结算</button>
    </div>
  </div>
</template>

<script>
import { ref, onMounted, computed, watch } from "vue";
export default {
  setup() {
    let products = ref([
      { id: 1001, name: "iphone16", price: 10000 },
      { id: 1002, name: "ps5", price: 5000 },
      { id: 1003, name: "外星人电脑", price: 20000 },
      { id: 1004, name: "口红", price: 200 },
    ]);

    onMounted(() => {
      products.value.forEach((item) => {
        item.count = 1;
        item.checked = false;
      });
      console.log(products.value);
    });
    //点+号
    const add = (index) => {
      products.value[index].count++;
    };
    //点-号
    const minus = (index) => {
      let num = products.value[index].count;
      console.log(num);
      if (num > 1) {
        //num-- 这里写成num--是绝对不行的
        products.value[index].count--;
      }
    };
    //已选商品数量
    let selNum = computed(
      () => products.value.filter((item) => item.checked).length,
    );
    //let isAllSel=computed(()=>selNum.value==products.value.length)

    //定义全选按钮双向绑定的数据
    let isAllSel = ref(false);
    //监听全选按钮，如果打勾就让商品全选，否则就全取消
    //这样不行的原因是如果商品有一个取消勾选，判断不是全选，会把其他商品勾选的全取消
    //  watch(isAllSel,()=>{
    //    if(isAllSel.value){
    //     products.value.forEach(item=>item.checked=true)
    //    }else{
    //     products.value.forEach(item=>item.checked=false)
    //    }
    //  })
    //给全选的input添加一个事件，
    const handleChange = () => {
      products.value.forEach((item) => (item.checked = isAllSel.value));
    };

    //监听每一个数据的checked属性
    watch(
      () => products.value.map((product) => product.checked),
      () => {
        if (selNum.value == products.value.length) {
          isAllSel.value = true;
        } else {
          isAllSel.value = false;
        }
      },
    );

    //总价
    const totalPrice = computed(() => {
      let total = 0;
      products.value
        .filter((item) => item.checked)
        .forEach((i) => {
          total += i.count * i.price;
        });
      return total;
    });
    //删除功能
    const del = (index) => {
      products.value.splice(index, 1);
    };

    return {
      products,
      add,
      minus,
      selNum,
      isAllSel,
      handleChange,
      totalPrice,
      del,
    };
  },
};
</script>
<style scoped>
span,
button {
  margin: 0 10px;
  width: 100px;
  display: inline-block;
}
</style>
```

# <span style="color: #1f2937;">9.コンポジション関数(hooks)</span>

## <span style="color: pink;">1.基本的な使い方</span>

> 「コンポジション関数」(Composables) は、Vue の Composition API を利用して**ステートフルなロジック**をカプセル化して再利用する関数です。
>
> コンポジション関数はキャメルケースで命名し、「use」で始まるという約束があります。

> **React Hooks との比較**
>
> React の開発経験があれば、コンポジション関数とカスタム React hooks が非常に似ていることに気づくかもしれません。Composition API の一部のインスピレーションはまさに React hooks から来ており、Vue のコンポジション関数も確かにロジックの組み合わせ能力において React hooks に近いものです。しかし、Vue のコンポジション関数は Vue の細粒度のリアクティビティシステムに基づいており、これは React hooks の実行モデルとは本質的に異なります。この話題は Composition API のよくある質問でより詳しく議論されています。

現在、ある機能を実装したい場合、setup 内でリアクティブデータ、メソッド、ライフサイクル、算出プロパティ、ウォッチャーなどを定義する必要があります。以下のとおりです

```vue
<template>
  <h1 @click="changeCount">{{ count }} {{ salary }}</h1>
</template>
<script>
import { computed, onMounted, ref } from "vue";
export default {
  name: "App",
  setup() {
    let count = ref(0);
    function changeCount() {
      count.value += 100;
    }
    onMounted(() => {
      changeCount();
    });
    let salary = computed(() => count.value + "元");
    return {
      count,
      changeCount,
      salary,
    };
  },
};
</script>
```

しかしすべてを setup 内に書くと、script タグに直接書くのと同じように、すべてのロジックが setup 内に書かれてしまい、とても乱雑で再利用もできません

では、この同じロジックを複数のコンポーネントで再利用したい場合はどうすればよいでしょうか？このロジックをコンポジション関数の形で外部ファイルに抽出できます：

**count.js を別途作成**

==count.js==

```js
import { computed, onMounted, ref } from "vue";
// 按照惯例，组合式函数名以“use”开头
function useCount() {
  let count = ref(0);
  function changeCount() {
    count.value += 100;
  }
  onMounted(() => {
    changeCount();
  });
  let salary = computed(() => count.value + "元");

  return { count, changeCount, salary };
}

export default useCount;
```

==App.vue==

```vue
<template>
  <h1 @click="changeCount">{{ count }} {{ salary }}</h1>
</template>
<script>
import useCount from "./count";
export default {
  setup() {
    const { count, changeCount, salary } = useCount();
    return {
      count,
      changeCount,
      salary,
    };
  },
};
</script>
```

## <span style="color: pink;">2.共通ロジックのカプセル化</span>

hooks を使用すると、まず同じモジュールのロジックをまとめることができ、もう一つは共通ロジックを抽出して複数のコンポーネントで再利用しやすくするという用途があります

例えば、各ページでリクエストを送信して返されたデータを保存する必要があるかもしれません

==App.vue==

```vue
<template>
  <div>{{ data }}</div>
</template>
<script>
import axios from "axios";
import { ref } from "vue";
export default {
  setup() {
    let data = ref(null);
    axios({
      method: "get",
      url: "http://localhost:8080/a",
    }).then((res) => {
      console.log(res);
      data.value = res.data;
    });
    return {
      data,
    };
  },
};
</script>
```

==mock.js==

```js
import Mock from "mockjs";
Mock.mock("http://localhost:8080/a", "get", () => {
  return {
    msg: "我是a接口的数据",
  };
});
Mock.mock("http://localhost:8080/b", "get", () => {
  return {
    msg: "我是b接口的数据",
  };
});
```

上記のロジックは別途コンポジション関数として抽出できます。以下のとおりです

==Count.js==

```js
import { ref } from "vue";
import axios from "axios";
function useAxios() {
  let data = ref(null);
  axios({
    method: "get",
    url: "http://localhost:8080/a",
  }).then((res) => {
    console.log(res);
    data.value = res.data;
  });
  return {
    data,
  };
}
export default useAxios;
```

==App.vue==

```vue
<template>
  <div>{{ data }}</div>
</template>
<script>
import useAxios from "./count";
export default {
  setup() {
    const { data } = useAxios();
    return {
      data,
    };
  },
};
</script>
```

## <span style="color: pink;">3.引数付きのコンポジション関数</span>

`useFetch()` は静的 URL 文字列を入力として受け取るため、リクエストを 1 回だけ実行して完了します。しかし、URL が変わるたびに再リクエストしたい場合はどうでしょうか？その場合は ref を引数として受け取れるようにできます：

```js
import axios from "axios";
import { ref, onMounted, isRef, watchEffect, unref } from "vue";
function useAxios(city) {
  let data = ref(null);
  onMounted(() => {
    function changeCity() {
      axios({
        method: "get",
        url: "https://restapi.amap.com/v3/weather/weatherInfo",
        params: {
          key: "580fd476df08d90a38d46b4d6b80537e",
          city: unref(city),
        },
      }).then((res) => {
        console.log(res);
        data.value = res; //如果数据用reactive定义，这里这样写就会导致不是响应式
      });
    }
    if (isRef(city)) {
      watchEffect(changeCity);
    } else {
      changeCity();
    }
  });
  return {
    data,
  };
}
export default useAxios;
```

このバージョンの useFetch() は、静的 URL 文字列と URL 文字列の ref の両方を受け取れます。isRef() で URL が動的な ref であることを検出すると、watchEffect() を使ってリアクティブな effect を起動します。この effect は即座に 1 回実行され、その過程で URL の ref を依存関係として追跡します。URL の ref が変更されると、データはリセットされ、再リクエストされます。

```vue
//App.vue
<template>
  <div>
    <h1>我是根组件</h1>
    <div>{{ data }}</div>
    <input type="text" v-model.lazy="city" />
  </div>
</template>
<script>
import { ref } from "vue";
import useAxios from "./useAxios.js";
export default {
  setup() {
    let city = ref("北京");
    const { data } = useAxios(city);
    return {
      data,
      city,
    };
  },
};
</script>
```

## <span style="color: pink;">4.Mixins との比較</span>

Vue 2 のユーザーは mixins オプションに比較的馴染みがあるかもしれません。これもコンポーネントロジックを再利用可能な単位に抽出できるようにします。

しかし mixins には 3 つの主要な短所があります：

**1.不明確なデータソース**：複数の mixin を使用すると、インスタンス上のデータ属性がどの mixin からのものかが不明確になり、実装の追跡やコンポーネントの動作の理解が難しくなります。これがコンポジション関数で ref + 分割代入のパターンを推奨する理由でもあります：属性の出所を消費側コンポーネントで一目瞭然にします。

**2.名前空間の衝突：**異なる作者の複数の mixin が同じ属性名を登録すると、命名の衝突が発生します。コンポジション関数を使用すれば、分割代入時に変数をリネームすることで同じキー名を避けられます。

**3.暗黙的な mixin 間のやり取り：**複数の mixin が共有の属性名に依存して相互作用するため、暗黙的に結合されます。一方、コンポジション関数の戻り値は別のコンポジション関数の引数として渡すことができ、普通の関数のように扱えます。

## <span style="color: pink;">5.React Hooks との比較</span>

React の開発経験があれば、コンポジション関数とカスタム React hooks が非常に似ていることに気づくかもしれません。Composition API の一部のインスピレーションはまさに React hooks から来ており、Vue のコンポジション関数も確かにロジックの組み合わせ能力において React hooks に近いものです。しかし、Vue のコンポジション関数は Vue の細粒度のリアクティビティシステムに基づいており、これは React hooks の実行モデルとは本質的に異なります。

# <span style="color: #1f2937;">10.customRef</span>

> customRef はカスタムの ref を作成するために使用でき、その依存関係の追跡と更新のトリガーを明示的に制御できます。ファクトリ関数が必要で、この関数は track と trigger 関数を引数として受け取り、get と set を持つオブジェクトを返す必要があります。
>
> 実は大まかな意味は、自分のビジネス要件に応じてカスタムで ref オブジェクトをカプセル化でき、その内部で get と set を使ってデータを追跡または更新できるということです。少し算出プロパティっぽいですね~

```vue
<template>
  <h1 @click="changeName">{{ a }}</h1>
  <input type="text" v-model="a" />
  <button @click="changeA">改a</button>
</template>
<script>
import { customRef } from "vue";

export default {
  name: "HelloWorld",
  setup() {
    function _ref(value) {
      return customRef((track, trigger) => {
        return {
          get() {
            track(); //追踪当前数据的变化
            return value;
          },
          set(val) {
            value = val;
            trigger(); //触发响应,即更新界面
          },
        };
      });
    }
    let a = _ref("hello");

    function changeA() {
      a.value = "world";
    }
    return {
      a,
      changeA,
    };
  },
};
</script>
```

これで基本的に ref と同じ機能のカスタム ref を実装できましたが、まったく同じなら自分でカスタムする必要はありません

例えばデータ更新をそれほど頻繁にしたくない場合、例えばデバウンスなど

```vue
<template>
  <h1 @click="changeName">{{ count }}</h1>
  <button @click="changeCount">添加商品数量</button>
</template>

<script>
import { customRef } from "vue";
export default {
  name: "HelloWorld",
  setup() {
    function _ref(value) {
      let timeout;
      return customRef((track, trigger) => {
        return {
          get() {
            track(); //追踪当前数据的变化
            return value;
          },
          set(val) {
            clearTimeout(timeout);
            timeout = setTimeout(() => {
              value = val;
              trigger(); //触发响应,即更新界面
            }, 1000);
          },
        };
      });
    }
    let count = _ref(0);
    function changeCount() {
      count.value++;
    }
    return {
      count,
      changeCount,
    };
  },
};
</script>
```

# <span style="color: #1f2937;">12.provide と inject(依存性注入)</span>

> 親子コンポーネントでデータを渡すときは、通常 props と emit を使用します。親から子へは props を使用し、親コンポーネントから孫コンポーネントへ渡す場合は、まず子コンポーネントに渡し、子コンポーネントがさらに孫コンポーネントに渡す必要があります。複数の子コンポーネントや複数の孫コンポーネントで使用する場合は、何度も渡す必要があり、とても面倒です。
>
> このような場合、provide と inject を使ってこの問題を解決できます。コンポーネントのネストがどれだけ深くても、親コンポーネントはすべての子コンポーネントや孫コンポーネントにデータを提供できます。親コンポーネントは provide でデータを提供し、子コンポーネントや孫コンポーネントは inject でデータを注入します。同時に兄弟コンポーネント間の値の受け渡しもより便利になります。

> 親コンポーネントのチェーン上で複数のコンポーネントが同じ key に値を提供した場合、より近いコンポーネントがチェーン上でより遠いコンポーネントが提供した値を「上書き」します。key で値をマッチングできない場合、`inject()` は `undefined` を返します

==親コンポーネント==

```vue
<!--App.vue-->
<template>
  <hello-world></hello-world>
</template>
<script>
import HelloWorld from "./components/HelloWorld.vue";
import { provide } from "vue";
export default {
  components: { HelloWorld },
  name: "App",
  setup() {
    provide("msg", "我是父组件的数据");
  },
};
</script>
```

==子コンポーネント==

```vue
<!--HelloWorld.vue-->
<template>
  <h1>我是子组件</h1>
  <grand-son></grand-son>
</template>

<script>
import { inject } from "vue";
import GrandSon from "./GrandSon.vue";

export default {
  components: { GrandSon },
  name: "HelloWorld",
  setup() {
    const info = inject("msg");
    console.log("子组件", info);
  },
};
</script>
```

==孫コンポーネント==

```vue
<!--grandson.vue-->
<template>
  <div>我是孙子组件</div>
</template>

<script>
import { inject } from "vue";
export default {
  setup() {
    const info = inject("msg");
    console.log("孙子组件", info);
  },
};
</script>
```

もちろんリアクティブな値も渡すことができ、子コンポーネントがデータを変更すると他のコンポーネントも更新されます

```vue
<!--App.vue-->
<template>
  <h1 @click="change">我是父组件: {{ person }}</h1>
  <hello-world></hello-world>
</template>
<script>
import HelloWorld from "./components/HelloWorld.vue";
import { provide, reactive } from "vue";
export default {
  components: { HelloWorld },
  name: "App",
  setup() {
    const person = reactive({
      name: "小明",
      age: 18,
    });
    function change() {
      person.name = "小红";
    }

    provide("msg", person);
    return {
      person,
      change,
    };
  },
};
</script>
<!--HelloWorld.vue-->
<template>
  <h1 @click="change">我是子组件 {{ info }}</h1>
  <grand-son></grand-son>
</template>

<script>
import { inject } from "vue";
import GrandSon from "./GrandSon.vue";
export default {
  components: { GrandSon },
  name: "HelloWorld",
  setup() {
    const info = inject("msg");
    console.log("子组件", info);
    function change() {
      info.name = "小红";
    }
    return {
      info,
      change,
    };
  },
};
</script>
<!--grandSon.vue-->
<template>
  <div>我是孙子组件 {{ info }}</div>
</template>
<script>
import { inject } from "vue";
export default {
  setup() {
    const info = inject("msg");
    console.log("孙子组件", info);
    return {
      info,
    };
  },
};
</script>
```

しかし通常、子コンポーネントが親コンポーネントから渡されたデータを変更することは許可されていません。この場合は readonly を使用できます

==App.vue==

```js
provide("msg", readonly(person));
```

この場合、親コンポーネント自身だけが変更でき、子コンポーネントは変更できません

どうしても親コンポーネントのデータを変更したい場合は、親コンポーネントにメソッドを設定し、provide を通じてそのメソッドを子コンポーネントに渡すことで、データが提供された位置で変更されることを保証できます。

```js
//App.vue
provide("msg",readonly(person) );
provide("change",change)
//HelloWorld.vue
setup(){
   const info= inject("msg");
   const change=inject("change")
   console.log("子组件",info);
   return{
    info,change
   }
  },
```

# <span style="color: #1f2937;">13.属性の透過</span>

> コンポーネントが単一の要素をルートとしてレンダリングする場合、透過される attribute は自動的にルート要素に追加されます

コンポーネントを使用するときに、コンポーネント自体に class や id 属性、または style 属性を直接追加すると

```vue
<!--父组件-->
<template>
  <div>
    <h1>我是根组件</h1>
    <Child class="box" id="box" style="color: red;" />
  </div>
</template>
<script>
import Child from "./Child.vue";
export default {
  components: {
    Child,
  },
};
</script>
<!--子组件-->
<template>
  <div>我是一个子组件</div>
</template>
```

最終結果：この属性を受け取る props を定義していなくても、子コンポーネントは正常に使用できます。

> 子コンポーネントのルート要素にすでに `class` または `style` attribute がある場合、親コンポーネントから継承した値とマージされます

> 同じルールは `v-on` イベントリスナーにも適用されます：

> 透過の無効化

```vue
<script setup>
defineOptions({
  inheritAttrs: false,
});
// ...setup 逻辑
</script>
```

## <span style="color: pink;">複数ルートノードの透過</span>

```vue
<template>
  <div>我是一个子组件</div>
  <div v-bind="$attrs">我也是一个子组件</div>
</template>
```

## <span style="color: pink;">JavaScript で透過 Attributes にアクセス</span>

```vue
<script setup>
import { useAttrs } from "vue";

const attrs = useAttrs();
</script>
```

`<script setup>` を使用していない場合、`attrs` は `setup()` コンテキストオブジェクトの属性として公開されます：

```javascript
export default {
  setup(props, ctx) {
    // 透传 attribute 被暴露为 ctx.attrs
    console.log(ctx.attrs);
  },
};
```

==注意：複数ルートノードのコンポーネントでは、Vue 3 はデフォルトで親コンポーネントから渡されたすべての属性をすべてのルートノードに渡すことをサポートしていません。どうしてもサポートしたい場合は attrs 属性を組み合わせて実装する必要があります==

```vue
<!--父组件-->
<template>
  <div>
    <Child id="aa" class="bb" style="width:100px" />
  </div>
</template>
<script>
import Child from "./Child.vue";
export default {
  components: {
    Child,
  },
};
</script>
```

```vue
<!--子组件-->
<template>
  <h1 :id="attrsForFirstRoot.id" :class="attrsForFirstRoot.class">
    我是子组件
  </h1>
  <h1 :style="attrsForSecondRoot.style">123123</h1>
</template>

<script>
import { computed } from "vue";
export default {
  setup(props, { attrs }) {
    const attrsForFirstRoot = computed(() => {
      return {
        id: attrs.id,
        class: attrs.class,
      };
    });

    const attrsForSecondRoot = computed(() => {
      return {
        style: attrs.style,
      };
    });
    return {
      attrsForFirstRoot,
      attrsForSecondRoot,
    };
  },
};
</script>
```

# <span style="color: #1f2937;">14.動的コンポーネント</span>

1. **`<component>` タグ**: `<component>` は組み込みコンポーネントで、`:is` 属性を使ってどのコンポーネントをレンダリングするかを決めます。
2. **`:is` 属性**: `:is` はローカルコンポーネント、グローバルコンポーネント、またはコンポーネントの名前文字列にバインドできます。`:is` の値の変化に応じて、Vue は同じ位置で異なるコンポーネントを動的にロードおよびアンマウントします。

**基本的な使い方**

```vue
<template>
  <div>
    <button @click="currentComponent = 'HomeComponent'">Home</button>
    <button @click="currentComponent = 'AboutComponent'">About</button>

    <component :is="currentComponent"></component>
  </div>
</template>

<script>
import HomeComponent from "./HomeComponent.vue";
import AboutComponent from "./AboutComponent.vue";

export default {
  components: {
    HomeComponent,
    AboutComponent,
  },
  data() {
    return {
      currentComponent: "HomeComponent",
    };
  },
};
</script>
```

# <span style="color: #1f2937;">15.KeepAlive</span>

`<keep-alive>` は組み込みコンポーネントで、コンポーネントインスタンスを破棄せずにキャッシュするために使用します。これはコンポーネントを切り替える際に非常に有用で、特にコンポーネントの状態を保持したり、繰り返しのレンダリングコストを避けたりする場面で役立ちます。`<keep-alive>` を使用すると、コンポーネントの状態を保持したり、初期化処理の再実行を避けたりできます。

```vue
<!-- 非活跃的组件将会被缓存！ -->
<KeepAlive>
  <component :is="activeComponent" />
</KeepAlive>
```

include と exclude キーワードについて

- **`include`**: どのコンポーネントをキャッシュするかを定義する文字列または正規表現。`include` が設定されている場合、名前が一致するコンポーネントのみがキャッシュされます。
- **`exclude`**: どのコンポーネントをキャッシュしないかを定義する文字列または正規表現。`exclude` が設定されている場合、名前が一致するコンポーネントはキャッシュされません。

コンポーネントの name オプションに基づいてマッチングするため、コンポーネントが条件付きで KeepAlive にキャッシュされたい場合は、明示的に name オプションを宣言する必要があります。

事例

```vue
<!-- UserProfile.vue -->
<template>
  <div>User Profile</div>
</template>

<script>
export default {
  name: "UserProfile",
};
</script>

<!-- Settings.vue -->
<template>
  <div>Settings</div>
</template>

<script>
export default {
  name: "Settings",
};
</script>

<!-- TodoList.vue -->
<template>
  <div>Todo List</div>
</template>

<script>
export default {
  name: "TodoList",
};
</script>
```

```vue
<template>
  <keep-alive :include="['UserProfile', 'Settings']" :exclude="'TodoList'">
    <component :is="currentComponent" />
  </keep-alive>
  <button @click="currentComponent = 'UserProfile'">User Profile</button>
  <button @click="currentComponent = 'Settings'">Settings</button>
  <button @click="currentComponent = 'TodoList'">Todo List</button>
</template>

<script>
import UserProfile from "./UserProfile.vue";
import Settings from "./Settings.vue";
import TodoList from "./TodoList.vue";

export default {
  components: {
    UserProfile,
    Settings,
    TodoList,
  },
  data() {
    return {
      currentComponent: "UserProfile",
    };
  },
};
</script>
```

> **正規表現の使用**

コンポーネントが多い場合は、正規表現を使ってこれらの属性の使用を簡略化できます。例えば、`Profile` で終わるすべてのコンポーネントをキャッシュしたい場合は、次のように書けます：

```vue
<keep-alive :include="/.*Profile$/">
    <component :is="currentComponent" />
</keep-alive>
```

> **キャッシュインスタンスのライフサイクル**

コンポーネントインスタンスが DOM から削除されても、`<KeepAlive>` にキャッシュされてコンポーネントツリーの一部として残っている場合、アンマウントされるのではなく**非アクティブ**状態になります。コンポーネントインスタンスがキャッシュツリーの一部として DOM に挿入されると、再び**アクティブ化**されます。

存続し続けるコンポーネントは、[`onActivated()`](https://cn.vuejs.org/api/composition-api-lifecycle.html#onactivated) と [`onDeactivated()`](https://cn.vuejs.org/api/composition-api-lifecycle.html#ondeactivated) を通じて、対応する 2 つの状態のライフサイクルフックを登録できます：

vue

```vue
<script setup>
import { onActivated, onDeactivated } from "vue";

onActivated(() => {
  // 调用时机为首次挂载
  // 以及每次从缓存中被重新插入时
});

onDeactivated(() => {
  // 在从 DOM 上移除、进入缓存
  // 以及组件卸载时调用
});
</script>
```

注意してください：

- `onActivated` はコンポーネントのマウント時にも呼び出され、`onDeactivated` はコンポーネントのアンマウント時にも呼び出されます。

# <span style="color: #1f2937;">16.カスタムディレクティブ</span>

`<script setup>` では、`v` で始まるキャメルケースの変数はすべてカスタムディレクティブとして使用できます。

**シンプルなカスタムディレクティブの例。このディレクティブの機能は JavaScript を使って自動的にある要素にフォーカスすることです**

```vue
<template>
  <div>
    <h1>我是根组件</h1>
    <input type="text" v-focus />
  </div>
</template>
<script>
const focus = {
  mounted(el) {
    el.focus();
  },
};
export default {
  directives: {
    focus,
  },
};
</script>
```

> カスタムディレクティブの登録について

### <span style="color: #475569;">1.グローバル登録</span>

```js
import { createApp } from "vue";
import App from "./App.vue";
import { AutoFocus } from "./directives/AutoFocus";

const app = createApp(App);

// 全局注册自定义指令
app.directive("auto-focus", AutoFocus);

app.mount("#app");
```

### <span style="color: #475569;">2.コンポーネント内登録</span>

```js
// 在某个 Vue 组件内
import { AutoFocus } from "../directives/AutoFocus";

export default {
  directives: {
    AutoFocus,
  },
};
```

`<script setup>` を使用していない場合、カスタムディレクティブは `directives` オプションを通じて登録する必要があります：

```vue
export default { setup() { /*...*/ }, directives: { // 在模板中启用 v-focus
focus: { /* ... */ } } }
```

### <span style="color: #475569;">3.ディレクティブフック</span>

```js
const myDirective = {
  // 在绑定元素的 attribute 前
  // 或事件监听器应用前调用
  created(el, binding, vnode) {
    // 下面会介绍各个参数的细节
  },
  // 在元素被插入到 DOM 前调用
  beforeMount(el, binding, vnode) {},
  // 在绑定元素的父组件
  // 及他自己的所有子节点都挂载完成后调用
  mounted(el, binding, vnode) {},
  // 绑定元素的父组件更新前调用
  beforeUpdate(el, binding, vnode, prevVnode) {},
  // 在绑定元素的父组件
  // 及他自己的所有子节点都更新后调用
  updated(el, binding, vnode, prevVnode) {},
  // 绑定元素的父组件卸载前调用
  beforeUnmount(el, binding, vnode) {},
  // 绑定元素的父组件卸载后调用
  unmounted(el, binding, vnode) {},
};
```

### <span style="color: #475569;">4.フック引数[](https://cn.vuejs.org/guide/reusability/custom-directives.html#hook-arguments)</span>

ディレクティブのフックは以下の引数を渡します：

- `el`：ディレクティブがバインドされた要素。DOM を直接操作するために使用できます。
- `binding`：以下の属性を含むオブジェクト。
  - `value`：ディレクティブに渡された値。例えば `v-my-directive="1 + 1"` では、値は `2` です。
  - `oldValue`：以前の値。`beforeUpdate` と `updated` でのみ使用可能。値が変更されたかどうかに関係なく使用できます。
  - `arg`：ディレクティブに渡された引数（ある場合）。例えば `v-my-directive:foo` では、引数は `"foo"` です。
  - `modifiers`：修飾子を含むオブジェクト（ある場合）。例えば `v-my-directive.foo.bar` では、修飾子オブジェクトは `{ foo: true, bar: true }` です。
  - `instance`：このディレクティブを使用しているコンポーネントインスタンス。
  - `dir`：ディレクティブの定義オブジェクト。
- `vnode`：バインドされた要素を表す低レベルの VNode。
- `prevVnode`：以前のレンダリングでディレクティブがバインドされた要素の VNode を表します。`beforeUpdate` と `updated` フックでのみ使用可能です。

> カスタムディレクティブで要素の表示と非表示を制御する事例

```vue
<template>
  <div>
    <button @click="isVisible = !isVisible">Toggle Div</button>
    <div v-toggle="isVisible">Look at me! I can be shown or hidden.</div>
  </div>
</template>

<script>
const Toggle = {
  created(el, binding) {
    // 设置元素的初始可见状态
    el.style.display = binding.value ? "" : "none";
  },
  updated(el, binding) {
    // 根据绑定值的变化更新元素的显示状态
    if (binding.value !== binding.oldValue) {
      el.style.display = binding.value ? "" : "none";
    }
  },
};
export default {
  data() {
    return {
      isVisible: true,
    };
  },
  directives: {
    Toggle,
  },
};
</script>
```

# <span style="color: #1f2937;">17.単一ファイルコンポーネント `<script setup>`</span>

> `<script>` コードブロックに setup 属性を追加すると、中のコードはコンポーネントの setup() 関数の内容としてコンパイルされます

`<script setup>` を使用する場合、`<script setup>` で宣言されたトップレベルのバインディング（変数、関数宣言、import でインポートした内容を含む）はすべてテンプレートで直接使用できます：

```vue
<template>
  <h1 @click="b">{{ a }}</h1>
</template>
<script setup>
const a = 10;
function b() {
  console.log(123);
}
</script>
```

## <span style="color: pink;">1.属性とメソッドは return 不要</span>

```vue
<template>
  <div>
    <h2 @click="ageInc">{{ name }} is {{ age }}</h2>
  </div>
</template>

<script setup>
import { ref } from "vue";

const name = ref("CoCoyY1");
const age = ref(18);

const ageInc = () => {
  age.value++;
};
</script>
```

## <span style="color: pink;">2.子コンポーネントの自動登録</span>

`<script setup>` スコープ内の値も、カスタムコンポーネントのタグ名として直接使用できます：

```vue
<script setup>
import MyComponent from './MyComponent.vue'
</script>

<template>
  <MyComponent />
</template>
```

## <span style="color: pink;">3.動的コンポーネント</span>

> コンポーネントは文字列のコンポーネント名で登録するのではなく変数で参照されるため、
>
> `<script setup>` で動的コンポーネントを使用する場合は、動的な :is を使ってバインドする必要があります

```vue
<template>
  <div>
    <component :is="GrandSon"></component>
  </div>
</template>

<script setup>
//import HelloWorld from './components/HelloWorld.vue';
import GrandSon from "./components/GrandSon.vue";
</script>
```

## <span style="color: pink;">4.カスタムディレクティブ</span>

ローカルのカスタムディレクティブは `<script setup>` で明示的に登録する必要はありませんが、`vNameOfDirective` のような命名規則に従う必要があります：

```vue
<script setup>
const vMyDirective = {
  beforeMount: (el) => {
    // 在元素上做些操作
  },
};
</script>
<template>
  <h1 v-my-directive>This is a Heading</h1>
</template>
```

## <span style="color: pink;">5.useAttrs</span>

前に説明した属性の透過は、useAttrs で取得できます

```javascript
<script setup>import {useAttrs} from 'vue' const attrs = useAttrs()</script>
```

## <span style="color: pink;">6.defineProps</span>

- `defineProps` と `defineEmits` はどちらも `<script setup>` でのみ使用できる**コンパイラマクロ**です。インポートは不要で、`<script setup>` の処理過程とともにコンパイルされます。

`defineProps` は `props` オプションと同じ値を受け取ります、

```vue
<!--App.vue-->
<template>
  <div>
    <h2>我是父组件！</h2>
    <my-child msg="hello"></my-child>
  </div>
</template>

<script setup>
import MyChild from "./MyChild.vue";
</script>

<!--MyChild.vue-->
<template>
  <h1>我是子组件 {{ props.msg }}</h1>
</template>

<script setup>
const props = defineProps({
  msg: String,
});
</script>
```

```js
defineProps({
  // 基础类型检查
  // （给出 `null` 和 `undefined` 值则会跳过任何类型检查）
  propA: Number,
  // 多种可能的类型
  propB: [String, Number],
  // 必传，且为 String 类型
  propC: {
    type: String,
    required: true,
  },
  // 必传但可为 null 的字符串
  propD: {
    type: [String, null],
    required: true,
  },
  // Number 类型的默认值
  propE: {
    type: Number,
    default: 100,
  },
  // 对象类型的默认值
  propF: {
    type: Object,
    // 对象或数组的默认值
    // 必须从一个工厂函数返回。
    // 该函数接收组件所接收到的原始 prop 作为参数。
    default(rawProps) {
      return { message: "hello" };
    },
  },
  // 自定义类型校验函数
  // 在 3.4+ 中完整的 props 作为第二个参数传入
  propG: {
    validator(value, props) {
      // The value must match one of these strings
      return ["success", "warning", "danger"].includes(value);
    },
  },
  // 函数类型的默认值
  propH: {
    type: Function,
    // 不像对象或数组的默认，这不是一个
    // 工厂函数。这会是一个用来作为默认值的函数
    default() {
      return "Default function";
    },
  },
});
```

検証オプションの `type` は以下のネイティブコンストラクタのいずれかです：

- `String`
- `Number`
- `Boolean`
- `Array`
- `Object`
- `Date`
- `Function`
- `Symbol`
- `Error`

## <span style="color: pink;">7.defineEmits</span>

```vue
<!--App.vue-->
<template>
  <div>
    <h2>我是父组件！</h2>
    <my-child msg="hello" @fn="change"></my-child>
  </div>
</template>

<script setup>
import MyChild from "./MyChild.vue";
function change() {
  alert(123);
}
</script>

<!--MyChild.vue-->
<template>
  <h1 @click="a">我是子组件 {{ props.msg }}</h1>
</template>

<script setup>
const props = defineProps({
  msg: String,
});

const emit = defineEmits(["fn", "fn2"]);

function a() {
  emit("fn");
}
</script>
```

## <span style="color: pink;">8.defineExpose</span>

> **前提知識の補足：ref でコンポーネントオブジェクトを取得する方法**
>
> Vue3 で ref を使って要素ノードにアクセスする方法は Vue2 とは少し異なります。Vue3 には this がありませんから、当然 this.$refs もありません。ref を取得するには、変数を宣言する方法しかありません。

```vue
<template>
  <div ref="hello">hello</div>
</template>
<script setup>
import { onMounted } from "vue";
const hello = ref(null);
onMounted(() => {
  console.log(hello.value); // <div>hello</div>
});
</script>
```

上記のコードでも同様に div 要素に ref 属性を追加しました。この要素を取得するために、ref 属性名と同じ名前の変数 hello を宣言し、hello.value の形式でその div 要素を取得しました。

**注意点：**

- 変数名は ref で命名した属性名と一致している必要があります。
- hello.value の形式で DOM 要素を取得します。
- DOM のレンダリングが完了してからでないと hello.value を取得できません。そうでないと null になります。

以前、親コンポーネントから子コンポーネントを呼び出す方法はこのように書いていました

```vue
<!--父组件-->
<template>
  <div>
    <HelloWorld ref="child" />
    <button @click="change">按钮</button>
  </div>
</template>
<script>
import HelloWorld from "./components/HelloWorld.vue";
export default {
  components: {
    HelloWorld,
  },
  methods: {
    change() {
      this.$refs.child.fn();
    },
  },
};
</script>
<!----------------------子组件-------------------------------->
<template>
  <div>
    <h1>我是子组件</h1>
  </div>
</template>

<script>
export default {
  methods: {
    fn() {
      alert(1);
    },
  },
};
</script>
```

> しかし子コンポーネントが `<script setup>` の場合、親コンポーネントから直接呼び出すとメソッド未定義と表示されます。公式サイトにはこうあります：`<script setup>` を使用したコンポーネントはデフォルトで閉じており、つまりテンプレート ref や $parent チェーンで取得したコンポーネントの公開インスタンスは、`<script setup>` で宣言されたバインディングを一切公開しません。そのため、親コンポーネントは子コンポーネントのメソッドに直接アクセスできません。子コンポーネントが手動で公開する必要があります。

この場合、子コンポーネントで以下のように変更すれば、親コンポーネントから正常に呼び出せます

```vue
<template>
  <div>
    <h1>我是子组件</h1>
  </div>
</template>

<script setup>
import { ref } from "vue";
let a = ref(100);
function fn() {
  alert(1);
}
defineExpose({
  fn,
  a,
});
</script>
```

```vue
<!--父组件-->
<template>
  <div>
    <HelloWorld ref="child" />
    <button @click="change">按钮</button>
  </div>
</template>

<script>
import HelloWorld from "./components/HelloWorld.vue";
export default {
  components: {
    HelloWorld,
  },
  methods: {
    change() {
      this.$refs.child.fn();
      console.log(this.$refs.child.a);
    },
  },
};
</script>
<!----------------------------vue3写法---------------------------------------->
<script setup>
import HelloWorld from "./components/HelloWorld.vue";
import { ref } from "vue";
const child = ref(null);
function change() {
  child.value.fn();
}
</script>
```

## <span style="color: pink;">9.defineModel</span>

> `defineModel` はマクロなので、vue から `import` でインポートする必要はなく、直接使用できます。このマクロは双方向バインディングの prop を宣言するために使用でき、親コンポーネントの `v-model` を通じて使用します。

https://www.cnblogs.com/heavenYJJ/p/18006048

v-model はフォームに適用され、コンポーネントには直接使用できません。カプセル化してコンポーネントで v-model を使用できるようにしたい場合、通常はこのようにします

カスタムコンポーネントで `v-model` を使用すると、Vue は自動的に以下の 2 つの側面にマッピングします：

1. **Prop 名**：デフォルトでは、`v-model` がバインドする prop 名は `modelValue` です。
2. **イベント名**：デフォルトでは、`v-model` がバインドするイベント名は `update:modelValue` です。

そのため、`v-model` は自動的に `modelValue` という名前の prop にバインドされ、`update:modelValue` という名前のイベントを監視して、双方向バインディングの効果を実現します。

```vue
<!--父组件-->
<template>
  <div>
    <Child v-model="inputValue" />
    <p>Input Value: {{ inputValue }}</p>
  </div>
</template>

<script>
import Child from "./Child.vue";

export default {
  components: {
    Child,
  },
  data() {
    return {
      inputValue: "",
    };
  },
};
</script>

<!--子组件-->
<template>
  <input
    :value="modelValue"
    @input="$emit('update:modelValue', $event.target.value)"
  />
  <h1>我是子组件{{ modelValue }}</h1>
</template>

<script setup>
defineProps(["modelValue"]);
</script>
```

defineModel があれば子コンポーネントのコードを直接変更するだけです

```vue
<template>
  <input v-model="model" />
</template>

<script setup>
const model = defineModel();
</script>
```

> `defineModel` の戻り値は `ref` で、子コンポーネント内で `model` 変数の値を変更でき、親コンポーネントの `inputValue` 変数の値も同期して更新されます。これにより双方向バインディングを実現できます。

defineModel は実質的に、子コンポーネント内で model という名前の ref 変数と modelValue の props を定義し、props の modelValue を watch しています。props の modelValue の値が変更されると model 変数の値が同期して更新されます。また、子コンポーネント内で model 変数の値を変更すると update:modelValue イベントが発行され、親コンポーネントがこのイベントを受信すると親コンポーネント内の対応する変数の値が更新されます。

> では defineModel は属性を定義するものですが、この属性は props のように属性を設定できるのでしょうか

```js
const model = defineModel({ type: String, default: "20" }); //也是可以的，和props的类型规定是一样的
```

> では複数の双方向バインディングがある場合はどうでしょうか

```vue
<template>
  <div>
    <Child v-model:aa="inputValue1" />
    <Child v-model:bb="inputValue2" />
  </div>
</template>

<script>
import Child from "./Child.vue";

export default {
  components: {
    Child,
  },
  data() {
    return {
      inputValue1: "11",
      inputValue2: "22",
    };
  },
};
</script>
<!--子组件-->
<template>
  <input v-model="model1" />
  <h1>我是子组件model1{{ model1 }}</h1>
  <input v-model="model2" />
  <h1>我是子组件model2{{ model2 }}</h1>
</template>

<script setup>
const model1 = defineModel("aa");
const model2 = defineModel("bb");
// 或者：声明带选项的 "count" prop
const count = defineModel("count", { type: Number, default: 0 });
</script>
```

## <span style="color: pink;">10.defineComponent</span>

> vue3 では defineComponent が新しく追加されました。それは何のロジックも実装しておらず、setup 関数をラップして options のオブジェクトを返すだけです。その存在は渡されたオブジェクト全体に対応する型を取得させるためだけのもので、完全に TypeScript に奉仕するために存在しており、TypeScript 下でコンポーネントに正しい引数の型推論を与えます

```vue
<template>
  <div @click="change">{{ str }}</div>
</template>
<script>
import { ref, defineComponent } from "vue";
export default defineComponent({
  created() {
    alert(1);
  },
  setup() {
    const str = ref(123);
    function change() {
      str.value = "hello";
    }
    return {
      str,
      change,
    };
  },
});
</script>
```

# <span style="color: #1f2937;">18.Teleport(瞬間移動コンポーネント)</span>

> `<Teleport>` は組み込みコンポーネントで、コンポーネント内部のテンプレートの一部をそのコンポーネントの DOM 構造の外側の位置に「転送」できます。

最も簡単な使い方

```vue
<template>
  <div>hello</div>
  <teleport to="body">
    <div class="modal">我是一个弹窗</div>
  </teleport>
</template>
```

要素を確認すると、modal が app の下ではなく body の下に追加されていることがわかります

```vue
<!--可以用其他的css选择器-->
<teleport to="#some-id" />
<teleport to=".some-class" />
<teleport to="[data-teleport]" />
```

# <span style="color: #1f2937;">19.クロスオリジン問題</span>

Vite では、Vite 設定ファイル `vite.config.js`（TypeScript を使用する場合は `vite.config.ts`）を変更してプロキシを設定できます。具体的な手順は以下のとおりです：

1. **`vite.config.js` ファイルを開くか作成します**

2. **設定ファイルにプロキシ設定を追加します**

   プロキシ設定は通常 `server.proxy` オプションの下で定義します。例えば、フロントエンドアプリが `/api` パスの下のリソースにアクセスしようとし、実際のバックエンドサービスが `http://localhost:8080` にデプロイされている場合は、以下のようにプロキシを設定できます：

   ```js
   import { fileURLToPath, URL } from "node:url";
   import { defineConfig } from "vite";
   import vue from "@vitejs/plugin-vue";
   // https://vitejs.dev/config/
   export default defineConfig({
     plugins: [vue()],
     resolve: {
       alias: {
         "@": fileURLToPath(new URL("./src", import.meta.url)),
       },
     },
     server: {
       proxy: {
         "/api": {
           target: "https://api.jisuapi.com/tv",
           changeOrigin: true,
           rewrite: (path) => path.replace(/^\/api/, ""),
         },
       },
     },
   });
   ```

   この設定では、`changeOrigin: true` はプロキシリクエストの送信元を変更し、`rewrite` 設定項目は実際にバックエンドへ送信されるパスを変更するために使用され、ここではパス内の `/api` 部分を削除しています。

# <span style="color: #1f2937;">17.vue2 vs vue3</span>

1.vue3 のコンポーネントは複数のルートノードを含めますが、vue2 は 1 つのルートノードしか含めません

2.vue3 の Composition API、新しく `<script setup>` シンタックスシュガーを追加

3.vue3 で新しく teleport コンポーネントを追加

4.vue3 は複数のルートノードをサポート

## <span style="color: pink;">非互換性の変更</span>

1.v-if と v-for が同じ要素に作用する場合、`v-if` は `v-for` よりも高い優先度を持ちます。

2.2.x では、`render` 関数は自動的に `h` 関数を受け取りますが、3.x では `h` 関数はグローバルにインポートされ、引数として自動的に渡されなくなりました

3.`v-on` 修飾子として数字（キーコード）を使用することはサポートされなくなりました

# <span style="color: #1f2937;">18.Vue-Router</span>

ルーティング中国語公式サイト

https://router.vuejs.org/zh/

インストール

> npm install vue-router@4

## <span style="color: pink;">1.ルートの作成</span>

==src-router-index.js==

```js
import { createRouter, createWebHashHistory } from "vue-router";
import Home from "../components/Home.vue";
import About from "../components/About.vue";
const routes = [
  { path: "/", component: Home, name: "home" }, //name属性可选，作为路由的名字，跳转的时候可以用
  { path: "/about", component: About },
];

let vueRouter = createRouter({
  //Vue Router 不再是一个类，而是一组函数。现在你不用再写 new Router()，而是要调用 createRouter:
  routes,
  history: createWebHashHistory(), //mode: 'history' 配置已经被一个更灵活的 history 配置所取代。根据你使用的模式，你必须用适当的函数替换它：
});
export default vueRouter;
```

- `"history"`: `createWebHistory()` ==HTML5 モード（推奨）==

- `"hash"`: `createWebHashHistory()`

内部的に渡される実際の URL の前にハッシュ文字（`#`）を使用します。この部分の URL はサーバーに送信されないため、サーバー側で特別な処理を行う必要はありません。ただし、**SEO に悪影響があります**。これが気になる場合は HTML5 モードを使用できます

==main.js==

> ルータープラグインを登録

```js
import router from "./router/index";
createApp(App).use(router).mount("#app");
//或者下面这个写法也可以
const app = createApp(App);
app.use(router);
app.mount("#app");
```

ほとんどの Vue プラグインと同様に、`use()` は `mount()` の前に呼び出す必要があります。

このプラグインが何をするのか気になるなら、その役割は以下を含みます：

1. [グローバル登録](https://cn.vuejs.org/guide/components/registration.html#global-registration) `RouterView` と `RouterLink` コンポーネント。
2. グローバルな `$router` と `$route` 属性を追加。
3. `useRouter()` と `useRoute()` コンポジション関数を有効化。
4. ルーターによる初期ルートの解決をトリガー。

図のようなエラーが発生した場合

==解決方法==

> 解決：
>
> JavaScript の検証を無効にします。VSCode の settings.json ファイルに JSON 形式のコードを追加します：
>
> （MAC では command + P で settings.json を検索するか、[vscode](https://link.zhihu.com/?target=https%3A//so.csdn.net/so/search%3Fq%3Dvscode%26spm%3D1001.2101.3001.7020) で Crtl+shift+P、setting.json を入力）
>
> コードに `"javascript.validate.enable": false` を入力すれば解決します

## <span style="color: pink;">2.router-view と router-link</span>

> コンポーネント RouterView と RouterLink はどちらもグローバル登録されているため、コンポーネントテンプレートでインポートする必要はありません。ただし、import { RouterLink } from 'vue-router' のようにローカルにインポートすることもできます。
>
> テンプレートでは、コンポーネント名は PascalCase スタイルまたは kebab-case スタイルにできます。Vue のテンプレートコンパイラは両方の形式をサポートしているため、<RouterView> と <router-view> は通常等価です。この場合は自分のプロジェクトで使用している規約に従うべきです。

> router-link の使用について

`<RouterLink>` の基本的な使い方は比較的簡単で、以下にいくつかの例と説明を示します：

1. **パスへのリンク**： `to` 属性で直接ナビゲート先のルートパスを指定します。

   ```plain
   <RouterLink to="/about">About Us</RouterLink>Copy
   ```

2. **ルート名の使用**： ルート設定で名前付きルートを使用している場合、`to` 属性にオブジェクトを渡してルートの `name` を指定できます。

   ```plain
   <RouterLink :to="{ name: 'user', params: { userId: 123 }}">User Profile</RouterLink>Copy
   ```

   ここで `name` はルート設定のルート名に対応し、`params` はルートパラメータに対応します。

3. **クエリパラメータ付きのリンク**： `to` 属性のオブジェクトに `query` 属性を追加して、URL のクエリパラメータを指定します。

   ```plain
   <RouterLink :to="{ name: 'search', query: { keyword: 'vue' }}">Search</RouterLink>Copy
   ```

   上記のリンクは `/search?keyword=vue` のような URL を生成します。

## <span style="color: pink;">3.動的ルート</span>

複数のパスが同じルート画面にマッチします

$route は現在のルートオブジェクトを表します：

複数の動的ルートを追加することもできます

⚠️==注意==

2 つの異なる動的ルートで、動的パスを切り替えるとき、同じコンポーネントインスタンスが再利用されます。2 つのルートが同じコンポーネントをレンダリングするため、コンポーネントのライフサイクルフックが呼び出されないことにもなります

同じコンポーネント内のパラメータの変化に応答するには、$route オブジェクト上の任意の属性を watch するだけでよいです。この場面では $route.params です：

```vue
<script setup>
import { watch } from "vue";
import { useRoute } from "vue-router";
const route = useRoute();
watch(
  () => route.params.id,
  (newId, oldId) => {
    // 对路由变化做出响应...
  },
);
</script>
```

コンポーネントの onUpdated フックを使用しても動的ルート部分の変化を監視できますが、推奨されません

`onUpdated` はコンポーネント内のデータ変化によって引き起こされる DOM 更新に応答するのにより適しており、ルートの変化を検出するためのものではありません。動的ルートの変化を効果的に監視するには、Vue Router が提供する関連 API を使用すべきです。

## <span style="color: pink;">4.プログラマティックナビゲーション</span>

router-link タグで遷移できますが、多くの場合はタグをクリックして遷移するのではなく、例えばログイン成功時に遷移する場合など、クリックではなくあるイベントのコールバックとして行います；

**setup 内では this にアクセスできないため、this.$router や this.$route に直接アクセスできません。代わりに useRouter と useRoute 関数を使用します：**

> useRouter を呼び出してルートオブジェクトを取得

```js
const router = useRouter();
// 字符串路径
router.push("/users/eduardo");

// 带有路径的对象
router.push({ path: "/users/eduardo" });

// 命名的路由，并加上参数，让路由建立 url
router.push({ name: "user", params: { username: "eduardo" } });

// 带查询参数，结果是 /register?plan=private
router.push({ path: "/register", query: { plan: "private" } });

// 带 hash，结果是 /about#team
router.push({ path: "/about", hash: "#team" });
```

> 現在の位置を置き換え

その役割は `router.push` に似ていますが、唯一の違いはナビゲーション時に history に新しいレコードを追加しないことです。名前が示すように、現在のエントリを置き換えます。

| 宣言的                            | プログラマティック                |
| :-------------------------------- | :-------------------- |
| `<router-link :to="..." replace>` | `router.replace(...)` |

`router.push` に渡す `to` 引数に `replace: true` 属性を直接追加することもできます：

```js
router.push({ path: "/home", replace: true });
// 相当于
router.replace({ path: "/home" });
```

## <span style="color: pink;">5.ネストされたルート</span>

あるコンポーネント内部にさらにルーティングがある場合、そのコンポーネント内部でさらに router-view を定義する必要があります

対応するルート設定項目の設定

```js
const routes = [
  {
    path: "/user",
    component: User,
    children: [
      {
        // 当 /user/profile 匹配成功
        // UserProfile 将被渲染到 User 的 <router-view> 内部
        path: "profile",
        component: UserProfile,
      },
      {
        // 当 /user/posts 匹配成功
        // UserPosts 将被渲染到 User 的 <router-view> 内部
        path: "posts",
        component: UserPosts,
      },
    ],
  },
];
```

⚠️：子ルートのパスの前にスラッシュを付けない場合、デフォルトでは親ルートをベースに積み重ねられます

スラッシュで始まるものはデフォルトですべてルートパスです。子ルートのパスを /profile と書いた場合、デフォルトでは親ルートをベースに積み重ねられません

## <span style="color: pink;">6.名前付きビュー</span>

公式の事例を直接参照してください

## <span style="color: pink;">7.リダイレクトとエイリアス</span>

> リダイレクト

リダイレクトも `routes` 設定で完了します。以下の例は `/home` から `/` へのリダイレクトです：

```plain
const routes = [{ path: '/home', redirect: '/' }]
```

リダイレクトのターゲットは名前付きルートでもかまいません：

```plain
const routes = [{ path: '/home', redirect: { name: 'homepage' } }]


```

`redirect` を書くときは `component` 設定を省略できます。なぜなら直接アクセスされることがないため、レンダリングするコンポーネントがないからです。唯一の例外は[ネストされたルート](https://router.vuejs.org/zh/guide/essentials/nested-routes.html)です：ルートレコードに `children` と `redirect` 属性がある場合、`component` 属性も持つべきです。

> エイリアス

```js
const routes = [{ path: "/", component: Homepage, alias: "/home" }];
```

## <span style="color: pink;">8.ルートのパラメータ受け渡し</span>

`props` を `true` に設定すると、`route.params` がコンポーネントの props に設定されます。

URL `/search?q=vue` は `{query: 'vue'}` を props として `SearchUser` コンポーネントに渡します。

名前付きビューを持つルートの場合、各名前付きビューに `props` 設定を定義する必要があります：

```js
const routes = [
  {
    path: "/user/:id",
    components: { default: User, sidebar: Sidebar },
    props: { default: true, sidebar: false },
  },
];
```

## <span style="color: pink;">9.ワイルドカード</span>

**vue2:**

```js
import { createRouter, createWebHashHistory } from "vue-router";
import Home from "../components/Home.vue";
import About from "../components/About.vue";
import NotFound from "../components/NotFound.vue";
const routes = [
  { path: "/", component: Home },
  { path: "/about", component: About },
  { path: "*", component: NotFound },
];
```

**vue3:**

```js
import Home from "./components/Home.vue";
import NotFound from "./components/NotFound.vue";

const routes = [
  { path: "/", component: Home },
  // 其他路由规则...
  { path: "/:pathMatch(.*)*", name: "NotFound", component: NotFound },
];

const router = createRouter({
  history: createWebHistory(),
  routes,
});

export default router;
```

- ```plain
  /:pathMatch(.*)*
  ```

  : 这是一个通配符路由。
  - `:pathMatch` 是动态路由的参数名，你可以随意命名，但通常命名为 `pathMatch` 以表明它的用途。
  - `(.*)` 是一个正则表达式，用于匹配任意字符串。
  - `*` 表示这个匹配规则可以应用于任意数量的路径段，使得 `/any/random/path` 都能匹配到。

## <span style="color: pink;">10.keep-alive 的使用</span>

**vue-router 3.x**

```vue
<keep-alive>
      <router-view></router-view>
   </keep-alive>
```

**vue-router 4.x**

按照之前的使用会报警告

正确写法

```vue
<router-view v-slot="{ Component }">
  <keep-alive>
    <component :is="Component" :key="$route.name" v-if="$route.meta.keepAlive" />
  </keep-alive>
  <component :is="Component" :key="$route.name" v-if="!$route.meta.keepAlive" />
</router-view>
```

在 `v-slot` 后面的对象包含以下属性:

- `Component`: 这是一个通过命名插槽将匹配到的组件传递给插槽的属性。你可以在模板中使用 `Component` 属性来渲染匹配到的组件。例如，`<component :is="Component" />` 将会渲染匹配到的组件。
- `route`: 这是当前路由的信息对象。它具有以下属性：
  - `path`: 当前路由的路径。
  - `params`: 一个对象，包含动态路径参数和其对应的值。
  - `query`: 一个对象，包含查询参数和其对应的值。
  - `hash`: URL 中的 hash 部分。
- `router`: 这是 Vue Router 的实例，它提供了一些实用方法和属性，例如 `router.push()` 和 `router.go()`。
- `slotProps`: 这是 `<router-view>` 组件内部的插槽属性对象。它可以包含一些额外的属性，它们是为特定路由设置的属性。通常，你可以在路由配置中使用 `meta` 属性来定义这些属性。

## <span style="color: pink;">11.配合组合式 api</span>

因为我们在 setup 里面没有访问 this，所以我们不能再直接访问 this.$router 或 this.$route。作为替代，我们使用 useRouter 和 useRoute 函数：

```JS
import { useRouter, useRoute } from 'vue-router'
export default {
    setup() {
        console.log(useRoute())
        console.log(useRouter())
        return {}
    }
}
```

## <span style="color: pink;">12.导航守卫</span>

> 全局前置守卫

```js
const router = createRouter({ ... })

router.beforeEach((to, from) => {
  // ...
  // false を返してナビゲーションをキャンセル
  return false
})
```

导航守卫可以返回的值有

- false: 取消导航
- 路由对象：通过一个路由地址重定向到一个不同的地址，如同调用 `router.push()`，且可以传入诸如 `replace: true` 或 `name: 'home'` 之类的选项。它会中断当前的导航，同时用相同的 `from` 创建一个新导航。
- 不写返回值：继续执行

```js
import { createRouter, createWebHistory } from "vue-router";

const router = createRouter({
  history: createWebHistory(),
  routes: [
    // ルート定義...
  ],
});

router.beforeEach(async (to, from) => {
  if (
    // ユーザーがログイン済みかチェック
    !isAuthenticated &&
    // ❗️ 無限リダイレクトを避ける
    to.name !== "Login"
  ) {
    // ユーザーをログインページにリダイレクト
    return { name: "Login" };
  }
});
```

> 全局解析守卫

这个守卫在所有组件内守卫和异步路由组件被解析后执行，但是在导航被确认之前运行。这意味着所有的异步操作（比如数据获取或异步组件解析）都已完成。``

```js
import { createRouter, createWebHistory } from "vue-router";

const routes = [
  /* あなたのルートオブジェクト */
];
const router = createRouter({
  history: createWebHistory(),
  routes,
});

router.beforeResolve(async (to, from) => {
  // ここにあなたのロジックを追加できます
  // 例えば、ユーザー権限をチェックしたり、すべてがロード済みか再確認したり
  console.log("beforeResolve guard");
});

export default router;
```

> 全局后置钩子

和守卫不同的是，这些钩子不会接受 `next` 函数也不会改变导航本身,并且不需要返回值

```js
router.afterEach((to, from) => {
  sendToAnalytics(to.fullPath);
});
```

> 路由独享的守卫

```JS
const routes = [
  {
    path: '/users/:id',
    component: UserDetails,
    beforeEnter: (to, from) => {
      // reject the navigation
      return false
    },
  },
]
```

当配合[嵌套路由](https://router.vuejs.org/zh/guide/essentials/nested-routes.html)使用时，父路由和子路由都可以使用 `beforeEnter`。如果放在父级路由上，路由在具有相同父级的子路由之间移动时，它不会被触发。例如：

js

```js
const routes = [
  {
    path: "/user",
    beforeEnter() {
      // ...
    },
    children: [
      { path: "list", component: UserList },
      { path: "details", component: UserDetails },
    ],
  },
];
```

示例中的 `beforeEnter` 在 `/user/list` 和 `/user/details` 之间移动时不会被调用，因为它们共享相同的父级路由。如果我们直接将 `beforeEnter` 守卫放在 `details` 路由上，那么在这两个路由之间移动时就会被调用。

> 组件内的守卫

```VUE
<script>
export default {
  beforeRouteEnter(to, from) {
    // このコンポーネントをレンダリングする対応ルートが検証される前に呼び出される
    // コンポーネントインスタンス `this` は取得できません！
    // ガードが実行されるとき、コンポーネントインスタンスはまだ作成されていないからです！
  },
  beforeRouteUpdate(to, from) {
    // 現在のルートが変わったが、このコンポーネントが再利用されるときに呼び出される
    // 例えば、動的パラメータを持つパス `/users/:id` で、`/users/1` と `/users/2` の間を移動するとき、
    // 同じ `UserDetails` コンポーネントがレンダリングされるため、コンポーネントインスタンスが再利用されます。このフックはこの状況で呼び出されます。
    // この状況が発生するとき、コンポーネントはすでにマウント済みなので、ナビゲーションガードはコンポーネントインスタンス `this` にアクセスできます
  },
  beforeRouteLeave(to, from) {
    // このコンポーネントをレンダリングする対応ルートから離れるナビゲーション時に呼び出される
    // `beforeRouteUpdate` と同様に、コンポーネントインスタンス `this` にアクセスできます
  },
}
</script>
```

**完整的导航解析流程**

1. 导航被触发。
2. 在失活的组件里调用 `beforeRouteLeave` 守卫。
3. 调用全局的 `beforeEach` 守卫。
4. 在重用的组件里调用 `beforeRouteUpdate` 守卫(2.2+)。
5. 在路由配置里调用 `beforeEnter`。
6. 解析异步路由组件。
7. 在被激活的组件里调用 `beforeRouteEnter`。
8. 调用全局的 `beforeResolve` 守卫(2.5+)。
9. 导航被确认。
10. 调用全局的 `afterEach` 钩子。
11. 触发 DOM 更新。
12. 调用 `beforeRouteEnter` 守卫中传给 `next` 的回调函数，创建好的组件实例会作为回调函数的参数传入。

新增了两个组合式函数，作为导航守卫

```vue
<template>
  <div>
    <h1 @click="go">私は about</h1>
  </div>
</template>

<script setup>
import {
  useRoute,
  useRouter,
  onBeforeRouteLeave,
  onBeforeRouteUpdate,
} from "vue-router";

onBeforeRouteLeave((to, from) => {
  console.log(99, to, from);
});
onBeforeRouteUpdate((to, from) => {
  console.log("更新しました", to, from);
});
</script>

<style lang="scss" scoped></style>
```

## <span style="color: pink;">13.路由元信息</span>

路由元数据（meta fields）提供了一种灵活的方式来附加自定义信息到路由对象上。这些信息随后可以在路由守卫、组件内或视图中被访问和使用，从而实现基于路由的权限控制、面包屑生成、标题管理等功能。

默认拿到你访问路由的 meta 信息，

如果是嵌套路由，可以在 matched 里获得

```js
import { createRouter, createWebHashHistory } from "vue-router";
import Home from "@/components/Home.vue";
import About from "@/components/About.vue";
const routes = [
  { path: "/", component: Home, name: "home" },
  {
    path: "/about",
    component: About,
    meta: { msg: "about" },
    children: [
      {
        path: "aa",
        component: () => import("@/components/HelloWorld.vue"),
        meta: { msg: "about3" },
      },
    ],
  },
];

let vueRouter = createRouter({
  routes,
  history: createWebHashHistory(),
});
vueRouter.beforeEach((to, from) => {
  console.log(to.meta);
});

export default vueRouter;
```

## <span style="color: pink;">14.动态路由</span>

这里是一个简单的示例，展示如何使用 `addRoute()` 方法：

```js
import { createRouter, createWebHistory } from "vue-router";

const Home = () => import("@/components/Home.vue");
const About = () => import("@/components/About.vue");

const routes = [{ path: "/", name: "Home", component: Home }];

const router = createRouter({
  history: createWebHistory(),
  routes,
});

// Dynamically add the About route
router.addRoute({ path: "/about", name: "About", component: About });
Copy;
```

#### <span style="color: #475569;">条件性添加路由</span>

通常情况下，添加路由可能依赖于应用程序的某些状态，例如用户登录后：

```js
function addAdminRoutes() {
  const AdminPanel = () => import("@/components/AdminPanel.vue");
  const UserList = () => import("@/components/UserList.vue");

  router.addRoute({ path: "/admin", name: "Admin", component: AdminPanel });
  router.addRoute({ path: "/users", name: "Users", component: UserList });
}

if (user.isLoggedIn && user.isAdministrator) {
  addAdminRoutes();
}
Copy;
```

#### <span style="color: #475569;">向存在的命名路由添加子路由</span>

你还可以向已有的命名路由添加子路由。例如，将子路由添加到一个名为 `Account` 的父路由：

```js
const UserSettings = () => import("@/components/UserSettings.vue");
const UserOrders = () => import("@/components/UserOrders.vue");

router.addRoute("Account", {
  path: "settings",
  name: "Settings",
  component: UserSettings,
});
router.addRoute("Account", {
  path: "orders",
  name: "Orders",
  component: UserOrders,
});
```

## <span style="color: pink;">15</span>

## <span style="color: pink;">查看现有路由</span>

Vue Router 提供了两个功能来查看现有的路由：

- [`router.hasRoute()`](https://router.vuejs.org/zh/api/interfaces/Router.html#Methods-hasRoute)：检查路由是否存在。
- [`router.getRoutes()`](https://router.vuejs.org/zh/api/interfaces/Router.html#Methods-getRoutes)：获取一个包含所有路由记录的数组。

# <span style="color: #1f2937;">19.pinia</span>

Pinia 最初是在 2019 年 11 月左右重新设计使用 Composition API 。从那时起，最初的原则仍然相同，但 Pinia 对 Vue 2 和 Vue 3 都有效，并且不需要您使用组合 API。

pinia

## <span style="color: pink;">1.安装</span>

```plain
npm install pinia
```

## <span style="color: pink;">2.基本用法</span>

==main.js==

```js
import { createApp } from "vue";
import App from "./App.vue";
import "./mock/index";
import router from "./router/index";
import { createPinia } from "pinia";
//pinia インスタンスを作成
const pinia = createPinia();
//ルートインスタンスにマウント
createApp(App).use(router).use(pinia).mount("#app");
```

或者如下写法也可以：

## <span style="color: pink;">3.创建 store</span>

> 创建 store

- `defineStore()` 的第二个参数可接受两类值：Setup 函数或 Option 对象。

- `state` 是 store 的数据 (`data`)，`getters` 是 store 的计算属性 (`computed`)，而 `actions` 则是方法 (`methods`)。

> 1.**Option Store**

_src-store-index.js_

```js
import { defineStore } from "pinia";
//1.store を定義
export const useStore = defineStore("main", {
  //最初の引数はアプリケーション内で store の一意な id、
  state: () => {
    //// 完全な型推論ができるアロー関数の使用を推奨
    return {
      num: 0,
    };
  },
  getters: {},
  actions: {},
});
```

> 2.**Setup Store**

```js
export const useCounterStore = defineStore("counter", () => {
  const count = ref(0);
  const doubleCount = computed(() => count.value * 2);
  function increment() {
    count.value++;
  }

  return { count, doubleCount, increment }; //コンポーネントの setup と同じで、戻り値を書く必要があります
});
```

在 _Setup Store_ 中：

- `ref()` 就是 `state` 属性
- `computed()` 就是 `getters`
- `function()` 就是 `actions`

> 关于 store 的定义

你可以定义任意多的 store，但为了让使用 pinia 的益处最大化 (比如允许构建工具自动进行代码分割以及 TypeScript 推断)，**你应该在不同的文件中去定义 store**。

## <span style="color: pink;">3.使用数据</span>

**注意事项：**

- store 是一个用 reactive 包装的对象，这意味着不需要在 getters 后面写 .value
- 像 setup 中的 props 一样，我们不能对它进行解构，解构之后不是响应式的

==App.vue==

```vue
<template>
  <h1>hello vue3</h1>
  <h1>{{ store.num }}</h1>
</template>
<script setup>
import { useStore } from "./store";

const store = useStore();
console.log(store.num);
</script>
```

## <span style="color: pink;">4.storeToRefs()</span>

为了从 store 中提取属性时保持其响应性，你需要使用 `storeToRefs()`。它将为每一个响应式属性创建引用。当你只使用 store 的状态而不调用任何 action 时，它会非常有用。请注意，你可以直接从 store 中解构 action，因为它们也被绑定到 store 上：

```vue
<script setup>
import { storeToRefs } from "pinia";
const store = useCounterStore();
// `name` と `doubleCount` はリアクティブな ref です
// 同時にプラグインで追加された属性も ref として抽出されます
// また、すべての action や非リアクティブ（ref でも reactive でもない）属性はスキップされます
const { name, doubleCount } = storeToRefs(store);
// action である increment は直接分割代入できます
const { increment } = store;
</script>
```

## <span style="color: pink;">4.修改数据</span>

pinia 的数据可以直接改

```vue
<template>
  <h1>hello vue3</h1>
  <h1 @click="change">{{ store.num }}</h1>
</template>
<script setup>
import { useStore } from "./store";

const store = useStore();
function change() {
  store.num++;
}
console.log(store.num);
</script>
```

对象形式的数据也可以直接改

```vue
<!-------------------------store --------------------->
export const useStore=defineStore("main",{ state: () => { return { num:0, obj:{
name:"小明", age:18, like:["バスケットボール","サッカー"] } } }, getters:{ double(state){return
state.num*2} }, actions:{} })
<!------------------------------->
<template>
  <h1>hello vue3</h1>
  <h1 @click="change">{{ store.num }} {{ store.obj }}</h1>
  <button @click="reset">リセット</button>
</template>
<script setup>
import { useStore } from "./store";

const store = useStore();

let { num } = store;

function change() {
  store.obj.like[0] = "小红";
}

function reset() {
  store.$reset();
}
console.log(store.num);
</script>
```

如果想直接修改多个数据，可以使用`$patch` 方法批量修改

```js
function change() {
  store.$patch({
    num: ++store.num,
    obj: { ...store.obj, name: "小红" },
  });
}
```

但是上面写法可能麻烦，$patch 还接受一个函数当参数

```js
function change() {
  store.$patch((state) => {
    state.num++;
    state.obj.name = "小红";
  });
}
```

## <span style="color: pink;">5.重置数据</span>

```vue
<template>
  <h1>hello vue3</h1>
  <h1 @click="change">{{ store.num }}</h1>
  <button @click="reset">リセット</button>
</template>
<script setup>
import { useStore } from "./store";

const store = useStore();
function change() {
  store.num++;
}

function reset() {
  store.$reset();
}
console.log(store.num);
</script>
```

## <span style="color: pink;">6.使用 actions 修改数据</span>

==store-index.js==

```js
import { defineStore } from "pinia";
//1.store を定義
export const useStore = defineStore("main", {
  state: () => {
    return {
      num: 0,
      obj: {
        name: "小明",
        age: 18,
        like: ["バスケットボール", "サッカー"],
      },
    };
  },
  getters: {
    double(state) {
      return state.num * 2;
    },
  },
  actions: {
    changeFn() {
      //注意：アロー関数で定義することはできません、
      this.num++;
      this.obj.name = "小强";
      /*this.$patch((state)=>{
                state.num++;
                state.obj.name="小红555"
              })
              このように書くこともできます
            */
    },
  },
});
```

==App.vue==

```vue
<template>
  <h1>hello vue3</h1>
  <h1 @click="change">{{ store.num }} {{ store.obj }}</h1>
  <button @click="reset">リセット</button>
</template>
<script setup>
import { useStore } from "./store";

const store = useStore();

let { num } = store;

function change() {
  store.changeFn();
}

function reset() {
  store.$reset();
}
console.log(store.num);
</script>
```

## <span style="color: pink;">7.getters</span>

```js
 getters:{
        double(state){return state.num*2}
    },
 //アクセス
  console.log(store.double)
```

如果要访问其他 getters

```js
 getters: {
    // 戻り値の型は自動的に数値と推論されます
    doubleCount(state) {
      return state.counter * 2
    },
    // 戻り値の型は明示的に設定する必要があります
    doublePlusOne(): number {
      return this.doubleCount  * 2 + 1
    },
  },
```
