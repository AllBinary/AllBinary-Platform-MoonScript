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
-- package org.allbinary.image
ChoiceGroupImageUtil = {}
package.loaded['org.allbinary.image.ChoiceGroupImageUtil'] = ChoiceGroupImageUtil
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
GL = java_lazy('javax.microedition.khronos.opengles.GL')
ChoiceGroupImageFactory = java_lazy('javax.microedition.lcdui.ChoiceGroupImageFactory')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
Image = java_lazy('javax.microedition.lcdui.Image')
OpenGLFeatureFactory = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureFactory')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
PreResourceImageUtil = java_lazy('org.allbinary.image.PreResourceImageUtil')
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
ChoiceGroupImageUtil.__index = ChoiceGroupImageUtil
ChoiceGroupImageUtil.className = 'ChoiceGroupImageUtil'
ChoiceGroupImageUtil.javaClassName = 'org.allbinary.image.ChoiceGroupImageUtil'
ChoiceGroupImageUtil._jinit = (self) ->
  return self
ChoiceGroupImageUtil.new = ->
  return ChoiceGroupImageUtil._jinit(setmetatable({}, ChoiceGroupImageUtil))
ChoiceGroupImageUtil.getInstance = ->
  return ChoiceGroupImageUtil.instance_f
ChoiceGroupImageUtil.init = =>
  features = Features.getInstance()
  choiceGroupFactory = ChoiceGroupImageFactory.getInstance()
  imageArray = choiceGroupFactory\getImageArray()
  if features\isDefault(OpenGLFeatureFactory.getInstance().OPENGL)
    preResourceImageUtil = PreResourceImageUtil.getInstance()
    size = (imageArray.n or (#imageArray))
    for index = 0, size - 1
      imageArray[index + 1] = preResourceImageUtil\encapsulate(imageArray[index + 1])
    choiceGroupFactory\init(imageArray)
  return
ChoiceGroupImageUtil.update_j1_1 = (gl) =>
  features = Features.getInstance()
  choiceGroupFactory = ChoiceGroupImageFactory.getInstance()
  imageArray = choiceGroupFactory\getImageArray()
  if features\isDefault(OpenGLFeatureFactory.getInstance().OPENGL)
    preResourceImageUtil = PreResourceImageUtil.getInstance()
    size = (imageArray.n or (#imageArray))
    for index = 0, size - 1
      preResourceImageUtil\updateGL(gl, imageArray[index + 1])
  choiceGroupFactory\init(imageArray)
  return
ChoiceGroupImageUtil.update_j1_2 = (graphics) =>
  features = Features.getInstance()
  choiceGroupFactory = ChoiceGroupImageFactory.getInstance()
  imageArray = choiceGroupFactory\getImageArray()
  if features\isDefault(OpenGLFeatureFactory.getInstance().OPENGL)
    preResourceImageUtil = PreResourceImageUtil.getInstance()
    size = (imageArray.n or (#imageArray))
    for index = 0, size - 1
      preResourceImageUtil\update(graphics, imageArray[index + 1])
  choiceGroupFactory\init(imageArray)
  return
ChoiceGroupImageUtil.update = (...) =>
  count = select('#', ...)
  if count == 1
    return self\update_j1(...)
  error('No method update takes ' .. count .. ' arguments')
  return
ChoiceGroupImageUtil.update__jdispatcher = ChoiceGroupImageUtil.update
ChoiceGroupImageUtil.update_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'GL'))
    return ChoiceGroupImageUtil.update_j1_1(self, ...)
  return ChoiceGroupImageUtil.update_j1_2(self, ...)
ChoiceGroupImageUtil.instance_f = ChoiceGroupImageUtil.new()
return ChoiceGroupImageUtil

