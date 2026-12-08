import type { Metadata } from 'next';
import type { FC } from 'react';

import {
  PiAppleLogo,
  PiBrain,
  PiLinuxLogo,
  PiTerminal,
  PiWindowsLogo
} from 'react-icons/pi';
import DownloadsTemplate from '@/components/templates/DownloadsTemplate';
import type { DownloadCell } from '@/components/templates/DownloadsTemplate';

export const metadata: Metadata = {
  title: 'Downloads',
  description:
    'Download the resume CLI for macOS, Windows, and Linux, or install it with the setup script.',
  alternates: { canonical: '/downloads/' }
};

const GITHUB = 'https://github.com/hieudoanm/resume';
const RELEASES = `${GITHUB}/releases/latest/download`;
const RELEASE_PAGE = `${GITHUB}/releases/latest`;
const INSTALL_SH = `curl -fsSL ${GITHUB}/raw/master/scripts/install.sh`;

const CLI: DownloadCell[] = [
  {
    name: 'macOS (Silicon)',
    icon: PiAppleLogo,
    desc: 'Apple Silicon Macs — M1 and later.',
    assets: [
      {
        label: 'Apple Silicon',
        href: `${RELEASES}/cli-resume-aarch64-apple-darwin`
      }
    ]
  },
  {
    name: 'macOS (Intel)',
    icon: PiAppleLogo,
    desc: 'Intel-based Macs.',
    assets: [
      { label: 'Intel', href: `${RELEASES}/cli-resume-x86_64-apple-darwin` }
    ]
  },
  {
    name: 'Linux',
    icon: PiLinuxLogo,
    desc: 'x86_64 GNU/Linux distributions.',
    assets: [
      {
        label: 'x86_64',
        href: `${RELEASES}/cli-resume-x86_64-unknown-linux-gnu`
      },
      {
        label: 'ARM64',
        href: `${RELEASES}/cli-resume-aarch64-unknown-linux-gnu`
      }
    ]
  },
  {
    name: 'Windows',
    icon: PiWindowsLogo,
    desc: 'Windows 10/11, x86_64.',
    assets: [
      {
        label: '.exe',
        href: `${RELEASES}/cli-resume-x86_64-pc-windows-msvc.exe`
      },
      {
        label: 'ARM64 (.exe)',
        href: `${RELEASES}/cli-resume-aarch64-pc-windows-msvc.exe`
      }
    ]
  }
];

const MODELS: DownloadCell[] = [];

const Downloads: FC = () => (
  <DownloadsTemplate
    title="Download resume"
    tagline="Write, render, validate, and serve your resume from Markdown or YAML — one Rust binary."
    releaseUrl={RELEASE_PAGE}
    sections={[
      { icon: PiTerminal, title: 'CLI', cells: CLI, dropdown: true },
      ...(MODELS.length > 0
        ? [{ icon: PiBrain, title: 'Models', cells: MODELS }]
        : [])
    ]}
    panels={[
      {
        icon: PiTerminal,
        title: 'Install script',
        body: (
          <>
            Downloads the right prebuilt binary, or builds from source if no
            release matches your platform. Installs to <code>~/.local/bin</code>
            .
          </>
        ),
        command: INSTALL_SH
      }
    ]}
  />
);

export default Downloads;
