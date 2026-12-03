repos:
	mkdir repos;

refresh-repos-list:
	cat repos-list | bash scripts/mk-clone-repos > scripts/clone-repos

clone:repos refresh-repos-list
	cd repos && bash ../scripts/clone-repos

checkpoint:repos refresh-repos-list
	cd repos && bash ../scripts/checkpoint-repos > ../checkpoint && \
		cat ../checkpoint | bash ../scripts/mk-restore-checkpoint > ../scripts/restore-checkpoint 

restore-checkpoint:
	cd repos && bash ../scripts/restore-checkpoint

clean:
	rm -rf repos

# Kill java processes from a previous run, if any exist. Ignores any error pkill returns.
stop:
	-pkill -f "java -cp out"

build: build-doors build-command-center build-control-center build-passenger-facing-devices build-motion-mechanics build-elevator-controller
	echo "success"

run:run-router build
	sleep 3 && make run-subsystems #ensures router is running before launching subsystems

run-subsystems:run-motion-mechanics run-doors run-command-center run-control-center run-passenger-facing-devices run-elevator-controller
	echo "running-subsystems"

build-motion-mechanics:
	cd repos/Elevator-Motion* && make -f ../../builds/Elevator-Motion* build

build-elevator-controller:
	cd repos/Elevator-ElevatorController && make -f ../../builds/Elevator-ElevatorController build

build-command-center:
	cd repos/Elevator-CommandCenter-fork && make -f ../../builds/Elevator-CommandCenter-fork command-center

build-control-center:
	cd repos/Elevator-ControlCenter-fork && make -f ../../builds/Elevator-ControlCenter-fork build

build-passenger-facing-devices:
	cd repos/CS-481-T10-Elevator-Project && make -f ../../builds/CS-481-T10-Elevator-Project build

run-passenger-facing-devices:
	(cd repos/CS-481-T10-Elevator-Project && make -f ../../builds/CS-481-T10-Elevator-Project run-cabin &)
	(cd repos/CS-481-T10-Elevator-Project && make -f ../../builds/CS-481-T10-Elevator-Project run-hall &)

run-control-center:
	(cd repos/Elevator-ControlCenter-fork && make -f ../../builds/Elevator-ControlCenter-fork run &)

run-command-center:
	(cd repos/Elevator-CommandCenter-fork && make -f ../../builds/Elevator-CommandCenter-fork run-command-center PORT=7150 &)

build-doors:
	cd repos/ecs-team9 && make -f ../../builds/ecs-team9 door

run-doors:
	(cd repos/ecs-team9 && make -f ../../builds/ecs-team9 run-door PORT="7150" &)

run-elevator-controller:
	(cd repos/Elevator-ElevatorController && make -f ../../builds/Elevator-ElevatorController run-manager &)
	

run-motion-mechanics:
	(cd repos/Elevator-Motion-Simulations-Mechanics && make -f ../../builds/Elevator-Motion-Simulations-Mechanics run-motion-mechanics &)

run-router:build-elevator-controller
	(cd repos/Elevator-ElevatorController && make -f ../../builds/Elevator-ElevatorController run-router &)

