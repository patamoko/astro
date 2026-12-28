---
title: TypeScript 학습 노트
link: typescript-comprehensive-guide
sticky: true
catalog: true
lang: ko
date: 2026-06-12 15:30:00
description: 발전 역사와 기본 문법부터 제네릭, 조건부 타입, infer 같은 고급 타입까지 아우르는 종합적인 TypeScript 강의 노트입니다.
tags:
  - 프런트엔드
  - TypeScript
  - 노트
categories:
  - 노트
  - 프런트엔드
  - TypeScript
---


## 1. <span style="color: #1f2937;">TypeScript 알아보기</span>

### 1. <span style="color: pink;">발전사</span>

<span style="color: #4CAF50;">TypeScript는 JavaScript의 상위 집합입니다</span>. ECMAScript 6 표준(ES6 튜토리얼)을 지원합니다. 

TypeScript는 마이크로소프트가 개발한 자유 오픈소스 프로그래밍 언어입니다. 

TypeScript의 설계 목표는 대규모 애플리케이션 개발이며, 순수 JavaScript로 컴파일할 수 있고 컴파일된 JavaScript는 모든 브라우저에서 실행할 수 있습니다 

중국어 공식 사이트: https://ts.nodejs.cn/ 

2013년, 마이크로소프트의 Visual Studio 2013이 TypeScript 언어를 내장 지원하기 시작했습니다. 

2014년, TypeScript 1.0 버전이 출시되었습니다. 같은 해에 코드 저장소가 GitHub로 이전되었습니다. 

2016년, TypeScript 2.0 버전이 출시되었고 많은 중요한 문법 기능이 도입되었습니다. 

2018년, TypeScript 3.0 버전이 출시되었습니다. 

2020년, TypeScript 4.0 버전이 출시되었습니다. 

2023년, TypeScript 5.0 버전이 출시되었습니다. 

### 1. <span style="color: pink;">JavaScript는 <span style="color: #FF9800;">**동적 타입**</span>, <span style="color: #FF9800;">**약타입**</span> 언어</span>

<span style="color: #FF9800;">**동적 타입**</span>은 런타임에야 타입 검사를 수행하는 것을 말하며, 이런 언어의 타입 오류는 대개 런타임 오류로 이어집니다. JavaScript는 인터프리터 언어로 컴파일 단계가 없기 때문에 <span style="color: #FF9800;">**동적 타입**</span>이며, 다음 코드는 런타임에야 오류가 발생합니다: 

### 2. <span style="color: pink;">TypeScript는 <span style="color: #FF9800;">**정적 타입**</span></span>

<span style="color: #FF9800;">**정적 타입**</span>은 컴파일 단계에서 각 변수의 타입을 확정할 수 있는 것을 말하며, 이런 언어의 타입 오류는 대개 문법 오류로 이어집니다. TypeScript는 실행 전에 먼저 JavaScript로 컴파일해야 하고 컴파일 단계에서 타입 검사를 수행하므로 TypeScript는 <span style="color: #FF9800;">**정적 타입**</span>입니다 

### 3. <span style="color: pink;">설치</span>

```bash
npm install -g typescript 
```

JavaScript의 실행 환경(브라우저와 Node.js)은 TypeScript 코드를 인식하지 못합니다. 따라서 TypeScript 프로젝트가 실행되려면 반드시 먼저 JavaScript 코드로 변환해야 하는데, 이 코드 변환 과정을 "컴파일"이라고 하며, TypeScript 공식에서 제공하는 컴파일러를 tsc라고 하고 TypeScript 스크립트를 JavaScript 스크립트로 컴파일할 수 있습니다 

설치가 완료되면 설치가 성공했는지 확인해 봅니다 

```typescript
$ tsc -v
Version 5.1.6 
```

## 2. <span style="color: #1f2937;">TS 사용하기</span>

일반적으로 .ts를 TypeScript 코드 파일의 확장자로 사용합니다. 

그런 다음 다음 명령을 실행하여 TypeScript를 JavaScript 코드로 변환합니다: 

```typescript
tsc app.ts
//
tsc app.ts -w //不需要每次重复执行编译命令 
```

실행 과정은 다음과 같습니다 

![](/img/notes/4253077211849b4f8a43ae582157de3fdd8a478a432538e4a343a755be081d6a.jpg)

## 3. <span style="color: #1f2937;"><span style="color: #FF9800;">**원시 데이터 타입**</span></span>

1.<span style="color: #FF9800;">**원시 데이터 타입**</span>: boolean number string undefined null symbol 

2.객체 타입: 객체(object), 배열(Array), 튜플(Tuple), 열거형(enum), 함수(function) 

3.기타 타입: any, never unknown void 값 타입 

typescript는 변수를 선언할 때 값의 타입을 선언하도록 요구합니다. 다음과 같습니다 

`let 변수명: 타입 = 데이터`

:::tip
주의하세요, 위의 모든 타입 이름은 **소문자**이며, 첫 글자가 대문자인 Number, String, Boolean 등은 JavaScript 언어에서 모두 내장 객체이지 타입 이름이 아닙니다.
:::

<span style="color: #FF9800;">**원시 데이터 타입**</span>의 선언 방식 예시 

```typescript
//string
let a:string="hello"
let b:string
var c:string="aa"
const d:string="bb"
//number
let n:number=123
//boolean
let boo:boolean=true
//undefined
let u:undefined=undefined
//null
let nu:null=null
//symbol
let s:symbol=Symbol() 
```

## 4. <span style="color: #1f2937;">기타 타입</span>

### 1. <span style="color: pink;">any 타입</span>

:::warning
any는 임의의 타입을 의미하며 임의로 값을 할당할 수 있습니다. 변수의 타입을 `any`로 설정하면 그 변수에 대한 **타입 검사를 해제**한 것과 같습니다. 변수를 선언할 때 타입을 설정하지 않으면 사실 그것도 `any` 타입입니다.

> **개발 중에는 `any` 사용을 권장하지 않습니다. 타입 보호를 잃게 됩니다.**
:::
 
### 2. <span style="color: pink;">unknown 타입</span>

:::info
`unknown`은 `any`에 비해 **안전**합니다 — 반드시 타입 좁히기를 통해야만 사용할 수 있습니다.
:::

unknown을 정상적으로 사용하려면 반드시 해당 연산이 합법적임을 보장해야 합니다 

```typescript
let a:unknown=5;
if(typeof(a)=="number") {
    console.log(a*2)
} else if(typeof(a)=="string") {
    a.substring(1)
} 
```

### 3. <span style="color: pink;">never 타입</span>

never는 절대 반환값이 없는 타입을 나타냅니다. 예를 들어 예외를 던지거나 무한 루프라면 그 함수는 영원히 실행이 끝나지 않으므로 반환값이 있을 수 없습니다 

### 4. <span style="color: pink;">값 타입</span>

TypeScript는 단일 값도 하나의 타입이라고 규정하며, 이를 "값 타입"이라고 합니다. 

```typescript
let a:123=123
let b:"hello"="hello" 
```

## 5. <span style="color: #1f2937;">tsconfig.json 파일에 대하여</span>

tsconfig.json 파일은 TypeScript 프로젝트의 설정 파일입니다. tsconfig.json 파일을 통해 컴파일러 옵션을 지정하여 TypeScript 컴파일 동작을 사용자 정의할 수 있습니다. 

프로젝트의 루트 디렉터리에 둡니다 

tsconfig.json 파일은 주로 tsc 컴파일러가 사용합니다 

아래 명령을 실행하여 tsconfig.json 파일을 생성합니다 

```typescript
tsc --init 
```

다음은 일반적인 설정입니다:

`compilerOptions`(컴파일러 옵션)는 `tsconfig.json`에서 가장 흔한 설정 항목입니다:

| 옵션 | 설명 |
|------|------|
| `target` | 컴파일 후의 ECMAScript 버전 |
| `module` | 모듈 시스템(CommonJS, ES2015 등) |
| `outDir` | 컴파일된 JS 파일 출력 디렉터리 |
| `sourceMap` | 소스 맵 파일 생성 여부 |
| `strict` | 엄격 모드 사용 여부 |
| `include` / `exclude` | 포함/제외할 파일 |
| `baseUrl` / `paths` | 모듈 해석과 경로 별칭 |
| `references` | 다른 TypeScript 프로젝트 참조 |
| `files` | 컴파일할 파일 목록 수동 지정 |

## 6. <span style="color: #1f2937;">배열과 튜플</span>

### 1. <span style="color: pink;">배열</span>

ts에서는 배열의 모든 멤버 타입이 같아야 하며, 개수는 확정되지 않아도 됩니다 

배열의 선언 문법: 

`let arr:타입[] = []`

또는 

`let arr: Array<타입> = []`  // 이 표기법은 본질적으로 <span style="color: #FF9800;">**제네릭**</span>에 속합니다

사용 예시 

```typescript
//声明直接赋值
let arr:string[]=["a","b"] 

//先声明再赋值 

let arr2:number[] 

let arr3:boolean[] 

arr2=[1,2,3] 

//后续添加的元素也必须符合数组的类型 
arr.push("8") 

//⼆维数组 
let arr4:string[][]=[["a","b"],["e","f"]] 

//对象数组 

let arr:{name:string,age:number}[]=[{name:"aa",age:18},{name:"bb",age:17}] 

//函数数组 

let arr: (()=>number)[]=[function(){return 123},function(){return 443}] 

//定义包含多个数据类型的数组 

let arr:(string|number|(()=>void))[]=["hh",123] 
```

### 2. <span style="color: pink;">튜플</span>

튜플은 서로 다른 타입의 요소를 포함할 수 있으며, 각 요소는 미리 정의된 위치를 가집니다. 각 요소마다 타입을 규정해야 합니다 

`let arr: [타입1, 타입2] = [데이터1, 데이터2]`

```typescript
let arr:[string, number, boolean] = ["A", 123, true]
//先声明再赋值
let arr2:[boolean, string]

arr2[0] = true;
arr2[1] = "123"

//如果后续通过任何方法向数组添加数据，也可以，后添加的数据是前面每个数据的<span style="color: #FF9800;">**联合类型**</span>
arr2.push("123") 
```

## 7. <span style="color: #1f2937;">객체</span>

객체의 경우 객체 전체의 타입을 제한하는 것이 아니라 객체의 각 속성 타입을 제한해야 합니다 

기본 문법 

```typescript
let obj: {name:string, age:number} = {name:"小明", age:18} 
```

예시 

```typescript
let a:{age:number,name:string}={name:"张三",age:18}
//先声明再赋值
let a2:{salary:number,address:string}
a2={salary:3500,address:"北京"}
//添加属性
a2.salary=4500 
```

### 1. <span style="color: pink;">선택적 속성</span>

속성명 뒤에 물음표를 붙이면 해당 속성이 있어도 되고 없어도 됨을 의미하며, 하나의 객체에는 임의로 여러 개의 선택적 속성이 있을 수 있습니다 

```typescript
let a:{name:string,age?:number}
a={name:"hello"} //正常执行，因为age可以不给 
```

### 2. <span style="color: pink;">임의 속성</span>

만약 하나의 객체가 반드시 a 속성을 가져야 하고 나머지 속성은 있어도 없어도 된다면 

```typescript
let a: {name:string,[propName:string]:any}
//propName代表属性名，肯定是字符串，propName只是形参，可以换成别的名字 任意属性只有一个没有多个，它代表了其他的所有属性
//任意属性的类型一定是其他类型（包含可选属性）的父类
a = {name:"张三",age:18,salary:3500} 
```

연습 

