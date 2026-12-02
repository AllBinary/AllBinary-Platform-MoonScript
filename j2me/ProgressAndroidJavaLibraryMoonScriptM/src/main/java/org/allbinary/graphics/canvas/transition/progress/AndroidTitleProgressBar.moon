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
-- package org.allbinary.graphics.canvas.transition.progress
AndroidTitleProgressBar = {}
package.loaded['org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar'] = AndroidTitleProgressBar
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
NullProgressActivity = java_lazy('org.allbinary.android.activity.NullProgressActivity')
ProgressActivityInterface = java_lazy('org.allbinary.android.activity.ProgressActivityInterface')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ProgressCanvas = require('org.allbinary.graphics.canvas.transition.progress.ProgressCanvas')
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
AndroidTitleProgressBar.__index = AndroidTitleProgressBar
AndroidTitleProgressBar.className = 'AndroidTitleProgressBar'
AndroidTitleProgressBar.javaClassName = 'org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar'
setmetatable(AndroidTitleProgressBar, {__index: ProgressCanvas})
TitleProgressBarSetProgressRunnable = {}
TitleProgressBarSetProgressRunnable.__index = TitleProgressBarSetProgressRunnable
TitleProgressBarSetProgressRunnable.className = 'TitleProgressBarSetProgressRunnable'
TitleProgressBarSetProgressRunnable.javaClassName = 'org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar$TitleProgressBarSetProgressRunnable'
TitleProgressBarSetProgressRunnable.java_implements = ' Runnable '
TitleProgressBarSetProgressRunnable.java_interfaces = ->
  return {Runnable}
AndroidTitleProgressBar.TitleProgressBarSetProgressRunnable = TitleProgressBarSetProgressRunnable
TitleProgressBarSetProgressRunnable._init_fields = =>
  if self.androidTitleProgressBar == nil
    self.androidTitleProgressBar = nil
  return
TitleProgressBarSetProgressRunnable._jinit = (self, androidTitleProgressBar) ->
  TitleProgressBarSetProgressRunnable._init_fields(self)
  self.androidTitleProgressBar = androidTitleProgressBar
  return self
TitleProgressBarSetProgressRunnable.new = (...) ->
  self = setmetatable({}, TitleProgressBarSetProgressRunnable)
  TitleProgressBarSetProgressRunnable._jinit(self, ...)
  return self
TitleProgressBarSetProgressRunnable.newEnclosed = (outer, ...) ->
  self = setmetatable({__javaOuter: outer}, TitleProgressBarSetProgressRunnable)
  TitleProgressBarSetProgressRunnable._jinit(self, ...)
  return self
TitleProgressBarSetProgressRunnable.run = =>
  logUtil = LogUtil.getInstance()
  commonStrings = CommonStrings.getInstance()
  jm_fn_3 = ->
    value = java_int(self.androidTitleProgressBar\getValue())
    self.androidTitleProgressBar.progressActivity\onTitleProgressBarSetProgress(value)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    logUtil\put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
  return
TitleProgressBarPortionSetProgressRunnable = {}
TitleProgressBarPortionSetProgressRunnable.__index = TitleProgressBarPortionSetProgressRunnable
TitleProgressBarPortionSetProgressRunnable.className = 'TitleProgressBarPortionSetProgressRunnable'
TitleProgressBarPortionSetProgressRunnable.javaClassName = 'org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar$TitleProgressBarPortionSetProgressRunnable'
TitleProgressBarPortionSetProgressRunnable.java_implements = ' Runnable '
TitleProgressBarPortionSetProgressRunnable.java_interfaces = ->
  return {Runnable}
AndroidTitleProgressBar.TitleProgressBarPortionSetProgressRunnable = TitleProgressBarPortionSetProgressRunnable
TitleProgressBarPortionSetProgressRunnable._init_fields = =>
  if self.androidTitleProgressBar == nil
    self.androidTitleProgressBar = nil
  return
TitleProgressBarPortionSetProgressRunnable._jinit = (self, androidTitleProgressBar) ->
  TitleProgressBarPortionSetProgressRunnable._init_fields(self)
  self.androidTitleProgressBar = androidTitleProgressBar
  return self
TitleProgressBarPortionSetProgressRunnable.new = (...) ->
  self = setmetatable({}, TitleProgressBarPortionSetProgressRunnable)
  TitleProgressBarPortionSetProgressRunnable._jinit(self, ...)
  return self
