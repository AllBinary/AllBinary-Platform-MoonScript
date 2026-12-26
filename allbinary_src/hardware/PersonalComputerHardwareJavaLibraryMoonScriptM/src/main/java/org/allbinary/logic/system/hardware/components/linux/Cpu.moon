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
-- package org.allbinary.logic.system.hardware.components.linux
Cpu = {}
package.loaded['org.allbinary.logic.system.hardware.components.linux.Cpu'] = Cpu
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
HashMap = java_lazy('java.util.HashMap')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
FilePathData = java_lazy('org.allbinary.logic.io.file.FilePathData')
SubDirectory = java_lazy('org.allbinary.logic.io.file.directory.SubDirectory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CpuInterface = java_lazy('org.allbinary.logic.system.hardware.components.interfaces.CpuInterface')
HardwareComponentInterface = java_lazy('org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
CpuInfo = java_lazy('org.allbinary.logic.system.hardware.components.linux.CpuInfo')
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
Cpu.__index = Cpu
Cpu.className = 'Cpu'
Cpu.javaClassName = 'org.allbinary.logic.system.hardware.components.linux.Cpu'
Cpu.java_implements = ' CpuInterface HardwareComponentInterface '
Cpu.java_interfaces = ->
  return {CpuInterface, HardwareComponentInterface}
Cpu._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.CPUFILE_pCpu = '/proc/cpuinfo'
  if self.cpuHashMap_pCpu == nil
    self.cpuHashMap_pCpu = nil
  return
Cpu._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return Cpu._new1(self, ...)
  elseif count == 0
    return Cpu._new0(self, ...)
  error('No constructor of Cpu takes ' .. count .. ' arguments')
  return
Cpu.new = (...) ->
  self = setmetatable({}, Cpu)
  Cpu._jinit(self, ...)
  return self
Cpu._new1 = (self, filePath) ->
  Cpu._init_fields(self)
  self\init(filePath)
  return self
Cpu._new0 = (self) ->
  Cpu._init_fields(self)
  self\init(self.CPUFILE_pCpu)
  return self
Cpu.init_j1 = (filePath) =>
  lineNumberReader = nil
  jm_fn_3 = ->
    self\init(lineNumberReader, filePath)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().OS)
        self.logUtil\put(require('allbinary_java').to_string(StringMaker.new()\append('Cpu Data: ')\append(require('allbinary_java').to_string(self))), self, self.commonStrings.CONSTRUCTOR, e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  return
Cpu.init_j2 = (lineNumberReader, filePath) =>
  jm_fn_4 = ->
    fileReader = FileReader.new(filePath)
    lineNumberReader = LineNumberReader.new(fileReader)
    self.cpuHashMap_pCpu = StdUtil.getInstance()\createHashMap()
    if rawequal(lineNumberReader, nil)
      fileVector = SubDirectory.getInstance()\search(filePath, AbFile.createAbFile(FilePathData.getInstance().PATH_START))
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().OS)
        self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Cpu File BasicArrayList Size: ')\appendint(fileVector\size())), self, self.commonStrings.CONSTRUCTOR)
      if not (fileVector\isEmpty())
        file = fileVector\get(0)
        lineNumberReader = LineNumberReader.new(FileReader.new(file\getPath()))
    if not rawequal(lineNumberReader, nil)
      nextLine = lineNumberReader\readLine()
      while not rawequal(nextLine, nil)
        index = ((string.find(nextLine, ':', 1, true) or 0) - 1)
        if index >= 0
          key = string.sub(nextLine, (0) + 1, index)
          valueIndex = (((index + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          value = string.sub(nextLine, (valueIndex) + 1, #nextLine)
          if ((string.find(key, require('allbinary_java').to_string(CpuInfo.PROCESSOR), 1, true) or 0) - 1) >= 0
            self.cpuHashMap_pCpu\put(CpuInfo.PROCESSOR, value)
          if ((string.find(key, require('allbinary_java').to_string(CpuInfo.VENDORID), 1, true) or 0) - 1) >= 0
            self.cpuHashMap_pCpu\put(CpuInfo.VENDORID, value)
          if ((string.find(key, require('allbinary_java').to_string(CpuInfo.CPUFAMILY), 1, true) or 0) - 1) >= 0
            self.cpuHashMap_pCpu\put(CpuInfo.CPUFAMILY, value)
          if ((string.find(key, require('allbinary_java').to_string(CpuInfo.MODEL), 1, true) or 0) - 1) >= 0
            self.cpuHashMap_pCpu\put(CpuInfo.MODEL, value)
          if ((string.find(key, require('allbinary_java').to_string(CpuInfo.MODELNAME), 1, true) or 0) - 1) >= 0
            self.cpuHashMap_pCpu\put(CpuInfo.MODELNAME, value)
          if ((string.find(key, require('allbinary_java').to_string(CpuInfo.STEPPING), 1, true) or 0) - 1) >= 0
            self.cpuHashMap_pCpu\put(CpuInfo.STEPPING, value)
          if ((string.find(key, require('allbinary_java').to_string(CpuInfo.CPUMHZ), 1, true) or 0) - 1) >= 0
            self.cpuHashMap_pCpu\put(CpuInfo.CPUMHZ, value)
          if ((string.find(key, require('allbinary_java').to_string(CpuInfo.CACHESIZE), 1, true) or 0) - 1) >= 0
            self.cpuHashMap_pCpu\put(CpuInfo.CACHESIZE, value)
        nextLine = lineNumberReader\readLine()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  do
    if not rawequal(lineNumberReader, nil)
      lineNumberReader\close()
  if not try_ok
    error(try_error, 0)
  return
Cpu.init = (...) =>
  count = select('#', ...)
  if count == 1
    return self\init_j1(...)
  if count == 2
    return self\init_j2(...)
  error('No method init takes ' .. count .. ' arguments')
  return
Cpu.init__jdispatcher = Cpu.init
Cpu.getProcessor = =>
  return self.cpuHashMap_pCpu\get(CpuInfo.PROCESSOR)
Cpu.getVendorId = =>
  return self.cpuHashMap_pCpu\get(CpuInfo.VENDORID)
Cpu.getCpuFamily = =>
  return self.cpuHashMap_pCpu\get(CpuInfo.CPUFAMILY)
Cpu.getModel = =>
  return self.cpuHashMap_pCpu\get(CpuInfo.MODEL)
Cpu.getModelName = =>
  return self.cpuHashMap_pCpu\get(CpuInfo.MODELNAME)
Cpu.getStepping = =>
  return self.cpuHashMap_pCpu\get(CpuInfo.STEPPING)
Cpu.getCpuSpeed = =>
  return self.cpuHashMap_pCpu\get(CpuInfo.CPUMHZ)
Cpu.getCacheSize = =>
  return self.cpuHashMap_pCpu\get(CpuInfo.CACHESIZE)
Cpu.compareTo_j1_1 = (cpuInterface) =>
  return true
Cpu.compareTo_j1_2 = (componentInterface) =>
  return true
Cpu.compareTo = (...) =>
  count = select('#', ...)
  if count == 1
    return self\compareTo_j1(...)
  error('No method compareTo takes ' .. count .. ' arguments')
  return
Cpu.compareTo__jdispatcher = Cpu.compareTo
Cpu.compareTo_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'CpuInterface'))
    return Cpu.compareTo_j1_1(self, ...)
  return Cpu.compareTo_j1_2(self, ...)
Cpu.toString = =>
  commonLabels = CommonLabels.getInstance()
  commonSeps = CommonSeps.getInstance()
  stringMaker = StringMaker.new()
  stringMaker\append(require('allbinary_java').to_string(CpuInfo.PROCESSOR))\append(commonLabels.COLON_SEP)\append(self\getProcessor())
  stringMaker\append(commonSeps.NEW_LINE)
  stringMaker\append(require('allbinary_java').to_string(CpuInfo.VENDORID))\append(commonLabels.COLON_SEP)\append(self\getVendorId())
  stringMaker\append(commonSeps.NEW_LINE)
  stringMaker\append(require('allbinary_java').to_string(CpuInfo.CPUFAMILY))\append(commonLabels.COLON_SEP)\append(self\getCpuFamily())
  stringMaker\append(commonSeps.NEW_LINE)
  stringMaker\append(require('allbinary_java').to_string(CpuInfo.MODEL))\append(commonLabels.COLON_SEP)\append(self\getModel())
  stringMaker\append(commonSeps.NEW_LINE)
  stringMaker\append(require('allbinary_java').to_string(CpuInfo.MODELNAME))\append(commonLabels.COLON_SEP)\append(self\getModelName())
  stringMaker\append(commonSeps.NEW_LINE)
  stringMaker\append(require('allbinary_java').to_string(CpuInfo.STEPPING))\append(commonLabels.COLON_SEP)\append(self\getStepping())
  stringMaker\append(commonSeps.NEW_LINE)
  stringMaker\append(require('allbinary_java').to_string(CpuInfo.CPUMHZ))\append(commonLabels.COLON_SEP)\append(self\getCpuSpeed())
  stringMaker\append(commonSeps.NEW_LINE)
  stringMaker\append(require('allbinary_java').to_string(CpuInfo.CACHESIZE))\append(commonLabels.COLON_SEP)\append(self\getCacheSize())
  return require('allbinary_java').to_string(stringMaker)
Cpu.__tostring = (self) ->
  return self\toString()
return Cpu

