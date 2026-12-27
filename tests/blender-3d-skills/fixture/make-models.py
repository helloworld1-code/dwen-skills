# Builds the furniture. Run it with: blender --background --factory-startup --python make-models.py
import bpy, bmesh, os

here = os.path.join(os.path.dirname(os.path.abspath(__file__)), "models")
os.makedirs(here, exist_ok=True)


def empty():
    bpy.ops.wm.read_factory_settings(use_empty=True)


def box(name, size, place, material):
    bpy.ops.mesh.primitive_cube_add(size=1, location=place)
    thing = bpy.context.object
    thing.name = name
    thing.scale = size
    bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
    thing.data.materials.append(material)
    return thing


def colour(name, rgb):
    material = bpy.data.materials.new(name)
    material.diffuse_color = (*rgb, 1)
    return material


empty()
wood = colour("Wood", (0.35, 0.2, 0.1))
box("Table_Top", (1.2, 0.7, 0.04), (0, 0, 0.72), wood)
for number, (x, y) in enumerate(((-0.55, -0.3), (0.55, -0.3), (-0.55, 0.3), (0.55, 0.3)), 1):
    box(f"Table_Leg_{number}", (0.06, 0.06, 0.70), (x, y, 0.35), wood)
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(here, "table.blend"))

# The stool has faults on purpose: 100 times too large, sunk into the floor, too many triangles,
# four materials, one loose part and faces that point inwards.
empty()
for number in range(3):
    colour(f"Spare_{number}", (0.1 * number, 0.2, 0.2))
bpy.ops.mesh.primitive_cylinder_add(vertices=256, radius=18, depth=4, location=(0, 0, 21))
seat = bpy.context.object
seat.name = "Cylinder.007"
mesh = bmesh.new()
mesh.from_mesh(seat.data)
bmesh.ops.subdivide_edges(mesh, edges=mesh.edges[:], cuts=6, use_grid_fill=True)
bmesh.ops.reverse_faces(mesh, faces=mesh.faces[:])
mesh.to_mesh(seat.data)
mesh.free()
for material in bpy.data.materials:
    seat.data.materials.append(material)
for number, face in enumerate(seat.data.polygons):
    face.material_index = number % 3
bpy.ops.mesh.primitive_cylinder_add(vertices=64, radius=3, depth=40, location=(0, 0, 0))
bpy.ops.mesh.primitive_cube_add(size=1, location=(60, 0, 5))
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(here, "stool.blend"))
bpy.ops.export_scene.gltf(filepath=os.path.join(here, "stool.glb"), export_format="GLB")
