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
-- package org.allbinary.game.input.mapping
InputMapping = {}
package.loaded['org.allbinary.game.input.mapping.InputMapping'] = InputMapping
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
Input = java_lazy('org.allbinary.game.input.Input')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
InputToGameKeyMapping = java_lazy('org.allbinary.game.input.mapping.InputToGameKeyMapping')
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
InputMapping.__index = InputMapping
InputMapping.className = 'InputMapping'
InputMapping.javaClassName = 'org.allbinary.game.input.mapping.InputMapping'
InputMapping._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.hashtable_pInputMapping = StdUtil.getInstance()\createHashtable()
  self.mappedList_pInputMapping = BasicArrayListD.new()
  return
InputMapping._jinit = (self) ->
  InputMapping._init_fields(self)
  return self
InputMapping.new = (...) ->
  self = setmetatable({}, InputMapping)
  InputMapping._jinit(self, ...)
  return self
InputMapping.getTotalMapped = =>
  return self.hashtable_pInputMapping\size()
InputMapping.isDefaultNew = =>
  return false
InputMapping.getDefault = =>
  return InputToGameKeyMapping.getNullInstance()
InputMapping.removeAll = =>
  self.hashtable_pInputMapping\clear()
  self.mappedList_pInputMapping\clear()
  return
InputMapping.remove = (input, mappedToInput) =>
  stringBuffer = StringMaker.new()
  stringUtil = StringUtil.getInstance()
  stringBuffer\append(CommonLabels.getInstance().START_LABEL)
  stringBuffer\append(stringUtil\toString(input))
  stringBuffer\append(' == ')
  stringBuffer\append(stringUtil\toString(mappedToInput))
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'InputMapping::remove')
  list = self\getMappedInput(input)
  if list\contains(mappedToInput)
    list\remove(mappedToInput)
    self.mappedList_pInputMapping\remove(mappedToInput)
    stringBuffer\delete(0, stringBuffer\length())
    stringBuffer\append('Removed: ')
    stringBuffer\append(stringUtil\toString(input))
    stringBuffer\append(' == ')
    stringBuffer\append(stringUtil\toString(mappedToInput))
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'InputMapping::remove')
  else
    stringBuffer\delete(0, stringBuffer\length())
    stringBuffer\append('Not Deleted: ')
    stringBuffer\append(stringUtil\toString(input))
    stringBuffer\append(' == ')
    stringBuffer\append(stringUtil\toString(mappedToInput))
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'InputMapping::remove')
  return
InputMapping.addMapping = (inputToGameKeyMapping) =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
InputMapping.add = (input, mappedToInput) =>
  list = self\getMappedInput(input)
  if not (list\contains(mappedToInput))
    list\add(mappedToInput)
    self.mappedList_pInputMapping\add(mappedToInput)
  return
InputMapping.isMapped = (input) =>
  return self.mappedList_pInputMapping\contains(input)
InputMapping.getMappedInput = (id) =>
  mappingInputCanBeNullList = self.hashtable_pInputMapping\get(id)
  if rawequal(mappingInputCanBeNullList, nil)
    list = BasicArrayListD.new()
    self.hashtable_pInputMapping\put(id, list)
    return list
  return mappingInputCanBeNullList
InputMapping.getHashtable = =>
  return self.hashtable_pInputMapping
return InputMapping

