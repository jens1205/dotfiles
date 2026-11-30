;; Inject JavaScript into raw strings that look like JS
((raw_string_literal) @javascript
  (#match? @javascript "function\\s+\\w+\\s*\\("))

