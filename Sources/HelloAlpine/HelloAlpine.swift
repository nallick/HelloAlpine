//
// HelloAlpine.swift
//
// Copyright © 2025 Nick Nallick. Licensed under the MIT License.
//

import Logging

@main
struct HelloAlpine {

    static func main() async {
        let logger = Logger(label: "main")

        logger.info("Hello from Alpine")

        // Pause so you can exec into the running container and look around. Note: alpine doesn't install bash by default so this is currently only two seconds.
        try? await Task.sleep(for: .seconds(2))

        logger.info("Goodbye")
    }
}
