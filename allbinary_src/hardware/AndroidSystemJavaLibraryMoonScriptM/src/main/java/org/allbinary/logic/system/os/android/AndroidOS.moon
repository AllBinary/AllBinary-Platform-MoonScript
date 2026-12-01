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
AndroidOS = {}
package.loaded['org.allbinary.logic.system.os.android.AndroidOS'] = AndroidOS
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
AndroidInfoFactory = java_lazy('org.allbinary.android.AndroidInfoFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
GenericOperatingSystem = require('org.allbinary.logic.system.os.GenericOperatingSystem')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
AndroidSystemProperties = java_lazy('org.allbinary.logic.system.os.android.AndroidSystemProperties')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
AndroidOS.__index = AndroidOS
AndroidOS.className = 'AndroidOS'
AndroidOS.javaClassName = 'org.allbinary.logic.system.os.android.AndroidOS'
setmetatable(AndroidOS, {__index: GenericOperatingSystem})
AndroidOS._init_fields = =>
  self.stringBuffer = StringMaker.new()
  self.DEVICE_ID = 'DeviceId'
  self.DEVICE_SOFTWARE_VERSION = 'DeviceSoftwareVersion'
  self.LINE_1_NUMBER = 'Line1Number'
  self.OUYA = 'ouya'
  return
AndroidOS._jinit = (self) ->
  java_super_init(GenericOperatingSystem, self)
  AndroidOS._init_fields(self)
  SDK_VERSION = AndroidInfoFactory.getInstance()\getVersion()
  if SDK_VERSION > 10
    self.scalable = true
  properties = AndroidSystemProperties.getInstance()
  commonStrings = CommonSeps.getInstance()
  self.stringBuffer\append(self.DEVICE_ID)
  self.stringBuffer\append(commonStrings.EQUALS)
  self.stringBuffer\append(properties\getDeviceId())
  self.stringBuffer\append(commonStrings.SPACE)
  self.stringBuffer\append(self.DEVICE_SOFTWARE_VERSION)
  self.stringBuffer\append(commonStrings.EQUALS)
  self.stringBuffer\append(properties\getDeviceSoftwareVersion())
  self.stringBuffer\append(commonStrings.SPACE)
  self.stringBuffer\append(self.LINE_1_NUMBER)
  self.stringBuffer\append(commonStrings.EQUALS)
  self.stringBuffer\append(properties\getLine1Number())
  self.stringBuffer\append(commonStrings.SPACE)
  self.stringBuffer\append('NetworkCountryIso')
  self.stringBuffer\append(commonStrings.EQUALS)
  self.stringBuffer\append(properties\getNetworkCountryIso())
  self.stringBuffer\append(commonStrings.SPACE)
  self.stringBuffer\append('NetworkOperator')
  self.stringBuffer\append(commonStrings.EQUALS)
  self.stringBuffer\append(properties\getNetworkOperator())
  self.stringBuffer\append(commonStrings.SPACE)
  self.stringBuffer\append('NetworkOperatorName')
  self.stringBuffer\append(commonStrings.EQUALS)
  self.stringBuffer\append(properties\getNetworkOperatorName())
  self.stringBuffer\append(commonStrings.SPACE)
  self.stringBuffer\append('NetworkType')
  self.stringBuffer\append(commonStrings.EQUALS)
  self.stringBuffer\appendint(java_int(properties\getNetworkType()))
  self.stringBuffer\append(commonStrings.SPACE)
  self.stringBuffer\append('PhoneType')
  self.stringBuffer\append(commonStrings.EQUALS)
  self.stringBuffer\appendint(java_int(properties\getPhoneType()))
  self.stringBuffer\append(commonStrings.SPACE)
  self.stringBuffer\append('SimCountryIso')
  self.stringBuffer\append(commonStrings.EQUALS)
  self.stringBuffer\append(properties\getSimCountryIso())
  self.stringBuffer\append(commonStrings.SPACE)
  self.stringBuffer\append('SimOperator')
  self.stringBuffer\append(commonStrings.EQUALS)
  self.stringBuffer\append(properties\getSimOperator())
  self.stringBuffer\append(commonStrings.SPACE)
  self.stringBuffer\append('SimOperatorName')
  self.stringBuffer\append(commonStrings.EQUALS)
  self.stringBuffer\append(properties\getSimOperatorName())
  self.stringBuffer\append(commonStrings.SPACE)
  self.stringBuffer\append('SimSerialNumber')
  self.stringBuffer\append(commonStrings.EQUALS)
  self.stringBuffer\append(properties\getSimSerialNumber())
  self.stringBuffer\append(commonStrings.SPACE)
  self.stringBuffer\append('SubscriberId')
  self.stringBuffer\append(commonStrings.EQUALS)
  self.stringBuffer\append(properties\getSubscriberId())
  self.stringBuffer\append(commonStrings.SPACE)
  self.stringBuffer\append('VoiceMailAlphaTag')
  self.stringBuffer\append(commonStrings.EQUALS)
  self.stringBuffer\append(properties\getVoiceMailAlphaTag())
  self.stringBuffer\append(commonStrings.SPACE)
  self.stringBuffer\append('VoiceMailNumber')
  self.stringBuffer\append(commonStrings.EQUALS)
  self.stringBuffer\append(properties\getVoiceMailNumber())
  self.stringBuffer\append(commonStrings.SPACE)
  return self
AndroidOS.new = (...) ->
  self = setmetatable({}, AndroidOS)
  AndroidOS._jinit(self, ...)
  return self
AndroidOS.isOverScan = =>
  properties = AndroidSystemProperties.getInstance()
  if ((string.find(properties\getDevice()\toLowerCase(), self.OUYA, 1, true) or 0) - 1) >= 0
    return true
  return false
java_overload(AndroidOS, 'isOverScan', 0)
AndroidOS.getOverScanXPercent = =>
  return 90
java_overload(AndroidOS, 'getOverScanXPercent', 0)
AndroidOS.getOverScanYPercent = =>
  return 90
java_overload(AndroidOS, 'getOverScanYPercent', 0)
AndroidOS.toString = =>
  osBuffer = StringMaker.new()
  osBuffer\append(tostring(GenericOperatingSystem))
  osBuffer\append(CommonSeps.getInstance().SPACE)
  osBuffer\append('Other System Info: \n')
  osBuffer\append(tostring(self.stringBuffer))
  return tostring(osBuffer)
java_overload(AndroidOS, 'toString', 0)
AndroidOS.__tostring = (self) ->
  return self\toString()
return AndroidOS

