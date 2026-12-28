---
title: Vue 3 Study Notes
link: vue3-study-notes
sticky: true
catalog: true
lang: en
date: 2026-03-14 18:30:00
description: This article introduces Vue 3's core concepts, usage and advanced features in detail, including its advantages, basic usage, the directive system, component development, the Composition API, routing and state management — a comprehensive Vue 3 study guide.
tags:
  - Frontend
  - Vue3
  - Notes
categories:
  - Notes
  - Frontend
  - Vue3
---


# <span style="color: #1f2937;">1. What Is Vue</span>

## <span style="color: pink;">1.1 What Is a Progressive Framework</span>

Simply put, we can build a project with only its core, but the official team also provides a lot of tools and so on, which you can choose to use according to your own needs

It is like the difference between a set meal and ordering items separately. For example, if I buy a hot pot set meal: a progressive framework means I first order the broth base and then order whatever else I want to eat, while a non-progressive framework just gives you the whole set meal and serves everything whether you like it or not

## <span style="color: pink;">1.2 Why Use Vue</span>

1. <span style="color: #FF9800;">**Data-driven**</span>: Vue.js uses reactive data binding and a component system, letting you automatically update the UI by changing the application's state instead of manipulating DOM elements by hand.
2. <span style="color: #FF9800;">**Componentization**</span>: Vue.js encourages splitting the UI into reusable components, which makes code organization and management easier.
3. <span style="color: #FF9800;">**Virtual DOM**</span>: Vue.js uses virtual DOM technology to minimize interaction with the real DOM and improve rendering performance.
4. **Virtual DOM**: Vue.js uses virtual DOM technology to minimize interaction with the real DOM and improve rendering performance.

## <span style="color: pink;">1.3 About Vue Versions</span>

Vue 2 stopped being maintained on <span style="color: #F44336;">**December 31, 2023**</span>
Vue 2 stopped being maintained on **December 31, 2023**

## <span style="color: pink;">1.4 The Vue 3 Ecosystem Suite</span>

- <span style="color: #9C27B0;">vue-router (4.x)</span>
- <span style="color: #9C27B0;">Pinia</span>
- <span style="color: #9C27B0;">Vite (5.x)</span>
- <span style="color: #9C27B0;">Element plus</span>
- Element plus

## <span style="color: pink;">1.5 What Advantages Does Vue 3 Have</span>

- <span style="color: #4CAF50;">Better performance</span>, running about 1.5 times faster than vue2.x
- <span style="color: #4CAF50;">Smaller size</span>, with on-demand compilation the bundle is even smaller than vue2.x
- <span style="color: #4CAF50;">Type inference</span>, better support for Ts (typescript)
- <span style="color: #4CAF50;">Advanced offerings</span>, exposing lower-level APIs and providing more advanced built-in components
- <span style="color: #4CAF50;">Composition API (composition api)</span>, which organizes, encapsulates, and reuses logic better
- Composition API (composition api), which organizes, encapsulates, and reuses logic better

## <span style="color: pink;">1.6 Recommendations for Using Vue 3</span>

