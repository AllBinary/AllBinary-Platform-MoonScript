-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2019 AllBinary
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
-- package org.allbinary.android
AndroidServicesUtil = {}
package.loaded['org.allbinary.android.AndroidServicesUtil'] = AndroidServicesUtil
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
List = java_lazy('java.util.List')
ActivityManager = java_lazy('android.app.ActivityManager')
RunningServiceInfo = java_lazy('android.app.ActivityManager.RunningServiceInfo')
ComponentName = java_lazy('android.content.ComponentName')
Context = java_lazy('android.content.Context')
ResourceUtil = java_lazy('org.allbinary.data.resource.ResourceUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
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
AndroidServicesUtil.__index = AndroidServicesUtil
AndroidServicesUtil.className = 'AndroidServicesUtil'
AndroidServicesUtil.javaClassName = 'org.allbinary.android.AndroidServicesUtil'
AndroidServicesUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.resourceUtil = ResourceUtil.getInstance()
  self.SERVICE_LIMIT_MAX = 1000
  self.IS_SERVICE_RUNNING = 'isServiceRunning'
  self.SERVICE_NOT_FOUND_RUNNING = 'Service not found Running: '
  return
AndroidServicesUtil._jinit = (self) ->
  AndroidServicesUtil._init_fields(self)
  return self
AndroidServicesUtil.new = ->
  return AndroidServicesUtil._jinit(setmetatable({}, AndroidServicesUtil))
AndroidServicesUtil.getInstance = ->
  return AndroidServicesUtil.instance_f
AndroidServicesUtil.isServiceRunning = (name) =>
  activityManager = self.resourceUtil\getContext()\getSystemService(Context.ACTIVITY_SERVICE)
  runningServicesList = activityManager\getRunningServices(self.SERVICE_LIMIT_MAX)
  runningServiceInfo = nil
  serviceComponent = nil
  serviceName = nil
  size = runningServicesList\size()
  for index = 0, size - 1
    runningServiceInfo = runningServicesList\get(index)
    serviceComponent = runningServiceInfo.service
    serviceName = tostring(serviceComponent)
    if ((string.find(serviceName, name, 1, true) or 0) - 1) >= 0
      return true
  self.logUtil\putF(require('allbinary_java').to_string(self.SERVICE_NOT_FOUND_RUNNING) .. require('allbinary_java').to_string(name), self, self.IS_SERVICE_RUNNING)
  return false
AndroidServicesUtil.instance_f = AndroidServicesUtil.new()
return AndroidServicesUtil

