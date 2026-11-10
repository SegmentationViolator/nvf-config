; Based on https://github.com/vlada-dudr/nvim-treesitter/blob/master/queries/c_sharp/indents.scm.
; Subsequently modified iteratively by multiple LLMs; not reviewed or understood by a human.

[
  (block)
  (declaration_list)
  (enum_member_declaration_list)
  (switch_body)
  (accessor_list)
  (initializer_expression)
  (anonymous_object_creation_expression)
  (property_pattern_clause)
  (switch_expression)
  (with_expression)
  (switch_expression_arm)
] @indent.begin

[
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

[
  (bracketed_parameter_list)
  (bracketed_argument_list)
  (attribute_list)
  (global_attribute)
  (array_rank_specifier)

  (collection_expression)
  (list_pattern)
] @indent.begin

[
  (type_parameter_list)
  (type_argument_list)
] @indent.begin

[
  (base_list)
  (arrow_expression_clause)
] @indent.begin

(
  (query_expression) @indent.begin
  (#set! indent.start_at_same_line 1)
  (#set! indent.immediate 1)
)

(
  (type_parameter_constraints_clause) @indent.begin
  (#set! indent.start_at_same_line 1)
  (#set! indent.immediate 1)
)

(
  (switch_section) @indent.begin
  (#set! indent.immediate 1)
)

(if_statement condition: (_) @indent.begin)
(while_statement condition: (_) @indent.begin)
(for_statement condition: (_) @indent.begin)
(foreach_statement (identifier) @indent.begin (#set! indent.immediate 1))
(do_statement condition: (_) @indent.begin)
(switch_statement (identifier) @indent.begin (#set! indent.immediate 1))
(using_statement (identifier) @indent.begin (#set! indent.immediate 1))
(lock_statement (identifier) @indent.begin (#set! indent.immediate 1))

[
  (block "}" @indent.branch @indent.end)
  (declaration_list "}" @indent.branch @indent.end)
  (enum_member_declaration_list "}" @indent.branch @indent.end)
  (switch_body "}" @indent.branch @indent.end)
  (accessor_list "}" @indent.branch @indent.end)
  (initializer_expression "}" @indent.branch @indent.end)
  (anonymous_object_creation_expression "}" @indent.branch @indent.end)
  (property_pattern_clause "}" @indent.branch @indent.end)
  (switch_expression "}" @indent.branch @indent.end)
  (with_expression "}" @indent.branch @indent.end)
]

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

[
  (bracketed_parameter_list "]" @indent.branch @indent.end)
  (bracketed_argument_list "]" @indent.branch @indent.end)
  (attribute_list "]" @indent.branch @indent.end)
  (global_attribute "]" @indent.branch @indent.end)
  (array_rank_specifier "]" @indent.branch @indent.end)

  (collection_expression "]" @indent.branch @indent.end)
  (list_pattern "]" @indent.branch @indent.end)
]

[
  (type_parameter_list ">" @indent.branch @indent.end)
  (type_argument_list ">" @indent.branch @indent.end)
]

(switch_expression "{" @indent.branch)
(with_expression "{" @indent.branch)
(anonymous_object_creation_expression "{" @indent.branch)

(comment) @indent.auto
(raw_string_literal) @indent.auto
(verbatim_string_literal) @indent.auto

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
