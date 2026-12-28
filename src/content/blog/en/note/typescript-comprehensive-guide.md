---
title: TypeScript Study Notes
link: typescript-comprehensive-guide
sticky: true
catalog: true
lang: en
date: 2026-06-12 15:30:00
description: A comprehensive set of TypeScript course notes covering the full knowledge system from its history and basic syntax to advanced types such as generics, conditional types and infer.
tags:
  - Frontend
  - TypeScript
  - Notes
categories:
  - Notes
  - Frontend
  - TypeScript
---


## 1. <span style="color: #1f2937;">Getting to Know TypeScript</span>

### 1. <span style="color: pink;">History</span>

<span style="color: #4CAF50;">TypeScript is a superset of JavaScript</span>, supporting the ECMAScript 6 standard (ES6 tutorial). 

TypeScript is a free and open-source programming language developed by Microsoft. 

TypeScript's design goal is developing large applications; it can be compiled into pure JavaScript, and the compiled JavaScript can run in any browser 

Chinese official site: https://ts.nodejs.cn/ 

In 2013, Microsoft's Visual Studio 2013 began to support the TypeScript language built-in. 

In 2014, TypeScript 1.0 was released. In the same year, the code repository moved to GitHub. 

In 2016, TypeScript 2.0 was released, introducing many significant syntax features. 

In 2018, TypeScript 3.0 was released. 

In 2020, TypeScript 4.0 was released. 

In 2023, TypeScript 5.0 was released. 

### 1. <span style="color: pink;">JavaScript is a <span style="color: #FF9800;">**dynamically typed**</span>, <span style="color: #FF9800;">**weakly typed**</span> language</span>

<span style="color: #FF9800;">**Dynamically typed**</span> means type checking only happens at runtime, and type errors in such languages usually lead to runtime errors. JavaScript is an interpreted language with no compilation phase, so it is <span style="color: #FF9800;">**dynamically typed**</span>. The following code only reports an error at runtime: 

### 2. <span style="color: pink;">TypeScript is <span style="color: #FF9800;">**statically typed**</span></span>

<span style="color: #FF9800;">**Statically typed**</span> means the type of every variable can be determined at the compilation phase, and type errors in such languages usually lead to syntax errors. TypeScript must be compiled to JavaScript before running, and type checking happens during compilation, so TypeScript is <span style="color: #FF9800;">**statically typed**</span> 

### 3. <span style="color: pink;">Installation</span>

```bash
npm install -g typescript 
```

JavaScript runtime environments (browsers and Node.js) do not understand TypeScript code. Therefore, for a TypeScript project to run, it must first be converted into JavaScript code. This conversion process is called "compilation". The official compiler provided by TypeScript is called tsc, which can compile TypeScript scripts into JavaScript scripts 

After installation, check whether it was installed successfully 

```typescript
$ tsc -v
Version 5.1.6 
```

## 2. <span style="color: #1f2937;">Using TS</span>

Usually we use .ts as the file extension for TypeScript code. 

Then run the following command to convert TypeScript into JavaScript code: 

```typescript
tsc app.ts
//
tsc app.ts -w //不需要每次重复执行编译命令 
```

The execution process is as follows 

![](/img/notes/4253077211849b4f8a43ae582157de3fdd8a478a432538e4a343a755be081d6a.jpg)

## 3. <span style="color: #1f2937;"><span style="color: #FF9800;">**Primitive Data Types**</span></span>

1.<span style="color: #FF9800;">**Primitive data types**</span>: boolean number string undefined null symbol 

2.Object types: object, array (Array), tuple (Tuple), enum, function 

3.Other types: any, never, unknown, void, value types 

typescript requires the type of a value to be declared when the variable is declared, as follows 

`let variableName: type = data`

:::tip
Note that all the type names above are **lowercase**; Number, String, Boolean, etc. with a capital first letter are built-in objects in the JavaScript language, not type names.
:::

Examples of how to declare <span style="color: #FF9800;">**primitive data types**</span> 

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

## 4. <span style="color: #1f2937;">Other Types</span>

### 1. <span style="color: pink;">The any type</span>

:::warning
any means any type and can be assigned freely. Setting a variable's type to `any` is equivalent to **turning off type checking** for that variable. If you declare a variable without setting a type, it is actually of type `any` as well.

> **In development, using `any` is not recommended; it loses type protection.**
:::
 
### 2. <span style="color: pink;">The unknown type</span>

:::info
`unknown` is **safe** compared with `any` — it must be used through type narrowing.
:::

To use unknown normally, you must ensure the operation is legal 

```typescript
let a:unknown=5;
if(typeof(a)=="number") {
    console.log(a*2)
} else if(typeof(a)=="string") {
    a.substring(1)
} 
```

### 3. <span style="color: pink;">The never type</span>

never represents a type that never has a return value; for example, if an exception is thrown or there is an infinite loop, the function never finishes executing and can never have a return value 

### 4. <span style="color: pink;">Value types</span>

TypeScript specifies that a single value is also a type, called a "value type". 

```typescript
let a:123=123
let b:"hello"="hello" 
```

## 5. <span style="color: #1f2937;">About the tsconfig.json file</span>

The tsconfig.json file is the configuration file of a TypeScript project. Through the tsconfig.json file, we can specify compiler options to customize the behavior of TypeScript compilation. 

Placed in the project's root directory 

The tsconfig.json file is mainly used by the tsc compiler 

Generate the tsconfig.json file by running the following command 

```typescript
tsc --init 
```

The following are common configurations:

`compilerOptions` (compiler options) is the most common configuration item in `tsconfig.json`:

| Option | Description |
|------|------|
| `target` | The ECMAScript version after compilation |
| `module` | Module system (CommonJS, ES2015, etc.) |
| `outDir` | Output directory for compiled JS files |
| `sourceMap` | Whether to generate source map files |
| `strict` | Whether to enable strict mode |
| `include` / `exclude` | Files to include/exclude |
| `baseUrl` / `paths` | Module resolution and path aliases |
| `references` | Reference other TypeScript projects |
| `files` | Manually specify the list of files to compile |

## 6. <span style="color: #1f2937;">Arrays and Tuples</span>

### 1. <span style="color: pink;">Arrays</span>

In ts, all members of an array must have the same type, and the number can be indeterminate 

Array declaration syntax: 

`let arr: type[] = []`

Or 

`let arr: Array<type> = []`  // this form is essentially <span style="color: #FF9800;">**generics**</span>

Usage example 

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

### 2. <span style="color: pink;">Tuples</span>

A tuple can contain elements of different types, each with a predefined position. A type must be specified for each element 

`let arr: [type1, type2] = [data1, data2]`

```typescript
let arr:[string, number, boolean] = ["A", 123, true]
//先声明再赋值
let arr2:[boolean, string]

arr2[0] = true;
arr2[1] = "123"

//如果后续通过任何方法向数组添加数据，也可以，后添加的数据是前面每个数据的<span style="color: #FF9800;">**联合类型**</span>
arr2.push("123") 
```

## 7. <span style="color: #1f2937;">Objects</span>

For objects, we should constrain the type of each property in the object rather than constraining the type of the object as a whole 

Basic syntax 

```typescript
let obj: {name:string, age:number} = {name:"小明", age:18} 
```

