---
title: TypeScript 学習ノート
link: typescript-comprehensive-guide
sticky: true
catalog: true
lang: ja
date: 2026-06-12 15:30:00
description: 発展の歴史、基本文法から、ジェネリクス・条件型・infer などの高度な型までを網羅した、TypeScript の講座ノートです。
tags:
  - フロントエンド
  - TypeScript
  - ノート
categories:
  - ノート
  - フロントエンド
  - TypeScript
---


## 1. <span style="color: #1f2937;">TypeScript を知る</span>

### 1. <span style="color: pink;">発展史</span>

<span style="color: #4CAF50;">TypeScript は JavaScript のスーパーセットです</span>。ECMAScript 6 標準（ES6 チュートリアル）をサポートします。

TypeScript は Microsoft が開発した自由かつオープンソースのプログラミング言語です。

TypeScript の設計目標は大規模アプリケーションの開発であり、純粋な JavaScript にコンパイルでき、コンパイルされた JavaScript はあらゆるブラウザ上で動作します。

中国語公式サイト：https://ts.nodejs.cn/

2013 年、Microsoft の Visual Studio 2013 が TypeScript 言語を標準でサポートし始めました。

2014 年、TypeScript 1.0 がリリースされました。同年、コードリポジトリは GitHub に移されました。

2016 年、TypeScript 2.0 がリリースされ、多くの重要な構文機能が導入されました。

2018 年、TypeScript 3.0 がリリースされました。

2020 年、TypeScript 4.0 がリリースされました。

2023 年、TypeScript 5.0 がリリースされました。

### 1. <span style="color: pink;">JavaScript は<span style="color: #FF9800;">**動的型付け**</span>、<span style="color: #FF9800;">**弱い型付け**</span>の言語です</span>

<span style="color: #FF9800;">**動的型付け**</span>とは、実行時に初めて型チェックを行うことであり、このような言語の型エラーはしばしば実行時エラーにつながります。JavaScript はインタープリタ型言語であり、コンパイル段階がないため、<span style="color: #FF9800;">**動的型付け**</span>です。以下のコードは実行時に初めてエラーになります：

### 2. <span style="color: pink;">TypeScript は<span style="color: #FF9800;">**静的型付け**</span>です</span>

<span style="color: #FF9800;">**静的型付け**</span>とは、コンパイル段階で各変数の型を確定できることであり、このような言語の型エラーはしばしば構文エラーにつながります。TypeScript は実行前に JavaScript へコンパイルする必要があり、コンパイル段階で型チェックを行うため、TypeScript は<span style="color: #FF9800;">**静的型付け**</span>です。

### 3. <span style="color: pink;">インストール</span>

```bash
npm install -g typescript 
```

JavaScript の実行環境（ブラウザと Node.js）は TypeScript のコードを理解できません。そのため、TypeScript プロジェクトを実行するには、まず JavaScript コードに変換しなければならず、このコード変換の過程を「コンパイル」と呼びます。TypeScript 公式が提供するコンパイラは tsc と呼ばれ、TypeScript スクリプトを JavaScript スクリプトにコンパイルできます。

インストール完了後、正常にインストールされたか確認します。

```typescript
$ tsc -v
Version 5.1.6 
```

## 2. <span style="color: #1f2937;">TS を使う</span>

通常、TypeScript コードファイルの拡張子として .ts を使用します。

次に、以下のコマンドを実行して TypeScript を JavaScript コードに変換します：

```typescript
tsc app.ts
//
tsc app.ts -w //不需要每次重复执行编译命令 
```

実行過程は以下の通りです。

![](/img/notes/4253077211849b4f8a43ae582157de3fdd8a478a432538e4a343a755be081d6a.jpg)

## 3. <span style="color: #1f2937;"><span style="color: #FF9800;">**プリミティブデータ型**</span></span>

1.<span style="color: #FF9800;">**プリミティブデータ型**</span>：boolean number string undefined null symbol

2.オブジェクト型：オブジェクト（object）、配列（Array）、タプル（Tuple）、列挙型（enum）、関数（function）

3.その他の型：any、never unknown void 値型

typescript では変数を宣言する際に値の型を宣言する必要があります。以下の通りです。

`let 変数名: 型 = データ`

:::tip
注意：上記すべての型名は**小文字**であり、先頭が大文字の Number、String、Boolean などは JavaScript 言語では組み込みオブジェクトであり、型名ではありません。
:::

<span style="color: #FF9800;">**プリミティブデータ型**</span>の宣言方法の例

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

## 4. <span style="color: #1f2937;">その他の型</span>

### 1. <span style="color: pink;">any 型</span>

:::warning
any は任意の型を表し、自由に代入できます。変数の型を `any` に設定することは、その変数に対する**型チェックを無効にする**ことに相当します。変数を宣言する際に型を設定しない場合も、実際には `any` 型になります。

> **開発では `any` の使用は推奨されません。型保護を失ってしまいます。**
:::
 
### 2. <span style="color: pink;">unknown 型</span>

:::info
`unknown` は `any` に比べて**安全**です——型の絞り込みを通さなければ使用できません。
:::

unknown を正常に使用するには、操作が正当であることを保証しなければなりません。

```typescript
let a:unknown=5;
if(typeof(a)=="number") {
    console.log(a*2)
} else if(typeof(a)=="string") {
    a.substring(1)
} 
```

### 3. <span style="color: pink;">never 型</span>

never は決して戻り値を持たない型を表します。例えば例外を投げる場合や無限ループの場合、その関数は永遠に実行が終わらず、戻り値を持つことはありえません。

### 4. <span style="color: pink;">値型</span>

TypeScript では、単一の値も一種の型であり、「値型」と呼ばれます。

```typescript
let a:123=123
let b:"hello"="hello" 
```

## 5. <span style="color: #1f2937;">tsconfig.json ファイルについて</span>

tsconfig.json ファイルは TypeScript プロジェクトの設定ファイルです。tsconfig.json ファイルを通じて、コンパイラのオプションを指定し、TypeScript のコンパイル動作をカスタマイズできます。

プロジェクトのルートディレクトリに置きます。

tsconfig.json ファイルは主に tsc コンパイラが使用します。

以下のコマンドを実行して tsconfig.json ファイルを生成します。

```typescript
tsc --init 
```

以下はよく使われる設定です：

`compilerOptions`（コンパイラオプション）は `tsconfig.json` で最もよく使われる設定項目です：

| オプション | 説明 |
|------|------|
| `target` | コンパイル後の ECMAScript バージョン |
| `module` | モジュールシステム（CommonJS、ES2015 など） |
| `outDir` | コンパイル後の JS ファイルの出力ディレクトリ |
| `sourceMap` | ソースマップファイルを生成するかどうか |
| `strict` | 厳格モードを有効にするかどうか |
| `include` / `exclude` | 含める/除外するファイル |
| `baseUrl` / `paths` | モジュール解決とパスエイリアス |
| `references` | 他の TypeScript プロジェクトを参照する |
| `files` | コンパイル対象ファイルを手動で指定するリスト |

## 6. <span style="color: #1f2937;">配列とタプル</span>

### 1. <span style="color: pink;">配列</span>

ts では、配列内のすべてのメンバーの型は同じでなければならず、個数は不定でかまいません。

配列の宣言構文：

`let arr:型[] = []`

または

`let arr: Array<型> = []`  // この書き方は本質的に<span style="color: #FF9800;">**ジェネリクス**</span>に属します

使用例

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

### 2. <span style="color: pink;">タプル</span>

タプルは異なる型の要素を含むことができ、各要素はあらかじめ定義された位置を持ちます。各要素ごとに型を規定する必要があります。

`let arr: [型1, 型2] = [データ1, データ2]`

```typescript
let arr:[string, number, boolean] = ["A", 123, true]
//先声明再赋值
let arr2:[boolean, string]

arr2[0] = true;
arr2[1] = "123"

//如果后续通过任何方法向数组添加数据，也可以，后添加的数据是前面每个数据的<span style="color: #FF9800;">**联合类型**</span>
arr2.push("123") 
```

## 7. <span style="color: #1f2937;">オブジェクト</span>

オブジェクトについては、オブジェクト全体の型を限定するのではなく、オブジェクト内の各プロパティの型を限定すべきです。

基本構文

```typescript
let obj: {name:string, age:number} = {name:"小明", age:18} 
```

例

```typescript
let a:{age:number,name:string}={name:"张三",age:18}
//先声明再赋值
let a2:{salary:number,address:string}
a2={salary:3500,address:"北京"}
//添加属性
a2.salary=4500 
```

### 1. <span style="color: pink;">オプショナルプロパティ</span>

