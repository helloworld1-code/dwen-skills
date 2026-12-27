"""Measure a 3D file. It changes nothing.

blender --background --factory-startup --disable-autoexec --python-exit-code 1 \
        --python check_model.py -- model.glb

Works with .blend, .glb, .gltf, .fbx, .obj and .stl. Sizes are in metres, Z is up.
"""
import os
import sys

import bmesh
import bpy
from mathutils import Vector

path = os.path.abspath(sys.argv[sys.argv.index("--") + 1])
ending = os.path.splitext(path)[1].lower()
if not os.path.isfile(path):
    raise SystemExit(f"No such file: {path}")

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

bpy.context.view_layer.update()
depsgraph = bpy.context.evaluated_depsgraph_get()
low, high = Vector((float("inf"),) * 3), Vector((float("-inf"),) * 3)
total, used = 0, set()

print(f"\n=== {os.path.basename(path)}, {os.path.getsize(path) / 1024:.0f} KB")
for thing in sorted(bpy.context.scene.objects, key=lambda one: one.name):
    if thing.type != "MESH":
        print(f"- {thing.name}: {thing.type.lower()}, not measured")
        continue
    final = thing.evaluated_get(depsgraph)
    mesh = final.to_mesh()
    if not mesh.vertices:
        print(f"- {thing.name}: empty mesh")
        final.to_mesh_clear()
        continue
    points = [final.matrix_world @ vertex.co for vertex in mesh.vertices]
    least = Vector([min(point[axis] for point in points) for axis in range(3)])
    most = Vector([max(point[axis] for point in points) for axis in range(3)])
    low = Vector(map(min, low, least))
    high = Vector(map(max, high, most))
    mesh.calc_loop_triangles()
    triangles = len(mesh.loop_triangles)
    total += triangles
    slots = {face.material_index for face in mesh.polygons}
    names = {mesh.materials[slot].name for slot in slots if slot < len(mesh.materials) and mesh.materials[slot]}
    used |= names

    shape = bmesh.new()
    shape.from_mesh(mesh)
    # A glTF file splits points at sharp edges. Join them first, or every box looks open.
    bmesh.ops.remove_doubles(shape, verts=shape.verts[:], dist=1e-6)
    open_edges = sum(edge.is_boundary for edge in shape.edges)
    bad_edges = sum(not edge.is_manifold and not edge.is_boundary for edge in shape.edges)
    inward = 0
    if not open_edges and not bad_edges:
        before = [face.normal.copy() for face in shape.faces]
        bmesh.ops.recalc_face_normals(shape, faces=shape.faces[:])
        inward = sum(old.dot(face.normal) < 0 for old, face in zip(before, shape.faces))
    shape.free()
    final.to_mesh_clear()

    size = most - least
    print(f"- {thing.name}: size {size.x:.3f} x {size.y:.3f} x {size.z:.3f}, bottom {least.z:.3f}, "
          f"{triangles} triangles, materials {sorted(names) or 'none'}")
    notes = []
    if any(abs(value - 1) > 1e-4 for value in thing.matrix_world.to_scale()):
        notes.append("scale is not applied " + str([round(value, 3) for value in thing.matrix_world.to_scale()]))
    if thing.hide_render:
        notes.append("hidden from renders, but counted here")
    if open_edges:
        notes.append(f"{open_edges} open edges")
    if bad_edges:
        notes.append(f"{bad_edges} edges with loose or more than two faces")
    if inward:
        notes.append(f"{inward} faces may point inwards (fine for the inside of a hollow part)")
    for note in notes:
        print(f"    look at: {note}")

if total:
    size = high - low
    print(f"All: size {size.x:.3f} x {size.y:.3f} x {size.z:.3f}, bottom {low.z:.3f}, "
          f"{total} triangles, {len(used)} materials used")
else:
    print("All: no mesh found")
copies = sum(one.is_instance for one in depsgraph.object_instances)
if copies:
    print(f"Not counted: {copies} copies (instances). Export a .glb and measure that file")
for image in bpy.data.images:
    if image.users and image.source == "FILE" and not image.size[0]:
        print(f"Texture {image.name}: file is missing")
    if image.users and image.size[0]:
        print(f"Texture {image.name}: {image.size[0]} x {image.size[1]}")
if not total:
    raise SystemExit(1)
