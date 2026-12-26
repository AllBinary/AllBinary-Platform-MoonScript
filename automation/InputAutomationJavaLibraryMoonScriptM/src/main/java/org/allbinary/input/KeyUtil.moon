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
-- package org.allbinary.input
KeyUtil = {}
package.loaded['org.allbinary.input.KeyUtil'] = KeyUtil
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
KeyEvent = java_lazy('java.awt.event.KeyEvent')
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
KeyUtil.__index = KeyUtil
KeyUtil.className = 'KeyUtil'
KeyUtil.javaClassName = 'org.allbinary.input.KeyUtil'
KeyUtil._jinit = (self) ->
  return self
KeyUtil.new = (...) ->
  self = setmetatable({}, KeyUtil)
  KeyUtil._jinit(self, ...)
  return self
KeyUtil.isNormallyDisplayed = (keyCode) ->
  do
    switch_value = keyCode
    if switch_value == 32 or switch_value == 44 or switch_value == 45 or switch_value == 46 or switch_value == 47 or switch_value == 48 or switch_value == 49 or switch_value == 50 or switch_value == 51 or switch_value == 52 or switch_value == 53 or switch_value == 54 or switch_value == 55 or switch_value == 56 or switch_value == 57 or switch_value == 59 or switch_value == 61 or switch_value == 65 or switch_value == 66 or switch_value == 67 or switch_value == 68 or switch_value == 69 or switch_value == 70 or switch_value == 71 or switch_value == 72 or switch_value == 73 or switch_value == 74 or switch_value == 75 or switch_value == 76 or switch_value == 77 or switch_value == 78 or switch_value == 79 or switch_value == 80 or switch_value == 81 or switch_value == 82 or switch_value == 83 or switch_value == 84 or switch_value == 85 or switch_value == 86 or switch_value == 87 or switch_value == 88 or switch_value == 89 or switch_value == 90 or switch_value == 91 or switch_value == 92 or switch_value == 93 or switch_value == 96 or switch_value == 97 or switch_value == 98 or switch_value == 99 or switch_value == 100 or switch_value == 101 or switch_value == 102 or switch_value == 103 or switch_value == 104 or switch_value == 105 or switch_value == 106 or switch_value == 107 or switch_value == 108 or switch_value == 109 or switch_value == 110 or switch_value == 111
      return true
    else
      return false
  return
return KeyUtil

