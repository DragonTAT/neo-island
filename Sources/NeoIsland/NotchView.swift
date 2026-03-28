import AppKit

final class NotchView: NSView {
    private let cornerRadius: CGFloat = 10

    override func draw(_ dirtyRect: NSRect) {
        // Extend rect upward so top corners' rounding is clipped by view bounds
        // Only bottom-left and bottom-right rounded corners remain visible
        let drawRect = NSRect(
            x: bounds.minX,
            y: bounds.minY,
            width: bounds.width,
            height: bounds.height + cornerRadius
        )
        let path = NSBezierPath(roundedRect: drawRect, xRadius: cornerRadius, yRadius: cornerRadius)
        NSColor.black.setFill()
        path.fill()
    }
}
