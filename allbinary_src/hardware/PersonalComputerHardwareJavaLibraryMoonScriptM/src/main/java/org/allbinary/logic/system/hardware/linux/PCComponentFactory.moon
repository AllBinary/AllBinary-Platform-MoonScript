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
-- package org.allbinary.logic.system.hardware.linux
PCComponentFactory = {}
package.loaded['org.allbinary.logic.system.hardware.linux.PCComponentFactory'] = PCComponentFactory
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
ComponentFactory = java_lazy('org.allbinary.logic.system.hardware.components.ComponentFactory')
HardwareComponentInterface = java_lazy('org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface')
Bridge = java_lazy('org.allbinary.logic.system.hardware.components.linux.Bridge')
Ethernet = java_lazy('org.allbinary.logic.system.hardware.components.linux.Ethernet')
HardDriveController = java_lazy('org.allbinary.logic.system.hardware.components.linux.HardDriveController')
Media = java_lazy('org.allbinary.logic.system.hardware.components.linux.Media')
PCI = java_lazy('org.allbinary.logic.system.hardware.components.linux.PCI')
Unknown = java_lazy('org.allbinary.logic.system.hardware.components.linux.Unknown')
Usb = java_lazy('org.allbinary.logic.system.hardware.components.linux.Usb')
Video = java_lazy('org.allbinary.logic.system.hardware.components.linux.Video')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
PCComponentFactory.__index = PCComponentFactory
PCComponentFactory.className = 'PCComponentFactory'
PCComponentFactory.javaClassName = 'org.allbinary.logic.system.hardware.linux.PCComponentFactory'
PCComponentFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.componentFactory_pPCComponentFactory = ComponentFactory.getInstance()
  return
PCComponentFactory.getInstance = ->
  return PCComponentFactory.instance_f
PCComponentFactory.getInstance__static = PCComponentFactory.getInstance
PCComponentFactory._jinit = (self) ->
  PCComponentFactory._init_fields(self)
  return self
PCComponentFactory.new = (...) ->
  self = setmetatable({}, PCComponentFactory)
  PCComponentFactory._jinit(self, ...)
  return self
PCComponentFactory.getInstance = (component, componentData) =>
  jm_fn_3 = ->
    if not rawequal(component, nil)
      if rawequal(((component < require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.ETHERNET) and (-1)) or (component > require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.ETHERNET) and 1) or 0), 0)
        do
          return '__jreturn', Ethernet.new(componentData)
      elseif rawequal(((component < require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.BRIDGE) and (-1)) or (component > require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.BRIDGE) and 1) or 0), 0)
        do
          return '__jreturn', Bridge.new(componentData)
      elseif rawequal(((component < require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.IDE) and (-1)) or (component > require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.IDE) and 1) or 0), 0)
        do
          return '__jreturn', HardDriveController.new(componentData)
      elseif rawequal(((component < require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.MULTIMEDIA) and (-1)) or (component > require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.MULTIMEDIA) and 1) or 0), 0)
        do
          return '__jreturn', Media.new(componentData)
      elseif rawequal(((component < require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.SCSI) and (-1)) or (component > require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.SCSI) and 1) or 0), 0)
        do
          return '__jreturn', HardDriveController.new(componentData)
      elseif rawequal(((component < require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.USB) and (-1)) or (component > require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.USB) and 1) or 0), 0)
        do
          return '__jreturn', Usb.new(componentData)
      elseif rawequal(((component < require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.VGA) and (-1)) or (component > require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.VGA) and 1) or 0), 0)
        do
          return '__jreturn', Video.new(componentData)
      elseif rawequal(((component < require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.PCI) and (-1)) or (component > require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.PCI) and 1) or 0), 0)
        do
          return '__jreturn', PCI.new(componentData)
    do
      return '__jreturn', Unknown.new(componentData)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().FACTORYERROR)
        self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
      return Unknown.new(commonStrings.EXCEPTION)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
PCComponentFactory.getInstance__instance = PCComponentFactory.getInstance
PCComponentFactory.getInstance = (...) ->
  if select('#', ...) == 0
    return PCComponentFactory.getInstance__static()
  return PCComponentFactory.getInstance__instance(...)
PCComponentFactory.getComponentType = (component) =>
  if ((string.find(component, require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.ETHERNET), 1, true) or 0) - 1) >= 0
    return require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.ETHERNET)
  elseif ((string.find(component, require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.BRIDGE), 1, true) or 0) - 1) >= 0
    return require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.BRIDGE)
  elseif ((string.find(component, require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.IDE), 1, true) or 0) - 1) >= 0
    return require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.IDE)
  elseif ((string.find(component, require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.MULTIMEDIA), 1, true) or 0) - 1) >= 0
    return require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.MULTIMEDIA)
  elseif ((string.find(component, require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.SCSI), 1, true) or 0) - 1) >= 0
    return require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.SCSI)
  elseif ((string.find(component, require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.USB), 1, true) or 0) - 1) >= 0
    return require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.USB)
  elseif ((string.find(component, require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.VGA), 1, true) or 0) - 1) >= 0
    return require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.VGA)
  elseif rawequal(((component < require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.PCI) and (-1)) or (component > require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.PCI) and 1) or 0), 0)
    return require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.PCI)
  return require('allbinary_java').to_string(self.componentFactory_pPCComponentFactory.UNKNOWN)
PCComponentFactory.instance_f = PCComponentFactory.new()
return PCComponentFactory

