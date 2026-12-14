Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259074;
	b=NW4vspJ7RIKOvVzP86Hf567JQmQLes3jP7F6hZBnpjyuvgA+GvAiTxerVaBbPGNYCnO8
	 h+m65RdSGGjPgjReW4UmUe9gsJMEWU1bLdcSQjNCHsFvdJAnEoocZUorbijTyvE2WGAwW
	 BFZ3j0NQtULnpMlskozyfrpvhmxqM0o782c7V4Uoh95+Sjn6pqMPf6VJrh7YIKiaFR7RP
	 geKLlUuoOW13twh44EAimLKqnxX3Fg0ft+VLR63P9TywgWF2B8zveQpSYsjx6vqqs5U0h
	 PW+/7FaTqNMX7CUjZ+OZNUltrAYN8uJvN3VecRqCsi9kSwgD09G56UkuNMhyZ5eiLWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259074;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=p2YNdXEUkFOD7fg/0u4KPpC9UwCpD6PrWL+QTRwA1Tw=;
	b=S9sh1+79MsYyTMDiOWSIIPj7Qs/6IxpMl6WzEiBKWPrVUdOYTXxzPvXE/dpuQM7fDec+
	 i8QGIX8xQKltczYonexX3xXJ1O9+ZfQdUTG96wsjLF3dDzPK3rG9apOG2KyZqHV/LO0vU
	 vz8+1+qbISAS5c7OkCIDTmzvtAxxG0YCiItsDPlUWNTGvxn4qe1/0MFOIvRY5M8q06cVq
	 UENYhLqHMwY3scJKfJ6nT/F1UiMbh4iYHf8Ona620Vg5Fchj/p3bjWQCQrEQWKXkg/j0H
	 4bHmrr0CFrJ8XLM6t5QlZU7//EWDDB5TK18wJ+7y0VupsUvxDMslhNpSN0n9AbpRsQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbEZwWfG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B011606A327;
	Mon, 14 Dec 2026 14:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbEZwWfG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB6C51F01563;
	Mon, 14 Dec 2026 14:37:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259073;
	bh=p2YNdXEUkFOD7fg/0u4KPpC9UwCpD6PrWL+QTRwA1Tw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mbEZwWfGTn49N265WCF0cUyBElmV2uJQIQ+F8CthEzQJCL0XUBVgb1JnUZwVvdgfB
	 Ah532Iu4n72g8YaF7plXdeFCVLmPsXChUnyS35/BRdGYtPN2B23w5aHxQb5nrrqk07
	 05X3ViaK1cP1A/uqKvQbUOvpKHh5aPF3P8/H5RKPsi88RB5RDX91+vDmft4tBsdoCP
	 RoxGmspS7azGm2xoYaSwMZIRToOeFF04afG5B7onbgj7MVIKoSAF1bSTIMu7Ja14gn
	 d61oo5RNMgnsfjI7rUcdJ+oNfFIhKSPhAFgR+GNMC4dZJtwyBB1aoXqrta3Jrq11kl
	 kT0aacotDrEgA==
Date: Mon, 14 Dec 2026 14:37:44 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Petr Pavlu <petr.pavlu@suse.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, 
	Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, 
	Nicolas Schier <n.schier@fritz.com>, Kees Cook <kees@kernel.org>, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, linux-m68k@lists.linux-m68k.org, 
	linux-modules@vger.kernel.org, rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v7 3/7] modpost: cache section relocation mismatch state
Message-ID: <ax_86Af-B9OYyneO@gremlin>
References: <20261204-build-speedup-v7-0-19a89034d8d1@kernel.org>
 <20261204-build-speedup-v7-3-19a89034d8d1@kernel.org>
 <92159c20-baf7-4a07-9f23-4e7835cc7edb@suse.com>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <92159c20-baf7-4a07-9f23-4e7835cc7edb@suse.com>

