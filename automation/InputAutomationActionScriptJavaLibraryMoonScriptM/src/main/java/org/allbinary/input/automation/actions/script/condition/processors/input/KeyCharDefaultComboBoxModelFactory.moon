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
-- package org.allbinary.input.automation.actions.script.condition.processors.input
KeyCharDefaultComboBoxModelFactory = {}
package.loaded['org.allbinary.input.automation.actions.script.condition.processors.input.KeyCharDefaultComboBoxModelFactory'] = KeyCharDefaultComboBoxModelFactory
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
DefaultComboBoxModel = java_lazy('javax.swing.DefaultComboBoxModel')
KeyStroke = java_lazy('javax.swing.KeyStroke')
KeyStrokeMap = java_lazy('abbot.tester.KeyStrokeMap')
KeySingletonFactory = java_lazy('org.allbinary.input.KeySingletonFactory')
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
KeyCharDefaultComboBoxModelFactory.__index = KeyCharDefaultComboBoxModelFactory
KeyCharDefaultComboBoxModelFactory.className = 'KeyCharDefaultComboBoxModelFactory'
KeyCharDefaultComboBoxModelFactory.javaClassName = 'org.allbinary.input.automation.actions.script.condition.processors.input.KeyCharDefaultComboBoxModelFactory'
KeyCharDefaultComboBoxModelFactory._jinit = (self) ->
  return self
KeyCharDefaultComboBoxModelFactory.new = (...) ->
  self = setmetatable({}, KeyCharDefaultComboBoxModelFactory)
  KeyCharDefaultComboBoxModelFactory._jinit(self, ...)
  return self
KeyCharDefaultComboBoxModelFactory.getInstance = ->
  defaultComboBoxModel = DefaultComboBoxModel.new()
  keyArray = KeySingletonFactory.getArray()
  for index = 0, (keyArray.n or (#keyArray)) - 1
    nextKey = keyArray[index + 1]
    keyStroke = KeyStroke.getKeyStroke(require('allbinary_java').number_value(nextKey, 'intValue'), 0)
    keyChar = KeyStrokeMap.getChar(keyStroke)
    defaultComboBoxModel\addElement(tostring(keyChar))
  return defaultComboBoxModel
return KeyCharDefaultComboBoxModelFactory

