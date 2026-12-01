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
  jm_fn_1 = (_, key) ->
    return require(name)[key]
  jm_fn_2 = (_, key, value) ->
    require(name)[key] = value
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
local java_idiv
java_idiv = (a, b) ->
  q = a / b
  if q < 0
    return math.ceil(q)
  return math.floor(q)
local java_int
java_int = (value) ->
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value < 0
    return math.tointeger(math.ceil(value))
  return math.tointeger(math.floor(value))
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
  self.COLON_SEP = tostring(StringMaker.new()\append(self.COLON)\append(self.SPACE))
  self.COMMA_SEP = tostring(StringMaker.new()\append(self.COMMA)\append(self.SPACE))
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

