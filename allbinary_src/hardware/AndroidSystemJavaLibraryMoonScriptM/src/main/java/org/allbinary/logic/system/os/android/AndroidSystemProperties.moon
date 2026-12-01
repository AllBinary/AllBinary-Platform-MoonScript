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
-- package org.allbinary.logic.system.os.android
AndroidSystemProperties = {}
package.loaded['org.allbinary.logic.system.os.android.AndroidSystemProperties'] = AndroidSystemProperties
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
Build = java_lazy('android.os.Build')
ResourceUtil = java_lazy('org.allbinary.data.resource.ResourceUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
AndroidSystemProperties.__index = AndroidSystemProperties
AndroidSystemProperties.className = 'AndroidSystemProperties'
AndroidSystemProperties.javaClassName = 'org.allbinary.logic.system.os.android.AndroidSystemProperties'
AndroidSystemProperties._init_fields = =>
  self.commonStrings = CommonStrings.getInstance()
  return
AndroidSystemProperties.getInstance = ->
  return AndroidSystemProperties.SINGLETON
AndroidSystemProperties._jinit = (self, context) ->
  AndroidSystemProperties._init_fields(self)
  return self
AndroidSystemProperties.new = (...) ->
  self = setmetatable({}, AndroidSystemProperties)
  AndroidSystemProperties._jinit(self, ...)
  return self
AndroidSystemProperties.getDeviceId = =>
  return StringUtil.getInstance().EMPTY_STRING
AndroidSystemProperties.getDeviceSoftwareVersion = =>
  return self.commonStrings.DISABLE
AndroidSystemProperties.getLine1Number = =>
  return self.commonStrings.DISABLE
AndroidSystemProperties.getNetworkCountryIso = =>
  return self.commonStrings.DISABLE
AndroidSystemProperties.getNetworkOperator = =>
  return self.commonStrings.DISABLE
AndroidSystemProperties.getNetworkOperatorName = =>
  return self.commonStrings.DISABLE
AndroidSystemProperties.getSimCountryIso = =>
  return self.commonStrings.DISABLE
AndroidSystemProperties.getSimOperator = =>
  return self.commonStrings.DISABLE
AndroidSystemProperties.getSimOperatorName = =>
  return self.commonStrings.DISABLE
AndroidSystemProperties.getSimSerialNumber = =>
  return self.commonStrings.DISABLE
AndroidSystemProperties.getSubscriberId = =>
  return self.commonStrings.DISABLE
AndroidSystemProperties.getVoiceMailAlphaTag = =>
  return self.commonStrings.DISABLE
AndroidSystemProperties.getVoiceMailNumber = =>
  return self.commonStrings.DISABLE
AndroidSystemProperties.getNetworkType = =>
  return -1
AndroidSystemProperties.getPhoneType = =>
  return -1
AndroidSystemProperties.getBoard = =>
  return Build.BOARD
AndroidSystemProperties.getBrand = =>
  return Build.BRAND
AndroidSystemProperties.getDevice = =>
  return Build.DEVICE
AndroidSystemProperties.getFingerprint = =>
  return Build.FINGERPRINT
AndroidSystemProperties.getHost = =>
  return Build.HOST
AndroidSystemProperties.getId = =>
  return Build.ID
AndroidSystemProperties.getModel = =>
  return Build.MODEL
AndroidSystemProperties.getProduct = =>
  return Build.PRODUCT
AndroidSystemProperties.getTags = =>
  return Build.TAGS
AndroidSystemProperties.getTime = =>
  return Build.TIME
AndroidSystemProperties.getType = =>
  return Build.TYPE
AndroidSystemProperties.getUser = =>
  return Build.USER
AndroidSystemProperties.SINGLETON = AndroidSystemProperties.new(ResourceUtil.getInstance()\getContext())
return AndroidSystemProperties

