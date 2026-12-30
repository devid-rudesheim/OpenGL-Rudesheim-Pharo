Class {
	#name : 'Vector2ElementTypeOpenGLRudesheim',
	#superclass : 'Object',
	#traits : 'TShaderTypeOpenGLRudesheim',
	#classTraits : 'TShaderTypeOpenGLRudesheim classTrait',
	#category : 'Rudesheim-OpenGL-Private-ShaderType',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'ShaderType'
}

{ #category : 'accessing' }
Vector2ElementTypeOpenGLRudesheim class >> glslName [
	^ 'vec2'.
]

{ #category : 'accessing' }
Vector2ElementTypeOpenGLRudesheim class >> shaderComponentCount [
	^ 2.
]

{ #category : 'accessing' }
Vector2ElementTypeOpenGLRudesheim class >> uniformSelector [
	^ #uniformPairs:count:values:.
]
