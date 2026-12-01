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
FileListFetcher.__index = FileListFetcher
FileListFetcher.className = 'FileListFetcher'
FileListFetcher.javaClassName = 'org.allbinary.logic.io.file.FileListFetcher'
FileListFetcher._init_fields = =>
  self.subDirectory = SubDirectory.getInstance()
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
    files = self.subDirectory\search(AbFile.createAbFile(path))
    do
      return '__jreturn', files
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    print(debug.traceback(tostring(e)))
    print(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Error: ') .. require('allbinary_java').to_string(e)) .. require('allbinary_java').to_string('\nMsg: ')) .. require('allbinary_java').to_string(tostring(e)))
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
    files = self.subDirectory\search(visitorFileFilter, AbFile.createAbFile(path))
    do
      return '__jreturn', files
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    print(debug.traceback(tostring(e)))
    print(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Error: ') .. require('allbinary_java').to_string(e)) .. require('allbinary_java').to_string('\nMsg: ')) .. require('allbinary_java').to_string(tostring(e)))
  if try_ok and try_error == '__jreturn'
    return try_value
  return nil
FileListFetcher.getFiles_j2_2 = (path, includeExtension) =>
  jm_fn_5 = ->
    includeExtensionBasicArrayList = BasicArrayListD.new()
    includeExtensionBasicArrayList\add(includeExtension)
    visitorFileFilter = VisitorFileFilter.new(DirectoryOrIncludeFileExtensionBooleanFileVisitor.new(includeExtensionBasicArrayList))
    files = self.subDirectory\search(visitorFileFilter, AbFile.createAbFile(path))
    do
      return '__jreturn', files
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    print(debug.traceback(tostring(e)))
    print(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Error: ') .. require('allbinary_java').to_string(e)) .. require('allbinary_java').to_string('\nMsg: ')) .. require('allbinary_java').to_string(tostring(e)))
  if try_ok and try_error == '__jreturn'
    return try_value
  return nil
FileListFetcher.getFiles_j3 = (path, pathIncludes, includeExtension) =>
  jm_fn_6 = ->
    includeExtensionBasicArrayList = BasicArrayListD.new()
    includeExtensionBasicArrayList\add(includeExtension)
    visitorFileFilter = VisitorFileFilter.new(DirectoryOrIncludeFileExtensionBooleanFileVisitor.new(includeExtensionBasicArrayList, pathIncludes))
    files = self.subDirectory\search(visitorFileFilter, AbFile.createAbFile(path))
    do
      return '__jreturn', files
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    print(debug.traceback(tostring(e)))
    print(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Error: ') .. require('allbinary_java').to_string(e)) .. require('allbinary_java').to_string('\nMsg: ')) .. require('allbinary_java').to_string(tostring(e)))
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
    files = self.subDirectory\search(visitorFileFilter, AbFile.createAbFile(path))
    do
      return '__jreturn', files
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    print(debug.traceback(tostring(e)))
    print(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Error: ') .. require('allbinary_java').to_string(e)) .. require('allbinary_java').to_string('\nMsg: ')) .. require('allbinary_java').to_string(tostring(e)))
  if try_ok and try_error == '__jreturn'
    return try_value
  return nil
FileListFetcher.getTrackedFiles_j2_2 = (path, includeExtension) =>
  jm_fn_8 = ->
    includeExtensionBasicArrayList = BasicArrayListD.new()
    includeExtensionBasicArrayList\add(includeExtension)
    visitorFileFilter = VisitorFileFilter.new(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.new(includeExtensionBasicArrayList))
    files = self.subDirectory\search(visitorFileFilter, AbFile.createAbFile(path))
    do
      return '__jreturn', files
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    print(debug.traceback(tostring(e)))
    print(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Error: ') .. require('allbinary_java').to_string(e)) .. require('allbinary_java').to_string('\nMsg: ')) .. require('allbinary_java').to_string(tostring(e)))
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
    files = self.subDirectory\search(visitorFileFilter, AbFile.createAbFile(path))
    do
      return '__jreturn', files
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    print(debug.traceback(tostring(e)))
    print(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Error: ') .. require('allbinary_java').to_string(e)) .. require('allbinary_java').to_string('\nMsg: ')) .. require('allbinary_java').to_string(tostring(e)))
  if try_ok and try_error == '__jreturn'
    return try_value
  return nil
FileListFetcher.instance_f = FileListFetcher.new()
return FileListFetcher

