# APIs @rdfjs-base

## BaseFormats

```webidl
interface BaseFormats {
  readonly attribute SinkMap parsers;
  readonly attribute SinkMap serializers;
};
```

## DataModel

The [@rdfjs/data-model](https://github.com/rdfjs-base/data-model) package implements the [RDF/JS: Data model specification](http://rdf.js.org/data-model-spec/).
See the specification for more details.

### DataModelFactory

## Dataset

The [@rdfjs/dataset](https://github.com/rdfjs-base/dataset) package implements the [RDF/JS: Dataset specification](https://rdf.js.org/dataset-spec/).
See the specification for more details.

### DatasetFactory

## Environment

```webidl
[Constructor(iterable<Factory> factories)]
interface Environment {
  Environment clone();
};
```

### Factory

```webidl
interface Factory {
  clone(Environment newEnvironment);
  init();
};
```

## Fetch

### FetchFactory

```webidl
interface FetchFactory {
  [NewObject] Promise<Response> fetch(RequestInfo input, optional RequestInit init = {});
};
```

## Formats

```webidl
interface Formats extends BaseFormats {
  undefined import(BaseFormats)
};
```

### FormatsFactory

```webidl
interface FormatsFactory {
  readonly attribute Formats formats;
};
```

## Namespace

```webidl
NamedNode Namespace(String path);
```

### NamespaceFactory

```webidl
interface NamespaceFactory {
  Namespace namespace(String or NamedNode baseIRI);
};
```

## SinkMap

```webidl
interface SinkMap extends Map {
};
```

## TermMap

```webidl
interface TermMap extends Map {
};
```

### TermMapFactory

```webidl
interface TermMapFactory {
  TermMap termMap(optional sequence<(Term, any)> entries);
};
```

## TermSet

```webidl
interface TermSet extends Set {
};
```

### TermSetFactory

```webidl
interface TermSetFactory {
  TermSet termSet(optional sequence<Term> terms);
};
```

## Traverser

```webidl
interface Traverser {
  undefined forEach ({ term, dataset }, callback);
  DatasetCore match ({ term, dataset });
  any reduce ({ term, dataset }, callback, initialValue);
};
```

### TraverserFactory

```webidl
interface TraverserFactory {
  Traverser traverser(TraverserFilter filter, optional TraverserOptions options);
};

interface TraverserFilter {
  boolean test(TraverserStep step);
};

dictionary TraverserStep {
  DatasetCore dataset;
  unsigned long level;
  Quad quad;
};

dictionary TraverserOptions {
  boolean backward = false;
  boolean forward = true;
};
```

The `filter` function decides for each quad if it's processed and followed.
`level` is the distance to the start term, beginning with 0.
By default, the quads are followed from subject to object.
With `backward`, they are also followed from object to subject.
The callback of `forEach` gets the same argument as the filter, the callback of `reduce` gets it together with the current value.
