class_name MothAttackShape

static func cone(radius, arc_degrees, offset_deg, segments) -> ConvexPolygonShape2D:
	# radius: Distance from the center point to the arc
	# arc_degrees: Degrees the arc is
	# offset_deg: Center point of the arc
	# segments: Number of segments of the arc
	var shape := ConvexPolygonShape2D.new() # The actual shape
	var pts := PackedVector2Array([Vector2.ZERO]) # The points of the shape (empty)
	var start := deg_to_rad(offset_deg - arc_degrees * 0.5) # The starting point to make the arc
	var count : int = max(2, segments) # Minimum 2 points
	for i in count + 1: # Always 1 more point in an arc than the number of segments
		var a := start + (deg_to_rad(arc_degrees)) * (float(i) / float(count))
		# Start of the arc + (total radians of the arc * (current point / total points)
		pts.append(Vector2(cos(a), sin(a)) * radius) # find the coords of the point based on the angle
	shape.points = pts # Set the shape's points
	return shape # Return the finished shape
	
static func circle(radius: float) -> CircleShape2D:
	var shape := CircleShape2D.new()
	shape.radius = radius
	return shape