TitleProgressBarPortionSetProgressRunnable.newEnclosed = (outer, ...) ->
  self = setmetatable({__javaOuter: outer}, TitleProgressBarPortionSetProgressRunnable)
  TitleProgressBarPortionSetProgressRunnable._jinit(self, ...)
  return self
TitleProgressBarPortionSetProgressRunnable.run = =>
  logUtil = LogUtil.getInstance()
  commonStrings = CommonStrings.getInstance()
  jm_fn_4 = ->
    value = java_int((self.androidTitleProgressBar\getValue() + self.androidTitleProgressBar\getMaxValue() / self.androidTitleProgressBar.portion))
    self.androidTitleProgressBar.progressActivity\onTitleProgressBarSetProgress(value)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    logUtil\put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
  return
ShowTitleProgressBarRunnable = {}
ShowTitleProgressBarRunnable.__index = ShowTitleProgressBarRunnable
ShowTitleProgressBarRunnable.className = 'ShowTitleProgressBarRunnable'
ShowTitleProgressBarRunnable.javaClassName = 'org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar$ShowTitleProgressBarRunnable'
ShowTitleProgressBarRunnable.java_implements = ' Runnable '
ShowTitleProgressBarRunnable.java_interfaces = ->
  return {Runnable}
AndroidTitleProgressBar.ShowTitleProgressBarRunnable = ShowTitleProgressBarRunnable
ShowTitleProgressBarRunnable._init_fields = =>
  if self.androidTitleProgressBar == nil
    self.androidTitleProgressBar = nil
  return
ShowTitleProgressBarRunnable._jinit = (self, androidTitleProgressBar) ->
  ShowTitleProgressBarRunnable._init_fields(self)
  self.androidTitleProgressBar = androidTitleProgressBar
  return self
ShowTitleProgressBarRunnable.new = (...) ->
  self = setmetatable({}, ShowTitleProgressBarRunnable)
  ShowTitleProgressBarRunnable._jinit(self, ...)
  return self
ShowTitleProgressBarRunnable.newEnclosed = (outer, ...) ->
  self = setmetatable({__javaOuter: outer}, ShowTitleProgressBarRunnable)
  ShowTitleProgressBarRunnable._jinit(self, ...)
  return self
ShowTitleProgressBarRunnable.run = =>
  logUtil = LogUtil.getInstance()
  commonStrings = CommonStrings.getInstance()
  jm_fn_5 = ->
    maxValue = java_int(self.androidTitleProgressBar\getMaxValue())
    self.androidTitleProgressBar.progressActivity\onShowTitleProgressBar(maxValue, false)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    logUtil\put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
  return
DismissTitleProgressBarRunnable = {}
DismissTitleProgressBarRunnable.__index = DismissTitleProgressBarRunnable
DismissTitleProgressBarRunnable.className = 'DismissTitleProgressBarRunnable'
DismissTitleProgressBarRunnable.javaClassName = 'org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar$DismissTitleProgressBarRunnable'
DismissTitleProgressBarRunnable.java_implements = ' Runnable '
DismissTitleProgressBarRunnable.java_interfaces = ->
  return {Runnable}
AndroidTitleProgressBar.DismissTitleProgressBarRunnable = DismissTitleProgressBarRunnable
DismissTitleProgressBarRunnable._init_fields = =>
  if self.androidTitleProgressBar == nil
    self.androidTitleProgressBar = nil
  return
DismissTitleProgressBarRunnable._jinit = (self, androidTitleProgressBar) ->
  DismissTitleProgressBarRunnable._init_fields(self)
  self.androidTitleProgressBar = androidTitleProgressBar
  return self
DismissTitleProgressBarRunnable.new = (...) ->
  self = setmetatable({}, DismissTitleProgressBarRunnable)
  DismissTitleProgressBarRunnable._jinit(self, ...)
  return self
DismissTitleProgressBarRunnable.newEnclosed = (outer, ...) ->
  self = setmetatable({__javaOuter: outer}, DismissTitleProgressBarRunnable)
  DismissTitleProgressBarRunnable._jinit(self, ...)
  return self
DismissTitleProgressBarRunnable.run = =>
  logUtil = LogUtil.getInstance()
  commonStrings = CommonStrings.getInstance()
  jm_fn_6 = ->
    self.androidTitleProgressBar.progressActivity\onDismissTitleProgressBar()
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    logUtil\put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
  return
