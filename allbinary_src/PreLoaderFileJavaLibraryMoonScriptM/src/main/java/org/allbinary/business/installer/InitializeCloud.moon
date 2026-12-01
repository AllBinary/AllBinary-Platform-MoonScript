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
-- package org.allbinary.business.installer
InitializeCloud = {}
package.loaded['org.allbinary.business.installer.InitializeCloud'] = InitializeCloud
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
PATH_GLOBALS = java_lazy('org.allbinary.globals.PATH_GLOBALS')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbIOSystem = java_lazy('org.allbinary.logic.io.AbIOSystem')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
FileUtil = java_lazy('org.allbinary.logic.io.file.FileUtil')
Directory = java_lazy('org.allbinary.logic.io.file.directory.Directory')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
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
InitializeCloud.__index = InitializeCloud
InitializeCloud.className = 'InitializeCloud'
InitializeCloud.javaClassName = 'org.allbinary.business.installer.InitializeCloud'
InitializeCloud._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
InitializeCloud._jinit = (self) ->
  InitializeCloud._init_fields(self)
  return self
InitializeCloud.new = (...) ->
  self = setmetatable({}, InitializeCloud)
  InitializeCloud._jinit(self, ...)
  return self
InitializeCloud.initialize = (cloud, overwriteNewer, overwriteAll, current, total) =>
  jm_fn_3 = ->
    if AbIOSystem.getInstance()\isType('com.vobject.appengine.java.io')
      stringBuffer = StringMaker.new()
      stringBuffer\append(URLGLOBALS.getWebappPath())
      stringBuffer\append(cloud)
      stringBuffer\append(PATH_GLOBALS.getInstance().DATA_PATH)
      path = AbPath.new(tostring(stringBuffer), StringUtil.getInstance().EMPTY_STRING)
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append(URLGLOBALS.getWebappPath())
      realPath = AbPath.new(tostring(stringBuffer), StringUtil.getInstance().EMPTY_STRING)
      file = AbFile.createAbFileFromAbPath(path)
      fileBasicArrayList = Directory.getInstance()\search(file, true)
      size = fileBasicArrayList\size()
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append('Searched: ')
      stringBuffer\append(path\toFileSystemString())
      stringBuffer\append(' BasicArrayList: ')
      stringBuffer\appendint(size)
      portion = java_idiv(size, total) + 1
      start = portion * current
      end_ = start + portion
      if end_ > size
        end_ = size
      stringBuffer\append(' Section: ')
      stringBuffer\appendint(start)
      stringBuffer\append(' - ')
      stringBuffer\appendint(end_)
      self.logUtil\putF(tostring(stringBuffer), self, 'initialize()')
      nextFile = nil
      for index = start, end_ - 1
        nextFile = fileBasicArrayList\get(index)
        if nextFile\isDirectory()
          nil
        else
          FileUtil.getInstance()\copyToCloud(nextFile, path, realPath, cloud, overwriteNewer, overwriteAll)
      self.logUtil\putF('Copied Files To Cloud', self, 'initialize()')
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put('Unable to copy installer files into cloud', self, 'initialize()', e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitializeCloud.CLOUD = 'cloud/'
InitializeCloud.CLOUD_UPDATE = 'cloudupdate/'
return InitializeCloud

