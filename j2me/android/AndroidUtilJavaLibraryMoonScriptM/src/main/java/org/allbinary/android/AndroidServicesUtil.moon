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
List = java_lazy('java.util.List')
ActivityManager = java_lazy('android.app.ActivityManager')
RunningServiceInfo = java_lazy('android.app.ActivityManager.RunningServiceInfo')
ComponentName = java_lazy('android.content.ComponentName')
Context = java_lazy('android.content.Context')
ResourceUtil = java_lazy('org.allbinary.data.resource.ResourceUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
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
AndroidServicesUtil.__index = AndroidServicesUtil
AndroidServicesUtil.className = 'AndroidServicesUtil'
AndroidServicesUtil.javaClassName = 'org.allbinary.android.AndroidServicesUtil'
AndroidServicesUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.resourceUtil_pAndroidServicesUtil = ResourceUtil.getInstance()
  self.SERVICE_LIMIT_MAX_pAndroidServicesUtil = 1000
  self.IS_SERVICE_RUNNING_pAndroidServicesUtil = 'isServiceRunning'
  self.SERVICE_NOT_FOUND_RUNNING_pAndroidServicesUtil = 'Service not found Running: '
  return
AndroidServicesUtil._jinit = (self) ->
  AndroidServicesUtil._init_fields(self)
  return self
AndroidServicesUtil.new = ->
  return AndroidServicesUtil._jinit(setmetatable({}, AndroidServicesUtil))
AndroidServicesUtil.getInstance = ->
  return AndroidServicesUtil.instance_f
AndroidServicesUtil.isServiceRunning = (name) =>
  activityManager = self.resourceUtil_pAndroidServicesUtil\getContext()\getSystemService(Context.ACTIVITY_SERVICE)
  runningServicesList = activityManager\getRunningServices(self.SERVICE_LIMIT_MAX_pAndroidServicesUtil)
  runningServiceInfo = nil
  serviceComponent = nil
  serviceName = nil
  size = runningServicesList\size()
  for index = 0, size - 1
    runningServiceInfo = runningServicesList\get(index)
    serviceComponent = runningServiceInfo.service
    serviceName = require('allbinary_java').to_string(serviceComponent)
    if ((string.find(serviceName, name, 1, true) or 0) - 1) >= 0
      return true
  self.logUtil\putF(require('allbinary_java').to_string(self.SERVICE_NOT_FOUND_RUNNING_pAndroidServicesUtil) .. require('allbinary_java').to_string(name), self, self.IS_SERVICE_RUNNING_pAndroidServicesUtil)
  return false
AndroidServicesUtil.instance_f = AndroidServicesUtil.new()
return AndroidServicesUtil

