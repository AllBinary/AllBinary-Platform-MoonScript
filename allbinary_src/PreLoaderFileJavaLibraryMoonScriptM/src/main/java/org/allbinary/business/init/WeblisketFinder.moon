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
-- package org.allbinary.business.init
WeblisketFinder = {}
package.loaded['org.allbinary.business.init.WeblisketFinder'] = WeblisketFinder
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
SubDirectory = java_lazy('org.allbinary.logic.io.file.directory.SubDirectory')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
WeblisketFinder.__index = WeblisketFinder
WeblisketFinder.className = 'WeblisketFinder'
WeblisketFinder.javaClassName = 'org.allbinary.business.init.WeblisketFinder'
WeblisketFinder._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.subDirectory = SubDirectory.getInstance()
  return
WeblisketFinder.getInstance = ->
  return WeblisketFinder.instance_f
WeblisketFinder._jinit = (self) ->
  WeblisketFinder._init_fields(self)
  return self
WeblisketFinder.new = (...) ->
  self = setmetatable({}, WeblisketFinder)
  WeblisketFinder._jinit(self, ...)
  return self
WeblisketFinder.findAll = (path) =>
  jm_fn_3 = ->
    self.logUtil\putF(self.commonStrings.START, self, 'findAll')
    do
      return '__jreturn', self.subDirectory\search(WeblisketFinder.KEY, AbFile.createAbFile(path))
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'findAll', e)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'findAll', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
WeblisketFinder.getInstallationPath = (file) =>
  jm_fn_4 = ->
    filePath = file\getPath()
    end_ = ((string.find(filePath, WeblisketFinder.KEY, 1, true) or 0) - 1)
    if end_ < 0
      do
        return '__jreturn', nil
    do
      return '__jreturn', string.sub(filePath, (0) + 1, end_)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'getInstallationPath', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
WeblisketFinder.main = (args) ->
  stringUtil = StringUtil.getInstance()
  vector = WeblisketFinder.getInstance()\findAll(stringUtil.EMPTY_STRING)
  print(vector\size())
  return
WeblisketFinder.instance_f = WeblisketFinder.new()
WeblisketFinder.KEY = 'installerdata.dat'
return WeblisketFinder

