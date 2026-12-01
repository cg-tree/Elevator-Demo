repos:
	mkdir repos
clone:repos
	cd repos && bash ../scripts/clone-repos

clean:
	rm -rf repos
	
