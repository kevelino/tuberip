export function Footer() {
  return (
    <footer className="mt-20 border-t border-white/[0.06] bg-zinc-950 py-12">
      <div className="mx-auto flex max-w-7xl flex-col items-center justify-between gap-6 px-6 md:flex-row">
        <div className="flex items-center space-x-3">
          <img className="h-8 w-8" src="/tuberip.svg" alt="" />
          <img
            className="h-6 w-auto"
            src="/tuberip-worldmark.svg"
            alt="TubeRip"
          />
        </div>

        <p className="text-xs font-sans text-zinc-500 text-center md:text-left">
          Video and audio downloads across the web.
        </p>

        <div className="flex items-center gap-6 text-sm">
          <a
            href="https://github.com/kevelino/tuberip"
            target="_blank"
            rel="noopener noreferrer"
            className="flex items-center space-x-1.5 text-zinc-400 hover:text-zinc-200 transition-colors"
            title="GitHub Repository"
            aria-label="GitHub Repository"
          >
            <img
              className="w-5 h-5 flex items-center justify-center shadow-md"
              src="/github.svg"
              alt=""
            />
            <span>GitHub</span>
          </a>
          <a
            href="https://discord.com/invite/tuberip"
            target="_blank"
            rel="noopener noreferrer"
            className="flex items-center space-x-1.5 text-zinc-400 hover:text-zinc-200 transition-colors"
            title="Discord Community"
            aria-label="Discord Community"
          >
            <img
              className="w-5 h-5 flex items-center justify-center shadow-md"
              src="/discord.svg"
              alt=""
            />
            <span>Discord</span>
          </a>
          <a
            href="https://x.com/kvlino"
            target="_blank"
            rel="noopener noreferrer"
            className="flex items-center space-x-1.5 text-zinc-400 hover:text-zinc-200 transition-colors"
            title="X profile"
            aria-label="X profile"
          >
            <img
              className="w-5 h-5 flex items-center justify-center shadow-md"
              src="/x.svg"
              alt=""
            />
          </a>
        </div>
      </div>
    </footer>
  );
}