プロパティ名の後ろに疑問符を付けると、そのプロパティは任意（あってもなくてもよい）であることを表します。1 つのオブジェクトには任意の数のオプショナルプロパティを含められます。

```typescript
let a:{name:string,age?:number}
a={name:"hello"} //正常执行，因为age可以不给 
```

### 2. <span style="color: pink;">任意プロパティ</span>

あるオブジェクトに a プロパティだけは必ず持たせ、他のプロパティはあってもなくてもよいようにしたい場合。

```typescript
let a: {name:string,[propName:string]:any}
//propName代表属性名，肯定是字符串，propName只是形参，可以换成别的名字 任意属性只有一个没有多个，它代表了其他的所有属性
//任意属性的类型一定是其他类型（包含可选属性）的父类
a = {name:"张三",age:18,salary:3500} 
```

練習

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

### 3. <span style="color: pink;">読み取り専用プロパティ</span>

オブジェクトのプロパティの前に readonly を付けると、そのプロパティは参照のみ可能で変更できないことを表します。1 つのオブジェクトには任意の数の読み取り専用プロパティを持たせられます。

```typescript
let obj: {readonly name:string,age:number}
obj = {name:"小红",age:18}
obj.age = 20; // 正确
obj.name="哈哈" // 错误，因为是只读的 
```

## 4. <span style="color: #1f2937;">組み込みオブジェクトについて</span>

```typescript
let b: Boolean = new Boolean(1);
let e: Error = new Error('Error occurred');
let d: Date = new Date();
let r: RegExp = /[a-z]/;
let body: HTMLElement = document.body;
let allDiv: NodeList = document.querySelectorAll('div'); 
```

## 8. <span style="color: #1f2937;">関数</span>

### 1. <span style="color: pink;">基本的な使い方</span>

関数の型宣言では、関数を宣言する際に引数の型と戻り値の型を指定する必要があります。

```typescript
function fn(m:number,n:string):string{
    return n+m
} 
```

戻り値がない場合は void 型です。

```typescript
function fn(m:number, n:string):void {
    console.log(m+n)
} 
```

変数への代入という形で関数を宣言する

```typescript
let fn=function(m:number,n:string):void{console.log(m+n)}
//换成箭头函数的写法
let fn=(m:number,n:string):void=>{console.log(m+n)} 
```

関数の型を単独で定義する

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

実際には、上記のコードは等号の右側の匿名関数に対してのみ型定義を行っており、等号の左側の fn は代入操作によって<span style="color: #FF9800;">**型推論**</span>されて推論されたものです。fn に手動で型を追加する必要がある場合は、次のようになります：

```typescript
let fn:(m:number,n:string)=>void=(m:number,n:string):void=>{console.log(m+n)} 
```

:::tip
**業務で関数を宣言する場合は、`function` キーワードで宣言する方式がより推奨されます。**
:::
 
### 2. <span style="color: pink;">オプショナル引数</span>

ある引数がオプションである場合、引数の後ろに疑問符を付けます。

1 つの関数に複数のオプショナル引数を持たせられます。

注意すべきは、オプショナル引数は必ず必須引数の後ろに置かなければならないことです。言い換えると、オプショナル引数の後ろに必須引数を置くことは許されません：

```typescript
function fn(m:number, n?:string):void {
    console.log(m+n)
}
fn(8) 
```

### 3. <span style="color: pink;">引数の省略</span>

関数の実引数の個数は、型で指定された引数の個数より少なくてもかまいませんが、多くすることはできません。つまり、TypeScript は引数の省略を許可します。

```typescript
let fn:(a:number, b:number) => number;
fn = (a:number) => a; // 正确
fn = (a:number, b:number, c:number) => a; // 错误 
```

これは、JavaScript の関数が宣言時に余分な引数を持つことが多く、実際の使用時には一部の引数だけを渡せばよいためです。

例えば、配列の forEach() メソッドの引数は関数であり、その関数はデフォルトで 3 つの引数 (item, index, array) => void を持ちますが、実際には多くの場合最初の引数 (item) => void しか使いません。

そのため、TypeScript は関数に渡す引数が不足していても許可します。

### 4. <span style="color: pink;">rest 引数</span>

rest 引数は関数の残りのすべての引数を表し、配列（残りの引数の型が同じ）にも、タプル（残りの引数の型が異なる）にもなります。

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

## 9. <span style="color: #1f2937;"><span style="color: #FF9800;">**ユニオン型**</span></span>

<span style="color: #FF9800;">**ユニオン型**</span>（Union Types）は、値が複数の型のいずれかになりうることを表します。

```typescript
//<span style="color: #FF9800;">**联合类型**</span>使用 | 分隔每个类型。
var val:string|number |string[] | ()=>number
val = 12 //ok
val = "hello" //ok 
```

そのため、以前に異なるデータを格納する配列を定義した際にも、<span style="color: #FF9800;">**ユニオン型**</span>を使用できます。

```typescript
const arr: (number | string)[ ] = [1, "string", 2]; 
```

特に、<span style="color: #FF9800;">**ユニオン型**</span>のプロパティやメソッドにアクセスする場合：

TypeScript が<span style="color: #FF9800;">**ユニオン型**</span>の変数が一体どの型なのか分からない場合、

<span style="color: #FF9800;">**ユニオン型**</span>のすべての型に共通するプロパティやメソッドにのみアクセスできます：

```typescript
function getLength(something: string | number): number {
    return something.length;
}

// index.ts(2,22): error TS2339: Property 'length' does not exist on type 'string | number'.
// Property 'length' does not exist on type 'number' 
```

string と number の共通プロパティへのアクセスは問題ありません。

```typescript
function getString(something: string | number): string {
    return something.toString();
} 
```

<span style="color: #FF9800;">**ユニオン型**</span>の書き方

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

## 10. <span style="color: #1f2937;"><span style="color: #FF9800;">**型エイリアス**</span></span>

TypeScript において、<span style="color: #FF9800;">**型エイリアス**</span>は既存の型に新しい名前を付けるものです。コードの可読性と保守性を高め、型定義の重複を減らすために使用できます。

最も基本的な使い方

```typescript
type MyString = string;
let a:MyString="hello" 
```

//type キーワードは、プリミティブ値、<span style="color: #FF9800;">**ユニオン型**</span>、タプル、および私たちが定義したあらゆる型に別名を付けられます

```typescript
type Add = (x: number, y: number) => number;
let add: Add = (arg1: string, arg2: string): string => arg1 + arg2; // error 不能
将类型“(arg1: string, arg2: string) => string”分配给类型“Add”
type Directions = 'up' | 'Down' | 'Left' | 'Right'
let toWhere : Directions = 'Down' 
```

オブジェクト配列で<span style="color: #FF9800;">**型エイリアス**</span>を使用する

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

以前の<span style="color: #FF9800;">**ユニオン型**</span>の書き方と組み合わせる

```typescript
type A={name:string}
type B=number
type C=A|B|"哈哈"|string
let str:C=8 
```

## 11. <span style="color: #1f2937;"><span style="color: #FF9800;">**型推論**</span></span>

型を明確に指定しない場合、TypeScript は<span style="color: #FF9800;">**型推論**</span>（Type Inference）のルールに従って型を推論します。

以下のコードは型を指定していませんが、コンパイル時にエラーになります：

```typescript
let a=1;
a="hello" //error: Type 'string' is not assignable to type 'number'. 
```

定義時に代入がない場合、その後代入があってもなくても any 型と推論され、まったく型チェックされません：

```typescript
let a;
a="hello"; //正确
a=7; //正确 
```

関数の引数の<span style="color: #FF9800;">**型推論**</span>

```typescript
function fn(x,y){ //x y被推断为any console.log(x+y) } 
```

## 12. <span style="color: #1f2937;">typeof と keyof 演算子</span>

## 1. <span style="color: #1f2937;">typeof</span>

JavaScript では、typeof 演算子は 8 種類の結果しか返せず、しかもすべて文字列です。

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

TypeScript は typeof 演算子を型演算に移植しました。その被演算子は依然として値ですが、返されるのは文字列ではなく、その値の TypeScript の型です。

```typescript
const a = { x: 0 };
type T0 = typeof a; // { x: number }
type T1 = typeof a.x; // number 
```

ts の typeof は、既存の値から値の型を取得し、コードの記述を簡素化します。

```typescript
const myVariable = 42;
type MyVariableType = typeof myVariable; // MyVariableType 的值为 "number" 
```

### 2. <span style="color: pink;">keyof</span>

keyof 演算子はオブジェクト型を引数として受け取り、そのオブジェクトのすべてのキー名からなる<span style="color: #FF9800;">**ユニオン型**</span>を返します。

