Class {
	#name : 'BasicOpenGLRudesheimTest',
	#superclass : 'TestCase',
	#instVars : [
		'context'
	],
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'testing' }
BasicOpenGLRudesheimTest class >> isAbstract [
	^ self = BasicOpenGLRudesheimTest.
]

{ #category : 'asserting' }
BasicOpenGLRudesheimTest >> assertFirstPixelOf: aFramebufferOpenGLRudesheim
is: aColor [
	self
		assert:
		(
			aFramebufferOpenGLRudesheim readPixels
				copyFrom:	1
				to:	4
		) asArray
		equals:
		(
			{
				aColor red.
				aColor green.
				aColor blue.
				aColor alpha
			}
				collect:
				[ :each |
					( each * 255 ) rounded.
				]
		).
]

{ #category : 'accessing' }
BasicOpenGLRudesheimTest >> context [
	^ context.
]

{ #category : 'building' }
BasicOpenGLRudesheimTest >> fill: aFramebufferOpenGLRudesheim
color: aColor
state: aRenderStateOpenGLRudesheim [
	aFramebufferOpenGLRudesheim
		draw:	Rudesheim OpenGL DrawMode Triangles
		elements:
		(
			1
				to:	3
		)
		program:	self newProgramWithColor
		arguments:
		{
			aColor.
			self newPoints
		}
		state:	aRenderStateOpenGLRudesheim.
]

{ #category : 'building' }
BasicOpenGLRudesheimTest >> newPoints [
	"one triangle covering the whole target"
	^ self context
		newGLBufferWith:	#( -1 -1 0 3 -1 0 -1 3 0 )
		elementType:	TFBasicType float.
]

{ #category : 'building' }
BasicOpenGLRudesheimTest >> newProgramWithColor [
	^ self context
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
BasicOpenGLRudesheimTest >> newTarget [
	^ self context
		newGLFramebufferWithColors:
		{
			self context
				newGLTextureExtent:	2 @ 2
		}
		depth:
		{
			self context
				newGLDepthRenderbufferExtent:	2 @ 2
		}.
]

{ #category : 'running' }
BasicOpenGLRudesheimTest >> setUp [
	super setUp.
	context := Rudesheim OpenGL Context offscreen.
]

{ #category : 'running' }
BasicOpenGLRudesheimTest >> tearDown [
	context releaseRudesheim.
	super tearDown.
]