AndroidTitleProgressBar._init_fields = =>
  self.showTitleProgressBarRunnable = ShowTitleProgressBarRunnable.newEnclosed(self, self)
  self.dismissTitleProgressBarRunnable = DismissTitleProgressBarRunnable.newEnclosed(self, self)
  self.progressDialogPortionSetProgressRunnable = TitleProgressBarPortionSetProgressRunnable.newEnclosed(self, self)
  self.progressDialogSetProgressRunnable = TitleProgressBarSetProgressRunnable.newEnclosed(self, self)
  self.progressActivity = NullProgressActivity.NULL_PROGRESS_ACTIVITY
  self.portion = 0
  return
AndroidTitleProgressBar._jinit = (self, title, backgroundBasicColor, foregroundBasicColor) ->
  java_super_init(ProgressCanvas, self, title, backgroundBasicColor, foregroundBasicColor)
  AndroidTitleProgressBar._init_fields(self)
  return self
AndroidTitleProgressBar.new = (...) ->
  self = setmetatable({}, AndroidTitleProgressBar)
  AndroidTitleProgressBar._jinit(self, ...)
  return self
AndroidTitleProgressBar.init = (activity) =>
  self.progressActivity = activity
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ProgressActivityInterface'))
  java_overload(AndroidTitleProgressBar, 'init', 1, jm_fn_7)
AndroidTitleProgressBar.isInitialized = =>
  if not rawequal(self.progressActivity, NullProgressActivity.NULL_PROGRESS_ACTIVITY)
    return true
  else
    return false
  return
java_overload(AndroidTitleProgressBar, 'isInitialized', 0)
AndroidTitleProgressBar.start = =>
  jm_fn_8 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.START_METHOD_NAME)
    java_super(ProgressCanvas, 'start', 0)(self)
    self.progressActivity\runOnUiThread(self.showTitleProgressBarRunnable)
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.START_METHOD_NAME, e)
  return
java_overload(AndroidTitleProgressBar, 'start', 0)
AndroidTitleProgressBar.end_ = =>
  jm_fn_9 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.END_METHOD_NAME)
    self.progressActivity\runOnUiThread(self.dismissTitleProgressBarRunnable)
    java_super(ProgressCanvas, 'end_', 0)(self)
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.END_METHOD_NAME, e)
  return
java_overload(AndroidTitleProgressBar, 'end_', 0)
AndroidTitleProgressBar.addPortion = (value, text, index) =>
  jm_fn_10 = ->
    java_super(ProgressCanvas, 'addPortion', 3)(self, value, text, index)
    self.portion = value
    self.progressActivity\runOnUiThread(self.progressDialogPortionSetProgressRunnable)
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.ADD_PORTION, e)
  return
do
  jm_fn_11 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or type(java_a2) == 'string') and type(java_a3) == 'number'
  java_overload(AndroidTitleProgressBar, 'addPortion', 3, jm_fn_11)
AndroidTitleProgressBar.addNormalPortion = (value, text) =>
  jm_fn_12 = ->
    java_super(ProgressCanvas, 'addNormalPortion', 2)(self, value, text)
    self.portion = value
    self.progressActivity\runOnUiThread(self.progressDialogPortionSetProgressRunnable)
    return
  try_ok, try_error, try_value = pcall(jm_fn_12)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.ADD_PORTION, e)
  return
do
  jm_fn_13 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(AndroidTitleProgressBar, 'addNormalPortion', 2, jm_fn_13)
AndroidTitleProgressBar.setValue = (value) =>
  jm_fn_14 = ->
    java_super(ProgressCanvas, 'setValue', 1)(self, value)
    self.progressActivity\runOnUiThread(self.progressDialogSetProgressRunnable)
    return
  try_ok, try_error, try_value = pcall(jm_fn_14)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'setValue', e)
  return
do
  jm_fn_15 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AndroidTitleProgressBar, 'setValue', 1, jm_fn_15)
AndroidTitleProgressBar.waitUntilDisplayed = =>
  return
java_overload(AndroidTitleProgressBar, 'waitUntilDisplayed', 0)
AndroidTitleProgressBar.paint = (graphics) =>
  return
do
  jm_fn_16 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AndroidTitleProgressBar, 'paint', 1, jm_fn_16)
return AndroidTitleProgressBar

