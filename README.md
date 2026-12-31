# OpenGL-Rudesheim-Pharo

OpenGL for Pharo, structured like OpenCL-Rudesheim-Pharo. macOS (CGL) and Linux (EGL, surfaceless); Windows is not implemented yet. OpenGL 2.1, GLSL 1.20. On Linux, `Context current` wraps EGL contexts only, not GLX ones.

```smalltalk
Metacello new
	repository: 'github://devid-rudesheim/OpenGL-Rudesheim-Pharo:main';
	baseline: 'RudesheimOpenGL';
	load.
```

```smalltalk
| gl context framebuffer program points |
gl := Rudesheim OpenGL.
context := gl Context offscreen.
framebuffer := context
	newGLFramebufferWithColors: { context newGLTextureExtent: 256 @ 256 }
	depth: { context newGLDepthRenderbufferExtent: 256 @ 256 }.
program := context
	newGLProgramVertex: 'void main() { gl_Position = vec4( position, 1.0 ); }'
	fragment: 'void main() { gl_FragColor = tint; }'
	uniformTypes: { gl ElementType Vector4 named: 'tint' }
	attributeTypes: { gl ElementType Vector3 named: 'position' }.
points := context
	newGLBufferWith: #( -1 -1 0  1 -1 0  0 1 0 )
	elementType: TFBasicType float.
framebuffer clearColor: Color black depth: 1.
framebuffer
	draw: gl DrawMode Triangles
	elements: (1 to: 3)
	program: program
	arguments: { Color red. points }
	state: gl RenderState default depthTested.
framebuffer readPixels.
context releaseRudesheim.
```

`arguments:` lists the uniforms first and then the attributes, in the order of `uniformTypes:` and `attributeTypes:`.

A uniform also takes a `ByteArray` of packed 32 bit components (floats, or integers for integer types). It is sent as it is, and only when its contents differ from what the program already holds, so it suits large arrays such as bone palettes.

## Tests

OS specific tests are in their own packages. Load the group `macos-tests` on macOS and `unix-tests` on Linux; `tests` holds the tests that run everywhere.
