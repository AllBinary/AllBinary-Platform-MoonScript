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
Tokenizer.__index = Tokenizer
Tokenizer.className = 'Tokenizer'
Tokenizer.javaClassName = 'org.allbinary.logic.string.tokens.Tokenizer'
Tokenizer._init_fields = =>
  if self.sep == nil
    self.sep = nil
  self.endSep = StringUtil.getInstance().EMPTY_STRING
  return
Tokenizer._jinit = (self, sep) ->
  Tokenizer._init_fields(self)
  if rawequal(TsUtil.getInstance()\compareTo(sep, StringUtil.getInstance().EMPTY_STRING), 0)
    error(require('java.lang.Exception').new('Sep provided is not valid'), 0)
  self.sep = sep
  return self
Tokenizer.new = (...) ->
  self = setmetatable({}, Tokenizer)
  Tokenizer._jinit(self, ...)
  return self
Tokenizer.setSep = (sep) =>
  self.sep = sep
  return
Tokenizer.setEndSep = (endSep) =>
  self.endSep = endSep
  return
Tokenizer.getInsideSep = (string_) =>
  tokenList = BasicArrayListD.new()
  index = 0
  size = #string_
  while index < size
    index = ((string.find(string_, self.sep, (index) + 1, true) or 0) - 1)
    if not rawequal(index, -1)
      end_ = ((string.find(string_, self.endSep, (index + (#self.sep)) + 1, true) or 0) - 1)
      if not rawequal(end_, -1)
        tokenList\add(string.sub(string_, (index + (#self.sep)) + 1, end_ - ((#self.endSep) - 1)))
        index = end_ + (#self.endSep)
      else
        nil
    else
      break
  return tokenList
Tokenizer.getTokensFromString = (string_, tokenVector) =>
  index = 0
  end_ = 0
  while index < (#string_)
    end_ = ((string.find(string_, self.sep, (index) + 1, true) or 0) - 1)
    if not rawequal(end_, -1)
      tokenVector\add(string.sub(string_, (index) + 1, end_))
      index = end_ + (#self.sep)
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
    end_ = ((string.find(string_, self.sep, 1, true) or 0) - 1)
    if end_ >= 0
      tokenHashtable\put(string.sub(string_, (0) + 1, end_), string.sub(string_, (end_ + 1) + 1, #string_))
  return tokenHashtable
return Tokenizer

