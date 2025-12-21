module ApplicationHelper
	# Render an image tag that references the compiled asset URL path directly.
	# In production with `config.assets.compile = false`, calling `image_tag 'foo.jpg'`
	# may raise if the logical asset isn't found in the manifest. Using this helper
	# avoids server-side asset lookups; the browser will get a 404 for a missing
	# image instead of the app raising a 500 during render.
	def static_image_tag(logical_filename, **options)
		src = File.join('/assets', logical_filename)
		image_tag(src, **options)
	end
end