- Build toolchain: Vue CLI -> <span style="color: #FF9800;">[Vite](https://vitejs.dev/)</span>
- State management: Vuex -> <span style="color: #FF9800;">[Pinia](https://pinia.vuejs.org/)</span>
- IDE support: Vetur -> <span style="color: #FF9800;">[Volar](https://marketplace.visualstudio.com/items?itemName=johnsoncodehk.volar)</span>
- New command-line TypeScript support: <span style="color: #FF9800;">[vue-tsc](https://github.com/johnsoncodehk/volar/tree/master/vue-language-tools/vue-tsc)</span>

# <span style="color: #1f2937;">2. Getting Started (the file-inclusion approach)</span>

At this point we need a directive:
+++

```htm
<script src="https://unpkg.com/vue@3/dist/vue.global.js"></script>
```

Every Vue application creates a new application instance through the **createApp** function

> **createApp:**
>
> Creates an application instance.
>
> The first argument is the root component. The second argument is optional and is the props to pass to the root component.

## <span style="color: pink;">2.1 Basic Usage</span>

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

template can be omitted:

When the root component has no template option set, Vue automatically uses the container's innerHTML as the template.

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

Of course, a project can also have multiple Vue instances at the same time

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

## <span style="color: pink;">2.2 Template Syntax</span>

The most basic form of data binding is text interpolation, which uses the "Mustache" syntax (that is, double curly braces)

```vue
<span>Message: {{ msg }}</span>
```

But writing it this way has a problem: HTML tags are not recognized, as shown below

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

At this point we need a directive:

# <span style="color: #1f2937;">3. Directives</span>

> Directives are prefixed with `v-` to indicate that they are special attributes provided by Vue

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

Equivalent to double-curly-brace interpolation

## <span style="color: pink;">3.3 v-bind</span>

### <span style="color: #475569;">3.3.1 Basic Usage</span>

> Dynamically bind one or more attributes, or a component prop.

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

About the shorthand:

1.v-bind can be abbreviated as:

```plain
			<div :id="b"></div>
```

2.When the attribute and the bound value have the same name, the value can be omitted ==new in version 3.4==

```html
<div :id></div>
或者
<div v-bind:id></div>
```

### <span style="color: #475569;">3.3.2 Binding Multiple Attributes at the Same Time</span>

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

### <span style="color: #475569;">3.3.3 Binding class</span>

> 1. Bind to a string

> 2. Bind to an object

```vue
<div :class="{ active: isActive }"></div>
isActive是布尔值
```

> 3. Bind to an array

```vue
<div :class="[activeClass, errorClass]"></div>
activeClass是字符串名字
```

### <span style="color: #475569;">3.3.4 Binding style</span>

> 1. Bind to a string

> 2. Bind to an object

```vue
<div :style="{ color: activeColor, fontSize: fontSize + 'px' }"></div>
```

> 3. Bind to an array

```vue
<div :style="[baseStyles, overridingStyles]"></div>
```

### <span style="color: #475569;">3.3.4 Dynamic Attribute Binding</span>

```vue
<!-- 动态 attribute 名 -->
<button v-bind:[key]="value"></button>
```

## <span style="color: pink;">3.4 v-on</span>

> Attach an event listener to an element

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

> Event modifiers

- `.stop` - calls `event.stopPropagation()`.
- `.prevent` - calls `event.preventDefault()`.
- `.capture` - adds the event listener in capture mode.
- `.self` - only triggers the handler if the event comes from the element itself.
- `.{keyAlias}` - only triggers the handler on certain keys.
- `.once` - triggers the handler at most once.
- `.left` - only triggers the handler on left mouse button events.
- `.right` - only triggers the handler on right mouse button events.
- `.middle` - only triggers the handler on middle mouse button events.
- `.passive` - attaches a DOM event with `{ passive: true }`.

> Handling the event object
>
> Sometimes we need to access the native DOM event inside an inline handler. You can pass a special `$event` variable to the handler method, or use an inline arrow function:

> $event is a keyword and cannot be given another name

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

> Basic usage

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

> It can also be used on template

```vue
<template v-if="ok">
  <h1>Title</h1>
  <p>Paragraph 1</p>
  <p>Paragraph 2</p>
</template>
```

## <span style="color: pink;">3.6 v-show</span>

The difference is that `v-show` keeps the element in the DOM; `v-show` only toggles the CSS property named `display` on that element.

v-show is not supported on `<template>` elements

## <span style="color: pink;">3.7 v-for</span>

> Looping over an object

```vue
<li v-for="(value, key, index) in myObject">
  {{ index }}. {{ key }}: {{ value }}
</li>
```

> Looping over an array

```tsx
<li v-for="(item, index) in items">
  {{ index }} - {{ item.message }}
</li>

const items = ref([{ message: 'Foo' }, { message: 'Bar' }])

```

> Looping over an integer

```tsx
<span v-for="n in 10">{{ n }}</span>
```

> Using v-for on template

```vue
<ul>
  <template v-for="item in items">
    <li>{{ item.msg }}</li>
    <li class="divider" role="presentation"></li>
  </template>
</ul>
```

⚠️==Using `v-if` and `v-for` together is **not recommended**==

When they exist on the same node, `v-if` has a higher priority than `v-for`. This means the `v-if` condition cannot access the variable alias defined in the `v-for` scope:

```vue
<!--
 这会抛出一个错误，因为属性 todo 此时
 没有在该实例上定义
-->
<li v-for="todo in todos" v-if="!todo.isComplete">
  {{ todo.name }}
</li>
```

✅Recommended practice

```vue
<template v-for="todo in todos">
  <li v-if="!todo.isComplete">
    {{ todo.name }}
  </li>
</template>
```

==[Recommended](https://cn.vuejs.org/style-guide/rules-essential.html#use-keyed-v-for) to provide a `key` attribute for `v-for` whenever feasible==

> Why provide a key?

> About changing an array

1. Changing the array directly by index is fine

2. Changing it with the following methods is also fine

- `push()`
- `pop()`
- `shift()`
- `unshift()`
- `splice()`
- `sort()`
- `reverse()`

Note: all of the methods above modify the original array directly, but some methods cannot modify the original array, such as filter()`,`concat()`and`slice(); these methods will not trigger a page update

In this case you must actively reassign the array as a whole

```js
this.items = this.items.slice(1, 3);
```

> For objects, modifying properties or adding properties directly is fine

## <span style="color: pink;">3.8 v-model</span>

```vue
<input v-model="text" />
```

**Special cases**

> A single checkbox, bound to a boolean value

```vue
<input type="checkbox" id="checkbox" v-model="checked" />
<label for="checkbox">{{ checked }}</label>
```

> Multiple checkboxes bound to the same array or [set](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Set) value

> Radio buttons bound to the value of the selected option

> A select box bound to the value of the selected option

> In particular, for checkboxes we can manually change the value used when the box is checked

```vue
<input type="checkbox" v-model="toggle" true-value="yes" false-value="no" />
```

> true-value and false-value are Vue-specific attributes that are only supported together with v-model. Here the value of the toggle property is set to 'yes' when checked and to 'no' when unchecked. You can also bind them to other dynamic values with v-bind:

### <span style="color: #475569;">Modifiers</span>

> .lazy

By default, v-model updates the data after every input event (except for the state during IME composition). You can add the lazy modifier to update the data after every change event instead:

```vue
<!-- 在 "change" 事件后同步更新而不是 "input" -->
<input v-model.lazy="msg" />
```

> .number

If you want user input to be automatically converted to a number, you can add the .number modifier after v-model to take care of the input:

```vue
<input v-model.number="age" />
如果该值无法被 parseFloat() 处理，那么将返回原始值。
```

The number modifier is enabled automatically when the input box has type="number".

> .trim

If you want leading and trailing whitespace in user input to be removed automatically by default, you can add the .trim modifier after v-model:

```vue
<input v-model.trim="msg" />
```

# <span style="color: #1f2937;">4. Computed Properties computed</span>

> Computed property values are cached based on their reactive dependencies. A computed property is only recomputed when one of its reactive dependencies updates

> Do not modify the value of a computed property directly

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

# <span style="color: #1f2937;">5. Watchers watch</span>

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

`watch` is shallow by default: for a watched property, the callback is only triggered when it is assigned a new value — changes to nested properties do not trigger it. If you want to watch all nested changes, you need a deep watcher:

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

# <span style="color: #1f2937;">6. Components</span>

## <span style="color: pink;">1. Global Registration</span>

```js
const app = createApp(App);

// 全局注册组件
app.component("MyComponent", MyComponent);

app.mount("#app");
```

## <span style="color: pink;">2. Local Registration</span>

Use PascalCase when using the component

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

## <span style="color: pink;">3. Passing Values Between Components</span>

> Parent to child via props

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

> Child to parent via custom events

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

## <span style="color: pink;">3. Slots</span>

Since a component can be written with a pair of tags, we naturally want to write something inside the component, such as

```vue
<my-child>hello vue3</my-child>
```

But this way of writing certainly does not work, because the my-child component itself represents a big chunk of HTML structure; this is where slots come in

> 1. Basic usage of slots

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

Content can also be written inside the slot: if no specific content is passed in when the component is used, the default content inside the slot is used

```js
const Child = {
  template: `<h1>
                 <slot>8888</slot>
                我是子组件     
                </h1>`,
};
```

> 2. Named slots

You can define multiple slots and render different content inside the component tags to different positions

Set a name attribute on the slot, then inside the component tags use template to wrap the content we want to render, and set v-slot:name

A slot that is not given a name is called default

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

> 3. Conditional slots

Sometimes we render certain content based on whether a slot exists.

This is done by combining the [$slots](https://cn.vuejs.org/api/component-instance.html#slots) property with [v-if](https://cn.vuejs.org/guide/essentials/conditional.html#v-if)

This approach avoids rendering empty HTML tags, optimizes the DOM structure, and keeps the page tidier. Using conditional slots also helps improve page performance by avoiding unnecessary rendering computation.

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

> 4. Dynamic slots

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

> 5. Scoped slots

As shown in the figure below, in the slot you cannot directly access a inside the component, because this belongs to the parent component's scope

So if you want to access the component's own data inside the slot, it also has to be passed in in a property-like way

For unnamed slots, you also need to wrap it in a template; the v-slot directive cannot be applied directly to an ordinary tag

# <span style="color: #1f2937;">7. Creating a Project with a Scaffold</span>

> **1.vue-cli**

For Vue 3, you should use Vue CLI v4.5 available on npm as @vue/cli

To upgrade, you need to reinstall the latest version of @vue/cli globally:

```bash
npm install -g @vue/cli
# <span style="color: #1f2937;">或</span>
yarn global add @vue/cli
```

> **2.vite** (officially recommended by Vue)
>
> We now recommend [Vite](https://vitejs.dev/) as the new build toolchain for Vue 3 projects. Vite is a new build tool that offers extremely fast server startup and hot update performance. It was originally created by the Vue team but is now a cross-framework tool

Vite is a web development build tool that, thanks to its native ES module imports, achieves lightning-fast cold server startup.

**Usage:**

```bas
 npm init vue@latest
 //这一指令将会安装并执行 create-vue，它是 Vue 官方的项目脚手架工具
```

## <span style="color: pink;">Interpreting the Project Files</span>

**In a Vue3 project component you do not need a single root node, but without a root element the editor reports an error by default, so the following settings are needed**

==Single-file components in vue3 are exported by default==

Just restart the editor after doing this

We may not understand the content of the App.vue file for now, so we can create our own App.vue and rename the original one to App2.vue for the time being, and discuss it later

# <span style="color: #1f2937;">8. Composition API</span>

> Vue components can be written in two different styles: the **Options API** and the **Composition API**.
>
> The approach we have used so far is the Options API, which still works fine in vue3, but the Composition API is recommended

## <span style="color: pink;">1. The setup Option</span>

> setup is a lifecycle function newly added in vue3
>
> setup sits before beforeCreate and is used to replace created and beforeCreate.
>
> Because the project has not been initialized yet when the setup function runs, you cannot access data in data or methods
>
> console.log(this) shows undefined.

What is different between vue3 and vue2 is that you no longer need to write data, methods and other code blocks; everything can be returned from setup

> **1.setup can return two kinds of values:**

1. Return an object: the object's properties and methods can be used directly in the template (important)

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

2. Return a render function: you can customize the rendered content (that is, the render function). Note: the render function has higher priority and will replace the other content in the template (good to know)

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

> **2. The vue2 configuration can read properties and methods from the vue3 configuration**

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

> **3. The vue3 configuration cannot read properties and methods from the vue2 configuration**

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

> 4.setup's parameters: the first parameter is props

Think about it: we usually read data passed from the parent component with this.propertyName to read props, but inside the setup function this is not accessible, so does that mean we cannot get the properties? That is why we can get properties through setup's first parameter

**props: the value is an object containing the properties passed from outside the component and declared as received inside the component**

```vue
props: { msg: String }, setup(props){ console.log(2,props) }
```

Example:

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

==Please note that if you destructure the props object, the destructured variables will lose reactivity. Therefore we recommend using the props inside it via the props.xxx form.==

==If you really need to destructure the props object, or need to pass a prop to an external function while keeping reactivity, you can use the two utility functions toRefs() and toRef():==

> The second parameter context mainly contains attrs, slots, emit

This context object is not reactive and can be safely destructured:

```vue
export default { setup(props, { attrs, slots, emit, expose }) { ... } }
```

- attrs:
  - This property holds all the objects that are not declared as received in props.
    If you use props to get a value and you have declared that value in props, then: the value you get is undefined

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

==attrs and slots are both stateful objects, they always update along with the component itself. This means you should avoid destructuring them and always access their properties via attrs.x or slots.x. Also note that, unlike props, the properties of attrs and slots are not reactive.==

## <span style="color: pink;">2.ref</span>

In the example below we want to change age, but the page will not change, because age is not reactive data at this point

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

So how do we turn non-reactive data into reactive data?

> Wrap age with ref
>
> Use the variableName.value syntax when modifying it

> ### <span style="color: #475569;">ref()</span>
>
> Takes an inner value and returns a reactive, mutable ref object that has only one property .value pointing to its inner value.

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

In Vue 3, the value returned by the ref function is indeed a wrapper object, and this wrapper object has the following properties:

- \_\_v_isRef: a boolean that identifies this object as a Vue ref object.
- \_value: the property that stores the actual value of the ref.
- dep: a Set instance used to track the dependencies that subscribe to this ref.
- \_\_v_isShallow: a boolean indicating whether a shallow proxy is used.
- \_rawValue: stores the unwrapped original (non-reactive) value.

These extra properties are used internally by Vue to implement the reactivity of ref objects and to track dependencies. When you print a ref object in the console, these properties are shown so you can better understand the internal implementation details of ref. However, when using ref, users can treat it as a simple object and just access and modify its value through `.value`.

> For reference data types, can ref be used to wrap them? It has been verified that it works too
>
> If an object is assigned to ref, that object will be converted via [reactive()](https://cn.vuejs.org/api/reactivity-core.html#reactive) into a deeply reactive object.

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

> **Ref makes its value deeply reactive**
>
> Even when nested objects or arrays are changed, the changes will be detected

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

> **Summary of the ref function**

- The data it accepts can be a primitive type or an object type.
- For object-type data: internally it "asks for help" from a new function in Vue 3.0 --- the **reactive function.**

## <span style="color: pink;">3.reactive</span>

> The reactive argument must be an object (json/arr)
>
> - In Vue2, reactive data is implemented through defineProperty.
> - In Vue3, reactive data is implemented through ES6's Proxy
> - reactive is also deep by default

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

> **ref vs. reactive**

- **Comparison from the perspective of defining data:**

​ ref is used to define: primitive data types
​ reactive is used to define: object (or array) type data
​ Note: ref can also define object (or array) type data; internally it automatically converts it into a proxy object via reactive

- **Comparison from the perspective of usage:**

​ Data defined by ref: operating on the data requires .value, but when reading the data in the template no .value is needed
​ Data defined by reactive: operating on and reading the data both require no .value

Anything reactive can do, ref can do too; what ref can do, reactive may not be able to do — and if you choose to use ref from now on, that is perfectly fine too

That is why the official documentation recommends ref more

> Three reasons to use ref

**1.`reactive` has a limited set of value types**

**2. reactive loses reactivity when the whole object is replaced**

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

> Why does direct assignment to ref not lose reactivity while reactive does?

**ref and whole-value assignment**
ref is used for primitive data types, but it can also wrap objects to make them reactive. The key point is that ref returns a reactive object, and this object has a .value property pointing to the original data. When you wrap an object with ref and then update its .value property, such as a.value = { name: "小 1" }, Vue can track the change to the .value property. This way, even if you replace the whole object, the new object is still wrapped by ref and stays reactive.

**reactive and whole-value assignment**
reactive converts an object directly into a reactive object, rather than going through a .value property like ref. When you create a reactive object with reactive and then replace the object reference directly, such as b = { name: "小 2" } (not modifying b's properties, but replacing the whole object), Vue cannot track this "replacement" operation. Because reactive returns a reactive proxy of the original object, and replacing the object actually discards the original reactive proxy; the new object has not been processed by reactive, so the new object is not reactive.

==Simply put, reactive turns an object into a reactive object, while ref wraps the data inside a reactive object==

**3. Not friendly to destructuring**

In fact, destructuring with ref also loses reactivity

When the Vue official docs recommend using ref to handle destructuring, they do not mean that ref keeps reactivity in all cases, but that it is simpler or more direct in certain cases (such as handling primitive data or serving as a medium for passing data between components). For object types, however, destructuring still causes the loss of reactivity.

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

## <span style="color: pink;">4. Scenarios Where ref Is Automatically Unwrapped</span>

> A ref is automatically unwrapped when it is accessed or modified as a property of a reactive object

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

==ref unwrapping only happens when it is nested inside a deep reactive object. It does not unwrap when accessed as a property of a [shallow reactive object](https://cn.vuejs.org/api/reactivity-advanced.html#shallowreactive).==

```javascript
const object = { id: ref(1) }; //这种情况不是响应式对象，不会自动解包，所以模板中需要object.id.value访问
```

## <span style="color: pink;">5.shallowRef()</span>

> shallowRef is a function used to create a simple ref object that can manage the reactive state of a primitive data type. Unlike the ref function, shallowRef does not deeply observe properties. This means that when shallowRef is used with objects or arrays, it only observes changes to the object or array itself, and does not observe changes to its inner properties or elements.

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

As we know, when data is wrapped with reactive, modifying an object inside the object also updates the view, because it is deep by default, as shown below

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

That raises another problem: in our programs, when the data is too complex and we do not have this need for recursive observation, such an operation consumes a lot of performance

So VUE also provides us with a non-recursive observation API:

> **shallowReactive only observes changes to the first layer of data**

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

Force triggering the side effects that depend on a [shallow ref](https://cn.vuejs.org/api/reactivity-advanced.html#shallowref); this is usually used after deeply mutating the inner value of a shallow ref

> We know that a variable declared with shallowRef only updates in the view when its value changes
>
> The role of triggerRef is to manually run any side effects associated with shallowRef, forcing the view to update.

==Everyone has their special cases — when dieting I say I won't eat, I won't eat, but the food is good today, so I'll make an exception and eat once==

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

## <span style="color: pink;">7.readonly and shallowReadonly()</span>

> **readonly** copies data already defined via ref or reactive and turns it into read-only data that cannot be modified, that is, it is non-reactive
>
> Takes an object (whether reactive or plain) or a ref, and returns a read-only proxy of the original value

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

> The read-only proxy is deep: any access to nested properties will be read-only.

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

> shallowReadonly: unlike `readonly()`, there is no deep conversion here: only the properties at the root level become read-only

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

## <span style="color: pink;">8. Reactivity API: Utility Functions</span>

### <span style="color: #475569;">1.isRef()</span>

> **isRef** checks whether an object is an object wrapped by `ref`

```js
let a = ref(0);
let b = reactive({
  name: "xm",
});
let c = 100;
console.log(isRef(a), isRef(b), isRef(c)); //true false false
```

==Example use cases==

When writing logic with the Composition API, you may receive a parameter in a function and need to determine whether the parameter is a ref. By using isRef you can verify the parameter type and handle it as needed. For example:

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

> **unref** returns its value if the argument is a ref, otherwise it returns the argument itself.
>
> unref(): it is syntactic sugar for val = isRef(val) ? val.value : val.

```js
let a = ref(0);
let b = reactive({
  name: "xm",
});
let c = 100;
console.log(unref(a)); //0
```

### <span style="color: #475569;">3.toRef and toRefs</span>

> **toRef and toRefs**

Previously, extracting properties from an object could be troublesome, so many people might think: just take the property value of the object and assign it to a new property name

wouldn't that work? As shown below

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

> But with the case above, when we modify person.name we find that the page does not change
>
> Why no change? Because the data we return is already a new copy of the data, not the original data

> **toRef**: handles a single property

Syntax:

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

Some might think: then can't I just wrap the value of person.name with ref to achieve reactivity? As shown below

But at this point names is a new piece of reactive data; modifying person will not cause names to update

> **toRefs**: handles the whole object
>
> 1. The toRefs function wraps each property as a Ref object and returns a new object that has the same property structure as the original object, but each property's value is a Ref object
>
> 2. toRefs is essentially applying ref to every property in the object

The type of toRefs:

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

Or the following syntax also works:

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

The example below explains why the data is no longer reactive after being destructured directly

```js
let obj = { name: "小红", age: 18 };
let { name } = obj;
//console.log("修改之前",name,obj)//修改之前 小红 {name: '小红', age: 18}
obj.name = "小强";
console.log("修改之后", name, obj); //修改之后 小红 {name: '小强', age: 18}
```

### <span style="color: #475569;">4.toValue()</span>

> Normalizes values, refs, or getters into values. This is similar to unref(), except that this function also normalizes getter functions.
>
> If the argument is a getter, it will be invoked and its return value returned.
>
> ("getters" usually refers to computed properties)

```js
let num = toRef(1);
function changeName() {
  console.log(num); //RefImpl {__v_isShallow: false, dep: undefined, __v_isRef: true, _rawValue: 1, _value: 1}
  console.log(toValue(num)); // 1
  console.log(toValue(() => 1)); // 1
}
```

### <span style="color: #475569;">5.isProxy</span>

> Checks whether an object is a proxy created by reactive(), readonly(), shallowReactive() or shallowReadonly().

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

> Checks whether an object is a proxy created by reactive() or shallowReactive().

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

> Checks whether the passed value is a read-only object

```js
const obj = reactive({ name: "John", age: 25 });
const proxy = readonly(obj);
const b = shallowReadonly({ a: 1, b: 2 });
console.log(isReadonly(obj)); //false
console.log(isReadonly(proxy)); //true
console.log(isReadonly(b)); //true
```

### <span style="color: #475569;">8.toRaw and markRaw</span>

> **toRaw**
>
> Returns the original object based on a proxy created by Vue.
>
> toRaw() can return the original object corresponding to a proxy created by reactive(), readonly(), shallowReactive() or shallowReadonly().

```js
const foo = {};
const reactiveFoo = reactive(foo);

console.log(toRaw(reactiveFoo) === foo); // true
```

> **markRaw** marks an object so that it will never become a reactive object again.

```js
const foo = markRaw({});
console.log(isReactive(reactive(foo))); // false

// 也适用于嵌套在其他响应性对象
const bar = reactive({ foo });
console.log(isReactive(bar.foo)); // false
```

#### <span style="color: #475569;">Scenarios for using markRaw</span>

Very often we run into scenarios like this.
There is a reactive object person.
This reactive object has many properties.
But so what? A few individual properties do not need to be reactive. For example, hobbies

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

## <span style="color: pink;">9. Lifecycle Hooks</span>

> Because `setup` runs around the `beforeCreate` and `created` lifecycle hooks, there is no need to define them explicitly.
>
> In other words, any code written in those hooks should be written directly in the `setup` function.

Apart from beforecate and created (which are replaced by the setup method itself), there are 9 API lifecycle hook options we can access in the setup method:

**1.onBeforeMount** – called before mounting begins: the related render function is called for the first time.

**2.onMounted** – called when the component is mounted

**3.onBeforeUpdate** – called when data is updated, before the virtual DOM is patched. This is a good place to access the existing DOM before an update, for example to manually remove event listeners that were added.

**4.onUpdated** – this hook is called after the virtual DOM has been re-rendered and patched due to data changes.

**5.onBeforeUnmount** – called before the component instance is unmounted. At this stage the instance is still fully functional.

**6.onUnmounted** – called after the component instance is unmounted. When this hook is called, all directives of the component instance have been unbound, all event listeners have been removed, and all child component instances have been unmounted.

**7.onActivated** – called when a component cached by keep-alive is activated.

**8.onDeactivated** – called when a component cached by keep-alive is deactivated.

**9.onErrorCaptured** – called when an error from a descendant component is captured. This hook receives three arguments: the error object, the component instance where the error occurred, and a string containing information about the source of the error. This hook can return false to stop the error from propagating further up.

**Usage:**

In the Composition API we need to import lifecycle hooks into the project before using them, which helps keep the project lightweight.

```js
setup(){
    onMounted(()=>{
      console.log("onmounted")
    })
  }
```

> What is onUnmounted for?

For example, we have a timer in the Demo component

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

==App.vue==: we will find that we unmounted the component, but the timer in the Demo component is still running; at this point we need to clear the timer when unmounting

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

We only need to make the following changes in Demo.vue

```js
onUnmounted(() => {
  console.log("组件卸载");
  clearInterval(timer);
});
```

## <span style="color: pink;">10. Usage of computed</span>

> Takes a getter function and returns a read-only reactive [ref](https://cn.vuejs.org/api/reactivity-core.html#ref) object

==So accessing a computed property in js also requires .value==

First of all, continuing to use the vue2 syntax in vue3 still works fine, but we do not recommend it

> How computed properties are written in Vue2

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

> How computed properties are written in Vue3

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

> By default our computed is read-only, meaning it is not allowed to be changed
>
> But we can make a computed property changeable by configuring get and set functions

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

## <span style="color: pink;">11. Usage of watch</span>

> **What data can watch observe?**
>
> 1. Reactive data defined by ref (shallow observation by default)
> 2. Reactive data defined by reactive (deep observation by default)
> 3. Watching a computed property (because a computed property is essentially data defined by ref too), which is also shallow observation

> 1. Using ref to watch primitive-type data

```js
const index = ref(0);
watch(index, (newValue, oldValue) => {
  console.log("新值是" + newValue, "旧址是" + oldValue);
});
```

> 2. Using ref to watch multiple primitive-type values

```js
let index = ref(0);
let num = ref(0);
watch([index, num], (newValue, oldValue) => {
  console.log("新值是" + newValue, "旧址是" + oldValue); //返回的是一个数组
});
```

> 3. Using reactive to watch an object: deep observation by default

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

> 4. Using reactive to watch a certain property in an object: shallow observation by default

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

If you want deep observation, you also need to add deep:true

If you want to watch multiple properties in an object, write them in array form

```js
watch([() => person.name, () => person.age], (newValue, oldValue) => {
  console.log(newValue, oldValue);
});
```

> 5. Using ref to watch reference-type data: modifying a property alone will not trigger the watcher, because it is shallow by default

```javascript
let arr = ref({ name: "小明" });
watch(arr, () => {
  console.log("触发了");
});
function fn() {
  arr.value.name = "小红"; //不会触发
}
```

Replacing it as a whole will trigger it

```js
let arr = ref({ name: "小明" });
watch(arr, () => {
  console.log("触发了");
});
function fn() {
  arr.value = { name: "小强" }; //可以触发
}
```

If you want modifying a property to trigger it, you need to enable deep observation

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

Some of you may have noticed that, without enabling deep observation, watching arr.value directly seems to enable deep observation as well

```js
let arr = ref({ name: "小明" });
watch(arr.value, () => {
  console.log("触发了");
});
function fn() {
  arr.value.name = "小强"; //可以触发
}
```

**Why is that?**

Because .value is checked directly; we can print .value:

```js
Proxy(Object) {name: '小明'}
```

You will find that it is a proxy object, which means it is the same as reactive, because we know that when ref handles reference-type data it asks reactive for help internally

And reactive is deep by default, so this data ends up being deeply observed

==But we do not recommend this way of writing; we recommend the deep:true approach — explicitly declaring `{ deep: true }` improves code readability and maintainability.==

> watch observing a computed property

We know that because computed is also based on ref it should also be shallow observation, but the modification below can still trigger watch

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

Why? Because a computed property is a function, and every recomputation generates a new object, so it is equivalent to a whole replacement; therefore modifying the property here causes

the computed property to recompute, return a new object, and trigger watch

> 6. watch's third parameter

Adding the immediate parameter lets the watcher perform its operation immediately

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

> Runs a function immediately while reactively tracking its dependencies, and re-runs it whenever the dependencies change.
>
> immediate is enabled by default

**Basic usage**

```js
import { ref, watchEffect } from "vue";

const count = ref(0);
//每次 count.value 改变，watchEffect 会自动运行一次，输出新的 count 值。
watchEffect(() => {
  console.log(`count is ${count.value}`);
});
```

> watch: you must specify both the property to watch and the callback for watching.
>
> watchEffect: you do not need to specify which property to watch; whichever property is used in the watch callback is the property being watched.

> watchEffect is somewhat like computed:
>
> - But computed focuses on the computed value (the return value of the callback function), so you must write a return value.
> - watchEffect focuses more on the process (the body of the callback function), so no return value is needed.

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

Note that watchEffect cannot observe objects; the following code will not trigger it

==watchEffect is basically a phenomenal copy of React's useEffect==

> Stopping the watcher

If you need to stop `watchEffect` manually, you can store its return value and call it. This lets you stop watching when the component is destroyed or under certain conditions:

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

This code will stop watching `count.value` after 5 seconds.

> Cleaning up side effects

The callback of `watchEffect` can return a cleanup function, which runs before the callback is executed again or when the watcher stops, and is used to clean up or undo previous side effects (such as cancelling a timer or event listener):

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

## <span style="color: pink;">13. Configuring vscode to auto-complete ref's value property</span>

## <span style="color: pink;">14. Shopping Cart Comprehensive Case Study</span>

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

# <span style="color: #1f2937;">9. Composables (hooks)</span>

## <span style="color: pink;">1. Basic Usage</span>

> A "composable" is a function that uses the Vue Composition API to encapsulate and reuse **stateful logic**.
>
> Composables are conventionally named in camelCase and start with "use".

> **Comparison with React Hooks**
>
> If you have React experience, you may notice that composables are very similar to custom React hooks. Part of the Composition API was inspired by React hooks, and Vue's composables are indeed similar to React hooks in their ability to compose logic. However, Vue's composables are based on Vue's fine-grained reactivity system, which is fundamentally different from the execution model of React hooks. This topic is discussed in more detail in the Composition API FAQ.

Right now, if we want to implement a feature, we need to define reactive data, methods, lifecycle, computed properties, watchers and so on in setup, as shown below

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

But if everything is written inside setup, it ends up like writing everything directly in a script tag: all the logic lives in setup, which is very messy and cannot be reused

So what if we want to reuse this same logic across multiple components? We can extract this logic into an external file in the form of a composable:

**Create a separate count.js**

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

## <span style="color: pink;">2. Encapsulating Common Logic</span>

Using hooks first helps us encapsulate the logic of the same module together; another use is to extract common logic so that multiple components can reuse it,

for example, every page may need to send a request and then store the returned data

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

The logic above can be extracted into a separate composable, as follows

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

## <span style="color: pink;">3. Composables with Parameters</span>

`useFetch()` takes a static URL string as input, so it only performs one request and then it is done. But what if we want it to re-request every time the URL changes? We can let it also accept a ref as an argument:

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

This version of useFetch() can now accept both a static URL string and a ref of a URL string. When isRef() detects that the URL is a dynamic ref, it uses watchEffect() to start a reactive effect. That effect runs once immediately and, in the process, tracks the URL ref as a dependency. When the URL ref changes, the data is reset and requested again.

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

## <span style="color: pink;">4. Comparison with Mixins</span>

Vue 2 users may be fairly familiar with the mixins option. It also lets us extract component logic into reusable units.

However, mixins have three main shortcomings:

**1. Unclear data sources**: when multiple mixins are used, it becomes unclear which mixin a data property on the instance comes from, which makes it hard to trace the implementation and understand component behavior. This is also why we recommend the ref + destructuring pattern in composables: it makes the source of properties obvious at a glance when consuming the component.

**2. Namespace conflicts:** mixins from different authors may register the same property names, causing naming conflicts. With composables you can avoid identical key names by renaming variables when destructuring them.

**3. Implicit cross-mixin communication:** multiple mixins need to rely on shared property names to interact with each other, which couples them together implicitly. The return value of one composable can be passed as an argument to another composable, just like an ordinary function.

## <span style="color: pink;">5. Comparison with React Hooks</span>

If you have React experience, you may notice that composables are very similar to custom React hooks. Part of the Composition API was inspired by React hooks, and Vue's composables are indeed similar to React hooks in their ability to compose logic. However, Vue's composables are based on Vue's fine-grained reactivity system, which is fundamentally different from the execution model of React hooks.

# <span style="color: #1f2937;">10.customRef</span>

> customRef can be used to create a custom ref and take explicit control of its dependency tracking and update triggering. It needs a factory function that receives track and trigger functions as arguments, and should return an object with get and set.
>
> The rough idea is that we can define and encapsulate our own ref object according to our business needs, and inside it we can use get and set to track or update the data — this smells a bit like computed properties haha~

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

This way we have basically implemented a custom ref with the same functionality as ref, but if it is exactly the same there is no need for us to customize it ourselves

For example, when we do not want the data to update so frequently, such as debouncing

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

# <span style="color: #1f2937;">12.provide and inject (dependency injection)</span>

> When passing data between parent and child components, props and emit are usually used: props when passing from parent to child, and when a parent component passes to a grandchild component it first has to be passed to the child component and then from the child to the grandchild; if multiple child or grandchild components use it, it has to be passed many times, which is very troublesome.
>
> In such cases, provide and inject can be used to solve the problem: no matter how deeply the components are nested, the parent component can provide data to all child and grandchild components — the parent component uses provide to provide the data, and the child or grandchild components inject the data. At the same time, passing values between sibling components becomes more convenient.

> If multiple components in the parent component chain provide values for the same key, the component that is closer will "override" the value provided by components further away in the chain. If no value can be matched by the key, `inject()` returns `undefined`

==Parent component==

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

==Child component==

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

==Grandchild component==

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

Of course reactive values can also be passed, and when a child component modifies the data the other components will update too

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

But normally we do not allow a child component to modify data passed down from the parent component; in this case readonly can be used

==App.vue==

```js
provide("msg", readonly(person));
```

Now only the parent component itself can change it, and child components cannot

If we really want to change the parent component's data, we can define a method in the parent component and pass that method to the child component through provide, ensuring that the data is modified at the place where it is provided.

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

# <span style="color: #1f2937;">13. Attribute Fallthrough</span>

> When a component renders with a single element as its root, fallthrough attributes are automatically added to the root element

When I use a component and directly add a class, id or style attribute to the component itself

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

The end result: we will find that we did not define props to receive this attribute, yet the child component can still use it normally.

> If a child component's root element already has a `class` or `style` attribute, it will be merged with the value inherited from the parent component

> The same rule also applies to `v-on` event listeners:

> Disabling fallthrough

```vue
<script setup>
defineOptions({
  inheritAttrs: false,
});
// ...setup 逻辑
</script>
```

## <span style="color: pink;">Fallthrough with Multiple Root Nodes</span>

```vue
<template>
  <div>我是一个子组件</div>
  <div v-bind="$attrs">我也是一个子组件</div>
</template>
```

## <span style="color: pink;">Accessing Fallthrough Attributes in JavaScript</span>

```vue
<script setup>
import { useAttrs } from "vue";

const attrs = useAttrs();
</script>
```

If `<script setup>` is not used, `attrs` is exposed as a property of the `setup()` context object:

```javascript
export default {
  setup(props, ctx) {
    // 透传 attribute 被暴露为 ctx.attrs
    console.log(ctx.attrs);
  },
};
```

==Note: for components with multiple root nodes, Vue 3 does not support passing all attributes passed in from the parent component to all root nodes by default. If you insist on supporting it, you need to implement it with the attrs property==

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

# <span style="color: #1f2937;">14. Dynamic Components</span>

1. **The `<component>` tag**: `<component>` is a built-in component that uses the `:is` attribute to decide which component to render.
2. **The `:is` attribute**: `:is` can be bound to a local component, a global component, or a string with the component's name. As the value of `:is` changes, Vue dynamically loads and unloads different components in the same place.

**Basic usage**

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

`<keep-alive>` is a built-in component used to cache component instances instead of destroying them. This is very useful when switching components, especially in scenarios where the component's state needs to be preserved or repeated rendering overhead needs to be avoided. Using `<keep-alive>` can preserve a component's state or avoid re-running initialization operations.

```vue
<!-- 非活跃的组件将会被缓存！ -->
<KeepAlive>
  <component :is="activeComponent" />
</KeepAlive>
```

About the include and exclude keywords

- **`include`**: a string or regular expression that defines which components should be cached. If `include` is set, only components whose names match will be cached.
- **`exclude`**: a string or regular expression that defines which components should not be cached. If `exclude` is set, components whose names match will not be cached.

It matches against the component's name option, so if a component wants to be conditionally cached by KeepAlive, it must explicitly declare a name option.

Example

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

> **Using regular expressions**

If there are many components, you can use regular expressions to simplify the use of these properties. For example, if you want to cache all components whose names end with `Profile`, you can use:

```vue
<keep-alive :include="/.*Profile$/">
    <component :is="currentComponent" />
</keep-alive>
```

> **Lifecycle of cached instances**

When a component instance is removed from the DOM but is still part of the component tree because it is cached by `<KeepAlive>`, it becomes **inactive** rather than being unmounted. When a component instance is inserted into the DOM as part of the cached tree, it is **activated** again.

A component that persists can register the lifecycle hooks of these two states via [`onActivated()`](https://cn.vuejs.org/api/composition-api-lifecycle.html#onactivated) and [`onDeactivated()`](https://cn.vuejs.org/api/composition-api-lifecycle.html#ondeactivated):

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

Please note:

- `onActivated` is also called when the component is mounted, and `onDeactivated` is also called when the component is unmounted.

# <span style="color: #1f2937;">16. Custom Directives</span>

In `<script setup>`, any camelCase-named variable starting with `v` can be used as a custom directive.

**A simple custom directive example: the directive's job is to automatically focus an element using JavaScript**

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

> About registering custom directives

### <span style="color: #475569;">1. Global registration</span>

```js
import { createApp } from "vue";
import App from "./App.vue";
import { AutoFocus } from "./directives/AutoFocus";

const app = createApp(App);

// 全局注册自定义指令
app.directive("auto-focus", AutoFocus);

app.mount("#app");
```

### <span style="color: #475569;">2. Registration inside a component</span>

```js
// 在某个 Vue 组件内
import { AutoFocus } from "../directives/AutoFocus";

export default {
  directives: {
    AutoFocus,
  },
};
```

Without using `<script setup>`, custom directives need to be registered through the `directives` option:

```vue
export default { setup() { /*...*/ }, directives: { // 在模板中启用 v-focus
focus: { /* ... */ } } }
```

### <span style="color: #475569;">3. Directive hooks</span>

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

### <span style="color: #475569;">4. Hook arguments[](https://cn.vuejs.org/guide/reusability/custom-directives.html#hook-arguments)</span>

Directive hooks receive the following kinds of arguments:

- `el`: the element the directive is bound to. This can be used to manipulate the DOM directly.
- `binding`: an object containing the following properties.
  - `value`: the value passed to the directive. For example, in `v-my-directive="1 + 1"`, the value is `2`.
  - `oldValue`: the previous value, only available in `beforeUpdate` and `updated`. It is available whether or not the value has changed.
  - `arg`: the argument passed to the directive (if any). For example, in `v-my-directive:foo`, the argument is `"foo"`.
  - `modifiers`: an object containing modifiers (if any). For example, in `v-my-directive.foo.bar`, the modifier object is `{ foo: true, bar: true }`.
  - `instance`: the component instance using this directive.
  - `dir`: the directive's definition object.
- `vnode`: the underlying VNode representing the bound element.
- `prevVnode`: the VNode representing the element the directive was bound to in the previous render. Only available in the `beforeUpdate` and `updated` hooks.

> Example of using a custom directive to control showing and hiding an element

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

# <span style="color: #1f2937;">17. Single-File Components `<script setup>`</span>

> Add the setup attribute to the `<script>` block, and the code inside will be compiled into the content of the component's setup() function

When `<script setup>` is used, any top-level bindings declared in `<script setup>` (including variables, function declarations, and content imported by import) can be used directly in the template:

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

## <span style="color: pink;">1. No Need to Return Properties and Methods</span>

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

## <span style="color: pink;">2. Automatic Registration of Child Components</span>

Values in the `<script setup>` scope can also be used directly as tag names of custom components:

```vue
<script setup>
import MyComponent from './MyComponent.vue'
</script>

<template>
  <MyComponent />
</template>
```

## <span style="color: pink;">3. Dynamic Components</span>

> Because components are referenced through variables rather than registered by string component names,
>
> to use dynamic components in `<script setup>` you should bind with a dynamic :is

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

## <span style="color: pink;">4. Custom Directives</span>

Local custom directives do not need to be registered explicitly in `<script setup>`, but they must follow the naming convention of `vNameOfDirective`:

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

The attribute fallthrough discussed earlier can be obtained using useAttrs

```javascript
<script setup>import {useAttrs} from 'vue' const attrs = useAttrs()</script>
```

## <span style="color: pink;">6.defineProps</span>

- `defineProps` and `defineEmits` are both **compiler macros** that can only be used inside `<script setup>`. They do not need to be imported and are compiled away along with the `<script setup>` processing.

`defineProps` accepts the same value as the `props` option,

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

The `type` in the validation options can be the following native constructors:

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

> **Supplementary background: getting a component object with ref**
>
> In Vue3, accessing element nodes through ref is a bit different from Vue2. In Vue3 we do not have this, so of course we do not have this.$refs either. To get a ref, we can only declare a variable.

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

In the code above we also added a ref attribute to the div element; to get this element we declared a variable hello with the same name as the ref attribute, and then we obtained that div element through hello.value.

**Notes:**

- The variable name must be the same as the name of the attribute named by ref.
- Get the DOM element through hello.value.
- hello.value can only be obtained after the DOM has finished rendering, otherwise it is null.

Previously, this is how our parent component called a child component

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

> But when the child component uses `<script setup>`, calling it directly from the parent component reports that the method is undefined. The official docs say: components using `<script setup>` are closed by default, that is, the public instance of the component obtained through a template ref or the $parent chain will not expose any bindings declared in `<script setup>`. Therefore, the parent component cannot directly access the child component's methods. The child component has to expose them manually.

At this point we only need to make the following changes in the child component and the parent component can call it normally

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

> `defineModel` is a macro, so there is no need to `import` it from vue; just use it directly. This macro can be used to declare a two-way binding prop, used through the parent component's `v-model`.

https://www.cnblogs.com/heavenYJJ/p/18006048

We know that v-model is for forms and cannot be used directly on components. If we want to encapsulate it so that a component can use v-model, we usually do this

When `v-model` is used on a custom component, Vue automatically maps it to the following two aspects:

1. **Prop name**: by default, the prop name bound by `v-model` is `modelValue`.
2. **Event name**: by default, the event name bound by `v-model` is `update:modelValue`.

Therefore, `v-model` automatically binds to the prop named `modelValue` and listens to the event named `update:modelValue`, achieving two-way binding.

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

With defineModel we can directly modify the child component's code

```vue
<template>
  <input v-model="model" />
</template>

<script setup>
const model = defineModel();
</script>
```

> The return value of `defineModel` is a `ref`; we can modify the value of the `model` variable in the child component, and the value of the `inputValue` variable in the parent component will be updated in sync, thus achieving two-way binding.

defineModel essentially defines a ref variable called model and the props modelValue inside the child component, and watches modelValue in props. When the value of modelValue in props changes, the value of the model variable is updated in sync. And when the value of the model variable is changed inside the child component, an update:modelValue event is emitted; when the parent component receives this event it updates the corresponding variable value in the parent component.

> So since defineModel defines a property, can this property be configured like props?

```js
const model = defineModel({ type: String, default: "20" }); //也是可以的，和props的类型规定是一样的
```

> And what if there are multiple two-way bindings?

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

> In vue3, defineComponent is newly added. It does not implement any logic; it only wraps the setup function and returns an options object. Its existence is entirely to give the whole object passed in the corresponding type — it exists purely to serve TypeScript, giving components correct parameter type inference under TypeScript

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

# <span style="color: #1f2937;">18.Teleport (the teleport component)</span>

> `<Teleport>` is a built-in component that can "teleport" part of a component's internal template to a position outside the component's DOM structure.

Simplest usage

```vue
<template>
  <div>hello</div>
  <teleport to="body">
    <div class="modal">我是一个弹窗</div>
  </teleport>
</template>
```

Inspecting the elements reveals that our modal was added under body rather than under app

```vue
<!--可以用其他的css选择器-->
<teleport to="#some-id" />
<teleport to=".some-class" />
<teleport to="[data-teleport]" />
```

# <span style="color: #1f2937;">19. Cross-Origin Issues</span>

In Vite, you can set up a proxy by modifying the Vite config file `vite.config.js` (or `vite.config.ts` if you use TypeScript). The specific steps are:

1. **Open or create the `vite.config.js` file**

2. **Add the proxy settings in the config file**

   The proxy settings are usually defined under the `server.proxy` option. For example, if your front-end app tries to access resources under the `/api` path while the actual back-end service is deployed at `http://localhost:8080`, you can set up the proxy like this:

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

   In this config, `changeOrigin: true` changes the origin of the proxy request, and the `rewrite` config option is used to modify the path actually sent to the back end, here removing the `/api` part of the path.

# <span style="color: #1f2937;">17.vue2 vs vue3</span>

1.vue3 components can contain multiple root nodes, while vue2 can only contain one root node

2.vue3's Composition API adds the `<script setup>` syntax sugar

3.vue3 adds the teleport component

4.vue3 supports multiple root nodes

## <span style="color: pink;">Breaking Changes</span>

1.When v-if and v-for are applied to the same element, `v-if` has a higher priority than `v-for`.

2.In 2.x, the `render` function automatically receives the `h` function; in 3.x, the `h` function is now imported globally instead of being passed automatically as an argument

3.Using numbers (that is, key codes) as `v-on` modifiers is no longer supported

# <span style="color: #1f2937;">18.Vue-Router</span>

Official Chinese documentation for routing

https://router.vuejs.org/zh/

Installation

> npm install vue-router@4

## <span style="color: pink;">1. Creating a Router</span>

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

- `"history"`: `createWebHistory()` ==HTML5 mode (recommended)==

- `"hash"`: `createWebHashHistory()`

It uses a hash character (`#`) before the actual URL that is passed internally. Because this part of the URL is never sent to the server, it does not require any special handling at the server level. However, **it does have a negative impact on SEO**. If you are worried about this, you can use HTML5 mode

==main.js==

> Register the router plugin

```js
import router from "./router/index";
createApp(App).use(router).mount("#app");
//或者下面这个写法也可以
const app = createApp(App);
app.use(router);
app.mount("#app");
```

Like most Vue plugins, `use()` needs to be called before `mount()`.

If you are curious what this plugin does, its responsibilities include:

1. [Globally register](https://cn.vuejs.org/guide/components/registration.html#global-registration) the `RouterView` and `RouterLink` components.
2. Add the global `$router` and `$route` properties.
3. Enable the `useRouter()` and `useRoute()` composables.
4. Trigger the router to resolve the initial route.

If the error shown in the figure appears

==Solution==

> Fix:
>
> Turn off JavaScript validation and add the following JSON code to the settings.json file in VSCode:
>
> (On MAC, search for settings.json with command + P, or in [vscode](https://link.zhihu.com/?target=https%3A//so.csdn.net/so/search%3Fq%3Dvscode%26spm%3D1001.2101.3001.7020) press Crtl+shift+P and type setting.json)
>
> Entering `"javascript.validate.enable": false` in the code solves it

## <span style="color: pink;">2.router-view and router-link</span>

> The RouterView and RouterLink components are both registered globally, so they do not need to be imported into component templates. But you can also import them locally, for example import { RouterLink } from 'vue-router'.
>
> In templates, component names can be in PascalCase style or kebab-case style. Vue's template compiler supports both formats, so <RouterView> and <router-view> are usually equivalent. In that case you should follow the convention used in your own project.

> About using router-link

The basic usage of `<RouterLink>` is relatively simple; here are a few examples and explanations:

1. **Link to a path**: use the `to` attribute directly to specify the route path to navigate to.

   ```plain
   <RouterLink to="/about">About Us</RouterLink>Copy
   ```

2. **Using a route name**: if you use named routes in your route configuration, you can specify the route's `name` by passing an object to the `to` attribute.

   ```plain
   <RouterLink :to="{ name: 'user', params: { userId: 123 }}">User Profile</RouterLink>Copy
   ```

   Here `name` corresponds to the route name in the route configuration, and `params` corresponds to the route parameters.

3. **Links with query parameters**: add a `query` property to the object in the `to` attribute to specify the URL's query parameters.

   ```plain
   <RouterLink :to="{ name: 'search', query: { keyword: 'vue' }}">Search</RouterLink>Copy
   ```

   The link above generates a URL such as `/search?keyword=vue`.

## <span style="color: pink;">3. Dynamic Routes</span>

Multiple paths matching the same route view

$route represents the current route object:

You can also add multiple dynamic routes

⚠️==Note==

With two different dynamic routes, when switching between dynamic paths the same component instance will be reused. Because both routes render the same component, this also means the component's lifecycle hooks will not be called

To respond to changes in parameters within the same component, you can simply watch any property on the $route object — in this case, $route.params:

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

Using the component's onUpdated hook can also detect changes in the dynamic route part, but it is not recommended

`onUpdated` is better suited to responding to DOM updates caused by data changes inside the component, rather than detecting route changes. To effectively listen to dynamic route changes, you should use the relevant APIs provided by Vue Router,

## <span style="color: pink;">4. Programmatic Navigation</span>

We can navigate with the router-link tag, but often navigation is not done by clicking a tag — for example, navigating after a successful login. That is not a click but the callback of some event;

**Because we do not have access to this inside setup, we cannot directly access this.$router or this.$route. Instead, we use the useRouter and useRoute functions:**

> Get the router object by calling useRouter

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

> Replace the current location

Its effect is similar to `router.push`, the only difference being that it does not add a new record to history when navigating, just as its name suggests — it replaces the current entry.

| Declarative                       | Programmatic          |
| :-------------------------------- | :-------------------- |
| `<router-link :to="..." replace>` | `router.replace(...)` |

You can also simply add a `replace: true` property to the `to` argument passed to `router.push`:

```js
router.push({ path: "/home", replace: true });
// 相当于
router.replace({ path: "/home" });
```

## <span style="color: pink;">5. Nested Routes</span>

If there is also routing inside a component, then a router-view needs to be defined inside that component as well

The corresponding route configuration entry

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

⚠️: the child route's path does not take a leading slash; by default it is stacked on top of the parent route

Anything starting with a slash is treated as a root path by default; if your child route path is written as /profile, then by default it is no longer stacked on top of the parent route

## <span style="color: pink;">6. Named Views</span>

Just refer to the official example

## <span style="color: pink;">7. Redirects and Aliases</span>

> Redirect

Redirects are also done through the `routes` configuration; the example below redirects from `/home` to `/`:

```plain
const routes = [{ path: '/home', redirect: '/' }]
```

The redirect target can also be a named route:

```plain
const routes = [{ path: '/home', redirect: { name: 'homepage' } }]


```

When writing `redirect` you can omit the `component` configuration, because it is never accessed directly, so there is no component to render. The only exception is [nested routes](https://router.vuejs.org/zh/guide/essentials/nested-routes.html): if a route record has both `children` and `redirect` properties, it should also have a `component` property.

> Alias

```js
const routes = [{ path: "/", component: Homepage, alias: "/home" }];
```

## <span style="color: pink;">8. Passing Parameters in Routes</span>

When `props` is set to `true`, `route.params` will be set as the component's props.

The URL `/search?q=vue` will pass `{query: 'vue'}` as props to the `SearchUser` component.

For routes with named views, you must define a `props` configuration for each named view:

```js
const routes = [
  {
    path: "/user/:id",
    components: { default: User, sidebar: Sidebar },
    props: { default: true, sidebar: false },
  },
];
```

## <span style="color: pink;">9. Wildcards</span>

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
  // return false to cancel the navigation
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
    // route definitions...
  ],
});

router.beforeEach(async (to, from) => {
  if (
    // check whether the user is logged in
    !isAuthenticated &&
    // ❗️ avoid infinite redirects
    to.name !== "Login"
  ) {
    // redirect the user to the login page
    return { name: "Login" };
  }
});
```

> 全局解析守卫

这个守卫在所有组件内守卫和异步路由组件被解析后执行，但是在导航被确认之前运行。这意味着所有的异步操作（比如数据获取或异步组件解析）都已完成。``

```js
import { createRouter, createWebHistory } from "vue-router";

const routes = [
  /* your route objects */
];
const router = createRouter({
  history: createWebHistory(),
  routes,
});

router.beforeResolve(async (to, from) => {
  // you can add your logic here
  // for example, check user permissions, or reconfirm that everything is loaded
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
    // called before the route that renders this component is confirmed
    // cannot access the component instance `this`!
    // because when the guard runs, the component instance has not been created yet!
  },
  beforeRouteUpdate(to, from) {
    // called when the current route changes but this component is reused
    // for example, for a path with dynamic parameters `/users/:id`, when navigating between `/users/1` and `/users/2`,
    // because the same `UserDetails` component is rendered, the component instance is reused. And this hook is called in this case.
    // because when this happens the component has already been mounted, the navigation guard can access the component instance `this`
  },
  beforeRouteLeave(to, from) {
    // called when navigating away from the route that renders this component
    // like `beforeRouteUpdate`, it can access the component instance `this`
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
    <h1 @click="go">I am about</h1>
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
  console.log("updated", to, from);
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
// create the pinia instance
const pinia = createPinia();
// mount it on the root instance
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
// 1. define the store
export const useStore = defineStore("main", {
  // the first argument is the unique id of the store in the application,
  state: () => {
    //// an arrow function with full type inference is recommended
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

  return { count, doubleCount, increment }; // just like setup in a component, the return value must be written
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
// `name` and `doubleCount` are reactive refs
// properties added through plugins will also be extracted as refs
// and all actions or non-reactive (neither ref nor reactive) properties are skipped
const { name, doubleCount } = storeToRefs(store);
// increment, being an action, can be destructured directly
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
  <button @click="reset">Reset</button>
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
  <button @click="reset">Reset</button>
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
// 1. define the store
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
      // note that it cannot be defined with an arrow function,
      this.num++;
      this.obj.name = "小强";
      /*this.$patch((state)=>{
                state.num++;
                state.obj.name="小红555"
              })
              this also works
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
  <button @click="reset">Reset</button>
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
 // access
  console.log(store.double)
```

如果要访问其他 getters

```js
 getters: {
    // the return type is automatically inferred as number
    doubleCount(state) {
      return state.counter * 2
    },
    // the return type must be explicitly specified
    doublePlusOne(): number {
      return this.doubleCount  * 2 + 1
    },
  },
```