Example 

```typescript
let a:{age:number,name:string}={name:"张三",age:18}
//先声明再赋值
let a2:{salary:number,address:string}
a2={salary:3500,address:"北京"}
//添加属性
a2.salary=4500 
```

### 1. <span style="color: pink;">Optional properties</span>

Adding a question mark after a property name means the property is optional; an object can have any number of optional properties 

```typescript
let a:{name:string,age?:number}
a={name:"hello"} //正常执行，因为age可以不给 
```

### 2. <span style="color: pink;">Arbitrary properties</span>

If I only want an object to necessarily have property a, while the other properties are up to me 

```typescript
let a: {name:string,[propName:string]:any}
//propName代表属性名，肯定是字符串，propName只是形参，可以换成别的名字 任意属性只有一个没有多个，它代表了其他的所有属性
//任意属性的类型一定是其他类型（包含可选属性）的父类
a = {name:"张三",age:18,salary:3500} 
```

Exercise 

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

### 3. <span style="color: pink;">Readonly properties</span>

Adding readonly before an object property means the property can only be accessed, not modified; an object can have any number of readonly properties 

```typescript
let obj: {readonly name:string,age:number}
obj = {name:"小红",age:18}
obj.age = 20; // 正确
obj.name="哈哈" // 错误，因为是只读的 
```

## 4. <span style="color: #1f2937;">About built-in objects</span>

```typescript
let b: Boolean = new Boolean(1);
let e: Error = new Error('Error occurred');
let d: Date = new Date();
let r: RegExp = /[a-z]/;
let body: HTMLElement = document.body;
let allDiv: NodeList = document.querySelectorAll('div'); 
```

## 8. <span style="color: #1f2937;">Functions</span>

### 1. <span style="color: pink;">Basic usage</span>

A function's type declaration requires giving the parameter types and the return value type when declaring the function. 

```typescript
function fn(m:number,n:string):string{
    return n+m
} 
```

If there is no return value, it is of type void 

```typescript
function fn(m:number, n:string):void {
    console.log(m+n)
} 
```

Declaring a function in the form of variable assignment 

```typescript
let fn=function(m:number,n:string):void{console.log(m+n)}
//换成箭头函数的写法
let fn=(m:number,n:string):void=>{console.log(m+n)} 
```

Defining a function type separately 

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

In fact, the above code only defines types for the anonymous function on the right side of the equals sign, while fn on the left side is inferred through the assignment operation via <span style="color: #FF9800;">**type inference**</span>. If we need to manually add a type to fn, it should be like this: 

```typescript
let fn:(m:number,n:string)=>void=(m:number,n:string):void=>{console.log(m+n)} 
```

:::tip
**When declaring functions in your work, the `function` keyword declaration style is more recommended.**
:::
 
### 2. <span style="color: pink;">Optional parameters</span>

If a parameter is optional, a question mark must be added after the parameter 

A function can have multiple optional parameters 

Note that optional parameters must come after required parameters. In other words, no required parameter is allowed after an optional parameter: 

```typescript
function fn(m:number, n?:string):void {
    console.log(m+n)
}
fn(8) 
```

### 3. <span style="color: pink;">Omitting parameters</span>

The actual number of arguments passed to a function can be fewer than the number of parameters specified by the type, but not more, i.e. TypeScript allows omitting parameters. 

```typescript
let fn:(a:number, b:number) => number;
fn = (a:number) => a; // 正确
fn = (a:number, b:number, c:number) => a; // 错误 
```

This is because JavaScript functions often have extra parameters when declared, and only some of them may be passed in actual use. 

For example, the parameter of the array's forEach() method is a function that has three parameters by default, (item, index, array) => void, but in practice often only the first parameter is used, (item) => void. 

Therefore, TypeScript allows a function to receive fewer parameters than declared. 

### 4. <span style="color: pink;">rest parameters</span>

A rest parameter represents all the remaining parameters of a function; it can be an array (remaining parameters of the same type) or a tuple (remaining parameters of different types). 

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

## 9. <span style="color: #1f2937;"><span style="color: #FF9800;">**Union Types**</span></span>

<span style="color: #FF9800;">**Union types**</span> (Union Types) means the value can be one of several types. 

```typescript
//<span style="color: #FF9800;">**联合类型**</span>使用 | 分隔每个类型。
var val:string|number |string[] | ()=>number
val = 12 //ok
val = "hello" //ok 
```

So when we previously defined arrays storing different data, we could also use <span style="color: #FF9800;">**union types**</span> 

```typescript
const arr: (number | string)[ ] = [1, "string", 2]; 
```

In particular, if you access properties or methods of a <span style="color: #FF9800;">**union type**</span>: 

When TypeScript is not sure which type a variable of a <span style="color: #FF9800;">**union type**</span> actually is 

We can only access the properties or methods common to all types in this <span style="color: #FF9800;">**union type**</span>: 

```typescript
function getLength(something: string | number): number {
    return something.length;
}

// index.ts(2,22): error TS2339: Property 'length' does not exist on type 'string | number'.
// Property 'length' does not exist on type 'number' 
```

Accessing properties common to string and number is fine 

```typescript
function getString(something: string | number): string {
    return something.toString();
} 
```

How to write a <span style="color: #FF9800;">**union type**</span> 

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

## 10. <span style="color: #1f2937;"><span style="color: #FF9800;">**Type Aliases**</span></span>

In TypeScript, a <span style="color: #FF9800;">**type alias**</span> gives an existing type a new name. It can be used to improve code readability and maintainability, and to reduce duplicate type definitions. 

The most basic usage 

```typescript
type MyString = string;
let a:MyString="hello" 
```

//the type keyword can give an alias to primitive values, <span style="color: #FF9800;">**union types**</span>, tuples, and any type we define 

```typescript
type Add = (x: number, y: number) => number;
let add: Add = (arg1: string, arg2: string): string => arg1 + arg2; // error 不能
将类型“(arg1: string, arg2: string) => string”分配给类型“Add”
type Directions = 'up' | 'Down' | 'Left' | 'Right'
let toWhere : Directions = 'Down' 
```

Using <span style="color: #FF9800;">**type aliases**</span> with object arrays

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

Combined with the previous syntax of <span style="color: #FF9800;">**union types**</span>

```typescript
type A={name:string}
type B=number
type C=A|B|"哈哈"|string
let str:C=8 
```

## 11. <span style="color: #1f2937;"><span style="color: #FF9800;">**Type Inference**</span></span>

If no type is explicitly specified, TypeScript infers a type according to the rules of <span style="color: #FF9800;">**type inference**</span> (Type Inference). 

Although the following code does not specify types, it reports an error at compile time: 

```typescript
let a=1;
a="hello" //error: Type 'string' is not assignable to type 'number'. 
```

If there is no assignment at definition time, no matter whether there is an assignment later, it will be inferred as type any and not type-checked at all: 

```typescript
let a;
a="hello"; //正确
a=7; //正确 
```

<span style="color: #FF9800;">**Type inference**</span> for function parameters 

```typescript
function fn(x,y){ //x y被推断为any console.log(x+y) } 
```

## 12. <span style="color: #1f2937;">The typeof and keyof Operators</span>

