---
title: Vue3 학습 노트
link: vue3-study-notes
sticky: true
catalog: true
lang: ko
date: 2026-03-14 18:30:00
description: 이 글은 Vue3의 핵심 개념과 사용법, 고급 기능을 자세히 소개합니다. Vue3의 장점, 기본 사용법, 디렉티브 시스템, 컴포넌트 개발, Composition API, 라우팅, 상태 관리 등을 담은 종합적인 Vue3 학습 가이드입니다.
tags:
  - 프런트엔드
  - Vue3
  - 노트
categories:
  - 노트
  - 프런트엔드
  - Vue3
---


# <span style="color: #1f2937;">1. Vue란 무엇인가</span>

## <span style="color: pink;">1.1 점진적 프레임워크란 무엇인가</span>

간단히 말해 핵심만 사용해도 프로젝트를 충분히 만들 수 있지만, 공식에서 여러 도구 등을 제공하므로 자신의 필요에 따라 선택해 사용할 수 있다

세트 메뉴와 단품 주문의 차이와 같다. 예를 들어 훠궈 세트를 산다고 하면, 점진적 프레임워크는 먼저 육수를 고르고 그다음 먹고 싶은 것을 추가로 주문하는 방식이고, 비점진적은 그냥 세트를 통째로 주는 방식이라 좋든 싫든 전부 상에 올라온다

## <span style="color: pink;">1.2 왜 vue를 사용하는가</span>

1. <span style="color: #FF9800;">**데이터 주도**</span>: Vue.js는 반응형 데이터 바인딩과 컴포넌트 시스템을 사용하여 DOM 요소를 직접 조작하지 않고도 애플리케이션 상태를 변경함으로써 UI 화면을 자동으로 갱신할 수 있다.
2. <span style="color: #FF9800;">**컴포넌트화**</span>: Vue.js는 화면을 재사용 가능한 컴포넌트로 분할하도록 권장하며, 이를 통해 코드 구성과 관리가 더 쉬워진다.
3. <span style="color: #FF9800;">**가상 DOM**</span>: Vue.js는 가상 DOM 기술을 활용하여 실제 DOM과의 상호작용을 최소화하고 렌더링 성능을 높인다.
4. **가상 DOM**: Vue.js는 가상 DOM 기술을 활용하여 실제 DOM과의 상호작용을 최소화하고 렌더링 성능을 높인다.

## <span style="color: pink;">1.3 vue 버전에 관하여</span>

Vue 2는 <span style="color: #F44336;">**2023년 12월 31일**</span>부로 유지보수가 종료되었다
Vue 2는 **2023년 12월 31일**부로 유지보수가 종료되었다

## <span style="color: pink;">1.4 vue3 풀 패키지</span>

- <span style="color: #9C27B0;">vue-router (4.x)</span>
- <span style="color: #9C27B0;">Pinia</span>
- <span style="color: #9C27B0;">Vite (5.x)</span>
- <span style="color: #9C27B0;">Element plus</span>
- Element plus

## <span style="color: pink;">1.5 Vue3의 장점은 무엇인가</span>

- <span style="color: #4CAF50;">성능 향상</span>, 실행 속도가 vue2.x의 약 1.5배이다
- <span style="color: #4CAF50;">더 작은 크기</span>, 필요에 따라 컴파일한 크기가 vue2.x보다 더 작다
- <span style="color: #4CAF50;">타입 추론</span>, Ts(typescript)를 더 잘 지원한다
- <span style="color: #4CAF50;">고급 기능 제공</span>, 더 저수준의 API를 노출하고 더 진보된 내장 컴포넌트를 제공한다
- <span style="color: #4CAF50;">컴포지션 API (composition api)</span>, 로직을 더 잘 조직하고 캡슐화하며 재사용할 수 있다
- 컴포지션 API (composition api), 로직을 더 잘 조직하고 캡슐화하며 재사용할 수 있다

## <span style="color: pink;">1.6 Vue3 사용 권장 사항</span>

