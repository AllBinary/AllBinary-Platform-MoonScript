-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2026 AllBinary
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
-- package org.allbinary.java.runtime.process.git
GitProcessHelper = {}
package.loaded['org.allbinary.java.runtime.process.git.GitProcessHelper'] = GitProcessHelper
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
IOException = java_lazy('java.io.IOException')
StandardCharsets = java_lazy('java.nio.charset.StandardCharsets')
ArrayList = java_lazy('java.util.ArrayList')
List = java_lazy('java.util.List')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
AbFileNativeUtil = java_lazy('org.allbinary.logic.io.file.AbFileNativeUtil')
TrackedStrings = java_lazy('org.allbinary.logic.io.file.directory.TrackedStrings')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
GitProcessHelper.__index = GitProcessHelper
GitProcessHelper.className = 'GitProcessHelper'
GitProcessHelper.javaClassName = 'org.allbinary.java.runtime.process.git.GitProcessHelper'
GitProcessHelper._init_fields = =>
  self.trackedStrings_pGitProcessHelper = TrackedStrings.getInstance()
  return
GitProcessHelper.getInstance = ->
  return GitProcessHelper.instance_f
GitProcessHelper._jinit = (self) ->
  GitProcessHelper._init_fields(self)
  logUtil = LogUtil.getInstance()
  commonStrings = CommonStrings.getInstance()
  THIS_IS_SLOW = 'This is slow consider path exclusion instead'
  logUtil\putF(THIS_IS_SLOW, self, commonStrings.CONSTRUCTOR)
  return self
GitProcessHelper.new = (...) ->
  self = setmetatable({}, GitProcessHelper)
  GitProcessHelper._jinit(self, ...)
  return self
GitProcessHelper.trackedFiles_j2 = (rootAsString, pathspec) =>
  return self\trackedFiles(rootAsString, pathspec, '.java')
GitProcessHelper.trackedFiles_j3 = (rootAsString, pathspec, suffix) =>
  process = ProcessBuilder.new(self.trackedStrings_pGitProcessHelper.GIT_COMMAND, self.trackedStrings_pGitProcessHelper.CHANGE_DIRECTORY_OPTION, rootAsString, self.trackedStrings_pGitProcessHelper.LIST_FILES_COMMAND, self.trackedStrings_pGitProcessHelper.SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE, self.trackedStrings_pGitProcessHelper.PATHSPEC_SEPARATOR, pathspec)\redirectError(ProcessBuilder.Redirect.INHERIT)\start()
  output = process\getInputStream()\readAllBytes()
  exitCode = process\waitFor()
  if not rawequal(exitCode, 0)
    error(require('java.lang.IllegalStateException').new(require('allbinary_java').to_string(StringMaker.new()\append('git ls-files failed for ')\append(rootAsString)\append(' with exit code ')\appendint(exitCode))), 0)
  files = ArrayList.new()
  start = 0
  relativePath = nil
  for index = 0, (output.n or (#output)) - 1
    if rawequal(output[index + 1], 0)
      jm_fn_4 = (value) ->
        parts = {}
        for index = 1, value.n or (#value)
          parts[index] = string.char(value[index] & 0xFF)
        return table.concat(parts)
      relativePath = (jm_fn_4)(output, start, (((index - start) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), StandardCharsets.UTF_8)
      if (suffix == '' or string.sub(relativePath, -#suffix) == suffix)
        files\add(relativePath)
      start = index + 1
  return files
GitProcessHelper.trackedFiles = (...) =>
  count = select('#', ...)
  if count == 2
    return self\trackedFiles_j2(...)
  if count == 3
    return self\trackedFiles_j3(...)
  error('No method trackedFiles takes ' .. count .. ' arguments')
  return
GitProcessHelper.trackedFiles__jdispatcher = GitProcessHelper.trackedFiles
GitProcessHelper.isTracked = (file) =>
  jm_fn_5 = ->
    nativeFile = AbFileNativeUtil.get(file)
    parentFile = nativeFile\getParentFile()
    process = ProcessBuilder.new(self.trackedStrings_pGitProcessHelper.GIT_COMMAND, self.trackedStrings_pGitProcessHelper.CHANGE_DIRECTORY_OPTION, parentFile\getPath(), self.trackedStrings_pGitProcessHelper.LIST_FILES_COMMAND, self.trackedStrings_pGitProcessHelper.ERROR_UNMATCH_OPTION, self.trackedStrings_pGitProcessHelper.PATHSPEC_SEPARATOR, nativeFile\getName())\redirectErrorStream(true)\start()
    process\getInputStream()\readAllBytes()
    do
      return '__jreturn', rawequal(process\waitFor(), 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
GitProcessHelper.instance_f = GitProcessHelper.new()
return GitProcessHelper

