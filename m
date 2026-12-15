Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345918;
	b=ncocHvdSnkkvBsmNcvGvX/feXvs8FwKLGOLUNfbeFqyX1+9x1zfQCMMTwkXDEoj+JPtF
	 X0gw+jChYW7TyieOj1RYTCNuvRGDvEXGJQMrSg9XsvaidybszQb6JwJlQ9GB7U5bUAa7n
	 BB8mrxRWDSk9eio2VYfgNZ+s7Y2And/+Yi4k33savMXMYRJRbNytASmgh70Sb5Wrq8Iju
	 mnLa76qNfFfHAPEIJaDJwiVRr3wXo5y4y/4RTyo88KNWJjCJS2M3OYQ8ECy8YqV/aVInd
	 JupDxmzn9xDx0Dq4Hq8XiKNP/vPGlHmjIZ89YQjGrBA4tl9CycRsNrld8Cjes8VRU8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345918;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+u2WeSChmEnUezmCa7LFujO1IOZIPero7Mhxs0g3fBo=;
	b=EzQIL9qPZNWYDLte6AcOMsAZ/oP8kijRF8G4PDYOEthoIr+Vus6EhH7c4TAv78c86ca7
	 7YCE5xBXsadCVdhZh3XIIhFKj3yLCOcvp7rBQfcFHQcAn622CA/kNMcoq+V6Q8/5iJqNm
	 IY86DLIRKru8BSQbz5nmv9SIw8I8iFzr1pYvvG3jhskJUnWGshCZooqTBaGSpTih+ULlG
	 CDZGRPqIZ4qpaMguprwVGNiyJNPbX4Qhw+iXIfZn4WKAH3NikVUg/HRadTRQdee5yWkG5
	 CEH93b/soNYcXrZNkMDz8dqNKoBXQI/MRBe/3ybG4R+OLJaxYnc9lMIuGPeEgDulMWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N/v81bwe";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E471606A321;
	Tue, 15 Dec 2026 14:45:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N/v81bwe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 920971F01564;
	Tue, 15 Dec 2026 14:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345918;
	bh=+u2WeSChmEnUezmCa7LFujO1IOZIPero7Mhxs0g3fBo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N/v81bwespbGf/GgSmFrEyJMti2STp1rd1NoovO/iNdLRUg2yxgmCauJzNELTd+w1
	 Ow8AXqJfKQM/FAvhcAVIz4T0fmy67d9wW2HFlmjlCDeZU60Nv7RkznJEBuyb0tBcaP
	 Z5ll8+hz1cH8yyUpn87mGBqDbuWWirEJRIrHth31zJWqNI3jXK2+NAGbf26whi+Rni
	 jdVHQkjzj6aTUmlfO6t8y+5wCrWPD228n0pUjNguepGEpqsCUK9UkOkSSQuprE0jpg
	 xsB4keRRdWg0afFpUNCxK/jFD2T8eweVd1cr2wCXjsDgUz5eP+in5S7/AuJSTBojTO
	 q0OoGD/af0YEg==
Message-ID: <sashiko-outbox-270865@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 4/7] modpost: emit module descriptors as assembly
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TG9yZW56byBTdG9ha2VzIChBUk0p?= <ljs@kernel.org>, "Linus
 Torvalds" <torvalds@linux-foundation.org>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Nick Desaulniers" <ndesaulniers@google.com>, "Bill
 Wendling" <morbo@google.com>, "Justin Stitt" <justinstitt@google.com>, "Geert
 Uytterhoeven" <geert@linux-m68k.org>, "Luis Chamberlain" <mcgrof@kernel.org>, "Petr
 Pavlu" <petr.pavlu@suse.com>, "Daniel Gomez" <da.gomez@kernel.org>, "Sami
 Tolvanen" <samitolvanen@google.com>, "Aaron Tomlin" <atomlin@atomlin.com>, "Josh
 Poimboeuf" <jpoimboe@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Danilo
 Krummrich" <dakr@kernel.org>, "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir
 Duberstein" <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>, "Nicolas Schier" <n.schier@fritz.com>, "Kees
 Cook" <kees@kernel.org>, "Thomas Renninger" <trenn@suse.com>, "Shuah Khan" <shuah@kernel.org>, "John
 B. Wyatt IV" <jwyatt@redhat.com>, "John Kacur" <jkacur@redhat.com>
Cc: linux-kbuild@vger.kernel.org, linux-m68k@lists.linux-m68k.org, linux-modules@vger.kernel.org
In-Reply-To: <20261214-build-speedup-v8-4-166975741d62@kernel.org>
References: <20261214-build-speedup-v8-0-166975741d62@kernel.org>
 <20261214-build-speedup-v8-4-166975741d62@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 14:45:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] modpost: overlong module name triggers fatal() abort in
  add_asm_this_module()
--

commit d0a3733df5e6fc5d2be2814521461279bfd052a5
Author: Lorenzo Stoakes (ARM) <ljs@kernel.org>

modpost: emit module descriptors as assembly

This commit changes modpost to emit module descriptors as assembly
(*.mod.S) instead of C (*.mod.c), deriving struct module and struct
modversion_info layout from a new module-offsets.h header.

> diff --git a/scripts/mod/modpost.c b/scripts/mod/modpost.c
> index d2a8388a6c1b5..d01db8928517b 100644
> --- a/scripts/mod/modpost.c
> +++ b/scripts/mod/modpost.c

[ ... ]

> @@ -2210,30 +2061,445 @@ static void write_vmlinux_export_c_file(struct m=
odule *mod)

[ ... ]

> +/* Zero fill up to the offset. */
> +static void asm_skip_to(struct buffer *buf, unsigned int *pos,
> +			unsigned int offset)
> +{
> +	if (offset < *pos)
> +		fatal("__this_module field at offset %u overlaps the previous one\n",
> +		      offset);
> +	if (offset > *pos)
> +		buf_printf(buf, "\t.skip %u\n", offset - *pos);
> +
> +	*pos =3D offset;
> +}

[ ... ]

> +/* Emit one field of __this_module, returning its size. */
> +static unsigned int add_asm_this_module_field(struct buffer *buf,
> +					      const struct this_module_field *field)
> +{
> +	if (field->is_name) {
> +		buf_printf(buf, "\t.ascii \"%s\"\n", field->value);
> +		return strlen(field->value);
> +	}
> +
> +	buf_printf(buf, "\t" MOD_PTR_DIRECTIVE " %s\n", field->value);
> +	return MOD_SIZEOF_LONG;
> +}

[ ... ]

> +	for (i =3D 0; i < nr_fields; i++) {
> +		asm_skip_to(buf, &pos, fields[i].offset);
> +		pos +=3D add_asm_this_module_field(buf, &fields[i]);
> +	}
> +
> +	asm_skip_to(buf, &pos, MOD_SIZEOF_struct_module);

[Severity: Low]
Can an overlong module name trigger a fatal() abort in asm_skip_to()
here?

check_modname_len() records a non-fatal mod_error() when a module
basename reaches MODULE_NAME_LEN so modpost can finish checking the
remaining modules.  main() still calls write_mod_S_file() on it, where
add_asm_this_module_field() advances pos by the full unbounded strlen().

When the name overruns the next field offset (which under
CONFIG_RANDSTRUCT can sit immediately after name) or
MOD_SIZEOF_struct_module, asm_skip_to() hits offset < *pos and aborts
with a misleading layout-overlap error, dropping later diagnostics.

Bounding the emitted name or skipping add_asm_this_module() when the
name is too long would keep the non-fatal behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-build-spee=
dup-v8-0-166975741d62@kernel.org?part=3D4