```typescript
let obj: {
    name:string,
    like:string[],
    pet:{name:string,age:number},
    [propName:string]:any
}

obj = {
    name:"张三",
    like:["唱歌","睡觉","打游戏"],
    pet:{name:"旺财",age:2},
    girlfriend:{name:"刘亦菲",
    age:18}
}

let obj: {
    run:(height:number)=>void
}

obj = {
    run:function(height:number){
    console.log("i can run")
    }
} 
```

### 3. <span style="color: pink;">읽기 전용 속성</span>

객체 속성 앞에 readonly를 붙이면 해당 속성은 접근만 가능하고 수정할 수 없음을 의미하며, 하나의 객체에는 임의로 여러 개의 읽기 전용 속성이 있을 수 있습니다 

```typescript
let obj: {readonly name:string,age:number}
obj = {name:"小红",age:18}
obj.age = 20; // 正确
obj.name="哈哈" // 错误，因为是只读的 
```

## 4. <span style="color: #1f2937;">내장 객체에 대하여</span>

```typescript
let b: Boolean = new Boolean(1);
let e: Error = new Error('Error occurred');
let d: Date = new Date();
let r: RegExp = /[a-z]/;
let body: HTMLElement = document.body;
let allDiv: NodeList = document.querySelectorAll('div'); 
```

## 8. <span style="color: #1f2937;">함수</span>

### 1. <span style="color: pink;">기본 사용</span>

함수의 타입 선언은 함수를 선언할 때 매개변수의 타입과 반환값의 타입을 제시해야 합니다. 

```typescript
function fn(m:number,n:string):string{
    return n+m
} 
```

반환값이 없으면 void 타입입니다 

```typescript
function fn(m:number, n:string):void {
    console.log(m+n)
} 
```

변수 할당 형식으로 함수 선언하기 

```typescript
let fn=function(m:number,n:string):void{console.log(m+n)}
//换成箭头函数的写法
let fn=(m:number,n:string):void=>{console.log(m+n)} 
```

함수 타입 따로 정의하기 

```typescript
let 变量名:(参数1: 类型, )=>返回值类型
let fn3:(a:number)=>number

// fn3=()=>{
    // console.log(123)
    // }
fn3=function(a:number):number{
    return 123
} 
```

사실 위 코드는 등호 오른쪽의 익명 함수에만 타입 정의를 했고, 등호 왼쪽의 fn은 할당 연산을 통해 <span style="color: #FF9800;">**타입 추론**</span>으로 추론된 것입니다. 만약 fn에 직접 타입을 추가해야 한다면 다음과 같아야 합니다: 

```typescript
let fn:(m:number,n:string)=>void=(m:number,n:string):void=>{console.log(m+n)} 
```

:::tip
**업무에서 함수를 선언할 때는 `function` 키워드로 선언하는 방식을 더 권장합니다.**
:::
 
### 2. <span style="color: pink;">선택적 매개변수</span>

어떤 매개변수가 선택적이라면 매개변수 뒤에 물음표를 붙여야 합니다 

하나의 함수에는 여러 개의 선택적 매개변수가 있을 수 있습니다 

주의할 점은 선택적 매개변수는 반드시 필수 매개변수 뒤에 와야 한다는 것입니다. 다시 말해 선택적 매개변수 뒤에는 필수 매개변수가 올 수 없습니다: 

```typescript
function fn(m:number, n?:string):void {
    console.log(m+n)
}
fn(8) 
```

### 3. <span style="color: pink;">매개변수 생략</span>

함수의 실제 매개변수 개수는 타입에서 지정한 매개변수 개수보다 적어도 되지만 많아서는 안 됩니다. 즉 TypeScript는 매개변수 생략을 허용합니다. 

```typescript
let fn:(a:number, b:number) => number;
fn = (a:number) => a; // 正确
fn = (a:number, b:number, c:number) => a; // 错误 
```

이는 JavaScript 함수가 선언될 때 종종 불필요한 매개변수가 있고 실제 사용 시 일부 매개변수만 전달할 수 있기 때문입니다. 

예를 들어 배열의 forEach() 메서드의 매개변수는 함수이며, 이 함수는 기본적으로 세 개의 매개변수 (item, index, array) => void를 가지지만 실제로는 종종 첫 번째 매개변수만 사용합니다 (item) => void. 

따라서 TypeScript는 함수에 전달되는 매개변수가 부족한 것을 허용합니다. 

### 4. <span style="color: pink;">rest 매개변수</span>

rest 매개변수는 함수의 나머지 모든 매개변수를 나타내며, 배열(나머지 매개변수 타입이 같음)일 수도 있고 튜플(나머지 매개변수 타입이 다름)일 수도 있습니다. 

```typescript
// rest 参数为数组
function joinNumbers(...nums:number[]) {
    // ...
}
// rest 参数为元组
function f(...args:[boolean, number]) {
    // ...
} 
```

## 9. <span style="color: #1f2937;"><span style="color: #FF9800;">**유니온 타입**</span></span>

<span style="color: #FF9800;">**유니온 타입**</span>(Union Types)은 값이 여러 타입 중 하나일 수 있음을 나타냅니다. 

```typescript
//<span style="color: #FF9800;">**联合类型**</span>使用 | 分隔每个类型。
var val:string|number |string[] | ()=>number
val = 12 //ok
val = "hello" //ok 
```

그래서 앞에서 서로 다른 데이터를 저장하는 배열을 정의할 때도 <span style="color: #FF9800;">**유니온 타입**</span>을 사용할 수 있습니다 

```typescript
const arr: (number | string)[ ] = [1, "string", 2]; 
```

특별히, <span style="color: #FF9800;">**유니온 타입**</span>의 속성이나 메서드에 접근한다면: 

TypeScript가 <span style="color: #FF9800;">**유니온 타입**</span> 변수가 정확히 어떤 타입인지 확정하지 못할 때 

우리는 이 <span style="color: #FF9800;">**유니온 타입**</span>의 모든 타입에 공통으로 존재하는 속성이나 메서드에만 접근할 수 있습니다: 

```typescript
function getLength(something: string | number): number {
    return something.length;
}

// index.ts(2,22): error TS2339: Property 'length' does not exist on type 'string | number'.
// Property 'length' does not exist on type 'number' 
```

string과 number의 공통 속성에 접근하는 것은 문제없습니다 

```typescript
function getString(something: string | number): string {
    return something.toString();
} 
```

<span style="color: #FF9800;">**유니온 타입**</span>의 표기법 

```typescript
let a:string|number|string[]| {name:string,age:number} | ( )=>string);
a="hello";
a=123;
a=["a","b","c"]
a={name:"张三",age:18}
a=function(){
return "hello"
} 
```

## 10. <span style="color: #1f2937;"><span style="color: #FF9800;">**타입 별칭**</span></span>

TypeScript에서 <span style="color: #FF9800;">**타입 별칭**</span>은 기존 타입에 새로운 이름을 붙이는 것입니다. 코드의 가독성과 유지보수성을 높이고 중복 타입 정의를 줄이는 데 사용할 수 있습니다. 

가장 기본적인 사용 방식 

```typescript
type MyString = string;
let a:MyString="hello" 
```

//type 키워드는 원시값, <span style="color: #FF9800;">**유니온 타입**</span>, 튜플 및 우리가 정의한 모든 타입에 별칭을 붙일 수 있습니다 

```typescript
type Add = (x: number, y: number) => number;
let add: Add = (arg1: string, arg2: string): string => arg1 + arg2; // error 不能
将类型“(arg1: string, arg2: string) => string”分配给类型“Add”
type Directions = 'up' | 'Down' | 'Left' | 'Right'
let toWhere : Directions = 'Down' 
```

객체 배열에서 <span style="color: #FF9800;">**타입 별칭**</span> 사용하기

```typescript
const objArr: { name: string, age: Number }[] = [
{ name: "小明", age: 18 },
{ name: "小红", age: 28 },
];
//上面的案例使用<span style="color: #FF9800;">**类型别名**</span>简写
type Person = { name: string, age: Number };
const arr:Person[] = [
{ name: "小明", age: 18 },
{ name: "小红", age: 28 },
]; 
```

앞서 배운 <span style="color: #FF9800;">**유니온 타입**</span> 표기법과 결합

```typescript
type A={name:string}
type B=number
type C=A|B|"哈哈"|string
let str:C=8 
```

## 11. <span style="color: #1f2937;"><span style="color: #FF9800;">**타입 추론**</span></span>

타입을 명확히 지정하지 않으면 TypeScript는 <span style="color: #FF9800;">**타입 추론**</span>(Type Inference) 규칙에 따라 하나의 타입을 추론합니다. 

다음 코드는 타입을 지정하지 않았지만 컴파일 시 오류가 발생합니다: 

```typescript
let a=1;
a="hello" //error: Type 'string' is not assignable to type 'number'. 
```

정의할 때 값을 할당하지 않으면 이후에 값을 할당하든 하지 않든 모두 any 타입으로 추론되어 전혀 타입 검사를 받지 않습니다: 

```typescript
let a;
a="hello"; //正确
a=7; //正确 
```

함수 매개변수의 <span style="color: #FF9800;">**타입 추론**</span> 

```typescript
function fn(x,y){ //x y被推断为any console.log(x+y) } 
```

## 12. <span style="color: #1f2937;">typeof와 keyof 연산자</span>

## 1. <span style="color: #1f2937;">typeof</span>

JavaScript에서 typeof 연산자는 8가지 결과만 반환할 수 있으며 모두 문자열입니다. 

```typescript
typeof undefined; // "undefined"
typeof true; // "boolean"
typeof 1337; // "number"
typeof "foo"; // "string"
typeof {}; // "object"
typeof parseInt; // "function"
typeof Symbol(); // "symbol"
typeof 127n // "bigint" 
```

TypeScript는 typeof 연산자를 타입 연산으로 이식했으며, 피연산자는 여전히 값이지만 반환되는 것은 문자열이 아니라 그 값의 TypeScript 타입입니다. 

```typescript
const a = { x: 0 };
type T0 = typeof a; // { x: number }
type T1 = typeof a.x; // number 
```

ts의 typeof는 이미 존재하는 값에 따라 값의 타입을 얻어 코드 작성을 간소화합니다 

```typescript
const myVariable = 42;
type MyVariableType = typeof myVariable; // MyVariableType 的值为 "number" 
```

### 2. <span style="color: pink;">keyof</span>

keyof 연산자는 객체 타입을 매개변수로 받아 해당 객체의 모든 키 이름으로 구성된 <span style="color: #FF9800;">**유니온 타입**</span>을 반환합니다. 

keyof <span style="color: #FF9800;">**타입 별칭**</span> 

```typescript
keyof {} 
```

연습

```typescript
type Person={name:string,age:number}
type MyType=keyof Person //name|age
//type MyType=keyof {name:string,age:number} //name|age
let a:MyType="name" 
```

## 13. <span style="color: #1f2937;"><span style="color: #FF9800;">**매핑 타입**</span></span>

<span style="color: #FF9800;">**매핑 타입**</span>: 기존 타입을 기반으로 새 타입(객체 타입)을 생성하여 중복을 줄이고 개발 효율을 높입니다. 

<span style="color: #FF9800;">**매핑 타입**</span>은 <span style="color: #FF9800;">**타입 별칭**</span>에서만 사용할 수 있고 인터페이스에서는 사용할 수 없습니다. 

in 뒤에는 <span style="color: #FF9800;">**유니온 타입**</span>이 오며, keyof로 생성된 <span style="color: #FF9800;">**유니온 타입**</span>일 수도 있습니다 

