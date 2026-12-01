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
NotificationUtil = {}
package.loaded['org.allbinary.content.NotificationUtil'] = NotificationUtil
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
ResourceUtil = java_lazy('org.allbinary.data.resource.ResourceUtil')
TsUtil = java_lazy('org.allbinary.TsUtil')
CommandUriAction = java_lazy('org.allbinary.content.CommandUriAction')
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
NotificationUtil.__index = NotificationUtil
NotificationUtil.className = 'NotificationUtil'
NotificationUtil.javaClassName = 'org.allbinary.content.NotificationUtil'
NotificationUtil._init_fields = =>
  self.notificationManager = ResourceUtil.getInstance()\getContext()\getSystemService(Context.NOTIFICATION_SERVICE)
  return
NotificationUtil._jinit = (self) ->
  NotificationUtil._init_fields(self)
  return self
NotificationUtil.new = ->
  return NotificationUtil._jinit(setmetatable({}, NotificationUtil))
NotificationUtil.getInstance = ->
  return NotificationUtil.SINGLETON
NotificationUtil.notify = (command, resource, message) =>
  context = ResourceUtil.getInstance()\getContext()
  intent = CommandUriAction.getInstance()\getIntent(command)
  integer = ResourceUtil.getInstance()\getResourceId(resource)
  notification = Notification.new(require('allbinary_java').number_value(integer, 'intValue'), message, require('java.lang.System').currentTimeMillis())
  pendingIntent = PendingIntent.getActivity(context, 0, intent, 0)
  notification\setLatestEventInfo(context, command\getLabel(), message, pendingIntent)
  self.notificationManager\notify(TsUtil.getInstance()\hashCode(command), notification)
  return
NotificationUtil.SINGLETON = NotificationUtil.new()
return NotificationUtil

