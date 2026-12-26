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
HashSet = java_lazy('java.util.HashSet')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
Replace = java_lazy('org.allbinary.logic.string.regex.replace.Replace')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
Tokenizer = java_lazy('org.allbinary.logic.string.tokens.Tokenizer')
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
UniqueTokens.__index = UniqueTokens
UniqueTokens.className = 'UniqueTokens'
UniqueTokens.javaClassName = 'org.allbinary.logic.string.tokens.UniqueTokens'
UniqueTokens._init_fields = =>
  self.specialCharacters_pUniqueTokens = BasicArrayListD.new()
  return
UniqueTokens._jinit = (self) ->
  UniqueTokens._init_fields(self)
  self.specialCharacters_pUniqueTokens\add('!')
  self.specialCharacters_pUniqueTokens\add('@')
  self.specialCharacters_pUniqueTokens\add(CommonPhoneStrings.getInstance().POUND)
  self.specialCharacters_pUniqueTokens\add('$')
  self.specialCharacters_pUniqueTokens\add('%')
  self.specialCharacters_pUniqueTokens\add('^')
  self.specialCharacters_pUniqueTokens\add(CommonSeps.getInstance().AMPERSAND)
  self.specialCharacters_pUniqueTokens\add(CommonPhoneStrings.getInstance().STAR)
  self.specialCharacters_pUniqueTokens\add('(')
  self.specialCharacters_pUniqueTokens\add(')')
  self.specialCharacters_pUniqueTokens\add('-')
  self.specialCharacters_pUniqueTokens\add('_')
  self.specialCharacters_pUniqueTokens\add('+')
  self.specialCharacters_pUniqueTokens\add('=')
  self.specialCharacters_pUniqueTokens\add('\\')
  self.specialCharacters_pUniqueTokens\add('|')
  self.specialCharacters_pUniqueTokens\add(AbPathData.getInstance().EXTENSION_SEP)
  self.specialCharacters_pUniqueTokens\add(',')
  self.specialCharacters_pUniqueTokens\add('<')
  self.specialCharacters_pUniqueTokens\add('>')
  self.specialCharacters_pUniqueTokens\add('?')
  self.specialCharacters_pUniqueTokens\add('/')
  self.specialCharacters_pUniqueTokens\add('~')
  self.specialCharacters_pUniqueTokens\add('`')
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
      do
        forIndex = 0
        while forIndex < keywordVector\size()
          cleanString = keywordVector\get(forIndex)
          cleanString = string.match(cleanString, '^%s*(.-)%s*$')
          if not rawequal(((string.find(cleanString, '-', 1, true) or 0) - 1), -(1))
            cleanString = Replace.new('-', commonSeps.SPACE)\all(cleanString)
          hashSet\add(cleanString)
          if not rawequal(((string.find(cleanString, ' ', 1, true) or 0) - 1), -(1))
            spaceTokenizer = Tokenizer.new(commonSeps.SPACE)
            subKeywordVector = spaceTokenizer\getTokensFromString(cleanString, BasicArrayListD.new())
            do
              spaceIndex = 0
              while spaceIndex < subKeywordVector\size()
                subCleanString = subKeywordVector\get(spaceIndex)
                if (not (self\isSpecialCharacter(subCleanString))) and (not (self\numberOnly(subCleanString)))
                  hashSet\add(subCleanString)
                spaceIndex = (((spaceIndex + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          forIndex = (((forIndex + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    do
      return '__jreturn', hashSet
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
UniqueTokens.numberOnly = (subCleaningString) =>
  jm_fn_4 = ->
    require('java.lang.Integer').parseInt(subCleaningString)
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'NumberFormatException')
      try_ok = true
      e = try_error
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
UniqueTokens.isSpecialCharacter = (subCleaningString) =>
  for index = 0, self.specialCharacters_pUniqueTokens\size() - 1
    if rawequal(((subCleaningString < self.specialCharacters_pUniqueTokens\get(index) and (-1)) or (subCleaningString > self.specialCharacters_pUniqueTokens\get(index) and 1) or 0), 0)
      return true
  return false
return UniqueTokens

