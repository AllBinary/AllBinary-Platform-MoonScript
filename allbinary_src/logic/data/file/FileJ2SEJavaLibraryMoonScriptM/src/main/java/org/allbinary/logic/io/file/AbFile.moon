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
AbFile.__index = AbFile
AbFile.className = 'AbFile'
AbFile.javaClassName = 'org.allbinary.logic.io.file.AbFile'
AbFile.java_implements = ' AbFileInterface '
AbFile.java_interfaces = ->
  return {AbFileInterface}
AbFile._init_fields = =>
  if self.file_pAbFile == nil
    self.file_pAbFile = nil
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
  self.file_pAbFile = file
  return self
AbFile.new = (...) ->
  self = setmetatable({}, AbFile)
  AbFile._jinit(self, ...)
  return self
AbFile.getFile = =>
  return self.file_pAbFile
AbFile.getName = =>
  return self.file_pAbFile\getName()
AbFile.getParent = =>
  return self.file_pAbFile\getParent()
AbFile.getParentFile = =>
  return self.file_pAbFile\getParentFile()
AbFile.getPath = =>
  return self.file_pAbFile\getPath()
AbFile.isAbsolute = =>
  return self.file_pAbFile\isAbsolute()
AbFile.getAbsolutePath = =>
  return self.file_pAbFile\getAbsolutePath()
AbFile.getAbsoluteFile = =>
  return self.file_pAbFile\getAbsoluteFile()
AbFile.getCanonicalPath = =>
  return self.file_pAbFile\getCanonicalPath()
AbFile.getCanonicalFile = =>
  return self.file_pAbFile\getCanonicalFile()
AbFile.toURI = =>
  return self.file_pAbFile\toURI()
AbFile.canRead = =>
  return self.file_pAbFile\canRead()
AbFile.canWrite = =>
  return self.file_pAbFile\canWrite()
AbFile.exists = =>
  return self.file_pAbFile\exists()
AbFile.isDirectory = =>
  return self.file_pAbFile\isDirectory()
AbFile.isFile = =>
  return self.file_pAbFile\isFile()
AbFile.isHidden = =>
  return self.file_pAbFile\isHidden()
AbFile.lastModified = =>
  return self.file_pAbFile\lastModified()
AbFile.length = =>
  return self.file_pAbFile\length()
AbFile.createNewFile = =>
  return self.file_pAbFile\createNewFile()
AbFile.delete = =>
  return self.file_pAbFile\delete()
AbFile.deleteOnExit = =>
  self.file_pAbFile\deleteOnExit()
  return
AbFile.list = =>
  return self.file_pAbFile\list()
AbFile.listWithFilter = (filter) =>
  return self.file_pAbFile\list(filter)
AbFile.listFiles = =>
  return self.file_pAbFile\listFiles()
AbFile.listFilesFileNameFilter = (filter) =>
  return self.file_pAbFile\listFiles(filter)
AbFile.listFilesFileFilter = (filter) =>
  return self.file_pAbFile\listFiles(filter)
AbFile.mkdir = =>
  return self.file_pAbFile\mkdir()
AbFile.mkdirs = =>
  return self.file_pAbFile\mkdirs()
AbFile.renameTo = (dest) =>
  return self.file_pAbFile\renameTo(dest\getFile())
AbFile.setLastModified = (time) =>
  return self.file_pAbFile\setLastModified(time)
AbFile.setReadOnly = =>
  return self.file_pAbFile\setReadOnly()
AbFile.setWritable_j2 = (writable, ownerOnly) =>
  return self.file_pAbFile\setExecutable(writable, ownerOnly)
AbFile.setWritable_j1 = (writable) =>
  return self.file_pAbFile\setWritable(writable)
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
  return self.file_pAbFile\setReadable(readable, ownerOnly)
AbFile.setReadable_j1 = (readable) =>
  return self.file_pAbFile\setReadable(readable)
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
  return self.file_pAbFile\setExecutable(executable, ownerOnly)
AbFile.setExecutable_j1 = (executable) =>
  return self.file_pAbFile\setExecutable(executable)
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
  return self.file_pAbFile\canExecute()
AbFile.getTotalSpace = =>
  return self.file_pAbFile\getTotalSpace()
AbFile.getFreeSpace = =>
  return self.file_pAbFile\getFreeSpace()
AbFile.getUsableSpace = =>
  return self.file_pAbFile\getUsableSpace()
AbFile.compareTo = (pathname) =>
  return self.file_pAbFile\compareTo(pathname)
AbFile.equals = (obj) =>
  return TsUtil.getInstance()\equalsNotstring(self.file_pAbFile, obj)
AbFile.__eq = (self, other) ->
  return self\equals(other)
AbFile.hashCode = =>
  return require('allbinary_java').hash_code(self.file_pAbFile)
AbFile.toString = =>
  return require('allbinary_java').to_string(self.file_pAbFile)
AbFile.__tostring = (self) ->
  return self\toString()
AbFile.NULL_FILE = AbFile.createAbFileFromRawPath(StringUtil.getInstance().EMPTY_STRING)
return AbFile

