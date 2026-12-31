Class {
	#name : 'FramebufferOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
FramebufferOpenGLRudesheimTest >> testEmpty [
	self
		should:
		[
			self context
				newGLFramebufferWithColors:	{}
				depth:	{}.
		]
		raise:	Rudesheim OpenGL Native Error FramebufferIncomplete.
]

{ #category : 'tests' }
FramebufferOpenGLRudesheimTest >> testForeignAttributeBuffer [
	|
		other
		target
		buffer
	|

	other := Rudesheim OpenGL Context offscreen.
	[
		buffer :=
			other
				newGLBufferWith:	#( -1 -1 0 3 -1 0 -1 3 0 )
				elementType:	TFBasicType float.

		target := self newTarget.

		self
			should:
			[
				target
					draw:	Rudesheim OpenGL DrawMode Triangles
					elements:
					(
						1
							to:	3
					)
					program:	self newProgramWithColor
					arguments:
					{
						Color red.
						buffer
					}
					state:	Rudesheim OpenGL RenderState default.
			]
			raise:	Rudesheim OpenGL Native Error ForeignContext.
	]
		ensure:
		[
			other releaseRudesheim.
		].
]

{ #category : 'tests' }
FramebufferOpenGLRudesheimTest >> testForeignColor [
	|
		other
		texture
	|

	other := Rudesheim OpenGL Context offscreen.
	[
		texture :=
			other
				newGLTextureExtent:	2 @ 2.

		self
			should:
			[
				self context
					newGLFramebufferWithColors:
					{
						texture
					}
					depth:	{}.
			]
			raise:	Rudesheim OpenGL Native Error ForeignContext.
	]
		ensure:
		[
			other releaseRudesheim.
		].
]

{ #category : 'tests' }
FramebufferOpenGLRudesheimTest >> testForeignDepth [
	|
		other
		renderbuffer
	|

	other := Rudesheim OpenGL Context offscreen.
	[
		renderbuffer :=
			other
				newGLDepthRenderbufferExtent:	2 @ 2.

		self
			should:
			[
				self context
					newGLFramebufferWithColors:
					{
						self context
							newGLTextureExtent:	2 @ 2
					}
					depth:
					{
						renderbuffer
					}.
			]
			raise:	Rudesheim OpenGL Native Error ForeignContext.
	]
		ensure:
		[
			other releaseRudesheim.
		].
]

{ #category : 'tests' }
FramebufferOpenGLRudesheimTest >> testForeignElementBuffer [
	|
		other
		target
		indices
	|

	other := Rudesheim OpenGL Context offscreen.
	[
		indices :=
			other
				newGLBufferWith:	#( 0 1 2 )
				elementType:	TFBasicType uint.

		target := self newTarget.

		self
			should:
			[
				target
					draw:	Rudesheim OpenGL DrawMode Triangles
					elements:	indices
					program:	self newProgramWithColor
					arguments:
					{
						Color red.
						self newPoints
					}
					state:	Rudesheim OpenGL RenderState default.
			]
			raise:	Rudesheim OpenGL Native Error ForeignContext.
	]
		ensure:
		[
			other releaseRudesheim.
		].
]

{ #category : 'tests' }
FramebufferOpenGLRudesheimTest >> testForeignProgram [
	|
		other
		target
		program
	|

	other := Rudesheim OpenGL Context offscreen.
	[
		program :=
			other
				newGLProgramVertex:	'void main() { gl_Position = vec4( position, 1.0 ); }'
				fragment:	'void main() { gl_FragColor = tint; }'
				uniformTypes:
				{
					Rudesheim OpenGL ElementType Vector4
						named:	'tint'
				}
				attributeTypes:
				{
					Rudesheim OpenGL ElementType Vector3
						named:	'position'
				}.

		target := self newTarget.

		self
			should:
			[
				target
					draw:	Rudesheim OpenGL DrawMode Triangles
					elements:
					(
						1
							to:	3
					)
					program:	program
					arguments:
					{
						Color red.
						self newPoints
					}
					state:	Rudesheim OpenGL RenderState default.
			]
			raise:	Rudesheim OpenGL Native Error ForeignContext.
	]
		ensure:
		[
			other releaseRudesheim.
		].
]

{ #category : 'tests' }
FramebufferOpenGLRudesheimTest >> testForeignSampler [
	|
		other
		texture
		target
		program
	|

	other := Rudesheim OpenGL Context offscreen.
	[
		texture :=
			other
				newGLTextureExtent:	2 @ 2.

		target := self newTarget.

		program :=
			self context
				newGLProgramVertex:	'void main() { gl_Position = vec4( position, 1.0 ); }'
				fragment:	'void main() { gl_FragColor = texture2D( image, vec2( 0.5 ) ); }'
				uniformTypes:
				{
					Rudesheim OpenGL ElementType Sampler2D
						named:	'image'
				}
				attributeTypes:
				{
					Rudesheim OpenGL ElementType Vector3
						named:	'position'
				}.

		self
			should:
			[
				target
					draw:	Rudesheim OpenGL DrawMode Triangles
					elements:
					(
						1
							to:	3
					)
					program:	program
					arguments:
					{
						texture.
						self newPoints
					}
					state:	Rudesheim OpenGL RenderState default.
			]
			raise:	Rudesheim OpenGL Native Error ForeignContext.
	]
		ensure:
		[
			other releaseRudesheim.
		].
]

{ #category : 'tests' }
FramebufferOpenGLRudesheimTest >> testNamespace [
	self
		assert:	Rudesheim OpenGL Framebuffer Window name
		equals:	#WindowFramebufferOpenGLRudesheim.
]

{ #category : 'tests' }
FramebufferOpenGLRudesheimTest >> testTwoColors [
	|
		first
		second
		target
		program
	|

	first :=
		self context
			newGLTextureExtent:	2 @ 2.

	second :=
		self context
			newGLTextureExtent:	2 @ 2.

	target :=
		self context
			newGLFramebufferWithColors:
			{
				first.
				second
			}
			depth:	{}.

	program :=
		self context
			newGLProgramVertex:	'void main() { gl_Position = vec4( position, 1.0 ); }'
			fragment:	'void main() { gl_FragData[0] = vec4( 1.0, 0.0, 0.0, 1.0 ); gl_FragData[1] = vec4( 0.0, 1.0, 0.0, 1.0 ); }'
			uniformTypes:	#(  )
			attributeTypes:
			{
				Rudesheim OpenGL ElementType Vector3
					named:	'position'
			}.

	target
		clearColor:	Color black.

	target
		draw:	Rudesheim OpenGL DrawMode Triangles
		elements:
		(
			1
				to:	3
		)
		program:	program
		arguments:
		{
			self newPoints
		}
		state:	Rudesheim OpenGL RenderState default.

	self
		assertFirstPixelOf:	target
		is:	Color red.

	self
		assertFirstPixelOf:
		(
			self context
				newGLFramebufferWithColors:
				{
					second
				}
				depth:	{}
		)
		is:	Color green.
]
