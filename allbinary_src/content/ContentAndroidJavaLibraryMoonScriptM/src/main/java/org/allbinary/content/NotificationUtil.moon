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
Notification = java_lazy('android.app.Notification')
NotificationManager = java_lazy('android.app.NotificationManager')
PendingIntent = java_lazy('android.app.PendingIntent')
Context = java_lazy('android.content.Context')
Intent = java_lazy('android.content.Intent')
AndroidInfoFactory = java_lazy('org.allbinary.android.AndroidInfoFactory')
ResourceUtil = java_lazy('org.allbinary.data.resource.ResourceUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
CommandUriAction = java_lazy('org.allbinary.content.CommandUriAction')
NotificationBuilder = java_lazy('org.allbinary.content.NotificationBuilder')
NotificationBuilderAPI23 = java_lazy('org.allbinary.content.NotificationBuilderAPI23')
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
  self.logUtil = LogUtil.getInstance()
  self.notificationManager = ResourceUtil.getInstance()\getContext()\getSystemService(Context.NOTIFICATION_SERVICE)
  if self.notificationBuilder == nil
    self.notificationBuilder = nil
  return
NotificationUtil.getInstance = ->
  return NotificationUtil.SINGLETON
NotificationUtil._jinit = (self) ->
  NotificationUtil._init_fields(self)
  SDK_VERSION = AndroidInfoFactory.getInstance()\getVersion()
  if SDK_VERSION > 22
    self.notificationBuilder = NotificationBuilderAPI23.new()
  else
    self.notificationBuilder = NotificationBuilder.NULL_NOTIFICATION_BUILDER
  return self
NotificationUtil.new = (...) ->
  self = setmetatable({}, NotificationUtil)
  NotificationUtil._jinit(self, ...)
  return self
NotificationUtil.notify = (command, resource, message) =>
  context = ResourceUtil.getInstance()\getContext()
  intent = CommandUriAction.getInstance()\getIntent(command)
  integer = ResourceUtil.getInstance()\getResourceId(resource)
  FLAG_IMMUTABLE = (((((1) << ((26) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)
  SDK_VERSION = AndroidInfoFactory.getInstance()\getVersion()
  jm_fn_3 = ->
    if SDK_VERSION > 22
      return FLAG_IMMUTABLE
    else
      return 0
    return
  pendingIntent = PendingIntent.getActivity(context, 0, intent, (jm_fn_3)())
  if rawequal(self.notificationBuilder, nil)
    commonStrings = CommonStrings.getInstance()
    self.logUtil\putF(commonStrings.EXCEPTION, self, commonStrings.NOT_IMPLEMENTED)
    return
  self.notificationBuilder\build(context, command, message, integer, pendingIntent)
  return
NotificationUtil.SINGLETON = NotificationUtil.new()
return NotificationUtil

