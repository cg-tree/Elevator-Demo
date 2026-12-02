import Harness.Manager;
import SoftwareBus.SoftwareBus;

/**
 * Starts a Door.
 * Accepts two command line arguments: port (defaults to 7150) and elevator number (defaults to 1).
 */
public class DoorLauncher {
    public static void main(String[] args) {
        int port = args.length > 0 ? Integer.parseInt(args[0]) : 7150;
        int elevator = args.length > 1 ? Integer.parseInt(args[1]) : 1;
        new Manager(new SoftwareBus("127.0.0.1", port), elevator, 3000.0).start();
    }
}