```typescript
//基本使用
type My="a" | "b" | "c"
type MyType={{key in My:number} // {a:number,b:number,c:number}
//配合keyof使用
type Props={a:number,b:string,c:boolean}
type MyType={{key in keyof Props}:Props[key]} // {a:number,b:string,c:boolean}
//此时的key不是关键字，可以随便命名
let obj:MyType={a:123,b:"2",c:true} 
```

선택적 속성과 함께 사용

```typescript
type My="a" | "b" | "c"
type MyType={{key in My} // {a?:number, b?:number, c?:number}
let obj:MyType={a:123} 
```

읽기 전용 속성과 함께 사용

```typescript
type My="a" | "b" | "c"
type MyType={readonly [key in My]:number} // {readonly a:number, readonly b:number, readonly c:number}
let obj:MyType={a:123,b:2,c:88}
obj.a=888 // 报错 
```

## 14. <span style="color: #1f2937;">인터페이스</span>

### 1. <span style="color: pink;">기본 사용</span>

TypeScript에서 우리는 인터페이스(Interfaces)를 사용하여 객체의 타입을 정의합니다. 

이전에 객체 타입을 정의할 때는 모두 {name:string,age:number} 이런 형식이었습니다 

하지만 다른 객체도 이런 구조라면 객체마다 이 타입을 다시 선언할 수는 없으므로 인터페이스가 필요합니다 

인터페이스는 사실상 하나의 템플릿을 정의하는 것과 같으며, 이후 선언되는 객체는 모두 이 템플릿의 요구사항을 따라야 합니다 

```typescript
interface Person{
    name:string,
    age:number,
    salary:number
}
let obj:Person={name:"张三",age:18,salary:3500} 
```

인터페이스에서도 읽기 전용 속성, 선택적 속성, 임의 속성을 지원합니다 

```typescript
interface Person{
    name:string,
    age:number,
    readonly salary:number,
    like:string[],
    run?:()=>void,
    [propName:string]:string|number|string[]||( ()=>void)
} 
```

## 2. <span style="color: #1f2937;">인터페이스의 상속</span>

새로운 인터페이스를 만들어야 하는데 그 새로운 인터페이스의 일부 내용이 이미 존재하는 인터페이스에 정의되어 있다면, 중복 정의 없이 바로 상속할 수 있습니다 

문법: 

```typescript
interface 接口名 extends 另一个接口名 
```

인터페이스 상속이 존재하는 한, 우리가 인터페이스를 구현하는 객체는 반드시 해당 인터페이스와 그것이 상속한 인터페이스의 모든 속성을 함께 구현해야 합니다 

```typescript
interface Person{
    name:string,
    age:number,
    address:string
}

interface Girl extends Person{
    height:number,
    hobby:string[]
}

interface Boy extends Person{
    salary:number,
    car:string
}

let xf:Girl={
    name:"小芳",
    age:18,
    address:"北京",
    height:170,
    hobby:["逛街","买买买"]
} 
```

하나의 인터페이스는 여러 인터페이스에 의해 상속될 수 있고, 마찬가지로 하나의 인터페이스도 여러 인터페이스를 상속할 수 있으며, 여러 인터페이스는 쉼표로 구분합니다 

여러 인터페이스를 상속하면 상속한 각 인터페이스에 정의된 속성을 모두 구현해야 합니다 

```typescript
interface Person{
    name:string,
    age:number,
    address:string
}
interface Pro{
phone:string,
coat:string
}

interface Girl extends Person,Pro{
    height:number,
    hobby:string[]
}

interface Boy extends Person{
    salary:number,
    car:string
}

let xf:Girl={
    name:"小芳",
    age:18,
    address:"北京",
    height:170,
    hobby:["逛街","买买买"],
    phone:"华为",
    coat:"安踏"
} 
```

다중 상속: 해당 인터페이스와 상속한 인터페이스, 그리고 그 인터페이스를 상속한 인터페이스까지 구현해야 합니다

```typescript
interface Person{
    name:string,
    age:number,
    address:string
}

interface Girl extends Person{
    height:number,
    hobby:string[]
}

interface Xh extends Girl{
    hair:string
}

let xh:Xh={hair:"红色",height:170,hobby ["买买买"],name:"小红",age:18,address:"北京"} 
```

## 3. <span style="color: #1f2937;">같은 이름의 인터페이스는 병합됩니다</span>

이름이 같은 인터페이스는 충돌하지 않고 하나로 병합됩니다 

```typescript
interface Person{
    name:string,
    age:number,
    address:string
}

interface Person{
    salary:number
}

let xm:Person={name:"小明",age:17,address:"beijing",salary:3500} 
```

## 4. <span style="color: #1f2937;">인터페이스에서 <span style="color: #FF9800;">**유니온 타입**</span> 사용하기</span>

```typescript
interface Person{
    name:string,
    age:number,
    address:string
    hobby:string[] | ( ()=>void)
} 
```

## 5. <span style="color: #1f2937;">인터페이스로 배열도 정의할 수 있습니다</span>

하지만 권장하지 않으며, 배열을 정의할 때는 앞서 설명한 방식을 우선 사용하세요 

```typescript
interface MyArr{
    [index:number]:string
}
let arr:MyArr = ["@", "3"] 
```

## 6. <span style="color: #1f2937;">인터페이스로 함수도 정의할 수 있습니다</span>

```typescript
interface MyArr{
    (a:number):number
}
let fn:MyArr=function(a:number){return 123} 
```

## 7. <span style="color: #1f2937;">인터페이스와 <span style="color: #FF9800;">**타입 별칭**</span>의 차이</span>

interface와 type의 차이는 다음과 같습니다:

| 특성 | `type` | `interface` |
|------|--------|-------------|
| 비객체 타입 표현 | ✅ 가능 | ❌ 객체 타입만 표현 가능 |
| 상속 | ❌ 미지원 (`&` 교차) | ✅ `extends` 지원 |
| 동명 병합 | ❌ 오류 | ✅ 자동 병합 |
| 매핑 타입 | ✅ 지원 | ❌ 미지원 |

```typescript
interface Point {
x: number;
y: number;
}

// 正确
type PointCopy1 = {
[Key in keyof Point]: Point[Key];
};

// 报错
interface PointCopy2 {
[Key in keyof Point]: Point[Key];
}; 
```

## 15. <span style="color: #1f2937;"><span style="color: #FF9800;">**교차 타입**</span></span>

<span style="color: #FF9800;">**교차 타입**</span>(Intersection Types)은 여러 타입을 조합하여 모든 타입의 특성을 포함하는 새로운 타입을 생성합니다. 여러 타입을 하나의 더 큰 타입으로 병합하는 것으로 이해할 수 있으며, 새 타입은 모든 원본 타입의 멤버를 가집니다. & 기호로 교차 타입을 나타냅니다. 

```typescript
type Person={name:string,age:number}
type Emp={salary:number,address:string}
type C=Person&Emp&{height:number}
let obj:C={name:"张三",age:18,salary:3500,address:"beijing",height:180} 
```

```typescript
type C=string&number 
```

## 16. <span style="color: #1f2937;">타입 단언</span>

### 1. <span style="color: pink;">기본 용법</span>

타입 단언은 내가 이 데이터가 반드시 문자열임을 명확히 알고 있으니 컴파일러에게 검사하지 않아도 된다고 알려주는 것입니다. 

문법:

```typescript
值 as 类型
//或者
<类型>值
/*
在 tsx 语法（React 的 jsx 语法的 ts 版）中必须使用前者，即 值 as 类型。
形如 <Foo> 的语法在 tsx 中表示的是一个 ReactNode，在 ts 中除了表示<span style="color: #FF9800;">**类型断言**</span>之外，也可能是表示一个<span style="color: #FF9800;">**泛型**</span> 
故建议大家在使用<span style="color: #FF9800;">**类型断言**</span>时，统一使用 值 as 类型 这样的语法
*/ 
```

## 2. <span style="color: #1f2937;">. <span style="color: #FF9800;">**유니온 타입**</span>을 그중 하나의 타입으로 단언하기</span>

TypeScript가 <span style="color: #FF9800;">**유니온 타입**</span> 변수가 정확히 어떤 타입인지 확정하지 못할 때, 우리는 이 <span style="color: #FF9800;">**유니온 타입**</span>의 모든 타입에 공통으로 존재하는 속성이나 메서드에만 접근할 수 있습니다 

```typescript
// type C=string|number
function fn(m:string|number){
    (m as string).substring(1)
}
fn(100)//错误 
```

:::warning
**타입 단언은 TypeScript 컴파일러를 속여** 오류를 발생시키지 않게 할 뿐이며, **런타임 오류를 피할 수는 없습니다**. 단언은 신중하게 사용하세요!
:::
 
```typescript
interface Boy{
    name:string,
    make:( )=>number 
```

```typescript
}
interface Girl{
    name:string,
    cost: ()=>void
}
function fn(obj:Boy|Girl){
    (obj as Boy).make()
} 
```

예시 

```typescript
let student = {} as {name: string}
student.name = "张三" 
```

## 3. <span style="color: #1f2937;">어떤 타입이든 any로 단언하기</span>

```typescript
let num:number=1;
console.log((num as any).length) 
```

### 4. <span style="color: pink;">any를 임의의 타입으로 단언하기</span>

```typescript
let a:any=5;
console.log((a as number).length) // 报错 
```

### 5. <span style="color: pink;">부모 클래스를 자식 클래스로 단언하기</span>

```typescript
class Students{
    make() {
    console.log("make")
    }
}
class Xm extends Students{
    run() {
    console.log("run")
    }
}
let a=new Students();
(a as Xm).run() //编译通过，运⾏报错
```

### 6. <span style="color: pink;">비널 단언</span>

```typescript
type MyFn=() => number
function fn(m:MyFn | undefined){
    let num = m!()
    let num2 = m() // 错误写法
} 
```

### 7. <span style="color: pink;">이중 단언 (사용 비권장)</span>

```typescript
interface Girl{
    name:string,
    cost: () => void
}

interface Boy{
    name:string,
    make: () => void
}

function fn(obj:Girl){
    obj as any as Boy  // ⚠️ 双重断言，不推荐使⽤！
} 
```

## 17. <span style="color: #1f2937;">enum 열거형 타입</span>

### 1. <span style="color: pink;">기본 사용</span>

열거형(enum) 타입은 이름이 있는 숫자 상수를 정의하는 데 사용됩니다. 어떤 요소가 고정된 몇 개의 값 중에서 선택될 때 Enum을 사용하여 코드의 가독성과 유지보수성을 개선할 수 있습니다 

문자열을 데이터베이스에 저장하면 비교적 큽니다 

우리는 종종 이런 상황을 마주합니다. 예를 들어 백엔드 개발자와 주문 상태를 0은 시작, 1은 미결제, 2는 배송 중, 3은 배송 완료, 4는 수령 완료로 약속한다면, 이런 순수 숫자는 코드의 가독성을 떨어뜨립니다. 열거형은 바로 이런 상황에 사용됩니다.<span style="color: #4CAF50;">열거형을 사용하면 의미 있는 이름의 상수를 정의할 수 있습니다. 열거형을 사용하면 우리의 의도를 명확하게 표현할 수 있습니다. TypeScript는 숫자 기반 열거형과 문자열 기반 열거형을 지원합니다. 

열거형 타입은 기본적으로 첫 번째 항목의 값이 0이고, 순서대로 각각 +1 됩니다 

```typescript
enum OrderStatus{
Start = 1,
Unpaid,
Shipping,
Shipped,
Complete,
}
//取值语法 OrderStatus.Start 
```

Start = 1만 작성하면 뒤의 열거형 변수는 증가합니다 

=1을 쓰지 않으면 기본 초기값이 0이고 순차적으로 증가합니다 

### 열거형 타입이 해결한 문제

