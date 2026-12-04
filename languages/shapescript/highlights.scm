; ShapeScript syntax highlighting queries for Zed
; Follows Zed's last-match-wins precedence (general -> specific).

; Identifiers (fallback)
(identifier) @variable

; Comments
(doc_comment) @comment.doc
(line_comment) @comment
(block_comment) @comment

; Literals
(number) @number
(boolean) @boolean
(hex_color) @constant
(string) @string
(escape_sequence) @string.escape

; Punctuation
[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  ","
  "."
  ";"
] @punctuation.delimiter

; Operators
[
  "+"
  "-"
  "*"
  "/"
  "%"
  "=="
  "!="
  "<>"
  "="
  "<"
  "<="
  ">"
  ">="
] @operator

; Keywords
[
  "define"
  "option"
  "import"
  "if"
  "else"
  "for"
  "in"
  "to"
  "step"
  "switch"
  "case"
  "default"
  "and"
  "or"
  "not"
] @keyword

; Built-in constants & named colors
((identifier) @constant.builtin
  (#match? @constant.builtin "^(pi|preview|bounds|nil|none|children|white|black|red|green|blue|yellow|cyan|magenta|orange|purple|gray|grey|clear)$"))

; Built-in functions
((identifier) @function
  (#match? @function "^(sin|cos|tan|asin|acos|atan|atan2|sqrt|pow|abs|floor|ceil|round|min|max|clamp|sign|mod|log|exp|lerp|mix|dot|cross|length|normalize|normalise|distance|angle|rgb|rgba|hsv|hsva|hsb|hsba|hsl|hsla|count|first|last|join|split|trim|lower|upper|keys|values|sum|average|sorted|reversed|rnd|random)$"))

; Member access & function calls
(member_expression
  property: (identifier) @property)

(call_expression
  function: (identifier) @function)

; User-defined commands (fallback for any command_statement)
(command_statement
  name: (identifier) @function)

(parenthesized_expression
  (identifier) @function
  (block))

; Built-in debugging / utility commands
(command_statement
  name: ((identifier) @keyword
    (#match? @keyword "^(print|assert|debug|hide|focus|return)$")))

(expression_statement
  ((identifier) @keyword
    (#match? @keyword "^(debug|hide|focus|return)$")))

; Built-in options, transforms, materials & path commands
(command_statement
  name: ((identifier) @property
    (#match? @property "^(position|orientation|size|translate|rotate|scale|rotation|color|colour|opacity|texture|material|materials|normals|metallicity|roughness|glow|background|wrapmode|smoothing|detail|font|linespacing|wrapwidth|antialiased|fov|name|point|curve|sides|radius|width|height|depth|along|twist|seed|hasback|isclosed|axisaligned)$")))

; Built-in builders & CSG operations
(command_statement
  name: ((identifier) @function
    (#match? @function "^(extrude|lathe|loft|fill|hull|minkowski|union|difference|intersection|xor|stencil|group)$")))

(expression_statement
  ((identifier) @function
    (#match? @function "^(extrude|lathe|loft|fill|hull|minkowski|union|difference|intersection|xor|stencil|group)$")))

; Built-in 3D primitives, 2D shapes & scene objects
(command_statement
  name: ((identifier) @type
    (#match? @type "^(cube|sphere|icosphere|cylinder|cone|torus|mesh|model|circle|square|rectangle|roundrect|polygon|path|text|svgpath|camera|light|world)$")))

(expression_statement
  ((identifier) @type
    (#match? @type "^(cube|sphere|icosphere|cylinder|cone|torus|mesh|model|circle|square|rectangle|roundrect|polygon|path|text|svgpath|camera|light|world)$")))

(argument_list
  ((identifier) @type
    (#match? @type "^(cube|sphere|icosphere|cylinder|cone|torus|mesh|model|circle|square|rectangle|roundrect|polygon|path|text|svgpath|camera|light|world)$")))

; Declarations
(define_statement
  name: (identifier) @constant)

(define_statement
  name: (identifier) @function
  value: (argument_list (block)))

(option_statement
  name: (identifier) @property)

(for_statement
  variable: (identifier) @variable)
