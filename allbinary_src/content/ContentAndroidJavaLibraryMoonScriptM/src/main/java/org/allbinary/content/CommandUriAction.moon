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
-- package org.allbinary.content
CommandUriAction = {}
package.loaded['org.allbinary.content.CommandUriAction'] = CommandUriAction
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
Intent = java_lazy('android.content.Intent')
Uri = java_lazy('android.net.Uri')
ResourceUtil = java_lazy('org.allbinary.data.resource.ResourceUtil')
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
CommandUriAction.__index = CommandUriAction
CommandUriAction.className = 'CommandUriAction'
CommandUriAction.javaClassName = 'org.allbinary.content.CommandUriAction'
CommandUriAction._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.hashtable = StdUtil.getInstance()\createHashtable()
  return
CommandUriAction._jinit = (self) ->
  CommandUriAction._init_fields(self)
  return self
CommandUriAction.new = ->
  return CommandUriAction._jinit(setmetatable({}, CommandUriAction))
CommandUriAction.getInstance = ->
  return CommandUriAction.instance_f
CommandUriAction.add = (command, url) =>
  self.hashtable\put(command, url)
  return
CommandUriAction.process = (command) =>
  jm_fn_3 = ->
    intent = self\getIntent(command)
    ResourceUtil.getInstance()\getContext()\startActivity(intent)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.PROCESS, e)
  return
CommandUriAction.getIntent = (command) =>
  url = self.hashtable\get(command)
  uri = Uri.parse(url)
  intent = Intent.new(Intent.ACTION_VIEW, uri)
  return intent
CommandUriAction.instance_f = CommandUriAction.new()
return CommandUriAction

