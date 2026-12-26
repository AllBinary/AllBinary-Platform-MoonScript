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
-- package org.allbinary.logic.system.hardware.android
AndroidHardware = {}
package.loaded['org.allbinary.logic.system.hardware.android.AndroidHardware'] = AndroidHardware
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
Closeable = java_lazy('java.io.Closeable')
FileReader = java_lazy('java.io.FileReader')
LineNumberReader = java_lazy('java.io.LineNumberReader')
NullCloseable = java_lazy('org.allbinary.logic.io.NullCloseable')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
HardwareInterface = java_lazy('org.allbinary.logic.system.hardware.HardwareInterface')
UnknownHardware = java_lazy('org.allbinary.logic.system.hardware.components.android.UnknownHardware')
HardwareComponentInterface = java_lazy('org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
AndroidHardware.__index = AndroidHardware
AndroidHardware.className = 'AndroidHardware'
AndroidHardware.javaClassName = 'org.allbinary.logic.system.hardware.android.AndroidHardware'
AndroidHardware.java_implements = ' HardwareInterface '
AndroidHardware.java_interfaces = ->
  return {HardwareInterface}
AndroidHardware._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pAndroidHardware = CommonStrings.getInstance()
  self.componentInterfaceVector_pAndroidHardware = BasicArrayListD.new()
  self.PROC_BUS_INPUT_DIRECTORY_pAndroidHardware = '/proc/bus/input/'
  self.DEVICES_pAndroidHardware = require('allbinary_java').to_string(self.PROC_BUS_INPUT_DIRECTORY_pAndroidHardware) .. 'devices/'
  self.MINHARDWARE_pAndroidHardware = 3
  return
AndroidHardware._jinit = (self) ->
  AndroidHardware._init_fields(self)
  self\init(self.DEVICES_pAndroidHardware)
  size = self.componentInterfaceVector_pAndroidHardware\size()
  if size < self.MINHARDWARE_pAndroidHardware
    error(require('java.lang.Exception').new('Not Enough Data For A Valid License On Linux'), 0)
  return self
AndroidHardware.new = (...) ->
  self = setmetatable({}, AndroidHardware)
  AndroidHardware._jinit(self, ...)
  return self
AndroidHardware.init = (filePath) =>
  lineNumberReader = NullCloseable.NULL_CLOSEABLE
  jm_fn_4 = ->
    lineNumberReader = self\get(filePath)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      jm_fn_5 = (e) ->
        self.logUtil\put('Hardware Data: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(self)), self, self.commonStrings_pAndroidHardware.INIT, e)
        error(e, 0)
        return
      try_ok, try_error, try_value = pcall(jm_fn_5, try_error)
  do
    if not rawequal(lineNumberReader, nil)
      lineNumberReader\close()
  if not try_ok
    error(try_error, 0)
  return
AndroidHardware.get = (filePath) =>
  self.componentInterfaceVector_pAndroidHardware = BasicArrayListD.new()
  pciFile = FileReader.new(filePath)
  lineNumberReader = LineNumberReader.new(pciFile)
  self.logUtil\putF('File Found', self, self.commonStrings_pAndroidHardware.CONSTRUCTOR)
  nextLine = lineNumberReader\readLine()
  while not rawequal(nextLine, nil)
    nextLine = lineNumberReader\readLine()
    if not rawequal(nextLine, nil)
      self.componentInterfaceVector_pAndroidHardware\add(UnknownHardware.new(nextLine))
  return lineNumberReader
AndroidHardware.getComponent = (index) =>
  return self.componentInterfaceVector_pAndroidHardware\get(index)
AndroidHardware.toString = =>
  stringBuilder = StringMaker.new()
  size = self.componentInterfaceVector_pAndroidHardware\size()
  for index = 0, size - 1
    componentInterface = self.componentInterfaceVector_pAndroidHardware\get(index)
    stringBuilder\append(require('allbinary_java').to_string(componentInterface))
    stringBuilder\append(CommonSeps.getInstance().NEW_LINE)
  return require('allbinary_java').to_string(stringBuilder)
AndroidHardware.__tostring = (self) ->
  return self\toString()
AndroidHardware.compareTo = (hardwareInterface) =>
  return true
AndroidHardware.difference = (hardwareInterface) =>
  return StdUtil.getInstance().NULL_TABLE
return AndroidHardware

