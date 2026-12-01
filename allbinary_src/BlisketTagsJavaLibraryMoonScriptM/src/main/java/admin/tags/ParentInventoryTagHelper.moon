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
-- package admin.tags
ParentInventoryTagHelper = {}
package.loaded['admin.tags.ParentInventoryTagHelper'] = ParentInventoryTagHelper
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
Tag = java_lazy('javax.servlet.jsp.tagext.Tag')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
HelperTag = java_lazy('tags.HelperTag')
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
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    parent = getmetatable(metatable)
    metatable = parent and parent.__index
  return false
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
ParentInventoryTagHelper.__index = ParentInventoryTagHelper
ParentInventoryTagHelper.className = 'ParentInventoryTagHelper'
ParentInventoryTagHelper.javaClassName = 'admin.tags.ParentInventoryTagHelper'
ParentInventoryTagHelper._jinit = (self) ->
  return self
ParentInventoryTagHelper.new = ->
  return ParentInventoryTagHelper._jinit(setmetatable({}, ParentInventoryTagHelper))
ParentInventoryTagHelper.getInstance = ->
  return ParentInventoryTagHelper.instance_f
ParentInventoryTagHelper.isValid = (tagClass, parentTag) =>
  if rawequal(parentTag, nil)
    error(require('java.lang.Exception').new('Must have parent tag.'), 0)
  elseif not (java_instanceof(parentTag, HelperTag))
    stringBuffer = StringMaker.new()
    stringBuffer\append('Must have at least a ')
    stringBuffer\append('tags.HelperTag')
    stringBuffer\append(' as parent')
    stringBuffer\append('and not: ')
    stringBuffer\append((getmetatable(parentTag).javaClassName or getmetatable(parentTag).className))
    error(require('java.lang.Exception').new(tostring(stringBuffer)), 0)
  return
ParentInventoryTagHelper.instance_f = ParentInventoryTagHelper.new()
return ParentInventoryTagHelper