:::info
**열거형 타입의 가치:**
1. 숫자를 직접 사용하면 의미를 알 수 없습니다
2. 문자를 직접 사용하면 첫째, 오타가 나기 쉽고 둘째, 데이터를 저장할 때 너무 큽니다
3. 열거형 타입을 사용하는 것이 더 편리합니다
:::

### 2. <span style="color: pink;">수동 할당</span>

```typescript
enum Days {Sun = 7, Mon = 1, Tue, Wed, Thu, Fri, Sat};
console.log(Days["Sun"] === 7); // true
console.log(Days["Mon"] === 1); // true
console.log(Days["Tue"] === 2); // true
console.log(Days["Sat"] === 6); // true 
```

위의 예에서 수동으로 값을 할당하지 않은 열거형 항목은 이전 열거형 항목에서 이어서 증가합니다. 

수동으로 할당하지 않은 열거형 항목이 수동 할당값과 중복되더라도 TypeScript는 이를 감지하지 못합니다: 

```typescript
enum Days {Sun = 3, Mon = 1, Tue, Wed, Thu, Fri, Sat};
console.log(Days["Sun"] === 3); // true
console.log(Days["Wed"] === 3); // true
console.log(Days[3] === "Sun"); // false
console.log(Days[3] === "Wed"); // true 
```

수동 할당의 실제 사용 사례는 숫자에 특별한 요구가 있는 경우에 적합합니다 

```typescript
enum Status {
    Success = 200,
    NotFound = 404,
    Error = 500
} 
```

### 3. <span style="color: pink;">계산값 사용</span>

숫자 열거형은 값을 정의할 때 계산값과 상수를 사용할 수 있습니다. 하지만 주의해야 할 점은, 어떤 필드가 계산값이나 상수를 사용하면 그 필드 바로 뒤의 필드는 반드시 초기값을 설정해야 하며, 여기서는 기본 증가값을 사용할 수 없습니다, 

```typescript
const getValue = () => {
    return 0;
};
enum ErrorIndex {
    a = getValue(),
    b, // error 枚举成员必须具有初始化的值
    c
}
enum RightIndex {
    a = getValue(),
    b = 1,
    c
}
const Start = 1;
enum Index {
    a = Start,
    b, // error 枚举成员必须具有初始化的值
    c
} 
```

### 4. <span style="color: pink;">역방향 매핑</span>

우리가 열거형 값을 정의할 때 Enum['key'] 또는 Enum.key 형식으로 대응하는 값 

value를 얻을 수 있습니다. TypeScript는 역방향 매핑도 지원하지만, 역방향 매핑은 숫자 열거형만 지원하며 뒤에서 설명할 문자열 열거형은 지원하지 않습니다 

```typescript
enum Status {
    Success = 200,
    NotFound = 404,
    Error = 500
}
console.log(Status["Success"]); // 200
console.log(Status[200]); // 'Success'
console.log(Status[Status["Success"]]); // 'Success' 
```

### 5. <span style="color: pink;">문자열 열거형</span>

문자열 열거형 값은 각 필드의 값이 반드시 문자열 리터럴이거나 해당 열거형 값의 또 다른 문자열 열거형 멤버여야 합니다 

```typescript
enum Message {
    Error = "Sorry, error",
    Success = "Hoho, success"
}
console.log(Message.Error); // 'Sorry, error' 
```

예시 

```typescript
//订单
enum OrederStatus{
    Detail="/api/detail",
    List="/api/data/list",
    Owner="/user/owner",
} 
```

### 6. <span style="color: pink;">이종 열거형 (비권장)</span>

간단히 말해 이종 열거형은 열거형 값의 멤버 값에 숫자 타입과 문자열 타입이 모두 있는 것입니다. 다음과 같습니다

:::warning
**이종 열거형 사용을 권장하지 않습니다**, 코드가 혼란스러워집니다.
:::
 : 

```typescript
enum Result {
    Faild = 0,
    Success = "Success"
} 
```

## 18. <span style="color: #1f2937;"><span style="color: #FF9800;">**제네릭**</span></span> 
<span style="color: #FF9800;">**제네릭**</span>(Generics)은 함수, 인터페이스 또는 클래스를 정의할 때 구체적인 타입을 미리 지정하지 않고 사용할 때 타입을 지정하는 특성입니다 

간단히 말해 <span style="color: #FF9800;">**제네릭**</span>은 사실 타입 매개변수입니다 

정의할 때 형식 매개변수(타입 변수)를 정의하고, 사용할 때 실 매개변수(실제 타입)를 전달합니다 

## 1. <span style="color: #1f2937;">함수에서 <span style="color: #FF9800;">**제네릭**</span> 사용하기</span> 
```typescript
function identity<T>(arg: T): T {
return arg;
}
identity<Number>(100)
//或者identity(100) 在 TypeScript 中，在调用<span style="color: #FF9800;">**泛型**</span> 数时，如果没有显式地指定<span style="color: #FF9800;">**泛型**</span> 型参数，
//编译器会进行类型推断。根据传入的实际参数类型，编译器可以推断出<span style="color: #FF9800;">**泛型**</span> 型参数的类型，使得函数调用仍然是正确的 

//多个类型参数
function identity<T,U>(arg: T,arg2 : U): T {
return arg;
}
identity<Number,String>(4,"hello") 
```

타입 추론이 항상 정확한 것은 아니므로 신중하게 사용해야 합니다. 다음이 바로 예시입니다 

```typescript
function fn2<T>(arr1:T[], arr2:T[]):T[] {
    return arr1.concat(arr2)
}
fn2([1,2],["a","b"])//错误
fn2<number|string>([1,2],["a","b"])//正确 
```

## 2. <span style="color: #1f2937;">인터페이스에서 <span style="color: #FF9800;">**제네릭**</span> 사용하기</span> 
```typescript
interface Person<N> {
    name: string;
    age: N;
}
const xiong: Person<string> = {
    name: "xiong",
    age: "18"
    // age: 18 // 报错
}; 
```

## 3. <span style="color: #1f2937;">클래스에서 <span style="color: #FF9800;">**제네릭**</span> 사용하기</span> 
```typescript
class Person<T> {
    name:T,
    age:number
    constructor(name:T,age:number) {
    this.name = name
    this.age = age
    }
}
const xiong = new Person<string>("xiong",18)
console.log(xiong.name,xiong.age) // xiong 18 
```

<span style="color: #FF9800;">**제네릭**</span>은 기본 타입 string number boolean 등을 사용할 수 있으며, 인터페이스, 배열 등도 될 수 있습니다 

예시

```typescript
function fn<T>(a:T):T{
    return a
}

interface Person{
    name:string,
    age:number
}

type C="a" | "b" | "c"

fn<(()=>void)>( ()=>{console.log(1)})
fn<Person>( {name:"小明",age:18 })
fn<C>("b")
fn<string[ ]>(["a","b"]) 
```

<span style="color: #FF9800;">**제네릭**</span>은 배열을 정의하는 데 사용할 수 있습니다 

`let arr2: Array<number> = [2, 3, 4]`  // Array는 내장 인터페이스이며 T 타입을 받습니다 

```typescript
interface Array<T> {
    /**
    * Returns the value of the first element 
```

## 4. <span style="color: #1f2937;"><span style="color: #FF9800;">**타입 별칭**</span>에서 <span style="color: #FF9800;">**제네릭**</span> 사용하기</span> 
```typescript
type C<T>={value:T}
let obj:C<string>={value:"hello"} 
```

### 5. <span style="color: pink;">여러 타입 매개변수</span>

```typescript
function fn<T,U>(arr:T[],f:(arg:T)=>U):U[ ] {
    return arr.map(f)
}

fn<string,number>(["1","2","3"], (item)=>parseInt(item)) 
```

### 6. <span style="color: pink;">타입 매개변수 기본값</span>

```typescript
function fn<T=string>(m:T){
    return m
}
fn(123)//正确 因为类型推断覆盖掉了默认类型 
```

타입 매개변수 기본값은 주로 class에서 사용합니다 

```typescript
class Person<T=string> {
    list:T[] = [];
    add(t:T) {
    this.list.push(t)
    }
}
let xm=new Person()
xm.add("4")//正确
xm.add(4)//错误 
```

## 7. <span style="color: #1f2937;">제네릭 제약</span>

함수 내부에서 <span style="color: #FF9800;">**제네릭**</span> 변수를 사용할 때, 그것이 어떤 타입인지 미리 알 수 없으므로 그 속성이나 메서드를 마음대로 조작할 수 없습니다: 

큰 타입 extends 더 구체적인 타입 any extends number 큰 타입은 반드시 뒤의 더 구체적인 타입을 포함해야 합니다 

```typescript
function loggingIdentity<T>(arg: T): T {
console.log(arg.length);
return arg;
}
// index.ts(2,19): error TS2339: Property 'length' does not exist on type 'T'. 
```

#### 예시

```typescript
interface Person{
    name:string,
    age:number
}

function fn<T extends Person>(person:T){
}

fn<{name:string,age:number,salary:number>({name:"张三",age:18,salary:3500}) 
```

```typescript
let obj={a:1,b:2,c:3}
function fn<T extends keyof U ,U>(a:T,b:U){
}
fn("a",obj) 
```

## 8. <span style="color: #1f2937;"><span style="color: #FF9800;">**제네릭**</span> 중첩에 대하여</span>

<A<b>> 형태의 중첩 표기는 TypeScript에서 <span style="color: #FF9800;">**제네릭**</span>을 여러 겹 중첩해서 사용하는 것을 나타냅니다. 

<span style="color: #FF9800;">**제네릭**</span>에서는 꺾쇠괄호 < 와 > 를 사용하여 <span style="color: #FF9800;">**제네릭**</span> 매개변수를 감쌀 수 있습니다. 여러 겹 중첩될 때, 예를 들어 <A<b>>는 <span style="color: #FF9800;">**제네릭**</span> 타입 A의 매개변수 b가 또 다른 <span style="color: #FF9800;">**제네릭**</span> 타입이거나 <span style="color: #FF9800;">**제네릭**</span> 매개변수를 가진 타입임을 나타냅니다. 

이런 중첩 표기는 주로 더 복잡한 데이터 구조와 알고리즘 설계에 사용되며, <span style="color: #FF9800;">**제네릭**</span>이 다른 <span style="color: #FF9800;">**제네릭**</span> 타입의 매개변수를 참조하여 더 유연하고 추상적인 제네릭 제약을 구현할 수 있습니다. 

```typescript
interface Box<T> {
    item:T
}

interface Person<T> {
    name:T
}

let obj:Box<Person<string>>={
    item: {
    name:"hello"
    }
}

/////本质就是带<span style="color: #FF9800;">**泛型**</span> 类型整体看成一个类型
interface Box<T> {
    item:T
}

interface Person<T> {
    name:T
}

let obj:Box<Box<string>>={
    item: {
    item:"hello"
    }
} 
```

## 19. <span style="color: #1f2937;">class 클래스</span>

js의 class 

```typescript
class Parent {
    constructor(x) {
    this.x = x;
    this.sayHello = function () {
    console.log("sayHello")
    }
    }
    getX() {
    console.log("javax==>", this.x)
    }
} 
```

ts의 class

```typescript
//ts中class类构造函数里用到的所有属性，必须提前定义类型
class Person{
    //实例属性
    name:string="张三";//可以在定义的时候直接赋初始值
    age:number
    constructor(name,age){
    this.name=name;
    this.age=age
    }
    //类属性(静态属性) 只能通过类名访问和修改，对象实例访问不到
    static count:number=100
    //只读属性
    readonly sex:string="boy"
    eat(){
    console.log("我在吃饭")
    }
    //静态方法
    static sleep(){
    console.log("我睡觉呢")
    }
} 
```

