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
-- package org.allbinary.game.configuration
GameConfigurationTextInput = {}
package.loaded['org.allbinary.game.configuration.GameConfigurationTextInput'] = GameConfigurationTextInput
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
TextField = java_lazy('javax.microedition.lcdui.TextField')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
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
GameConfigurationTextInput.__index = GameConfigurationTextInput
GameConfigurationTextInput.className = 'GameConfigurationTextInput'
GameConfigurationTextInput.javaClassName = 'org.allbinary.game.configuration.GameConfigurationTextInput'
GameConfigurationTextInput._init_fields = =>
  self.label = StringUtil.getInstance().EMPTY_STRING
  self.text = StringUtil.getInstance().EMPTY_STRING
  return
GameConfigurationTextInput._jinit = (self, label, text) ->
  GameConfigurationTextInput._init_fields(self)
  self\setText(text)
  self\setLabel(label)
  GameConfigurationTextInput.hashtable\put(self\getLabel(), self)
  return self
GameConfigurationTextInput.new = (...) ->
  self = setmetatable({}, GameConfigurationTextInput)
  GameConfigurationTextInput._jinit(self, ...)
  return self
GameConfigurationTextInput.update = (textField) ->
  anyType = textField\getLabel()
  gameConfigurationTextInput = GameConfigurationTextInput.hashtable\get(anyType)
  gameConfigurationTextInput\setText(textField\getString())
  return
GameConfigurationTextInput.setText = (text) =>
  self.text = text
  return
GameConfigurationTextInput.getText = =>
  return self.text
GameConfigurationTextInput.setLabel = (label) =>
  self.label = label
  return
GameConfigurationTextInput.getLabel = =>
  return self.label
GameConfigurationTextInput.getHashtable = ->
  return GameConfigurationTextInput.hashtable
GameConfigurationTextInput.hashtable = StdUtil.getInstance()\createHashtable()
GameConfigurationTextInput.SIMULATOR_IP = GameConfigurationTextInput.new('IP: ', '192.168.1.3')
GameConfigurationTextInput.SIMULATOR_PORT = GameConfigurationTextInput.new('Port: ', '8010')
return GameConfigurationTextInput

