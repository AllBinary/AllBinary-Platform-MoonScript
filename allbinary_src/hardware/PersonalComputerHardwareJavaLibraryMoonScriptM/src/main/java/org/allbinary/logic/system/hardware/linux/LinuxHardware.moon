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
LinuxHardware = {}
package.loaded['org.allbinary.logic.system.hardware.linux.LinuxHardware'] = LinuxHardware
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
FileReader = java_lazy('java.io.FileReader')
LineNumberReader = java_lazy('java.io.LineNumberReader')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
FilePathData = java_lazy('org.allbinary.logic.io.file.FilePathData')
SubDirectory = java_lazy('org.allbinary.logic.io.file.directory.SubDirectory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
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
Cpu = java_lazy('org.allbinary.logic.system.hardware.components.linux.Cpu')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
PCComponentFactory = java_lazy('org.allbinary.logic.system.hardware.linux.PCComponentFactory')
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
LinuxHardware.__index = LinuxHardware
LinuxHardware.className = 'LinuxHardware'
LinuxHardware.javaClassName = 'org.allbinary.logic.system.hardware.linux.LinuxHardware'
LinuxHardware.java_implements = ' HardwareInterface '
LinuxHardware.java_interfaces = ->
  return {HardwareInterface}
LinuxHardware._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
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
  self.NAME = 'Linux Hardware Profile'
  self.MINHARDWARE = 5
  return
LinuxHardware._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return LinuxHardware._new1(self, ...)
  elseif count == 0
    return LinuxHardware._new0(self, ...)
  error('No constructor of LinuxHardware takes ' .. count .. ' arguments')
  return
LinuxHardware.new = (...) ->
  self = setmetatable({}, LinuxHardware)
  LinuxHardware._jinit(self, ...)
  return self
LinuxHardware._new1 = (self, path) ->
  LinuxHardware._init_fields(self)
  self\init(path)
  return self
LinuxHardware._new0 = (self) ->
  LinuxHardware._init_fields(self)
  self\init(LinuxHardware.PCIFILE)
  if self.componentInterfaceVector\size() < self.MINHARDWARE
    error(require('java.lang.Exception').new('Not Enough Data For A Valid License On Linux'), 0)
  cpu = Cpu.new()
  if not rawequal(cpu, nil)
    self.cpuInterfaceVector\add(cpu)
    self.componentInterfaceVector\add(cpu)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().OS)
    self.logUtil\putF(require('allbinary_java').to_string('Hardware Data: ') .. require('allbinary_java').to_string(tostring(self)), self, self.commonStrings.CONSTRUCTOR)
  return self
LinuxHardware.init_j1 = (filePath) =>
  lineNumberReader = nil
  jm_fn_4 = ->
    self\init(lineNumberReader, filePath)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().OS)
      self.logUtil\put(require('allbinary_java').to_string('Hardware Data: ') .. require('allbinary_java').to_string(tostring(self)), self, self.commonStrings.CONSTRUCTOR, e)
    error(e, 0)
  return