keyof <span style="color: #FF9800;">**型エイリアス**</span>

```typescript
keyof {} 
```

練習

```typescript
type Person={name:string,age:number}
type MyType=keyof Person //name|age
//type MyType=keyof {name:string,age:number} //name|age
let a:MyType="name" 
```

## 13. <span style="color: #1f2937;"><span style="color: #FF9800;">**マップ型**</span></span>

<span style="color: #FF9800;">**マップ型**</span>：古い型に基づいて新しい型（オブジェクト型）を作成し、重複を減らして開発効率を高めます。

<span style="color: #FF9800;">**マップ型**</span>は<span style="color: #FF9800;">**型エイリアス**</span>でのみ使用でき、インターフェースでは使用できません。

in の後ろに続くのは<span style="color: #FF9800;">**ユニオン型**</span>で、keyof によって生成された<span style="color: #FF9800;">**ユニオン型**</span>でもかまいません。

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

オプショナルプロパティと組み合わせて使用する

```typescript
type My="a" | "b" | "c"
type MyType={{key in My} // {a?:number, b?:number, c?:number}
let obj:MyType={a:123} 
```

読み取り専用プロパティと組み合わせて使用する

```typescript
type My="a" | "b" | "c"
type MyType={readonly [key in My]:number} // {readonly a:number, readonly b:number, readonly c:number}
let obj:MyType={a:123,b:2,c:88}
obj.a=888 // 报错 
```

## 14. <span style="color: #1f2937;">インターフェース</span>

### 1. <span style="color: pink;">基本的な使い方</span>

TypeScript では、インターフェース（Interfaces）を使用してオブジェクトの型を定義します。

以前はオブジェクト型を {name:string,age:number} のような形式で定義していました。

しかし他のオブジェクトも同じ構造である場合、オブジェクトごとにこの型を再宣言するわけにはいかないので、インターフェースを使う必要があります。

インターフェースは実質的にテンプレートを定義するようなもので、以後宣言するオブジェクトはこのテンプレートの要件に従う必要があります。

```typescript
interface Person{
    name:string,
    age:number,
    salary:number
}
let obj:Person={name:"张三",age:18,salary:3500} 
```

インターフェースでも読み取り専用プロパティ、オプショナルプロパティ、任意プロパティをサポートします。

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

## 2. <span style="color: #1f2937;">インターフェースの継承</span>

新しいインターフェースを作成する必要があり、その新しいインターフェースの内容の一部が既存のインターフェースで定義済みである場合、直接継承でき、再定義する必要はありません。

構文：

```typescript
interface 接口名 extends 另一个接口名 
```

インターフェースの継承が存在する場合、そのインターフェースを実装するオブジェクトは、そのインターフェースおよびそれが継承したインターフェースのすべてのプロパティを同時に実装しなければなりません。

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

1 つのインターフェースは複数のインターフェースに継承され、同様に 1 つのインターフェースも複数のインターフェースを継承でき、複数のインターフェースはカンマで区切ります。

複数のインターフェースを継承する場合、継承した各インターフェースで定義されたプロパティを同時に実装しなければなりません。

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

多層継承：そのインターフェース、継承したインターフェース、およびインターフェースを継承したインターフェースを実装する必要があります。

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

## 3. <span style="color: #1f2937;">同名のインターフェースはマージされる</span>

同じ名前のインターフェースは衝突せず、1 つにマージされます。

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

## 4. <span style="color: #1f2937;">インターフェースで<span style="color: #FF9800;">**ユニオン型**</span>を使用する</span>

```typescript
interface Person{
    name:string,
    age:number,
    address:string
    hobby:string[] | ( ()=>void)
} 
```

## 5. <span style="color: #1f2937;">インターフェースは配列の定義にも使用できる</span>

ただし推奨されません。配列を定義する場合は、以前説明した方式を優先してください。

```typescript
interface MyArr{
    [index:number]:string
}
let arr:MyArr = ["@", "3"] 
```

## 6. <span style="color: #1f2937;">インターフェースは関数も定義できる</span>

```typescript
interface MyArr{
    (a:number):number
}
let fn:MyArr=function(a:number){return 123} 
```

## 7. <span style="color: #1f2937;">インターフェースと<span style="color: #FF9800;">**型エイリアス**</span>の違い</span>

interface と type の違いは以下の点があります：

| 特性 | `type` | `interface` |
|------|--------|-------------|
| 非オブジェクト型を表現 | ✅ 可能 | ❌ オブジェクト型のみ表現可能 |
| 継承 | ❌ 非サポート（`&` で交差） | ✅ `extends` をサポート |
| 同名マージ | ❌ エラー | ✅ 自動マージ |
| マップ型 | ✅ サポート | ❌ 非サポート |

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

## 15. <span style="color: #1f2937;"><span style="color: #FF9800;">**インターセクション型**</span></span>

<span style="color: #FF9800;">**インターセクション型**</span>（Intersection Types）は複数の型を組み合わせて、すべての型の特性を含む新しい型を生成します。複数の型をより大きな 1 つの型にマージし、新しい型がすべての元の型のメンバーを持つと理解できます。インターセクション型は & 記号で表します。

```typescript
type Person={name:string,age:number}
type Emp={salary:number,address:string}
type C=Person&Emp&{height:number}
let obj:C={name:"张三",age:18,salary:3500,address:"beijing",height:180} 
```

```typescript
type C=string&number 
```

## 16. <span style="color: #1f2937;">型アサーション</span>

### 1. <span style="color: pink;">基本的な使い方</span>

型アサーションとは、このデータは間違いなく文字列だと私が明確に分かっているので、コンパイラに検査しなくてよいと伝えることです。

構文：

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

## 2. <span style="color: #1f2937;">.<span style="color: #FF9800;">**ユニオン型**</span>をそのうちの 1 つの型としてアサートする</span>

TypeScript が<span style="color: #FF9800;">**ユニオン型**</span>の変数が一体どの型なのか分からない場合、<span style="color: #FF9800;">**ユニオン型**</span>のすべての型に共通するプロパティやメソッドにのみアクセスできます。

```typescript
// type C=string|number
function fn(m:string|number){
    (m as string).substring(1)
}
fn(100)//错误 
```

:::warning
**型アサーションは TypeScript コンパイラを欺くことしかできず**、エラーを出さなくするだけで、**実行時エラーは避けられません**。アサーションの使用は慎重に！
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

事例

```typescript
let student = {} as {name: string}
student.name = "张三" 
```

## 3. <span style="color: #1f2937;">任意の型を any としてアサートする</span>

```typescript
let num:number=1;
console.log((num as any).length) 
```

### 4. <span style="color: pink;">any を任意の型としてアサートする</span>

```typescript
let a:any=5;
console.log((a as number).length) // 报错 
```

### 5. <span style="color: pink;">親クラスを子クラスとしてアサートする</span>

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

### 6. <span style="color: pink;">非 null アサーション</span>

```typescript
type MyFn=() => number
function fn(m:MyFn | undefined){
    let num = m!()
    let num2 = m() // 错误写法
} 
```

### 7. <span style="color: pink;">二重アサーション（非推奨）</span>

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

## 17. <span style="color: #1f2937;">enum 列挙型</span>

### 1. <span style="color: pink;">基本的な使い方</span>

列挙型（enum）は、名前付きの数値定数を定義するために使用します。ある要素に固定のいくつかの値から選択できる場合、Enum を使ってコードの可読性と保守性を改善できます。

文字列をデータベースに保存すると比較的大きくなります。

よくあるのは、バックエンド開発と取り決めた注文の状態として、開始が 0、未決済が 1、配送中が 2、配送完了が 3、受領済みが 4 といった場面です。このような純粋な数値はコードの可読性を欠きます。列挙型はこうした場面で使います。<span style="color: #4CAF50;">列挙型を使えば、意味のある名前の定数を定義できます。列挙型を使うことで意図を明確に表現できます。TypeScript は数値ベースの列挙型と文字列ベースの列挙型をサポートします。

列挙型はデフォルトで最初の項目の値が 0 で、以下同様にそれぞれ +1 されます。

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

Start = 1 だけを書いた場合、後続の列挙変数はインクリメントされます。

=1 を書かなければ、デフォルトの初期値は 0 で、順にインクリメントされます。

### 列挙型が解決した問題

:::info
**列挙型の価値：**
1. 数値をそのまま使うと意味が分からない
2. 文字をそのまま使うと、第一に綴り間違いが起きやすく、第二にデータの保存サイズが大きすぎる
3. 列挙型を使う方が便利
:::

### 2. <span style="color: pink;">手動での値の割り当て</span>

