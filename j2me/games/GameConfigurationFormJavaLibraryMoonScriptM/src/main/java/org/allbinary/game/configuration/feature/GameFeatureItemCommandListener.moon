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
-- package org.allbinary.game.configuration.feature
GameFeatureItemCommandListener = {}
package.loaded['org.allbinary.game.configuration.feature.GameFeatureItemCommandListener'] = GameFeatureItemCommandListener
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
Command = java_lazy('javax.microedition.lcdui.Command')
Item = java_lazy('javax.microedition.lcdui.Item')
ItemCommandListener = java_lazy('javax.microedition.lcdui.ItemCommandListener')
GameConfigurationGauge = java_lazy('org.allbinary.game.configuration.GameConfigurationGauge')
GameConfigurationUtil = java_lazy('org.allbinary.game.configuration.GameConfigurationUtil')
GameOptionsForm = java_lazy('org.allbinary.game.configuration.GameOptionsForm')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
MidletStrings = java_lazy('org.allbinary.midlet.MidletStrings')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    parent = getmetatable(metatable)
    metatable = parent and parent.__index
  return false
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
GameFeatureItemCommandListener.__index = GameFeatureItemCommandListener
GameFeatureItemCommandListener.className = 'GameFeatureItemCommandListener'
GameFeatureItemCommandListener.javaClassName = 'org.allbinary.game.configuration.feature.GameFeatureItemCommandListener'
GameFeatureItemCommandListener.java_implements = ' ItemCommandListener '
GameFeatureItemCommandListener.java_interfaces = ->
  return {ItemCommandListener}
GameFeatureItemCommandListener._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.gameOptionsForm == nil
    self.gameOptionsForm = nil
  return
GameFeatureItemCommandListener._jinit = (self, gameOptionsForm) ->
  GameFeatureItemCommandListener._init_fields(self)
  self.gameOptionsForm = gameOptionsForm
  return self
GameFeatureItemCommandListener.new = (...) ->
  self = setmetatable({}, GameFeatureItemCommandListener)
  GameFeatureItemCommandListener._jinit(self, ...)
  return self
GameFeatureItemCommandListener.commandAction = (command, item) =>
  jm_fn_3 = ->
    itemLabel = item\getLabel()
    self.logUtil\putF(tostring(StringMaker.new()\append(CommonLabels.getInstance().ITEM_LABEL)\append(itemLabel)), self, MidletStrings.getInstance().COMMAND_ACTION)
    if java_instanceof(item, GameConfigurationGauge)
      GameConfigurationUtil.getInstance()\change(self.gameOptionsForm, item)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, MidletStrings.getInstance().COMMAND_ACTION, e)
  return
return GameFeatureItemCommandListener

