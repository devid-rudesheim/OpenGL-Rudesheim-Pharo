Class {
	#name : 'OpenGLRudesheimTest',
	#superclass : 'TestCase',
	#instVars : [
		'context'
	],
	#category : 'Rudesheim-OpenGL-Tests',
	#package : 'Rudesheim-OpenGL-Tests'
}

{ #category : 'asserting' }
OpenGLRudesheimTest >> assertPixelsOf: aFramebufferOpenGLRudesheim
are: aColor [
	|
		pixels
		expected
	|

	expected :=
	{
		aColor red.
		aColor green.
		aColor blue.
		aColor alpha
	}
		collect:
		[ :each |
			( each * 255 ) rounded.
		].

	pixels := aFramebufferOpenGLRudesheim readPixels.

	self
		assert:	pixels size
		equals:	aFramebufferOpenGLRudesheim extent x * aFramebufferOpenGLRudesheim extent y * 4.

	1
		to:	pixels size
		by:	4
		do:
		[ :each |
			self
				assert:
				(
					pixels
						copyFrom:	each
						to:	each + 3
				) asArray
				equals:	expected.
		].
]

{ #category : 'accessing' }
OpenGLRudesheimTest >> context [
	^ context.
]

{ #category : 'building' }
OpenGLRudesheimTest >> fullScreenPoints: aDepthNumber [
	"two triangles covering the whole target"
	^
	{
		-1.
		-1.
		aDepthNumber.
		1.
		-1.
		aDepthNumber.
		1.
		1.
		aDepthNumber.
		-1.
		-1.
		aDepthNumber.
		1.
		1.
		aDepthNumber.
		-1.
		1.
		aDepthNumber
	}.
]

{ #category : 'building' }
OpenGLRudesheimTest >> newFillProgram [
	^ context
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
]

{ #category : 'building' }
OpenGLRudesheimTest >> newTarget [
	^ context
		newGLFramebufferWithColors:
		{
			context
				newGLTextureExtent:	4 @ 4
		}
		depth:
		{
			context
				newGLDepthRenderbufferExtent:	4 @ 4
		}.
]

{ #category : 'building' }
OpenGLRudesheimTest >> bytesOf: aColor [
	|
		bytes
	|

	bytes :=
		ByteArray
			new:	16.

	{
		aColor red.
		aColor green.
		aColor blue.
		aColor alpha
	}
		withIndexDo:
		[ :each :index |
			bytes
				float32AtOffset:	( index - 1 ) * 4
				put:	each asFloat.
		].

	^ bytes.
]

{ #category : 'running' }
OpenGLRudesheimTest >> setUp [
	super setUp.
	context := Rudesheim OpenGL Context offscreen.
]

{ #category : 'running' }
OpenGLRudesheimTest >> tearDown [
	context releaseRudesheim.
	super tearDown.
]

{ #category : 'tests' }
OpenGLRudesheimTest >> testArgumentCountMismatch [
	|
		target
		program
	|

	target := self newTarget.
	program := self newFillProgram.

	self
		should:
		[
			target
				draw:	Rudesheim OpenGL DrawMode Triangles
				elements:
				(
					1
						to:	6
				)
				program:	program
				arguments:
				{
					Color red
				}
				state:	Rudesheim OpenGL RenderState default.
		]
		raise:	Rudesheim OpenGL Native Error ArgumentCountMismatch.
]

{ #category : 'tests' }
OpenGLRudesheimTest >> testArgumentTypeMismatch [
	|
		target
		program
		points
	|

	target := self newTarget.
	program := self newFillProgram.

	points :=
		self context
			newGLBufferWith:
			(
				self
					fullScreenPoints:	0
			)
			elementType:	TFBasicType float.

	{
		{
			points.
			Color red
		}.
		{
			points.
			points
		}.
		{
			Color red.
			Color red
		}.
		{
			#( 1 0 0 ).
			points
		}
	}
		do:
		[ :each |
			self
				should:
				[
					target
						draw:	Rudesheim OpenGL DrawMode Triangles
						elements:
						(
							1
								to:	6
						)
						program:	program
						arguments:	each
						state:	Rudesheim OpenGL RenderState default.
				]
				raise:	Rudesheim OpenGL Native Error ArgumentTypeMismatch.
		].
]

{ #category : 'tests' }
OpenGLRudesheimTest >> testClear [
	|
		target
	|

	target := self newTarget.

	target
		clearColor:	Color blue
		depth:	1.

	self
		assertPixelsOf:	target
		are:	Color blue.
]

{ #category : 'tests' }
OpenGLRudesheimTest >> testDepthTest [
	|
		target
		program
		near
		far
	|

	target := self newTarget.
	program := self newFillProgram.

	near :=
		self context
			newGLBufferWith:
			(
				self
					fullScreenPoints:	-0.5
			)
			elementType:	TFBasicType float.

	far :=
		self context
			newGLBufferWith:
			(
				self
					fullScreenPoints:	0.5
			)
			elementType:	TFBasicType float.

	target
		clearColor:	Color black
		depth:	1.

	{
		( near -> Color red ).
		( far -> Color green )
	}
		do:
		[ :each |
			target
				draw:	Rudesheim OpenGL DrawMode Triangles
				elements:
				(
					1
						to:	6
				)
				program:	program
				arguments:
				{
					each value.
					each key
				}
				state:	Rudesheim OpenGL RenderState default depthTested.
		].

	self
		assertPixelsOf:	target
		are:	Color red.

	target
		draw:	Rudesheim OpenGL DrawMode Triangles
		elements:
		(
			1
				to:	6
		)
		program:	program
		arguments:
		{
			Color green.
			far
		}
		state:	Rudesheim OpenGL RenderState default.

	self
		assertPixelsOf:	target
		are:	Color green.
]

{ #category : 'tests' }
OpenGLRudesheimTest >> testDrawNamedMembersOfFFIStructure [
	|
		vertices
		program
		target
	|

	vertices :=
		self context
			newGLBufferWith:	#( #(-1 -1) #(3 -1) #(-1 3) )
			elementType:	PointOpenGLRudesheimTestStructure.

	program :=
		self context
			newGLProgramVertex:	'void main() { gl_Position = vec4( across, up, 0.0, 1.0 ); }'
			fragment:	'void main() { gl_FragColor = vec4( 1.0 ); }'
			uniformTypes:	#(  )
			attributeTypes:
			{
				Rudesheim OpenGL ElementType Float
					named:	'across'.
				Rudesheim OpenGL ElementType Float
					named:	'up'
			}.

	target := self newTarget.

	target
		clearColor:	Color black
		depth:	1.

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
			vertices
				member:	#x.
			vertices
				member:	2
		}
		state:	Rudesheim OpenGL RenderState default.

	self
		assertPixelsOf:	target
		are:	Color white.
]

{ #category : 'tests' }
OpenGLRudesheimTest >> testDrawStructureMembersWithIndices [
	|
		vector
		vertex
		vertices
		indices
		program
		target
	|

	vector :=
		TFStructType
			forClass:	nil
			withMembers:
			{
				TFBasicType float.
				TFBasicType float.
				TFBasicType float
			}.

	vertex :=
		TFStructType
			forClass:	nil
			withMembers:
			{
				vector.
				vector
			}.

	vertices :=
		self context
			newGLBufferWith:
			{
				{
					#( -1 -1 0 ).
					#( 0 1 0 )
				}.
				{
					#( 1 -1 0 ).
					#( 0 1 0 )
				}.
				{
					#( 1 1 0 ).
					#( 0 1 0 )
				}.
				{
					#( -1 1 0 ).
					#( 0 1 0 )
				}
			}
			elementType:	vertex.

	indices :=
		self context
			newGLBufferWith:	#( 0 1 2 0 2 3 )
			elementType:	TFBasicType uint.

	program :=
		self context
			newGLProgramVertex:	'varying vec3 shade; void main() { shade = tone; gl_Position = vec4( position, 1.0 ); }'
			fragment:	'varying vec3 shade; void main() { gl_FragColor = vec4( shade, 1.0 ); }'
			uniformTypes:	#(  )
			attributeTypes:
			{
				Rudesheim OpenGL ElementType Vector3
					named:	'position'.
				Rudesheim OpenGL ElementType Vector3
					named:	'tone'
			}.

	target := self newTarget.

	target
		clearColor:	Color black
		depth:	1.

	target
		draw:	Rudesheim OpenGL DrawMode Triangles
		elements:	indices
		program:	program
		arguments:
		{
			vertices
				member:	1.
			vertices
				member:	2
		}
		state:	Rudesheim OpenGL RenderState default.

	self
		assertPixelsOf:	target
		are:	Color green.
]

{ #category : 'tests' }
OpenGLRudesheimTest >> testDrawWithUniform [
	|
		target
	|

	target := self newTarget.

	target
		clearColor:	Color black
		depth:	1.

	target
		draw:	Rudesheim OpenGL DrawMode Triangles
		elements:
		(
			1
				to:	6
		)
		program:	self newFillProgram
		arguments:
		{
			Color red.
			self context
				newGLBufferWith:
				(
					self
						fullScreenPoints:	0
				)
				elementType:	TFBasicType float
		}
		state:	Rudesheim OpenGL RenderState default.

	self
		assertPixelsOf:	target
		are:	Color red.
]

{ #category : 'tests' }
OpenGLRudesheimTest >> testFramebufferIncomplete [
	self
		should:
		[
			self context
				newGLFramebufferWithColors:
				{
					self context
						newGLTextureExtent:	4 @ 4
				}
				depth:
				{
					self context
						newGLDepthRenderbufferExtent:	2 @ 2
				}.
		]
		raise:	Rudesheim OpenGL Native Error FramebufferIncomplete.
]

{ #category : 'tests' }
OpenGLRudesheimTest >> testNamespace [
	self
		assert:	Rudesheim OpenGL name
		equals:	#OpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Context name
		equals:	#ContextOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Buffer name
		equals:	#BufferOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Framebuffer name
		equals:	#FramebufferOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Program name
		equals:	#ProgramOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Shader name
		equals:	#ShaderOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Parameter name
		equals:	#ParameterOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL AttributeSource name
		equals:	#AttributeSourceOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL OS name
		equals:	#OSOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL OS Mac name
		equals:	#MacOSOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL OS Win name
		equals:	#WinOpenGLRudesheim.
]

{ #category : 'tests' }
OpenGLRudesheimTest >> testNormalizedBytesAndArrayUniform [
	|
		program
		target
	|

	program :=
		self context
			newGLProgramVertex:	'varying vec4 shade; void main() { shade = tone; gl_Position = vec4( position, 1.0 ); }'
			fragment:	'varying vec4 shade; void main() { gl_FragColor = shade * scales[1]; }'
			uniformTypes:
			{
				Rudesheim OpenGL ElementType Vector4
					named:	'scales'
					count:	2
			}
			attributeTypes:
			{
				Rudesheim OpenGL ElementType Vector3
					named:	'position'.
				Rudesheim OpenGL ElementType Vector4
					named:	'tone'
			}.

	target := self newTarget.

	target
		clearColor:	Color black
		depth:	1.

	target
		draw:	Rudesheim OpenGL DrawMode Triangles
		elements:
		(
			1
				to:	6
		)
		program:	program
		arguments:
		{
			{
				Color black.
				Color white
			}.
			self context
				newGLBufferWith:
				(
					self
						fullScreenPoints:	0
				)
				elementType:	TFBasicType float.
			(
				self context
					newGLBufferWith:
					(
						(
							1
								to:	6
						)
							inject:	#(  )
							into:
							[ :all :each |
								all , #( 255 0 255 255 ).
							]
					)
					elementType:	TFBasicType uint8
			) normalized
		}
		state:	Rudesheim OpenGL RenderState default.

	self
		assertPixelsOf:	target
		are:	Color magenta.
]

{ #category : 'tests' }
OpenGLRudesheimTest >> testNotSupportedElementType [
	self
		should:
		[
			self context
				newGLBufferWith:	#( 1 )
				elementType:	TFBasicType sint64.
		]
		raise:	Rudesheim OpenGL Native Error NotSupported.
]

{ #category : 'tests' }
OpenGLRudesheimTest >> testReleasedObject [
	|
		buffer
	|

	buffer :=
		self context
			newGLBufferWith:	#( 1 2 3 )
			elementType:	TFBasicType float.

	buffer releaseRudesheim.

	self
		should:
		[
			buffer name.
		]
		raise:	Rudesheim OpenGL Native Error ReleasedObject.
]

{ #category : 'tests' }
OpenGLRudesheimTest >> testSampler [
	|
		texture
		program
		target
	|

	texture :=
		self context
			newGLTextureExtent:	1 @ 1.

	texture
		replaceWith:	#[0 255 255 255].

	program :=
		self context
			newGLProgramVertex:	'void main() { gl_Position = vec4( position, 1.0 ); }'
			fragment:	'void main() { gl_FragColor = texture2D( picture, vec2( 0.5 ) ); }'
			uniformTypes:
			{
				Rudesheim OpenGL ElementType Sampler2D
					named:	'picture'
			}
			attributeTypes:
			{
				Rudesheim OpenGL ElementType Vector3
					named:	'position'
			}.

	target := self newTarget.

	target
		clearColor:	Color black
		depth:	1.

	target
		draw:	Rudesheim OpenGL DrawMode Triangles
		elements:
		(
			1
				to:	6
		)
		program:	program
		arguments:
		{
			texture.
			self context
				newGLBufferWith:
				(
					self
						fullScreenPoints:	0
				)
				elementType:	TFBasicType float
		}
		state:	Rudesheim OpenGL RenderState default.

	self
		assertPixelsOf:	target
		are:	Color cyan.
]

{ #category : 'tests' }
OpenGLRudesheimTest >> testShaderCompileFailed [
	self
		should:
		[
			self context
				newGLProgramVertex:	'broken'
				fragment:	'void main() { }'
				uniformTypes:	#(  )
				attributeTypes:	#(  ).
		]
		raise:	Rudesheim OpenGL Native Error ShaderCompileFailed.
]

{ #category : 'tests' }
OpenGLRudesheimTest >> testVerticesOutOfRange [
	|
		target
		program
		points
		indices
	|

	target := self newTarget.
	program := self newFillProgram.

	points :=
		self context
			newGLBufferWith:
			(
				self
					fullScreenPoints:	0
			)
			elementType:	TFBasicType float.

	indices :=
		self context
			newGLBufferWith:	#( 0 1 6 )
			elementType:	TFBasicType uint16.

	{
		1
			to:	7.
		indices
	}
		do:
		[ :each |
			self
				should:
				[
					target
						draw:	Rudesheim OpenGL DrawMode Triangles
						elements:	each
						program:	program
						arguments:
						{
							Color red.
							points
						}
						state:	Rudesheim OpenGL RenderState default.
				]
				raise:	Rudesheim OpenGL Native Error VertexOutOfRange.
		].
]

{ #category : 'tests' }
OpenGLRudesheimTest >> testUniformBytesDrawnAgainAfterAChange [
	"the same array, written into between draws, must reach the program"
	|
		program
		target
		points
		tint
	|

	program := self newFillProgram.
	target := self newTarget.

	points :=
		context
			newGLBufferWith:
			(
				self
					fullScreenPoints:	0
			)
			elementType:	TFBasicType float.

	tint :=
		self
			bytesOf:	Color red.

	target
		draw:	Rudesheim OpenGL DrawMode Triangles
		elements:
		(
			1
				to:	6
		)
		program:	program
		arguments:
		{
			tint.
			points
		}
		state:	Rudesheim OpenGL RenderState new.

	target
		draw:	Rudesheim OpenGL DrawMode Triangles
		elements:
		(
			1
				to:	6
		)
		program:	program
		arguments:
		{
			tint.
			points
		}
		state:	Rudesheim OpenGL RenderState new.

	self
		assertPixelsOf:	target
		are:	Color red.

	tint
		replaceFrom:	1
		to:	16
		with:
		(
			self
				bytesOf:	Color green
		).

	target
		draw:	Rudesheim OpenGL DrawMode Triangles
		elements:
		(
			1
				to:	6
		)
		program:	program
		arguments:
		{
			tint.
			points
		}
		state:	Rudesheim OpenGL RenderState new.

	self
		assertPixelsOf:	target
		are:	Color green.

	target
		draw:	Rudesheim OpenGL DrawMode Triangles
		elements:
		(
			1
				to:	6
		)
		program:	program
		arguments:
		{
			Color blue.
			points
		}
		state:	Rudesheim OpenGL RenderState new.

	target
		draw:	Rudesheim OpenGL DrawMode Triangles
		elements:
		(
			1
				to:	6
		)
		program:	program
		arguments:
		{
			tint.
			points
		}
		state:	Rudesheim OpenGL RenderState new.

	self
		assertPixelsOf:	target
		are:	Color green.
]

{ #category : 'tests' }
OpenGLRudesheimTest >> testUniformBytesSentToEachProgram [
	"a uniform belongs to its program, so another program still needs the bytes"
	|
		first
		second
		target
		points
		tint
	|

	first := self newFillProgram.
	second := self newFillProgram.
	target := self newTarget.

	points :=
		context
			newGLBufferWith:
			(
				self
					fullScreenPoints:	0
			)
			elementType:	TFBasicType float.

	tint :=
		self
			bytesOf:	Color red.

	target
		draw:	Rudesheim OpenGL DrawMode Triangles
		elements:
		(
			1
				to:	6
		)
		program:	first
		arguments:
		{
			tint.
			points
		}
		state:	Rudesheim OpenGL RenderState new.

	target
		clearColor:	Color black
		depth:	1.

	target
		draw:	Rudesheim OpenGL DrawMode Triangles
		elements:
		(
			1
				to:	6
		)
		program:	second
		arguments:
		{
			tint.
			points
		}
		state:	Rudesheim OpenGL RenderState new.

	self
		assertPixelsOf:	target
		are:	Color red.
]

{ #category : 'tests' }
OpenGLRudesheimTest >> testUniformBytesSizeMismatch [
	|
		program
		target
		points
	|

	program := self newFillProgram.
	target := self newTarget.

	points :=
		context
			newGLBufferWith:
			(
				self
					fullScreenPoints:	0
			)
			elementType:	TFBasicType float.

	self
		should:
		[
			target
				draw:	Rudesheim OpenGL DrawMode Triangles
				elements:
				(
					1
						to:	6
				)
				program:	program
				arguments:
				{
					ByteArray
						new:	12.
					points
				}
				state:	Rudesheim OpenGL RenderState new.
		]
		raise:	Rudesheim OpenGL Native Error ArgumentTypeMismatch.
]