```typescript
enum Days {Sun = 7, Mon = 1, Tue, Wed, Thu, Fri, Sat};
console.log(Days["Sun"] === 7); // true
console.log(Days["Mon"] === 1); // true
console.log(Days["Tue"] === 2); // true
console.log(Days["Sat"] === 6); // true 
```

上記の例では、手動で値を割り当てていない列挙項目は、前の列挙項目に続いてインクリメントされます。

手動で値を割り当てていない列挙項目が手動で割り当てた値と重複しても、TypeScript はそれに気づきません：

```typescript
enum Days {Sun = 3, Mon = 1, Tue, Wed, Thu, Fri, Sat};
console.log(Days["Sun"] === 3); // true
console.log(Days["Wed"] === 3); // true
console.log(Days[3] === "Sun"); // false
console.log(Days[3] === "Wed"); // true 
```

手動割り当ての実際の使用場面は、数値に特別な要件がある場合に適しています。

```typescript
enum Status {
    Success = 200,
    NotFound = 404,
    Error = 500
} 
```

### 3. <span style="color: pink;">計算値の使用</span>

数値列挙型は値を定義する際に、計算値と定数を使用できます。ただし注意すべきは、あるフィールドに計算値や定数を使用した場合、そのフィールドの直後のフィールドには初期値を設定しなければならず、ここではデフォルトのインクリメント値を使用できません。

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

### 4. <span style="color: pink;">逆マッピング</span>

列挙値を定義する際、Enum[‘key’] または Enum.key の形式で対応する値にアクセスできます。

value。TypeScript は逆マッピングもサポートしていますが、逆マッピングは数値列挙型のみサポートし、後述する文字列列挙型はサポートしません。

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

### 5. <span style="color: pink;">文字列列挙型</span>

文字列列挙型では、各フィールドの値が文字列リテラル、またはその列挙値内の別の文字列列挙メンバーでなければなりません。

```typescript
enum Message {
    Error = "Sorry, error",
    Success = "Hoho, success"
}
console.log(Message.Error); // 'Sorry, error' 
```

事例

```typescript
//订单
enum OrederStatus{
    Detail="/api/detail",
    List="/api/data/list",
    Owner="/user/owner",
} 
```

### 6. <span style="color: pink;">異種列挙型（非推奨）</span>

簡単に言えば、異種列挙型とは列挙値の中でメンバーの値に数値型と文字列型の両方が含まれるもので、以下の通りです。

:::warning
**異種列挙型の使用は推奨されません**。コードが混乱します。
:::
 : 

```typescript
enum Result {
    Faild = 0,
    Success = "Success"
} 
```

## 18. <span style="color: #1f2937;"><span style="color: #FF9800;">**ジェネリクス**</span></span>
<span style="color: #FF9800;">**ジェネリクス**</span>（Generics）とは、関数、インターフェース、またはクラスを定義する際に、具体的な型をあらかじめ指定せず、使用時に型を指定するという特性です。

簡単に言えば、<span style="color: #FF9800;">**ジェネリクス**</span>とは実質的に型引数です。

定義時に仮引数（型変数）を定義し、使用時に実引数（実際の型）を渡します。

## 1. <span style="color: #1f2937;">関数で<span style="color: #FF9800;">**ジェネリクス**</span>を使用する</span>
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

型の推論が常に正しいとは限らないため、慎重に使用する必要があります。以下がその事例です。

```typescript
function fn2<T>(arr1:T[], arr2:T[]):T[] {
    return arr1.concat(arr2)
}
fn2([1,2],["a","b"])//错误
fn2<number|string>([1,2],["a","b"])//正确 
```

## 2. <span style="color: #1f2937;">インターフェースで<span style="color: #FF9800;">**ジェネリクス**</span>を使用する</span>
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

## 3. <span style="color: #1f2937;">クラスで<span style="color: #FF9800;">**ジェネリクス**</span>を使用する</span>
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

<span style="color: #FF9800;">**ジェネリクス**</span>では基本型 string number boolean なども使用でき、同時にインターフェースや配列なども使用できます。

事例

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

<span style="color: #FF9800;">**ジェネリクス**</span>は配列の定義に使用できます。

`let arr2: Array<number> = [2, 3, 4]`  // Array は組み込みインターフェースで、1 つの T 型を受け取ります

```typescript
interface Array<T> {
    /**
    * Returns the value of the first element 
```

## 4. <span style="color: #1f2937;"><span style="color: #FF9800;">**型エイリアス**</span>で<span style="color: #FF9800;">**ジェネリクス**</span>を使用する</span>
```typescript
type C<T>={value:T}
let obj:C<string>={value:"hello"} 
```

### 5. <span style="color: pink;">複数の型引数</span>

```typescript
function fn<T,U>(arr:T[],f:(arg:T)=>U):U[ ] {
    return arr.map(f)
}

fn<string,number>(["1","2","3"], (item)=>parseInt(item)) 
```

### 6. <span style="color: pink;">型引数のデフォルト値</span>

```typescript
function fn<T=string>(m:T){
    return m
}
fn(123)//正确 因为类型推断覆盖掉了默认类型 
```

型引数のデフォルト値は主に class で使用されます。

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

## 7. <span style="color: #1f2937;">ジェネリクス制約</span>

関数内部で<span style="color: #FF9800;">**ジェネリクス**</span>変数を使用する場合、事前にどの型か分からないため、そのプロパティやメソッドを自由に操作できません：

大きな型 extends より具体的な型 any extends number 大きな型は後ろのより具体的な型を含まなければならない

```typescript
function loggingIdentity<T>(arg: T): T {
console.log(arg.length);
return arg;
}
// index.ts(2,19): error TS2339: Property 'length' does not exist on type 'T'. 
```

#### 事例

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

## 8. <span style="color: #1f2937;"><span style="color: #FF9800;">**ジェネリクス**</span>のネストについて</span>

<A<b>> のようなネストした書き方は、TypeScript で<span style="color: #FF9800;">**ジェネリクス**</span>を多層にネストして使用することを表します。

<span style="color: #FF9800;">**ジェネリクス**</span>では、山括弧 < と > を使って<span style="color: #FF9800;">**ジェネリクス**</span>引数を囲むことができます。多層ネストが現れる場合、例えば <A<b>> は、<span style="color: #FF9800;">**ジェネリクス**</span>型 A の中の 1 つの引数 b が別の<span style="color: #FF9800;">**ジェネリクス**</span>型、または<span style="color: #FF9800;">**ジェネリクス**</span>引数を持つ型であることを表します。

このネストした書き方は主により複雑なデータ構造やアルゴリズム設計に使用され、<span style="color: #FF9800;">**ジェネリクス**</span>で他の<span style="color: #FF9800;">**ジェネリクス**</span>型の引数を参照し、より柔軟で抽象的なジェネリクス制約を実現できます。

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

## 19. <span style="color: #1f2937;">class クラス</span>

js の class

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

ts の class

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

### 1. <span style="color: pink;">継承について</span>

継承により、複数のクラスに共通するコードを 1 つの親クラスに書けます。

これにより 1 回書くだけで、すべての子クラスが親クラスのプロパティとメソッドを同時に持てます。

子クラスと親クラスの名前が同じ場合、親クラスのメソッドが上書きされます（メソッドのオーバーライド）。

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

### 2. <span style="color: pink;">アクセス修飾子</span>

TypeScript では 3 種類のアクセス修飾子（Access Modifiers）を使用できます：

| 修飾子 | アクセス範囲 |
|--------|----------|
| `public`（デフォルト） | どこからでもアクセス可能 |
| `private` | **現在のクラス**の内部からのみアクセス可能 |
| `protected` | 現在のクラスと**サブクラス**からアクセス可能 |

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

### 3. <span style="color: pink;">抽象クラス</span>

抽象メソッド：メソッド本体を持たないメソッドのことです。

抽象メソッドは抽象クラスにしか現れません。抽象メソッドを含むクラスは必ず抽象クラスです。

抽象クラスの抽象メソッドは、サブクラス（間接的なサブクラスでも可）によって実装されなければなりません。

抽象クラスに抽象メソッドが必ず含まれるとは限りません。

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

### 4. <span style="color: pink;">implements キーワード</span>

TypeScript では、implements キーワードはあるクラスが特定のインターフェースに従っているかをチェックするために使用します。インターフェース（Interface）は TypeScript において非常に強力なツールで、一連のメソッドとプロパティの形状（Shape）を記述しますが、それらを実装はしません。

1 つのクラスは同時に複数のインターフェースを実装できます。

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

## 20. <span style="color: #1f2937;">モジュール</span>

