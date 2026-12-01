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
AndroidHardware.__index = AndroidHardware
AndroidHardware.className = 'AndroidHardware'
AndroidHardware.javaClassName = 'org.allbinary.logic.system.hardware.android.AndroidHardware'
AndroidHardware.java_implements = ' HardwareInterface '
AndroidHardware.java_interfaces = ->
  return {HardwareInterface}
AndroidHardware._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.componentInterfaceVector = BasicArrayListD.new()
  self.PROC_BUS_INPUT_DIRECTORY = '/proc/bus/input/'
  self.DEVICES = require('allbinary_java').to_string(self.PROC_BUS_INPUT_DIRECTORY) .. require('allbinary_java').to_string('devices/')
  self.MINHARDWARE = 3
  return
AndroidHardware._jinit = (self) ->
  AndroidHardware._init_fields(self)
  self\init(self.DEVICES)
  size = self.componentInterfaceVector\size()
  if size < self.MINHARDWARE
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
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(require('allbinary_java').to_string('Hardware Data: ') .. require('allbinary_java').to_string(tostring(self)), self, self.commonStrings.INIT, e)
    error(e, 0)
  do
    if not rawequal(lineNumberReader, nil)
      lineNumberReader\close()
  return
AndroidHardware.get = (filePath) =>
  self.componentInterfaceVector = BasicArrayListD.new()
  pciFile = FileReader.new(filePath)
  lineNumberReader = LineNumberReader.new(pciFile)
  self.logUtil\putF('File Found', self, self.commonStrings.CONSTRUCTOR)
  nextLine = lineNumberReader\readLine()
  while not rawequal(nextLine, nil)
    nextLine = lineNumberReader\readLine()
    self.componentInterfaceVector\add(UnknownHardware.new(nextLine))
  return lineNumberReader
AndroidHardware.getComponent = (index) =>
  return self.componentInterfaceVector\get(index)
AndroidHardware.toString = =>
  stringBuilder = StringMaker.new()
  size = self.componentInterfaceVector\size()
  for index = 0, size - 1
    componentInterface = self.componentInterfaceVector\get(index)
    stringBuilder\append(tostring(componentInterface))
    stringBuilder\append(CommonSeps.getInstance().NEW_LINE)
  return tostring(stringBuilder)
AndroidHardware.__tostring = (self) ->
  return self\toString()
AndroidHardware.compareTo = (hardwareInterface) =>
  return true
AndroidHardware.difference = (hardwareInterface) =>
  return StdUtil.getInstance().NULL_TABLE
return AndroidHardware

