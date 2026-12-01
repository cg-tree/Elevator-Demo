repos:
	mkdir repos
clone:repos
	cd repos && bash ../scripts/clone-repos
checkpoint:
	cd repos && bash ../scripts/checkpoint-repos > ../checkpoint
clean:
	rm -rf repos
	
