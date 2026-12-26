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
FileListFetcher = {}
package.loaded['org.allbinary.logic.io.file.FileListFetcher'] = FileListFetcher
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
DirectoryBooleanFileVisitor = java_lazy('org.allbinary.logic.io.file.directory.DirectoryBooleanFileVisitor')
DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor = java_lazy('org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor')
DirectoryOrIncludeFileExtensionBooleanFileVisitor = java_lazy('org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionBooleanFileVisitor')
SubDirectory = java_lazy('org.allbinary.logic.io.file.directory.SubDirectory')
VisitorFileFilter = java_lazy('org.allbinary.logic.io.file.filter.VisitorFileFilter')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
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
FileListFetcher.__index = FileListFetcher
FileListFetcher.className = 'FileListFetcher'
FileListFetcher.javaClassName = 'org.allbinary.logic.io.file.FileListFetcher'
FileListFetcher._init_fields = =>
  self.subDirectory_pFileListFetcher = SubDirectory.getInstance()
  return
FileListFetcher._jinit = (self) ->
  FileListFetcher._init_fields(self)
  return self
FileListFetcher.new = ->
  return FileListFetcher._jinit(setmetatable({}, FileListFetcher))
FileListFetcher.getInstance = ->
  return FileListFetcher.instance_f
FileListFetcher.getFiles_j1 = (path) =>
  jm_fn_3 = ->
    files = self.subDirectory_pFileListFetcher\search(AbFile.createAbFile(path))
    do
      return '__jreturn', files
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      print(debug.traceback(tostring(e)))
      print('Error: ' .. require('allbinary_java').to_string(e) .. '\nMsg: ' .. require('allbinary_java').to_string(e\getMessage()))
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return nil
FileListFetcher.getFiles_j2_1 = (path, includeExtensions) =>
  jm_fn_4 = ->
    includeExtensionBasicArrayList = BasicArrayListD.new()
    size = (includeExtensions.n or (#includeExtensions))
    for index = 0, size - 1
      includeExtensionBasicArrayList\add(includeExtensions[index + 1])
    visitorFileFilter = VisitorFileFilter.new(DirectoryOrIncludeFileExtensionBooleanFileVisitor.new(includeExtensionBasicArrayList))
    files = self.subDirectory_pFileListFetcher\search(visitorFileFilter, AbFile.createAbFile(path))
    do
      return '__jreturn', files
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      print(debug.traceback(tostring(e)))
      print('Error: ' .. require('allbinary_java').to_string(e) .. '\nMsg: ' .. require('allbinary_java').to_string(e\getMessage()))
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return nil
FileListFetcher.getFiles_j2_2 = (path, includeExtension) =>
  jm_fn_5 = ->
    includeExtensionBasicArrayList = BasicArrayListD.new()
    includeExtensionBasicArrayList\add(includeExtension)
    visitorFileFilter = VisitorFileFilter.new(DirectoryOrIncludeFileExtensionBooleanFileVisitor.new(includeExtensionBasicArrayList))
    files = self.subDirectory_pFileListFetcher\search(visitorFileFilter, AbFile.createAbFile(path))
    do
      return '__jreturn', files
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      print(debug.traceback(tostring(e)))
      print('Error: ' .. require('allbinary_java').to_string(e) .. '\nMsg: ' .. require('allbinary_java').to_string(e\getMessage()))
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return nil
FileListFetcher.getFiles_j3 = (path, pathIncludes, includeExtension) =>
  jm_fn_6 = ->
    includeExtensionBasicArrayList = BasicArrayListD.new()
    includeExtensionBasicArrayList\add(includeExtension)
    visitorFileFilter = VisitorFileFilter.new(DirectoryOrIncludeFileExtensionBooleanFileVisitor.new(includeExtensionBasicArrayList, pathIncludes))
    files = self.subDirectory_pFileListFetcher\search(visitorFileFilter, AbFile.createAbFile(path))
    do
      return '__jreturn', files
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      print(debug.traceback(tostring(e)))
      print('Error: ' .. require('allbinary_java').to_string(e) .. '\nMsg: ' .. require('allbinary_java').to_string(e\getMessage()))
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return nil
FileListFetcher.getFiles = (...) =>
  count = select('#', ...)
  if count == 1
    return self\getFiles_j1(...)
  if count == 2
    return self\getFiles_j2(...)
  if count == 3
    return self\getFiles_j3(...)
  error('No method getFiles takes ' .. count .. ' arguments')
  return
FileListFetcher.getFiles__jdispatcher = FileListFetcher.getFiles
FileListFetcher.getFiles_j2 = (...) =>
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or (type(java_a2) == 'table' and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == 'string')))
    return FileListFetcher.getFiles_j2_1(self, ...)
  return FileListFetcher.getFiles_j2_2(self, ...)
FileListFetcher.getTrackedFiles_j2_1 = (path, includeExtensions) =>
  jm_fn_7 = ->
    includeExtensionBasicArrayList = BasicArrayListD.new()
    size = (includeExtensions.n or (#includeExtensions))
    for index = 0, size - 1
      includeExtensionBasicArrayList\add(includeExtensions[index + 1])
    visitorFileFilter = VisitorFileFilter.new(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.new(includeExtensionBasicArrayList))
    files = self.subDirectory_pFileListFetcher\search(visitorFileFilter, AbFile.createAbFile(path))
    do
      return '__jreturn', files
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      print(debug.traceback(tostring(e)))
      print('Error: ' .. require('allbinary_java').to_string(e) .. '\nMsg: ' .. require('allbinary_java').to_string(e\getMessage()))
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return nil
FileListFetcher.getTrackedFiles_j2_2 = (path, includeExtension) =>
  jm_fn_8 = ->
    includeExtensionBasicArrayList = BasicArrayListD.new()
    includeExtensionBasicArrayList\add(includeExtension)
    visitorFileFilter = VisitorFileFilter.new(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.new(includeExtensionBasicArrayList))
    files = self.subDirectory_pFileListFetcher\search(visitorFileFilter, AbFile.createAbFile(path))
    do
      return '__jreturn', files
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      print(debug.traceback(tostring(e)))
      print('Error: ' .. require('allbinary_java').to_string(e) .. '\nMsg: ' .. require('allbinary_java').to_string(e\getMessage()))
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return nil
FileListFetcher.getTrackedFiles = (...) =>
  count = select('#', ...)
  if count == 2
    return self\getTrackedFiles_j2(...)
  error('No method getTrackedFiles takes ' .. count .. ' arguments')
  return
FileListFetcher.getTrackedFiles__jdispatcher = FileListFetcher.getTrackedFiles
FileListFetcher.getTrackedFiles_j2 = (...) =>
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or (type(java_a2) == 'table' and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == 'string')))
    return FileListFetcher.getTrackedFiles_j2_1(self, ...)
  return FileListFetcher.getTrackedFiles_j2_2(self, ...)
FileListFetcher.getDirectories = (path) =>
  jm_fn_9 = ->
    visitorFileFilter = VisitorFileFilter.new(DirectoryBooleanFileVisitor.new())
    files = self.subDirectory_pFileListFetcher\search(visitorFileFilter, AbFile.createAbFile(path))
    do
      return '__jreturn', files
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      print(debug.traceback(tostring(e)))
      print('Error: ' .. require('allbinary_java').to_string(e) .. '\nMsg: ' .. require('allbinary_java').to_string(e\getMessage()))
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return nil
FileListFetcher.instance_f = FileListFetcher.new()
return FileListFetcher

