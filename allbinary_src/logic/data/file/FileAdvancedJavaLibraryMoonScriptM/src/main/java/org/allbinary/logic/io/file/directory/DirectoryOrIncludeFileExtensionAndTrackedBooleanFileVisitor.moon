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
DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor = {}
package.loaded['org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor'] = DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor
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
GitProcessHelper = java_lazy('org.allbinary.java.runtime.process.git.GitProcessHelper')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
CommonDataFileStrings = java_lazy('org.allbinary.logic.io.file.CommonDataFileStrings')
IncludeFileExtensionsBooleanFileVisitor = require('org.allbinary.logic.io.file.visitor.IncludeFileExtensionsBooleanFileVisitor')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
TrackedStrings = java_lazy('org.allbinary.logic.io.file.directory.TrackedStrings')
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
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.__index = DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor
DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.className = 'DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor'
DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.javaClassName = 'org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor'
setmetatable(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor, {__index: IncludeFileExtensionsBooleanFileVisitor})
DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor._init_fields = =>
  self.trackedStrings = TrackedStrings.getInstance()
  self.gitProcessHelper = GitProcessHelper.getInstance()
  if self.includesString == nil
    self.includesString = nil
  return
DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor._new1(self, ...)
  elseif count == 2
    return DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor._new2(self, ...)
  error('No constructor of DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor takes ' .. count .. ' arguments')
  return
DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.new = (...) ->
  self = setmetatable({}, DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor)
  DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor._jinit(self, ...)
  return self
DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor._new1 = (self, filterStringBasicArrayList) ->
  java_super_init(IncludeFileExtensionsBooleanFileVisitor, self, filterStringBasicArrayList)
  DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor._init_fields(self)
  self.includesString = nil
  return self
DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor._new2 = (self, filterStringBasicArrayList, includesString) ->
  java_super_init(IncludeFileExtensionsBooleanFileVisitor, self, filterStringBasicArrayList)
  DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor._init_fields(self)
  self.includesString = includesString
  return self
DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.visit_j1 = (file) =>
  if file\isDirectory()
    return true
  if rawequal(self.includesString, nil) or file\getAbsolutePath()\indexOf(self.includesString) >= 0
    return java_super(IncludeFileExtensionsBooleanFileVisitor, 'visit', 1)(self, file)
  else
    return false
  return
DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.visit_j2 = (file, fileNameString) =>
  filePath = file\getPath()
  if java_super(IncludeFileExtensionsBooleanFileVisitor, 'visit', 2)(self, file, fileNameString)
    if not ((string.find(filePath, self.trackedStrings.APPLICATION, 1, true) != nil) or (string.find(filePath, self.trackedStrings.APP, 1, true) != nil) or (string.find(filePath, self.trackedStrings.HTML_TEMP, 1, true) != nil))
      if not ((string.find(filePath, self.trackedStrings.TARGET_PATH_WINDOWS, 1, true) != nil) or (string.find(filePath, self.trackedStrings.TARGET_PATH_UNIX, 1, true) != nil))
        if self.gitProcessHelper\isTracked(file)
          return true
        else
          nil
      else
        nil
    else
      nil
  return false
DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.visit = (...) =>
  count = select('#', ...)
  if count == 1
    return self\visit_j1(...)
  if count == 2
    return self\visit_j2(...)
  parent = getmetatable(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor).__index
  if parent.visit
    return parent.visit(self, ...)
  error('No method visit takes ' .. count .. ' arguments')
  return
DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.visit__jdispatcher = DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.visit
DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.main = (args) ->
  commonFileStrings = CommonDataFileStrings.getInstance()
  list = BasicArrayListD.new()
  list\add(commonFileStrings.JAVA)
  filePath = 'G:\\mnt\\bc\\mydev\\games\\ZeptoRacer\\platform\\j2se\\ZeptoRacerStaticPathsJ2SEM\\target\\dependency\\org\\allbinary\\logic\\system\\security\\licensing\\ZeptoRacerPCClientInformation.java'
  result = DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.new(list)\visit(AbFile.createAbFileFromRawPath(filePath))
  print(require('allbinary_java').to_string(require('allbinary_java').to_string(filePath) .. require('allbinary_java').to_string(' is Tracked: ')) .. require('allbinary_java').to_string(result))
  return
return DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor

