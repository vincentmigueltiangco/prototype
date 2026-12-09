@echo off
set "BL=C:\Program Files\Blender Foundation\Blender 5.3\blender.exe"
set "GLB=%~dp0..\3d\dingalan-municipal-hall.glb"
set "PY=import bpy;c=bpy.data.objects.get('Cube');c and bpy.data.objects.remove(c);bpy.ops.import_scene.gltf(filepath=r'%GLB%')"
"%BL%" --gpu-backend vulkan --python-expr "%PY%"
if errorlevel 1 "%BL%" --python-expr "%PY%"
