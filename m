Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301767;
	b=AaD8LQsi7fPdoPZpBl1au1oZ+505qWyEZcQrzxQ/LUq6jh+TYzj8ptZm9UK9RHINRtT3
	 9p946Emxu4js4enoq02Q5OT/OM67RePen5dh8guu5OxB5oZno9yvIVjW2p17DRkxPxAMi
	 2pCcvOektt6DePpWwSASWyNeugGozQaP3vz+xL4YulyeeURpdaWJtIBUDGgr80+KL2iKS
	 oxuVX/HbUYOV8M/deMk87GUc92AbkiR62/zjY6mAYFQhWtFSblLbQhOqWP6XpY+TzUb+O
	 gy6mG3RVcZ8v7pith1muV3yQWK0MPrHHplgoGn2NmCH9XYW3M5t+DY//Elgvr1O3CUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301767;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ODzmS7L2eo6bF3gIMcILpHQmThPnQqxiBOSWuDrqsTE=;
	b=T8K7YoTAMrhSfYHQ+m3vPm0pmtvjEDPIM3K3/nC3U6b3wFn4CV3asC5Zm1fwy7xYtsKT
	 ufEzWpBJNl3UTmnDlepDrB3NKnPUxOo5A8Pmy///wuP1BzTPW0TgT+pd9lp2x+34NVj6x
	 RlUdct9zblKdGm+srlJKw4lud+bwGHvWdEglkkFLb4D8iUOKkx7WoRBVpkw3sNajc33cm
	 kuYQtX3fYvVshc8+WcRnuI2L3E2/FCEsdtPLLEwG0H8nkpi2446w22ChSzXMg5X2wpkPt
	 qiRbkq0s7HUqO0VDT6n6hlJlafEm+HqW4mzGFwpyb23R1wz6pqmMIsxWJfHFphPZ7kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mvixg9cx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A870B606A31D
	for <linux-modules@vger.kernel.org>; Tue, 15 Dec 2026 02:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mvixg9cx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11D021F00936;
	Tue, 15 Dec 2026 02:29:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797301767;
	bh=ODzmS7L2eo6bF3gIMcILpHQmThPnQqxiBOSWuDrqsTE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Mvixg9cxKPsCFAchzE+eL6N/CbWeRU17XPGQBsjZxcO95NHmdQJE0vv8qCUdq8sVc
	 TgQKxeILFHRsiaTt5mAKzT1agkbXbinpLTWNBwFStOqD9T7GJKQz6boKhrOUleK4xG
	 Pf873mww7VGZ/Y9mwjKIWcPeX2p6p3bJ4vz1jEaL7EOXrXVgKExYMgK+kf3tS+3n3t
	 P0pEaEhWYTUOXotvgiHmmizbtRbOhuejShAeZcCvha7tC9dNEqShuviTfXGXGwdPo1
	 GZ0Yn1Pwd1EJRCZe6T7pZExYgdai9udFb5tG33bsDuZbTxXxouQpKfo8kg4wNrPI4p
	 Q0JpJcchTglwQ==
Date: Mon, 14 Dec 2026 20:29:26 -0600
From: Lucas De Marchi <demarchi@kernel.org>
To: Takashi Iwai <tiwai@suse.de>
Cc: linux-modules@vger.kernel.org
Subject: Re: [PATCH] libkmod: elf: Support extended modversions
Message-ID: <ayCgsqwlwwQKqiDJ@rpl>
References: <20261127165012.87004-1-tiwai@suse.de>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261127165012.87004-1-tiwai@suse.de>

