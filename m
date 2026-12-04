Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416095;
	b=ft2vlu3Oohr5dvD9nEpLQlU2JXSsa/gqFGLuHFiwhbC7F8QfEIXKYSfebeOjodsJL6P3
	 yYDy7L+NO0hPu7n1tBEypNm6tG2dJjRjJz1hkpLkTXYY+j2vOSU50bG8mIMV0rPOGzVJe
	 tlH74fab+qbvu3k1f+qt81Nvz4ZTc/VD+Swieye3D+VPzmEwpJr38UOZcK/zP2XNUOyKJ
	 eSDez9L9DMBc2pq7GJ81pJR2yBYt0HuOA2wYftsGenBspKpq3mbb5ETcbbvpJiqvP4SPk
	 BMihVoaZPG6Zm482Q89/Vx625OUC7oLdLhaUpMP20zGc0mI9AhG+0rkfVq4oOhme/Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416095;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4I6q4Xx3cOvInPRpv6sY5ZpgNaIw+BTGFkNNySNMxHE=;
	b=zkc2ZlF5nAPJOI6l6Wse05xhQTPN5YAlSm7PANncZm0fw+Fy5GL5pg8YbhTrbk+4Qu+E
	 05vIZagR3anbBp93mLJkjXhuUV3a5fFXj9As5u2yNjY2BkmMui3ZpdiI2dmcxt8mvXPMi
	 6+Du0tS6GkXOnLpFs6lCFAafLzQC7XBgFlebwoYefhtxFHdXqfyN0ASFx+GYKcJ7q3xIk
	 MVORosCm3EoVmNQ9DGXyIpZ798Sy3n5p2H5NGDC1JVT5Et8Oqj/ME3joT8oRIIUGqgkH8
	 hFyaf6gZ1ymuak4iuaKAdSWyO8eMonyGVZo03rVk8ccbv5d12XVDX2cFDVhgqR+5ZXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kwpxkr4N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C854606A32C;
	Fri,  4 Dec 2026 20:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kwpxkr4N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EE861F00936;
	Fri,  4 Dec 2026 20:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796416094;
	bh=4I6q4Xx3cOvInPRpv6sY5ZpgNaIw+BTGFkNNySNMxHE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Kwpxkr4N9a5zMVGzy6FNyvLV9/pHORWoLvUyD+hChpSdC3eHmlfan4BOhquYAx03Y
	 Td8gGPLJcGaJHTVq7oIbc2bQ66lOajUNbS+FUWJBa9FQxR3IKclrxRWWpIRxRW/sxX
	 /zpd+mZr00Rhf3juYQ3+X/DEaI3n9SjuY/DWoKAJ9fHUBzQWB13OM2P6NzdrOVdzeZ
	 j1rHNOj12YwXnc7hNjvorjB4Np6AtVaSSxys2J5Y3PYAvVyWfWUlg15LSrFyZ5bfzL
	 9qXY8w97FARgXl0S5fexcbaTjpsZ/Z2at5Jx86wcd1flfSzKCqRfk2q3Koj2beb1SO
	 8XKXiDVaAoc9w==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Fri, 04 Dec 2026 20:27:34 +0000
Subject: [PATCH v7 3/7] modpost: cache section relocation mismatch state
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-build-speedup-v7-3-19a89034d8d1@kernel.org>
References: <20261204-build-speedup-v7-0-19a89034d8d1@kernel.org>
In-Reply-To: <20261204-build-speedup-v7-0-19a89034d8d1@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>, 
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Geert Uytterhoeven <geert@linux-m68k.org>, 
 Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
 Aaron Tomlin <atomlin@atomlin.com>, Josh Poimboeuf <jpoimboe@kernel.org>, 
 Peter Zijlstra <peterz@infradead.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Nicolas Schier <n.schier@fritz.com>, Kees Cook <kees@kernel.org>
