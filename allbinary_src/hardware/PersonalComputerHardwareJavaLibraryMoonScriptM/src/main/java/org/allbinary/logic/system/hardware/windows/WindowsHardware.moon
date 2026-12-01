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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
HardwareInterface = java_lazy('org.allbinary.logic.system.hardware.HardwareInterface')
ComponentFactory = java_lazy('org.allbinary.logic.system.hardware.components.ComponentFactory')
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
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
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
WindowsHardware._init_fields = =>
  if self.componentInterfaceVector == nil
    self.componentInterfaceVector = nil
  if self.videoInterfaceVector == nil
    self.videoInterfaceVector = nil
  if self.hardDriveControllerInterfaceVector == nil
    self.hardDriveControllerInterfaceVector = nil
  if self.cpuInterfaceVector == nil
    self.cpuInterfaceVector = nil
  if self.usbInterfaceVector == nil
    self.usbInterfaceVector = nil
  if self.ethernetInterfaceVector == nil
    self.ethernetInterfaceVector = nil
  if self.multimediaInterfaceVector == nil
    self.multimediaInterfaceVector = nil
  if self.fireWireInterfaceVector == nil
    self.fireWireInterfaceVector = nil
  if self.bridgeInterfaceVector == nil
    self.bridgeInterfaceVector = nil
  if self.hardDriveInterfaceVector == nil
    self.hardDriveInterfaceVector = nil
  if self.macInterfaceVector == nil
    self.macInterfaceVector = nil
  if self.monitorInterfaceVector == nil
    self.monitorInterfaceVector = nil
  self.NAME = 'Windows Hardware Profile'
  self.MINHARDWARE = 0
  self.componentFactory = ComponentFactory.getInstance()
  return
WindowsHardware._jinit = (self) ->
  WindowsHardware._init_fields(self)
  jm_fn_4 = ->
    self.componentInterfaceVector = BasicArrayListD.new()
    self.videoInterfaceVector = BasicArrayListD.new()
    self.hardDriveControllerInterfaceVector = BasicArrayListD.new()
    self.cpuInterfaceVector = BasicArrayListD.new()
    self.usbInterfaceVector = BasicArrayListD.new()
    self.ethernetInterfaceVector = BasicArrayListD.new()
    self.multimediaInterfaceVector = BasicArrayListD.new()
    self.fireWireInterfaceVector = BasicArrayListD.new()
    self.bridgeInterfaceVector = BasicArrayListD.new()
    self.hardDriveInterfaceVector = BasicArrayListD.new()
    self.macInterfaceVector = BasicArrayListD.new()
    self.monitorInterfaceVector = BasicArrayListD.new()
    if self.componentInterfaceVector\size() < self.MINHARDWARE
      error(require('java.lang.Exception').new('Not Enough Data For A Valid License On Windows'), 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  return self
WindowsHardware.new = (...) ->
  self = setmetatable({}, WindowsHardware)
  WindowsHardware._jinit(self, ...)
  return self
WindowsHardware.getComponentType = (component) =>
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
  else
    return nil
  return
WindowsHardware.getMultimedia = (index) =>
  return self.multimediaInterfaceVector\get(index)
WindowsHardware.getBridge = (index) =>
  return self.bridgeInterfaceVector\get(index)
WindowsHardware.getCpu = (index) =>
  return self.cpuInterfaceVector\get(index)
WindowsHardware.getEthernet = (index) =>
  return self.ethernetInterfaceVector\get(index)
WindowsHardware.getFireWire = (index) =>
  return self.fireWireInterfaceVector\get(index)
WindowsHardware.getHardDriveController = (index) =>
  return self.hardDriveControllerInterfaceVector\get(index)
WindowsHardware.getHardDrive = (index) =>
  return self.hardDriveInterfaceVector\get(index)
WindowsHardware.getMachineAccessControlAddress = (index) =>
  return self.macInterfaceVector\get(index)
WindowsHardware.getMonitor = (index) =>
  return self.monitorInterfaceVector\get(index)
WindowsHardware.getUsb = (index) =>
  return self.usbInterfaceVector\get(index)
WindowsHardware.getVideo = (index) =>
  return self.videoInterfaceVector\get(index)
WindowsHardware.getComponent = (index) =>
  return self.componentInterfaceVector\get(index)
WindowsHardware.toString = =>
  hardwareBuffer = StringMaker.new()
  size = self.componentInterfaceVector\size()
  for index = 0, size - 1
    componentInterface = self.componentInterfaceVector\get(index)
    hardwareBuffer\append(tostring(componentInterface))
    hardwareBuffer\append(CommonSeps.getInstance().NEW_LINE)
  return tostring(hardwareBuffer)
WindowsHardware.__tostring = (self) ->
  return self\toString()
WindowsHardware.compareTo = (hardwareInterface) =>
  return true
WindowsHardware.difference = (hardwareInterface) =>
  return StdUtil.getInstance().NULL_TABLE
return WindowsHardware

