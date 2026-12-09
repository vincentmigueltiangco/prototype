@echo off
title Buksan ang 3D ng Munisipyo sa Blender
set "BL=C:\Program Files\Blender Foundation\Blender 5.3\blender.exe"
set "GLB=%~dp0Dingalan-Munisipyo-3D.glb"
set "PY=import bpy;c=bpy.data.objects.get('Cube');c and bpy.data.objects.remove(c);bpy.ops.import_scene.gltf(filepath=r'%GLB%')"
echo Binubuksan ang Blender (Vulkan)...
"%BL%" --gpu-backend vulkan --python-expr "%PY%"
if errorlevel 1 (
  echo Hindi gumana ang Vulkan, susubukan ang OpenGL...
  "%BL%" --python-expr "%PY%"
)
