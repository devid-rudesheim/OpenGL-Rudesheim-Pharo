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
