import { motion, useReducedMotion } from "framer-motion";
import { Globe2 } from "lucide-react";

type Platform = {
  name: string;
  angle: number;
  color: string;
  path: string;
  shape?: "youtube" | "instagram";
};

const platforms: Platform[] = [
  {
    name: "YouTube",
    angle: 0,
    color: "#ff0033",
    shape: "youtube",
    path: "M23.5 6.2a3 3 0 0 0-2.1-2.1C19.5 3.6 12 3.6 12 3.6s-7.5 0-9.4.5A3 3 0 0 0 .5 6.2 31 31 0 0 0 0 12a31 31 0 0 0 .5 5.8 3 3 0 0 0 2.1 2.1c1.9.5 9.4.5 9.4.5s7.5 0 9.4-.5a3 3 0 0 0 2.1-2.1A31 31 0 0 0 24 12a31 31 0 0 0-.5-5.8ZM9.6 15.6V8.4l6.2 3.6-6.2 3.6Z",
  },
  {
    name: "X",
    angle: 60,
    color: "#f4f4f5",
    path: "M18.9 1.2h3.7l-8.1 9.2L24 22.9h-7.4l-5.8-7.6-6.6 7.6H.5l8.6-9.8L0 1.2h7.6l5.2 6.9 6.1-6.9Zm-1.3 19.5h2L6.5 3.2h-2l13.1 17.5Z",
  },
  {
    name: "Facebook",
    angle: 120,
    color: "#0866ff",
    path: "M13.4 21v-8h2.7l.4-3h-3.1V8.1c0-.9.3-1.5 1.6-1.5H17V3.9c-.4-.1-1.4-.1-2.6-.1-2.6 0-4.4 1.6-4.4 4.6V10H7.1v3H10v8h3.4Z",
  },
  {
    name: "Instagram",
    angle: 180,
    color: "#f472b6",
    shape: "instagram",
    path: "M7 2h10a5 5 0 0 1 5 5v10a5 5 0 0 1-5 5H7a5 5 0 0 1-5-5V7a5 5 0 0 1 5-5Zm0 2.2A2.8 2.8 0 0 0 4.2 7v10A2.8 2.8 0 0 0 7 19.8h10a2.8 2.8 0 0 0 2.8-2.8V7A2.8 2.8 0 0 0 17 4.2H7Z",
  },
  {
    name: "TikTok",
    angle: 240,
    color: "#25f4ee",
    path: "M19.6 6.3a5.5 5.5 0 0 1-3.3-1.1v8.1a6.2 6.2 0 1 1-5.4-6.1v3.3a2.9 2.9 0 1 0 2.1 2.8V1h3.3a5.5 5.5 0 0 0 3.3 5.3v0Z",
  },
  {
    name: "Twitch",
    angle: 300,
    color: "#a970ff",
    path: "M4 2h18v12l-5 5h-4l-3 3H7v-3H3V5l1-3Zm1 2v13h4v3l3-3h5l3-3V4H5Zm5 3h2v5h-2V7Zm5 0h2v5h-2V7Z",
  },
];

function BrandMark({ platform }: { platform: Platform }) {
  return (
    <svg
      viewBox="0 0 24 24"
      aria-hidden="true"
      className="h-5 w-5"
      style={{ color: platform.color }}
    >
      <path d={platform.path} fill="currentColor" />
      {platform.shape === "instagram" && (
        <>
          <circle
            cx="12"
            cy="12"
            r="4"
            fill="none"
            stroke="currentColor"
            strokeWidth="2"
          />
          <circle cx="17.5" cy="6.7" r="1.1" fill="currentColor" />
        </>
      )}
    </svg>
  );
}

export function PlatformOrbit() {
  const reduceMotion = useReducedMotion();

  return (
    <>
      <span className="sr-only">
        Example platforms include YouTube, X, Facebook, Instagram, TikTok, and
        Twitch.
      </span>
      <div
        className="platform-orbit-motion pointer-events-none absolute left-1/2 top-20 z-0 hidden aspect-square w-[min(86vw,32rem)] -translate-x-1/2 sm:block"
        aria-hidden="true"
      >
        <motion.div
          className="absolute inset-[7%] rounded-full border border-dashed border-primary-300/20"
          animate={reduceMotion ? undefined : { rotate: 360 }}
          transition={{ duration: 72, repeat: Infinity, ease: "linear" }}
        >
          <motion.div
            className="absolute left-1/2 top-1/2 -ml-28 -mt-28 text-primary-300/[0.055]"
            animate={reduceMotion ? undefined : { rotate: -360 }}
            transition={{ duration: 120, repeat: Infinity, ease: "linear" }}
          >
            <Globe2 className="h-56 w-56 stroke-[0.7]" />
          </motion.div>
          <div className="absolute inset-[12%] rounded-full border border-primary-400/10" />
          {platforms.map((platform) => (
            <div
              key={platform.name}
              className="absolute inset-0"
              style={{ transform: `rotate(${platform.angle}deg)` }}
            >
              <div
                className="absolute left-1/2 top-0 -translate-x-1/2 -translate-y-1/2 rounded-2xl border border-white/10 bg-zinc-950/90 p-3 shadow-[0_0_28px_rgba(17,238,249,0.12)] backdrop-blur-md"
                style={{ rotate: `${-platform.angle}deg` }}
              >
                <motion.div
                  animate={reduceMotion ? undefined : { rotate: -360 }}
                  transition={{
                    duration: 72,
                    repeat: Infinity,
                    ease: "linear",
                  }}
                >
                  <BrandMark platform={platform} />
                </motion.div>
              </div>
            </div>
          ))}
        </motion.div>
      </div>

      <div
        className="mt-8 flex flex-wrap items-center justify-center gap-2 sm:hidden"
        aria-label="Example supported platforms"
      >
        {platforms.map((platform) => (
          <span
            key={platform.name}
            className="inline-flex items-center gap-2 rounded-full border border-white/10 bg-zinc-900/80 px-3 py-2 text-xs text-zinc-300"
          >
            <BrandMark platform={platform} />
            {platform.name}
          </span>
        ))}
      </div>
    </>
  );
}
