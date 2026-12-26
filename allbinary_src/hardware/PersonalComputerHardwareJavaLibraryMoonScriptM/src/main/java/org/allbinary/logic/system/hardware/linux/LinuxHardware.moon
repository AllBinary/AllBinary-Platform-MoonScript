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
LinuxHardware.__index = LinuxHardware
LinuxHardware.className = 'LinuxHardware'
LinuxHardware.javaClassName = 'org.allbinary.logic.system.hardware.linux.LinuxHardware'
LinuxHardware.java_implements = ' HardwareInterface '
LinuxHardware.java_interfaces = ->
  return {HardwareInterface}
LinuxHardware._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.componentInterfaceVector_pLinuxHardware == nil
    self.componentInterfaceVector_pLinuxHardware = nil
  if self.videoInterfaceVector_pLinuxHardware == nil
    self.videoInterfaceVector_pLinuxHardware = nil
  if self.hardDriveControllerInterfaceVector_pLinuxHardware == nil
    self.hardDriveControllerInterfaceVector_pLinuxHardware = nil
  if self.cpuInterfaceVector_pLinuxHardware == nil
    self.cpuInterfaceVector_pLinuxHardware = nil
  if self.usbInterfaceVector_pLinuxHardware == nil
    self.usbInterfaceVector_pLinuxHardware = nil
  if self.ethernetInterfaceVector_pLinuxHardware == nil
    self.ethernetInterfaceVector_pLinuxHardware = nil
  if self.multimediaInterfaceVector_pLinuxHardware == nil
    self.multimediaInterfaceVector_pLinuxHardware = nil
  if self.fireWireInterfaceVector_pLinuxHardware == nil
    self.fireWireInterfaceVector_pLinuxHardware = nil
  if self.bridgeInterfaceVector_pLinuxHardware == nil
    self.bridgeInterfaceVector_pLinuxHardware = nil
  if self.hardDriveInterfaceVector_pLinuxHardware == nil
    self.hardDriveInterfaceVector_pLinuxHardware = nil
  if self.macInterfaceVector_pLinuxHardware == nil
    self.macInterfaceVector_pLinuxHardware = nil
  if self.monitorInterfaceVector_pLinuxHardware == nil
    self.monitorInterfaceVector_pLinuxHardware = nil
  self.NAME_pLinuxHardware = 'Linux Hardware Profile'
  self.MINHARDWARE_pLinuxHardware = 5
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
  if self.componentInterfaceVector_pLinuxHardware\size() < self.MINHARDWARE_pLinuxHardware
    error(require('java.lang.Exception').new('Not Enough Data For A Valid License On Linux'), 0)
  cpu = Cpu.new()
  if not rawequal(cpu, nil)
    self.cpuInterfaceVector_pLinuxHardware\add(cpu)
    self.componentInterfaceVector_pLinuxHardware\add(cpu)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().OS)
    self.logUtil\putF('Hardware Data: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(self)), self, self.commonStrings.CONSTRUCTOR)
  return self
LinuxHardware.init_j1 = (filePath) =>
  lineNumberReader = nil
  jm_fn_4 = ->
    self\init(lineNumberReader, filePath)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().OS)
        self.logUtil\put('Hardware Data: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(self)), self, self.commonStrings.CONSTRUCTOR, e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  return
LinuxHardware.init_j2 = (lineNumberReader, filePath) =>
  jm_fn_5 = ->
    self.componentInterfaceVector_pLinuxHardware = BasicArrayListD.new()
    self.videoInterfaceVector_pLinuxHardware = BasicArrayListD.new()
    self.hardDriveControllerInterfaceVector_pLinuxHardware = BasicArrayListD.new()
    self.cpuInterfaceVector_pLinuxHardware = BasicArrayListD.new()
    self.usbInterfaceVector_pLinuxHardware = BasicArrayListD.new()
    self.ethernetInterfaceVector_pLinuxHardware = BasicArrayListD.new()
    self.multimediaInterfaceVector_pLinuxHardware = BasicArrayListD.new()
    self.fireWireInterfaceVector_pLinuxHardware = BasicArrayListD.new()
    self.bridgeInterfaceVector_pLinuxHardware = BasicArrayListD.new()
    self.hardDriveInterfaceVector_pLinuxHardware = BasicArrayListD.new()
    self.macInterfaceVector_pLinuxHardware = BasicArrayListD.new()
    self.monitorInterfaceVector_pLinuxHardware = BasicArrayListD.new()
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
          self.logUtil\putF('Found Hardware Device: ' .. require('allbinary_java').to_string(self.componentInterfaceVector_pLinuxHardware\size()), self, self.commonStrings.CONSTRUCTOR)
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
        componentInterface = PCComponentFactory.getInstance()\getInstance(componentType, require('allbinary_java').to_string(componentData))
        if not rawequal(componentInterface, nil)
          self.componentInterfaceVector_pLinuxHardware\add(componentInterface)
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
  return self.multimediaInterfaceVector_pLinuxHardware\get(index)
LinuxHardware.getBridge = (index) =>
  return self.bridgeInterfaceVector_pLinuxHardware\get(index)
LinuxHardware.getCpu = (index) =>
  return self.cpuInterfaceVector_pLinuxHardware\get(index)
LinuxHardware.getEthernet = (index) =>
  return self.ethernetInterfaceVector_pLinuxHardware\get(index)
LinuxHardware.getFireWire = (index) =>
  return self.fireWireInterfaceVector_pLinuxHardware\get(index)
LinuxHardware.getHardDriveController = (index) =>
  return self.hardDriveControllerInterfaceVector_pLinuxHardware\get(index)
LinuxHardware.getHardDrive = (index) =>
  return self.hardDriveInterfaceVector_pLinuxHardware\get(index)
LinuxHardware.getMachineAccessControlAddress = (index) =>
  return self.macInterfaceVector_pLinuxHardware\get(index)
LinuxHardware.getMonitor = (index) =>
  return self.monitorInterfaceVector_pLinuxHardware\get(index)
LinuxHardware.getUsb = (index) =>
  return self.usbInterfaceVector_pLinuxHardware\get(index)
LinuxHardware.getVideo = (index) =>
  return self.videoInterfaceVector_pLinuxHardware\get(index)
LinuxHardware.getComponent = (index) =>
  return self.componentInterfaceVector_pLinuxHardware\get(index)
LinuxHardware.toString = =>
  hardwareBuffer = StringMaker.new()
  size = self.componentInterfaceVector_pLinuxHardware\size()
  for index = 0, size - 1
    componentInterface = self.componentInterfaceVector_pLinuxHardware\get(index)
    hardwareBuffer\append('Component ')
    hardwareBuffer\appendint(index)
    hardwareBuffer\append(': \n')
    hardwareBuffer\append(require('allbinary_java').to_string(componentInterface))
    hardwareBuffer\append(CommonSeps.getInstance().NEW_LINE)
  return require('allbinary_java').to_string(hardwareBuffer)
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