Cc: ljs@kernel.org, linux-kbuild@vger.kernel.org, 
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
 linux-m68k@lists.linux-m68k.org, linux-modules@vger.kernel.org, 
 rust-for-linux@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=6851; i=ljs@kernel.org;
 h=from:subject:message-id; bh=fTW2a9KgYTFbp7tQIb17iRZ7ffibR+BlCYBVLyRFsOg=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLKFlWzvXyxaL9N+NHOb+II2dib3ty5c08XO8n/Y/21CD
 Kt85/TPHaUsDGJcDLJiiizPv4jvDxIJm9d5wd8NZg4rE8gQBi5OAZhI+EtGhh2HNuVvU8loEv+z
 PrRxSe3N09HHz0w1j7kh1Trv7pFfZ3kYGeYIPF/vV9+7+QxH0MxLRe0pe8JDxXlCtgkZdpplv1y
 lwggA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

For every relocation modpost invokes check_section_mismatch() to determine
whether there is any kind of mismatch between the source and destination,
and if so which classification applies.

Each time it does this it invokes section_mismatch() which iterates
through the sectioncheck[] array every time it's called.

When walked a relocation section the source is fixed and there aren't many
targets, so the same names are looked up over and over again.

Therefore cache not only mismatch categorisation but also whether a
mismatch even exists for a given section and look up the sections in the
cache.

The result depends only on which sectioncheck[] entries match the source
section, so keep one cache per such class rather than clearing it for every
relocation section.

Special indices (undefined, absolute, common) take the uncached path as
before.

This results in very significant speed ups for allmodconfig incremental
builds.

modpost is on the serial tail of every build that links vmlinux.

Whole build, 128-thread Threadripper 9980X, best of N runs:

                                         before   after     delta
                                         -------------------------------
  x86 defconfig, touch mm/vma.c, gcc        8.5s     8.3s    -0.14s (-2%)
  x86 defconfig, touch mm/vma.c, clang      7.7s     7.6s    -0.13s (-2%)
  x86 allmodconfig, touch mm/vma.c, gcc    33.9s    29.4s     -4.5s (-13%)
  x86 allmodconfig, touch mm/vma.c, clang  31.9s    27.9s     -4.0s (-13%)

Reviewed-by: Nathan Chancellor <nathan@kernel.org>
Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 scripts/mod/modpost.c | 83 +++++++++++++++++++++++++++++++++++++++++++++++++--
 scripts/mod/modpost.h | 11 +++++++
 2 files changed, 91 insertions(+), 3 deletions(-)

diff --git a/scripts/mod/modpost.c b/scripts/mod/modpost.c
index 75374c64b8cc..b23b2bd727a8 100644
--- a/scripts/mod/modpost.c
+++ b/scripts/mod/modpost.c
@@ -886,6 +886,10 @@ static const struct sectioncheck sectioncheck[] = {
 }
 };
 
