-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
-- 
-- Generated Code Do Not Modify
-- package org.allbinary.string
CommonSeps = {}
package.loaded['org.allbinary.string.CommonSeps'] = CommonSeps
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
    return
  return setmetatable({}, {__jmodule: name, __index: jm_fn_1, __newindex: jm_fn_2})
local java_real
java_real = (class_jm) ->
  metatable = type(class_jm) == 'table' and getmetatable(class_jm)
  if metatable and rawget(metatable, '__jmodule')
    return require(metatable.__jmodule)
  return class_jm
JsType = java_lazy('jsinterop.annotations.JsType')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsProperty = java_lazy('jsinterop.annotations.JsProperty')
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
CommonSeps.__index = CommonSeps
CommonSeps.className = 'CommonSeps'
CommonSeps.javaClassName = 'org.allbinary.string.CommonSeps'
CommonSeps._init_fields = =>
  self.NEW_LINE = '\n'
  self.SEMICOLON = ';'
  self.EQUALS = '='
  self.SPACE = ' '
  self.COMMA = ','
  self.COLON = ':'
  self.PERIOD = '.'
  self.UNDERSCORE = '_'
  self.COLON_SEP = require('allbinary_java').to_string(StringMaker.new()\append(self.COLON)\append(self.SPACE))
  self.COMMA_SEP = require('allbinary_java').to_string(StringMaker.new()\append(self.COMMA)\append(self.SPACE))
  self.PARENTHESIS_OPEN = '('
  self.PARENTHESIS_CLOSE = ')'
  self.BRACE_OPEN = '{'
  self.BRACE_CLOSE = '}'
  self.BRACKET_OPEN = '['
  self.BRACKET_CLOSE = ']'
  self.DASH = '-'
  self.PERCENT = '%'
  self.AMPERSAND = '&'
  self.FORWARD_SLASH = '/'
  self.BACK_SLASH = '\\'
  self.QUESTION = '?'
  self.QUOTE = '\"'
  self.QUOTE_END = '\",'
  self.COMMENT = '//'
  self.INDENT = '    '
  return
CommonSeps._jinit = (self) ->
  CommonSeps._init_fields(self)
  return self
CommonSeps.new = ->
  return CommonSeps._jinit(setmetatable({}, CommonSeps))
CommonSeps.getInstance = ->
  return CommonSeps.instance_f
CommonSeps.instance_f = CommonSeps.new()
return CommonSeps

