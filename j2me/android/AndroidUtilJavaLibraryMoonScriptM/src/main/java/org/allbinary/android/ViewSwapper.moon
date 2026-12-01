-- Generated Code Do Not Modify
-- package org.allbinary.android
ViewSwapper = {}
package.loaded['org.allbinary.android.ViewSwapper'] = ViewSwapper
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
Activity = java_lazy('android.app.Activity')
View = java_lazy('android.view.View')
ViewGroup = java_lazy('android.view.ViewGroup')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
ViewSwapper.__index = ViewSwapper
ViewSwapper.className = 'ViewSwapper'
ViewSwapper.javaClassName = 'org.allbinary.android.ViewSwapper'
ViewSwapper._init_fields = =>
  if self.rootViewId == nil
    self.rootViewId = 0
  if self.activity == nil
    self.activity = nil
  self.currentMainViewId = -1
  self.mainViewArray = ViewSwapper.NULL_VIEW_ARRAY
  self.topViewArray = ViewSwapper.NULL_VIEW_ARRAY
  return
ViewSwapper._jinit = (self, activity, rootViewId) ->
  ViewSwapper._init_fields(self)
  self.activity = activity
  self.rootViewId = rootViewId
  return self
ViewSwapper.new = (...) ->
  self = setmetatable({}, ViewSwapper)
  ViewSwapper._jinit(self, ...)
  return self
ViewSwapper.setMainViews = (viewArray) =>
  self.mainViewArray = viewArray
  return
ViewSwapper.setTopViewArray = (topViewArray) =>
  self.topViewArray = topViewArray
  return
ViewSwapper.setMainView = (id) =>
  viewGroup = self.activity\findViewById(self.rootViewId)
  if not rawequal(id, self.currentMainViewId)
    for index = 0, (self.topViewArray.n or (#self.topViewArray)) - 1
      viewGroup\removeView(self.topViewArray[index + 1])
    for index = 0, (self.mainViewArray.n or (#self.mainViewArray)) - 1
      if not rawequal(id, self.mainViewArray[index + 1]\getId())
        viewGroup\removeView(self.mainViewArray[index + 1])
    for index = 0, (self.mainViewArray.n or (#self.mainViewArray)) - 1
      if rawequal(id, self.mainViewArray[index + 1]\getId())
        viewGroup\addView(self.mainViewArray[index + 1])
        self.currentMainViewId = id
    for index = 0, (self.topViewArray.n or (#self.topViewArray)) - 1
      viewGroup\addView(self.topViewArray[index + 1])
  return
ViewSwapper.NULL_VIEW_ARRAY = java_new_array(nil, 0)
return ViewSwapper