### 1. <span style="color: pink;">상속에 대하여</span>

상속을 통해 여러 클래스에 공통된 코드를 하나의 부모 클래스에 작성할 수 있습니다 

이렇게 하면 한 번만 작성해도 모든 자식 클래스가 부모 클래스의 속성과 메서드를 동시에 가지게 됩니다 

자식 클래스와 부모 클래스의 이름이 같으면 부모 클래스의 메서드를 덮어씁니다 (메서드 재정의) 

```typescript
class Animal{
    name:string;
    age:number
    constructor(name,age){
    this.name=name;
    this.age=age
}
eat(){
    console.log("我在吃饭")
}
sleep(){
    console.log("我在睡觉")
}
class Dog extends Animal{
    gender:string
    constructor(name,age,gender){
    super(name,age)
    this.gender=gender
    }
    //方法的重写
    eat(){
    console.log("我在吃骨头")
    }
}

let wc=new Dog("旺财",2,"boy")
wc.eat() 
```

### 2. <span style="color: pink;">접근 제한자</span>

TypeScript는 세 가지 접근 제한자(Access Modifiers)를 사용할 수 있습니다:

| 제한자 | 접근 범위 |
|--------|----------|
| `public`(기본) | 어디서나 접근 가능 |
| `private` | **현재 클래스** 내부에서만 접근 가능 |
| `protected` | 현재 클래스와 **자식 클래스**에서 접근 가능 | 

```typescript
class Animal{
    name:string; //默认就是public 没有使用限制
    protected age:number //只能在当前类和子类中用
    constructor(name,age){
    this.name=name;
    this.age=age
    }
    private eat(){ //只能在当前类中用
    console.log("我在吃饭")
    }
    sleep(){
    console.log("我在睡觉")
    } 
```

```typescript
class Dog extends Animal{
    constructor(){
    super("a", 8)
    super.age
    }
} 
```

### 3. <span style="color: pink;">추상 클래스</span>

추상 메서드: 메서드 본문이 없는 메서드입니다 

추상 메서드는 추상 클래스에만 나타날 수 있으며, 추상 메서드를 포함한 클래스는 반드시 추상 클래스입니다 

추상 클래스의 추상 메서드는 반드시 자식 클래스(간접 자식 클래스도 가능)가 구현해야 합니다. 

추상 클래스에 반드시 추상 메서드가 포함되는 것은 아닙니다 

```typescript
abstract class Animal{
    abstract eat()
    abstract fn()
    sleep() {
    console.log(1)
    }
}

abstract class Cat extends Animal {

    abstract class Mimi {

} 
```

### 4. <span style="color: pink;">implements 키워드</span>

TypeScript에서 implements 키워드는 어떤 클래스가 특정 인터페이스를 따르는지 검사하는 데 사용됩니다. 인터페이스(Interface)는 TypeScript에서 매우 강력한 도구로, 한 세트의 메서드와 속성의 형태(Shape)를 기술하지만 이를 구현하지는 않습니다. 

하나의 클래스는 동시에 여러 인터페이스를 구현할 수 있습니다 

```typescript
interface Person{
    id:number,
    name:string,
    play:( )=>void
}
interface Person1{
    gender:boolean
}

class XiaoMing implements Person,Person1{
    id:number
    name:string
    play:( )=>void
    gender:boolean
    age:number
    constructor(a:number,b:string,c:( )=>void){
    this.id=a;
    this.name=b;
    this.play
    }
} 
```

## 20. <span style="color: #1f2937;">모듈</span>

ts 모듈화는 es6 모듈화를 기반으로 하며, JS의 표기법과 많은 차이점이 있습니다 

import 또는 export 문을 포함하는 모든 파일이 모듈(module)입니다. 반대로 파일에 export 문이 없으면 전역 스크립트 파일입니다. 

모듈 자체가 하나의 스코프이며 전역 스코프에 속하지 않습니다. 모듈 내부의 변수, 함수, 클래스는 내부에서만 보이고 모듈 외부에서는 보이지 않습니다. 외부에 노출할 인터페이스는 반드시 export 명령으로 선언해야 하며, 다른 파일이 모듈의 인터페이스를 사용하려면 반드시 import 명령으로 가져와야 합니다. 

어떤 파일이 export 문을 포함하지 않지만 모듈로 취급하고 싶다면(즉 내부 변수를 외부에서 보이지 않게) 스크립트 머리에 한 줄의 문장을 추가할 수 있습니다. 

```typescript
export {}; 
```

### 1. <span style="color: pink;">기본 내보내기와 가져오기</span>

내보내기 

```typescript
export let a=1;
export const b=function(){
    console.log(1)
}
let c="hello"
export default c 
```

가져오기 

```typescript
import c, { a,b } from "./a";
console.log(a,b,c) 
```

### 2. <span style="color: pink;">타입 내보내기</span>

타입 내보내기는 일반적으로 복잡한 타입이며, 기본적이고 단순한 타입은 내보내지 마세요 

인터페이스의 경우 일반 내보내기와 기본 내보내기 문법 뒤가 일치합니다 

타입의 내보내기: 

```typescript
export {接口名, type名} 

interface Person2{
    name:string,
    age:number
}
type obj={gender:boolean,like:string[]}
export type {obj,Person2} //方式1
export {obj,Person2}//方式2
export {type obj,type Person2}///方式3 
```

내보내거나 가져올 때 type 키워드를 추가하는 장점 

1. 컴파일 후 출력 파일의 크기를 줄입니다 

2. 불필요한 런타임 오버헤드를 피합니다 

3. 의도를 명확히 표현합니다 

### 3. <span style="color: pink;">타입 가져오기</span>

```typescript
import type { obj, Person2, Person } from "./a";//方式1
import { obj, Person2, Person } from "./a";//方式2
import {type obj, type Person2, type Person } from "./a";//方式1 
```

## 4. <span style="color: #1f2937;">인터페이스의 기본 내보내기에 대하여</span>

```typescript
export default interface Person{
    name:string,
    age:number
}

export interface Person{
    name:string,
    age:number
}

//以上两种写法都是对的 
```

### 5. <span style="color: pink;">재내보내기</span>

```typescript
export type{Person} from "./a"
export * from "./b" //重导出所有 
```

재내보내기의 역할은, 파일에서 여러 모듈이 정의한 타입을 사용해야 할 때 별도의 파일을 하나 정의해서 이 템플릿들을 재내보내기하면 우리 프로젝트 파일은 이 재내보내기 파일 하나만 가져오면 된다는 것입니다 

## 21. <span style="color: #1f2937;">namespace</span>

TypeScript에서 namespace는 초기 개념으로, 네임스페이스 기능을 제공하여 코드를 구성하고 이름 충돌을 방지하는 데 도움을 줍니다. ECMAScript 2015(ES6) 모듈이 도입되면서 namespace의 사용은 줄었습니다. ES6 모듈이 더 나은 코드 구성 메커니즘을 제공하기 때문입니다. 다만 namespace는 일부 특정 상황(특히 모듈 시스템이 없는 전역 스크립트 환경)에서는 여전히 쓸모가 있습니다. 

공식에서도 더 이상 namespace 사용을 권장하지 않습니다 

```typescript
namespace Utils{
    export function fn(){ //如果不加export,只能在该命名空间内使用
    console.log(1)
    }
    export var a=1
}
//使用命名空间内的函数/变量
Utils.fn() 
```

네임스페이스는 중첩될 수 있고 데이터, 함수, 타입 등을 정의할 수 있습니다 

```typescript
namespace My{
    export namespace Girlfriend{
    export function angry(){
    console.log("爱生气")
    }
    }

    export interface Person {name:string}
}

let c:My.Person={} 
```

본질적으로 작용은 es6 모듈화와 같습니다. 

## 22. <span style="color: #1f2937;">declare 키워드</span>

declare 키워드는 컴파일러에게 어떤 타입이 존재하며 현재 파일에서 사용할 수 있음을 알려주는 데 사용됩니다. 

그것의 주요 역할은 현재 파일이 다른 파일에서 선언한 타입을 사용할 수 있게 하는 것입니다. 예를 들어 자신의 스크립트가 외부 라이브러리에서 정의한 함수를 사용할 때 컴파일러는 외부 함수의 타입 정의를 알지 못해 오류를 발생시키는데, 이때 자신의 스크립트 안에서 declare 키워드를 사용해 컴파일러에게 외부 함수의 타입을 알려줄 수 있습니다. 이렇게 하면 개별 스크립트를 컴파일할 때 외부 타입을 사용했다는 이유로 오류가 발생하지 않습니다. 

declare 키워드의 중요한 특징은 단지 컴파일러에게 어떤 타입이 존재함을 알릴 뿐 구체적인 구현을 제공하지 않는다는 것입니다. 예를 들어 함수의 타입만 기술하고 함수의 구현을 제공하지 않는 것인데, declare를 사용하지 않으면 이것은 불가능합니다. 

declare는 이미 존재하는 변수와 데이터 구조를 설명하는 데만 사용할 수 있고 새로운 변수와 데이터 구조를 선언하는 데는 사용할 수 없습니다. 또한 모든 declare 문은 컴파일된 파일에 나타나지 않습니다. 

.d.ts

```typescript
declare function fn(x:number,y:number):number
declare let a:number 

declare class Person{
    name:string
}

interface Man{
    make: () => void,
    gender:boolean
}

declare let xm:Man 
```

### 1. <span style="color: pink;">.d.ts 파일의 로딩 메커니즘에 대하여</span>

TypeScript의 .d.ts 파일은 타입 선언 파일로, TypeScript에 JavaScript 코드 구조에 관한 타입 정보를 제공하는 데 사용됩니다. TypeScript에서 .d.ts 파일의 도입 메커니즘은 다음과 같은 몇 가지 경우가 있습니다 

### 1. <span style="color: pink;">동명 도입</span>

직접 작성한 모듈의 경우 TypeScript는 기본적으로 해당 파일과 이름이 같은 타입 선언 파일을 도입합니다. 예를 들어 foo.js 파일과 같은 디렉터리의 foo.d.ts 파일이 있으면 TypeScript에서 해당 모듈을 import할 때 타입 정보는 foo.d.ts에서 제공됩니다. 

### 2. <span style="color: pink;">자동 도입</span>

lodash처럼 npm으로 설치한 서드파티 라이브러리의 경우 해당 타입 선언을 설치했다면(예: npm install @types/lodash) TypeScript는 이 node_modules/@types의 선언 파일들을 자동으로 인식하며 명시적으로 도입할 필요가 없습니다. 

설정을 통해 변경할 수 있습니다 

```typescript
typeRoots设置类型模块所在的目录，默认是node_modules/@types 
```

해당 디렉터리 안의 모듈은 자동으로 컴파일에 추가됩니다. 이 속성을 지정하면 더 이상 기본값인 node_modules/@types 안의 타입 모듈을 사용하지 않습니다. 

이 속성의 값은 배열이며, 배열의 각 멤버가 하나의 디렉터리이고 그 경로는 tsconfig.json 위치를 기준으로 합니다. 

```json
{
    "compilerOptions": {
    "typeRoots": ["/typings", "/vendor/types"]
    }
} 
```

## 3. <span style="color: #1f2937;">tsconfig.json 설정으로 자동 로드하기</span>

include 속성은 TypeScript 컴파일러가 어떤 파일을 포함해야 하는지 지정하는 데 사용됩니다 

```typescript
{
    ...
    "include": [
    "src/**/*"
    ]
}
// src/**/* 表示包含 src 目录下的所有文件和子目录中的所有文件，无论文件的扩展名是什么，都应该纳入 TypeScript 编译的范围 
```

