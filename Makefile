repos:
	mkdir repos
clone:repos
	cd repos && bash ../scripts/clone-repos
checkpoint:
	cd repos && bash ../scripts/checkpoint-repos > ../checkpoint && \
		cat ../checkpoint | bash ../scripts/mk-restore-checkpoint > ../scripts/restore-checkpoint 
restore-checkpoint:
	cd repos && bash ../scripts/restore-checkpoint

clean:
	rm -rf repos
	