## 1. <span style="color: #1f2937;">typeof</span>

In JavaScript, the typeof operator can only return eight kinds of results, and they are all strings. 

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

TypeScript ported the typeof operator to type operations; its operand is still a value, but what it returns is not a string but the TypeScript type of that value. 

```typescript
const a = { x: 0 };
type T0 = typeof a; // { x: number }
type T1 = typeof a.x; // number 
```

typeof in ts obtains the type of a value based on an existing value, simplifying code writing 

```typescript
const myVariable = 42;
type MyVariableType = typeof myVariable; // MyVariableType 的值为 "number" 
```

### 2. <span style="color: pink;">keyof</span>

The keyof operator takes an object type as a parameter and returns a <span style="color: #FF9800;">**union type**</span> composed of all the key names of that object. 

keyof <span style="color: #FF9800;">**type alias**</span> 

```typescript
keyof {} 
```

Exercise

```typescript
type Person={name:string,age:number}
type MyType=keyof Person //name|age
//type MyType=keyof {name:string,age:number} //name|age
let a:MyType="name" 
```

## 13. <span style="color: #1f2937;"><span style="color: #FF9800;">**Mapped Types**</span></span>

<span style="color: #FF9800;">**Mapped types**</span>: create a new type (object type) based on an old type, reducing duplication and improving development efficiency. 

<span style="color: #FF9800;">**Mapped types**</span> can only be used in <span style="color: #FF9800;">**type aliases**</span>, not in interfaces. 

What follows in is a <span style="color: #FF9800;">**union type**</span>, which can also be a <span style="color: #FF9800;">**union type**</span> produced by keyof 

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

Used together with optional properties

```typescript
type My="a" | "b" | "c"
type MyType={{key in My} // {a?:number, b?:number, c?:number}
let obj:MyType={a:123} 
```

Used together with readonly properties

```typescript
type My="a" | "b" | "c"
type MyType={readonly [key in My]:number} // {readonly a:number, readonly b:number, readonly c:number}
let obj:MyType={a:123,b:2,c:88}
obj.a=888 // 报错 
```

## 14. <span style="color: #1f2937;">Interfaces</span>

### 1. <span style="color: pink;">Basic usage</span>

In TypeScript, we use interfaces (Interfaces) to define the type of an object. 

Previously we defined object types all in the form {name:string,age:number} 

But if other objects of mine have the same structure, we shouldn't have to redeclare this type for every object, so interfaces are needed

An interface is essentially defining a template; objects declared later must all follow the requirements of this template 

```typescript
interface Person{
    name:string,
    age:number,
    salary:number
}
let obj:Person={name:"张三",age:18,salary:3500} 
```

Interfaces likewise support readonly properties, optional properties, and arbitrary properties 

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

## 2. <span style="color: #1f2937;">Interface inheritance</span>

If you need to create a new interface and part of its content has already been defined in an existing interface, you can inherit directly without redefining it 

Syntax: 

```typescript
interface 接口名 extends 另一个接口名 
```

As long as interface inheritance exists, the object implementing the interface must implement all properties of that interface and of the interfaces it inherits 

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

An interface can be inherited by multiple interfaces; likewise, an interface can inherit multiple interfaces, with multiple interfaces separated by commas 

When inheriting multiple interfaces, the properties defined by each inherited interface must all be implemented 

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

Multi-level inheritance: you need to implement this interface as well as the inherited interfaces and the interfaces that inherit them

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

## 3. <span style="color: #1f2937;">Interfaces with the same name are merged</span>

Interfaces with the same name do not conflict; instead they are merged into one 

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

## 4. <span style="color: #1f2937;">Using <span style="color: #FF9800;">**union types**</span> in interfaces</span>

```typescript
interface Person{
    name:string,
    age:number,
    address:string
    hobby:string[] | ( ()=>void)
} 
```

## 5. <span style="color: #1f2937;">Interfaces can also be used to define arrays</span>

But it is not recommended; for defining arrays, prefer the approach we discussed earlier 

```typescript
interface MyArr{
    [index:number]:string
}
let arr:MyArr = ["@", "3"] 
```

## 6. <span style="color: #1f2937;">Interfaces can also define functions</span>

```typescript
interface MyArr{
    (a:number):number
}
let fn:MyArr=function(a:number){return 123} 
```

## 7. <span style="color: #1f2937;">Differences between interfaces and <span style="color: #FF9800;">**type aliases**</span></span>

The differences between interface and type are the following:

| Feature | `type` | `interface` |
|------|--------|-------------|
| Representing non-object types | ✅ Yes | ❌ Can only represent object types |
| Inheritance | ❌ Not supported (use `&` intersection) | ✅ Supports `extends` |
| Same-name merging | ❌ Error | ✅ Automatic merging |
| Mapped types | ✅ Supported | ❌ Not supported |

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

## 15. <span style="color: #1f2937;"><span style="color: #FF9800;">**Intersection Types**</span></span>

<span style="color: #FF9800;">**Intersection types**</span> (Intersection Types) are used to combine multiple types to produce a new type containing the features of all those types. It can be understood as merging multiple types into one larger type, where the new type has all the members of the original types. The & symbol denotes an intersection type. 

```typescript
type Person={name:string,age:number}
type Emp={salary:number,address:string}
type C=Person&Emp&{height:number}
let obj:C={name:"张三",age:18,salary:3500,address:"beijing",height:180} 
```

```typescript
type C=string&number 
```

## 16. <span style="color: #1f2937;">Type Assertion</span>

### 1. <span style="color: pink;">Basic usage</span>

A type assertion is when I clearly know that my data must be a string, and I tell the compiler that you don't need to check it. 

Syntax:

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

## 2. <span style="color: #1f2937;">.Asserting a <span style="color: #FF9800;">**union type**</span> as one of its types</span>

When TypeScript is not sure which type a variable of a <span style="color: #FF9800;">**union type**</span> actually is, we can only access the properties or methods shared by all types in this <span style="color: #FF9800;">**union type**</span> 

```typescript
// type C=string|number
function fn(m:string|number){
    (m as string).substring(1)
}
fn(100)//错误 
```

:::warning
**Type assertions can only deceive the TypeScript compiler** so that it does not report errors, but they **cannot avoid runtime errors**. Use assertions with caution!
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

Example 

```typescript
let student = {} as {name: string}
student.name = "张三" 
```

## 3. <span style="color: #1f2937;">Asserting any type as any</span>

```typescript
let num:number=1;
console.log((num as any).length) 
```

### 4. <span style="color: pink;">Asserting any as any type</span>

```typescript
let a:any=5;
console.log((a as number).length) // 报错 
```

### 5. <span style="color: pink;">Asserting a parent class as a child class</span>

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

### 6. <span style="color: pink;">Non-null assertion</span>

```typescript
type MyFn=() => number
function fn(m:MyFn | undefined){
    let num = m!()
    let num2 = m() // 错误写法
} 
```

### 7. <span style="color: pink;">Double assertion (not recommended)</span>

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

## 17. <span style="color: #1f2937;">enum Enumeration Types</span>

### 1. <span style="color: pink;">Basic usage</span>

The enum (enum) type is used to define some named numeric constants. When an element has a fixed set of possible values, Enum can be used to improve code readability and maintainability 

