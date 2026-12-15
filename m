Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319474;
	b=Ua6/7p2c2pySuNBmT+x9FFxUOGFfdsJ+FUVl6lXIp9Kv08Fo1EXGe0J0gjmWLHW+Mm7u
	 rbCj9F7ypH6uISH6/Lk8TawFfAUWoXT3b+YktHmjofC/MrwXVgrm8vabnUQYqEMgsGRJw
	 tX+PJDMSLg+thDYcvb8CXevP4BpFAqyx5xmpPQCsVEACs3jpJJjS78K0RaM3oJvu5dfKE
	 /NKLnBPr5JoJydnXgku3jqqpKXT54/ixQuFhAKknNPui5DjJJXQy/dSV+bBnv9qb3vpth
	 pK/RMw3YWLbXBGOC0c5lxX6CCe952ojD6kO5WoBPEz/MzbGjpb0vN3VULave0XHc6iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319474;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=XW3U42KSmz5ZwU+8ZEiDiBUw2bvtNBUUsT0sWV5m68Y=;
	b=TTBL/WFXpkzyPa485gOifoWwXZ6FVdVX49QdhrDDOzY49Y6Eg1YmpI7ByK+IuAyuXzvu
	 Iu6gUziNjWPFFTVdU5BHAR9VG+AIkjZJCeK2mnpjJXUPO+qIC/BZWYoH5ap2OdTLAmVCd
	 t9gPC0K6bfbRbn6oHfga1YaUItJDoL/Wgd68K9xnGSlnxGorUDpb6yiuCyAW94LkhK6cI
	 Lpl63Y8uUa58svwkKhtdGirrPQHvElLNozBiB3QsNpj84lZElnfwGVKi9wBoUomr3nzSr
	 rSGhgmq3BiHsqL3TtnDuKZvTT6WAzbXLVk1fib8u3M8lEHOBs+ElbVah6zC5rvw94vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=gI0XPAFF;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=BNZiEPKJ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=X8rH7OxI;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=924o9Imc;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A6AC606A324
	for <linux-modules@vger.kernel.org>; Tue, 15 Dec 2026 07:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A6AC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=gI0XPAFF;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=BNZiEPKJ;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=X8rH7OxI;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=924o9Imc
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 7515D1F385;
	Tue, 15 Dec 2026 07:24:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797319471; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XW3U42KSmz5ZwU+8ZEiDiBUw2bvtNBUUsT0sWV5m68Y=;
	b=gI0XPAFFeYqetSTcxousbQjJueR6gohsqbWUWudMB+Fv98oSgWbukS/0OxVaF1gbXtWc4e
	aapmgXjcUTwDxSFUoDKRuYJ8jCrtXFI24e1fTMF27IsSvpMz0ha06t0STfRaumWbCKWG7S
	XDUqGHAIcn9T4gjC1YwB5mzUR+Zx5aY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797319471;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XW3U42KSmz5ZwU+8ZEiDiBUw2bvtNBUUsT0sWV5m68Y=;
	b=BNZiEPKJG0QV4ydWA6nUfr1VP5jX1WEnm41VkbqsYRxqK2Em6rQfOdB2RwHawFkU/LIvuX
	d7oi6Ax+IBmXbDAg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797319470; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XW3U42KSmz5ZwU+8ZEiDiBUw2bvtNBUUsT0sWV5m68Y=;
	b=X8rH7OxIgXnYsBmhYn7klVwJMwlSku4SnutjxjDMtNSWyPLHFJDdyFHMdsfEg+3fuAPsld
	pmQJYkWyI3T31EYSR3sTMEUETDumeoXH6E1mX202DqgIW5buP2LdblaNaEqMSvehYXRQpD
	h44kgnG2nBIHgh13+7LkqsCBsZzqa2M=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797319470;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XW3U42KSmz5ZwU+8ZEiDiBUw2bvtNBUUsT0sWV5m68Y=;
	b=924o9ImcDNdRl5f4hi6kh/CXIkNS+e06JIh8ZQI95PtZC8NT4dC4/JeAv8KKtRFhzbKZrC
	dBJPc5+xivXbbvBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 4E39A13408;
	Tue, 15 Dec 2026 07:24:30 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 7C1uDy7rIGsyJwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 15 Dec 2026 07:24:30 +0000
