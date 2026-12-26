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
WindowsHardware.__index = WindowsHardware
WindowsHardware.className = 'WindowsHardware'
WindowsHardware.javaClassName = 'org.allbinary.logic.system.hardware.windows.WindowsHardware'
WindowsHardware.java_implements = ' HardwareInterface '
WindowsHardware.java_interfaces = ->
  return {HardwareInterface}
WindowsHardware._init_fields = =>
  if self.componentInterfaceVector_pWindowsHardware == nil
    self.componentInterfaceVector_pWindowsHardware = nil
  if self.videoInterfaceVector_pWindowsHardware == nil
    self.videoInterfaceVector_pWindowsHardware = nil
  if self.hardDriveControllerInterfaceVector_pWindowsHardware == nil
    self.hardDriveControllerInterfaceVector_pWindowsHardware = nil
  if self.cpuInterfaceVector_pWindowsHardware == nil
    self.cpuInterfaceVector_pWindowsHardware = nil
  if self.usbInterfaceVector_pWindowsHardware == nil
    self.usbInterfaceVector_pWindowsHardware = nil
  if self.ethernetInterfaceVector_pWindowsHardware == nil
    self.ethernetInterfaceVector_pWindowsHardware = nil
  if self.multimediaInterfaceVector_pWindowsHardware == nil
    self.multimediaInterfaceVector_pWindowsHardware = nil
  if self.fireWireInterfaceVector_pWindowsHardware == nil
    self.fireWireInterfaceVector_pWindowsHardware = nil
  if self.bridgeInterfaceVector_pWindowsHardware == nil
    self.bridgeInterfaceVector_pWindowsHardware = nil
  if self.hardDriveInterfaceVector_pWindowsHardware == nil
    self.hardDriveInterfaceVector_pWindowsHardware = nil
  if self.macInterfaceVector_pWindowsHardware == nil
    self.macInterfaceVector_pWindowsHardware = nil
  if self.monitorInterfaceVector_pWindowsHardware == nil
    self.monitorInterfaceVector_pWindowsHardware = nil
  self.NAME_pWindowsHardware = 'Windows Hardware Profile'
  self.MINHARDWARE_pWindowsHardware = 0
  self.componentFactory_pWindowsHardware = ComponentFactory.getInstance()
  return
