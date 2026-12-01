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
-- package org.allbinary.logic.io
CloudStreamUtil = {}
package.loaded['org.allbinary.logic.io.CloudStreamUtil'] = CloudStreamUtil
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
InputStream = java_lazy('java.io.InputStream')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
CloudStreamUtil.__index = CloudStreamUtil
CloudStreamUtil.className = 'CloudStreamUtil'
CloudStreamUtil.javaClassName = 'org.allbinary.logic.io.CloudStreamUtil'
CloudStreamUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
CloudStreamUtil._jinit = (self) ->
  CloudStreamUtil._init_fields(self)
  return self
CloudStreamUtil.new = ->
  return CloudStreamUtil._jinit(setmetatable({}, CloudStreamUtil))
CloudStreamUtil.getInstance = ->
  return CloudStreamUtil.instance_f
CloudStreamUtil.getFile = (file) =>
  inputStream = AbFileInputStream.createFromAbFile(file)
  available = inputStream\available()
  if available > 0
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(require('allbinary_java').to_string('Cloud File Bytes: ') .. require('allbinary_java').to_string(available), self, 'processRequest()')
  return inputStream
CloudStreamUtil.getFileAnyWhere = (file) =>
  inputStream = AbFileLocalInputStream.new(file)
  available = inputStream\available()
  if available > 0
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(require('allbinary_java').to_string('Local File Bytes: ') .. require('allbinary_java').to_string(available), self, 'processRequest()')
  else
    inputStream = AbFileInputStream.createFromAbFile(file)
    available = inputStream\available()
    if available > 0
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
        self.logUtil\putF(require('allbinary_java').to_string('Cloud File Bytes: ') .. require('allbinary_java').to_string(available), self, 'processRequest()')
  return inputStream
CloudStreamUtil.getFileLocal = (file) =>
  inputStream = AbFileLocalInputStream.new(file)
  available = inputStream\available()
  if available > 0
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(require('allbinary_java').to_string('Local File Bytes: ') .. require('allbinary_java').to_string(available), self, 'processRequest()')
  return inputStream
CloudStreamUtil.instance_f = CloudStreamUtil.new()
return CloudStreamUtil

