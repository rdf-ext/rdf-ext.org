# APIs RDF-Ext

The `rdf-ext` package exports an [Environment](base.html#environment) that supports the following factories:

- [DataFactoryExt](#datafactoryext)
- [DatasetFactoryExt](#datasetfactoryext)
- [FetchFactory](base.html#fetchfactory)
- [FormatsFactory](base.html#formatsfactory)
- [GrapoiFactory](#grapoifactory)
- [IoFactory](#iofactory)
- [NamespaceFactory](#namespacefactory)
- [PrefixMapFactory](#prefixmapfactory)
- [TermMapFactory](base.html#termmapfactory)
- [TermSetFactory](base.html#termsetfactory)
- [TraverserFactory](base.html#traverserfactory)

The following factories have experimental status.
They may change or be removed without being covered by semantic versioning:

- [DatatypesFactory](#datatypesfactory)
- [ScoreFactory](#scorefactory)

## Data Model

### TermExt

```webidl
[Exposed=(Window,Worker)]
interface TermExt : Term {
  DOMString toCanonical();
};
```

### NamedNodeExt

```webidl
[Exposed=(Window,Worker)]
interface NamedNodeExt : TermExt {
  attribute DOMString termType;
  attribute DOMString value;
  boolean equals(optional Term? other);
  DOMString toCanonical();
  URL toURL();
};
```

### BlankNodeExt

```webidl
[Exposed=(Window,Worker)]
interface BlankNodeExt : TermExt {
  attribute DOMString termType;
  attribute DOMString value;
  boolean equals(optional Term? other);
  DOMString toCanonical();
};
```

### LiteralExt

```webidl
[Exposed=(Window,Worker)]
interface LiteralExt : TermExt {
  attribute DOMString termType;
  attribute DOMString value;
  attribute DOMString language;
  attribute NamedNode datatype;
  attribute DOMString direction;
  boolean equals(optional Term? other);
  DOMString toCanonical();
};
```

### VariableExt

```webidl
[Exposed=(Window,Worker)]
interface VariableExt : TermExt {
  attribute DOMString termType;
  attribute DOMString value;
  boolean equals(optional Term? other);
  DOMString toCanonical();
};
```

### DefaultGraphExt

```webidl
[Exposed=(Window,Worker)]
interface DefaultGraphExt : TermExt {
  attribute DOMString termType;
  attribute DOMString value;
  boolean equals(optional Term? other);
  DOMString toCanonical();
};
```

### QuadExt

```webidl
[Exposed=(Window,Worker)]
interface QuadExt : TermExt {
  attribute DOMString termType;
  attribute DOMString value;
  attribute Term subject;
  attribute Term predicate;
  attribute Term _object;
  attribute Term graph;
  boolean equals(optional Quad? other);
  DOMString toCanonical();
};
```

### DataFactoryExt

```webidl
[Exposed=(Window,Worker)]
interface DataFactoryExt {
  NamedNodeExt namedNode(DOMString value);
  BlankNodeExt blankNode(optional DOMString value);
  LiteralExt literal(DOMString value, optional (DOMString or NamedNode or DirectionalLanguage) languageOrDatatype);
  VariableExt variable(DOMString value);
  DefaultGraphExt defaultGraph();
  QuadExt quad(TermExt subject, TermExt predicate, TermExt _object, optional TermExt? graph);
  TermExt fromTerm(Term original);
  QuadExt fromQuad(Quad original);
};

dictionary DirectionalLanguage {
  DOMString language;
  DOMString direction;
};
```

The base direction of a literal is a feature of RDF 1.2.
It must be given together with a language:

```javascript
const term = rdf.literal('مرحبا', { language: 'ar', direction: 'rtl' })
```

## Dataset

### DatasetExt

```webidl
interface DatasetExt : DatasetCore {
  DatasetExt addAll((Dataset or sequence<Quad>) quads);
  DatasetExt clone();
  DatasetExt deleteMatches(optional TermExt subject, optional TermExt predicate, optional TermExt _object, optional TermExt graph);
  DatasetExt difference(DatasetExt other);
  boolean equals(DatasetExt other);
  boolean every(QuadExtFilterIteratee iteratee);
  DatasetExt filter(QuadExtFilterIteratee iteratee);
  void forEach(QuadExtRunIteratee iteratee);
  Promise<DatasetExt> import(Stream stream);
  DatasetExt intersection(DatasetExt other);
  DatasetExt map(QuadExtMapIteratee iteratee);
  DatasetExt merge(DatasetExt other);
  any reduce(QuadExtReduceIteratee iteratee, any initialValue);
  boolean some(QuadExtFilterIteratee iteratee);
  String toCanonical();
  Stream toStream();
  String toString();
};
```

### DatasetFactoryExt

```webidl
interface DatasetFactoryExt : DatasetCoreFactory {
  DatasetExt dataset(optional (Dataset or sequence<Quad>) quads, optional Term graph);
};
```

If a `graph` is given, the quads are copied into this graph.
The original graph of each quad is replaced.

### QuadExtFilterIteratee

```webidl
interface QuadExtFilterIteratee {
  boolean test(QuadExt quad, DatasetExt dataset);
};
```

### QuadExtMapIteratee

```webidl
interface QuadExtMapIteratee {
  Quad map(QuadExt quad, DatasetExt dataset);
};
```

### QuadExtReduceIteratee

```webidl
interface QuadExtReduceIteratee {
  any run(any value, QuadExt quad, unsigned long index, DatasetExt dataset);
};
```

### QuadExtRunIteratee

```webidl
interface QuadExtRunIteratee {
  void run(QuadExt quad, DatasetExt dataset);
};
```

## Datatypes

**Status:** experimental

The [rdf-datatypes](https://github.com/rdf-ext/rdf-datatypes) package converts, validates, and compares literals.
See the documentation of the package for more details.

### DatatypesFactory

```webidl
interface DatatypesFactory {
  attribute Registry literals;
};
```

The following example converts a JavaScript value to a literal and back:

```javascript
const term = rdf.literals.fromValue(42) // "42"^^xsd:integer

rdf.literals.toValue(term) // 42
```

## Fetch

`rdf.fetch` implements the [FetchFactory](base.html#fetchfactory) interface.
It works like the standard `fetch` function, but it can also handle quads.
In Node.js, `file:` URLs are supported as well.

If there is no `accept` header given, all media types with a parser in `rdf.formats` are sent.
A dataset or a stream of quads can be used as `body` of the request.

If the response has content, the following methods are available in addition to the standard methods:

```webidl
interface ResponseExt : Response {
  Promise<DatasetExt> dataset();
  Promise<Stream> quadStream();
};
```

## Grapoi

[Grapoi](grapoi.html) is a graph traversal library.

### GrapoiFactory

```webidl
interface GrapoiFactory {
  Grapoi grapoi(optional GrapoiInit init);
};

dictionary GrapoiInit {
  DatasetCore dataset;
  TermLike term;
  sequence<TermLike> terms;
  TermLike graph;
  sequence<TermLike> graphs;
};
```

If there is no `dataset` given, a new one is created.
See [TermLike](grapoi.html#TermLike) for the values that can be used as terms.

## Io

The [@rdfjs/io](https://github.com/rdfjs-base/io) package reads and writes quads from and to strings and URLs.

### IoFactory

```webidl
interface IoFactory {
  readonly attribute Io io;
};

interface Io {
  readonly attribute DatasetIo dataset;
  readonly attribute StreamIo stream;
};
```

### DatasetIo

```webidl
interface DatasetIo {
  Promise<DatasetExt> fromText(String mediaType, String text, optional object options);
  Promise<DatasetExt> fromURL((String or URL) url, optional object options);
  Promise<String> toText(String mediaType, DatasetCore dataset, optional object options);
  Promise<undefined> toURL((String or URL) url, DatasetCore dataset, optional object options);
};
```

### StreamIo

```webidl
interface StreamIo {
  Stream fromText(String mediaType, String text, optional object options);
  Stream fromURL((String or URL) url, optional object options);
  Promise<String> toText(String mediaType, Stream stream, optional object options);
  Promise<undefined> toURL((String or URL) url, Stream stream, optional object options);
};
```

### Options

- `mediaType`: Media type used by `fromURL` instead of the `content-type` header of the response.
- `prefixes`: Map of prefixes used by `toText` and `toURL`, if the serializer supports it.

All other options are forwarded to the parser, the serializer, or `fetch`.

## Namespace

### Namespace

```webidl
NamedNodeExt NamespaceExt(String path);
```

### NamespaceFactory

```webidl
interface NamespaceFactory {
  NamespaceExt namespace(String or NamedNode baseIRI);
};
```

## PrefixMap

The [@rdfjs/prefix-map](https://github.com/rdfjs-base/prefix-map) package maps prefixes to namespaces.

```webidl
interface PrefixMap : Map {
  NamedNode? resolve(NamedNode term);
  NamedNode? shrink(NamedNode term);
  Promise<PrefixMap> import(Stream stream);
  PrefixMap export(Stream stream);
};
```

- `resolve` converts a prefixed name, like `ex:a`, to the full IRI.
- `shrink` converts a full IRI to a prefixed name.
- `import` adds all prefixes of a parser stream.
- `export` emits all prefixes on the given stream.

`resolve` and `shrink` return `null` if there is no matching prefix.

### PrefixMapFactory

```webidl
interface PrefixMapFactory {
  readonly attribute PrefixMap prefixes;
  PrefixMap prefixMap(optional sequence<(String, NamedNode)> prefixes);
};
```

`prefixes` is a shared map of the environment, which is empty by default.
`prefixMap` creates a new map.

## Score

**Status:** experimental

The [@rdfjs/score](https://github.com/rdfjs-base/score) package contains functions to score and sort terms of a dataset.
See the documentation of the package for a description of all functions.

### ScoreFactory

```webidl
interface ScoreFactory {
  readonly attribute object score;
};
```

The functions can be used with the `best` and `score` methods of [Grapoi](grapoi.html):

```javascript
const label = person
  .out(ns.rdfs.label)
  .best(rdf.score.language(['en', 'de', '*']))
```

## Traverser

The [@rdfjs/traverser](https://github.com/rdfjs-base/traverser) package follows the quads of a dataset, starting from a given term.
See [Traverser](base.html#traverser) for the interface.
