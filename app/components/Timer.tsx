"use client";

import { useState } from "react";

export default function Timer() {
    const [seconds, setSeconds] = useState(0);

    return (
        <div>
            <p>Temps : {seconds}s</p>

            <button
                onClick={() => setSeconds(seconds + 1)}
            >
                Ajouter 1 seconde
            </button>
        </div>
    );
}