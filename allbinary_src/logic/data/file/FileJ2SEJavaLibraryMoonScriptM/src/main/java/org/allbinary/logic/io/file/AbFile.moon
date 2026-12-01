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
-- package org.allbinary.logic.io.file
AbFile = {}
package.loaded['org.allbinary.logic.io.file.AbFile'] = AbFile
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
File = java_lazy('java.io.File')
FileFilter = java_lazy('java.io.FileFilter')
FilenameFilter = java_lazy('java.io.FilenameFilter')
IOException = java_lazy('java.io.IOException')
URI = java_lazy('java.net.URI')
TsUtil = java_lazy('org.allbinary.TsUtil')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AbFileInterface = require('org.allbinary.logic.io.file.AbFileInterface')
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
AbFile.__index = AbFile
AbFile.className = 'AbFile'
AbFile.javaClassName = 'org.allbinary.logic.io.file.AbFile'
AbFile.java_implements = ' AbFileInterface '
AbFile.java_interfaces = ->
  return {AbFileInterface}
AbFile._init_fields = =>
  if self.file == nil
    self.file = nil
  return
AbFile.createAbFileWithChild = (file, childPathName) ->
  return AbFile.new(File.new(file\getFile(), childPathName))
AbFile.createAbFile = (filePath) ->
  return AbFile.new(File.new(AbPath.new(filePath, StringUtil.getInstance().EMPTY_STRING)\toFileSystemString()))
AbFile.createAbFilePathAndName = (filePath, fileName) ->
  return AbFile.new(File.new(AbPath.new(filePath, StringUtil.getInstance().EMPTY_STRING)\toFileSystemString(), fileName))
AbFile.createAbFileFromAbPath = (abPath) ->
  return AbFile.new(File.new(abPath\toFileSystemString()))
AbFile.createAbFileFromRawPath = (filePath) ->
  return AbFile.new(File.new(filePath))
AbFile._jinit = (self, file) ->
  AbFile._init_fields(self)
  self.file = file
  return self
AbFile.new = (...) ->
  self = setmetatable({}, AbFile)
  AbFile._jinit(self, ...)
  return self
AbFile.getFile = =>
  return self.file
AbFile.getName = =>
  return self.file\getName()
AbFile.getParent = =>
  return self.file\getParent()
AbFile.getParentFile = =>
  return self.file\getParentFile()
AbFile.getPath = =>
  return self.file\getPath()
AbFile.isAbsolute = =>
  return self.file\isAbsolute()
AbFile.getAbsolutePath = =>
  return self.file\getAbsolutePath()
AbFile.getAbsoluteFile = =>
  return self.file\getAbsoluteFile()
AbFile.getCanonicalPath = =>
  return self.file\getCanonicalPath()
AbFile.getCanonicalFile = =>
  return self.file\getCanonicalFile()
AbFile.toURI = =>
  return self.file\toURI()
AbFile.canRead = =>
  return self.file\canRead()
AbFile.canWrite = =>
  return self.file\canWrite()
AbFile.exists = =>
  return self.file\exists()
AbFile.isDirectory = =>
  return self.file\isDirectory()
AbFile.isFile = =>
  return self.file\isFile()
AbFile.isHidden = =>
  return self.file\isHidden()
AbFile.lastModified = =>
  return self.file\lastModified()
AbFile.length = =>
  return self.file\length()
AbFile.createNewFile = =>
  return self.file\createNewFile()
AbFile.delete = =>
  return self.file\delete()
AbFile.deleteOnExit = =>
  self.file\deleteOnExit()
  return
AbFile.list = =>
  return self.file\list()
AbFile.listWithFilter = (filter) =>
  return self.file\list(filter)
AbFile.listFiles = =>
  return self.file\listFiles()
AbFile.listFilesFileNameFilter = (filter) =>
  return self.file\listFiles(filter)
AbFile.listFilesFileFilter = (filter) =>
  return self.file\listFiles(filter)
AbFile.mkdir = =>
  return self.file\mkdir()
AbFile.mkdirs = =>
  return self.file\mkdirs()
AbFile.renameTo = (dest) =>
  return self.file\renameTo(dest\getFile())
AbFile.setLastModified = (time) =>
  return self.file\setLastModified(time)
AbFile.setReadOnly = =>
  return self.file\setReadOnly()
AbFile.setWritable_j2 = (writable, ownerOnly) =>
  return self.file\setExecutable(writable, ownerOnly)
AbFile.setWritable_j1 = (writable) =>
  return self.file\setWritable(writable)
AbFile.setWritable = (...) =>
  count = select('#', ...)
  if count == 2
    return self\setWritable_j2(...)
  if count == 1
    return self\setWritable_j1(...)
  error('No method setWritable takes ' .. count .. ' arguments')
  return
AbFile.setWritable__jdispatcher = AbFile.setWritable
AbFile.setReadable_j2 = (readable, ownerOnly) =>
  return self.file\setReadable(readable, ownerOnly)
AbFile.setReadable_j1 = (readable) =>
  return self.file\setReadable(readable)
AbFile.setReadable = (...) =>
  count = select('#', ...)
  if count == 2
    return self\setReadable_j2(...)
  if count == 1
    return self\setReadable_j1(...)
  error('No method setReadable takes ' .. count .. ' arguments')
  return
AbFile.setReadable__jdispatcher = AbFile.setReadable
AbFile.setExecutable_j2 = (executable, ownerOnly) =>
  return self.file\setExecutable(executable, ownerOnly)
AbFile.setExecutable_j1 = (executable) =>
  return self.file\setExecutable(executable)
AbFile.setExecutable = (...) =>
  count = select('#', ...)
  if count == 2
    return self\setExecutable_j2(...)
  if count == 1
    return self\setExecutable_j1(...)
  error('No method setExecutable takes ' .. count .. ' arguments')
  return
AbFile.setExecutable__jdispatcher = AbFile.setExecutable
AbFile.canExecute = =>
  return self.file\canExecute()
AbFile.getTotalSpace = =>
  return self.file\getTotalSpace()
AbFile.getFreeSpace = =>
  return self.file\getFreeSpace()
AbFile.getUsableSpace = =>
  return self.file\getUsableSpace()
AbFile.compareTo = (pathname) =>
  return self.file\compareTo(pathname)
AbFile.equals = (obj) =>
  return TsUtil.getInstance()\equalsNotstring(self.file, obj)
AbFile.__eq = (self, other) ->
  return self\equals(other)
AbFile.hashCode = =>
  return require('allbinary_java').hash_code(self.file)
AbFile.toString = =>
  return tostring(self.file)
AbFile.__tostring = (self) ->
  return self\toString()
AbFile.NULL_FILE = AbFile.createAbFileFromRawPath(StringUtil.getInstance().EMPTY_STRING)
return AbFile

