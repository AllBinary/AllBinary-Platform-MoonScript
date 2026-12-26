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
-- package org.allbinary.logic.string.regex.replace
Replace = {}
package.loaded['org.allbinary.logic.string.regex.replace.Replace'] = Replace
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
HashMap = java_lazy('java.util.HashMap')
J2SEUtil = java_lazy('org.allbinary.J2SEUtil')
AppUrlGlobals = java_lazy('org.allbinary.globals.AppUrlGlobals')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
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
Replace.__index = Replace
Replace.className = 'Replace'
Replace.javaClassName = 'org.allbinary.logic.string.regex.replace.Replace'
Replace._init_fields = =>
  self.logUtil_pReplace = LogUtil.getInstance()
  self.j2seUtil_pReplace = J2SEUtil.getInstance()
  self.REPLACERS__pReplace = 'Replacers: '
  self.ALL_pReplace = 'all'
  self.FOUND_KEY_pReplace = 'found key total: '
  if self.hashMap_pReplace == nil
    self.hashMap_pReplace = nil
  return
Replace._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 2
    return Replace._new2(self, ...)
  elseif count == 1
    return Replace._new1(self, ...)
  error('No constructor of Replace takes ' .. count .. ' arguments')
  return
Replace.new = (...) ->
  self = setmetatable({}, Replace)
  Replace._jinit(self, ...)
  return self
Replace._new2 = (self, ...) ->
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string')
    return Replace._new2_1(self, ...)
  return Replace._new2_2(self, ...)
Replace._new2_1 = (self, key, value) ->
  Replace._init_fields(self)
  self.hashMap_pReplace = StdUtil.getInstance()\createHashMap()
  self.hashMap_pReplace\put({key}, {value})
  return self
Replace._new2_2 = (self, keys, values) ->
  Replace._init_fields(self)
  self.hashMap_pReplace = StdUtil.getInstance()\createHashMap()
  self.hashMap_pReplace\put(keys, values)
  return self
Replace._new1 = (self, hashMap) ->
  Replace._init_fields(self)
  self.hashMap_pReplace = hashMap
  return self
Replace.all = (replace) =>
  return self\upTo(replace, require('java.lang.Integer').MIN_VALUE)
Replace.upTo = (replace, total) =>
  newStringBuffer = StringMaker.new()
  totalNumberOfReplaces = 0
  keys = nil
  values = nil
  keyArray = self.j2seUtil_pReplace\getHashMapAsArray(self.hashMap_pReplace)
  size = (keyArray.n or (#keyArray))
  for index2 = 0, size - 1
    keys = keyArray[index2 + 1]
    values = self.hashMap_pReplace\get(keys)
    foundTotal = 0
    index = 0
    nextKey = nil
    end_ = 0
    nextSecondKey = nil
    begin2 = 0
    while index < (#replace)
      begin = ((string.find(replace, keys[1], (index) + 1, true) or 0) - 1)
      if not rawequal(begin, -(1))
        foundTotal = foundTotal + (1)
        if rawequal(java_fmod(foundTotal, 100), 0)
          print(require('allbinary_java').to_string(self.FOUND_KEY_pReplace) .. require('allbinary_java').to_string(foundTotal))
        nextKey = keys[1]
        end_ = (((begin + (#nextKey)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        newStringBuffer\delete(0, newStringBuffer\length())
        newStringBuffer\append(string.sub(replace, (0) + 1, begin))
        newStringBuffer\append(values[1])
        index = newStringBuffer\length()
        newStringBuffer\append(string.sub(replace, (end_) + 1, #replace))
        replace = require('allbinary_java').to_string(newStringBuffer)
        if (keys.n or (#keys)) > 1
          nextSecondKey = keys[2]
          begin2 = ((string.find(replace, nextSecondKey, (index) + 1, true) or 0) - 1)
          if not rawequal(begin2, -(1))
            end2 = (((begin2 + (#nextSecondKey)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            newStringBuffer\delete(0, newStringBuffer\length())
            newStringBuffer\append(string.sub(replace, (0) + 1, begin2))
            newStringBuffer\append(values[2])
            index = newStringBuffer\length()
            newStringBuffer\append(string.sub(replace, (end2) + 1, #replace))
            replace = require('allbinary_java').to_string(newStringBuffer)
        totalNumberOfReplaces = (((totalNumberOfReplaces + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if (not rawequal(total, require('java.lang.Integer').MIN_VALUE)) and totalNumberOfReplaces >= total
          break
      else
        break
  if totalNumberOfReplaces > 0
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().REPLACE)
      self.logUtil_pReplace\putF('Total Number Of Replaces: ' .. require('allbinary_java').to_string(totalNumberOfReplaces), self, self.ALL_pReplace)
  return replace
Replace.line = (replace) =>
  newStringBuffer = StringMaker.new()
  totalNumberOfReplaces = 0
  key = nil
  value = nil
  keyArray = self.j2seUtil_pReplace\getHashMapAsArray(self.hashMap_pReplace)
  size = (keyArray.n or (#keyArray))
  for index2 = 0, size - 1
    key = keyArray[index2 + 1]
    value = self.hashMap_pReplace\get(key)
    index = 0
    while index < (#replace)
      newStringBuffer\delete(0, newStringBuffer\length())
      begin = ((string.find(replace, key, (index) + 1, true) or 0) - 1)
      if not rawequal(begin, -(1))
        print(self.FOUND_KEY_pReplace)
        end_ = (((((string.find(replace, '\n', ((((begin + (#key)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, true) or 0) - 1) + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if end_ >= 0
          newStringBuffer\append(string.sub(replace, (0) + 1, begin))
          index = newStringBuffer\length()
          newStringBuffer\append(string.sub(replace, (end_) + 1, #replace))
          replace = require('allbinary_java').to_string(newStringBuffer)
          totalNumberOfReplaces = (((totalNumberOfReplaces + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      else
        break
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().REPLACE)
    self.logUtil_pReplace\putF('Total Number Of Replaces: ' .. require('allbinary_java').to_string(totalNumberOfReplaces), self, self.ALL_pReplace)
  return replace
Replace.main = (args) ->
  jm_fn_3 = ->
    stringUtil = StringUtil.getInstance()
    appUrlGlobals = AppUrlGlobals.new()
    appUrlGlobals\setWebappPath('G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools')
    URLGLOBALS.init(appUrlGlobals)
    testString = '\"super gun\" big tank \"goodgunriflegun'
    replace = Replace.new('gun', 'abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz')
    print('Old String: ' .. require('allbinary_java').to_string(testString))
    testString = replace\all(testString)
    print('New String: ' .. require('allbinary_java').to_string(testString))
    replaceCat = Replace.new('abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz', stringUtil.EMPTY_STRING)
    testString = replaceCat\all(testString)
    print('New String: ' .. require('allbinary_java').to_string(testString))
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
  if not try_ok
    error(try_error, 0)
  return
return Replace

