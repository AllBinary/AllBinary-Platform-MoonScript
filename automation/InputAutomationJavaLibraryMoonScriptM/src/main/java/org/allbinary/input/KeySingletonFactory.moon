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
KeySingletonFactory = {}
package.loaded['org.allbinary.input.KeySingletonFactory'] = KeySingletonFactory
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
KeyEvent = java_lazy('java.awt.event.KeyEvent')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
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
KeySingletonFactory.__index = KeySingletonFactory
KeySingletonFactory.className = 'KeySingletonFactory'
KeySingletonFactory.javaClassName = 'org.allbinary.input.KeySingletonFactory'
KeySingletonFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
KeySingletonFactory._jinit = (self) ->
  KeySingletonFactory._init_fields(self)
  return self
KeySingletonFactory.new = (...) ->
  self = setmetatable({}, KeySingletonFactory)
  KeySingletonFactory._jinit(self, ...)
  return self
KeySingletonFactory.getHashtable = ->
  return KeySingletonFactory.keyStringHashtable
KeySingletonFactory.getInstance = (index) ->
  return tostring(index)
KeySingletonFactory.getArray = ->
  return KeySingletonFactory.keyArray
KeySingletonFactory.keyStringHashtable = StdUtil.getInstance()\createHashtable()
KeySingletonFactory.keyArray = {48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 144, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 61440, 61441, 61442, 61443, 61444, 61445, 61446, 61447, 61448, 61449, 61450, 61451, 30, 107, 65481, 256, 240, 18, 65406, 150, 151, 512, 192, 92, 8, 65368, 161, 162, 3, 20, 514, 12, 93, 258, 513, 44, 65312, 525, 17, 28, 65485, 65489, 134, 136, 129, 133, 138, 139, 130, 135, 137, 128, 141, 132, 140, 143, 131, 142, 110, 127, 111, 515, 40, 35, 10, 61, 27, 516, 517, 24, 65488, 243, 160, 244, 156, 242, 36, 263, 155, 518, 260, 259, 261, 21, 262, 25, 241, 225, 226, 227, 224, 37, 519, 153, 157, 45, 31, 106, 29, 520, 91, 34, 33, 65487, 19, 46, 521, 257, 154, 65482, 222, 152, 39, 522, 145, 59, 108, 108, 16, 47, 32, 65480, 109, 9, 0, 523, 65483, 38, 524}
do
  logUtil = LogUtil.getInstance()
  commonStrings = CommonStrings.getInstance()
  STATIC_BLOCK = 'Static Block'
  jm_fn_3 = ->
    for index = 0, (KeySingletonFactory.keyArray.n or (#KeySingletonFactory.keyArray)) - 1
      keyAsString = KeyEvent.getKeyText(KeySingletonFactory.keyArray[index + 1])
      KeySingletonFactory.keyStringHashtable\put(keyAsString, KeySingletonFactory.keyArray[index + 1])
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    logUtil\put(commonStrings.EXCEPTION, 'KeySingleFactory', STATIC_BLOCK, e)
return KeySingletonFactory