- 빌드 툴체인: Vue CLI -> <span style="color: #FF9800;">[Vite](https://vitejs.dev/)</span>
- 상태 관리: Vuex -> <span style="color: #FF9800;">[Pinia](https://pinia.vuejs.org/)</span>
- IDE 지원: Vetur -> <span style="color: #FF9800;">[Volar](https://marketplace.visualstudio.com/items?itemName=johnsoncodehk.volar)</span>
- 새로운 커맨드라인 TypeScript 지원: <span style="color: #FF9800;">[vue-tsc](https://github.com/johnsoncodehk/volar/tree/master/vue-language-tools/vue-tsc)</span>

# <span style="color: #1f2937;">2. 사용 시작(파일을 불러오는 방식)</span>

이때는 디렉티브가 필요하다:
+++

```htm
<script src="https://unpkg.com/vue@3/dist/vue.global.js"></script>
```

모든 Vue 애플리케이션은 **createApp** 함수를 통해 새로운 애플리케이션 인스턴스를 생성한다

> **createApp:**
>
> 애플리케이션 인스턴스를 생성한다.
>
> 첫 번째 인자는 루트 컴포넌트이다. 두 번째 인자는 선택 사항이며, 루트 컴포넌트에 전달할 props이다.

## <span style="color: pink;">2.1 기본 사용법</span>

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

template은 제공하지 않아도 된다:

루트 컴포넌트에 template 옵션이 설정되어 있지 않으면, Vue는 자동으로 컨테이너의 innerHTML을 템플릿으로 사용한다.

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

물론 하나의 프로젝트에서 여러 개의 vue 인스턴스를 동시에 가질 수도 있다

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

## <span style="color: pink;">2.2 템플릿 문법</span>

가장 기본적인 데이터 바인딩 형식은 텍스트 보간이며, "Mustache" 문법(즉 이중 중괄호)을 사용한다

```vue
<span>Message: {{ msg }}</span>
```

하지만 이렇게 작성하면 html 태그를 인식하지 못하는 문제가 있다. 다음과 같다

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

이때는 디렉티브가 필요하다:

# <span style="color: #1f2937;">3. 디렉티브</span>

> 디렉티브는 `v-`를 접두사로 사용하여, Vue가 제공하는 특수 attribute임을 나타낸다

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

이중 중괄호 보간과 동일하다

## <span style="color: pink;">3.3 v-bind</span>

### <span style="color: #475569;">3.3.1 기본 사용</span>

> 하나 또는 여러 개의 attribute를 동적으로 바인딩하며, 컴포넌트의 prop일 수도 있다.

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

약어에 관하여:

1.v-bind는 다음과 같이 생략할 수 있다:

```plain
			<div :id="b"></div>
```

2.attribute와 바인딩하는 값의 이름이 같을 때 값은 생략할 수 있다 ==3.4 버전에서 추가==

```html
<div :id></div>
或者
<div v-bind:id></div>
```

### <span style="color: #475569;">3.3.2 여러 속성을 동시에 바인딩</span>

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

### <span style="color: #475569;">3.3.3 class 바인딩</span>

> 1. 문자열에 바인딩

> 2. 객체에 바인딩

```vue
<div :class="{ active: isActive }"></div>
isActive是布尔值
```

> 3. 배열에 바인딩

```vue
<div :class="[activeClass, errorClass]"></div>
activeClass是字符串名字
```

### <span style="color: #475569;">3.3.4 style 바인딩</span>

> 1. 문자열에 바인딩

> 2. 객체에 바인딩

```vue
<div :style="{ color: activeColor, fontSize: fontSize + 'px' }"></div>
```

> 3. 배열에 바인딩

```vue
<div :style="[baseStyles, overridingStyles]"></div>
```

### <span style="color: #475569;">3.3.4 동적 속성 바인딩</span>

```vue
<!-- 动态 attribute 名 -->
<button v-bind:[key]="value"></button>
```

## <span style="color: pink;">3.4 v-on</span>

> 요소에 이벤트 리스너를 바인딩한다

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

> 이벤트 수식어

- `.stop` - `event.stopPropagation()`을 호출한다.
- `.prevent` - `event.preventDefault()`를 호출한다.
- `.capture` - 캡처 모드에서 이벤트 리스너를 추가한다.
- `.self` - 이벤트가 요소 자체에서 발생한 경우에만 처리 함수를 트리거한다.
- `.{keyAlias}` - 특정 키에서만 처리 함수를 트리거한다.
- `.once` - 처리 함수를 최대 한 번만 트리거한다.
- `.left` - 마우스 왼쪽 버튼 이벤트에서만 처리 함수를 트리거한다.
- `.right` - 마우스 오른쪽 버튼 이벤트에서만 처리 함수를 트리거한다.
- `.middle` - 마우스 가운데 버튼 이벤트에서만 처리 함수를 트리거한다.
- `.passive` - `{ passive: true }`를 통해 DOM 이벤트를 추가한다.

> 이벤트 객체 처리
>
> 때로는 인라인 이벤트 처리기에서 네이티브 DOM 이벤트에 접근해야 할 때가 있다. 해당 처리기 메서드에 특수한 `$event` 변수를 전달하거나, 인라인 화살표 함수를 사용할 수 있다:

> $event는 키워드이므로 다른 이름으로 쓸 수 없다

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

> 기본 사용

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

> template에서도 사용할 수 있다

```vue
<template v-if="ok">
  <h1>Title</h1>
  <p>Paragraph 1</p>
  <p>Paragraph 2</p>
</template>
```

## <span style="color: pink;">3.6 v-show</span>

차이점은 `v-show`가 DOM 렌더링에서 해당 요소를 유지한다는 것이다. `v-show`는 해당 요소의 `display`라는 CSS 속성만 토글한다.

v-show는 `<template>` 요소에서 사용하는 것을 지원하지 않는다

## <span style="color: pink;">3.7 v-for</span>

> 객체 순회

```vue
<li v-for="(value, key, index) in myObject">
  {{ index }}. {{ key }}: {{ value }}
</li>
```

> 배열 순회

```tsx
<li v-for="(item, index) in items">
  {{ index }} - {{ item.message }}
</li>

const items = ref([{ message: 'Foo' }, { message: 'Bar' }])

```

> 정수 순회

```tsx
<span v-for="n in 10">{{ n }}</span>
```

> template에서 v-for 사용

```vue
<ul>
  <template v-for="item in items">
    <li>{{ item.msg }}</li>
    <li class="divider" role="presentation"></li>
  </template>
</ul>
```

⚠️==`v-if`와 `v-for`를 동시에 사용하는 것은 **권장되지 않는다**==

두 개가 하나의 노드에 동시에 존재할 때 `v-if`의 우선순위가 `v-for`보다 높다. 이는 `v-if`의 조건이 `v-for` 스코프 내에서 정의된 변수 별칭에 접근할 수 없다는 의미이다:

```vue
<!--
 这会抛出一个错误，因为属性 todo 此时
 没有在该实例上定义
-->
<li v-for="todo in todos" v-if="!todo.isComplete">
  {{ todo.name }}
</li>
```

✅권장 방식

```vue
<template v-for="todo in todos">
  <li v-if="!todo.isComplete">
    {{ todo.name }}
  </li>
</template>
```

==가능한 모든 경우에 `v-for`에 `key` attribute를 제공하는 것을 [권장한다](https://cn.vuejs.org/style-guide/rules-essential.html#use-keyed-v-for)==

> 왜 key를 주어야 하는가?

> 배열 변경에 관하여

1.인덱스로 직접 배열을 변경하는 것은 문제없다

2.다음 메서드로 변경하는 것도 문제없다

- `push()`
- `pop()`
- `shift()`
- `unshift()`
- `splice()`
- `sort()`
- `reverse()`

주의: 위 메서드들은 모두 원본 배열을 직접 수정할 수 있지만, 원본 배열을 직접 수정할 수 없는 메서드도 있다. 예를 들어 filter()`，`concat()`와`slice()처럼 이런 방식은 페이지 갱신을 트리거하지 않는다

이런 경우에는 반드시 배열 전체를 다시 할당해야 한다

```js
this.items = this.items.slice(1, 3);
```

> 객체의 경우 속성을 직접 수정하거나 속성을 추가하는 것은 모두 문제없다

## <span style="color: pink;">3.8 v-model</span>

```vue
<input v-model="text" />
```

**특수한 경우**

> 단일 체크박스, 불리언 타입 값 바인딩

```vue
<input type="checkbox" id="checkbox" v-model="checked" />
<label for="checkbox">{{ checked }}</label>
```

> 여러 체크박스를 동일한 배열 또는 [집합](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Set)의 값에 바인딩

> 라디오 버튼을 선택된 항목의 값에 바인딩

> 드롭다운 선택 상자를 선택된 option의 값에 바인딩

> 특수하게도 체크박스는 선택되었을 때의 값을 수동으로 변경할 수 있다

```vue
<input type="checkbox" v-model="toggle" true-value="yes" false-value="no" />
```

> true-value와 false-value는 Vue 고유의 attributes이며, v-model과 함께 사용할 때만 지원된다. 여기서 toggle 속성의 값은 선택 시 'yes'로, 선택 해제 시 'no'로 설정된다. 마찬가지로 v-bind를 통해 다른 동적 값으로 바인딩할 수도 있다:

### <span style="color: #475569;">수식어</span>

> .lazy

기본적으로 v-model은 매 input 이벤트 후에 데이터를 갱신한다(IME 조합 단계의 상태는 예외). lazy 수식어를 추가하면 매 change 이벤트 후에 데이터를 갱신하도록 바꿀 수 있다:

```vue
<!-- 在 "change" 事件后同步更新而不是 "input" -->
<input v-model.lazy="msg" />
```

> .number

사용자 입력을 자동으로 숫자로 변환하고 싶다면, v-model 뒤에 .number 수식어를 추가하여 입력을 관리할 수 있다:

```vue
<input v-model.number="age" />
如果该值无法被 parseFloat() 处理，那么将返回原始值。
```

number 수식어는 입력 상자에 type="number"가 있으면 자동으로 활성화된다.

> .trim

사용자 입력 내용의 앞뒤 공백을 기본적으로 자동 제거하고 싶다면, v-model 뒤에 .trim 수식어를 추가하면 된다:

```vue
<input v-model.trim="msg" />
```

# <span style="color: #1f2937;">4. 계산 속성 computed</span>

> 계산 속성 값은 자신의 반응형 의존성을 기반으로 캐시된다. 계산 속성은 반응형 의존성이 갱신될 때만 다시 계산된다

> 계산 속성의 값은 직접 변경하지 말 것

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

# <span style="color: #1f2937;">5. 감시자 watch</span>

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

`watch`는 기본적으로 얕은 감시이다: 감시되는 속성은 새 값이 할당될 때만 콜백 함수가 트리거되며, 중첩 속성의 변경은 트리거되지 않는다. 모든 중첩된 변경을 감시하려면 깊은 감시자가 필요하다:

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

# <span style="color: #1f2937;">6. 컴포넌트</span>

## <span style="color: pink;">1. 전역 등록</span>

```js
const app = createApp(App);

// 全局注册组件
app.component("MyComponent", MyComponent);

app.mount("#app");
```

## <span style="color: pink;">2. 지역 등록</span>

컴포넌트를 사용할 때는 카멜 표기법을 사용한다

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

## <span style="color: pink;">3. 컴포넌트 간 값 전달</span>

> 부모에서 자식으로는 props로 전달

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

> 자식에서 부모로는 사용자 정의 이벤트로 전달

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

## <span style="color: pink;">3. 슬롯</span>

컴포넌트를 양쪽 태그로 작성할 수 있으니, 컴포넌트 내부에 다음과 같이 내용을 작성할 수 있기를 바라게 된다

```vue
<my-child>hello vue3</my-child>
```

하지만 이런 작성 방식은 당연히 동작하지 않는다. my-child 컴포넌트 자체가 하나의 커다란 html 구조를 나타내기 때문이며, 이때 슬롯이 필요하다

> 1. 슬롯의 기본 사용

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

slot 안에도 내용을 작성할 수 있으며, 컴포넌트 호출 시 구체적인 내용을 전달하지 않으면 slot 안의 기본 내용이 사용된다

```js
const Child = {
  template: `<h1>
                 <slot>8888</slot>
                我是子组件     
                </h1>`,
};
```

> 2. 이름 있는 슬롯

여러 개의 슬롯을 정의하여 컴포넌트 태그 내의 서로 다른 내용을 서로 다른 위치에 렌더링할 수 있다

slot에 name 속성을 설정하고, 컴포넌트 태그 내에서 template으로 렌더링할 내용을 감싼 뒤 v-slot:이름으로 이름을 지정한다

기본적으로 이름을 주지 않은 슬롯의 이름은 default이다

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

> 3. 조건부 슬롯

때로는 슬롯의 존재 여부에 따라 특정 내용을 렌더링하기도 한다.

[$slots](https://cn.vuejs.org/api/component-instance.html#slots) 속성과 [v-if](https://cn.vuejs.org/guide/essentials/conditional.html#v-if)를 함께 사용하여 구현한다

이 방법은 빈 HTML 태그의 렌더링을 피하고 DOM 구조를 최적화하며 페이지를 더 깔끔하게 만든다. 조건부 슬롯을 사용하면 불필요한 렌더링 계산을 피할 수 있어 페이지 성능 향상에도 도움이 된다.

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

> 4. 동적 슬롯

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

> 5. 스코프 슬롯

아래 그림과 같이 슬롯에서 컴포넌트 내부의 a에 직접 접근하는 것은 불가능하다. 이곳은 부모 컴포넌트의 스코프에 속하기 때문이다

따라서 슬롯에서 컴포넌트 자신의 데이터에 접근하려면 마찬가지로 속성과 유사한 방식으로 전달해야 한다

이름 없는 슬롯의 작성법도 template로 감싸야 하며, v-slot 디렉티브는 일반 태그에 직접 적용할 수 없다

# <span style="color: #1f2937;">7. 스캐폴딩으로 프로젝트 생성</span>

> **1.vue-cli**

Vue 3의 경우 npm에서 사용 가능한 Vue CLI v4.5를 @vue/cli로 사용해야 한다

업그레이드하려면 최신 버전의 @vue/cli를 전역으로 다시 설치해야 한다:

```bash
npm install -g @vue/cli
# <span style="color: #1f2937;">或</span>
yarn global add @vue/cli
```

> **2.vite**(vue 공식 권장)
>
> 우리는 이제 Vue 3 프로젝트의 새로운 빌드 툴체인으로 [Vite](https://vitejs.dev/)를 권장한다. Vite는 매우 빠른 서버 시작과 핫 업데이트 성능을 제공하는 새로운 빌드 도구이다. 처음에는 Vue 팀이 만들었지만 지금은 크로스 프레임워크 도구이다

Vite는 웹 개발 빌드 도구로, 네이티브 ES 모듈 임포트 방식을 사용하기 때문에 번개처럼 빠른 콜드 서버 시작을 실현할 수 있다.

**사용:**

```bas
 npm init vue@latest
 //这一指令将会安装并执行 create-vue，它是 Vue 官方的项目脚手架工具
```

## <span style="color: pink;">프로젝트 파일 해석</span>

**Vue3 프로젝트 컴포넌트에는 루트 노드가 필요 없지만, 루트 엘리먼트를 추가하지 않으면 편집기에서 기본적으로 오류가 표시되므로 다음과 같은 설정이 필요하다**

==vue3의 단일 파일 컴포넌트는 기본 내보내기(export default)이다==

설정 후 편집기를 재시작하면 된다

App.vue 파일의 내용은 당장 이해하기 어려울 수 있으니, 직접 새로운 App.vue를 만들고 기존 것은 우선 App2.vue로 이름을 바꾼 뒤 나중에 다시 논의하자

# <span style="color: #1f2937;">8. 컴포지션 API(Composition API)</span>

> Vue의 컴포넌트는 두 가지 스타일로 작성할 수 있다: **옵션 API**와 **컴포지션 API**.
>
> 우리가 이전에 사용한 방식이 바로 옵션 API이며, vue3에서도 여전히 정상적으로 사용할 수 있지만 컴포지션 API 사용을 더 권장한다

## <span style="color: pink;">1. setup 옵션</span>

> setup은 vue3에서 추가된 라이프사이클 함수이다
>
> setup은 beforeCreate 이전에 위치하며, created와 beforeCreate를 대체한다.
>
> setup 함수가 실행될 때 프로젝트는 아직 초기화되지 않았으므로 data나 methods의 데이터에 접근할 수 없다
>
> console.log(this)는 undefind로 표시된다.

vue3가 vue2와 다른 점은 data, methods 등의 코드 블록을 작성할 필요가 없고 모든 것을 setup에서 반환할 수 있다는 것이다

> **1.setup은 두 가지 값을 반환할 수 있다:**

1.객체 반환: 객체의 속성과 메서드를 템플릿에서 바로 사용할 수 있다 (중요)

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

2.렌더 함수 반환: 렌더링 내용을 사용자 정의할 수 있다(사실상 render 함수). 주의: 렌더 함수의 우선순위가 더 높아 템플릿의 다른 내용을 대체한다 (참고)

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

> **2. vue2 설정에서는 vue3 설정의 속성과 메서드를 읽을 수 있다**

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

> **3. vue3 설정에서는 vue2 설정의 속성과 메서드를 읽을 수 없다**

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

> 4.setup의 매개변수: 첫 번째 매개변수 props

생각해 보자. 보통 컴포넌트에서 부모 컴포넌트가 전달한 데이터를 읽을 때는 this.속성명으로 props를 읽지만, setup 함수에서는 this에 접근할 수 없으니 속성을 가져올 수 없다는 뜻일까? 그래서 setup의 첫 번째 매개변수를 통해 속성을 가져올 수 있다

**props: 값은 객체이며, 컴포넌트 외부에서 전달되고 컴포넌트 내부에서 수신을 선언한 속성을 포함한다**

```vue
props: { msg: String }, setup(props){ console.log(2,props) }
```

예제:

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

==props 객체를 구조 분해하면 구조 분해된 변수는 반응성을 잃게 된다. 따라서 props.xxx 형태로 props를 사용하는 것을 권장한다.==

==정말로 props 객체를 구조 분해해야 하거나, 특정 prop을 외부 함수에 전달하면서 반응성을 유지해야 한다면 toRefs()와 toRef() 두 유틸리티 함수를 사용할 수 있다:==

> 두 번째 매개변수 context는 주로 attr slots emit을 포함한다

이 컨텍스트 객체는 반응형이 아니므로 안전하게 구조 분해할 수 있다:

```vue
export default { setup(props, { attrs, slots, emit, expose }) { ... } }
```

- attrs:
  - 이 속성은 props에서 수신을 선언하지 않은 모든 객체이다.
    props로 값을 가져올 때 props에서 가져올 값을 선언했다면: 가져온 값은 undefined이다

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

==attrs와 slots는 모두 상태를 가진 객체이며, 항상 컴포넌트 자체의 갱신에 따라 갱신된다. 즉 이들을 구조 분해하는 것을 피하고, 항상 attrs.x 또는 slots.x 형태로 속성을 사용해야 한다. 또한 props와 달리 attrs와 slots의 속성은 반응형이 아니라는 점에 주의해야 한다.==

## <span style="color: pink;">2.ref</span>

아래 예제에서 age를 수정하려 해도 페이지에는 변화가 없다. 이때 age는 반응형 데이터가 아니기 때문이다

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

그렇다면 반응형이 아닌 데이터를 반응형 데이터로 만드는 방법은 무엇일까?

> ref로 age를 감싼다
>
> 수정할 때는 변수명.value 문법을 사용한다

> ### <span style="color: #475569;">ref()</span>
>
> 내부 값을 받아 반응형이며 변경 가능한 ref 객체를 반환한다. 이 객체는 내부 값을 가리키는 .value 속성 하나만 가진다.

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

Vue 3에서 ref 함수의 반환값은 실제로 래퍼 객체이며, 이 래퍼 객체는 다음 속성을 가진다:

- \_\_v_isRef: 이 객체가 Vue의 ref 객체임을 식별하는 불리언 값이다.
- \_value: ref의 실제 값을 저장하는 속성이다.
- dep: 이 ref를 구독하는 의존성을 추적하는 Set 인스턴스이다.
- \_\_v_isShallow: 얕은 프록시를 사용하는지 식별하는 불리언 값이다.
- \_rawValue: 감싸지 않은 원시 값(비반응형)을 저장하는 데 사용된다.

이러한 추가 속성은 Vue 내부에서 ref 객체의 반응형 기능을 구현하고 의존성을 추적하는 데 사용된다. 콘솔에서 ref 객체를 출력하면 이러한 속성이 표시되어 ref의 내부 구현 세부 사항을 더 잘 이해할 수 있다. 그러나 사용자가 ref를 사용할 때는 단순한 객체로 취급하여 `.value`를 통해 값에 접근하고 수정하기만 하면 된다.

> 참조 데이터 타입의 경우 ref로 감싸는 것이 가능할까? 검증해 보니 가능하다
>
> 객체를 ref에 할당하면 그 객체는 [reactive()](https://cn.vuejs.org/api/reactivity-core.html#reactive)를 통해 깊은 수준의 반응형 객체로 변환된다.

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

> **Ref는 자신의 값에 깊은 반응성을 부여한다**
>
> 중첩된 객체나 배열을 변경해도 변화가 감지된다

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

> **ref 함수 정리**

- 받는 데이터는 기본 타입일 수도 있고 객체 타입일 수도 있다.
- 객체 타입 데이터: 내부적으로 Vue3.0의 새로운 함수인 ---**reactive 함수**에 "도움을 요청"한다.

## <span style="color: pink;">3.reactive</span>

> reactive의 매개변수는 반드시 객체(json/arr)여야 한다
>
> - Vue2에서 반응형 데이터는 defineProperty를 통해 구현되었다.
> - 반면 Vue3의 반응형 데이터는 ES6의 Proxy를 통해 구현된다
> - reactive도 기본적으로 깊은 감시이다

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

> **ref와 reactive 비교**

- **데이터 정의 관점에서 비교:**

​ ref는 다음을 정의하는 데 사용된다: 기본 데이터 타입
​ reactive는 다음을 정의하는 데 사용된다: 객체(또는 배열) 타입 데이터
​ 참고: ref도 객체(또는 배열) 타입 데이터를 정의할 수 있으며, 내부적으로 자동으로 reactive를 통해 프록시 객체로 변환된다

- **사용 관점에서 비교:**

​ ref로 정의한 데이터: 조작할 때는 .value가 필요하고, 데이터를 읽을 때 템플릿에서는 직접 읽으므로 .value가 필요 없다
​ reactive로 정의한 데이터: 데이터 조작과 데이터 읽기 모두 .value가 필요 없다

reactive가 할 수 있는 것은 ref도 모두 할 수 있지만, ref가 할 수 있는 것을 reactive는 못 할 수도 있다. 앞으로 항상 ref를 사용하기로 해도 딱히 문제될 것은 없다

그래서 공식에서는 ref 사용을 더 권장한다

> ref 사용을 권장하는 세 가지 이유

**1.`reactive`의 제한된 값 타입**

**2. 객체 전체를 교체할 때 reactive는 반응성을 잃는다**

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

> 왜 ref는 직접 할당해도 반응성을 잃지 않고 reactive는 잃는가?

**ref와 전체 할당**
ref는 기본 데이터 타입을 처리하는 데 사용되지만 객체를 감싸 반응형으로 만들 수도 있다. 핵심은 ref가 반환하는 것이 반응형 객체이며, 이 객체에는 원본 데이터를 가리키는 .value 속성이 있다는 점이다. ref로 객체를 감싼 뒤 a.value = { name: "小 1" }처럼 .value 속성을 갱신하면 Vue는 .value 속성의 변경을 추적할 수 있다. 이 방식에서는 전체 객체를 교체하더라도 새로운 객체가 여전히 ref로 감싸져 반응성을 유지한다.

**reactive와 전체 할당**
reactive는 객체를 ref처럼 .value 속성을 통해서가 아니라 직접 반응형 객체로 변환한다. reactive로 반응형 객체를 만들었을 때 b = { name: "小 2" }처럼 객체 참조를 직접 교체하면(b의 속성을 수정하는 것이 아니라 객체 전체를 교체), Vue는 이러한 "교체" 동작을 추적할 수 없다. reactive가 반환하는 것은 원본 객체에 대한 반응형 프록시인데, 객체를 교체하는 동작은 기존 반응형 프록시를 버리는 것이고 새로운 객체는 reactive 처리가 되지 않았으므로 반응형이 아니기 때문이다.

==간단히 말해 reactive는 객체를 반응형 객체로 바꾸는 것이고, ref는 데이터를 반응형 객체 안에 감싸는 것이다==

**3. 구조 분해에 불리함**

사실 ref를 구조 분해할 때도 반응성을 잃는다

Vue 공식에서 구조 분해 문제에 ref 사용을 권장하는 것은 ref가 모든 상황에서 반응성을 유지할 수 있다는 뜻이 아니라, 특정 상황(기본 타입 데이터를 처리하거나 컴포넌트 간 데이터 전달의 매개로 사용할 때 등)에서 더 간단하거나 직접적이라는 뜻이다. 하지만 객체 타입의 경우 구조 분해 후에는 여전히 반응성을 잃게 된다.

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

## <span style="color: pink;">4. ref 자동 언래핑이 일어나는 상황</span>

> ref는 반응형 객체의 속성으로 접근되거나 수정될 때 자동으로 언래핑된다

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

==ref 언래핑은 깊은 반응형 객체 내에 중첩되었을 때만 발생한다. [얕은 반응형 객체](https://cn.vuejs.org/api/reactivity-advanced.html#shallowreactive)의 속성으로 접근될 때는 언래핑되지 않는다.==

```javascript
const object = { id: ref(1) }; //这种情况不是响应式对象，不会自动解包，所以模板中需要object.id.value访问
```

## <span style="color: pink;">5.shallowRef()</span>

> shallowRef는 단순한 ref 객체를 생성하는 함수로, 기본 데이터 타입의 반응형 상태를 관리할 수 있다. ref 함수와 다른 점은 shallowRef가 속성을 깊이 관찰하지 않는다는 것이다. 즉 shallowRef를 객체나 배열에 사용하면 객체나 배열 자체의 변화만 관찰하고 내부 속성이나 요소의 변화는 관찰하지 않는다.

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

우리가 알다시피 reactive로 데이터를 감싸면 객체 안의 객체 정보를 수정해도 뷰가 갱신된다. 기본이 깊은 감시이기 때문이며 다음과 같다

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

그런데 여기서 또 하나의 문제가 있다. 프로그램에서 데이터가 지나치게 복잡하고 이런 재귀적 감시가 필요 없을 때, 이러한 동작은 성능을 크게 소모한다

그래서 VUE는 비재귀적 감시 API도 제공한다:

> **shallowReactive, 첫 번째 계층 데이터의 변화만 감시한다**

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

[얕은 ref](https://cn.vuejs.org/api/reactivity-advanced.html#shallowref)에 의존하는 부수 효과를 강제로 트리거한다. 이는 보통 얕은 참조의 내부 값을 깊이 변경한 후에 사용한다

> 우리는 value가 변경될 때만 shallowRef로 선언한 변수가 뷰에서 갱신된다는 것을 안다
>
> 반면 triggerRef의 역할은 shallowRef와 연관된 모든 부수 효과를 수동으로 실행하여 뷰를 강제로 갱신하는 것이다.

==누구에게나 특별한 상황은 있는 법이다. 다이어트 중이라 안 먹는다고 하다가도 오늘 요리가 괜찮으니 이번 한 번만 예외로 먹어 보자==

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

## <span style="color: pink;">7.readonly와 shallowReadonly()</span>

> **readonly**는 ref나 reactive로 정의된 데이터를 복사하여 읽기 전용 데이터로 만든다. 수정할 수 없으며, 즉 반응하지 않는다
>
> 객체(반응형이든 일반이든) 또는 ref를 받아 원본 값의 읽기 전용 프록시를 반환한다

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

> 읽기 전용 프록시는 깊은 수준이다: 모든 중첩 속성에 대한 접근이 읽기 전용이 된다.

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

> shallowReadonly: `readonly()`와 달리 여기에는 깊은 수준의 변환이 없다. 루트 계층의 속성만 읽기 전용이 된다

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

## <span style="color: pink;">8.반응형 API: 유틸리티 함수</span>

### <span style="color: #475569;">1.isRef()</span>

> **isRef**는 객체가 `ref`로 감싼 객체인지 검사한다

```js
let a = ref(0);
let b = reactive({
  name: "xm",
});
let c = 100;
console.log(isRef(a), isRef(b), isRef(c)); //true false false
```

==사용 사례 예시==

Composition API로 로직을 작성할 때 함수에서 매개변수를 받아 그 매개변수가 ref인지 판단해야 할 수 있다. isRef를 사용하면 매개변수 타입을 검증하고 필요에 따라 처리할 수 있다. 예를 들어:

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

> **unref**는 매개변수가 ref이면 그 value를 반환하고, 그렇지 않으면 매개변수 자체를 반환한다.
>
> unref(): val = isRef(val) ? val.value : val 의 문법적 설탕이다.

```js
let a = ref(0);
let b = reactive({
  name: "xm",
});
let c = 100;
console.log(unref(a)); //0
```

### <span style="color: #475569;">3.toRef와 toRefs</span>

> **toRef와 toRefs**

이전에는 객체의 속성을 꺼내는 것이 다소 번거로웠기 때문에, 많은 사람이 객체의 속성 값을 바로 꺼내 새로운 속성명에 할당하면

되지 않을까 생각할 수 있다. 다음과 같이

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

> 하지만 위와 같은 경우 person.name을 수정해 보면 페이지에 변화가 없다는 것을 알게 된다
>
> 왜 변화가 없을까? 우리가 return한 데이터는 이미 새로운 데이터이며 원래의 데이터가 아니기 때문이다

> **toRef**: 단일 속성 처리

문법:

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

어떤 사람은 그럼 person.name의 값을 ref로 감싸면 반응형을 구현할 수 있지 않을까 생각할 수 있다. 다음과 같이

하지만 이때 names는 새로운 반응형 데이터이며, person을 수정해도 names가 갱신되지 않는다

> **toRefs**: 객체 전체 처리
>
> 1.toRefs 함수는 각 속성을 Ref 객체로 감싸고 새로운 객체를 반환한다. 이 객체는 원본 객체와 동일한 속성 구조를 가지지만 각 속성의 값이 Ref 객체이다
>
> 2.toRefs는 사실상 객체의 모든 속성을 ref로 처리하는 것이다

toRefs의 타입:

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

또는 다음과 같이 작성해도 된다:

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

왜 직접 구조 분해하면 데이터가 반응형이 아니게 되는지는 아래 예제로 설명할 수 있다

```js
let obj = { name: "小红", age: 18 };
let { name } = obj;
//console.log("修改之前",name,obj)//修改之前 小红 {name: '小红', age: 18}
obj.name = "小强";
console.log("修改之后", name, obj); //修改之后 小红 {name: '小强', age: 18}
```

### <span style="color: #475569;">4.toValue()</span>

> 값, refs 또는 getters를 값으로 정규화한다. unref()와 유사하지만 이 함수는 getter 함수도 정규화한다는 점이 다르다.
>
> 매개변수가 getter이면 호출되어 그 반환값을 반환한다.
>
> ("getters"는 보통 계산 속성(computed properties)을 가리킨다)

```js
let num = toRef(1);
function changeName() {
  console.log(num); //RefImpl {__v_isShallow: false, dep: undefined, __v_isRef: true, _rawValue: 1, _value: 1}
  console.log(toValue(num)); // 1
  console.log(toValue(() => 1)); // 1
}
```

### <span style="color: #475569;">5.isProxy</span>

> 객체가 reactive(), readonly(), shallowReactive() 또는 shallowReadonly()로 생성된 프록시인지 검사한다.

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

> 객체가 reactive() 또는 shallowReactive()로 생성된 프록시인지 검사한다.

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

> 전달된 값이 읽기 전용 객체인지 검사한다

```js
const obj = reactive({ name: "John", age: 25 });
const proxy = readonly(obj);
const b = shallowReadonly({ a: 1, b: 2 });
console.log(isReadonly(obj)); //false
console.log(isReadonly(proxy)); //true
console.log(isReadonly(b)); //true
```

### <span style="color: #475569;">8.toRaw와 markRaw</span>

> **toRaw**
>
> Vue가 생성한 프록시에 대해 그 원본 객체를 반환한다.
>
> toRaw()는 reactive(), readonly(), shallowReactive() 또는 shallowReadonly()로 생성된 프록시에 대응하는 원본 객체를 반환할 수 있다.

```js
const foo = {};
const reactiveFoo = reactive(foo);

console.log(toRaw(reactiveFoo) === foo); // true
```

> **markRaw**는 객체를 표시하여 다시는 반응형 객체가 되지 않도록 한다.

```js
const foo = markRaw({});
console.log(isReactive(reactive(foo))); // false

// 也适用于嵌套在其他响应性对象
const bar = reactive({ foo });
console.log(isReactive(bar.foo)); // false
```

#### <span style="color: #475569;">markRaw의 사용 사례</span>

많은 경우 우리는 이런 상황을 마주한다.
반응형 객체 person이 있다.
이 반응형 객체에는 많은 속성이 있다.
그런데? 일부 속성은 반응형이 필요 없다. 예를 들어 취미 같은 것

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

## <span style="color: pink;">9.라이프사이클 훅</span>

> `setup`은 `beforeCreate`와 `created` 라이프사이클 훅을 중심으로 실행되므로 이들을 명시적으로 정의할 필요가 없다.
>
> 다시 말해 이 훅에 작성하는 모든 코드는 `setup` 함수에 직접 작성해야 한다.

beforecate와 created(setup 메서드 자체로 대체됨)를 제외하고, setup 메서드에서 접근할 수 있는 API 라이프사이클 훅은 9가지 옵션이 있다:

**1.onBeforeMount** – 마운트가 시작되기 전에 호출된다: 관련 render 함수가 처음으로 호출된다.

**2.onMounted** – 컴포넌트가 마운트될 때 호출된다

**3.onBeforeUpdate** – 데이터가 갱신될 때 호출되며, 가상 DOM 패치 이전에 발생한다. 이곳은 갱신 전에 기존 DOM에 접근하기에 적합하다. 예를 들어 수동으로 추가한 이벤트 리스너를 제거하는 경우이다.

**4.onUpdated** – 데이터 변경으로 인한 가상 DOM 재렌더링과 패치가 완료된 후에 이 훅이 호출된다.

**5.onBeforeUnmount** – 컴포넌트 인스턴스를 언마운트하기 전에 호출된다. 이 단계에서 인스턴스는 여전히 완전히 정상이다.

**6.onUnmounted** – 컴포넌트 인스턴스를 언마운트한 후 호출된다. 이 훅이 호출될 때 컴포넌트 인스턴스의 모든 디렉티브가 바인딩 해제되고, 모든 이벤트 리스너가 제거되며, 모든 자식 컴포넌트 인스턴스가 언마운트된다.

**7.onActivated** – keep-alive에 캐시된 컴포넌트가 활성화될 때 호출된다.

**8.onDeactivated** – keep-alive에 캐시된 컴포넌트가 비활성화될 때 호출된다.

**9.onErrorCaptured** – 자손 컴포넌트에서 발생한 오류를 포착할 때 호출된다. 이 훅은 오류 객체, 오류가 발생한 컴포넌트 인스턴스, 오류 출처 정보를 담은 문자열 세 가지 인자를 받는다. 이 훅은 false를 반환하여 해당 오류가 계속 상위로 전파되는 것을 막을 수 있다.

**사용:**

컴포지션 API에서는 라이프사이클 훅을 프로젝트에 가져와야 사용할 수 있으며, 이는 프로젝트를 가볍게 유지하는 데 도움이 된다.

```js
setup(){
    onMounted(()=>{
      console.log("onmounted")
    })
  }
```

> onUnmounted는 무슨 용도인가?

예를 들어 Demo 컴포넌트에 타이머가 있다고 하자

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

==App.vue==: 컴포넌트를 언마운트했는데도 Demo 컴포넌트의 타이머가 여전히 실행되고 있다는 것을 알게 된다. 이때 언마운트 시 타이머를 정리해야 한다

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

Demo.vue에서 다음과 같이 수정하기만 하면 된다

```js
onUnmounted(() => {
  console.log("组件卸载");
  clearInterval(timer);
});
```

## <span style="color: pink;">10.computed 사용법</span>

> getter 함수를 받아 읽기 전용의 반응형 [ref](https://cn.vuejs.org/api/reactivity-core.html#ref) 객체를 반환한다

==따라서 js에서 계산 속성에 접근할 때도 .value를 붙여야 한다==

먼저 vue3에서도 vue2의 작성 방식을 계속 사용하는 것은 여전히 문제없지만 권장하지 않는다

> Vue2의 계산 속성 작성법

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

> Vue3의 계산 속성 작성법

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

> 기본적으로 computed는 읽기 전용이며, 즉 변경이 허용되지 않는다
>
> 하지만 get set 함수를 설정하여 계산 속성을 변경 가능하게 만들 수 있다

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

## <span style="color: pink;">11.watch 사용법</span>

> **watch는 어떤 데이터를 감시할 수 있는가?**
>
> 1. ref로 정의한 반응형 데이터 (기본 얕은 감시)
> 2. reactive로 정의한 반응형 데이터 (기본 깊은 감시)
> 3. 계산 속성 감시 (계산 속성도 본질적으로 ref로 정의한 데이터이기 때문) 역시 얕은 감시

> 1.ref로 기본 타입 데이터 감시

```js
const index = ref(0);
watch(index, (newValue, oldValue) => {
  console.log("新值是" + newValue, "旧址是" + oldValue);
});
```

> 2.ref로 여러 기본 타입 데이터 감시

```js
let index = ref(0);
let num = ref(0);
watch([index, num], (newValue, oldValue) => {
  console.log("新值是" + newValue, "旧址是" + oldValue); //返回的是一个数组
});
```

> 3.reactive로 객체 감시, 기본은 깊은 감시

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

> 4.reactive로 객체의 특정 속성 감시, 기본은 얕은 감시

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

깊은 감시를 하려면 마찬가지로 deep:true를 추가해야 한다

객체의 여러 속성을 감시하려면 배열 형태로 작성한다

```js
watch([() => person.name, () => person.age], (newValue, oldValue) => {
  console.log(newValue, oldValue);
});
```

> 5.ref로 참조 타입 데이터 감시, 속성만 수정하면 감시가 트리거되지 않는다. 기본이 얕은 감시이기 때문이다

```javascript
let arr = ref({ name: "小明" });
watch(arr, () => {
  console.log("触发了");
});
function fn() {
  arr.value.name = "小红"; //不会触发
}
```

전체를 교체하면 트리거될 수 있다

```js
let arr = ref({ name: "小明" });
watch(arr, () => {
  console.log("触发了");
});
function fn() {
  arr.value = { name: "小强" }; //可以触发
}
```

속성 수정만으로 트리거되기를 원한다면 깊은 감시를 켜야 한다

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

어떤 사람은 깊은 감시를 켜지 않고 arr.value를 직접 감시해도 깊은 감시가 되는 것 같다고 발견했을 수 있다

```js
let arr = ref({ name: "小明" });
watch(arr.value, () => {
  console.log("触发了");
});
function fn() {
  arr.value.name = "小强"; //可以触发
}
```

**왜 그럴까?**

.value를 직접 감지하기 때문이며, .value를 출력해 보면:

```js
Proxy(Object) {name: '小明'}
```

proxy 데이터라는 것을 알게 된다. 즉 reactive와 같다. ref로 참조 타입 데이터를 처리하면 내부적으로 reactive에 도움을 요청한다는 것을 알기 때문이다

그리고 reactive는 기본이 깊은 감시이므로 이 데이터는 깊은 감시가 구현된 것이다

==하지만 이런 작성 방식은 권장하지 않는다. 우리는 deep:true 방식을 권장하며, `{ deep: true }`를 명시적으로 선언하면 코드의 가독성과 유지보수성을 높일 수 있다.==

> watch로 계산 속성 감시

우리가 알다시피 computed도 ref를 기반으로 하므로 얕은 감시여야 하지만, 아래의 수정은 watch를 트리거할 수 있다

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

왜일까? 계산 속성은 함수이고 다시 계산할 때마다 새로운 객체를 생성하므로 전체 교체에 해당한다. 그래서 여기서 속성을 수정하면

계산 속성이 다시 계산되어 새로운 객체를 반환하고, 이것이 watch를 트리거한다

> 6.watch의 세 번째 매개변수

immediate 매개변수를 추가하면 감시자가 즉시 동작을 실행하도록 할 수 있다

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

> 함수를 즉시 실행하고 동시에 그 의존성을 반응형으로 추적하며, 의존성이 변경되면 다시 실행한다.
>
> 기본적으로 immediate가 켜져 있다

**기본 사용법**

```js
import { ref, watchEffect } from "vue";

const count = ref(0);
//每次 count.value 改变，watchEffect 会自动运行一次，输出新的 count 值。
watchEffect(() => {
  console.log(`count is ${count.value}`);
});
```

> watch: 감시할 속성과 감시 콜백을 모두 지정해야 한다.
>
> watchEffect: 어떤 속성을 감시할지 지정할 필요 없이, 감시 콜백에서 사용하는 속성을 감시한다.

> watchEffect는 computed와 다소 비슷하다:
>
> - 하지만 computed는 계산된 값(콜백 함수의 반환값)에 중점을 두므로 반드시 반환값을 작성해야 한다.
> - 반면 watchEffect는 과정(콜백 함수의 함수 본문)에 더 중점을 두므로 반환값을 작성하지 않아도 된다.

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

주의: watchEffect는 객체를 감시할 수 없으며, 다음과 같은 작성은 트리거되지 않는다

==watchEffect는 기본적으로 React의 useEffect를 그대로 복사한 것이다==

> 감시 중지

`watchEffect`를 수동으로 중지해야 한다면 반환값을 저장해 두고 호출하면 된다. 이렇게 하면 컴포넌트가 소멸되거나 특정 조건에서 감시를 중지할 수 있다:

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

이 코드는 5초 후에 `count.value`에 대한 감시를 중지한다.

> 부수 효과 정리

`watchEffect`의 콜백 함수는 정리 함수를 반환할 수 있으며, 이 함수는 콜백 함수가 다시 실행되기 전이나 감시자가 감시를 중지할 때 실행되어 이전의 부수 효과를 정리하거나 취소한다(예: 타이머나 이벤트 리스너 해제):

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

## <span style="color: pink;">13. vscode에서 ref의 value 속성 자동 완성 설정</span>

## <span style="color: pink;">14. 장바구니 종합 예제 실전</span>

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

# <span style="color: #1f2937;">9. 컴포저블 함수(hooks)</span>

## <span style="color: pink;">1. 기본 사용법</span>

> "컴포저블"(Composables)은 Vue 컴포지션 API를 활용하여 **상태가 있는 로직**을 캡슐화하고 재사용하는 함수이다.
>
> 컴포저블은 카멜 표기법으로 이름을 짓고 "use"로 시작하는 것이 관례이다.

> **React Hooks와의 비교**
>
> React 개발 경험이 있다면 컴포저블 함수가 사용자 정의 React hooks와 매우 유사하다는 것을 눈치챘을 수 있다. 컴포지션 API의 일부는 React hooks에서 영감을 받았으며, Vue의 컴포저블 함수도 실제로 로직 조합 능력 면에서 React hooks와 가깝다. 그러나 Vue의 컴포저블 함수는 Vue의 세밀한 반응성 시스템을 기반으로 하며, 이는 React hooks의 실행 모델과 본질적으로 다르다. 이 주제는 컴포지션 API의 자주 묻는 질문에서 더 자세히 다룬다.

현재 우리가 어떤 기능을 구현하려면 setup에서 반응형 데이터, 메서드, 라이프사이클, 계산 속성 감시자 등을 정의해야 한다. 다음과 같이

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

하지만 모두 setup 안에 작성하면 script 태그에 직접 작성하는 것처럼 모든 로직이 setup 안에 들어가 매우 지저분해지고 재사용할 수도 없다

그렇다면 이 동일한 로직을 여러 컴포넌트에서 재사용하려면 어떻게 해야 할까? 이 로직을 컴포저블 함수 형태로 외부 파일로 추출할 수 있다:

**count.js를 별도로 새로 만든다**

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

## <span style="color: pink;">2. 공통 로직 캡슐화</span>

hooks를 사용하면 먼저 동일 모듈의 로직을 함께 캡슐화할 수 있고, 다른 용도는 공통 로직을 분리하여 여러 컴포넌트에서 재사용하기 쉽게 만드는 것이다.

예를 들어 모든 페이지에서 요청을 보내고 반환된 데이터를 저장해야 할 수 있다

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

위의 로직은 다음과 같이 별도의 컴포저블 함수로 분리할 수 있다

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

## <span style="color: pink;">3. 매개변수가 있는 컴포저블</span>

`useFetch()`는 정적 URL 문자열을 입력으로 받으므로 요청을 한 번만 실행하고 끝난다. 하지만 URL이 변경될 때마다 다시 요청하게 만들고 싶다면? ref를 매개변수로 받을 수도 있게 하면 된다:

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

이 버전의 useFetch()는 이제 정적 URL 문자열과 URL 문자열의 ref를 모두 받을 수 있다. isRef()를 통해 URL이 동적 ref임을 감지하면 watchEffect()를 사용하여 반응형 effect를 시작한다. 이 effect는 즉시 한 번 실행되며 그 과정에서 URL의 ref를 의존성으로 추적한다. URL의 ref가 변경되면 데이터가 재설정되고 다시 요청한다.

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

## <span style="color: pink;">4. Mixins와의 비교</span>

Vue 2 사용자는 mixins 옵션에 비교적 익숙할 수 있다. 이것도 컴포넌트 로직을 재사용 가능한 단위로 추출할 수 있게 해 준다.

그러나 mixins에는 세 가지 주요 단점이 있다:

**1.불분명한 데이터 출처**: 여러 mixin을 사용할 때 인스턴스의 데이터 속성이 어느 mixin에서 왔는지 불분명해져 구현을 추적하고 컴포넌트 동작을 이해하기 어려워진다. 이것이 우리가 컴포저블에서 ref + 구조 분해 패턴을 권장하는 이유이다: 소비 컴포넌트에서 속성의 출처를 한눈에 알 수 있게 한다.

**2.네임스페이스 충돌:** 서로 다른 작성자의 mixin이 같은 속성명을 등록하여 이름 충돌이 발생할 수 있다. 컴포저블을 사용하면 구조 분해 시 변수 이름을 바꾸어 같은 키 이름을 피할 수 있다.

**3.암묵적인 mixin 간 소통:** 여러 mixin이 공유 속성명에 의존하여 상호작용하므로 암묵적으로 결합된다. 반면 컴포저블의 반환값은 다른 컴포저블의 매개변수로 전달될 수 있어 일반 함수처럼 사용할 수 있다.

## <span style="color: pink;">5. React Hooks와의 비교</span>

React 개발 경험이 있다면 컴포저블 함수가 사용자 정의 React hooks와 매우 유사하다는 것을 눈치챘을 수 있다. 컴포지션 API의 일부는 React hooks에서 영감을 받았으며, Vue의 컴포저블 함수도 실제로 로직 조합 능력 면에서 React hooks와 가깝다. 그러나 Vue의 컴포저블 함수는 Vue의 세밀한 반응성 시스템을 기반으로 하며, 이는 React hooks의 실행 모델과 본질적으로 다르다.

# <span style="color: #1f2937;">10.customRef</span>

> customRef는 사용자 정의 ref를 생성하는 데 사용할 수 있으며, 의존성 추적과 갱신 트리거를 명시적으로 제어할 수 있다. 팩토리 함수가 필요하며, 이 함수는 track과 trigger 함수를 매개변수로 받고 get과 set을 가진 객체를 반환해야 한다.
>
> 사실 대략적인 의미는 우리가 자신의 업무 요구에 따라 ref 객체를 사용자 정의로 캡슐화할 수 있고, 그 내부에서 get과 set을 사용하여 데이터를 추적하거나 갱신할 수 있다는 것이다. 왠지 계산 속성 냄새가 나지 않는가~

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

이렇게 하면 ref와 기능이 같은 사용자 정의 ref를 기본적으로 구현한 것이다. 하지만 완전히 똑같다면 직접 사용자 정의할 필요는 없다

예를 들어 데이터가 그렇게 자주 갱신되기를 원하지 않을 때, 디바운스 같은 것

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

# <span style="color: #1f2937;">12. provide와 inject(의존성 주입)</span>

> 부모-자식 컴포넌트 간 데이터 전달 시 보통 props와 emit을 사용한다. 부모에서 자식으로 전달할 때는 props를 사용하고, 부모 컴포넌트에서 손자 컴포넌트로 전달할 때는 먼저 자식 컴포넌트에 전달하고 자식이 다시 손자에게 전달해야 한다. 여러 자식이나 손자 컴포넌트에서 사용하면 여러 번 전달해야 하므로 매우 번거롭다.
>
> 이런 경우 provide와 inject로 문제를 해결할 수 있다. 컴포넌트가 아무리 깊게 중첩되어도 부모 컴포넌트는 모든 자식이나 손자 컴포넌트에 데이터를 제공할 수 있다. 부모는 provide로 데이터를 제공하고, 자식이나 손자는 inject로 데이터를 주입한다. 동시에 형제 컴포넌트 간 값 전달도 더 편리하다.

> 부모 컴포넌트 체인에서 여러 컴포넌트가 같은 key에 값을 제공하면, 더 가까운 컴포넌트가 체인에서 더 먼 컴포넌트가 제공한 값을 "덮어쓴다". key로 값을 찾지 못하면 `inject()`는 `undefined`를 반환한다

==부모 컴포넌트==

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

==자식 컴포넌트==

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

==손자 컴포넌트==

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

물론 반응형 값도 전달할 수 있으며, 자식 컴포넌트가 데이터를 수정하면 다른 컴포넌트도 갱신된다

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

하지만 일반적으로 자식 컴포넌트가 부모 컴포넌트가 전달한 데이터를 수정하는 것은 허용하지 않으며, 이때 readonly를 사용할 수 있다

==App.vue==

```js
provide("msg", readonly(person));
```

이때 부모 컴포넌트만 수정할 수 있고 자식 컴포넌트는 변경할 수 없다

정말로 부모 컴포넌트의 데이터를 변경하고 싶다면, 부모 컴포넌트에 메서드를 설정하고 provide로 그 메서드를 자식 컴포넌트에 전달하여 데이터가 제공된 위치에서 수정되도록 보장할 수 있다.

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

# <span style="color: #1f2937;">13. 속성 투과</span>

> 컴포넌트가 단일 요소를 루트로 렌더링할 때, 투과된 attribute는 자동으로 루트 요소에 추가된다

컴포넌트를 사용할 때 컴포넌트 자체에 class나 id 속성 또는 style 속성을 바로 추가하면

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

최종 결과: 이 속성을 받기 위한 props를 정의하지 않았는데도 자식 컴포넌트에서 정상적으로 사용할 수 있다는 것을 알게 된다.

> 자식 컴포넌트의 루트 요소에 이미 `class` 또는 `style` attribute가 있으면, 부모 컴포넌트에서 상속된 값과 병합된다

> 동일한 규칙이 `v-on` 이벤트 리스너에도 적용된다:

> 투과 비활성화

```vue
<script setup>
defineOptions({
  inheritAttrs: false,
});
// ...setup 逻辑
</script>
```

## <span style="color: pink;">다중 루트 노드의 투과</span>

```vue
<template>
  <div>我是一个子组件</div>
  <div v-bind="$attrs">我也是一个子组件</div>
</template>
```

## <span style="color: pink;">JavaScript에서 투과 Attributes에 접근</span>

```vue
<script setup>
import { useAttrs } from "vue";

const attrs = useAttrs();
</script>
```

`<script setup>`을 사용하지 않으면 `attrs`는 `setup()` 컨텍스트 객체의 속성으로 노출된다:

```javascript
export default {
  setup(props, ctx) {
    // 透传 attribute 被暴露为 ctx.attrs
    console.log(ctx.attrs);
  },
};
```

==주의: 다중 루트 노드 컴포넌트의 경우 Vue 3는 기본적으로 부모 컴포넌트에서 전달된 모든 속성을 모든 루트 노드로 전달하는 것을 지원하지 않으며, 꼭 지원해야 한다면 attrs 속성과 함께 구현해야 한다==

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

# <span style="color: #1f2937;">14. 동적 컴포넌트</span>

1. **`<component>` 태그**: `<component>`는 내장 컴포넌트로, `:is` 속성을 사용하여 어떤 컴포넌트를 렌더링할지 결정한다.
2. **`:is` 속성**: `:is`는 지역 컴포넌트, 전역 컴포넌트 또는 컴포넌트 이름 문자열에 바인딩될 수 있다. `:is`의 값 변화에 따라 Vue는 같은 위치에서 서로 다른 컴포넌트를 동적으로 로드하고 언로드한다.

**기본 사용법**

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

`<keep-alive>`는 컴포넌트 인스턴스를 소멸시키지 않고 캐시하는 내장 컴포넌트이다. 컴포넌트 전환 시, 특히 컴포넌트 상태를 유지하거나 반복 렌더링 오버헤드를 피해야 하는 상황에서 매우 유용하다. `<keep-alive>`를 사용하면 컴포넌트의 상태를 유지하거나 초기화 작업의 재실행을 피할 수 있다.

```vue
<!-- 非活跃的组件将会被缓存！ -->
<KeepAlive>
  <component :is="activeComponent" />
</KeepAlive>
```

include와 exclude 키워드에 관하여

- **`include`**: 어떤 컴포넌트를 캐시해야 하는지 정의하는 문자열 또는 정규식이다. `include`가 설정되어 있으면 이름이 일치하는 컴포넌트만 캐시된다.
- **`exclude`**: 어떤 컴포넌트를 캐시하지 않아야 하는지 정의하는 문자열 또는 정규식이다. `exclude`가 설정되어 있으면 이름이 일치하는 컴포넌트는 캐시되지 않는다.

컴포넌트의 name 옵션을 기준으로 매칭하므로, 컴포넌트가 조건부로 KeepAlive에 캐시되기를 원한다면 반드시 name 옵션을 명시적으로 선언해야 한다.

예제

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

> **정규식 사용**

컴포넌트가 많으면 정규식을 사용하여 이러한 속성 사용을 단순화할 수 있다. 예를 들어 `Profile`로 끝나는 모든 컴포넌트를 캐시하고 싶다면 다음을 사용할 수 있다:

```vue
<keep-alive :include="/.*Profile$/">
    <component :is="currentComponent" />
</keep-alive>
```

> **캐시된 인스턴스의 라이프사이클**

컴포넌트 인스턴스가 DOM에서 제거되었지만 `<KeepAlive>`에 캐시되어 여전히 컴포넌트 트리의 일부로 남아 있을 때, 언마운트되지 않고 **비활성** 상태가 된다. 컴포넌트 인스턴스가 캐시 트리의 일부로 DOM에 삽입되면 다시 **활성화**된다.

지속적으로 존재하는 컴포넌트는 [`onActivated()`](https://cn.vuejs.org/api/composition-api-lifecycle.html#onactivated)와 [`onDeactivated()`](https://cn.vuejs.org/api/composition-api-lifecycle.html#ondeactivated)를 통해 두 상태에 해당하는 라이프사이클 훅을 등록할 수 있다:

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

주의:

- `onActivated`는 컴포넌트 마운트 시에도 호출되고, `onDeactivated`는 컴포넌트 언마운트 시에도 호출된다.

# <span style="color: #1f2937;">16. 사용자 정의 디렉티브</span>

`<script setup>`에서 `v`로 시작하는 카멜 표기법 변수는 모두 사용자 정의 디렉티브로 사용할 수 있다.

**간단한 사용자 정의 디렉티브 예제로, 이 디렉티브의 기능은 JavaScript를 사용하여 특정 요소에 자동으로 포커스를 맞추는 것이다**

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

> 사용자 정의 디렉티브 등록에 관하여

### <span style="color: #475569;">1. 전역 등록</span>

```js
import { createApp } from "vue";
import App from "./App.vue";
import { AutoFocus } from "./directives/AutoFocus";

const app = createApp(App);

// 全局注册自定义指令
app.directive("auto-focus", AutoFocus);

app.mount("#app");
```

### <span style="color: #475569;">2. 컴포넌트 내 등록</span>

```js
// 在某个 Vue 组件内
import { AutoFocus } from "../directives/AutoFocus";

export default {
  directives: {
    AutoFocus,
  },
};
```

`<script setup>`을 사용하지 않는 경우 사용자 정의 디렉티브는 `directives` 옵션을 통해 등록해야 한다:

```vue
export default { setup() { /*...*/ }, directives: { // 在模板中启用 v-focus
focus: { /* ... */ } } }
```

### <span style="color: #475569;">3. 디렉티브 훅</span>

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

### <span style="color: #475569;">4. 훅 인자[](https://cn.vuejs.org/guide/reusability/custom-directives.html#hook-arguments)</span>

디렉티브의 훅은 다음과 같은 인자를 전달한다:

- `el`: 디렉티브가 바인딩된 요소이다. DOM을 직접 조작하는 데 사용할 수 있다.
- `binding`: 다음 속성을 포함하는 객체이다.
  - `value`: 디렉티브에 전달된 값이다. 예를 들어 `v-my-directive="1 + 1"`에서 값은 `2`이다.
  - `oldValue`: 이전 값이며 `beforeUpdate`와 `updated`에서만 사용할 수 있다. 값의 변경 여부와 관계없이 사용할 수 있다.
  - `arg`: 디렉티브에 전달된 인자(있는 경우)이다. 예를 들어 `v-my-directive:foo`에서 인자는 `"foo"`이다.
  - `modifiers`: 수식어를 포함하는 객체(있는 경우)이다. 예를 들어 `v-my-directive.foo.bar`에서 수식어 객체는 `{ foo: true, bar: true }`이다.
  - `instance`: 해당 디렉티브를 사용하는 컴포넌트 인스턴스이다.
  - `dir`: 디렉티브의 정의 객체이다.
- `vnode`: 바인딩된 요소의 기저 VNode를 나타낸다.
- `prevVnode`: 이전 렌더링에서 디렉티브가 바인딩된 요소의 VNode를 나타낸다. `beforeUpdate`와 `updated` 훅에서만 사용할 수 있다.

> 사용자 정의 디렉티브로 요소의 표시와 숨김을 제어하는 예제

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

# <span style="color: #1f2937;">17. 단일 파일 컴포넌트 `<script setup>`</span>

> `<script>` 코드 블록에 setup 속성을 추가하면 그 안의 코드가 컴포넌트 setup() 함수의 내용으로 컴파일된다

`<script setup>`을 사용할 때 `<script setup>`에서 선언한 최상위 바인딩(변수, 함수 선언, import로 가져온 내용 포함)은 모두 템플릿에서 직접 사용할 수 있다:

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

## <span style="color: pink;">1. 속성과 메서드 반환 불필요</span>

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

## <span style="color: pink;">2. 자식 컴포넌트 자동 등록</span>

`<script setup>` 범위의 값도 사용자 정의 컴포넌트의 태그명으로 직접 사용할 수 있다:

```vue
<script setup>
import MyComponent from './MyComponent.vue'
</script>

<template>
  <MyComponent />
</template>
```

## <span style="color: pink;">3. 동적 컴포넌트</span>

> 컴포넌트가 문자열 컴포넌트명 기반이 아니라 변수 참조를 통해 등록되므로,
>
> `<script setup>`에서 동적 컴포넌트를 사용할 때는 동적인 :is로 바인딩해야 한다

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

## <span style="color: pink;">4. 사용자 정의 디렉티브</span>

지역 사용자 정의 디렉티브는 `<script setup>`에서 명시적으로 등록할 필요가 없지만, `vNameOfDirective`와 같은 명명 규칙을 따라야 한다:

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

앞에서 말한 속성 투과는 useAttrs로 가져올 수 있다

```javascript
<script setup>import {useAttrs} from 'vue' const attrs = useAttrs()</script>
```

## <span style="color: pink;">6.defineProps</span>

- `defineProps`와 `defineEmits`는 모두 `<script setup>`에서만 사용할 수 있는 **컴파일러 매크로**이다. 가져올 필요가 없으며 `<script setup>` 처리 과정과 함께 컴파일되어 사라진다.

`defineProps`는 `props` 옵션과 동일한 값을 받으며,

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

검증 옵션의 `type`은 다음과 같은 네이티브 생성자일 수 있다:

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

> **사전 지식 보충: ref로 컴포넌트 객체 가져오기**
>
> Vue3에서 ref로 요소 노드에 접근하는 것은 Vue2와 다소 다르다. Vue3에는 this가 없으므로 당연히 this.$refs도 없다. ref를 가져오려면 변수를 선언하는 방식만 사용할 수 있다.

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

위 코드에서도 div 요소에 ref 속성을 추가했다. 이 요소를 가져오기 위해 ref 속성 이름과 같은 이름의 변수 hello를 선언했고, hello.value 형태로 해당 div 요소를 가져왔다.

**주의점:**

- 변수 이름은 반드시 ref로 명명한 속성 이름과 일치해야 한다.
- hello.value 형태로 DOM 요소를 가져온다.
- 반드시 DOM 렌더링이 완료된 후에 hello.value를 가져올 수 있으며, 그렇지 않으면 null이다.

이전에 부모 컴포넌트가 자식 컴포넌트를 호출하는 방식은 이렇게 작성했다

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

> 하지만 자식 컴포넌트가 `<script setup>`일 때 부모 컴포넌트가 직접 호출하면 메서드가 정의되지 않았다는 안내가 나온다. 공식 문서에 이런 문장이 있다: `<script setup>`을 사용하는 컴포넌트는 기본적으로 닫혀 있으며, 즉 템플릿 ref나 $parent 체인을 통해 가져온 컴포넌트의 공개 인스턴스는 `<script setup>`에서 선언한 어떤 바인딩도 노출하지 않는다. 따라서 부모 컴포넌트는 자식 컴포넌트의 메서드에 직접 접근할 수 없으며, 자식 컴포넌트가 수동으로 노출해야 한다.

이때 자식 컴포넌트를 다음과 같이 수정하기만 하면 부모 컴포넌트가 정상적으로 호출할 수 있다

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

> `defineModel`은 매크로이므로 vue에서 `import`로 가져올 필요 없이 바로 사용하면 된다. 이 매크로는 부모 컴포넌트의 `v-model`을 통해 사용하는 양방향 바인딩 prop을 선언하는 데 사용할 수 있다.

https://www.cnblogs.com/heavenYJJ/p/18006048

우리가 알다시피 v-model은 폼에 적합하고 컴포넌트에 직접 사용할 수는 없다. 컴포넌트에서 v-model을 사용할 수 있도록 캡슐화하려면 보통 이렇게 한다

사용자 정의 컴포넌트에서 `v-model`을 사용할 때 Vue는 자동으로 다음 두 측면에 매핑한다:

1. **Prop 이름**: 기본적으로 `v-model`이 바인딩하는 prop 이름은 `modelValue`이다.
2. **이벤트 이름**: 기본적으로 `v-model`이 바인딩하는 이벤트 이름은 `update:modelValue`이다.

따라서 `v-model`은 자동으로 `modelValue`라는 prop에 바인딩되고 `update:modelValue`라는 이벤트를 감시하여 양방향 바인딩 효과를 구현한다.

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

defineModel이 생긴 후에는 자식 컴포넌트의 코드를 바로 수정한다

```vue
<template>
  <input v-model="model" />
</template>

<script setup>
const model = defineModel();
</script>
```

> `defineModel`의 반환값은 `ref`이며, 자식 컴포넌트에서 `model` 변수의 값을 수정할 수 있고 부모 컴포넌트의 `inputValue` 변수 값도 동기적으로 갱신되어 양방향 바인딩을 구현할 수 있다.

defineModel은 사실상 자식 컴포넌트 내에 model이라는 ref 변수와 modelValue라는 props를 정의하고, props의 modelValue를 watch한 것이다. props의 modelValue 값이 변경되면 model 변수의 값이 동기적으로 갱신된다. 또한 자식 컴포넌트 내에서 model 변수의 값을 변경하면 update:modelValue 이벤트가 발생하고, 부모 컴포넌트가 이 이벤트를 받으면 부모 컴포넌트의 해당 변수 값이 갱신된다.

> 그렇다면 defineModel이 속성을 정의하는 것이니, 이 속성도 props처럼 속성을 설정할 수 있을까

```js
const model = defineModel({ type: String, default: "20" }); //也是可以的，和props的类型规定是一样的
```

> 그럼 양방향 바인딩이 여러 개라면?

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

> vue3에는 defineComponent가 추가되었는데, 어떤 로직도 구현하지 않고 setup 함수를 감싸서 options 객체를 반환한다. 이것의 존재는 전달된 전체 객체가 해당 타입을 얻도록 하기 위한 것이며, 완전히 TypeScript를 위해 존재하고, TypeScript 환경에서 컴포넌트에 올바른 매개변수 타입 추론을 제공한다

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

# <span style="color: #1f2937;">18.Teleport(순간이동 컴포넌트)</span>

> `<Teleport>`는 내장 컴포넌트로, 컴포넌트 내부의 일부 템플릿을 해당 컴포넌트의 DOM 구조 외부 위치로 "전송"할 수 있다.

가장 간단한 사용법

```vue
<template>
  <div>hello</div>
  <teleport to="body">
    <div class="modal">我是一个弹窗</div>
  </teleport>
</template>
```

요소를 검사해 보면 우리의 modal이 app 아래가 아니라 body 아래에 추가된 것을 알 수 있다

```vue
<!--可以用其他的css选择器-->
<teleport to="#some-id" />
<teleport to=".some-class" />
<teleport to="[data-teleport]" />
```

# <span style="color: #1f2937;">19. 교차 출처 문제</span>

Vite에서는 Vite 설정 파일 `vite.config.js`(또는 TypeScript를 사용한다면 `vite.config.ts`)을 수정하여 프록시를 설정할 수 있다. 구체적인 단계는 다음과 같다:

1. **`vite.config.js` 파일을 열거나 생성한다**

2. **설정 파일에 프록시 설정을 추가한다**

   프록시 설정은 보통 `server.proxy` 옵션 아래에 정의한다. 예를 들어 프런트엔드 애플리케이션이 `/api` 경로의 리소스에 접근하려 하고 실제 백엔드 서비스는 `http://localhost:8080`에 배포되어 있다면 다음과 같이 프록시를 설정할 수 있다:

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

   이 설정에서 `changeOrigin: true`는 프록시 요청의 출처를 변경하고, `rewrite` 설정 항목은 실제로 백엔드에 전송되는 경로를 수정하는 데 사용되며, 여기서는 경로의 `/api` 부분을 제거한다.

# <span style="color: #1f2937;">17.vue2 vs vue3</span>

1.vue3 컴포넌트는 여러 개의 루트 노드를 가질 수 있지만, vue2는 하나의 루트 노드만 가질 수 있다

2.vue3 컴포지션 api, `<script setup>` 문법적 설탕 추가

3.vue3 teleport 컴포넌트 추가

4.vue3 다중 루트 노드 지원

## <span style="color: pink;">호환되지 않는 변경 사항</span>

1.v-if와 v-for가 같은 요소에 적용될 때 `v-if`가 `v-for`보다 높은 우선순위를 가진다.

2.2.x에서 `render` 함수는 `h` 함수를 자동으로 받았지만, 3.x에서 `h` 함수는 이제 매개변수로 자동 전달되지 않고 전역으로 가져온다

3.숫자(즉 키 코드)를 `v-on` 수식어로 사용하는 것을 더 이상 지원하지 않는다

# <span style="color: #1f2937;">18.Vue-Router</span>

라우터 중국어 공식 사이트

https://router.vuejs.org/zh/

설치

> npm install vue-router@4

## <span style="color: pink;">1. 라우터 생성</span>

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

- `"history"`: `createWebHistory()` ==HTML5 모드(권장)==

- `"hash"`: `createWebHashHistory()`

내부적으로 실제 URL 앞에 해시 문자(`#`)를 사용한다. 이 URL 부분은 서버로 전송되지 않으므로 서버 수준에서 특별한 처리가 필요 없다. 다만 **SEO에 확실히 좋지 않은 영향을 준다**. 이 점이 걱정된다면 HTML5 모드를 사용할 수 있다

==main.js==

> 라우터 플러그인 등록

```js
import router from "./router/index";
createApp(App).use(router).mount("#app");
//或者下面这个写法也可以
const app = createApp(App);
app.use(router);
app.mount("#app");
```

대부분의 Vue 플러그인과 마찬가지로 `use()`는 `mount()` 이전에 호출해야 한다.

이 플러그인이 무엇을 하는지 궁금하다면, 그 역할은 다음과 같다:

1. `RouterView`와 `RouterLink` 컴포넌트를 [전역 등록](https://cn.vuejs.org/guide/components/registration.html#global-registration)한다.
2. 전역 `$router`와 `$route` 속성을 추가한다.
3. `useRouter()`와 `useRoute()` 컴포저블을 활성화한다.
4. 라우터가 초기 라우트를 해석하도록 트리거한다.

그림과 같은 오류가 나타나면

==해결 방법==

> 해결:
>
> JavaScript 검증 활성화를 끄고, VSCode의 settings.json 파일에 JSON 형식 코드를 추가한다:
>
> (MAC은 command + P로 settings.json을 검색하거나 [vscode](https://link.zhihu.com/?target=https%3A//so.csdn.net/so/search%3Fq%3Dvscode%26spm%3D1001.2101.3001.7020)에서 Crtl+shift+P를 눌러 setting.json을 입력한다)
>
> 코드에`"javascript.validate.enable": false`를 입력하면 해결된다

## <span style="color: pink;">2.router-view와 router-link</span>

> RouterView와 RouterLink 컴포넌트는 모두 전역 등록되므로 컴포넌트 템플릿에서 가져올 필요가 없다. 하지만 import { RouterLink } from 'vue-router'처럼 지역으로 가져올 수도 있다.
>
> 템플릿에서 컴포넌트 이름은 PascalCase 스타일 또는 kebab-case 스타일일 수 있다. Vue의 템플릿 컴파일러는 두 형식을 모두 지원하므로 <RouterView>와 <router-view>는 보통 동등하다. 이때는 자신의 프로젝트에서 사용하는 규칙을 따라야 한다.

> router-link 사용에 관하여

`<RouterLink>`의 기본 사용법은 비교적 간단하며, 다음은 몇 가지 예제와 설명이다:

1. **경로로 링크**: `to` 속성을 직접 사용하여 이동할 라우트 경로를 지정한다.

   ```plain
   <RouterLink to="/about">About Us</RouterLink>Copy
   ```

2. **라우트 이름 사용**: 라우트 설정에서 명명된 라우트를 사용했다면, `to` 속성에 객체를 전달하여 라우트의 `name`을 지정할 수 있다.

   ```plain
   <RouterLink :to="{ name: 'user', params: { userId: 123 }}">User Profile</RouterLink>Copy
   ```

   여기서 `name`은 라우트 설정의 라우트 이름에, `params`는 라우트 매개변수에 대응한다.

3. **쿼리 매개변수가 있는 링크**: `to` 속성의 객체에 `query` 속성을 추가하여 URL의 쿼리 매개변수를 지정한다.

   ```plain
   <RouterLink :to="{ name: 'search', query: { keyword: 'vue' }}">Search</RouterLink>Copy
   ```

   위 링크는 `/search?keyword=vue`와 같은 URL을 생성한다.

## <span style="color: pink;">3. 동적 라우트</span>

여러 경로가 동일한 라우트 화면에 매칭된다

$route는 현재 라우트 객체를 나타낸다:

여러 개의 동적 라우트를 추가할 수도 있다

⚠️==주의==

두 개의 서로 다른 동적 라우트에서 동적 경로를 전환할 때 동일한 컴포넌트 인스턴스가 재사용된다. 두 라우트가 같은 컴포넌트를 렌더링하기 때문이며, 이는 컴포넌트의 라이프사이클 훅이 호출되지 않는다는 의미이다

동일한 컴포넌트에서 매개변수 변화에 반응하려면 $route 객체의 임의 속성을 간단히 watch하면 되며, 이 상황에서는 $route.params이다:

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

컴포넌트의 onUpdated 훅을 사용해도 동적 라우트 부분의 변화를 감지할 수 있지만 권장하지 않는다

`onUpdated`는 라우트 변화를 감지하는 용도보다 컴포넌트 내 데이터 변화로 인한 DOM 갱신에 반응하는 데 더 적합하다. 동적 라우트의 변화를 효과적으로 감시하려면 Vue Router가 제공하는 관련 API를 사용해야 한다,

## <span style="color: pink;">4. 프로그래밍 방식 네비게이션</span>

router-link 태그로 이동할 수 있지만, 클릭이 아니라 로그인 성공 시 이동하는 것처럼 어떤 이벤트의 콜백으로 이동해야 하는 경우도 많다.

**setup 안에서는 this에 접근할 수 없으므로 this.$router나 this.$route에 직접 접근할 수 없다. 대신 useRouter와 useRoute 함수를 사용한다:**

> useRouter를 호출하여 라우터 객체를 가져온다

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

> 현재 위치 교체

역할은 `router.push`와 유사하지만, 이름이 암시하듯이 탐색 시 history에 새 기록을 추가하지 않고 현재 항목을 대체한다는 점만 다르다.

| 선언적                            | 프로그래밍 방식                |
| :-------------------------------- | :-------------------- |
| `<router-link :to="..." replace>` | `router.replace(...)` |

`router.push`에 전달하는 `to` 매개변수에 `replace: true` 속성을 바로 추가할 수도 있다:

```js
router.push({ path: "/home", replace: true });
// 相当于
router.replace({ path: "/home" });
```

## <span style="color: pink;">5. 중첩 라우트</span>

어떤 컴포넌트 내부에 또 라우트가 있다면 그 컴포넌트 내부에 router-view를 다시 정의해야 한다

해당하는 라우트 설정 항목의 설정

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

⚠️: 하위 라우트 경로 앞에 슬래시를 붙이지 않으면 기본적으로 부모 라우트를 기반으로 누적된다

슬래시로 시작하는 것은 기본적으로 루트 경로이며, 하위 라우트 경로를 /profile로 작성하면 기본적으로 부모 라우트를 기반으로 누적되지 않는다

## <span style="color: pink;">6. 명명된 뷰</span>

공식 예제를 직접 참고한다

## <span style="color: pink;">7. 리다이렉트와 별칭</span>

> 리다이렉트

리다이렉트도 `routes` 설정을 통해 완료하며, 아래 예제는 `/home`에서 `/`로 리다이렉트한다:

```plain
const routes = [{ path: '/home', redirect: '/' }]
```

리다이렉트 대상은 명명된 라우트일 수도 있다:

```plain
const routes = [{ path: '/home', redirect: { name: 'homepage' } }]


```

`redirect`를 작성할 때 `component` 설정을 생략할 수 있다. 직접 접근된 적이 없으므로 렌더링할 컴포넌트가 없기 때문이다. 유일한 예외는 [중첩 라우트](https://router.vuejs.org/zh/guide/essentials/nested-routes.html)이다: 라우트 레코드에 `children`과 `redirect` 속성이 있으면 `component` 속성도 있어야 한다.

> 별칭

```js
const routes = [{ path: "/", component: Homepage, alias: "/home" }];
```

## <span style="color: pink;">8. 라우트 매개변수 전달</span>

`props`를 `true`로 설정하면 `route.params`가 컴포넌트의 props로 설정된다.

URL `/search?q=vue`는 `{query: 'vue'}`를 props로 `SearchUser` 컴포넌트에 전달한다.

명명된 뷰가 있는 라우트의 경우 각 명명된 뷰마다 `props` 설정을 정의해야 한다:

```js
const routes = [
  {
    path: "/user/:id",
    components: { default: User, sidebar: Sidebar },
    props: { default: true, sidebar: false },
  },
];
```

## <span style="color: pink;">9. 와일드카드</span>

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
  // false를 반환하여 탐색 취소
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
    // 라우트 정의...
  ],
});

router.beforeEach(async (to, from) => {
  if (
    // 사용자가 로그인했는지 확인
    !isAuthenticated &&
    // ❗️ 무한 리다이렉트 방지
    to.name !== "Login"
  ) {
    // 사용자를 로그인 페이지로 리다이렉트
    return { name: "Login" };
  }
});
```

> 全局解析守卫

这个守卫在所有组件内守卫和异步路由组件被解析后执行，但是在导航被确认之前运行。这意味着所有的异步操作（比如数据获取或异步组件解析）都已完成。``

```js
import { createRouter, createWebHistory } from "vue-router";

const routes = [
  /* 당신의 라우트 객체 */
];
const router = createRouter({
  history: createWebHistory(),
  routes,
});

router.beforeResolve(async (to, from) => {
  // 여기에 로직을 추가할 수 있다
  // 예를 들어 사용자 권한을 확인하거나 모든 내용이 로드되었는지 다시 확인한다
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
    // 해당 컴포넌트를 렌더링하는 라우트가 검증되기 전에 호출된다
    // 컴포넌트 인스턴스 `this`를 가져올 수 없다!
    // 가드가 실행될 때 컴포넌트 인스턴스가 아직 생성되지 않았기 때문이다!
  },
  beforeRouteUpdate(to, from) {
    // 현재 라우트가 변경되었지만 해당 컴포넌트가 재사용될 때 호출된다
    // 예를 들어 동적 매개변수가 있는 경로 `/users/:id`에서 `/users/1`과 `/users/2` 사이를 이동할 때,
    // 동일한 `UserDetails` 컴포넌트를 렌더링하므로 컴포넌트 인스턴스가 재사용된다. 이 훅은 이런 상황에서 호출된다.
    // 이런 상황이 발생할 때 컴포넌트는 이미 마운트되어 있으므로 탐색 가드가 컴포넌트 인스턴스 `this`에 접근할 수 있다
  },
  beforeRouteLeave(to, from) {
    // 해당 컴포넌트를 렌더링하는 라우트에서 벗어날 때 호출된다
    // `beforeRouteUpdate`와 마찬가지로 컴포넌트 인스턴스 `this`에 접근할 수 있다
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
    <h1 @click="go">나는 about입니다</h1>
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
  console.log("갱신됨", to, from);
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
//pinia 인스턴스 생성
const pinia = createPinia();
//루트 인스턴스에 마운트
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
//1. store 정의
export const useStore = defineStore("main", {
  //첫 번째 매개변수는 애플리케이션에서 store의 고유 id,
  state: () => {
    //// 전체 타입 추론이 되는 화살표 함수 사용을 권장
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

  return { count, doubleCount, increment }; //컴포넌트의 setup과 마찬가지로 반환값을 반드시 작성해야 한다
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
// `name`과 `doubleCount`는 반응형 ref이다
// 또한 플러그인을 통해 추가된 속성도 ref로 추출된다
// 그리고 모든 action 또는 비반응형(ref나 reactive가 아닌) 속성은 건너뛴다
const { name, doubleCount } = storeToRefs(store);
// action인 increment는 직접 구조 분해할 수 있다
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
name:"小明", age:18, like:["篮球","足球"] } } }, getters:{ double(state){return
state.num*2} }, actions:{} })
<!------------------------------->
<template>
  <h1>hello vue3</h1>
  <h1 @click="change">{{ store.num }} {{ store.obj }}</h1>
  <button @click="reset">재설정</button>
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
  <button @click="reset">재설정</button>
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
//1. store 정의
export const useStore = defineStore("main", {
  state: () => {
    return {
      num: 0,
      obj: {
        name: "小明",
        age: 18,
        like: ["篮球", "足球"],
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
      //화살표 함수로 정의할 수 없다는 점에 주의,
      this.num++;
      this.obj.name = "小强";
      /*this.$patch((state)=>{
                state.num++;
                state.obj.name="小红555"
              })
              이렇게 작성할 수도 있다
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
  <button @click="reset">재설정</button>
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
 //접근
  console.log(store.double)
```

如果要访问其他 getters

```js
 getters: {
    // 반환 타입을 자동으로 숫자로 추론
    doubleCount(state) {
      return state.counter * 2
    },
    // 반환 타입은 명시적으로 설정해야 한다
    doublePlusOne(): number {
      return this.doubleCount  * 2 + 1
    },
  },
```
