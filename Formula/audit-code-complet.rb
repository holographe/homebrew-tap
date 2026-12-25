class AuditCodeComplet < Formula
  desc "Skill d'audit de code complet pour Claude Code et Vibe"
  homepage "https://github.com/holographe/Audit-code-complet"
  url "https://github.com/holographe/Audit-code-complet/releases/download/v5.1.0/audit-code-complet-5.1.0.zip"
  sha256 "3b01dfe2647f6743844584996c36ab3e3b84232dda521b7bf95220b07a37b63d"
  license "MIT"

  depends_on :macos

  def install
    pkgshare.install Dir["*"], ".gitignore"
  end

  def caveats
    <<~EOS
      Pour activer le skill, reliez-le à votre agent (une seule fois) :

      Claude Code :
        mkdir -p ~/.claude/skills
        [ -e ~/.claude/skills/audit-code-complet ] || ln -s #{opt_pkgshare} ~/.claude/skills/

      Vibe :
        mkdir -p ~/.vibe/skills
        [ -e ~/.vibe/skills/audit-code-complet ] || ln -s #{opt_pkgshare} ~/.vibe/skills/

      Une copie déjà présente n'est pas remplacée. Ouvrez ensuite une nouvelle session.
    EOS
  end

  test do
    assert_match "name: audit-code-complet", (pkgshare/"SKILL.md").read
    system "swiftc", pkgshare/"scripts/audit-helper.swift", "-o", testpath/"audit-helper"
    assert_match version.to_s, shell_output("#{testpath}/audit-helper --version")
  end
end