ts のモジュール化は es6 のモジュール化に基づいており、JS での書き方とは多くの違いがあります。

import または export 文を含むファイルは、すべてモジュール（module）です。逆に、ファイルに export 文が含まれない場合は、グローバルなスクリプトファイルです。

モジュール自体が 1 つのスコープであり、グローバルスコープには属しません。モジュール内部の変数、関数、クラスは内部でのみ可視であり、モジュール外部からは見えません。外部に公開するインターフェースは export コマンドで宣言する必要があり、他のファイルがモジュールのインターフェースを使用する場合は import コマンドで入力する必要があります。

ファイルに export 文が含まれないが、それをモジュールとして扱いたい（内部の変数を外部から見えなくしたい）場合は、スクリプトの先頭に 1 行の文を追加できます。

```typescript
export {}; 
```

### 1. <span style="color: pink;">基本的なインポートとエクスポート</span>

エクスポート

```typescript
export let a=1;
export const b=function(){
    console.log(1)
}
let c="hello"
export default c 
```

インポート

```typescript
import c, { a,b } from "./a";
console.log(a,b,c) 
```

### 2. <span style="color: pink;">型のエクスポート</span>

型のエクスポートは通常複雑な型であり、基本的で単純な型はエクスポートしないでください。

インターフェースについては、通常のエクスポートとデフォルトエクスポートの構文は後ろが同じです。

型のエクスポート：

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

エクスポートやインポート時に type キーワードを付ける利点

1.コンパイル後の出力ファイルのサイズを削減する

2.不要な実行時オーバーヘッドを避ける

3.意図を明確に表現する

### 3. <span style="color: pink;">型のインポート</span>

```typescript
import type { obj, Person2, Person } from "./a";//方式1
import { obj, Person2, Person } from "./a";//方式2
import {type obj, type Person2, type Person } from "./a";//方式1 
```

## 4. <span style="color: #1f2937;">インターフェースのデフォルトエクスポートについて</span>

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

### 5. <span style="color: pink;">再エクスポート</span>

```typescript
export type{Person} from "./a"
export * from "./b" //重导出所有 
```

再エクスポートの役割は、ファイル内で多くのモジュールが定義した型を使用する必要がある場合に、専用のファイルを 1 つ定義してこれらのテンプレートを再エクスポートすれば、プロジェクトのファイルはこの再エクスポートファイルを 1 つインポートするだけで済むということです。

## 21. <span style="color: #1f2937;">namespace</span>

TypeScript において、namespace は初期の概念であり、名前空間機能を提供し、コードの整理と名前の衝突の防止を助けます。ECMAScript 2015（ES6）モジュールの導入に伴い、ES6 モジュールがより良いコード整理の仕組みを提供するため、namespace の使用は減少しました。ただし、namespace は特定の場面（特にモジュールシステムのないグローバルスクリプト環境）では依然として出番があります。

公式も namespace の使用を推奨しなくなりました。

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

名前空間はネストでき、データ、関数、型などを定義できます。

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

本質的な役割は es6 モジュール化と同じです。

## 22. <span style="color: #1f2937;">declare キーワード</span>

declare キーワードは、ある型が存在し、現在のファイルで使用できることをコンパイラに伝えるために使用します。

その主な役割は、現在のファイルが他のファイルで宣言された型を使用できるようにすることです。例えば、自分のスクリプトが外部ライブラリで定義された関数を使用する場合、コンパイラは外部関数の型定義を知らないためエラーを出します。このとき自分のスクリプト内で declare キーワードを使い、外部関数の型をコンパイラに伝えられます。これにより、単一のスクリプトをコンパイルする際に外部型の使用でエラーにならなくなります。

declare キーワードの重要な特徴は、ある型が存在することだけを通知し、具体的な実装を提供しなくてよい点です。例えば、関数の型だけを記述して関数の実装を提供しないことは、declare を使わなければできません。

declare は既に存在する変数やデータ構造を記述するためにのみ使用でき、新しい変数やデータ構造を宣言するためには使用できません。また、すべての declare 文はコンパイル後のファイルには現れません。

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

### 1. <span style="color: pink;">.d.ts ファイルの読み込み機構について</span>

TypeScript の .d.ts ファイルは型宣言ファイルであり、JavaScript コードの構造に関する型情報を TypeScript に提供するために使用します。TypeScript において、.d.ts ファイルの導入機構には以下のようないくつかのケースがあります。

### 1. <span style="color: pink;">同名での導入</span>

自分で書いたモジュールについて、TypeScript はデフォルトでそのファイルと同名の型宣言ファイルを導入します。例えば、foo.js ファイルと同ディレクトリの foo.d.ts ファイルがある場合、TypeScript でそのモジュールを import すると、型情報は foo.d.ts によって提供されます。

### 2. <span style="color: pink;">自動導入</span>

npm でインストールした lodash のようなサードパーティライブラリについて、対応する型宣言（例えば npm install @types/lodash で）をインストールしていれば、TypeScript はこれらの node_modules/@types の宣言ファイルを自動的に認識し、明示的に導入する必要はありません。

設定で変更できます。

```typescript
typeRoots设置类型模块所在的目录，默认是node_modules/@types 
```

そのディレクトリ内のモジュールは自動的にコンパイルに加えられます。この属性を指定すると、デフォルト値 node_modules/@types 内の型モジュールは使用されなくなります。

この属性の値は配列で、配列の各メンバーが 1 つのディレクトリであり、それらのパスは tsconfig.json の位置を基準にします。

```json
{
    "compilerOptions": {
    "typeRoots": ["/typings", "/vendor/types"]
    }
} 
```

## 3. <span style="color: #1f2937;">tsconfig.json の設定による自動読み込み</span>

include 属性は、TypeScript コンパイラがどのファイルを含めるべきかを指定するために使用します。

```typescript
{
    ...
    "include": [
    "src/**/*"
    ]
}
// src/**/* 表示包含 src 目录下的所有文件和子目录中的所有文件，无论文件的扩展名是什么，都应该纳入 TypeScript 编译的范围 
```

"src/*/"：これは glob パターンで、その中で：

src/ はソースコードがプロジェクトルートディレクトリ下の src ディレクトリにあることを表します。

** は任意の数のサブディレクトリ（ゼロ個を含む）を表し、これはワイルドカードです。

は任意の数の文字（パス区切り文字を含まない）を表し、これもワイルドカードです。

tsconfig.json で特別な設定をしなければ、デフォルトですべての .d.ts ファイル（ルートディレクトリ下および任意のフォルダ内を含む）が読み込まれます。

### 4. <span style="color: pink;">トリプルスラッシュディレクティブ</span>

ファイルの先頭に以下のディレクティブを追加して、特定の .d.ts を導入するよう TypeScript に明示的に伝えられます。

ファイル：

```typescript
/// <reference path="my-declaration-file.d.ts" /> 
```

この方式はモジュール化されたコードには推奨されず、グローバルスクリプトの場面に適しています。

### 2. <span style="color: pink;">サードパーティライブラリ</span>

すべて自分で型を付けるのは明らかに現実的ではありません。

第一に：多くのサードパーティライブラリはデフォルトで型宣言ファイルを同梱しているので、それらは気にする必要がありません。

第二に：同梱していない場合、ts コミュニティがほぼ型ファイルを提供しています。TypeScript コミュニティは主に DefinitelyTyped リポジトリを使用し、各種型宣言ファイルがそこに提出されており、すでに数千のサードパーティライブラリを含んでいます。

これらの宣言ファイルは単独のライブラリとして npm の @types 名前空間の下に公開されます。例えば、jQuery の型宣言ファイルは @types/jquery というライブラリとして公開され、使用時にそのライブラリをインストールすればよいだけです。

```bash
$ npm install @types/jquery --save-dev 
```

上記のコマンドを実行すると、@types/jquery というライブラリがプロジェクトの node_modules/@types/jquery ディレクトリにインストールされ、中の index.d.ts ファイルが jQuery の型宣言ファイルです。

## 3. <span style="color: #1f2937;">declare module,declare namespace</span>

#### declare module

declare module は外部モジュールの型を宣言するために使用します。サードパーティモジュール（例えばある npm パッケージ）を使用する際に、この方法でモジュールの型宣言を定義できます。通常、型宣言ファイル（.d.ts ファイル）内で declare module を使用します。

モジュールの型宣言を定義するために使用され、この宣言はインポート可能です。これは通常ファイルモジュールに適しています。ES6 モジュールシステムでは、トップレベルの import または export を含むファイルはすべてモジュールと見なされます。

#### ts の declare module のこの module はどのファイルを指すのか？

