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
-- package org.allbinary.util
HashtableUtil = {}
package.loaded['org.allbinary.util.HashtableUtil'] = HashtableUtil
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
Enumeration = java_lazy('java.util.Enumeration')
JsType = java_lazy('jsinterop.annotations.JsType')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListS = java_lazy('org.allbinary.util.BasicArrayListS')
EnumerationUtil = java_lazy('org.allbinary.util.EnumerationUtil')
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
HashtableUtil.__index = HashtableUtil
HashtableUtil.className = 'HashtableUtil'
HashtableUtil.javaClassName = 'org.allbinary.util.HashtableUtil'
HashtableUtil._init_fields = =>
  self.enumerationUtil_pHashtableUtil = EnumerationUtil.getInstance()
  return
HashtableUtil._jinit = (self) ->
  HashtableUtil._init_fields(self)
  return self
HashtableUtil.new = ->
  return HashtableUtil._jinit(setmetatable({}, HashtableUtil))
HashtableUtil.getInstance = ->
  return HashtableUtil.instance_f
HashtableUtil.putAll = (fromHashtable, hashtable) =>
  enumeration = fromHashtable\keys()
  keyCanBeNull = nil
  valueCanBeNull = nil
  while self.enumerationUtil_pHashtableUtil\hasMoreElements(enumeration)
    keyCanBeNull = self.enumerationUtil_pHashtableUtil\nextElement(enumeration)
    valueCanBeNull = hashtable\get(keyCanBeNull)
    if rawequal(valueCanBeNull, nil)
      nil
    else
      hashtable\put(keyCanBeNull, valueCanBeNull)
  return
HashtableUtil.getKeysAsArray = (hashtable) =>
  objectArray = java_new_array(nil, hashtable\size())
  index = 0
  enumeration = hashtable\keys()
  while self.enumerationUtil_pHashtableUtil\hasMoreElements(enumeration)
    do
      jm_fn_3 = ->
        java_v = index
        index = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      java_a, java_i = objectArray, (jm_fn_3)()
      java_a[java_i + 1] = self.enumerationUtil_pHashtableUtil\nextElement(enumeration)
  return objectArray
HashtableUtil.getKeysAsList = (hashtable) =>
  list = BasicArrayListS.new(hashtable\size())
  enumeration = hashtable\keys()
  while self.enumerationUtil_pHashtableUtil\hasMoreElements(enumeration)
    list\add(self.enumerationUtil_pHashtableUtil\nextElement(enumeration))
  return list
HashtableUtil.instance_f = HashtableUtil.new()
return HashtableUtil