On Tue, Dec 08, 2026 at 02:00:37PM +0100, Petr Pavlu wrote:
> On 12/4/26 9:27 PM, Lorenzo Stoakes (ARM) wrote:
> > diff --git a/scripts/mod/modpost.c b/scripts/mod/modpost.c
> > index 75374c64b8cc..b23b2bd727a8 100644
> > --- a/scripts/mod/modpost.c
> > +++ b/scripts/mod/modpost.c
> > @@ -886,6 +886,10 @@ static const struct sectioncheck sectioncheck[] = {
> >  }
> >  };
> >
> > +#define NR_SECTION_CHECKS	ARRAY_SIZE(sectioncheck)
> > +/* A source section's class is the set of sectioncheck[] entries matching it. */
> > +#define SECTION_CHECK_CLASSES	(1U << NR_SECTION_CHECKS)
> > +
> >  static const struct sectioncheck *section_mismatch(
> >  		const char *fromsec, const char *tosec)
> >  {
> > [...]
> > @@ -1155,12 +1159,79 @@ static void check_export_symbol(struct module *mod, struct elf_info *elf,
> >  			 name);
> >  }
> >
> > +/* Which sectioncheck[] entries apply to a source section decides the result. */
> > +static unsigned int section_check_mask(const char *fromsec)
> > +{
> > +	unsigned int mask = 0;
> > +	int i;
> > +
> > +	for (i = 0; i < NR_SECTION_CHECKS; i++) {
> > +		if (match(fromsec, sectioncheck[i].fromsec))
> > +			mask |= 1U << i;
> > +	}
> > +
> > +	return mask;
> > +}
> > +
> > +static void init_mismatch_caches(struct elf_info *elf)
> > +{
> > +	elf->mismatch_caches = xcalloc(SECTION_CHECK_CLASSES * elf->num_sections,
> > +				       sizeof(*elf->mismatch_caches));
>
> Doesn't mismatch_caches end up rather sparse? The entries in
> sectioncheck have disjoint fromsec selectors, so most of the entries in
> mismatch_caches never get used.
>
> section_mismatch() currently iterates over all entries in sectioncheck
> until it finds the first problem, but it could also be changed to stop
> at the first fromsec match.

Yes, good points! I've fixed that for v8 by searching for the first entry whose
from-section pattern matches in section_mismatch() (actually I eliminate that
function, split out into section_check[_fails]() helpers).

That way the caches are one row per sectioncheck[] entry (so 5 instead of 32).

>
> > diff --git a/scripts/mod/modpost.h b/scripts/mod/modpost.h
> > index 666beca685e4..98c06e78db38 100644
> > --- a/scripts/mod/modpost.h
> > +++ b/scripts/mod/modpost.h
> > @@ -160,6 +160,17 @@ struct elf_info {
> >  	Elf32_Word   *symtab_shndx_stop;
> >
> >  	struct symsearch *symsearch;
> > +
> > +	/*
> > +	 * Section mismatch caches, one per class of source section (the
> > +	 * sectioncheck[] entries matching it), indexed by destination section:
> > +	 *   0 - uncached.
> > +	 *  -1 - no mismatch.
> > +	 *  >0 - mismatch index + 1.
> > +	 * mismatch_cache is the one for the section being checked.
> > +	 */
> > +	int *mismatch_caches;
> > +	int *mismatch_cache;
>
> mismatch_cache(s) could be declared as 'char *' to reduce their memory
> usage. Potentially, this could be reduced to 2 bits per tosec by taking
> advantage of the fact that the mismatch index is already encoded in the
> row selected from mismatch_caches.

Have gone with '[unsigned] char *', 2 bits was fiddly and the whole thing ends
up being like 5 bytes per destination section, which maxed out at 673 KiB on a
large tree (weirdly, _m68k_ allmodconfig with ~140k sections - selects
HAVE_LD_DEAD_CODE_DATA_ELIMINATION so generates more). This is down from 32
_ints_ per section.

--
Cheers, Lorenzo
