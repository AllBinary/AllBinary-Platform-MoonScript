-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
-- package org.allbinary.graphics.displayable.screen
WebCommandProcessor = {}
package.loaded['org.allbinary.graphics.displayable.screen.WebCommandProcessor'] = WebCommandProcessor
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
Context = java_lazy('android.content.Context')
Canvas = java_lazy('javax.microedition.lcdui.Canvas')
Command = java_lazy('javax.microedition.lcdui.Command')
CommandListener = java_lazy('javax.microedition.lcdui.CommandListener')
Intent = java_lazy('android.content.Intent')
TsUtil = java_lazy('org.allbinary.TsUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
AboutCommandProcessor = java_lazy('org.allbinary.graphics.displayable.screen.AboutCommandProcessor')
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
WebCommandProcessor.__index = WebCommandProcessor
WebCommandProcessor.className = 'WebCommandProcessor'
WebCommandProcessor.javaClassName = 'org.allbinary.graphics.displayable.screen.WebCommandProcessor'
WebCommandProcessor._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.aboutCommandProcessor = AboutCommandProcessor.getInstance()
  self.WEB_VIEW_ACTIVITY = 'org.allbinary.android.activity.WebViewActivity'
  self.list = BasicArrayListD.new()
  return
WebCommandProcessor._jinit = (self) ->
  WebCommandProcessor._init_fields(self)
  return self
WebCommandProcessor.new = ->
  return WebCommandProcessor._jinit(setmetatable({}, WebCommandProcessor))
WebCommandProcessor.getInstance = ->
  return WebCommandProcessor.instance_f
WebCommandProcessor.process = (midletCommandListener, command, canvas) =>
  jm_fn_3 = ->
    context = self.aboutCommandProcessor\getContext()
    intent = Intent.new(context, TsUtil.getInstance()\getClassClassLoader(self)\loadClass(self.WEB_VIEW_ACTIVITY))
    intent\putExtra(self.aboutCommandProcessor.URL, self.list\removeAt(0))
    intent\setFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
    context\startActivity(intent)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, 'process', e)
  return
WebCommandProcessor.instance_f = WebCommandProcessor.new()
return WebCommandProcessor