"src/*/": 이것은 glob 패턴이며, 그중에서: 

src/ 는 소스 코드가 프로젝트 루트 디렉터리 아래의 src 디렉터리에 있음을 나타냅니다. 

** 는 임의 개수의 하위 디렉터리(0개 포함)를 나타내며, 이것은 와일드카드입니다. 

는 임의 개수의 문자(경로 구분자 제외)를 나타내며, 역시 와일드카드입니다. 

tsconfig.json에서 특별한 설정을 하지 않으면 기본적으로 루트 디렉터리와 모든 폴더 내의 모든 .d.ts 파일을 로드합니다 

### 4. <span style="color: pink;">삼중 슬래시 지시문</span>

파일 상단에 다음과 같은 지시문을 추가하여 TypeScript에 특정 .d.ts 

파일을 명시적으로 도입하도록 알릴 수 있습니다: 

```typescript
/// <reference path="my-declaration-file.d.ts" /> 
```

이 방식은 모듈화된 코드에는 권장되지 않으며, 전역 스크립트 상황에 적합합니다. 

### 2. <span style="color: pink;">서드파티 라이브러리</span>

모두 우리가 직접 타입을 추가하는 것은 분명 비현실적입니다 

첫째: 많은 서드파티 라이브러리가 기본적으로 타입 선언 파일을 함께 제공하므로 우리가 신경 쓸 필요가 없습니다 

둘째: 함께 제공하지 않는 경우 ts 커뮤니티에서도 기본적으로 그들의 타입 파일을 제공합니다. TypeScript 커뮤니티는 주로 DefinitelyTyped 저장소를 사용하며, 각종 타입 선언 파일이 그곳에 제출되어 이미 수천 개의 서드파티 라이브러리를 포함하고 있습니다. 

이러한 선언 파일들은 모두 별도의 라이브러리로 npm의 @types 네임스페이스 아래에 배포됩니다. 예를 들어 jQuery의 타입 선언 파일은 @types/jquery 라이브러리로 배포되며, 사용할 때 이 라이브러리를 설치하면 됩니다. 

```bash
$ npm install @types/jquery --save-dev 
```

위 명령을 실행하면 @types/jquery 라이브러리가 프로젝트의 node_modules/@types/jquery 디렉터리에 설치되고, 그 안의 index.d.ts 파일이 jQuery의 타입 선언 파일입니다 

## 3. <span style="color: #1f2937;">declare module, declare namespace</span>

#### declare module

declare module은 외부 모듈의 타입을 선언하는 데 사용됩니다. 서드파티 모듈(예: 어떤 npm 패키지)을 사용할 때 이 방법으로 모듈의 타입 선언을 정의할 수 있습니다. 일반적으로 타입 선언 파일(.d.ts 파일)에서 declare module을 사용합니다. 

모듈의 타입 선언을 정의하는 데 사용되며, 이러한 선언은 가져올 수 있습니다. 이는 주로 파일 모듈에 적용됩니다. ES6 모듈 시스템에서는 최상위 import 또는 export를 포함하는 모든 파일이 하나의 모듈로 간주됩니다 

#### ts의 declare module에서 이 module은 어떤 파일을 의미하나요?

TypeScript에서 declare module은 외부 모듈을 선언하는 데 사용됩니다. 이 "모듈"은 import / require 등의 방식으로 도입한 파일 또는 라이브러리를 의미합니다. lodash나 jQuery 같은 npm 라이브러리일 수도 있고, 프로젝트의 또 다른 JavaScript/TypeScript 파일일 수도 있습니다. 

declare module 'jquery'에서의 'jquery'가 바로 이른바 "모듈"입니다. 여기는 문자열이며 원하는 어떤 모듈 이름이든 쓸 수 있습니다. 이 문자열은 코드에서 import / require하는 모듈 이름과 전부 매칭되며, 예를 들어 import $ from 'jquery'라고 작성하면 TypeScript는 declare module 'jquery' 안에 대응하는 타입 선언이 있는지 찾습니다. 

#### declare namespace

declare namespace는 전역 코드의 네임스페이스를 선언하는 데 사용됩니다. 예를 들어 전역 변수나 전역 라이브러리가 있을 때 네임스페이스로 그 타입 선언을 감쌀 수 있습니다. 이는 모듈 환경이 아니라 스크립트 환경에 적용됩니다. 

전역 변수의 네임스페이스를 정의하는 데 사용되며, 이러한 변수는 외부 스크립트나 전역 라이브러리에 의해 도입될 수 있습니다. 사용 상황은 일반적으로 모듈 개념이 없는 전역 코드(웹 페이지에서 `<script>` 태그로 직접 도입한 스크립트)입니다 

## 4. <span style="color: #1f2937;">declare로 외부 모듈에 속성과 메서드를 추가할 때 추가된 부분의 타입 설명 제공하기</span>

다음은 또 다른 예입니다. 하나의 프로젝트에 여러 모듈이 있을 때 한 모듈에서 다른 모듈의 인터페이스에 대해 타입 확장을 할 수 있습니다. 

같은 이름의 interface는 타입 선언이 자동으로 병합되기 때문입니다. 

```typescript
import { A } from "./index";

declare module "./index" {
    interface A{
    y:number
    }
}

let count: A = { x: 5, y: 2 } 
```

## 5. <span style="color: #1f2937;">declare module이 기술하는 모듈 이름에는 와일드카드를 사용할 수 있습니다</span>

```typescript
declare module 'my-plugin-*' {
    interface PluginOptions {
    enabled: boolean;
    priority: number;
    }

    function initialize(options: PluginOptions): void;
    export = initialize;
} 
```

위 예에서 모듈 이름 my-plugin-* 는 my-plugin- 으로 시작하는 모든 모듈 이름(예: my-plugin-logger)에 맞는 것을 나타냅니다. 

### 6. <span style="color: pink;">삼중 슬래시 명령</span>

