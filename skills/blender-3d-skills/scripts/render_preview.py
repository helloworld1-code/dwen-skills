"""Make one small picture of a 3D file, to look at the shape. It does not change the model.

blender --background --factory-startup --disable-autoexec --python-exit-code 1 \
        --python render_preview.py -- model.glb preview.png [front|side|top|corner]

It uses its own light and camera, on the processor, so it also runs on a computer without a good graphics card.
"""
import math
import os
import sys

import bpy
from mathutils import Vector

given = sys.argv[sys.argv.index("--") + 1:]
path, picture = os.path.abspath(given[0]), os.path.abspath(given[1])
view = given[2] if len(given) > 2 else "corner"
if not picture.lower().endswith(".png"):
    raise SystemExit("The picture name must end in .png")
ending = os.path.splitext(path)[1].lower()

if ending == ".blend":
    bpy.ops.wm.open_mainfile(filepath=path, load_ui=False)
else:
    bpy.ops.wm.read_factory_settings(use_empty=True)
    if ending in (".glb", ".gltf"):
        # Without this option, Blender adds a helper mesh for bones, and it would be counted too.
        known = bpy.ops.import_scene.gltf.get_rna_type().properties
        extra = {"disable_bone_shape": True} if "disable_bone_shape" in known else {}
        bpy.ops.import_scene.gltf(filepath=path, **extra)
    elif ending == ".fbx":
        bpy.ops.import_scene.fbx(filepath=path)
    elif ending == ".obj":
        bpy.ops.wm.obj_import(filepath=path)
    elif ending == ".stl":
        bpy.ops.wm.stl_import(filepath=path)
    else:
        raise SystemExit(f"Cannot open {ending}")

scene = bpy.context.scene
bpy.context.view_layer.update()
depsgraph = bpy.context.evaluated_depsgraph_get()
corners = []
for thing in scene.objects:
    if thing.type == "MESH" and not thing.hide_render:
        final = thing.evaluated_get(depsgraph)
        corners += [final.matrix_world @ Vector(corner) for corner in final.bound_box]
if not corners:
    raise SystemExit("Nothing to show")
low = Vector([min(corner[axis] for corner in corners) for axis in range(3)])
high = Vector([max(corner[axis] for corner in corners) for axis in range(3)])
middle, reach = (low + high) / 2, max((high - low).length, 0.001)

# The front of a model faces -Y in Blender.
way = {"front": (0, -1, 0), "side": (1, 0, 0), "top": (0, -0.001, 1), "corner": (0.7, -1, 0.6)}[view]
way = Vector(way).normalized()
camera = bpy.data.objects.new("Preview_Camera", bpy.data.cameras.new("Preview_Camera"))
camera.data.type = "ORTHO"
camera.data.ortho_scale = reach * 1.1
camera.data.clip_start, camera.data.clip_end = reach * 0.01, reach * 10
camera.location = middle + way * reach * 2
camera.rotation_euler = (middle - camera.location).to_track_quat("-Z", "Y").to_euler()
scene.collection.objects.link(camera)
scene.camera = camera

sun = bpy.data.objects.new("Preview_Sun", bpy.data.lights.new("Preview_Sun", "SUN"))
sun.data.energy = 3
sun.rotation_euler = (math.radians(50), 0, math.radians(30))
scene.collection.objects.link(sun)
world = bpy.data.worlds.new("Preview_World")
world.use_nodes = True
world.node_tree.nodes["Background"].inputs["Color"].default_value = (0.8, 0.8, 0.8, 1)
world.node_tree.nodes["Background"].inputs["Strength"].default_value = 0.6
scene.world = world

scene.render.engine = "CYCLES"
scene.cycles.device = "CPU"
scene.cycles.samples = 24
scene.cycles.use_denoising = False
scene.render.use_compositing = False
scene.render.use_sequencer = False
scene.view_settings.view_transform = "Standard"
scene.render.resolution_x = scene.render.resolution_y = 480
scene.render.resolution_percentage = 100
scene.render.film_transparent = False
scene.render.image_settings.file_format = "PNG"
scene.render.filepath = picture
bpy.ops.render.render(write_still=True)
print(f"Saved {picture}")
