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
-- package org.allbinary.log
FileLog = {}
package.loaded['org.allbinary.log.FileLog'] = FileLog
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
BufferedReader = java_lazy('java.io.BufferedReader')
BufferedWriter = java_lazy('java.io.BufferedWriter')
File = java_lazy('java.io.File')
FileReader = java_lazy('java.io.FileReader')
FileWriter = java_lazy('java.io.FileWriter')
RandomAccessFile = java_lazy('java.io.RandomAccessFile')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
LogFormatUtil = java_lazy('org.allbinary.logic.communication.log.LogFormatUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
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
FileLog.__index = FileLog
FileLog.className = 'FileLog'
FileLog.javaClassName = 'org.allbinary.log.FileLog'
FileLog._jinit = (self) ->
  return self
FileLog.new = (...) ->
  self = setmetatable({}, FileLog)
  FileLog._jinit(self, ...)
  return self
FileLog.createLogFile = ->
  jm_fn_3 = ->
    FileLog.logFile = File.new(FileLog.logPath, FileLog.fileName)
    if not (FileLog.firstTime)
      FileLog.fileOut = BufferedWriter.new(FileWriter.new(FileLog.logFile))
    else
      FileLog.firstTime = false
      raFile = RandomAccessFile.new(FileLog.logFile, 'rw')
      raFile\seek(raFile\length())
      FileLog.fileOut = BufferedWriter.new(FileWriter.new(raFile\getFD()))
    canWrite = FileLog.logFile\canWrite()
    do
      return '__jreturn', canWrite
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    print(require('allbinary_java').to_string('Error Creating Log: ') .. require('allbinary_java').to_string(e))
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
FileLog.createLogFileBackup = ->
  jm_fn_4 = ->
    stringMaker = StringMaker.new()
    FileLog.logFileBak = File.new(FileLog.logPath, tostring(stringMaker\append(FileLog.backupFileName)\append(CommonSeps.getInstance().PERIOD)\appendint(FileLog.backupIndex)))
    while FileLog.logFileBak\isFile()
      FileLog.backupIndex = FileLog.backupIndex + 1
      stringMaker\delete(0, stringMaker\length())
      FileLog.logFileBak = File.new(FileLog.logPath, tostring(stringMaker\append(FileLog.backupFileName)\append(CommonSeps.getInstance().PERIOD)\appendint(FileLog.backupIndex)))
    line = ''
    tmpOut = BufferedWriter.new(FileWriter.new(FileLog.logFileBak))
    tmpIn = BufferedReader.new(FileReader.new(FileLog.logFile))
    while tmpIn\ready()
      line = tmpIn\readLine()
      tmpOut\write(line, 0, #line)
      tmpOut\newLine()
    tmpOut\flush()
    tmpOut\close()
    tmpIn\close()
    FileLog.logFile\delete()
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    print(require('allbinary_java').to_string('Error Creating Backup: ') .. require('allbinary_java').to_string(e))
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
FileLog.put_j3_1 = (specialMessage, anyType, functionName) ->
  return FileLog.put(specialMessage, anyType, functionName, nil)
FileLog.put_j4_1 = (specialMessage, anyType, functionName, exception) ->
  jm_fn_5 = ->
    if rawequal(FileLog.firstTime, true)
      FileLog.createLogFileBackup()
      if rawequal(FileLog.createLogFile(), false)
        do
          return '__jreturn', tostring('Log File Creation Error')
    length = FileLog.logFile\length()
    if length > FileLog.logLength
      if (not (FileLog.createLogFileBackup())) or rawequal(FileLog.createLogFile(), false)
        do
          return '__jreturn', tostring('Couldn\'t Create a Backup file')
    className = tostring(FileLog.stringUtil.NULL_STRING)
    if rawequal(functionName, nil)
      functionName = tostring(FileLog.stringUtil.NULL_STRING)
    if rawequal(specialMessage, nil)
      specialMessage = tostring(FileLog.stringUtil.NULL_STRING)
    if not rawequal((getmetatable(anyType).javaClassName or getmetatable(anyType).className), nil)
      className = tostring((getmetatable(anyType).javaClassName or getmetatable(anyType).className))
    message = LogFormatUtil.getInstance()\get(className, functionName, specialMessage, exception)
    FileLog.fileOut\write(message, 0, #message)
    FileLog.fileOut\newLine()
    FileLog.fileOut\flush()
    do
      return '__jreturn', tostring(require('allbinary_java').to_string(FileLog.ORG_ALLBINARY) .. require('allbinary_java').to_string(message))
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    return tostring(require('allbinary_java').to_string('Error: ') .. require('allbinary_java').to_string(e))
  if try_ok and try_error == '__jreturn'
    return try_value
  return
FileLog.put_j3_2 = (specialMessage, className, functionName) ->
  return FileLog.put(specialMessage, className, functionName, nil)
FileLog.put_j4_2 = (specialMessage, className, functionName, exception) ->
  jm_fn_6 = ->
    if rawequal(FileLog.firstTime, true)
      FileLog.createLogFileBackup()
      if rawequal(FileLog.createLogFile(), false)
        do
          return '__jreturn', tostring('Log File Creation Error')
    length = FileLog.logFile\length()
    if length > FileLog.logLength
      if (not (FileLog.createLogFileBackup())) or rawequal(FileLog.createLogFile(), false)
        do
          return '__jreturn', tostring('Couldn\'t Create a Backup file')
    if rawequal(functionName, nil)
      functionName = tostring(FileLog.stringUtil.NULL_STRING)
    if rawequal(specialMessage, nil)
      specialMessage = tostring(FileLog.stringUtil.NULL_STRING)
    message = LogFormatUtil.getInstance()\get(className, functionName, specialMessage, exception)
    FileLog.fileOut\write(message, 0, #message)
    FileLog.fileOut\newLine()
    FileLog.fileOut\flush()
    do
      return '__jreturn', tostring(require('allbinary_java').to_string(FileLog.ORG_ALLBINARY) .. require('allbinary_java').to_string(message))
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    return tostring(require('allbinary_java').to_string('Error: ') .. require('allbinary_java').to_string(e))
  if try_ok and try_error == '__jreturn'
    return try_value
  return
FileLog.put = (...) ->
  count = select('#', ...)
  if count == 3
    return FileLog.put_j3(...)
  if count == 4
    return FileLog.put_j4(...)
  error('No method put takes ' .. count .. ' arguments')
  return
FileLog.put__jdispatcher = FileLog.put
FileLog.put_j3 = (...) ->
  java_a1, java_a2, java_a3 = ...
  if true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string') and (java_a3 == nil or type(java_a3) == 'string')
    return FileLog.put_j3_2(...)
  return FileLog.put_j3_1(...)
FileLog.put_j4 = (...) ->
  java_a1, java_a2, java_a3, java_a4 = ...
  if true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string') and (java_a3 == nil or type(java_a3) == 'string') and (java_a4 == nil or java_is(java_a4, 'Exception'))
    return FileLog.put_j4_2(...)
  return FileLog.put_j4_1(...)
FileLog.getFilePath = ->
  return FileLog.logPath + FileLog.fileName
FileLog.stringUtil = StringUtil.getInstance()
FileLog.logLength = 33000000
FileLog.logPath = 'g:\\log\\'
FileLog.extension = tostring('dat')
FileLog.fileName = tostring(require('allbinary_java').to_string('log.') .. require('allbinary_java').to_string(FileLog.extension))
FileLog.backupFileName = FileLog.fileName\concat('.bak')
FileLog.ORG_ALLBINARY = 'org.allbinary: '
FileLog.firstTime = true
FileLog.logFile = File.new(FileLog.logPath, FileLog.fileName)
FileLog.logFileBak = nil
FileLog.fileOut = nil
FileLog.backupIndex = 0
return FileLog

