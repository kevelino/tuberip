export function Header() {
  return (
    <header className="bg-zinc-950/80 backdrop-blur-md border-b border-zinc-900 sticky top-0 z-50">
      <nav className="mx-auto flex max-w-7xl items-center justify-between px-5 py-3.5 sm:px-8">
        <a
          href="/"
          className="flex shrink-0 items-center gap-3"
          aria-label="TubeRip home"
        >
          {/* Logo Icon */}
          <img className="h-9 w-9" src="/tuberip.svg" alt="" />
          <img
            className="h-7 w-auto"
            src="/tuberip-worldmark.svg"
            alt="TubeRip"
          />
        </a>

        <div className="hidden items-center gap-8 md:flex">
          <a
            href="#features"
            className="text-sm text-zinc-400 transition-colors hover:text-white"
          >
            Features
          </a>
          <a
            href="#demo"
            className="text-sm text-zinc-400 transition-colors hover:text-white"
          >
            Demo
          </a>
          <a
            href="#download"
            className="text-sm text-zinc-400 transition-colors hover:text-white"
          >
            Download
          </a>
          <a
            href="#community"
            className="text-sm text-zinc-400 transition-colors hover:text-white"
          >
            Support
          </a>
        </div>

        <div className="flex items-center gap-4 border-l border-zinc-800 pl-4 sm:gap-5">
          <a
            href="#download"
            className="rounded-lg bg-primary-600 px-3 py-2 text-xs font-semibold text-white transition hover:bg-primary-500 md:hidden"
          >
            Get TubeRip
          </a>
          <a
            href="https://github.com/kevelino/tuberip"
            target="_blank"
            rel="noopener noreferrer"
            className="flex items-center text-zinc-400 transition-colors hover:text-zinc-200"
            title="GitHub Repository"
            aria-label="GitHub Repository"
          >
            <img className="h-5 w-5" src="/github.svg" alt="" />
          </a>
          <a
            href="https://discord.com/invite/tuberip"
            target="_blank"
            rel="noopener noreferrer"
            className="hidden items-center space-x-1.5 text-zinc-400 transition-colors hover:text-zinc-200 sm:flex"
            title="Discord Community"
            aria-label="Discord Community"
          >
            <img
              className="w-5 h-5 flex items-center justify-center shadow-md"
              src="/discord.svg"
              alt=""
            />
          </a>
          <a
            href="https://x.com/kvlino"
            target="_blank"
            rel="noopener noreferrer"
            className="hidden items-center space-x-1.5 text-zinc-400 transition-colors hover:text-zinc-200 sm:flex"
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
      </nav>
    </header>
  );
}
