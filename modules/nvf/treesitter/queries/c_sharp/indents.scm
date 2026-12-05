; Based on https://github.com/vlada-dudr/nvim-treesitter/blob/master/queries/c_sharp/indents.scm.
; Subsequently modified iteratively by multiple LLMs; not independently validated.
; Target: nvim-treesitter main, tree-sitter-c-sharp, Allman-style C#.

; Structural scopes. These nodes begin at their opening delimiter, so do
; not dedent their opening delimiter: it already belongs to the outer scope.

([
  (block)
  (declaration_list)
  (enum_member_declaration_list)
  (switch_body)
  (accessor_list)
  (initializer_expression)
  (property_pattern_clause)
] @indent.begin
  (#set! indent.immediate 1))

; These expression nodes can begin before their opening brace.

([
  (anonymous_object_creation_expression)
  (switch_expression)
  (with_expression)
] @indent.begin
  (#set! indent.immediate 1))

[
  (anonymous_object_creation_expression "{" @indent.branch)
  (switch_expression "{" @indent.branch)
  (with_expression "{" @indent.branch)
]

[
  (block "}" @indent.branch @indent.end)
  (declaration_list "}" @indent.branch @indent.end)
  (enum_member_declaration_list "}" @indent.branch @indent.end)
  (switch_body "}" @indent.branch @indent.end)
  (accessor_list "}" @indent.branch @indent.end)
  (initializer_expression "}" @indent.branch @indent.end)
  (property_pattern_clause "}" @indent.branch @indent.end)
  (anonymous_object_creation_expression "}" @indent.branch @indent.end)
  (switch_expression "}" @indent.branch @indent.end)
  (with_expression "}" @indent.branch @indent.end)
]

; Parenthesized constructs.

([
  (parameter_list)
  (argument_list)
  (attribute_argument_list)
  (parenthesized_expression)
  (tuple_expression)
  (tuple_type)
  (parenthesized_pattern)
  (positional_pattern_clause)
  (parenthesized_variable_designation)
  (tuple_pattern)
  (catch_declaration)
  (catch_filter_clause)
] @indent.begin
  (#set! indent.immediate 1))

[
  (parameter_list ")" @indent.branch @indent.end)
  (argument_list ")" @indent.branch @indent.end)
  (attribute_argument_list ")" @indent.branch @indent.end)
  (parenthesized_expression ")" @indent.branch @indent.end)
  (tuple_expression ")" @indent.branch @indent.end)
  (tuple_type ")" @indent.branch @indent.end)
  (parenthesized_pattern ")" @indent.branch @indent.end)
  (positional_pattern_clause ")" @indent.branch @indent.end)
  (parenthesized_variable_designation ")" @indent.branch @indent.end)
  (tuple_pattern ")" @indent.branch @indent.end)
  (catch_declaration ")" @indent.branch @indent.end)
  (catch_filter_clause ")" @indent.branch @indent.end)
]

; Bracketed constructs, including collection expressions and list patterns.

([
  (bracketed_parameter_list)
  (bracketed_argument_list)
  (attribute_list)
  (global_attribute)
  (array_rank_specifier)
  (collection_expression)
  (list_pattern)
] @indent.begin
  (#set! indent.immediate 1))

[
  (bracketed_parameter_list "]" @indent.branch @indent.end)
  (bracketed_argument_list "]" @indent.branch @indent.end)
  (attribute_list "]" @indent.branch @indent.end)
  (global_attribute "]" @indent.branch @indent.end)
  (array_rank_specifier "]" @indent.branch @indent.end)
  (collection_expression "]" @indent.branch @indent.end)
  (list_pattern "]" @indent.branch @indent.end)
]

; Generic parameters, type arguments and unmanaged function pointers.
; Do not treat comparison operators as delimiters.

([
  (type_parameter_list)
  (type_argument_list)
  (function_pointer_type)
] @indent.begin
  (#set! indent.immediate 1))

[
  (type_parameter_list ">" @indent.branch @indent.end)
  (type_argument_list ">" @indent.branch @indent.end)
  (function_pointer_type ">" @indent.branch @indent.end)
]

; Continuations which may begin on their own line. These must not indent
; the enclosing declaration's body. Each constraint is a separate region.

([
  (base_list)
  (type_parameter_constraints_clause)
  (constructor_initializer)
] @indent.begin
  (#set! indent.start_at_same_line 1)
  (#set! indent.immediate 1))

; Expression-bodied members and switch arms. Do not force the first line
; of the arm to be indented again: switch_expression already handles it.

[
  (arrow_expression_clause)
  (switch_expression_arm)
] @indent.begin

; Switch sections: labels follow the switch body's indentation, statements
; below them get one additional level.

((switch_section) @indent.begin
  (#set! indent.immediate 1))

; Control-flow headers. Capture the actual header expressions rather than
; an arbitrary identifier or the entire statement (which includes its body).
; Same-line indentation handles expressions that begin on a following line.

([
  (if_statement condition: (_) @indent.begin)
  (while_statement condition: (_) @indent.begin)
  (do_statement condition: (_) @indent.begin)
  (for_statement initializer: (_) @indent.begin)
  (for_statement condition: (_) @indent.begin)
  (for_statement update: (_) @indent.begin)
  (foreach_statement type: (_) @indent.begin)
  (foreach_statement left: (_) @indent.begin)
  (foreach_statement right: (_) @indent.begin)
  (switch_statement value: (_) @indent.begin)
  (using_statement "(" . (_) @indent.begin ")")
  (lock_statement "(" . (_) @indent.begin ")")
  (fixed_statement "(" . (variable_declaration) @indent.begin ")")
]
  (#set! indent.start_at_same_line 1)
  (#set! indent.immediate 1))

; These delimiters close header expressions, not an indented statement
; node. Do not apply a branch capture here: that would subtract a scope.

[
  (if_statement ")" @indent.end)
  (while_statement ")" @indent.end)
  (do_statement ")" @indent.end)
  (for_statement ")" @indent.end)
  (foreach_statement ")" @indent.end)
  (switch_statement ")" @indent.end)
  (using_statement ")" @indent.end)
  (lock_statement ")" @indent.end)
  (fixed_statement ")" @indent.end)
]

; Unbraced embedded statements. A block already supplies its own scope;
; never add another indentation level to the block itself. Match just the
; body so that following else/while clauses remain outside this region.

([
  (if_statement consequence: (_) @indent.begin)
  (while_statement body: (_) @indent.begin)
  (do_statement body: (_) @indent.begin)
  (for_statement body: (_) @indent.begin)
  (foreach_statement body: (_) @indent.begin)
  (using_statement ")" . (_) @indent.begin)
  (lock_statement ")" . (_) @indent.begin)
  (fixed_statement ")" . (_) @indent.begin)
]
  (#not-lua-match? @indent.begin "^{")
  (#set! indent.start_at_same_line 1)
  (#set! indent.immediate 1))

; An else-if chain is not an additional nesting level.

((if_statement alternative: (_) @indent.begin)
  (#not-lua-match? @indent.begin "^{")
  (#not-lua-match? @indent.begin "^if%f[^%w_]")
  (#set! indent.start_at_same_line 1)
  (#set! indent.immediate 1))

; LINQ query clauses should share a level. Do not capture the whole query
; unconditionally, because it may already begin on its own indented line.
; Alignment of a query beginning on an assignment's line is left to the
; formatter rather than introducing a second, incompatible policy.

; Preserve indentation within comments and multiline string literals as
; far as the indentation engine permits. This is not a guarantee that
; arbitrary reindentation preserves raw-string content.

[
  (comment)
  (raw_string_literal)
  (verbatim_string_literal)
  (interpolated_string_expression)
] @indent.auto

; Preprocessor directives at column zero; directive bodies retain the
; surrounding C# scope and do not introduce a new indentation level.

[
  "#if"
  "#elif"
  "#else"
  "#endif"
  "#region"
  "#endregion"
  "#line"
  "#pragma"
  "#nullable"
  "#error"
  "#warning"
  "#define"
  "#undef"
] @indent.zero