Strings stored in a database are relatively large 

We often have scenarios like this: for example, agreeing with the backend developer that order status starts at 0, unpaid is 1, in transit is 2, delivery complete is 3, received is 4. Such plain numbers make the code lack readability. Enums are for such scenarios. <span style="color: #4CAF50;">Enums allow us to define some constants with meaningful names. Using enums can clearly express our intent. TypeScript supports numeric enums and string enums. 

The value of the first item in an enum type is 0 by default, and so on, each increasing by 1 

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

When only Start = 1 is written, the subsequent enum variables are incremented 

If =1 is not written, the default initial value is 0 and increments in turn 

### What problems do enum types solve

:::info
**The value of enum types:**
1. If numbers are used directly, the meaning cannot be known
2. If characters are used directly, first, they are easy to misspell; second, the stored data is too large
3. Using enum types is more convenient
:::

### 2. <span style="color: pink;">Manual assignment</span>

```typescript
enum Days {Sun = 7, Mon = 1, Tue, Wed, Thu, Fri, Sat};
console.log(Days["Sun"] === 7); // true
console.log(Days["Mon"] === 1); // true
console.log(Days["Tue"] === 2); // true
console.log(Days["Sat"] === 6); // true 
```

In the example above, enum members without manual assignment continue incrementing from the previous enum member. 

If an enum member without manual assignment duplicates a manually assigned one, TypeScript will not notice this: 

```typescript
enum Days {Sun = 3, Mon = 1, Tue, Wed, Thu, Fri, Sat};
console.log(Days["Sun"] === 3); // true
console.log(Days["Wed"] === 3); // true
console.log(Days[3] === "Sun"); // false
console.log(Days[3] === "Wed"); // true 
```

Practical use cases for manual assignment suit cases with special requirements on numbers 

```typescript
enum Status {
    Success = 200,
    NotFound = 404,
    Error = 500
} 
```

### 3. <span style="color: pink;">Using computed values</span>

When defining values in numeric enums, computed values and constants can be used. But note that if a field uses a computed value or constant, the field immediately after it must have an initial value set, and the default incremental value cannot be used here, 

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

### 4. <span style="color: pink;">Reverse mapping</span>

When we define an enum value, we can get the corresponding value via Enum['key'] or Enum.key 

value. TypeScript also supports reverse mapping, but reverse mapping only supports numeric enums; the string enums we will discuss later do not support it 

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

### 5. <span style="color: pink;">String enums</span>

String enum values require that the value of every field must be a string literal, or another string enum member in the same enum value 

```typescript
enum Message {
    Error = "Sorry, error",
    Success = "Hoho, success"
}
console.log(Message.Error); // 'Sorry, error' 
```

Example 

```typescript
//订单
enum OrederStatus{
    Detail="/api/detail",
    List="/api/data/list",
    Owner="/user/owner",
} 
```

### 6. <span style="color: pink;">Heterogeneous enums (not recommended)</span>

Simply put, a heterogeneous enum is one whose member values include both numeric and string types, as follows

:::warning
**Heterogeneous enums are not recommended**, as they make the code confusing.
:::
 : 

```typescript
enum Result {
    Faild = 0,
    Success = "Success"
} 
```

## 18. <span style="color: #1f2937;"><span style="color: #FF9800;">**Generics**</span></span> 
<span style="color: #FF9800;">**Generics**</span> Generics) means the feature of not specifying a concrete type in advance when defining a function, interface, or class, but specifying the type when using it 

Simply put, <span style="color: #FF9800;">**generics**</span> are actually type parameters 

Define formal parameters (type variables) at definition time, and pass in actual arguments (the actual type) when using it 

## 1. <span style="color: #1f2937;">Using <span style="color: #FF9800;">**generics**</span> in functions</span> 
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

Type inference is not always correct; use it with caution. The following is a case 

```typescript
function fn2<T>(arr1:T[], arr2:T[]):T[] {
    return arr1.concat(arr2)
}
fn2([1,2],["a","b"])//错误
fn2<number|string>([1,2],["a","b"])//正确 
```

## 2. <span style="color: #1f2937;">Using <span style="color: #FF9800;">**generics**</span> in interfaces</span> 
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

## 3. <span style="color: #1f2937;">Using <span style="color: #FF9800;">**generics**</span> in classes</span> 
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

<span style="color: #FF9800;">**Generics**</span> can use basic types such as string number boolean, and can also be interfaces, arrays, etc. 

Example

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

<span style="color: #FF9800;">**Generics**</span> can be used to define arrays 

`let arr2: Array<number> = [2, 3, 4]`  // Array is a built-in interface that accepts a type T 

```typescript
interface Array<T> {
    /**
    * Returns the value of the first element 
```

## 4. <span style="color: #1f2937;">Using <span style="color: #FF9800;">**generics**</span> in <span style="color: #FF9800;">**type aliases**</span></span> 
```typescript
type C<T>={value:T}
let obj:C<string>={value:"hello"} 
```

### 5. <span style="color: pink;">Multiple type parameters</span>

```typescript
function fn<T,U>(arr:T[],f:(arg:T)=>U):U[ ] {
    return arr.map(f)
}

fn<string,number>(["1","2","3"], (item)=>parseInt(item)) 
```

### 6. <span style="color: pink;">Type parameter default values</span>

```typescript
function fn<T=string>(m:T){
    return m
}
fn(123)//正确 因为类型推断覆盖掉了默认类型 
```

Type parameter default values are mostly used in class 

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

## 7. <span style="color: #1f2937;">Generic constraints</span>

When using <span style="color: #FF9800;">**generics**</span> inside a function, since we do not know in advance which type it is, we cannot freely operate on its properties or methods: 

A larger type extends a more specific type any extends number; the larger type must include the more specific type that follows 

```typescript
function loggingIdentity<T>(arg: T): T {
console.log(arg.length);
return arg;
}
// index.ts(2,19): error TS2339: Property 'length' does not exist on type 'T'. 
```

#### Example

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

## 8. <span style="color: #1f2937;">About <span style="color: #FF9800;">**generic**</span> nesting</span>

A nested form like <A<b>> means using <span style="color: #FF9800;">**generics**</span> with multiple levels of nesting in TypeScript. 

In <span style="color: #FF9800;">**generics**</span>, angle brackets < and > can be used to enclose the <span style="color: #FF9800;">**generic**</span> parameters. When multiple levels of nesting occur, such as <A<b>>, it means that one parameter b in the <span style="color: #FF9800;">**generic**</span> type A is another <span style="color: #FF9800;">**generic**</span> type or a type with <span style="color: #FF9800;">**generic**</span> parameters. 

This nested form is mainly used for more complex data structures and algorithm design; it allows <span style="color: #FF9800;">**generics**</span> to reference parameters of other <span style="color: #FF9800;">**generic**</span> types, thereby achieving more flexible and abstract generic constraints. 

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

## 19. <span style="color: #1f2937;">class Classes</span>

class in js 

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

class in ts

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

### 1. <span style="color: pink;">About inheritance</span>

Inheritance lets us write code shared by multiple classes in a single parent class 

This way you only need to write it once, and all child classes simultaneously have the properties and methods of the parent class 

