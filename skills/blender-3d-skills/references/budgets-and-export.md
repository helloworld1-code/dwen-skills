# Budgets, textures and export

## Budgets

These are starting points from practice, not limits set by an engine. A number from the project always wins. Test on the weakest device that you want to support.

| For one object | Triangles | Materials | Texture side |
|---|---|---|---|
| Weak phone, or many copies | 1,500 | 1 | 256 px |
| Phone | 5,000 | 2 | 512 px |
| Website | 15,000 | 3 | 1024 px |
| Desktop game | 30,000 | 6 | 2048 px |

- Spend triangles on the outline. Take them away inside, under and behind.
- Use a texture of 2048 px or more only for something large and near.
- Many equal objects should share one mesh and one material.

## Which file

| File | For |
|---|---|
| `.blend` | Editing. Always keep it |
| `.glb` | Games, websites and apps. One file with its textures |
| `.fbx` | An engine or a studio that asks for it |
| `.obj` | A simple shape without animation |
| `.stl` | 3D printing. It holds no colour and no unit. Print programs normally read millimetres, so export with `global_scale=1000` and say so. The check script then shows millimetres, not metres |
| `.usd` | Exchange of whole scenes |

## Before a GLB export

1. glTF uses metres, with Y up. Blender uses Z up, and the exporter turns it when **+Y Up** is on. The front in Blender (-Y) becomes the front in glTF (+Z).
2. The exporter reads the **Principled BSDF** material with plain values or image textures. It does not promise to keep materials made from noise or other pattern nodes. Turn those into images first (bake them), and look at the exported file.
3. Turn on **Apply Modifiers**, or the file will miss them. But an object with shape keys and a modifier then loses its shape keys, without an error. For that object, turn it off, and apply the modifiers before you make the shape keys.
4. Export only what belongs to the model, not the camera, the light or helper objects.
5. Only movement of objects, bones and shape keys is exported. Movement of lights and materials, and physics, is not.
6. Give glass its own object and material.

```python
# Only selected objects are exported. With nothing selected the file is empty, without an error.
bpy.ops.object.select_all(action="DESELECT")
for name in ("Tray", "Tray_Handle_Left", "Tray_Handle_Right"):
    bpy.data.objects[name].select_set(True)
bpy.ops.export_scene.gltf(filepath="tray.glb", export_format="GLB",
                          use_selection=True, export_apply=True, export_yup=True)
```

## For a 3D printer

The object must be closed, with no open edges and no faces that point inwards. Check the thinnest wall against what the printer can do. Ask for that number, because it differs per printer and material.

## Sources

Read on 27 December 2026:

- [Blender 4.5 manual: start options](https://docs.blender.org/manual/en/4.5/advanced/command_line/arguments.html)
- [Blender 4.5 manual: glTF](https://docs.blender.org/manual/en/4.5/addons/import_export/scene_gltf2.html)
- [glTF 2.0 specification, section 3.4: units and axes](https://registry.khronos.org/glTF/specs/2.0/glTF-2.0.html)
- [Blender release notes](https://developer.blender.org/docs/release_notes/). On that day the current version was 5.3. The versions with long support were 4.5, until July 2027, and 5.2, until July 2028

The scripts of this skill were run with Blender 4.5.18 only.
