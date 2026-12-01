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
UniqueTokens = {}
package.loaded['org.allbinary.logic.string.tokens.UniqueTokens'] = UniqueTokens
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
HashSet = java_lazy('java.util.HashSet')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
Replace = java_lazy('org.allbinary.logic.string.regex.replace.Replace')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
Tokenizer = java_lazy('org.allbinary.logic.string.tokens.Tokenizer')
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
UniqueTokens.__index = UniqueTokens
UniqueTokens.className = 'UniqueTokens'
UniqueTokens.javaClassName = 'org.allbinary.logic.string.tokens.UniqueTokens'
UniqueTokens._init_fields = =>
  self.specialCharacters = BasicArrayListD.new()
  return
UniqueTokens._jinit = (self) ->
  UniqueTokens._init_fields(self)
  self.specialCharacters\add('!')
  self.specialCharacters\add('@')
  self.specialCharacters\add(CommonPhoneStrings.getInstance().POUND)
  self.specialCharacters\add('$')
  self.specialCharacters\add('%')
  self.specialCharacters\add('^')
  self.specialCharacters\add(CommonSeps.getInstance().AMPERSAND)
  self.specialCharacters\add(CommonPhoneStrings.getInstance().STAR)
  self.specialCharacters\add('(')
  self.specialCharacters\add(')')
  self.specialCharacters\add('-')
  self.specialCharacters\add('_')
  self.specialCharacters\add('+')
  self.specialCharacters\add('=')
  self.specialCharacters\add('\\')
  self.specialCharacters\add('|')
  self.specialCharacters\add(AbPathData.getInstance().EXTENSION_SEP)
  self.specialCharacters\add(',')
  self.specialCharacters\add('<')
  self.specialCharacters\add('>')
  self.specialCharacters\add('?')
  self.specialCharacters\add('/')
  self.specialCharacters\add('~')
  self.specialCharacters\add('`')
  return self
UniqueTokens.new = (...) ->
  self = setmetatable({}, UniqueTokens)
  UniqueTokens._jinit(self, ...)
  return self
UniqueTokens.getWhithoutDashesAndSkipNumberOnlyTokens = (stringVector) =>
  jm_fn_3 = ->
    hashSet = HashSet.new()
    index = 0
    commonSeps = CommonSeps.getInstance()
    while index < stringVector\size()
      keywords = stringVector\get(index)
      tokenizer = Tokenizer.new(commonSeps.COMMA)
      keywordVector = tokenizer\getTokensFromString(keywords, BasicArrayListD.new())
      for forIndex = 0, keywordVector\size() - 1
        cleanString = keywordVector\get(forIndex)
        cleanString = string.match(cleanString, '^%s*(.-)%s*$')
        if not rawequal(((string.find(cleanString, '-', 1, true) or 0) - 1), -1)
          cleanString = Replace.new('-', commonSeps.SPACE)\all(cleanString)
        hashSet\add(cleanString)
        if not rawequal(((string.find(cleanString, ' ', 1, true) or 0) - 1), -1)
          spaceTokenizer = Tokenizer.new(commonSeps.SPACE)
          subKeywordVector = spaceTokenizer\getTokensFromString(cleanString, BasicArrayListD.new())
          for spaceIndex = 0, subKeywordVector\size() - 1
            subCleanString = subKeywordVector\get(spaceIndex)
            if (not (self\isSpecialCharacter(subCleanString))) and (not (self\numberOnly(subCleanString)))
              hashSet\add(subCleanString)
      index = index + 1
    do
      return '__jreturn', hashSet
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
UniqueTokens.numberOnly = (subCleaningString) =>
  jm_fn_4 = ->
    math.tointeger(tonumber(subCleaningString))
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
UniqueTokens.isSpecialCharacter = (subCleaningString) =>
  for index = 0, self.specialCharacters\size() - 1
    if rawequal(((subCleaningString < self.specialCharacters\get(index) and (-1)) or (subCleaningString > self.specialCharacters\get(index) and 1) or 0), 0)
      return true
  return false
return UniqueTokens