TypeScript において、declare module は外部モジュールを宣言するために使用します。この「モジュール」は import / require などで導入されるファイルまたはライブラリを指します。npm ライブラリ（lodash や jQuery など）の場合もあれば、プロジェクト内の別の JavaScript/TypeScript ファイルの場合もあります。

この declare module 'jquery' の中の 'jquery' が、いわゆる「モジュール」です。ここは文字列で、任意のモジュール名を書けます。この文字列はコード内で import / require するモジュール名とすべて一致し、例えば import $ from 'jquery' と書くと、TypeScript は declare module 'jquery' に対応する型宣言があるかを探します。

#### declare namespace

declare namespace はグローバルコードの名前空間を宣言するために使用します。例えば、いくつかのグローバル変数やグローバルライブラリがある場合、名前空間でそれらの型宣言を囲めます。これはモジュール環境ではなく、スクリプト環境に適しています。

グローバル変数の名前空間を定義するために使用され、これらの変数は外部スクリプトやグローバルライブラリによって導入される可能性があります。その使用場面は通常、モジュールの概念がないグローバルコード（Web ページ内で `<script>` タグ経由で直接導入されるスクリプト）です。

## 4. <span style="color: #1f2937;">declare は外部モジュールにプロパティやメソッドを追加する際、追加部分の型記述を提供できる</span>

以下は別の例です。1 つのプロジェクトに複数のモジュールがあり、あるモジュール内で別のモジュールのインターフェースを型拡張できます。

同名の interface は型宣言を自動的にマージするためです。

```typescript
import { A } from "./index";

declare module "./index" {
    interface A{
    y:number
    }
}

let count: A = { x: 5, y: 2 } 
```

## 5. <span style="color: #1f2937;">declare module で記述するモジュール名にはワイルドカードを使用できる</span>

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

上記の例では、モジュール名 my-plugin-* は my-plugin- で始まるすべてのモジュール名（例えば my-plugin-logger）に適合することを表します。

### 6. <span style="color: pink;">トリプルスラッシュコマンド</span>

トリプルスラッシュコマンド（///）は TypeScript コンパイラのコマンドで、コンパイラの動作を指定するために使用します。ファイルの先頭でのみ使用でき、他の場所で使用すると通常のコメントとして扱われます。

最もよく使われるトリプルスラッシュディレクティブは以下の 2 種類です：

1. /// <reference path="..." /> ：参照するファイルパスを指定し、コンパイル過程でこのファイルを含めるようコンパイラに伝えます。

2. /// <reference types="..." /> ：あるパッケージへの型依存を宣言し、通常 @types パッケージから宣言を参照するために使用します。

#### 例

#### reference path

/// <reference path="..." /> コメントを使って、追加のファイルを導入するよう TypeScript コンパイラに伝えます：

```typescript
/// <reference path="some-library.d.ts" />
import * as someLibrary from 'some-library'; 
```

この例では、some-library.d.ts に 'some-library' モジュールの型宣言が含まれています。TypeScript コンパイラがこのファイルを処理する際、some-library.d.ts 内の宣言も同時に考慮します。

この方式は、宣言ファイルを書く際に宣言ファイル間に参照関係があることを保証するためによく使われます。

#### reference types

/// <reference types="..." /> を使用するのは、@types パッケージや他の型宣言ファイルから一連の型宣言を参照したいが、コンパイル時にその実際の実装を参照したくない、または必要ない場合です：

```typescript
/// <reference types="node" />
import * as fs from 'fs'; 
```

この例では、node を宣言することで、fs という名前が Node.js のファイルシステムモジュールを指すことを TypeScript に伝えています。

#### 注意事項

TypeScript チームは、開発者ができるだけ ES6 スタイルの import 文でモジュールと型を読み込むことを推奨しています。これがモジュールパスを解決する標準的な方法だからです。トリプルスラッシュディレクティブは、古い、またはモジュール化されていないコードを使う場合など、厳密に必要なときにのみ使用すべきです。

TypeScript の進化とモジュール解決アルゴリズムの改善に伴い、ほとんどの場合トリプルスラッシュディレクティブは不要になりました。

## 23. <span style="color: #1f2937;">tsconfig.json ファイルの詳細設定</span>

#### exclude

exclude 属性は配列で、必ず include 属性と一緒に使用し、コンパイルリストから指定したファイルを除外するために使用します。include 属性と同じワイルドカードもサポートします。

```json
{
    "include": ["**/*"], 
    "exclude": ["**/*.spec.ts"]
} 
```

#### extends

tsconfig.json は別の tsconfig.json ファイルの設定を継承できます。プロジェクトに複数の設定がある場合、共通の設定を tsconfig.base.json に書き、他の設定ファイルがそのファイルを継承すれば、保守と修正が容易になります。

extends 属性は継承する設定ファイルを指定するために使用します。ローカルファイルでもかまいません。

```json
{
    "extends": "../tsconfig.base.json"
} 
```

extends 属性で指定したパスが ./ または ../ で始まらない場合、コンパイラは node_modules ディレクトリ下で指定された設定ファイルを探します。

extends 属性は公開された npm モジュール内の tsconfig ファイルも継承できます。

```json
{
    "extends": "@tsconfig/node12/tsconfig.json"
} 
```

extends で指定された tsconfig.json が先に読み込まれ、その後現在の tsconfig.json が読み込まれます。両者に同名の属性がある場合、後者が前者を上書きします。

#### files

files 属性はコンパイル対象のファイルリストを指定し、そのうち 1 つでも存在しないファイルがあればエラーになります。

これは配列で、前に並ぶファイルから先にコンパイルされます。

```json
{
    "files": ["a.ts", "b.ts"]
} 
```

この属性はファイルを 1 つずつ列挙しなければならず、ファイルマッチングはサポートしません。ファイルが多い場合は include と exclude 属性の使用を推奨します。

#### include

include 属性はコンパイル対象のファイルリストを指定し、ファイルを 1 つずつ列挙する方法もワイルドカードもサポートします。ファイル位置は現在の設定ファイルを基準にします。

```json
{
    "include": ["src/**/*", "tests/**/*"]
} 
```

include 属性は 3 種類のワイルドカードをサポートします。

?：単一の文字を表す

*：任意の文字を表し、パス区切り文字を含まない

**：任意のディレクトリ階層を指定する。

ファイル拡張子を指定しない場合、デフォルトで .ts、.tsx、.d.ts ファイルが含まれます。allowJs を有効にしている場合は .js と .jsx も含まれます。

#### references

references 属性は配列で、配列のメンバーはオブジェクトであり、1 つの大きなプロジェクトが多くの小さなプロジェクトから構成される場合に適し、参照が必要な下位プロジェクトを設定するために使用します。

```json
{
    "references": [
    { "path": "../pkg1" },
    { "path": "../pkg2/tsconfig.json" }
]
} 
```

references 配列メンバーオブジェクトの path 属性は、tsconfig.json ファイルを含むディレクトリでも、そのファイル自体でもかまいません。

同時に、参照される下位プロジェクトの tsconfig.json は composite 属性を有効にしなければなりません。

```json
{
    "compilerOptions": {
    "composite": true
    }
} 
```

#### compilerOptions

compilerOptions 属性はコンパイル動作をカスタマイズするために使用します。この属性は省略でき、その場合コンパイラはデフォルト設定を使用します。

#### allowJs

allowJs は TypeScript プロジェクトが JS スクリプトを読み込むことを許可します。コンパイル時には JS ファイルも出力ディレクトリにコピーされます。

```json
{
    "compilerOptions": {
    "allowJs": true
    }
} 
```

#### alwaysStrict

alwaysStrict はスクリプトが ECMAScript の厳格モードで解析されることを保証するため、スクリプトの先頭に "use strict" を書く必要がありません。値はブール値で、デフォルトは true です。

#### allowSyntheticDefaultImports

allowSyntheticDefaultImports は import コマンドで default 出力のないモジュールをデフォルト読み込みすることを許可します。

例えば、この設定を有効にすると、import * as React from "react"; ではなく import React from "react"; と書けます。

#### allowUnreachableCode

allowUnreachableCode は到達不可能なコードの存在を許可するかどうかを設定します。値には 3 つの可能性があります。

undefined： デフォルト値で、エディタが警告を表示します。

true：到達不可能なコードを無視します。

false ：コンパイラがエラーを出します。

#### allowUnusedLabels

allowUnusedLabels は未使用のコードラベル（label）の存在を許可するかどうかを設定します。値には 3 つの可能性があります。

undefined： デフォルト値で、エディタが警告を表示します。

true：未使用のコードラベルを無視します。

false：コンパイラがエラーを出します。

#### baseUrl

baseUrl の値は文字列で、TypeScript プロジェクトの基準ディレクトリを指定します。