+#define NR_SECTION_CHECKS	ARRAY_SIZE(sectioncheck)
+/* A source section's class is the set of sectioncheck[] entries matching it. */
+#define SECTION_CHECK_CLASSES	(1U << NR_SECTION_CHECKS)
+
 static const struct sectioncheck *section_mismatch(
 		const char *fromsec, const char *tosec)
 {
@@ -900,7 +904,7 @@ static const struct sectioncheck *section_mismatch(
 	if (*tosec == '\0')
 		return NULL;
 
-	for (i = 0; i < ARRAY_SIZE(sectioncheck); i++) {
+	for (i = 0; i < NR_SECTION_CHECKS; i++) {
 		const struct sectioncheck *check = &sectioncheck[i];
 
 		if (match(fromsec, check->fromsec)) {
@@ -1155,12 +1159,79 @@ static void check_export_symbol(struct module *mod, struct elf_info *elf,
 			 name);
 }
 
+/* Which sectioncheck[] entries apply to a source section decides the result. */
+static unsigned int section_check_mask(const char *fromsec)
+{
+	unsigned int mask = 0;
+	int i;
+
+	for (i = 0; i < NR_SECTION_CHECKS; i++) {
+		if (match(fromsec, sectioncheck[i].fromsec))
+			mask |= 1U << i;
+	}
+
+	return mask;
+}
+
+static void init_mismatch_caches(struct elf_info *elf)
+{
+	elf->mismatch_caches = xcalloc(SECTION_CHECK_CLASSES * elf->num_sections,
+				       sizeof(*elf->mismatch_caches));
+}
+
+/* Use the cache for the source section's class. */
+static void select_mismatch_cache(struct elf_info *elf, const char *fromsec)
+{
+	const unsigned int mask = section_check_mask(fromsec);
+
+	elf->mismatch_cache = &elf->mismatch_caches[mask * elf->num_sections];
+}
+
+static void free_mismatch_caches(struct elf_info *elf)
+{
+	free(elf->mismatch_caches);
+	elf->mismatch_caches = NULL;
+	elf->mismatch_cache = NULL;
+}
+
+static const struct sectioncheck
+*cache_mismatch(const struct elf_info *elf, unsigned int to_secndx,
+		const struct sectioncheck *mismatch)
+{
+	if (!mismatch) {
+		elf->mismatch_cache[to_secndx] = -1;
+		return NULL;
+	}
+
+	elf->mismatch_cache[to_secndx] = (mismatch - sectioncheck) + 1;
+	return mismatch;
+}
+
+static const struct sectioncheck *get_section_mismatch(const struct elf_info *elf,
+		const char *fromsec, unsigned int to_secndx)
+{
+	int cached;
+
+	if (to_secndx >= elf->num_sections)
+		return section_mismatch(fromsec, sec_name(elf, to_secndx));
+
+	cached = elf->mismatch_cache[to_secndx];
+	if (cached < 0)
+		return NULL;
+	if (cached > 0)
+		return &sectioncheck[cached - 1];
+
+	return cache_mismatch(elf, to_secndx,
+			      section_mismatch(fromsec, sec_name(elf, to_secndx)));
+}
+
 static void check_section_mismatch(struct module *mod, struct elf_info *elf,
 				   Elf_Sym *sym,
 				   unsigned int fsecndx, const char *fromsec,
 				   Elf_Addr faddr, Elf_Addr taddr)
 {
-	const char *tosec = sec_name(elf, get_secindex(elf, sym));
+	unsigned int to_secndx = get_secindex(elf, sym);
+	const char *tosec = sec_name(elf, to_secndx);
 	const struct sectioncheck *mismatch;
 
 	if (module_enabled && elf->export_symbol_secndx == fsecndx) {
@@ -1168,7 +1239,7 @@ static void check_section_mismatch(struct module *mod, struct elf_info *elf,
 		return;
 	}
 
-	mismatch = section_mismatch(fromsec, tosec);
+	mismatch = get_section_mismatch(elf, fromsec, to_secndx);
 	if (!mismatch)
 		return;
 
@@ -1445,6 +1516,8 @@ static void check_sec_ref(struct module *mod, struct elf_info *elf)
 {
 	int i;
 
+	init_mismatch_caches(elf);
+
 	/* Walk through all sections */
 	for (i = 0; i < elf->num_sections; i++) {
 		Elf_Shdr *sechdr = &elf->sechdrs[i];
@@ -1461,6 +1534,8 @@ static void check_sec_ref(struct module *mod, struct elf_info *elf)
 			if (match(secname, section_white_list))
 				continue;
 
+			select_mismatch_cache(elf, secname);
+
 			start = sym_get_data_by_offset(elf, i, 0);
 			stop = start + sechdr->sh_size;
 
@@ -1472,6 +1547,8 @@ static void check_sec_ref(struct module *mod, struct elf_info *elf)
 					    start, stop);
 		}
 	}
+
+	free_mismatch_caches(elf);
 }
 
 static char *remove_dot(char *s)
diff --git a/scripts/mod/modpost.h b/scripts/mod/modpost.h
index 666beca685e4..98c06e78db38 100644
--- a/scripts/mod/modpost.h
+++ b/scripts/mod/modpost.h
@@ -160,6 +160,17 @@ struct elf_info {
 	Elf32_Word   *symtab_shndx_stop;
 
 	struct symsearch *symsearch;
+
+	/*
+	 * Section mismatch caches, one per class of source section (the
+	 * sectioncheck[] entries matching it), indexed by destination section:
+	 *   0 - uncached.
+	 *  -1 - no mismatch.
+	 *  >0 - mismatch index + 1.
+	 * mismatch_cache is the one for the section being checked.
+	 */
+	int *mismatch_caches;
+	int *mismatch_cache;
 };
 
 /* Accessor for sym->st_shndx, hides ugliness of "64k sections" */

-- 
2.56.1

