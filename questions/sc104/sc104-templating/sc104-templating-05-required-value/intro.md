Some values have no sensible default. `required "message" .Values.x` stops rendering with your message when the value is empty, instead of producing a broken object.
