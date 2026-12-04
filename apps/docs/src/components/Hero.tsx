import { motion, useReducedMotion } from "framer-motion";
import { Download } from "lucide-react";
import { CommandBlock } from "./CommandBlock";
import { PlatformOrbit } from "./PlatformOrbit";

interface StarConfig {
  id: number;
  top: string;
  left: string;
  size: number;
  type: "sparkle" | "dot";
  duration: number;
  delay: number;
  colorClass: string;
  glow?: boolean;
}

const HERO_STARS: StarConfig[] = [
  // Top-left cluster
  {
    id: 1,
    top: "10%",
    left: "12%",
    size: 14,
    type: "sparkle",
    duration: 4.2,
    delay: 0.2,
    colorClass: "text-primary-400",
    glow: true,
  },
  {
    id: 2,
    top: "18%",
    left: "6%",
    size: 4,
    type: "dot",
    duration: 3.8,
    delay: 0.8,
    colorClass: "bg-white",
    glow: true,
  },
  {
    id: 3,
    top: "28%",
    left: "18%",
    size: 12,
    type: "sparkle",
    duration: 4.6,
    delay: 1.5,
    colorClass: "text-primary-300",
    glow: true,
  },
  {
    id: 4,
    top: "8%",
    left: "28%",
    size: 3,
    type: "dot",
    duration: 5.0,
    delay: 2.1,
    colorClass: "bg-primary-200",
  },
  {
    id: 5,
    top: "38%",
    left: "8%",
    size: 5,
    type: "dot",
    duration: 3.6,
    delay: 0.4,
    colorClass: "bg-primary-400",
    glow: true,
  },

  // Top-right cluster
  {
    id: 6,
    top: "12%",
    left: "86%",
    size: 16,
    type: "sparkle",
    duration: 4.8,
    delay: 0.5,
    colorClass: "text-primary-400",
    glow: true,
  },
  {
    id: 7,
    top: "22%",
    left: "76%",
    size: 4,
    type: "dot",
    duration: 4.0,
    delay: 1.2,
    colorClass: "bg-white",
    glow: true,
  },
  {
    id: 8,
    top: "8%",
    left: "68%",
    size: 12,
    type: "sparkle",
    duration: 5.2,
    delay: 2.4,
    colorClass: "text-primary-300",
  },
  {
    id: 9,
    top: "32%",
    left: "92%",
    size: 5,
    type: "dot",
    duration: 3.7,
    delay: 1.8,
    colorClass: "bg-primary-400",
    glow: true,
  },
  {
    id: 10,
    top: "16%",
    left: "95%",
    size: 3,
    type: "dot",
    duration: 4.4,
    delay: 0.9,
    colorClass: "bg-white",
  },

  // Mid section sides
  {
    id: 11,
    top: "50%",
    left: "4%",
    size: 14,
    type: "sparkle",
    duration: 4.5,
    delay: 1.1,
    colorClass: "text-primary-300",
    glow: true,
  },
  {
    id: 12,
    top: "58%",
    left: "15%",
    size: 4,
    type: "dot",
    duration: 3.9,
    delay: 2.0,
    colorClass: "bg-white",
  },
  {
    id: 13,
    top: "48%",
    left: "94%",
    size: 14,
    type: "sparkle",
    duration: 4.3,
    delay: 1.6,
    colorClass: "text-primary-400",
    glow: true,
  },
  {
    id: 14,
    top: "60%",
    left: "84%",
    size: 5,
    type: "dot",
    duration: 5.1,
    delay: 0.7,
    colorClass: "bg-primary-300",
    glow: true,
  },

  // Lower section
  {
    id: 15,
    top: "75%",
    left: "10%",
    size: 12,
    type: "sparkle",
    duration: 4.0,
    delay: 0.3,
    colorClass: "text-primary-400",
    glow: true,
  },
  {
    id: 16,
    top: "84%",
    left: "22%",
    size: 4,
    type: "dot",
    duration: 4.7,
    delay: 2.6,
    colorClass: "bg-white",
  },
  {
    id: 17,
    top: "92%",
    left: "8%",
    size: 3,
    type: "dot",
    duration: 3.5,
    delay: 1.4,
    colorClass: "bg-primary-400",
  },
  {
    id: 18,
    top: "72%",
    left: "88%",
    size: 15,
    type: "sparkle",
    duration: 4.9,
    delay: 1.0,
    colorClass: "text-primary-300",
    glow: true,
  },
  {
    id: 19,
    top: "86%",
    left: "76%",
    size: 4,
    type: "dot",
    duration: 4.1,
    delay: 2.2,
    colorClass: "bg-primary-400",
    glow: true,
  },
  {
    id: 20,
    top: "94%",
    left: "90%",
    size: 3,
    type: "dot",
    duration: 5.3,
    delay: 0.6,
    colorClass: "bg-white",
  },

  // Center subtle accents
  {
    id: 21,
    top: "6%",
    left: "48%",
    size: 10,
    type: "sparkle",
    duration: 5.0,
    delay: 2.8,
    colorClass: "text-primary-300",
  },
  {
    id: 22,
    top: "88%",
    left: "46%",
    size: 4,
    type: "dot",
    duration: 4.2,
    delay: 1.7,
    colorClass: "bg-primary-400",
    glow: true,
  },
];

