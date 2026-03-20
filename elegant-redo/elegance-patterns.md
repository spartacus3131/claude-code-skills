# Common Elegance Patterns

These are the most reliable transformations. When analyzing a messy implementation, check whether one of these applies.

## Replace conditionals with polymorphism
**Before**: 50-line switch statement for different user types
**After**: UserType interface with 3 implementations

## Replace imperative with declarative
**Before**: 30 lines of array manipulation with loops
**After**: 5-line chain of filter/map/reduce

## Replace flags with state machine
**Before**: 5 boolean flags tracking status
**After**: Single enum with clear transitions

## Replace duplication with abstraction
**Before**: Same 20 lines in 4 places
**After**: One function called 4 times

## Replace scattered state with single source of truth
**Before**: State split across multiple hooks, localStorage, and component props
**After**: One state object (or machine) that owns the data

## Replace bolted-on error handling with designed-in error states
**Before**: try/catch added around code after the fact; inconsistent returns
**After**: Errors are first-class states in the design, handled uniformly

## Replace nested callbacks with async/await or pipelines
**Before**: Callback pyramid or deeply nested .then() chains
**After**: Linear async/await or composed pipeline