If a child class and the parent class have the same name, the parent class method is overridden (method overriding) 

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

### 2. <span style="color: pink;">Access modifiers</span>

TypeScript can use three access modifiers (Access Modifiers):

| Modifier | Access scope |
|--------|----------|
| `public` (default) | Accessible anywhere |
| `private` | Accessible only inside the **current class** |
| `protected` | Accessible in the current class and in **subclasses** | 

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

### 3. <span style="color: pink;">Abstract classes</span>

Abstract method: a method without a body 

Abstract methods can only appear in abstract classes; a class containing abstract methods is definitely an abstract class 

Abstract methods in an abstract class must be implemented by subclasses (which can be indirect subclasses). 

An abstract class does not necessarily contain abstract methods 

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

### 4. <span style="color: pink;">The implements keyword</span>

In TypeScript, the implements keyword is used to check whether a class follows a specific interface. An interface (Interface) is a very powerful tool in TypeScript; it describes the shape (Shape) of a set of methods and properties, but does not implement them. 

A class can implement multiple interfaces at the same time 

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

## 20. <span style="color: #1f2937;">Modules</span>

ts modularization is built on the basis of es6 modularization, and has many differences from the way it is written in JS 

Any file containing import or export statements is a module. Correspondingly, if a file does not contain export statements, it is a global script file. 

A module itself is a scope and does not belong to the global scope. Variables, functions, and classes inside a module are visible only internally and are invisible outside the module. Interfaces exposed to the outside must be declared with the export command; if other files want to use the module's interfaces, they must use the import command to bring them in. 

If a file does not contain export statements but you want to treat it as a module (i.e. internal variables are invisible to the outside), you can add a line of statement at the top of the script. 

```typescript
export {}; 
```

### 1. <span style="color: pink;">Basic import and export</span>

Export 

```typescript
export let a=1;
export const b=function(){
    console.log(1)
}
let c="hello"
export default c 
```

Import 

```typescript
import c, { a,b } from "./a";
console.log(a,b,c) 
```

### 2. <span style="color: pink;">Type export</span>

Type exports are generally complex types; do not export basic simple types 

For interfaces, the syntax after normal export and default export is the same 

Type export: 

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

Benefits of adding the type keyword when exporting or importing 

1.Reduce the size of the compiled output files 

2.Avoid unnecessary runtime overhead 

3.Express intent clearly 

### 3. <span style="color: pink;">Type import</span>

```typescript
import type { obj, Person2, Person } from "./a";//方式1
import { obj, Person2, Person } from "./a";//方式2
import {type obj, type Person2, type Person } from "./a";//方式1 
```

## 4. <span style="color: #1f2937;">About default export of interfaces</span>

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

### 5. <span style="color: pink;">Re-export</span>

```typescript
export type{Person} from "./a"
export * from "./b" //重导出所有 
```

The purpose of re-exporting is that when your file needs types defined by many modules, you can define a separate file and re-export these templates, so our project files only need to import this one re-export file 

## 21. <span style="color: #1f2937;">namespace</span>

In TypeScript, namespace is an early concept used to provide namespace functionality, helping organize code and prevent name conflicts. With the introduction of ECMAScript 2015 (ES6) modules, the use of namespace decreased, because ES6 modules provide a better code organization mechanism. However, namespace still has its uses in some specific scenarios (especially in global script environments without a module system). 

The official docs no longer recommend using namespace either 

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

Namespaces can be nested, and can define data, functions, types, etc. 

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

Essentially its role is the same as es6 modularization. 

## 22. <span style="color: #1f2937;">The declare keyword</span>

The declare keyword is used to tell the compiler that a certain type exists and can be used in the current file. 

Its main role is to let the current file use types declared in other files. For example, if your own script uses a function defined by an external library, the compiler will report an error because it does not know the type definition of the external function; at this point you can use the declare keyword in your own script to tell the compiler the type of the external function. In this way, compiling a single script will not report an error because it uses an external type. 

An important feature of the declare keyword is that it only informs the compiler that a certain type exists and does not need to give a concrete implementation. For example, describing only the type of a function without giving the implementation is impossible without using declare. 

declare can only be used to describe existing variables and data structures, and cannot be used to declare new variables and data structures. In addition, all declare statements will not appear in the compiled files. 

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

### 1. <span style="color: pink;">About the loading mechanism of .d.ts files</span>

The .d.ts files in TypeScript are type declaration files; they are used to provide TypeScript with type information about the structure of JavaScript code. In TypeScript, the introduction mechanism of .d.ts files has the following cases 

### 1. <span style="color: pink;">Same-name import</span>

For modules you write yourself, TypeScript imports the type declaration file with the same name as the file by default. For example, if you have a foo.js file and a foo.d.ts file in the same directory, when you import that module in TypeScript, the type information will be provided by foo.d.ts. 

### 2. <span style="color: pink;">Automatic import</span>

For third-party libraries installed via npm such as lodash, if you have installed the corresponding type declarations (for example via npm install @types/lodash ), TypeScript will automatically recognize these declaration files in node_modules/@types without explicitly importing them. 

This can be changed via configuration 

```typescript
typeRoots设置类型模块所在的目录，默认是node_modules/@types 
```

Modules in this directory are automatically added to compilation. Once this property is specified, the type modules in the default value node_modules/@types will no longer be used. 

The value of this property is an array; each member of the array is a directory, and their paths are relative to the tsconfig.json location. 

```json
{
    "compilerOptions": {
    "typeRoots": ["/typings", "/vendor/types"]
    }
} 
```

## 3. <span style="color: #1f2937;">Configuring automatic loading via tsconfig.json</span>

The include property is used to indicate which files the TypeScript compiler should include 

```typescript
{
    ...
    "include": [
    "src/**/*"
    ]
}
// src/**/* 表示包含 src 目录下的所有文件和子目录中的所有文件，无论文件的扩展名是什么，都应该纳入 TypeScript 编译的范围 
```

"src/*/": this is a glob pattern, where: 

src/ means the source code is located in the src directory under the project root directory. 

** means any number of subdirectories (including zero); this is a wildcard. 

means any number of characters (excluding path separators), which is also a wildcard. 

If tsconfig.json does not make any special settings, by default it loads all .d.ts files, including those in the root directory and in any folder 

### 4. <span style="color: pink;">Triple-slash directives</span>

You can add the following directive at the top of a file to explicitly tell TypeScript to include a specific .d.ts 

file: 

```typescript
/// <reference path="my-declaration-file.d.ts" /> 
```

This approach is not recommended for modularized code; it is suitable for global script scenarios. 

### 2. <span style="color: pink;">Third-party libraries</span>

It is obviously unrealistic for all of us to add the types ourselves 

First: many third-party libraries come with type declaration files by default, so we don't need to worry about those 

Second: if they don't come with them, the ts community basically provides their type files too. The TypeScript community mainly uses the DefinitelyTyped repository, where all kinds of type declaration files are submitted; it already contains several thousand third-party libraries. 

These declaration files are all published as separate libraries under the npm @types namespace. For example, jQuery's type declaration file is published as the @types/jquery library; just install that library to use it. 

```bash
$ npm install @types/jquery --save-dev 
```