デフォルトでは tsconfig.json の位置を基準ディレクトリとするため、通常この属性を使用する必要はありません。

```json
{
    "compilerOptions": {
    "baseUrl": "./"
    }
} 
```

上記の例では、baseUrl は現在のディレクトリ ./ です。すると、以下の文に出会ったとき、TypeScript は ./ を起点に hello/world.ts を探します。

```typescript
import { helloWorld } from "hello/world"; 
```

#### checkJs

checkJS は JS ファイルに対しても型チェックを行うよう設定します。この属性を有効にすると、allowJs も自動的に有効になります。これは JS スクリプトの先頭に // @ts-check コマンドを追加するのと同じです。

```json
{
    "compilerOptions": {
    "checkJs": true
    }
} 
```

#### composite

composite はいくつかの設定を有効にし、TypeScript プロジェクトがインクリメンタルビルドを行えるようにします。多くの場合 incremental 属性と組み合わせて使用します。

#### declaration

declaration はコンパイル時に各スクリプトの型宣言ファイル .d.ts を生成するかどうかを設定します。

```json
{
    "compilerOptions": {
    "declaration": true
    }
} 
```

#### declarationDir

declarationDir は生成される .d.ts ファイルの格納ディレクトリを設定します。

```json
{
    "compilerOptions": {
    "declaration": true,
    "declarationDir": "./types"
    }
} 
```

#### declarationMap

declarationMap は .d.ts 型宣言ファイルを生成すると同時に、対応する Source Map ファイルも生成するよう設定します。

```json
{
    "compilerOptions": {
    "declaration": true,
    "declarationMap": true
    }
} 
```

#### emitBOM

emitBOM はコンパイル結果のファイル先頭にバイト順マーク BOM を追加するかどうかを設定し、デフォルト値は false です。

#### emitDeclarationOnly

emitDeclarationOnly はコンパイル後に .d.ts ファイルのみを生成し、.js ファイルを生成しないよう設定します。

#### esModuleInterop

esModuleInterop は CommonJS と ES6 モジュール間の互換性の問題をいくつか修正します。

module 属性が node16 または nodenext の場合、esModuleInterop はデフォルトで true、それ以外の場合はデフォルトで false です。

この属性を有効にすると、import コマンドで CommonJS モジュールを読み込む際、TypeScript は互換性の問題が存在するかを厳密にチェックします。

```typescript
import * as moment from 'moment'
moment(); // 报错 
```

上記の例では、ES6 仕様に従うと import * as moment の中の moment はオブジェクトであり、関数として呼び出せないため、2 行目がエラーになります。

解決方法は上記の文を書き換え、デフォルトインターフェースを読み込む形に変更することです。

```typescript
import moment from 'moment'
moment(); // 不报错 
```

esModuleInterop を有効にすると、上記のコードを CommonJS モジュール形式にコンパイルする際に、コンパイル後のコードの動作が正しくなるよういくつかの補助関数が追加されます。

注意：esModuleInterop を有効にすると、allowSyntheticDefaultImports が自動的に有効になります。

#### exactOptionalPropertyTypes

exactOptionalPropertyTypes はオプショナルプロパティに undefined を代入できないよう設定します。

```typescript
// 打开 exactOptionalPropertyTypes
interface MyObj {
    foo?: 'A' | 'B';
}
let obj:MyObj = { foo: 'A' };
obj.foo = undefined; // 报错 
```

上記の例では、foo はオプショナルプロパティであり、exactOptionalPropertyTypes を有効にすると、その属性に明示的に undefined を代入できなくなります。

#### forceConsistentCasingInFileNames

forceConsistentCasingInFileNames はファイル名が大文字小文字を区別するかどうかを設定し、デフォルトは true です。

#### incremental

incremental は TypeScript プロジェクトのビルド時にファイル tsbuildinfo を生成させ、インクリメンタルビルドを実現します。

#### inlineSourceMap

inlineSourceMap は SourceMap ファイルをコンパイル後の JS ファイルに書き込むよう設定し、そうでなければ別途 .js.map ファイルが生成されます。

#### inlineSources

inlineSources は元の .ts コードをコンパイル後の JS に埋め込むよう設定します。

sourceMap または inlineSourceMap の少なくとも 1 つを有効にする必要があります。

#### isolatedModules

isolatedModules は、現在の TypeScript スクリプトを単一モジュールとしてコンパイルする場合に、他のスクリプトの型情報の欠如によってエラーになるかを設定し、主に非公式のコンパイルツール（例えば Babel）が単一スクリプトを正しくコンパイルできるようにします。

#### jsx

jsx は .tsx ファイルをどのように処理するかを設定します。以下の 5 つの値を取れます。

preserve ：jsx 構文をそのまま保ち、出力ファイル名は .jsx です。

react ：<div /> を React.createElement("div") にコンパイルし、出力ファイル名は .js です。

react-native ：jsx 構文をそのまま保ち、出力ファイルの拡張子は .js です。

react-jsx ：<div /> を _jsx("div") にコンパイルし、出力ファイル名は .js です。

react-jsxdev ：react-jsx と似ていますが、_jsx() に開発デバッグ項目をより多く追加し、出力ファイル名は .js です。

```json
{
    "compilerOptions": {
    "jsx": "preserve"
    }
} 
```

#### lib

lib の値は配列で、プロジェクトが読み込む必要のある TypeScript 組み込み型記述ファイルを記述し、トリプルスラッシュディレクティブ /// <reference lib="" /> と同じ働きをします。

```json
{
    "compilerOptions": {
    "lib": ["dom", "es2021"]
    }
} 
```

TypeScript の組み込み型記述ファイルは主に以下があり、完全なリストは TypeScript のソースコードを参照してください。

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

listEmittedFiles はコンパイル時にターミナルに、どのファイルが生成されたかを表示するよう設定します。

```json
{
    "compilerOptions": {
    "listEmittedFiles": true
    }
} 
```

#### listFiles

listFiles はコンパイル時にターミナルに、今回のコンパイルに参加したファイルのリストを表示するよう設定します。

```json
{
    "compilerOptions": {
    "listFiles": true
    }
} 
```

#### mapRoot

mapRoot は SourceMap ファイルの位置を、デフォルトの生成位置ではなく指定します。

```json
{
    "compilerOptions": {
    "sourceMap": true,
    "mapRoot": "https://my-website.com/debug/sourcemaps/"
    }
} 
```

#### module

module はコンパイル成果物のモジュール形式を指定します。そのデフォルト値は target 属性に関係し、target が ES3 または ES5 の場合、デフォルト値は commonjs、そうでなければ ES6/ES2015 です。

```json
{
    "compilerOptions": {
    "module": "commonjs"
    }
} 
```

以下の値を取れます：none、commonjs、amd、umd、system、es6/es2015、es2020、es2022、esnext、node16、nodenext。

#### moduleResolution

moduleResolution はモジュールパスのアルゴリズム、つまりモジュールをどのように探すかを決定します。以下の 4 つの値を取れます。

node ：Node.js の CommonJS モジュールアルゴリズムを採用します。

node16 または nodenext ：Node.js の ECMAScript モジュールアルゴリズムを採用し、TypeScript 4.7 からサポートされます。

classic ：TypeScript 1.6 以前のアルゴリズムで、新しいプロジェクトでは推奨されません。

bundler ：TypeScript 5.0 で追加されたオプションで、現在のコードが他のバンドラー（Webpack、Vite、esbuild、Parcel、rollup、swc など）で処理されることを表し、読み込み規則を緩和します。module を es2015 以上に設定する必要があり、詳細はこの機能を追加した PR の説明を参照してください。

そのデフォルト値は module 属性に関係し、module が AMD、UMD、System または ES6/ES2015 の場合、デフォルト値は classic、module が node16 または nodenext の場合、デフォルト値はこの 2 つの値、その他の場合のデフォルト値は Node です。

#### moduleSuffixes

moduleSuffixes はモジュールの接尾辞を指定します。

```json
{
    "compilerOptions": {
    "moduleSuffixes": [".ios", ".native", ""]
    }
} 
```

上記の設定により、TypeScript は import * as foo from "./foo"; という文に対して、以下のスクリプト ./foo.ios.ts、./foo.native.ts、./foo.ts を検索します。

#### newLine

newLine は改行文字を CRLF（Windows）または LF（Linux）に設定します。

#### noEmit

noEmit はコンパイル結果を生成するかどうかを設定します。生成しない場合、TypeScript のコンパイルは純粋に型チェックとして機能します。

#### noEmitHelpers

