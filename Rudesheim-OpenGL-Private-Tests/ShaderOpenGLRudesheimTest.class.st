Class {
	#name : 'ShaderOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
ShaderOpenGLRudesheimTest >> testCompile [
	|
		shader
	|

	shader :=
		Rudesheim OpenGL Shader
			context:	self context
			kind:	35633
			source:	'void main() { gl_Position = vec4( 0.0 ); }'.

	self
		deny:	shader name
		equals:	0.

	shader releaseRudesheim.
]
