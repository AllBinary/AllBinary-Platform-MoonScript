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
-- package org.allbinary.logic.communication.log.config
LoggingInitInfo = {}
package.loaded['org.allbinary.logic.communication.log.config.LoggingInitInfo'] = LoggingInitInfo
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
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
PATH_GLOBALS = java_lazy('org.allbinary.globals.PATH_GLOBALS')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
AbFileLocalInputStream = java_lazy('org.allbinary.logic.io.AbFileLocalInputStream')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
LogConfig = java_lazy('org.allbinary.logic.communication.log.config.LogConfig')
LogConfigData = java_lazy('org.allbinary.logic.communication.log.config.LogConfigData')
LogConfigsData = java_lazy('org.allbinary.logic.communication.log.config.LogConfigsData')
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
LoggingInitInfo.__index = LoggingInitInfo
LoggingInitInfo.className = 'LoggingInitInfo'
LoggingInitInfo.javaClassName = 'org.allbinary.logic.communication.log.config.LoggingInitInfo'
LoggingInitInfo._jinit = (self) ->
  return self
LoggingInitInfo.new = (...) ->
  self = setmetatable({}, LoggingInitInfo)
  LoggingInitInfo._jinit(self, ...)
  return self
LoggingInitInfo.getDoc = ->
  path = URLGLOBALS.getWebappPath() + LoggingInitInfo.PACKAGE
  FILEABPATH = AbPath.new(path, LoggingInitInfo.INITFILENAME)
  file = AbFile.createAbFileFromAbPath(FILEABPATH)
  document = DomDocumentHelper.create(AbFileLocalInputStream.new(file))
  return document
LoggingInitInfo.write = ->
  jm_fn_4 = ->
    LoggingInitInfo.hasRead = false
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  return
LoggingInitInfo.read = ->
  jm_fn_5 = ->
    document = LoggingInitInfo.getDoc()
    logConfigsNodeList = document\getElementsByTagName(LogConfigsData.getInstance().NAME)
    logConfigsNode = logConfigsNodeList\item(0)
    logConfigNodeVector = DomSearchHelper.getAllNodes(LogConfigData.getInstance().NAME, logConfigsNode\getChildNodes())
    LoggingInitInfo.logConfigInfoList = BasicArrayListD.new()
    size = logConfigNodeVector\size()
    for i = 0, size - 1
      node = logConfigNodeVector\get(i)
      logConfigInfo = LogConfig.new(node)
      LoggingInitInfo.logConfigInfoList\add(logConfigInfo)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  return
LoggingInitInfo.setHasRead = (value) ->
  LoggingInitInfo.hasRead = value
  return
LoggingInitInfo.updateIfNeeded = ->
  if not (LoggingInitInfo.hasRead)
    LoggingInitInfo.read()
    LoggingInitInfo.hasRead = true
    if rawequal(LoggingInitInfo.logConfigInfoList, nil)
      error(require('java.lang.Exception').new('Read Failed'), 0)
  return
LoggingInitInfo.isValid = =>
  jm_fn_6 = ->
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
LoggingInitInfo.set = (logConfigInfoVector) ->
  LoggingInitInfo.logConfigInfoList = logConfigInfoVector
  return
LoggingInitInfo.get = ->
  LoggingInitInfo.updateIfNeeded()
  return LoggingInitInfo.logConfigInfoList
LoggingInitInfo.getTypeNameList = ->
  LoggingInitInfo.updateIfNeeded()
  allLogTypeVector = BasicArrayListD.new()
  size = LoggingInitInfo.logConfigInfoList\size()
  for index = 0, size - 1
    logConfigInfo = LoggingInitInfo.logConfigInfoList.objectArray[index + 1]
    logTypeVector = logConfigInfo\getTypeVector()
    if logConfigInfo\isEnabled()
      allLogTypeVector\addAllList(logTypeVector)
  return allLogTypeVector
LoggingInitInfo.getTypeList = ->
  LoggingInitInfo.updateIfNeeded()
  allLogTypeVector = BasicArrayListD.new()
  size = LoggingInitInfo.logConfigInfoList\size()
  for index = 0, size - 1
    logConfigInfo = LoggingInitInfo.logConfigInfoList.objectArray[index + 1]
    logTypeVector = logConfigInfo\getTypeVector()
    if logConfigInfo\isEnabled()
      allLogTypeVector\addAllList(logTypeVector)
  return allLogTypeVector
LoggingInitInfo.getNumberOfLogConfigs = =>
  return LoggingInitInfo.logConfigInfoList\size()
LoggingInitInfo.toString = =>
  jm_fn_7 = ->
    document = LoggingInitInfo.getDoc()
    do
      return '__jreturn', XmlDocumentHelper.toString(document)
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    return 'Error'
  if try_ok and try_error == '__jreturn'
    return try_value
  return
LoggingInitInfo.__tostring = (self) ->
  return self\toString()
LoggingInitInfo.INITFILENAME = 'logConfig.xml'
LoggingInitInfo.PACKAGE = PATH_GLOBALS.getInstance().INIT_PATH
LoggingInitInfo.logConfigInfoList = nil
LoggingInitInfo.hasRead = false
return LoggingInitInfo

