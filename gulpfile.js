const gulp = require('gulp')

gulp.task('dist', function (done) {
	const files = gulp.src(
	  [
		'./admin/**',
		'./inc/**',
		'./languages/**',
		"./vendor/**",		
		'./*.php',
		'./*.txt',
	  ], {
		base: './',
		// false を外すと、gulp 5 がテキストとして読み直して .mo などのバイナリが壊れる
		encoding: false
	  }
	)
	files.pipe(gulp.dest("dist/vk-legacy-notice"));
	done();
  });