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
-- package org.allbinary.logic.system.hardware.windows
WindowsHardware = {}
package.loaded['org.allbinary.logic.system.hardware.windows.WindowsHardware'] = WindowsHardware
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
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
HardwareInterface = java_lazy('org.allbinary.logic.system.hardware.HardwareInterface')
BridgeInterface = java_lazy('org.allbinary.logic.system.hardware.components.interfaces.BridgeInterface')
CpuInterface = java_lazy('org.allbinary.logic.system.hardware.components.interfaces.CpuInterface')
EthernetInterface = java_lazy('org.allbinary.logic.system.hardware.components.interfaces.EthernetInterface')
FireWireInterface = java_lazy('org.allbinary.logic.system.hardware.components.interfaces.FireWireInterface')
HardDriveControllerInterface = java_lazy('org.allbinary.logic.system.hardware.components.interfaces.HardDriveControllerInterface')
HardDriveInterface = java_lazy('org.allbinary.logic.system.hardware.components.interfaces.HardDriveInterface')
HardwareComponentInterface = java_lazy('org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface')
MachineAccessControlAddressInterface = java_lazy('org.allbinary.logic.system.hardware.components.interfaces.MachineAccessControlAddressInterface')
MediaInterface = java_lazy('org.allbinary.logic.system.hardware.components.interfaces.MediaInterface')
MonitorInterface = java_lazy('org.allbinary.logic.system.hardware.components.interfaces.MonitorInterface')
UsbInterface = java_lazy('org.allbinary.logic.system.hardware.components.interfaces.UsbInterface')
VideoInterface = java_lazy('org.allbinary.logic.system.hardware.components.interfaces.VideoInterface')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
WindowsHardware.__index = WindowsHardware
WindowsHardware.className = 'WindowsHardware'
WindowsHardware.javaClassName = 'org.allbinary.logic.system.hardware.windows.WindowsHardware'
WindowsHardware.java_implements = ' HardwareInterface '
WindowsHardware.java_interfaces = ->
  return {HardwareInterface}
WindowsHardware._jinit = (self) ->
  return self
WindowsHardware.new = (...) ->
  self = setmetatable({}, WindowsHardware)
  WindowsHardware._jinit(self, ...)
  return self
WindowsHardware.getMultimedia = (index) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WindowsHardware.getBridge = (index) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WindowsHardware.getCpu = (index) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WindowsHardware.getEthernet = (index) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WindowsHardware.getFireWire = (index) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WindowsHardware.getHardDriveController = (index) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WindowsHardware.getHardDrive = (index) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WindowsHardware.getMachineAccessControlAddress = (index) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WindowsHardware.getMonitor = (index) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WindowsHardware.getUsb = (index) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WindowsHardware.getVideo = (index) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WindowsHardware.getComponent = (index) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WindowsHardware.toString = =>
  return StringUtil.getInstance().EMPTY_STRING
WindowsHardware.__tostring = (self) ->
  return self\toString()
WindowsHardware.compareTo = (hardwareInterface) =>
  return true
WindowsHardware.difference = (hardwareInterface) =>
  return StdUtil.getInstance().NULL_TABLE
return WindowsHardware

