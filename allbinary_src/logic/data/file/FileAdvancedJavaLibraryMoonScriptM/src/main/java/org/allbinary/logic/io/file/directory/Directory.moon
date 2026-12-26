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
-- package org.allbinary.logic.io.file.directory
Directory = {}
package.loaded['org.allbinary.logic.io.file.directory.Directory'] = Directory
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
FileFilter = java_lazy('java.io.FileFilter')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
FileFactory = java_lazy('org.allbinary.logic.io.file.FileFactory')
FileWrapperUtil = java_lazy('org.allbinary.logic.io.file.FileWrapperUtil')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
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
Directory.__index = Directory
Directory.className = 'Directory'
Directory.javaClassName = 'org.allbinary.logic.io.file.directory.Directory'
Directory.getInstance = ->
  return Directory.instance_f
Directory._jinit = (self) ->
  return self
Directory.new = (...) ->
  self = setmetatable({}, Directory)
  Directory._jinit(self, ...)
  return self
Directory.create_j1_1 = (directoryAbPath) =>
  return self\create(directoryAbPath\toFileSystemString())
Directory.remove_j1_1 = (existingDirectoryAbPath) =>
  self\remove(existingDirectoryAbPath\toFileSystemString())
  return
Directory.create_j1_2 = (directory) =>
  jm_fn_4 = ->
    directoryFile = FileFactory.getInstance()\getInstance(directory)
    if not (directoryFile\isDirectory())
      PreLogUtil.put('Creating Directories: ' .. require('allbinary_java').to_string(directory), self, 'create')
      if not (directoryFile\mkdirs())
        do
          return '__jreturn', false
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      PreLogUtil.putOE('Error Creating Directories: ' .. require('allbinary_java').to_string(directory), self, 'create', e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
Directory.create = (...) =>
  count = select('#', ...)
  if count == 1
    return self\create_j1(...)
  error('No method create takes ' .. count .. ' arguments')
  return
Directory.create__jdispatcher = Directory.create
Directory.create_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'AbPath'))
    return Directory.create_j1_1(self, ...)
  return Directory.create_j1_2(self, ...)
Directory.remove_j1_2 = (existingDirectory) =>
  existingDirectoryFile = FileFactory.getInstance()\getInstance(existingDirectory)
  if existingDirectoryFile\isDirectory()
    if (existingDirectoryFile\list().n or (#existingDirectoryFile\list())) > 0
      error(require('java.lang.Exception').new('Did not remove category: ' .. require('allbinary_java').to_string(existingDirectory) .. ' because files exist'), 0)
    elseif existingDirectoryFile\delete()
      PreLogUtil.put('Successfully Removed: ' .. require('allbinary_java').to_string(existingDirectory), 'Directory', 'remove')
  else
    error(require('java.lang.Exception').new('Category Directory Is Missing:' .. require('allbinary_java').to_string(existingDirectory)), 0)
  return
Directory.remove = (...) =>
  count = select('#', ...)
  if count == 1
    return self\remove_j1(...)
  error('No method remove takes ' .. count .. ' arguments')
  return
Directory.remove__jdispatcher = Directory.remove
Directory.remove_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'AbPath'))
    return Directory.remove_j1_1(self, ...)
  return Directory.remove_j1_2(self, ...)
Directory.search_j2_1 = (fileFilter, file) =>
  return self\search(fileFilter, file, false)
Directory.search_j3_1 = (fileFilter, file, isRecursiveSearch) =>
  fileList = BasicArrayListD.new()
  recursiveFileList = nil
  if file\isDirectory()
    fileArray = file\listFilesFileFilter(fileFilter)
    if rawequal(fileArray, nil)
      return fileList
    files = FileWrapperUtil.wrapFiles(fileArray)
    if rawequal(files, nil)
      return fileList
    size = (files.n or (#files))
    for index = 0, size - 1
      fileList\add(files[index + 1])
      if isRecursiveSearch
        recursiveFileList = self\search(fileFilter, files[index + 1], isRecursiveSearch)
        fileList\addAllList(recursiveFileList)
  return fileList
Directory.search_j1 = (file) =>
  return self\search(file, false)
Directory.search_j2_2 = (file, isRecursiveSearch) =>
  fileList = BasicArrayListD.new()
  recursiveFileList = nil
  if file\isDirectory()
    fileArray = file\listFiles()
    if rawequal(fileArray, nil)
      return fileList
    files = FileWrapperUtil.wrapFiles(fileArray)
    if rawequal(files, nil)
      return fileList
    for index = 0, (files.n or (#files)) - 1
      fileList\add(files[index + 1])
      if isRecursiveSearch
        recursiveFileList = self\search(files[index + 1], isRecursiveSearch)
        fileList\addAllList(recursiveFileList)
  return fileList
Directory.search_j2_3 = (searchValue, file) =>
  return self\search(searchValue, file, false)
Directory.search_j3_2 = (searchValue, file, isRecursiveSearch) =>
  fileList = BasicArrayListD.new()
  recursiveFileList = nil
  if file\isDirectory()
    fileArray = file\listFiles()
    if rawequal(fileArray, nil)
      return fileList
    files = FileWrapperUtil.wrapFiles(fileArray)
    if rawequal(files, nil)
      return fileList
    for index = 0, (files.n or (#files)) - 1
      if ((string.find(files[index + 1]\getPath(), searchValue, 1, true) or 0) - 1) >= 0
        fileList\add(files[index + 1])
      if isRecursiveSearch
        recursiveFileList = self\search(searchValue, files[index + 1], isRecursiveSearch)
        fileList\addAllList(recursiveFileList)
  return fileList
Directory.search_j2_4 = (level, file) =>
  return self\search(level, file, false)
Directory.search_j3_3 = (level, file, isRecursiveSearch) =>
  fileList = BasicArrayListD.new()
  recursiveFileList = nil
  if file\isDirectory()
    fileArray = file\listFiles()
    if rawequal(fileArray, nil)
      return fileList
    files = FileWrapperUtil.wrapFiles(fileArray)
    if rawequal(files, nil)
      return fileList
    for index = 0, (files.n or (#files)) - 1
      fileList\add(files[index + 1])
      if level <= 0
        return fileList
      recursiveFileList = self\search((((level - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), files[index + 1], isRecursiveSearch)
      fileList\addAllList(recursiveFileList)
  return fileList
Directory.search = (...) =>
  count = select('#', ...)
  if count == 2
    return self\search_j2(...)
  if count == 3
    return self\search_j3(...)
  if count == 1
    return self\search_j1(...)
  error('No method search takes ' .. count .. ' arguments')
  return
Directory.search__jdispatcher = Directory.search
Directory.search_j2 = (...) =>
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'FileFilter')) and (java_a2 == nil or java_is(java_a2, 'AbFile'))
    return Directory.search_j2_1(self, ...)
  if true and (java_a1 == nil or java_is(java_a1, 'AbFile')) and type(java_a2) == 'boolean'
    return Directory.search_j2_2(self, ...)
  if true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or java_is(java_a2, 'AbFile'))
    return Directory.search_j2_3(self, ...)
  return Directory.search_j2_4(self, ...)
Directory.search_j3 = (...) =>
  java_a1, java_a2, java_a3 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'FileFilter')) and (java_a2 == nil or java_is(java_a2, 'AbFile')) and type(java_a3) == 'boolean'
    return Directory.search_j3_1(self, ...)
  if true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or java_is(java_a2, 'AbFile')) and type(java_a3) == 'boolean'
    return Directory.search_j3_2(self, ...)
  return Directory.search_j3_3(self, ...)
Directory.instance_f = Directory.new()
return Directory