LinuxHardware.init_j2 = (lineNumberReader, filePath) =>
  jm_fn_5 = ->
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
    pciFile = FileReader.new(filePath)
    lineNumberReader = LineNumberReader.new(pciFile)
    if rawequal(lineNumberReader, nil)
      fileVector = SubDirectory.getInstance()\search(filePath, AbFile.createAbFile(FilePathData.getInstance().PATH_START))
      if not (fileVector\isEmpty())
        file = fileVector\get(0)
        lineNumberReader = LineNumberReader.new(FileReader.new(file\getPath()))
      if rawequal(lineNumberReader, nil)
        error(require('java.lang.Exception').new('No Linux File Data'), 0)
    if not rawequal(lineNumberReader, nil)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().OS)
        self.logUtil\putF('PCI File Found', self, self.commonStrings.CONSTRUCTOR)
      nextLine = lineNumberReader\readLine()
      while not rawequal(nextLine, nil)
        if self\isNextHardware(nextLine)
          break
        nextLine = lineNumberReader\readLine()
      while self\isNextHardware(nextLine)
        componentData = StringMaker.new()
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().OS)
          self.logUtil\putF(require('allbinary_java').to_string('Found Hardware Device: ') .. require('allbinary_java').to_string(self.componentInterfaceVector\size()), self, self.commonStrings.CONSTRUCTOR)
        componentData\append(nextLine)
        componentData\append(CommonSeps.getInstance().NEW_LINE)
        nextLine = lineNumberReader\readLine()
        componentType = PCComponentFactory.getInstance()\getComponentType(nextLine)
        while true
          componentData\append(nextLine)
          componentData\append(CommonSeps.getInstance().NEW_LINE)
          nextLine = lineNumberReader\readLine()
          if rawequal(nextLine, nil) or self\isNextHardware(nextLine)
            break
        componentInterface = PCComponentFactory.getInstance()\getInstance(componentType, tostring(componentData))
        if not rawequal(componentInterface, nil)
          self.componentInterfaceVector\add(componentInterface)
    else
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().OS)
        self.logUtil\putF('Could not load PCI File', self, self.commonStrings.CONSTRUCTOR)
    lineNumberReader\close()
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  do
    if not rawequal(lineNumberReader, nil)
      lineNumberReader\close()
  if not try_ok
    error(try_error, 0)
  return
LinuxHardware.init = (...) =>
  count = select('#', ...)
  if count == 1
    return self\init_j1(...)
  if count == 2
    return self\init_j2(...)
  error('No method init takes ' .. count .. ' arguments')
  return
LinuxHardware.init__jdispatcher = LinuxHardware.init
LinuxHardware.getMultimedia = (index) =>
  return self.multimediaInterfaceVector\get(index)
LinuxHardware.getBridge = (index) =>
  return self.bridgeInterfaceVector\get(index)
LinuxHardware.getCpu = (index) =>
  return self.cpuInterfaceVector\get(index)
LinuxHardware.getEthernet = (index) =>
  return self.ethernetInterfaceVector\get(index)
LinuxHardware.getFireWire = (index) =>
  return self.fireWireInterfaceVector\get(index)
LinuxHardware.getHardDriveController = (index) =>
  return self.hardDriveControllerInterfaceVector\get(index)
LinuxHardware.getHardDrive = (index) =>
  return self.hardDriveInterfaceVector\get(index)
LinuxHardware.getMachineAccessControlAddress = (index) =>
  return self.macInterfaceVector\get(index)
LinuxHardware.getMonitor = (index) =>
  return self.monitorInterfaceVector\get(index)
LinuxHardware.getUsb = (index) =>
  return self.usbInterfaceVector\get(index)
LinuxHardware.getVideo = (index) =>
  return self.videoInterfaceVector\get(index)
LinuxHardware.getComponent = (index) =>
  return self.componentInterfaceVector\get(index)
LinuxHardware.toString = =>
  hardwareBuffer = StringMaker.new()
  size = self.componentInterfaceVector\size()
  for index = 0, size - 1
    componentInterface = self.componentInterfaceVector\get(index)
    hardwareBuffer\append('Component ')
    hardwareBuffer\appendint(index)
    hardwareBuffer\append(': \n')
    hardwareBuffer\append(tostring(componentInterface))
    hardwareBuffer\append(CommonSeps.getInstance().NEW_LINE)
  return tostring(hardwareBuffer)
LinuxHardware.__tostring = (self) ->
  return self\toString()
LinuxHardware.compareTo = (hardwareInterface) =>
  return true
LinuxHardware.difference = (hardwareInterface) =>
  return StdUtil.getInstance().NULL_TABLE
LinuxHardware.isNextHardware = (nextLine) =>
  if not rawequal(nextLine, nil)
    index = ((string.find(nextLine, 'Bus', 1, true) or 0) - 1)
    if index >= 0 and index < 4
      return true
  return false
LinuxHardware.PCIFILE = '/proc/pci'
return LinuxHardware