WindowsHardware._jinit = (self) ->
  WindowsHardware._init_fields(self)
  jm_fn_4 = ->
    self.componentInterfaceVector_pWindowsHardware = BasicArrayListD.new()
    self.videoInterfaceVector_pWindowsHardware = BasicArrayListD.new()
    self.hardDriveControllerInterfaceVector_pWindowsHardware = BasicArrayListD.new()
    self.cpuInterfaceVector_pWindowsHardware = BasicArrayListD.new()
    self.usbInterfaceVector_pWindowsHardware = BasicArrayListD.new()
    self.ethernetInterfaceVector_pWindowsHardware = BasicArrayListD.new()
    self.multimediaInterfaceVector_pWindowsHardware = BasicArrayListD.new()
    self.fireWireInterfaceVector_pWindowsHardware = BasicArrayListD.new()
    self.bridgeInterfaceVector_pWindowsHardware = BasicArrayListD.new()
    self.hardDriveInterfaceVector_pWindowsHardware = BasicArrayListD.new()
    self.macInterfaceVector_pWindowsHardware = BasicArrayListD.new()
    self.monitorInterfaceVector_pWindowsHardware = BasicArrayListD.new()
    if self.componentInterfaceVector_pWindowsHardware\size() < self.MINHARDWARE_pWindowsHardware
      error(require('java.lang.Exception').new('Not Enough Data For A Valid License On Windows'), 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  return self
WindowsHardware.new = (...) ->
  self = setmetatable({}, WindowsHardware)
  WindowsHardware._jinit(self, ...)
  return self
WindowsHardware.getComponentType = (component) =>
  if ((string.find(component, require('allbinary_java').to_string(self.componentFactory_pWindowsHardware.ETHERNET), 1, true) or 0) - 1) >= 0
    return require('allbinary_java').to_string(self.componentFactory_pWindowsHardware.ETHERNET)
  elseif ((string.find(component, require('allbinary_java').to_string(self.componentFactory_pWindowsHardware.BRIDGE), 1, true) or 0) - 1) >= 0
    return require('allbinary_java').to_string(self.componentFactory_pWindowsHardware.BRIDGE)
  elseif ((string.find(component, require('allbinary_java').to_string(self.componentFactory_pWindowsHardware.IDE), 1, true) or 0) - 1) >= 0
    return require('allbinary_java').to_string(self.componentFactory_pWindowsHardware.IDE)
  elseif ((string.find(component, require('allbinary_java').to_string(self.componentFactory_pWindowsHardware.MULTIMEDIA), 1, true) or 0) - 1) >= 0
    return require('allbinary_java').to_string(self.componentFactory_pWindowsHardware.MULTIMEDIA)
  elseif ((string.find(component, require('allbinary_java').to_string(self.componentFactory_pWindowsHardware.SCSI), 1, true) or 0) - 1) >= 0
    return require('allbinary_java').to_string(self.componentFactory_pWindowsHardware.SCSI)
  elseif ((string.find(component, require('allbinary_java').to_string(self.componentFactory_pWindowsHardware.USB), 1, true) or 0) - 1) >= 0
    return require('allbinary_java').to_string(self.componentFactory_pWindowsHardware.USB)
  elseif ((string.find(component, require('allbinary_java').to_string(self.componentFactory_pWindowsHardware.VGA), 1, true) or 0) - 1) >= 0
    return require('allbinary_java').to_string(self.componentFactory_pWindowsHardware.VGA)
  else
    return nil
  return
WindowsHardware.getMultimedia = (index) =>
  return self.multimediaInterfaceVector_pWindowsHardware\get(index)
WindowsHardware.getBridge = (index) =>
  return self.bridgeInterfaceVector_pWindowsHardware\get(index)
WindowsHardware.getCpu = (index) =>
  return self.cpuInterfaceVector_pWindowsHardware\get(index)
WindowsHardware.getEthernet = (index) =>
  return self.ethernetInterfaceVector_pWindowsHardware\get(index)
WindowsHardware.getFireWire = (index) =>
  return self.fireWireInterfaceVector_pWindowsHardware\get(index)
WindowsHardware.getHardDriveController = (index) =>
  return self.hardDriveControllerInterfaceVector_pWindowsHardware\get(index)
WindowsHardware.getHardDrive = (index) =>
  return self.hardDriveInterfaceVector_pWindowsHardware\get(index)
WindowsHardware.getMachineAccessControlAddress = (index) =>
  return self.macInterfaceVector_pWindowsHardware\get(index)
WindowsHardware.getMonitor = (index) =>
  return self.monitorInterfaceVector_pWindowsHardware\get(index)
WindowsHardware.getUsb = (index) =>
  return self.usbInterfaceVector_pWindowsHardware\get(index)
WindowsHardware.getVideo = (index) =>
  return self.videoInterfaceVector_pWindowsHardware\get(index)
WindowsHardware.getComponent = (index) =>
  return self.componentInterfaceVector_pWindowsHardware\get(index)
WindowsHardware.toString = =>
  hardwareBuffer = StringMaker.new()
  size = self.componentInterfaceVector_pWindowsHardware\size()
  for index = 0, size - 1
    componentInterface = self.componentInterfaceVector_pWindowsHardware\get(index)
    hardwareBuffer\append(require('allbinary_java').to_string(componentInterface))
    hardwareBuffer\append(CommonSeps.getInstance().NEW_LINE)
  return require('allbinary_java').to_string(hardwareBuffer)
WindowsHardware.__tostring = (self) ->
  return self\toString()
WindowsHardware.compareTo = (hardwareInterface) =>
  return true
WindowsHardware.difference = (hardwareInterface) =>
  return StdUtil.getInstance().NULL_TABLE
return WindowsHardware