Running the above command installs the @types/jquery library into the project's node_modules/@types/jquery directory; the index.d.ts file inside is jQuery's type declaration file 

## 3. <span style="color: #1f2937;">declare module,declare namespace</span>

#### declare module

declare module is used to declare the types of external modules. When using third-party modules (such as a certain npm package), you can use this approach to define the module's type declarations. Usually, you use declare module in type declaration files (.d.ts files). 

It is used to define the type declarations of a module, and such declarations can be imported. This usually applies to file modules. In the ES6 module system, any file containing top-level import or export is regarded as a module 

#### In ts, what kind of file does the module in declare module refer to?

In TypeScript, declare module is used to declare external modules. This "module" refers to a file or library introduced via import / require etc. It may be an npm library, such as lodash or jQuery, or another JavaScript/TypeScript file in your project. 

The 'jquery' in this declare module 'jquery' is the so-called "module". Here it is a string, and you can write any module name you want. This string must fully match the module name you use in import / require in your code; if you write import $ from 'jquery' , then TypeScript will go to declare module 'jquery' to see whether there is a corresponding type declaration. 

#### declare namespace

declare namespace is used to declare namespaces for global code. For example, if you have some global variables or global libraries, you can use a namespace to enclose their type declarations. This applies to script environments rather than module environments. 

It is used to define namespaces for global variables, and these variables may be introduced by external scripts or global libraries. Its usage scenarios are generally global code without a module concept (scripts introduced directly in a web page via the `<script>` tag) 

## 4. <span style="color: #1f2937;">declare can, when adding properties and methods to external modules, give the type description of the added parts</span>

The following is another example. A project has multiple modules; in one module, you can extend the types of another module's interface. 

Because interface with the same name will automatically merge their type declarations. 

```typescript
import { A } from "./index";

declare module "./index" {
    interface A{
    y:number
    }
}

let count: A = { x: 5, y: 2 } 
```

## 5. <span style="color: #1f2937;">The module names described by declare module can use wildcards</span>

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

In the example above, the module name my-plugin-* means it matches all module names starting with my-plugin- (such as my-plugin-logger ). 

### 6. <span style="color: pink;">Triple-slash commands</span>