function HeroStars() {
  const shouldReduceMotion = useReducedMotion();

  return (
    <div
      className="absolute inset-0 overflow-hidden pointer-events-none z-[1]"
      aria-hidden="true"
    >
      {HERO_STARS.map((star) => (
        <motion.div
          key={star.id}
          className={`absolute ${
            star.type === "sparkle"
              ? `${star.colorClass} ${star.glow ? "drop-shadow-[0_0_8px_rgba(17,238,249,0.8)]" : ""}`
              : `rounded-full ${star.colorClass} ${star.glow ? "shadow-[0_0_10px_rgba(17,238,249,0.9),0_0_20px_rgba(17,238,249,0.4)]" : ""}`
          }`}
          style={{
            top: star.top,
            left: star.left,
            width: `${star.size}px`,
            height: `${star.size}px`,
            opacity: shouldReduceMotion ? 0.5 : undefined,
          }}
          animate={
            shouldReduceMotion
              ? undefined
              : {
                  opacity: [0.35, 1, 0.35],
                  scale: [0.8, 1.25, 0.8],
                }
          }
          transition={
            shouldReduceMotion
              ? undefined
              : {
                  duration: star.duration,
                  delay: star.delay,
                  repeat: Infinity,
                  ease: "easeInOut",
                }
          }
        >
          {star.type === "sparkle" && (
            <svg
              viewBox="0 0 24 24"
              fill="currentColor"
              className="w-full h-full"
            >
              <path d="M12 0L14.5 9.5L24 12L14.5 14.5L12 24L9.5 14.5L0 12L9.5 9.5Z" />
            </svg>
          )}
        </motion.div>
      ))}
    </div>
  );
}

export function Hero() {
  // Animation container for staggered children
  const containerVariants = {
    hidden: {},
    visible: {
      transition: {
        staggerChildren: 0.15,
      },
    },
  };

  const itemVariants = {
    hidden: { opacity: 0, y: 20 },
    visible: {
      opacity: 1,
      y: 0,
      transition: { duration: 0.6, ease: "easeOut" },
    },
  };

  return (
    <section className="relative flex min-h-[600px] flex-col items-center justify-center overflow-hidden py-20 text-center sm:min-h-[600px] md:py-28">
      {/* Star animation background layer */}
      <HeroStars />

      {/* Background grids/glows */}
      <div className="absolute inset-0 bg-[linear-gradient(to_right,#1f29370a_1px,transparent_1px),linear-gradient(to_bottom,#1f29370a_1px,transparent_1px)] bg-[size:4rem_4rem] [mask-image:radial-gradient(ellipse_60%_50%_at_50%_0%,#000_70%,transparent_100%)] pointer-events-none" />
      <div className="pointer-events-none absolute left-1/2 top-1/2 h-[420px] w-[min(80vw,42rem)] -translate-x-1/2 -translate-y-1/2 rounded-full bg-gradient-to-br from-primary-500/10 via-cyan-400/5 to-blue-500/10 blur-[100px]" />

      <motion.div
        variants={containerVariants}
        initial="hidden"
        animate="visible"
        className="relative z-10 mx-auto max-w-5xl px-6"
      >
        <motion.h1
          variants={itemVariants}
          className="mb-6 text-4xl font-bold tracking-[-0.06em] text-white sm:text-6xl md:text-7xl"
        >
          MEDIA, FROM <br className="hidden sm:block" />
          <em
            className="bg-gradient-to-r from-primary-300 via-primary-400 to-sky-300 bg-clip-text font-serif italic text-transparent"
            style={{ fontFamily: '"Sentient", Georgia, serif' }}
          >
            EVERYWHERE.
          </em>
        </motion.h1>

        {/* Subtitle */}
        <motion.p
          variants={itemVariants}
          className="mx-auto mb-8 max-w-2xl text-base leading-relaxed text-zinc-400 sm:text-lg"
        >
          Save video and audio from YouTube, X, Facebook, and many more sites
          with one clean desktop app for{" "}
          <span className="font-medium text-zinc-200">Linux</span> and{" "}
          <span className="font-medium text-zinc-200">Windows</span>.
        </motion.p>

        <motion.p
          variants={itemVariants}
          className="mb-8 text-xs text-zinc-500"
        >
          Example platforms · support depends on each site and may change ·{" "}
          <a
            href="https://github.com/yt-dlp/yt-dlp/blob/master/supportedsites.md"
            target="_blank"
            rel="noopener noreferrer"
            className="text-primary-300 underline decoration-primary-400/30 underline-offset-4 transition hover:text-primary-200"
          >
            browse yt-dlp extractors
          </a>
        </motion.p>

        <PlatformOrbit />

        {/* Install command mockup (Linux quick-install) */}
        <motion.div
          variants={itemVariants}
          className="mb-3 mt-8 w-full sm:mt-6"
        >
          <CommandBlock command="curl -fsSL https://raw.githubusercontent.com/kevelino/tuberip/main/install.sh | sh" />
        </motion.div>
        <motion.p
          variants={itemVariants}
          className="mb-8 font-mono text-xs text-zinc-500"
        >
          Linux one-liner · Windows installer available below ↓
        </motion.p>

        {/* CTA */}
        <motion.div
          variants={itemVariants}
          className="flex flex-col items-center justify-center gap-4 sm:flex-row"
        >
          <a
            href="#download"
            className="inline-flex w-full items-center justify-center space-x-2 rounded-xl bg-gradient-to-r from-primary-600 to-primary-700 px-8 py-3.5 font-mono text-sm font-bold text-white shadow-lg shadow-primary-500/20 transition duration-200 hover:-translate-y-0.5 hover:from-primary-500 hover:to-primary-600 hover:shadow-primary-500/30 sm:w-auto"
          >
            <Download className="w-4 h-4" />
            <span>Download Now</span>
          </a>
        </motion.div>
      </motion.div>
    </section>
  );
}
