Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166854;
	b=3kS6eLjNPDIh5hWFKLHaPamdgAtSrxs9ocA1UjYhCzDkyhNen/767hpDGpy6dt3EeFst
	 VVH41W/KGGV8/TKgFHcIRdbuX2BlYcRSy4NmSe11Uux5KAW5Kxo7NNYFk1QL4dvQbeyi7
	 Q2D+Q7rgyPPCXmlOip/XK1EyzdUpgP7VxQgfgZGyCAVuULVnGGc2t2bZrzvXhl7slvjj8
	 K0723y8T7fdaMy4KEw9g9DWEezf3cDUJwq4ZKETB31LDjBFtQEledHdB/LeDk1qckPfdc
	 Udpxj4yS79fdnxi3BnIe98Xwb8c4yFAcNeOk8GMiA0qIxWMg9VMXQUpraz++9hiCpAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166854;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HKuSiLbnsiOiPak+rfuPJzuvozBOEX8z3prejqAzCfY=;
	b=ir+FeVfgIQhuGky62yTC1xDUpwa7hxVCzYsQ6bo/UvKRW73VCWQacIPqWsZ45q8WI5fb
	 2vAQZEPdhBZeo4NYcElCM5OzRw8gnSfpLyMXjRP1xbfK964Hp8PrXx7RhlR3f9cb4Gvi6
	 xdTi6l726RIera9/dW9XqzA/as+2JIxrRnY5BlRTQKmULK1HzmJbgP5dcHuQ1TExYjlAt
	 OG0l+atkyMtgdWLPYPGAO7iMFWceaZkdeZqdSOImFAnZ3kA5mr3W66q/BpYkyMG1Q8AtH
	 v4aTqzifm01hKM1e5htw8MLKIUpORxgZweHvGQaOvdEUh8gak2+qAb7c3dCyaZjY5ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Df/JYl6H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 356CC606A320;
	Fri, 25 Dec 2026 02:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Df/JYl6H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B28B41F000D9;
	Fri, 25 Dec 2026 02:47:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798166853;
	bh=HKuSiLbnsiOiPak+rfuPJzuvozBOEX8z3prejqAzCfY=;
	h=From:To:Cc:Subject:Date;
	b=Df/JYl6HgmTH4FoT2BY8ZvJ2dX5/UtGtVihB/enFbMkowMl0R6M9k8Em5G+PGXy5Q
	 RMILRM/Ki6YsD/0s3pebS7GjKoXhfHso6AzealZwoEpb5xVteUpZNpT3I4E1Ip+jf6
	 z9b9uWjw8HOFFSMod6HVAFpZ9gA96K7xXEFz/TUNuvD60gXhSEWJ7kw5obX1MytzrU
	 sPzeKL2AjAJOXf1oLlJfa6du4+OYrIEf1Da1KwigJvZrGYeFfjIZ7OP7MXMqzXoFYv
	 kLcSMB8lQbz6AiTBWfnOn3VWnswvdB50FQjBZvTxFngNhPGhxhLWpLvCr08qzv3TD2
	 ZQbpXEmdztvfA==
From: Sasha Levin <sashal@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Max Filippov <jcmvbkbc@gmail.com>,
	kernel test robot <lkp@intel.com>,
	linux-kbuild@vger.kernel.org,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] kallsyms: support module lineinfo on the remaining architectures
Date: Thu, 24 Dec 2026 21:47:31 -0500
Message-ID: <20261225024731.2027465-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The kernel test robot hit this on xtensa:

  gen_lineinfo: error: no known absolute relocation type for ELF machine 94; refusing to emit line info from unrelocated DWARF

The DWARF in a module isn't relocated yet, so gen_lineinfo applies the
relocations itself, and it doesn't know the relocation types of alpha,
arc, csky, hexagon, m68k, microblaze, nios2, openrisc, sh, sparc and
xtensa. With KALLSYMS_LINEINFO_MODULES=y every module there prints this
error and is linked without a lineinfo table, so its stack traces have no
file:line. The build still succeeds.

Add the missing types for all of them but xtensa. SPARC has separate
types for aligned and unaligned fields, and clang uses both. On SH part
of the addend is in the relocated field, even though the records are
RELA.

Xtensa needs more than that. Its linker moves the module's .text in front
of the empty one the table is anchored to, so the anchor points to the
end of the code and every lookup misses. Don't offer the option there for
now. The vmlinux table works on xtensa and isn't affected.

Fixes: 407872437c31 ("kallsyms: extend lineinfo to loadable modules")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261224190129.pw4If1QJ-lkp@intel.com/
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Tested by building ext4 and a few other modules for each architecture and
comparing their tables with addr2line. The lineinfo KUnit tests also pass
as a module in QEMU on alpha, m68k, openrisc, sh, sparc32 and sparc64.
arc, csky, hexagon, microblaze and nios2 are not tested at runtime.

 init/Kconfig           |  2 ++
 scripts/gen_lineinfo.c | 75 ++++++++++++++++++++++++++++++++++++++++--
 2 files changed, 75 insertions(+), 2 deletions(-)

diff --git a/init/Kconfig b/init/Kconfig
index 37527af92693e..76250129b1f7d 100644
--- a/init/Kconfig
+++ b/init/Kconfig
@@ -1982,6 +1982,8 @@ config KALLSYMS_LINEINFO
 config KALLSYMS_LINEINFO_MODULES
 	bool "Embed source file:line information in module stack traces"
 	depends on KALLSYMS_LINEINFO && MODULES