The triple-slash command (///) is a TypeScript compiler command used to specify compiler behavior. It can only be used at the top of a file; if used elsewhere, it is treated as an ordinary comment 

The most common triple-slash directives are the following two: 

1. /// <reference path="..." /> : used to specify the path of the file to reference, telling the compiler to include this file in the compilation process. 

2. /// <reference types="..." /> : used to declare a type dependency on a package, usually for referencing declarations from @types packages. 

#### Example

#### reference path

Use the /// <reference path="..." /> comment to tell the TypeScript compiler to include an additional file: 

```typescript
/// <reference path="some-library.d.ts" />
import * as someLibrary from 'some-library'; 
```

In this example, some-library.d.ts contains the type declarations of the 'some-library' module. When the TypeScript compiler processes this file, it will also take into account the declarations in some-library.d.ts. 

This approach is most common when writing declaration files, to ensure that reference relationships exist between declaration files. 

#### reference types

Use /// <reference types="..." /> when you want to reference a set of type declarations from an @types package or other type declaration files, and at compile time you do not want or need to reference its actual implementation: 

```typescript
/// <reference types="node" />
import * as fs from 'fs'; 
```

In this example, we declare node to let TypeScript know that the name fs refers to the file system module in Node.js. 

#### Notes

The TypeScript team encourages developers to use ES6-style import statements to load modules and types as much as possible, because this is the standard way to resolve module paths. Triple-slash directives should only be used when strictly necessary, such as when using old or non-modularized code. 

As TypeScript evolves and the module resolution algorithm improves, triple-slash directives are no longer needed in most cases 

## 23. <span style="color: #1f2937;">Detailed configuration of the tsconfig.json file</span>

#### exclude

The exclude property is an array that must be used together with the include property, and is used to remove specified files from the compilation list. It also supports the same wildcards as the include property. 

```json
{
    "include": ["**/*"], 
    "exclude": ["**/*.spec.ts"]
} 
```

#### extends

tsconfig.json can inherit the configuration of another tsconfig.json file. If a project has multiple configurations, the common configuration can be written as tsconfig.base.json and the other configuration files inherit from it, which makes maintenance and modification easier. 

The extends property specifies the configuration file to inherit. It can be a local file. 

```json
{
    "extends": "../tsconfig.base.json"
} 
```

If the path specified by the extends property does not start with ./ or ../, the compiler will look for the specified configuration file in the node_modules directory. 

The extends property can also inherit tsconfig files inside published npm modules. 

```json
{
    "extends": "@tsconfig/node12/tsconfig.json"
} 
```

The tsconfig.json specified by extends is loaded first, and then the current tsconfig.json is loaded. If both have properties with the same name, the latter overrides the former. 

#### files

The files property specifies the list of files to compile; if one of the files does not exist, an error is reported. 

It is an array; files listed earlier are compiled first. 

```json
{
    "files": ["a.ts", "b.ts"]
} 
```

This property must list files one by one and does not support file matching. If there are many files, it is recommended to use the include and exclude properties. 

#### include

The include property specifies the list of files to compile; it supports both listing files one by one and wildcards. File positions are relative to the current configuration file. 

```json
{
    "include": ["src/**/*", "tests/**/*"]
} 
```

The include property supports three wildcards. 

?: represents a single character 

*: represents any characters, excluding path separators 

**: specifies any directory level. 

If no file extension is specified, .ts , .tsx and .d.ts files are included by default. If allowJs is enabled, then .js and .jsx are also included. 

#### references

The references property is an array whose members are objects; it suits the case where a large project consists of many small projects, and is used to set the underlying projects that need to be referenced. 

```json
{
    "references": [
    { "path": "../pkg1" },
    { "path": "../pkg2/tsconfig.json" }
]
} 
```

The path property of the references array member object can be either a directory containing the tsconfig.json file or the file itself. 

At the same time, the tsconfig.json of the referenced underlying project must enable the composite property. 

```json
{
    "compilerOptions": {
    "composite": true
    }
} 
```

#### compilerOptions

The compilerOptions property is used to customize compilation behavior. This property can be omitted, in which case the compiler will use the default settings. 

#### allowJs

allowJs allows a TypeScript project to load JS scripts. When compiling, JS files are also copied to the output directory. 

```json
{
    "compilerOptions": {
    "allowJs": true
    }
} 
```

#### alwaysStrict

alwaysStrict ensures that scripts are parsed in ECMAScript strict mode, so there is no need to write "use strict" at the top of the script. Its value is a boolean, defaulting to true . 

#### allowSyntheticDefaultImports

allowSyntheticDefaultImports allows the import command to load modules without default output by default. 

For example, with this setting enabled, you can write import React from "react"; instead of import * as React from "react"; . 

#### allowUnreachableCode

allowUnreachableCode sets whether code that can never be executed is allowed. Its value has three possibilities. 

undefined: the default value, and the editor shows a warning. 

true: ignore code that can never be executed. 

false : the compiler reports an error. 

#### allowUnusedLabels

allowUnusedLabels sets whether unused code labels are allowed. Its value has three possibilities. 

undefined: the default value, and the editor shows a warning. 

true: ignore unused code labels. 

false: the compiler reports an error. 

#### baseUrl

The value of baseUrl is a string, specifying the base directory of the TypeScript project. 

Since the location of tsconfig.json is used as the base directory by default, this property is generally not needed. 

```json
{
    "compilerOptions": {
    "baseUrl": "./"
    }
} 
```

In the example above, baseUrl is the current directory ./. Then, when encountering the following statement, TypeScript will start from ./ to find hello/world.ts . 

```typescript
import { helloWorld } from "hello/world"; 
```

#### checkJs

checkJS sets that type checking is also performed on JS files. Enabling this property also automatically enables allowJs. It is equivalent to adding the // @ts-check command at the top of the JS script. 

```json
{
    "compilerOptions": {
    "checkJs": true
    }
} 
```

#### composite

composite enables certain settings so that the TypeScript project can perform incremental builds; it is often used together with the incremental property. 

#### declaration

declaration sets whether a type declaration file .d.ts is generated for each script during compilation. 

```json
{
    "compilerOptions": {
    "declaration": true
    }
} 
```

#### declarationDir

declarationDir sets the directory where the generated .d.ts files are located. 

```json
{
    "compilerOptions": {
    "declaration": true,
    "declarationDir": "./types"
    }
} 
```

#### declarationMap

declarationMap sets that, while generating .d.ts type declaration files, the corresponding Source Map files are also generated. 

```json
{
    "compilerOptions": {
    "declaration": true,
    "declarationMap": true
    }
} 
```

#### emitBOM

emitBOM sets whether to add a byte order mark BOM at the head of the compiled result file; the default value is false . 

#### emitDeclarationOnly

emitDeclarationOnly sets that after compilation only .d.ts files are generated and no .js files are generated. 

#### esModuleInterop

esModuleInterop fixes some compatibility issues between CommonJS and ES6 modules. 

If the module property is node16 or nodenext , then esModuleInterop defaults to true ; otherwise it defaults to false . 

Enabling this property makes TypeScript strictly check whether compatibility issues exist when using the import command to load CommonJS modules. 

```typescript
import * as moment from 'moment'
moment(); // 报错 
```

In the example above, according to the ES6 specification, moment in import * as moment is an object and cannot be called as a function, so the second line reports an error. 

The solution is to rewrite the above statement and change it to load the default interface. 

```typescript
import moment from 'moment'
moment(); // 不报错 
```

After enabling esModuleInterop , if the above code is compiled into CommonJS module format, some helper functions will be added to ensure the compiled code behaves correctly. 

Note that enabling esModuleInterop automatically enables allowSyntheticDefaultImports . 

#### exactOptionalPropertyTypes

exactOptionalPropertyTypes sets that optional properties cannot be assigned undefined . 

```typescript
// 打开 exactOptionalPropertyTypes
interface MyObj {
    foo?: 'A' | 'B';
}
let obj:MyObj = { foo: 'A' };
obj.foo = undefined; // 报错 
```

In the example above, foo is an optional property; after enabling exactOptionalPropertyTypes , this property can no longer be explicitly assigned undefined . 

#### forceConsistentCasingInFileNames

forceConsistentCasingInFileNames sets whether file names are case sensitive; the default is true . 

#### incremental

incremental makes the TypeScript project produce a tsbuildinfo file during build, thereby completing incremental builds. 

#### inlineSourceMap

inlineSourceMap sets that the SourceMap files are written into the compiled JS files; otherwise a separate .js.map file is generated. 

#### inlineSources

inlineSources sets that the original .ts code is embedded into the compiled JS. 

It requires at least one of sourceMap or inlineSourceMap to be enabled. 

#### isolatedModules

isolatedModules sets whether an error is reported if the current TypeScript script is compiled as a single module because it lacks the type information of other scripts; it mainly helps non-official compilation tools (such as Babel) compile a single script correctly. 

#### jsx

jsx sets how .tsx files are handled. It can take the following five values. 

preserve : keeps the jsx syntax unchanged, and the output file name is .jsx . 

react : compiles <div /> into React.createElement("div") , and the output file name is .js . 

react-native : keeps the jsx syntax unchanged, and the output file suffix is .js . 

react-jsx : compiles <div /> into _jsx("div") , and the output file name is .js . 

react-jsxdev : similar to react-jsx , but adds more development debugging items to _jsx() , and the output file name is .js . 

```json
{
    "compilerOptions": {
    "jsx": "preserve"
    }
} 
```

#### lib

The value of lib is an array, describing the TypeScript built-in type description files that the project needs to load; it has the same effect as the triple-slash directive /// <reference lib="" /> . 

```json
{
    "compilerOptions": {
    "lib": ["dom", "es2021"]
    }
} 
```

TypeScript's built-in type description files mainly include the following; for the complete list, refer to the TypeScript source code. 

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

listEmittedFiles sets that during compilation the terminal displays which files were generated. 

```json
{
    "compilerOptions": {
    "listEmittedFiles": true
    }
} 
```

#### listFiles

listFiles sets that during compilation the terminal displays the list of files participating in this compilation. 

```json
{
    "compilerOptions": {
    "listFiles": true
    }
} 
```

#### mapRoot

mapRoot specifies the location of the SourceMap files instead of the default generation location. 

```json
{
    "compilerOptions": {
    "sourceMap": true,
    "mapRoot": "https://my-website.com/debug/sourcemaps/"
    }
} 
```

#### module

module specifies the module format of the compilation output. Its default value depends on the target property: if target is ES3 or ES5 , its default value is commonjs , otherwise it is ES6/ES2015 . 

```json
{
    "compilerOptions": {
    "module": "commonjs"
    }
} 
```

It can take the following values: none , commonjs , amd , umd , system , es6/es2015 , es2020 , es2022 , esnext , node16 , nodenext . 

#### moduleResolution

moduleResolution determines the algorithm for module paths, i.e. how modules are found. It can take the following four values. 

node : uses Node.js's CommonJS module algorithm. 

node16 or nodenext : uses Node.js's ECMAScript module algorithm, supported since TypeScript 4.7. 

classic : the algorithm before TypeScript 1.6; not recommended for new projects. 

bundler : a new option added in TypeScript 5.0, indicating that the current code will be processed by other bundlers (such as Webpack, Vite, esbuild, Parcel, rollup, swc), thereby relaxing loading rules; it requires module to be set to es2015 or a higher version, see the PR description of this feature for details. 

Its default value depends on the module property: if module is AMD , UMD , System or ES6/ES2015 , the default value is classic ; if module is node16 or nodenext , the default value is those two values; in other cases, the default value is Node . 

#### moduleSuffixes

moduleSuffixes specifies the suffix names of modules. 

```json
{
    "compilerOptions": {
    "moduleSuffixes": [".ios", ".native", ""]
    }
} 
```

The above settings make TypeScript, for the statement import * as foo from "./foo"; , search the following scripts ./foo.ios.ts , ./foo.native.ts and ./foo.ts . 

#### newLine

newLine sets whether the line break is CRLF (Windows) or LF (Linux). 

#### noEmit

noEmit sets whether compilation output is produced. If not generated, TypeScript compilation is purely type checking. 

#### noEmitHelpers

noEmitHelpers sets that TypeScript helper functions are not inserted into the compiled output files, but are instead resolved by introducing helper functions externally, such as the NPM module tslib . 

#### noEmitOnError

noEmitOnError specifies that once a compilation error occurs, no compilation output is generated; the default is false . 

#### noFallthroughCasesInSwitch

noFallthroughCasesInSwitch sets whether to report an error for switch branches without a break statement (or return and throw statements), i.e. the case code must have a terminating statement (such as break ). 

#### noImplicitAny

noImplicitAny sets whether, when an expression has no explicit type description and the compiler cannot infer a concrete type, it is allowed to infer it as type any . 

It is a boolean, defaulting to true , i.e. as long as any is inferred, an error is reported. 

#### noImplicitReturns

noImplicitReturns sets whether a function is required to return a value in any case, i.e. the function must have a return statement. 

#### noImplicitThis

noImplicitThis sets whether an error is reported if this is inferred as type any . 

#### noUnusedLocals

noUnusedLocals sets whether unused local variables are allowed. 

#### noUnusedParameters

noUnusedParameters sets whether unused function parameters are allowed. 

#### outDir

outDir specifies the directory where compilation output is stored. If not specified, the compiled .js files are stored in the same location as the corresponding .ts files. 

#### outFile

outFile sets that all non-module global files are compiled into the same file. It only takes effect when the module property is None , System or AMD , and cannot be used to bundle CommonJS or ES6 modules. 

#### paths

paths sets the mapping between module names and module paths, i.e. how TypeScript imports modules loaded by require or imports statements. 

paths loads based on baseUrl , so the latter must be set at the same time. 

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

It can also use the wildcard "*". 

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

preserveConstEnums keeps the const enum structure instead of replacing it with constant values. 

```json
{
    "compilerOptions": {
    "preserveConstEnums": true
    }
} 
```

#### pretty

pretty sets whether to beautify the compilation information output to the terminal; the default is true . 

#### removeComments

removeComments removes comments inside TypeScript scripts; the default is false . 

#### resolveJsonModule

resolveJsonModule allows the import command to import JSON files. 

#### rootDir

rootDir sets the directory where the source scripts are located, which is mainly related to the structure of the compiled scripts. All scripts under the directory corresponding to rootDir become top-level scripts in the output directory. 

#### rootDirs

rootDirs merges multiple different directories into one virtual directory, facilitating module location. 

```json
{
    "compilerOptions": {
    "rootDirs": ["bar", "foo"]
    }
} 
```

In the example above, rootDirs combines bar and foo into one virtual directory. 

#### sourceMap

sourceMap sets whether SourceMap files are generated during compilation. 

#### sourceRoot

sourceRoot sets the location of TypeScript source files inside the SourceMap. 

```json
{
    "compilerOptions": {
    "sourceMap": true,
    "sourceRoot": "https://my-website.com/debug/source/" 
    }
} 
```

#### strict

strict is used to enable TypeScript's strict checks. Its value is a boolean, and it is off by default. 

```json
{
    "compilerOptions": {
    "strict": true
    }
} 
```

This setting is equivalent to enabling the following series of settings at the same time. 

alwaysStrict 

strictNullChecks 

strictBindCallApply 

strictFunctionTypes 

strictPropertyInitialization 

noImplicitAny 

noImplicitThis 

useUnknownInCatchVariables 

When strict is enabled, you are allowed to turn off one of them individually. 

```json
{
    "compilerOptions": {
    "strict": true,
    "alwaysStrict": false
    }
} 
```

#### strictBindCallApply

strictBindCallApply sets whether type checking is performed on the three methods call() , bind() , apply() of a function. 

If the strictBindCallApply compiler option is not enabled, the compiler will not perform type checking on the above three methods; the parameter types are all any , and passing any parameters will not produce a compilation error. 

```typescript
function fn(x: string) {
    return parseInt(x);
}

// strictBindCallApply:false
const n = fn.call(undefined, false);
// 以上不报错 
```

#### strictFunctionTypes

strictFunctionTypes allows stricter parameter checking for functions. Specifically, if the parameters of function B are a subtype of the parameters of function A , then function B cannot replace function A . 

```typescript
function fn(x:string) {
    console.log('Hello, ' + x.toLowerCase());
}

type StringOrNumberFunc = (ns:string|number) => void;

// 打开 strictFunctionTypes，下面代码会报错
let func:StringOrNumberFunc = fn; 
```

In the example above, the parameters of function fn() are a subset of the parameters of StringOrNumberFunc , so fn cannot replace StringOrNumberFunc . 

#### strictNullChecks

strictNullChecks sets strict type checking for null and undefined . If the strict property is enabled, this item is automatically set to true , otherwise false . 

```typescript
let value:string;
// strictNullChecks:false
// 下面语句不报错
value = null; 
```

It can be understood as: as long as it is enabled, null or undefined must be explicitly checked. 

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

strictPropertyInitialization sets that the instance properties of a class must all be initialized, including the following cases. 

Set to type undefined 

Explicit initialization 

Assignment in the constructor 

Note that when using this property, strictNullChecks must be enabled. 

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

suppressExcessPropertyErrors turns off errors for excess properties in object literals. 

#### target

target specifies the ECMAScript version of the compiled JavaScript code, such as es2021 ; the default is es3 . 

It can take the following values. 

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

Note that if the compilation target version is too old, such as "target": "es3" , some syntax may not be compilable and the tsc command will report an error. 

#### traceResolution

traceResolution sets that during compilation, the specific steps of module resolution are output to the terminal. 

```json
{
    "compilerOptions": {
    "traceResolution": true
    }
} 
```

#### typeRoots

typeRoots sets the directory where type modules are located; the default is node_modules/@types , and modules in this directory are automatically added to compilation. Once this property is specified, the type modules in the default value node_modules/@types will no longer be used. 

The value of this property is an array; each member of the array is a directory, and their paths are relative to the tsconfig.json location. 

```json
{
    "compilerOptions": {
    "typeRoots": ["./typings", "./vendor/types"]
    }
} 
```

#### types

By default, all modules under the typeRoots directory are automatically added to compilation. If the types property is specified, then only the modules listed in it are automatically added to compilation. 

```json
{
    "compilerOptions": {
    "types": ["node", "jest", "express"]
    }
} 
```

The above settings mean that, by default, only ./node_modules/@types/node , ./node_modules/@types/jest 

and ./node_modules/@types/express are automatically added to compilation; other modules under the node_modules/@types/ directory will not be added to compilation. 

If "types": [] , it means that no @types modules will be automatically added to compilation. 

#### useUnknownInCatchVariables

useUnknownInCatchVariables sets the type of the return value thrown by try and caught by the catch statement, changing it from any to unknown . 

```typescript
try {
    someExternalFunction();
} catch (err) {
    err; // 类型 any
} 
```

In the example above, by default, the type of the err parameter of the catch statement is any , i.e. it can be any value. 

After enabling useUnknownInCatchVariables , the type of the error thrown in err will be unknown . The change this brings is that before using err , you must narrow its type, otherwise an error is reported. 

```typescript
try {
    someExternalFunction();
} catch (err) {
    if (err instanceof Error) {
    console.log(err.message);
    }
} 
```