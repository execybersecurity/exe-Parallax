import { t } from "@/i18n";

import packageJson from "../../package.json";

const currentYear = new Date().getFullYear();

export const APP_CONFIG = {
  name: ".exe PARALLAX",
  version: packageJson.version,
  copyright: `© ${currentYear}, .exe Cybersecurity Solutions — PARALLAX.`,
  meta: {
    title: t(".exe PARALLAX — Adversarial Security Intelligence"),
    description: t("AI-assisted adversarial security testing and evidence-driven validation platform"),
  },
};
