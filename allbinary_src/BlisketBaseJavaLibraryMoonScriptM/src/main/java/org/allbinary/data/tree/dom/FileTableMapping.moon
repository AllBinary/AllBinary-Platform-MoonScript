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
-- package org.allbinary.data.tree.dom
FileTableMapping = {}
package.loaded['org.allbinary.data.tree.dom.FileTableMapping'] = FileTableMapping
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
HashMap = java_lazy('java.util.HashMap')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
TableMappingInterface = java_lazy('org.allbinary.data.tables.TableMappingInterface')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
FileData = java_lazy('org.allbinary.logic.io.file.FileData')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
PathUtil = java_lazy('org.allbinary.logic.io.path.PathUtil')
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
FileTableMapping.__index = FileTableMapping
FileTableMapping.className = 'FileTableMapping'
FileTableMapping.javaClassName = 'org.allbinary.data.tree.dom.FileTableMapping'
FileTableMapping.java_implements = ' TableMappingInterface '
FileTableMapping.java_interfaces = ->
  return {TableMappingInterface}
FileTableMapping._init_fields = =>
  if self.file == nil
    self.file = nil
  return
FileTableMapping._jinit = (self, file) ->
  FileTableMapping._init_fields(self)
  self.file = file
  return self
FileTableMapping.new = (...) ->
  self = setmetatable({}, FileTableMapping)
  FileTableMapping._jinit(self, ...)
  return self
FileTableMapping.getKey = =>
  return self.file\getPath()
FileTableMapping.toVector = =>
  filePropertyVector = BasicArrayListD.new()
  filePropertyVector\add(self.file\getAbsolutePath())
  filePropertyVector\add(self.file\getCanonicalPath())
  filePropertyVector\add(self.file\getName())
  filePropertyVector\add(self.file\getParent())
  filePropertyVector\add(self.file\getPath())
  return filePropertyVector
FileTableMapping.toHashMap = =>
  filePropertyHashMap = StdUtil.getInstance()\createHashMap()
  pathData = AbPathData.getInstance()
  pathUtil = PathUtil.getInstance()
  rootFileName = pathData\getNameFromPath(pathUtil\getWithoutExtension(self.file\getPath()))
  fileData = FileData.getInstance()
  filePropertyHashMap\put(fileData.ROOT_NAME, rootFileName)
  filePropertyHashMap\put(fileData.ISFILE, tostring(tostring(self.file\isFile())))
  filePropertyHashMap\put(fileData.ISDIRECTORY, tostring(tostring(self.file\isDirectory())))
  filePropertyHashMap\put(fileData.ISHIDDEN, tostring(tostring(self.file\isHidden())))
  filePropertyHashMap\put(fileData.ISABSOLUTE, tostring(tostring(self.file\isAbsolute())))
  filePropertyHashMap\put(fileData.ABSOLUTE_PATH, self.file\getAbsolutePath())
  filePropertyHashMap\put(fileData.CANONICAL_PATH, self.file\getCanonicalPath())
  filePropertyHashMap\put(fileData.NAME, self.file\getName())
  filePropertyHashMap\put(fileData.PARENT, self.file\getParent())
  filePropertyHashMap\put(fileData.PATH, self.file\getPath())
  return filePropertyHashMap
return FileTableMapping

