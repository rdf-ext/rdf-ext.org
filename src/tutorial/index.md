# Tutorial

This tutorial will show you how to use RDF-Ext.

::: tip
The [example repository](https://github.com/rdf-ext/rdf-ext-examples) contains more examples and covers more topics than this tutorial currently does.
If you don't find what you need on this page, it's still worth looking into the workspace or checking the examples repository directly.
:::

## Example Workspace

All examples of this tutorial are available as [GitHub Codespaces](https://github.com/features/codespaces) workspace.
It runs in the browser and all dependencies are already installed, but you need a GitHub account:

[![Open in GitHub Codespaces](/images/codespaces.svg)](https://codespaces.new/rdf-ext/rdf-ext-examples)

You can run and change the examples in the terminal of the workspace:

```bash
node examples/node/housemd-dataset.js
```

If you prefer to work on your own computer, clone the [example repository](https://github.com/rdf-ext/rdf-ext-examples) and run `npm ci` first.

## Basics

Let's start with some basics.

### Example Dataset

We will use the [housemd](https://www.npmjs.com/package/housemd) example dataset in this tutorial.
The following lines show how to load it:

```js
<!--@include: ../../node_modules/rdf-ext-examples/examples/node/housemd-dataset.js{1,8}-->
```

### N-Triples

Converting Term, Quads, or Dataset to N-Triples string can be helpful for debugging.
The example shows how to do it:

```js
<!--@include: ../../node_modules/rdf-ext-examples/examples/node/housemd-dataset.js{10,11}-->
```

## Browser

A module bundler is required to build a Web application with RDF-Ext.
[Vite](https://vitejs.dev/) is a modern, fast, and very popular one, which we will use in this tutorial. 

### Dependencies

First, you need to install `vite`.
The following command will install it and add it as a developer dependency:

```bash
npm install --save-dev vite
```

### Bundle

Now you can run the bundler in developer mode.
It will start a server and bundles the code on the fly:

```bash
npx vite dev examples/browser
```

Run the following command for a production build:

```bash
npx vite build --outDir=../../dist examples/browser
```
