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
-- package org.allbinary.logic.string.tokens
Tokenizer = {}
package.loaded['org.allbinary.logic.string.tokens.Tokenizer'] = Tokenizer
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
TsUtil = java_lazy('org.allbinary.TsUtil')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
Tokenizer.__index = Tokenizer
Tokenizer.className = 'Tokenizer'
Tokenizer.javaClassName = 'org.allbinary.logic.string.tokens.Tokenizer'
Tokenizer._init_fields = =>
  if self.sep_pTokenizer == nil
    self.sep_pTokenizer = nil
  self.endSep_pTokenizer = StringUtil.getInstance().EMPTY_STRING
  return
Tokenizer._jinit = (self, sep) ->
  Tokenizer._init_fields(self)
  if rawequal(TsUtil.getInstance()\compareTo(sep, StringUtil.getInstance().EMPTY_STRING), 0)
    error(require('java.lang.Exception').new('Sep provided is not valid'), 0)
  self.sep_pTokenizer = sep
  return self
Tokenizer.new = (...) ->
  self = setmetatable({}, Tokenizer)
  Tokenizer._jinit(self, ...)
  return self
Tokenizer.setSep = (sep) =>
  self.sep_pTokenizer = sep
  return
Tokenizer.setEndSep = (endSep) =>
  self.endSep_pTokenizer = endSep
  return
Tokenizer.getInsideSep = (string_) =>
  tokenList = BasicArrayListD.new()
  index = 0
  size = #string_
  while index < size
    index = ((string.find(string_, self.sep_pTokenizer, (index) + 1, true) or 0) - 1)
    if not rawequal(index, -(1))
      end_ = ((string.find(string_, self.endSep_pTokenizer, ((((index + (#self.sep_pTokenizer)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, true) or 0) - 1)
      if not rawequal(end_, -(1))
        tokenList\add(string.sub(string_, ((((index + (#self.sep_pTokenizer)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, (((end_ - ((#self.endSep_pTokenizer) - 1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
        index = (((end_ + (#self.endSep_pTokenizer)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      else
        nil
    else
      break
  return tokenList
Tokenizer.getTokensFromString = (string_, tokenVector) =>
  index = 0
  end_ = 0
  while index < (#string_)
    end_ = ((string.find(string_, self.sep_pTokenizer, (index) + 1, true) or 0) - 1)
    if not rawequal(end_, -(1))
      tokenVector\add(string.sub(string_, (index) + 1, end_))
      index = (((end_ + (#self.sep_pTokenizer)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    else
      tokenVector\add(string.sub(string_, (index) + 1, #string_))
      break
  return tokenVector
Tokenizer.getTokens = (stringVector) =>
  tokenHashtable = StdUtil.getInstance()\createHashtable()
  string_ = StringUtil.getInstance().EMPTY_STRING
  end_ = 0
  size = stringVector\size()
  for index = 0, size - 1
    string_ = stringVector.objectArray[index + 1]
    end_ = ((string.find(string_, self.sep_pTokenizer, 1, true) or 0) - 1)
    if end_ >= 0
      tokenHashtable\put(string.sub(string_, (0) + 1, end_), string.sub(string_, ((((end_ + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, #string_))
  return tokenHashtable
return Tokenizer