Date: Tue, 15 Dec 2026 08:24:29 +0100
Message-ID: <87o6an3t1u.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Lucas De Marchi <demarchi@kernel.org>
Cc: Takashi Iwai <tiwai@suse.de>,
	linux-modules@vger.kernel.org
Subject: Re: [PATCH] libkmod: elf: Support extended modversions
In-Reply-To: <ayCgsqwlwwQKqiDJ@rpl>
References: <20261127165012.87004-1-tiwai@suse.de>
	<ayCgsqwlwwQKqiDJ@rpl>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spam-Flag: NO
X-Spam-Score: -12.30
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-0.999];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	URIBL_BLOCKED(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo,suse.com:url];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email,suse.com:url]
X-Spam-Level: 

On Tue, 15 Dec 2026 03:29:26 +0100,
Lucas De Marchi wrote:
> 
> On Fri, Nov 27, 2026 at 05:50:03PM +0100, Takashi Iwai wrote:
> > Kernels with CONFIG_EXTENDED_MODVERSIONS (which Rust support selects)
> > put the CRCs of all undefined symbols into the __version_ext_crcs and
> > __version_ext_names sections.  Symbols whose names don't fit into the
> > fixed size __versions entries (MODULE_NAME_LEN) appear only there,
> > hence most Rust of symbols are gone there.
> > 
> > Currently libkmod looked only at __versions, so it reported CRC 0 for
> > such symbols, and "depmod -e -E Module.symvers" printed false warnings
> > like:
> >  depmod: WARNING: .../rnull_mod.ko.zst disagrees about version of symbol _RNvXs0_NtCs8SrOILYbo5E_6kernel5errorNtB5_5ErrorNtNtCs7o82oapQthI_4core3fmt5Debug3fmt
> > 
> > Look up the extended tables when a symbol is not found in __versions.
> > Also clear SHF_ALLOC on the extended sections when the user forces
> > modversions, since the kernel prefers them over __versions when they
> > are present.
> > 
> > Link: https://bugzilla.suse.com/show_bug.cgi?id=1290766
> > Signed-off-by: Takashi Iwai <tiwai@suse.de>
> > ---
> > libkmod/libkmod-elf.c | 81 +++++++++++++++++++++++++++++++++++++++++--
> > 1 file changed, 79 insertions(+), 2 deletions(-)
> > 
> > diff --git a/libkmod/libkmod-elf.c b/libkmod/libkmod-elf.c
> > index c13e11430d17..a56469c3dd74 100644
> > --- a/libkmod/libkmod-elf.c
> > +++ b/libkmod/libkmod-elf.c
> > @@ -33,6 +33,8 @@ enum kmod_elf_section {
> > 	KMOD_ELF_SECTION_SYMTAB,
> > 	KMOD_ELF_SECTION_VERSIONS,
> > 	KMOD_ELF_SECTION_BUILD_ID,
> > +	KMOD_ELF_SECTION_VERSION_EXT_CRCS,
> > +	KMOD_ELF_SECTION_VERSION_EXT_NAMES,
> > 	KMOD_ELF_SECTION_MAX,
> > };
> > 
> > @@ -43,6 +45,8 @@ static const char *const section_name_map[] = {
> > 	[KMOD_ELF_SECTION_SYMTAB] = ".symtab",
> > 	[KMOD_ELF_SECTION_VERSIONS] = "__versions",
> > 	[KMOD_ELF_SECTION_BUILD_ID] = ".note.gnu.build-id",
> > +	[KMOD_ELF_SECTION_VERSION_EXT_CRCS] = "__version_ext_crcs",
> > +	[KMOD_ELF_SECTION_VERSION_EXT_NAMES] = "__version_ext_names",
> > };
> > 
> > struct kmod_elf {
> > @@ -581,12 +585,13 @@ int kmod_elf_get_modversions(const struct kmod_elf *elf, struct kmod_modversion
> > 	return count;
> > }
> > 
> > -static int elf_strip_versions_section(const struct kmod_elf *elf, uint8_t *changed)
> > +static int elf_strip_section(const struct kmod_elf *elf, const char *section,
> > +			     uint8_t *changed)
> > {
> > 	uint64_t off, size;
> > 	const void *buf;
> > 	/* the off and size values are not used, supply them as dummies */
> > -	int idx = kmod_elf_get_section(elf, "__versions", &off, &size);
> > +	int idx = kmod_elf_get_section(elf, section, &off, &size);
> > 	uint64_t val;
> > 
> > 	if (idx < 0)
> > @@ -608,6 +613,25 @@ static int elf_strip_versions_section(const struct kmod_elf *elf, uint8_t *chang
> > 	return elf_set_uint(elf, off, size, val, changed);
> > }
> > 
> > +static int elf_strip_versions_section(const struct kmod_elf *elf, uint8_t *changed)
> > +{
> > +	static const char *const sections[] = {
> > +		"__versions",
> > +		"__version_ext_crcs",
> > +		"__version_ext_names",
> > +	};
> > +	size_t i;
> > +	int err;
> > +
> > +	for (i = 0; i < ARRAY_SIZE(sections); i++) {
> > +		err = elf_strip_section(elf, sections[i], changed);
> > +		if (err < 0)
> > +			return err;
> > +	}
> > +
> > +	return 0;
> > +}
> > +
> > static int elf_strip_vermagic(const struct kmod_elf *elf, uint8_t *changed)
> > {
> > 	uint64_t i, sec_off, size;
> > @@ -955,6 +979,57 @@ static int kmod_elf_crc_find(const struct kmod_elf *elf, uint64_t off,
> > 	return -1;
> > }
> > 
> > +/*
> > + * Look up the CRC of a symbol in the extended modversions tables
> > + * (__version_ext_crcs / __version_ext_names). Kernels built with
> > + * CONFIG_EXTENDED_MODVERSIONS record all symbol CRCs there, including
> > + * those whose names are too long for __versions, e.g. Rust symbols.
> > + */
> > +static int kmod_elf_ext_crc_find(const struct kmod_elf *elf, const char *name,
> > +				 uint64_t *crc)
> > +{
> > +	uint64_t crc_off, crc_size, name_off, name_size, i, count;
> > +	const char *names;
> > +
> > +	crc_off = elf->sections[KMOD_ELF_SECTION_VERSION_EXT_CRCS].offset;
> > +	crc_size = elf->sections[KMOD_ELF_SECTION_VERSION_EXT_CRCS].size;
> > +	name_off = elf->sections[KMOD_ELF_SECTION_VERSION_EXT_NAMES].offset;
> > +	name_size = elf->sections[KMOD_ELF_SECTION_VERSION_EXT_NAMES].size;
> > +	if (crc_off == 0 || name_off == 0)
> > +		return -1;
> > +
> > +	if (crc_size % sizeof(uint32_t) != 0) {
> > +		ELFDBG(elf,
> > +		       "unexpected __version_ext_crcs of length %" PRIu64
> > +		       ", not multiple of %zu as expected.\n",
> > +		       crc_size, sizeof(uint32_t));
> > +		return -1;
> > +	}
> > +
> > +	count = crc_size / sizeof(uint32_t);
> > +	names = elf_get_mem(elf, name_off);
> > +
> > +	for (i = 0; i < count; i++) {
> > +		size_t len = strnlen(names, name_size);
> > +
> > +		if (len == name_size) {
> > +			ELFDBG(elf, "more extended version crcs than names\n");
> > +			return -1;
> > +		}
> > +
> > +		if (streq(name, names)) {
> > +			*crc = elf_get_uint(elf, crc_off + i * sizeof(uint32_t),
> > +					    sizeof(uint32_t));
> > +			return i;
> > +		}
> > +
> > +		names += len + 1;
> > +		name_size -= len + 1;
> > +	}
> > +
> > +	return -1;
> > +}
> > +
> > /* from module-init-tools:elfops_core.c */
> > #ifndef STT_REGISTER
> > #define STT_REGISTER 13 /* Global register reserved to app. */
> > @@ -1107,6 +1182,8 @@ int kmod_elf_get_dependency_symbols(const struct kmod_elf *elf,
> > 		idx = kmod_elf_crc_find(elf, ver_off, versionslen, name, &crc);
> > 		if (idx >= 0 && visited_versions != NULL)
> > 			visited_versions[idx] = 1;
> > +		else if (idx < 0 && kmod_elf_ext_crc_find(elf, name, &crc) < 0)
> > +			crc = 0;
> 
> why do we do this in the opposite order that the kernel does?
> I think we should follow the kernel here and prefer the extended table
> if we have one.

It's done so only from the compatibility POV.
I don't mind either way.

> Also, can you create a test module in the testsuite and build it with
> the additional CONFIG_EXTENDED_MODVERSIONS so we have coverage?

I'm not familiar with the testsuite, so someone else should take care
of it.


thanks,

Takashi
