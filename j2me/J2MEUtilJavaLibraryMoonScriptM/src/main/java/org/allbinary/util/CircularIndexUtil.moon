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
CircularIndexUtil = {}
package.loaded['org.allbinary.util.CircularIndexUtil'] = CircularIndexUtil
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
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsConstructor = java_lazy('jsinterop.annotations.JsConstructor')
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
CircularIndexUtil.__index = CircularIndexUtil
CircularIndexUtil.className = 'CircularIndexUtil'
CircularIndexUtil.javaClassName = 'org.allbinary.util.CircularIndexUtil'
CircularIndexUtil._init_fields = =>
  self.index_pCircularIndexUtil = 0
  self.lastIndex_pCircularIndexUtil = 0
  self.size_f_pCircularIndexUtil = 0
  return
CircularIndexUtil._jinit = (self, index, size) ->
  CircularIndexUtil._init_fields(self)
  self\setSize(size)
  self\setIndex(index)
  return self
CircularIndexUtil.new = (...) ->
  self = setmetatable({}, CircularIndexUtil)
  CircularIndexUtil._jinit(self, ...)
  return self
CircularIndexUtil.next = =>
  if self.index_pCircularIndexUtil >= self.lastIndex_pCircularIndexUtil
    self.index_pCircularIndexUtil = 0
  else
    self.index_pCircularIndexUtil = (((self.index_pCircularIndexUtil + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return self.index_pCircularIndexUtil
CircularIndexUtil.previous = =>
  if self.index_pCircularIndexUtil < 1
    self.index_pCircularIndexUtil = self.lastIndex_pCircularIndexUtil
  else
    self.index_pCircularIndexUtil = (((self.index_pCircularIndexUtil - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return self.index_pCircularIndexUtil
CircularIndexUtil.setIndex = (index) =>
  if index > self.lastIndex_pCircularIndexUtil
    return
  self.index_pCircularIndexUtil = index
  return
CircularIndexUtil.getIndex = =>
  return self.index_pCircularIndexUtil
CircularIndexUtil.createInstance = (max) ->
  return CircularIndexUtil.new(0, max)
CircularIndexUtil.createInstanceAt = (index, max) ->
  return CircularIndexUtil.new(index, max)
CircularIndexUtil.setSize = (size) =>
  self.size_f_pCircularIndexUtil = size
  self.lastIndex_pCircularIndexUtil = (((size - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.index_pCircularIndexUtil = 0
  return
CircularIndexUtil.getSize = =>
  return self.size_f_pCircularIndexUtil
CircularIndexUtil.toString = =>
  return require('allbinary_java').to_string(StringMaker.new()\append(CommonLabels.getInstance().INDEX_LABEL)\appendint(self.index_pCircularIndexUtil)\append('lastIndex: ')\appendint(self.lastIndex_pCircularIndexUtil)\append('size: ')\appendint(self.size_f_pCircularIndexUtil))
CircularIndexUtil.__tostring = (self) ->
  return self\toString()
CircularIndexUtil.NULL_CIRCULAR_INDEX_UTIL = CircularIndexUtil.new(0, 0)
return CircularIndexUtil

