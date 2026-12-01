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
PCComponentFactory.__index = PCComponentFactory
PCComponentFactory.className = 'PCComponentFactory'
PCComponentFactory.javaClassName = 'org.allbinary.logic.system.hardware.linux.PCComponentFactory'
PCComponentFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.componentFactory = ComponentFactory.getInstance()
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
      if rawequal(((component < tostring(self.componentFactory.ETHERNET) and (-1)) or (component > tostring(self.componentFactory.ETHERNET) and 1) or 0), 0)
        do
          return '__jreturn', Ethernet.new(componentData)
      elseif rawequal(((component < tostring(self.componentFactory.BRIDGE) and (-1)) or (component > tostring(self.componentFactory.BRIDGE) and 1) or 0), 0)
        do
          return '__jreturn', Bridge.new(componentData)
      elseif rawequal(((component < tostring(self.componentFactory.IDE) and (-1)) or (component > tostring(self.componentFactory.IDE) and 1) or 0), 0)
        do
          return '__jreturn', HardDriveController.new(componentData)
      elseif rawequal(((component < tostring(self.componentFactory.MULTIMEDIA) and (-1)) or (component > tostring(self.componentFactory.MULTIMEDIA) and 1) or 0), 0)
        do
          return '__jreturn', Media.new(componentData)
      elseif rawequal(((component < tostring(self.componentFactory.SCSI) and (-1)) or (component > tostring(self.componentFactory.SCSI) and 1) or 0), 0)
        do
          return '__jreturn', HardDriveController.new(componentData)
      elseif rawequal(((component < tostring(self.componentFactory.USB) and (-1)) or (component > tostring(self.componentFactory.USB) and 1) or 0), 0)
        do
          return '__jreturn', Usb.new(componentData)
      elseif rawequal(((component < tostring(self.componentFactory.VGA) and (-1)) or (component > tostring(self.componentFactory.VGA) and 1) or 0), 0)
        do
          return '__jreturn', Video.new(componentData)
      elseif rawequal(((component < tostring(self.componentFactory.PCI) and (-1)) or (component > tostring(self.componentFactory.PCI) and 1) or 0), 0)
        do
          return '__jreturn', PCI.new(componentData)
    do
      return '__jreturn', Unknown.new(componentData)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().FACTORYERROR)
      self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
    return Unknown.new(commonStrings.EXCEPTION)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
PCComponentFactory.getInstance__instance = PCComponentFactory.getInstance
PCComponentFactory.getInstance = (...) ->
  if select('#', ...) == 0
    return PCComponentFactory.getInstance__static()
  return PCComponentFactory.getInstance__instance(...)
PCComponentFactory.getComponentType = (component) =>
  if ((string.find(component, tostring(self.componentFactory.ETHERNET), 1, true) or 0) - 1) >= 0
    return tostring(self.componentFactory.ETHERNET)
  elseif ((string.find(component, tostring(self.componentFactory.BRIDGE), 1, true) or 0) - 1) >= 0
    return tostring(self.componentFactory.BRIDGE)
  elseif ((string.find(component, tostring(self.componentFactory.IDE), 1, true) or 0) - 1) >= 0
    return tostring(self.componentFactory.IDE)
  elseif ((string.find(component, tostring(self.componentFactory.MULTIMEDIA), 1, true) or 0) - 1) >= 0
    return tostring(self.componentFactory.MULTIMEDIA)
  elseif ((string.find(component, tostring(self.componentFactory.SCSI), 1, true) or 0) - 1) >= 0
    return tostring(self.componentFactory.SCSI)
  elseif ((string.find(component, tostring(self.componentFactory.USB), 1, true) or 0) - 1) >= 0
    return tostring(self.componentFactory.USB)
  elseif ((string.find(component, tostring(self.componentFactory.VGA), 1, true) or 0) - 1) >= 0
    return tostring(self.componentFactory.VGA)
  elseif rawequal(((component < tostring(self.componentFactory.PCI) and (-1)) or (component > tostring(self.componentFactory.PCI) and 1) or 0), 0)
    return tostring(self.componentFactory.PCI)
  return tostring(self.componentFactory.UNKNOWN)
PCComponentFactory.instance_f = PCComponentFactory.new()
return PCComponentFactory