+	# The xtensa linker moves the .text the table is anchored to
+	depends on !XTENSA
 	help
 	  Extends KALLSYMS_LINEINFO to loadable kernel modules.  Each .ko
 	  gets a lineinfo table generated from its DWARF data at build time,
diff --git a/scripts/gen_lineinfo.c b/scripts/gen_lineinfo.c
index 38bacbd115381..5b3a7c303d740 100644
--- a/scripts/gen_lineinfo.c
+++ b/scripts/gen_lineinfo.c
@@ -933,6 +933,42 @@ static struct covered_section *section_by_index(struct covered_section *sections
 #ifndef R_LARCH_SUB64
 #define R_LARCH_SUB64		56
 #endif
+#ifndef EM_ALTERA_NIOS2
+#define EM_ALTERA_NIOS2		113
+#endif
+#ifndef R_NIOS2_BFD_RELOC_32
+#define R_NIOS2_BFD_RELOC_32	12
+#endif
+#ifndef EM_ARC_COMPACT
+#define EM_ARC_COMPACT		93
+#endif
+#ifndef EM_ARC_COMPACT2
+#define EM_ARC_COMPACT2		195
+#endif
+#ifndef R_ARC_32
+#define R_ARC_32		4
+#endif
+#ifndef EM_CSKY
+#define EM_CSKY			252
+#endif
+#ifndef R_CKCORE_ADDR32
+#define R_CKCORE_ADDR32		1
+#endif
+#ifndef EM_MICROBLAZE
+#define EM_MICROBLAZE		189
+#endif
+#ifndef R_MICROBLAZE_32
+#define R_MICROBLAZE_32		1
+#endif
+#ifndef EM_QDSP6
+#define EM_QDSP6		164
+#endif
+#ifndef R_HEX_32
+#define R_HEX_32		6
+#endif
+#ifndef R_OR1K_32
+#define R_OR1K_32		1
+#endif
 
 /*
  * MIPS n64 stores r_info as a symbol index followed by three extra
@@ -1023,6 +1059,22 @@ static size_t arith_reloc_width(unsigned int e_machine, unsigned int r_type,
 	return 0;
 }
 
+/*
+ * SPARC has separate types for aligned and unaligned fields.  GCC only uses
+ * the unaligned ones in debug sections, clang uses both.
+ */
+static unsigned int canonical_r_type(unsigned int e_machine,
+				     unsigned int r_type)
+{
+	if (e_machine == EM_SPARC || e_machine == EM_SPARCV9) {
+		if (r_type == R_SPARC_32)
+			return R_SPARC_UA32;
+		if (r_type == R_SPARC_64)
+			return R_SPARC_UA64;
+	}
+	return r_type;
+}
+
 /* Relocations we could not apply; the caller refuses to emit a table. */
 static unsigned int unhandled_relocs;
 
@@ -1040,6 +1092,18 @@ static unsigned int r_type_abs32(unsigned int e_machine)
 	case EM_PPC:		return R_PPC_ADDR32;
 	case EM_LOONGARCH:	return R_LARCH_32;
 	case EM_PARISC:		return R_PARISC_DIR32;
+	case EM_68K:		return R_68K_32;
+	case EM_ALPHA:		return R_ALPHA_REFLONG;
+	case EM_ALTERA_NIOS2:	return R_NIOS2_BFD_RELOC_32;
+	case EM_ARC_COMPACT:
+	case EM_ARC_COMPACT2:	return R_ARC_32;
+	case EM_CSKY:		return R_CKCORE_ADDR32;
+	case EM_MICROBLAZE:	return R_MICROBLAZE_32;
+	case EM_OPENRISC:	return R_OR1K_32;
+	case EM_QDSP6:		return R_HEX_32;
+	case EM_SH:		return R_SH_DIR32;
+	case EM_SPARC:
+	case EM_SPARCV9:	return R_SPARC_UA32;
 	default:		return 0;
 	}
 }
@@ -1060,6 +1124,8 @@ static unsigned int r_type_abs64(unsigned int e_machine)
 	case EM_PPC64:		return R_PPC64_ADDR64;
 	case EM_LOONGARCH:	return R_LARCH_64;
 	case EM_PARISC:		return R_PARISC_DIR64;
+	case EM_ALPHA:		return R_ALPHA_REFQUAD;
+	case EM_SPARCV9:	return R_SPARC_UA64;
 	default:		return 0;
 	}
 }
@@ -1131,6 +1197,7 @@ static void apply_one_debug_reloc(Elf_Data *dl_data, Elf_Data *sym_data,
 	uint64_t value;
 
 	decode_r_info(ehdr, r_info, &r_type, &r_sym);
+	r_type = canonical_r_type(ehdr->e_machine, r_type);
 	arith_width = arith_reloc_width(ehdr->e_machine, r_type, &is_sub);
 
 	if (abs32_type && r_type == abs32_type)
@@ -1174,8 +1241,12 @@ static void apply_one_debug_reloc(Elf_Data *dl_data, Elf_Data *sym_data,
 	if (r_offset > dl_data->d_size || dl_data->d_size - r_offset < width)
 		return;
 
-	if (!has_addend)
-		addend = (GElf_Sxword)elf_read_uint(
+	/*
+	 * On SH, ld -r leaves part of the addend in the relocated field even
+	 * though the records are RELA, so the two have to be added up.
+	 */
+	if (!has_addend || ehdr->e_machine == EM_SH)
+		addend += (GElf_Sxword)elf_read_uint(
 				(unsigned char *)dl_data->d_buf + r_offset,
 				width, target_le);
 
-- 
2.53.0