삼중 슬래시 명령(///)은 TypeScript 컴파일러 명령으로 컴파일러 동작을 지정하는 데 사용됩니다. 파일 머리에서만 사용할 수 있으며, 다른 곳에서 사용하면 일반 주석으로 취급됩니다 

가장 흔한 삼중 슬래시 지시문은 다음 두 가지입니다: 

1. /// <reference path="..." /> : 인용할 파일 경로를 지정하여 컴파일러에게 컴파일 과정에 이 파일을 포함하도록 알립니다. 

2. /// <reference types="..." /> : 어떤 패키지에 대한 타입 의존을 선언하며, 일반적으로 @types 패키지에서 선언을 인용할 때 사용합니다. 

#### 예시

#### reference path

/// <reference path="..." /> 주석을 사용하여 TypeScript 컴파일러에게 추가 파일을 도입하도록 알립니다: 

```typescript
/// <reference path="some-library.d.ts" />
import * as someLibrary from 'some-library'; 
```

이 예에서 some-library.d.ts는 'some-library' 모듈의 타입 선언을 포함합니다. TypeScript 컴파일러가 이 파일을 처리할 때 some-library.d.ts의 선언도 함께 고려합니다. 

이 방식은 선언 파일을 작성할 때 가장 흔하며, 선언 파일 사이에 인용 관계가 있음을 보장합니다. 

#### reference types

/// <reference types="..." /> 를 사용하세요. @types 패키지나 다른 타입 선언 파일에서 하나의 타입 선언 세트를 인용하고 싶지만 컴파일 시점에 그 실제 구현을 인용하고 싶지 않거나 필요하지 않을 때 사용합니다: 

```typescript
/// <reference types="node" />
import * as fs from 'fs'; 
```

이 예에서 우리는 node를 선언하여 TypeScript가 fs라는 이름이 Node.js의 파일 시스템 모듈을 가리킨다는 것을 알게 합니다. 

#### 주의 사항

TypeScript 팀은 개발자들이 가능한 한 ES6 스타일의 import 문으로 모듈과 타입을 로드하도록 권장합니다. 이것이 모듈 경로를 해석하는 표준 방식이기 때문입니다. 삼중 슬래시 지시문은 오래되었거나 모듈화되지 않은 코드를 사용할 때처럼 엄격히 필요한 경우에만 사용해야 합니다. 

TypeScript의 발전과 모듈 해석 알고리즘의 개선에 따라 대부분의 경우 더 이상 삼중 슬래시 지시문이 필요하지 않습니다 

## 23. <span style="color: #1f2937;">tsconfig.json 파일 상세 설정</span>

#### exclude

exclude 속성은 배열이며, 반드시 include 속성과 함께 사용해야 하고 컴파일 목록에서 지정한 파일을 제거하는 데 사용됩니다. include 속성과 동일한 와일드카드도 지원합니다. 

```json
{
    "include": ["**/*"], 
    "exclude": ["**/*.spec.ts"]
} 
```

#### extends

tsconfig.json은 다른 tsconfig.json 파일의 설정을 상속할 수 있습니다. 하나의 프로젝트에 여러 설정이 있으면 공통 설정을 tsconfig.base.json으로 작성하고 다른 설정 파일이 이 파일을 상속하면 유지보수와 수정이 편리합니다. 

extends 속성은 상속할 설정 파일을 지정하는 데 사용됩니다. 로컬 파일일 수 있습니다. 

```json
{
    "extends": "../tsconfig.base.json"
} 
```

extends 속성이 지정한 경로가 ./ 또는 ../ 로 시작하지 않으면 컴파일러는 node_modules 디렉터리에서 지정된 설정 파일을 찾습니다. 

extends 속성은 이미 배포된 npm 모듈 안의 tsconfig 파일도 상속할 수 있습니다. 

```json
{
    "extends": "@tsconfig/node12/tsconfig.json"
} 
```

extends가 지정한 tsconfig.json이 먼저 로드되고, 그다음 현재 tsconfig.json이 로드됩니다. 둘 다 같은 이름의 속성이 있으면 후자가 전자를 덮어씁니다. 

#### files

files 속성은 컴파일할 파일 목록을 지정하며, 그중 하나라도 파일이 존재하지 않으면 오류가 발생합니다. 

이것은 배열이며, 앞에 있는 파일이 먼저 컴파일됩니다. 

```json
{
    "files": ["a.ts", "b.ts"]
} 
```

이 속성은 파일을 하나하나 나열해야 하며 파일 매칭을 지원하지 않습니다. 파일이 많으면 include와 exclude 속성을 사용하는 것이 좋습니다. 

#### include

include 속성은 컴파일할 파일 목록을 지정하며, 파일을 하나하나 나열하는 것과 와일드카드를 모두 지원합니다. 파일 위치는 현재 설정 파일을 기준으로 합니다. 

```json
{
    "include": ["src/**/*", "tests/**/*"]
} 
```

include 속성은 세 가지 와일드카드를 지원합니다. 

?: 단일 문자를 나타냅니다 

*: 임의의 문자를 나타내며 경로 구분자는 포함하지 않습니다 

**: 임의의 디렉터리 레벨을 지정합니다. 

파일 확장자를 지정하지 않으면 기본적으로 .ts, .tsx, .d.ts 파일을 포함합니다. allowJs를 켜면 .js와 .jsx도 포함됩니다. 

#### references

references 속성은 배열이며, 배열 멤버는 객체이고, 하나의 큰 프로젝트가 많은 작은 프로젝트로 구성된 상황에 적합하며, 인용해야 할 하위 프로젝트를 설정하는 데 사용됩니다. 

```json
{
    "references": [
    { "path": "../pkg1" },
    { "path": "../pkg2/tsconfig.json" }
]
} 
```

references 배열 멤버 객체의 path 속성은 tsconfig.json 파일을 포함한 디렉터리일 수도 있고 그 파일 자체일 수도 있습니다. 

동시에 인용된 하위 프로젝트의 tsconfig.json은 반드시 composite 속성을 켜야 합니다. 

```json
{
    "compilerOptions": {
    "composite": true
    }
} 
```

#### compilerOptions

compilerOptions 속성은 컴파일 동작을 사용자 정의하는 데 사용됩니다. 이 속성은 생략할 수 있으며, 이때 컴파일러는 기본 설정을 사용합니다. 

#### allowJs

allowJs는 TypeScript 프로젝트가 JS 스크립트를 로드하도록 허용합니다. 컴파일 시 JS 파일도 함께 출력 디렉터리에 복사됩니다. 

```json
{
    "compilerOptions": {
    "allowJs": true
    }
} 
```

#### alwaysStrict

alwaysStrict는 스크립트가 ECMAScript 엄격 모드로 파싱되도록 보장하므로 스크립트 머리에 "use strict"를 작성할 필요가 없습니다. 값은 불리언이며 기본값은 true입니다. 

#### allowSyntheticDefaultImports

allowSyntheticDefaultImports는 import 명령이 default 출력이 없는 모듈을 기본 로드하도록 허용합니다. 

예를 들어 이 설정을 켜면 import * as React from "react"; 대신 import React from "react"; 로 작성할 수 있습니다. 

#### allowUnreachableCode

allowUnreachableCode는 실행될 수 없는 코드의 존재를 허용할지 설정합니다. 값은 세 가지가 가능합니다. 

undefined: 기본값이며, 편집기에서 경고를 표시합니다. 

true: 실행될 수 없는 코드를 무시합니다. 

false: 컴파일러가 오류를 보고합니다. 

#### allowUnusedLabels

allowUnusedLabels는 사용되지 않은 코드 레이블(label)의 존재를 허용할지 설정합니다. 값은 세 가지가 가능합니다. 

undefined: 기본값이며, 편집기에서 경고를 표시합니다. 

true: 사용되지 않은 코드 레이블을 무시합니다. 

false: 컴파일러가 오류를 보고합니다. 

#### baseUrl

baseUrl의 값은 문자열이며, TypeScript 프로젝트의 기준 디렉터리를 지정합니다. 

기본적으로 tsconfig.json의 위치를 기준 디렉터리로 하므로 일반적으로 이 속성을 사용할 필요가 없습니다. 

```json
{
    "compilerOptions": {
    "baseUrl": "./"
    }
} 
```

위 예에서 baseUrl은 현재 디렉터리 ./ 입니다. 그러면 다음 문장을 만났을 때 TypeScript는 ./ 를 기점으로 hello/world.ts를 찾습니다. 

```typescript
import { helloWorld } from "hello/world"; 
```

#### checkJs

checkJS는 JS 파일에 대해서도 타입 검사를 수행하도록 설정합니다. 이 속성을 켜면 allowJs도 자동으로 켜집니다. JS 스크립트 머리에 // @ts-check 명령을 추가한 것과 같습니다. 

```json
{
    "compilerOptions": {
    "checkJs": true
    }
} 
```

#### composite

composite는 특정 설정을 켜서 TypeScript 프로젝트가 증분 빌드를 할 수 있게 하며, 주로 incremental 속성과 함께 사용됩니다. 

#### declaration

declaration은 컴파일 시 각 스크립트에 대해 타입 선언 파일 .d.ts를 생성할지 설정합니다. 

```json
{
    "compilerOptions": {
    "declaration": true
    }
} 
```

#### declarationDir

declarationDir은 생성된 .d.ts 파일이 위치할 디렉터리를 설정합니다. 

```json
{
    "compilerOptions": {
    "declaration": true,
    "declarationDir": "./types"
    }
} 
```

#### declarationMap

declarationMap은 .d.ts 타입 선언 파일을 생성함과 동시에 대응하는 Source Map 파일도 생성하도록 설정합니다. 

```json
{
    "compilerOptions": {
    "declaration": true,
    "declarationMap": true
    }
} 
```

#### emitBOM

emitBOM은 컴파일 결과 파일 머리에 바이트 순서 표시 BOM을 추가할지 설정하며, 기본값은 false입니다. 

#### emitDeclarationOnly

emitDeclarationOnly는 컴파일 후 .d.ts 파일만 생성하고 .js 파일은 생성하지 않도록 설정합니다. 

#### esModuleInterop

esModuleInterop은 CommonJS와 ES6 모듈 사이의 일부 호환성 문제를 해결합니다. 

module 속성이 node16 또는 nodenext이면 esModuleInterop은 기본값이 true이고, 그 외의 경우 기본값은 false입니다. 

이 속성을 켜면 import 명령으로 CommonJS 모듈을 로드할 때 TypeScript가 호환성 문제가 존재하는지 엄격하게 검사합니다. 

```typescript
import * as moment from 'moment'
moment(); // 报错 
```

위 예에서 ES6 규격에 따르면 import * as moment 안의 moment는 객체이므로 함수처럼 호출할 수 없어서 두 번째 줄에서 오류가 발생했습니다. 

해결 방법은 위 문장을 고쳐 기본 인터페이스를 로드하도록 바꾸는 것입니다. 

```typescript
import moment from 'moment'
moment(); // 不报错 
```

esModuleInterop을 켜면 위 코드를 CommonJS 모듈 형식으로 컴파일할 때 몇 가지 보조 함수가 추가되어 컴파일된 코드의 동작이 올바르도록 보장합니다. 

주의하세요, esModuleInterop을 켜면 allowSyntheticDefaultImports가 자동으로 켜집니다. 

#### exactOptionalPropertyTypes

exactOptionalPropertyTypes는 선택적 속성에 undefined를 할당할 수 없도록 설정합니다. 

```typescript
// 打开 exactOptionalPropertyTypes
interface MyObj {
    foo?: 'A' | 'B';
}
let obj:MyObj = { foo: 'A' };
obj.foo = undefined; // 报错 
```

위 예에서 foo는 선택적 속성이며, exactOptionalPropertyTypes를 켜면 해당 속성에 명시적으로 undefined를 할당할 수 없습니다. 

#### forceConsistentCasingInFileNames

forceConsistentCasingInFileNames는 파일 이름의 대소문자 구분 여부를 설정하며, 기본값은 true입니다. 

#### incremental

incremental은 TypeScript 프로젝트 빌드 시 tsbuildinfo 파일을 생성하여 증분 빌드를 완료하게 합니다. 

#### inlineSourceMap

inlineSourceMap은 SourceMap 파일을 컴파일된 JS 파일에 기록하도록 설정하며, 그렇지 않으면 별도의 .js.map 파일이 생성됩니다. 

#### inlineSources

inlineSources는 원본 .ts 코드를 컴파일된 JS에 삽입하도록 설정합니다. 

이것은 sourceMap 또는 inlineSourceMap 중 최소 하나를 켜야 합니다. 

#### isolatedModules

isolatedModules는 현재 TypeScript 스크립트를 단일 모듈로 컴파일할 때 다른 스크립트의 타입 정보 부족으로 오류가 발생할지를 설정하며, 주로 비공식 컴파일 도구(예: Babel)가 단일 스크립트를 올바르게 컴파일하도록 돕습니다. 

#### jsx

jsx는 .tsx 파일을 어떻게 처리할지 설정합니다. 다음 다섯 가지 값을 가질 수 있습니다. 

preserve: jsx 문법을 그대로 유지하며, 출력 파일 이름은 .jsx입니다. 

react: <div /> 를 React.createElement("div") 로 컴파일하며, 출력 파일 이름은 .js입니다. 

react-native: jsx 문법을 그대로 유지하며, 출력 파일 확장자는 .js입니다. 

react-jsx: <div /> 를 _jsx("div") 로 컴파일하며, 출력 파일 이름은 .js입니다. 

react-jsxdev: react-jsx와 유사하지만 _jsx() 에 더 많은 개발 디버깅 항목을 추가하며, 출력 파일 이름은 .js입니다. 

```json
{
    "compilerOptions": {
    "jsx": "preserve"
    }
} 
```

#### lib

lib 값은 배열이며, 프로젝트가 로드해야 하는 TypeScript 내장 타입 설명 파일을 기술하며, 삼중 슬래시 지시문 /// <reference lib="" /> 와 작용이 같습니다. 

```json
{
    "compilerOptions": {
    "lib": ["dom", "es2021"]
    }
} 
```

TypeScript 내장 타입 설명 파일은 주로 다음과 같으며, 전체 목록은 TypeScript 소스를 참고하세요. 

ES2015 

ES6 

ES2016 

ES7 

ES2017 

ES2018 

ES2019 

ES2020 

ES2021 

ES2022 

. ESNext 

. DOM 

WebWorker 

ScriptHost 

#### listEmittedFiles

listEmittedFiles는 컴파일 시 터미널에 어떤 파일이 생성되었는지 표시하도록 설정합니다. 

```json
{
    "compilerOptions": {
    "listEmittedFiles": true
    }
} 
```

#### listFiles

listFiles는 컴파일 시 터미널에 이번 컴파일에 참여한 파일 목록을 표시하도록 설정합니다. 

```json
{
    "compilerOptions": {
    "listFiles": true
    }
} 
```

#### mapRoot

mapRoot는 SourceMap 파일의 위치를 기본 생성 위치가 아닌 곳으로 지정합니다. 

```json
{
    "compilerOptions": {
    "sourceMap": true,
    "mapRoot": "https://my-website.com/debug/sourcemaps/"
    }
} 
```

#### module

module은 컴파일 산출물의 모듈 형식을 지정합니다. 기본값은 target 속성과 관련이 있으며, target이 ES3 또는 ES5이면 기본값은 commonjs이고 그렇지 않으면 ES6/ES2015입니다. 

```json
{
    "compilerOptions": {
    "module": "commonjs"
    }
} 
```

다음 값을 가질 수 있습니다: none, commonjs, amd, umd, system, es6/es2015, es2020, es2022, esnext, node16, nodenext. 

#### moduleResolution

moduleResolution은 모듈 경로의 알고리즘, 즉 모듈을 어떻게 찾을지 결정합니다. 다음 네 가지 값을 가질 수 있습니다. 

node: Node.js의 CommonJS 모듈 알고리즘을 사용합니다. 

node16 또는 nodenext: Node.js의 ECMAScript 모듈 알고리즘을 사용하며, TypeScript 4.7부터 지원됩니다. 

classic: TypeScript 1.6 이전의 알고리즘이며, 새 프로젝트에는 권장하지 않습니다. 

bundler: TypeScript 5.0에서 추가된 옵션으로, 현재 코드가 다른 번들러(예: Webpack, Vite, esbuild, Parcel, rollup, swc)에 의해 처리됨을 나타내어 로딩 규칙을 완화하며, module을 es2015 이상으로 설정해야 하고, 자세한 내용은 이 기능을 추가한 PR 설명을 참고하세요. 

기본값은 module 속성과 관련이 있으며, module이 AMD, UMD, System 또는 ES6/ES2015이면 기본값은 classic이고, module이 node16 또는 nodenext이면 기본값은 이 두 값이며, 그 외의 경우 기본값은 Node입니다. 

#### moduleSuffixes

moduleSuffixes는 모듈의 접미사를 지정합니다. 

```json
{
    "compilerOptions": {
    "moduleSuffixes": [".ios", ".native", ""]
    }
} 
```

위 설정은 TypeScript가 import * as foo from "./foo"; 문장에 대해 다음 스크립트 ./foo.ios.ts, ./foo.native.ts, ./foo.ts를 검색하게 합니다. 

#### newLine

newLine은 개행 문자를 CRLF(Windows)로 할지 LF(Linux)로 할지 설정합니다. 

#### noEmit

noEmit은 컴파일 결과를 생성할지 설정합니다. 생성하지 않으면 TypeScript 컴파일은 순전히 타입 검사로만 사용됩니다. 

#### noEmitHelpers

noEmitHelpers는 컴파일 결과 파일에 TypeScript 보조 함수를 삽입하지 않고 외부에서 보조 함수를 도입하여 해결하도록 설정하며, 예를 들어 NPM 모듈 tslib을 사용합니다. 

#### noEmitOnError

noEmitOnError는 컴파일 오류가 발생하면 컴파일 산출물을 생성하지 않도록 지정하며, 기본값은 false입니다. 

#### noFallthroughCasesInSwitch

noFallthroughCasesInSwitch는 break 문(또는 return과 throw 문)이 없는 switch 분기에 대해 오류를 보고할지 설정합니다. 즉 case 코드 안에 반드시 종결 문(예: break)이 있어야 합니다. 

#### noImplicitAny

noImplicitAny는 어떤 표현식에 명확한 타입 설명이 없고 컴파일러가 구체적인 타입을 추론할 수 없을 때 이를 any 타입으로 추론하는 것을 허용할지 설정합니다. 

이것은 불리언이며 기본값은 true입니다. 즉 any 타입으로 추론되면 오류를 보고합니다. 

#### noImplicitReturns

noImplicitReturns는 함수가 어떤 경우에도 반드시 값을 반환해야 하는지, 즉 함수에 반드시 return 문이 있어야 하는지 설정합니다. 

#### noImplicitThis

noImplicitThis는 this가 any 타입으로 추론되면 오류를 보고할지 설정합니다. 

#### noUnusedLocals

noUnusedLocals는 사용되지 않은 지역 변수를 허용할지 설정합니다. 

#### noUnusedParameters

noUnusedParameters는 사용되지 않은 함수 매개변수를 허용할지 설정합니다. 

#### outDir

outDir은 컴파일 산출물을 저장할 디렉터리를 지정합니다. 지정하지 않으면 컴파일된 .js 파일은 대응하는 .ts 파일과 같은 위치에 저장됩니다. 

#### outFile

outFile은 모든 비모듈 전역 파일을 하나의 파일 안에 컴파일하도록 설정합니다. module 속성이 None, System, AMD일 때만 유효하며, CommonJS 또는 ES6 모듈을 번들링하는 데는 사용할 수 없습니다. 

#### paths

paths는 모듈 이름과 모듈 경로의 매핑, 즉 TypeScript가 require 또는 imports 문으로 로드하는 모듈을 어떻게 가져올지 설정합니다. 

paths는 baseUrl을 기반으로 로드하므로 반드시 후자도 함께 설정해야 합니다. 

```json
{
    "compilerOptions": {
    "baseUrl": "./",
    "paths": {
    "b": ["bar/b"]
    }
    }
} 
```

와일드카드 "*"도 사용할 수 있습니다. 

```json
{
    "compilerOptions": {
    "baseUrl": "./",
    "paths": {
    "@bar/*": ["bar/*"]
    }
    }
} 
```

#### preserveConstEnums

preserveConstEnums는 const enum 구조를 유지하고 상수값으로 대체하지 않습니다. 

```json
{
    "compilerOptions": {
    "preserveConstEnums": true
    }
} 
```

#### pretty

pretty는 터미널의 컴파일 정보 출력을 보기 좋게 할지 설정하며, 기본값은 true입니다. 

#### removeComments

removeComments는 TypeScript 스크립트 안의 주석을 제거하며, 기본값은 false입니다. 

#### resolveJsonModule

resolveJsonModule은 import 명령으로 JSON 파일을 가져오도록 허용합니다. 

#### rootDir

rootDir은 소스 스크립트가 위치한 디렉터리를 설정하며, 주로 컴파일 후 스크립트 구조와 관련이 있습니다. rootDir에 대응하는 디렉터리 아래의 모든 스크립트는 출력 디렉터리 안의 최상위 스크립트가 됩니다. 

#### rootDirs

rootDirs는 여러 다른 디렉터리를 하나의 가상 디렉터리로 병합하여 모듈 위치 파악을 돕습니다. 

```json
{
    "compilerOptions": {
    "rootDirs": ["bar", "foo"]
    }
} 
```

위 예에서 rootDirs는 bar와 foo를 하나의 가상 디렉터리로 구성합니다. 

#### sourceMap

sourceMap은 컴파일 시 SourceMap 파일을 생성할지 설정합니다. 

#### sourceRoot

sourceRoot는 SourceMap 안에서 TypeScript 소스 파일의 위치를 설정합니다. 

```json
{
    "compilerOptions": {
    "sourceMap": true,
    "sourceRoot": "https://my-website.com/debug/source/" 
    }
} 
```

#### strict

strict는 TypeScript의 엄격 검사를 켜는 데 사용됩니다. 값은 불리언이며 기본값은 꺼짐입니다. 

```json
{
    "compilerOptions": {
    "strict": true
    }
} 
```

이 설정은 다음의 일련의 설정을 동시에 켜는 것과 같습니다. 

alwaysStrict 

strictNullChecks 

strictBindCallApply 

strictFunctionTypes 

strictPropertyInitialization 

noImplicitAny 

noImplicitThis 

useUnknownInCatchVariables 

strict를 켤 때 그중 하나를 개별적으로 끌 수 있습니다. 

```json
{
    "compilerOptions": {
    "strict": true,
    "alwaysStrict": false
    }
} 
```

#### strictBindCallApply

strictBindCallApply는 함수의 call(), bind(), apply() 세 메서드에 대해 타입 검사를 할지 설정합니다. 

strictBindCallApply 컴파일 옵션을 켜지 않으면 컴파일러는 위 세 메서드에 대해 타입 검사를 하지 않으며, 매개변수 타입이 모두 any이므로 어떤 매개변수를 전달해도 컴파일 오류가 발생하지 않습니다. 

```typescript
function fn(x: string) {
    return parseInt(x);
}

// strictBindCallApply:false
const n = fn.call(undefined, false);
// 以上不报错 
```

#### strictFunctionTypes

strictFunctionTypes는 함수에 대해 더 엄격한 매개변수 검사를 허용합니다. 구체적으로 함수 B의 매개변수가 함수 A 매개변수의 하위 타입이라면 함수 B는 함수 A를 대체할 수 없습니다. 

```typescript
function fn(x:string) {
    console.log('Hello, ' + x.toLowerCase());
}

type StringOrNumberFunc = (ns:string|number) => void;

// 打开 strictFunctionTypes，下面代码会报错
let func:StringOrNumberFunc = fn; 
```

위 예에서 함수 fn()의 매개변수는 StringOrNumberFunc 매개변수의 부분집합이므로 fn은 StringOrNumberFunc를 대체할 수 없습니다. 

#### strictNullChecks

strictNullChecks는 null과 undefined에 대해 엄격한 타입 검사를 하도록 설정합니다. strict 속성을 켜면 이 항목은 자동으로 true가 되고 그렇지 않으면 false입니다. 

```typescript
let value:string;
// strictNullChecks:false
// 下面语句不报错
value = null; 
```

켜기만 하면 null 또는 undefined를 명시적으로 검사해야 한다고 이해할 수 있습니다. 

```typescript
function doSomething(x:string|null) {
    if (x === null) {
    // do nothing
    } else {
    console.log("Hello, " + x.toUpperCase());
    }
} 
```

#### strictPropertyInitialization

strictPropertyInitialization은 클래스의 인스턴스 속성을 모두 초기화해야 하도록 설정하며, 다음 몇 가지 경우를 포함합니다. 

undefined 타입으로 설정 

명시적 초기화 

생성자에서 할당 

주의하세요, 이 속성을 사용하는 동시에 strictNullChecks를 켜야 합니다. 

```typescript
// strictPropertyInitialization: true
class User {
    // 报错，属性 username 没有初始化
    username: string;
} 

// 解决方法一
class User {
    username = '张三';
}

// 解决方法二
class User {
    username:string|undefined;
}

// 解决方法三
class User {
    username:string;

    constructor(username:string) {
    this.username = username;
    }
}

// 或者
class User {
    constructor(public username:string) {}

}

// 解决方法四：赋值断言
class User {
    username!:string;

    constructor(username:string) {
    this.initialize(username);
    }

    private initialize(username:string) {
    this.username = username;
    }
} 
```

#### suppressExcessPropertyErrors

suppressExcessPropertyErrors는 객체 리터럴의 초과 매개변수 오류를 끕니다. 

#### target

target은 컴파일된 JavaScript 코드의 ECMAScript 버전을 지정하며, 예를 들어 es2021이고 기본값은 es3입니다. 

다음 값을 가질 수 있습니다. 

. es3 

es5 

es6/es2015 

es2016 

es2017 

es2018 

es2019 

es2020 

es2021 

es2022 

esnext 

주의하세요, 컴파일 대상 버전이 너무 오래되면 예를 들어 "target": "es3"이면 일부 문법을 컴파일할 수 없어 tsc 명령이 오류를 보고합니다. 

#### traceResolution

traceResolution은 컴파일 시 터미널에 모듈 해석의 구체적인 단계를 출력하도록 설정합니다. 

```json
{
    "compilerOptions": {
    "traceResolution": true
    }
} 
```

#### typeRoots

typeRoots는 타입 모듈이 위치한 디렉터리를 설정하며, 기본값은 node_modules/@types이고 해당 디렉터리 안의 모듈은 자동으로 컴파일에 추가됩니다. 이 속성을 지정하면 더 이상 기본값인 node_modules/@types 안의 타입 모듈을 사용하지 않습니다. 

이 속성의 값은 배열이며, 배열의 각 멤버가 하나의 디렉터리이고 그 경로는 tsconfig.json 위치를 기준으로 합니다. 

```json
{
    "compilerOptions": {
    "typeRoots": ["./typings", "./vendor/types"]
    }
} 
```

#### types

기본적으로 typeRoots 디렉터리 아래의 모든 모듈이 자동으로 컴파일에 추가되지만, types 속성을 지정하면 그중 나열된 모듈만 자동으로 컴파일에 추가됩니다. 

```json
{
    "compilerOptions": {
    "types": ["node", "jest", "express"]
    }
} 
```

위 설정은 기본적으로 ./node_modules/@types/node, ./node_modules/@types/jest 

및 ./node_modules/@types/express만 자동으로 컴파일에 추가되고, 다른 node_modules/@types/ 디렉터리 아래의 모듈은 컴파일에 추가되지 않음을 나타냅니다. 

"types": [] 이면 모든 @types 모듈을 자동으로 컴파일에 추가하지 않음을 나타냅니다. 

#### useUnknownInCatchVariables

useUnknownInCatchVariables는 catch 문이 포착한 try에서 던진 반환값 타입을 any에서 unknown으로 바꾸도록 설정합니다. 

```typescript
try {
    someExternalFunction();
} catch (err) {
    err; // 类型 any
} 
```

위 예에서 기본적으로 catch 문의 매개변수 err 타입은 any입니다. 즉 어떤 값이든 될 수 있습니다. 

useUnknownInCatchVariables를 켜면 err의 타입은 던져진 오류가 unknown 타입이 됩니다. 이로 인한 변화는 err를 사용하기 전에 반드시 그 타입을 좁혀야 하며 그렇지 않으면 오류가 발생한다는 것입니다. 

```typescript
try {
    someExternalFunction();
} catch (err) {
    if (err instanceof Error) {
    console.log(err.message);
    }
} 
```