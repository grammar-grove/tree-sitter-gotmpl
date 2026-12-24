; `define` and `block` declare a named template, `template` runs one.
(define_action
  name: (_ (string_content) @name)) @definition.function

(block_action
  name: (_ (string_content) @name)) @definition.function

(template_action
  name: (_ (string_content) @name)) @reference.call
