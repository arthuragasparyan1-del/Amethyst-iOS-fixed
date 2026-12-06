- (void)touchesMoved:(NSSet *)touches withEvent:(UIEvent *)event
{
    [super touchesMoved:touches withEvent:event];

    for (UITouch *touch in touches) {

        // Handle physical mouse / indirect pointer movement
        if (touch.type == UITouchTypeIndirectPointer) {
            if (!isGrabbing) {
                CGPoint point = [touch locationInView:self.rootView];
                [self sendTouchPoint:point withEvent:ACTION_MOVE];
            }
            continue;
        }

        // Handle normal touchscreen movement
        if (self.hotbarTouch != touch &&
            [self isTouchInactive:self.primaryTouch]) {
            self.primaryTouch = touch;
            [self sendTouchEvent:touch
                    withUIEvent:event
                      withEvent:ACTION_DOWN];
        }

        [self sendTouchEvent:touch
                withUIEvent:event
                  withEvent:ACTION_MOVE];
    }
}