On Fri, Nov 27, 2026 at 05:50:03PM +0100, Takashi Iwai wrote:
>Kernels with CONFIG_EXTENDED_MODVERSIONS (which Rust support selects)
>put the CRCs of all undefined symbols into the __version_ext_crcs and
>__version_ext_names sections.  Symbols whose names don't fit into the
>fixed size __versions entries (MODULE_NAME_LEN) appear only there,
>hence most Rust of symbols are gone there.
>
>Currently libkmod looked only at __versions, so it reported CRC 0 for
>such symbols, and "depmod -e -E Module.symvers" printed false warnings
>like:
>  depmod: WARNING: .../rnull_mod.ko.zst disagrees about version of symbol _RNvXs0_NtCs8SrOILYbo5E_6kernel5errorNtB5_5ErrorNtNtCs7o82oapQthI_4core3fmt5Debug3fmt
>
>Look up the extended tables when a symbol is not found in __versions.
>Also clear SHF_ALLOC on the extended sections when the user forces
>modversions, since the kernel prefers them over __versions when they
>are present.
>
>Link: https://bugzilla.suse.com/show_bug.cgi?id=1290766
>Signed-off-by: Takashi Iwai <tiwai@suse.de>
>---
> libkmod/libkmod-elf.c | 81 +++++++++++++++++++++++++++++++++++++++++--
> 1 file changed, 79 insertions(+), 2 deletions(-)
>
>diff --git a/libkmod/libkmod-elf.c b/libkmod/libkmod-elf.c
>index c13e11430d17..a56469c3dd74 100644
>--- a/libkmod/libkmod-elf.c
>+++ b/libkmod/libkmod-elf.c
>@@ -33,6 +33,8 @@ enum kmod_elf_section {
> 	KMOD_ELF_SECTION_SYMTAB,
> 	KMOD_ELF_SECTION_VERSIONS,
> 	KMOD_ELF_SECTION_BUILD_ID,
>+	KMOD_ELF_SECTION_VERSION_EXT_CRCS,
>+	KMOD_ELF_SECTION_VERSION_EXT_NAMES,
> 	KMOD_ELF_SECTION_MAX,
> };
>
>@@ -43,6 +45,8 @@ static const char *const section_name_map[] = {
> 	[KMOD_ELF_SECTION_SYMTAB] = ".symtab",
> 	[KMOD_ELF_SECTION_VERSIONS] = "__versions",
> 	[KMOD_ELF_SECTION_BUILD_ID] = ".note.gnu.build-id",
>+	[KMOD_ELF_SECTION_VERSION_EXT_CRCS] = "__version_ext_crcs",
>+	[KMOD_ELF_SECTION_VERSION_EXT_NAMES] = "__version_ext_names",
> };
>
> struct kmod_elf {
>@@ -581,12 +585,13 @@ int kmod_elf_get_modversions(const struct kmod_elf *elf, struct kmod_modversion
> 	return count;
> }
>
>-static int elf_strip_versions_section(const struct kmod_elf *elf, uint8_t *changed)
>+static int elf_strip_section(const struct kmod_elf *elf, const char *section,
>+			     uint8_t *changed)
> {
> 	uint64_t off, size;
> 	const void *buf;
> 	/* the off and size values are not used, supply them as dummies */
>-	int idx = kmod_elf_get_section(elf, "__versions", &off, &size);
>+	int idx = kmod_elf_get_section(elf, section, &off, &size);
> 	uint64_t val;
>
> 	if (idx < 0)
>@@ -608,6 +613,25 @@ static int elf_strip_versions_section(const struct kmod_elf *elf, uint8_t *chang
> 	return elf_set_uint(elf, off, size, val, changed);
> }
>
>+static int elf_strip_versions_section(const struct kmod_elf *elf, uint8_t *changed)
>+{
>+	static const char *const sections[] = {
>+		"__versions",
>+		"__version_ext_crcs",
>+		"__version_ext_names",
>+	};
>+	size_t i;
>+	int err;
>+
>+	for (i = 0; i < ARRAY_SIZE(sections); i++) {
>+		err = elf_strip_section(elf, sections[i], changed);
>+		if (err < 0)
>+			return err;
>+	}
>+
>+	return 0;
>+}
>+
> static int elf_strip_vermagic(const struct kmod_elf *elf, uint8_t *changed)
> {
> 	uint64_t i, sec_off, size;
>@@ -955,6 +979,57 @@ static int kmod_elf_crc_find(const struct kmod_elf *elf, uint64_t off,
> 	return -1;
> }
>
>+/*
>+ * Look up the CRC of a symbol in the extended modversions tables
>+ * (__version_ext_crcs / __version_ext_names). Kernels built with
>+ * CONFIG_EXTENDED_MODVERSIONS record all symbol CRCs there, including
>+ * those whose names are too long for __versions, e.g. Rust symbols.
>+ */
>+static int kmod_elf_ext_crc_find(const struct kmod_elf *elf, const char *name,
>+				 uint64_t *crc)
>+{
>+	uint64_t crc_off, crc_size, name_off, name_size, i, count;
>+	const char *names;
>+
>+	crc_off = elf->sections[KMOD_ELF_SECTION_VERSION_EXT_CRCS].offset;
>+	crc_size = elf->sections[KMOD_ELF_SECTION_VERSION_EXT_CRCS].size;
>+	name_off = elf->sections[KMOD_ELF_SECTION_VERSION_EXT_NAMES].offset;
>+	name_size = elf->sections[KMOD_ELF_SECTION_VERSION_EXT_NAMES].size;
>+	if (crc_off == 0 || name_off == 0)
>+		return -1;
>+
>+	if (crc_size % sizeof(uint32_t) != 0) {
>+		ELFDBG(elf,
>+		       "unexpected __version_ext_crcs of length %" PRIu64
>+		       ", not multiple of %zu as expected.\n",
>+		       crc_size, sizeof(uint32_t));
>+		return -1;
>+	}
>+
>+	count = crc_size / sizeof(uint32_t);
>+	names = elf_get_mem(elf, name_off);
>+
>+	for (i = 0; i < count; i++) {
>+		size_t len = strnlen(names, name_size);
>+
>+		if (len == name_size) {
>+			ELFDBG(elf, "more extended version crcs than names\n");
>+			return -1;
>+		}
>+
>+		if (streq(name, names)) {
>+			*crc = elf_get_uint(elf, crc_off + i * sizeof(uint32_t),
>+					    sizeof(uint32_t));
>+			return i;
>+		}
>+
>+		names += len + 1;
>+		name_size -= len + 1;
>+	}
>+
>+	return -1;
>+}
>+
> /* from module-init-tools:elfops_core.c */
> #ifndef STT_REGISTER
> #define STT_REGISTER 13 /* Global register reserved to app. */
>@@ -1107,6 +1182,8 @@ int kmod_elf_get_dependency_symbols(const struct kmod_elf *elf,
> 		idx = kmod_elf_crc_find(elf, ver_off, versionslen, name, &crc);
> 		if (idx >= 0 && visited_versions != NULL)
> 			visited_versions[idx] = 1;
>+		else if (idx < 0 && kmod_elf_ext_crc_find(elf, name, &crc) < 0)
>+			crc = 0;

why do we do this in the opposite order that the kernel does?
I think we should follow the kernel here and prefer the extended table
if we have one.

Also, can you create a test module in the testsuite and build it with
the additional CONFIG_EXTENDED_MODVERSIONS so we have coverage?

thanks
Lucas De Marchi