noEmitHelpers はコンパイル結果ファイルに TypeScript の補助関数を挿入せず、外部から補助関数を導入して解決するよう設定します。例えば NPM モジュールの tslib などです。

#### noEmitOnError

noEmitOnError はコンパイルでエラーが出たらコンパイル成果物を生成しないよう指定し、デフォルトは false です。

#### noFallthroughCasesInSwitch

noFallthroughCasesInSwitch は break 文（または return、throw 文）のない switch 分岐に対してエラーを出すかどうかを設定します。つまり case コードの中に終端文（例えば break）がなければなりません。

#### noImplicitAny

noImplicitAny は、ある式に明確な型記述がなく、かつコンパイラが具体的な型を推論できない場合に、それを any 型と推論することを許可するかどうかを設定します。

これはブール値で、デフォルトは true、つまり any 型と推論されただけでエラーになります。

#### noImplicitReturns

noImplicitReturns は、関数がいかなる場合でも必ず値を返すこと、つまり関数に return 文を必須とするかどうかを設定します。

#### noImplicitThis

noImplicitThis は、this が any 型と推論された場合にエラーを出すかどうかを設定します。

#### noUnusedLocals

noUnusedLocals は未使用のローカル変数を許可するかどうかを設定します。

#### noUnusedParameters

noUnusedParameters は未使用の関数引数を許可するかどうかを設定します。

#### outDir

outDir はコンパイル成果物の格納ディレクトリを指定します。指定しない場合、コンパイルされた .js ファイルは対応する .ts ファイルと同じ位置に格納されます。

#### outFile

outFile はすべての非モジュールのグローバルファイルを同じ 1 つのファイルにコンパイルするよう設定します。これは module 属性が None、System、AMD の場合にのみ有効で、CommonJS や ES6 モジュールのバンドルには使用できません。

#### paths

paths はモジュール名とモジュールパスのマッピング、つまり TypeScript が require や imports 文で読み込むモジュールをどのように導入するかを設定します。

paths は baseUrl に基づいて読み込むため、後者も同時に設定しなければなりません。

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

ワイルドカード「*」も使用できます。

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

preserveConstEnums は const enum 構造を残し、定数値に置き換えません。

```json
{
    "compilerOptions": {
    "preserveConstEnums": true
    }
} 
```

#### pretty

pretty はターミナルのコンパイル情報出力を見やすく整形するかどうかを設定し、デフォルトは true です。

#### removeComments

removeComments は TypeScript スクリプト内のコメントを削除し、デフォルトは false です。

#### resolveJsonModule

resolveJsonModule は import コマンドで JSON ファイルを導入することを許可します。

#### rootDir

rootDir はソーススクリプトの所在ディレクトリを設定し、主にコンパイル後のスクリプト構造に関係します。rootDir に対応するディレクトリ下のすべてのスクリプトは、出力ディレクトリ内のトップレベルスクリプトになります。

#### rootDirs

rootDirs は複数の異なるディレクトリを 1 つの仮想ディレクトリにマージし、モジュールの位置特定を容易にします。

```json
{
    "compilerOptions": {
    "rootDirs": ["bar", "foo"]
    }
} 
```

上記の例では、rootDirs は bar と foo を 1 つの仮想ディレクトリに構成します。

#### sourceMap

sourceMap はコンパイル時に SourceMap ファイルを生成するかどうかを設定します。

#### sourceRoot

sourceRoot は SourceMap 内で TypeScript ソースファイルの位置を設定します。

```json
{
    "compilerOptions": {
    "sourceMap": true,
    "sourceRoot": "https://my-website.com/debug/source/" 
    }
} 
```

#### strict

strict は TypeScript の厳格チェックを有効にするために使用します。値はブール値で、デフォルトはオフです。

```json
{
    "compilerOptions": {
    "strict": true
    }
} 
```

この設定は以下の一連の設定を同時に有効にするのと同等です。

alwaysStrict 

strictNullChecks 

strictBindCallApply 

strictFunctionTypes 

strictPropertyInitialization 

noImplicitAny 

noImplicitThis 

useUnknownInCatchVariables 

strict を有効にする場合、そのうちの 1 つを個別にオフにできます。

```json
{
    "compilerOptions": {
    "strict": true,
    "alwaysStrict": false
    }
} 
```

#### strictBindCallApply

strictBindCallApply は関数の call()、bind()、apply() という 3 つのメソッドに対して型チェックを行うかどうかを設定します。

strictBindCallApply コンパイルオプションを有効にしない場合、コンパイラは上記 3 つのメソッドに対して型チェックを行わず、引数の型はすべて any で、どのような引数を渡してもコンパイルエラーは発生しません。

```typescript
function fn(x: string) {
    return parseInt(x);
}

// strictBindCallApply:false
const n = fn.call(undefined, false);
// 以上不报错 
```

#### strictFunctionTypes

strictFunctionTypes は関数に対してより厳格な引数チェックを許可します。具体的には、関数 B の引数が関数 A の引数のサブタイプである場合、関数 B は関数 A の代わりにはなれません。

```typescript
function fn(x:string) {
    console.log('Hello, ' + x.toLowerCase());
}

type StringOrNumberFunc = (ns:string|number) => void;

// 打开 strictFunctionTypes，下面代码会报错
let func:StringOrNumberFunc = fn; 
```

上記の例では、関数 fn() の引数は StringOrNumberFunc の引数のサブセットであるため、fn は StringOrNumberFunc の代わりになれません。

#### strictNullChecks

strictNullChecks は null と undefined に対して厳格な型チェックを行うよう設定します。strict 属性を有効にすると、この項目は自動的に true に設定され、そうでなければ false です。

```typescript
let value:string;
// strictNullChecks:false
// 下面语句不报错
value = null; 
```

これは、有効にすれば null または undefined を明示的にチェックする必要があると理解できます。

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

strictPropertyInitialization はクラスのインスタンスプロパティをすべて初期化しなければならないよう設定し、以下のいくつかのケースを含みます。

undefined 型に設定する

明示的に初期化する

コンストラクタで値を代入する

注意：この属性を使用すると同時に、strictNullChecks を有効にしなければなりません。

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

suppressExcessPropertyErrors はオブジェクトリテラルの余分な引数のエラーを無効にします。

#### target

target はコンパイルされた JavaScript コードの ECMAScript バージョンを指定し、例えば es2021 で、デフォルトは es3 です。

以下の値を取れます。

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

注意：コンパイル対象のバージョンが古すぎる場合、例えば "target": "es3" では、一部の構文がコンパイルできず tsc コマンドがエラーになることがあります。

#### traceResolution

traceResolution はコンパイル時に、モジュール解決の具体的な手順をターミナルに出力するよう設定します。

```json
{
    "compilerOptions": {
    "traceResolution": true
    }
} 
```

#### typeRoots

typeRoots は型モジュールの所在ディレクトリを設定し、デフォルトは node_modules/@types で、そのディレクトリ内のモジュールは自動的にコンパイルに加えられます。この属性を指定すると、デフォルト値 node_modules/@types 内の型モジュールは使用されなくなります。

この属性の値は配列で、配列の各メンバーが 1 つのディレクトリであり、それらのパスは tsconfig.json の位置を基準にします。

```json
{
    "compilerOptions": {
    "typeRoots": ["./typings", "./vendor/types"]
    }
} 
```

#### types

デフォルトでは、typeRoots ディレクトリ下のすべてのモジュールが自動的にコンパイルに加えられます。types 属性を指定すると、そこに列挙されたモジュールのみが自動的にコンパイルに加えられます。

```json
{
    "compilerOptions": {
    "types": ["node", "jest", "express"]
    }
} 
```

上記の設定は、デフォルトでは ./node_modules/@types/node、./node_modules/@types/jest 

および ./node_modules/@types/express のみが自動的にコンパイルに加えられ、他の node_modules/@types/ ディレクトリ下のモジュールはコンパイルに加えられないことを表します。

"types": [] の場合、すべての @types モジュールを自動的にコンパイルに加えないことを表します。

#### useUnknownInCatchVariables

useUnknownInCatchVariables は catch 文で捕捉される try の投げる戻り値の型を、any から unknown に変更するよう設定します。

```typescript
try {
    someExternalFunction();
} catch (err) {
    err; // 类型 any
} 
```

上記の例では、デフォルトでは catch 文の引数 err の型は any で、どのような値でもかまいません。

useUnknownInCatchVariables を有効にすると、err の型（投げられるエラー）は unknown 型になります。これによる変化は、err を使用する前にその型を絞り込まなければならず、そうでなければエラーになることです。

```typescript
try {
    someExternalFunction();
} catch (err) {
    if (err instanceof Error) {
    console.log(err.message);
    }
} 
```