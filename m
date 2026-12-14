Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289003;
	b=NPdCGv5bekBHDV3b8zdhTtUklowjW7VS68d4NTeXzhwMM9cYL+irDqRGj8a4r01Q0yFC
	 MXx9GMUfuw4XDtPmnhfyFDQcKo6dPID1OZM+hNkUWskFtFBbRzxd1+Yc8sL99iELCN4w3
	 wKIWmTR5+ARBD3QJ4d/G8C2RpgE+zRRBoicAZM+EN10OLkcHj0O+qZiSxah8/+gTDRTw3
	 oWqoE8Vh14KaFyEizohCUsI6gDbwWumkbQm7nErb07n0LzVCaWIg+Rj48oysQpR7DR6RQ
	 KCBYjst3kLb+ObxNX9o4TzHfr85kWgv8fTlIo2s7dhC7dzWUqlA94K4IHJyWeNY6WQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289003;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=heBuVpuMrKUtxDrlVtvEPGjvVu58JxDGmyFxXw42k2c=;
	b=hDPM9sALvJMdzEwLbh8BE4bY1e7MWYIAmUDxI+wGZBWWWEoE/srCWE1X9fG7qEw6g2oG
	 aRaR1le6tPKYB8mn4Y6MK3NxgCe53xpdE0JHL2mkyHKbWkbiM6nod4TwD+q8a10uRajeX
	 qJ0ycbdcJ6+LoEfLK2AHXR+UiizJggHEPGDH3XFC8zB4D93xJQHAbYUbbaujVHabfcs5l
	 EdRXf4VHxquMXrZ1weVJNiCOvb5WhFquetcDgLI1SH83kkiN+SgxHuUtmetuHQINPpZX0
	 ixmV/q4nDe4xYKDxajWF18ttl7E5fzB98wq/N5D/nVq6UqPfGZBTwuyCMfGbCX8MfZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKNuZuKQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4359F606A33C;
	Mon, 14 Dec 2026 22:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKNuZuKQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 898F11F01564;
	Mon, 14 Dec 2026 22:56:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797289003;
	bh=heBuVpuMrKUtxDrlVtvEPGjvVu58JxDGmyFxXw42k2c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UKNuZuKQ0m+4RfSTK5Q68cTZnneeEwnO2s8JH1Q0fdezEFt9pDpPPm2SU5tNYB1Ai
	 x7y2LzpYc9TBRS3jqDNQyZ9kspiWEU9zYo3g5l0QCprG+VCj5xhTqoL7MxUm1mB6Ka
	 PgRa2FrH5C63h/ABeeazAsyQ7ACzgV6FoJ+gmOtWrBYKp54HtKE+g6nrmjoNvTNiUq
	 DpktH7GK++4bn0mtx5BlhasZ/lBuiD6g8/at3Qpe43trspl2kfzNdOAC9+0iiAxvjk
	 txub7VrbnPDQZxXGR/rDEPmUH+s6oYbYlxBEFwWdCwm00RDOrMm1XudL80IO+BNjPc
	 pOsrgqlVYiysw==
Date: Mon, 14 Dec 2026 15:56:36 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Giuliano Procida <gprocida@google.com>, Nicolas Schier <nsc@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>, rust-for-linux@vger.kernel.org,
	Alice Ryhl <aliceryhl@google.com>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	linux-modules@vger.kernel.org, Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Aaron Tomlin <atomlin@atomlin.com>,
	Linux Kbuild mailing list <linux-kbuild@vger.kernel.org>
Subject: Re: [PATCH v5 1/4] kbuild: respect skip_gendwarfksyms in
 cmd_gensymtypes_S
Message-ID: <20261214225636.GB1245957@ax162>
References: <20261112121512.1670347-1-gprocida@google.com>
 <20261112121512.1670347-2-gprocida@google.com>
 <CANiq72n7=R6Lto5v7beUr5Np+qOpW1jajebRSKHCrRhyDvPfZA@mail.gmail.com>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CANiq72n7=R6Lto5v7beUr5Np+qOpW1jajebRSKHCrRhyDvPfZA@mail.gmail.com>

On Mon, Dec 14, 2026 at 03:49:17PM +0100, Miguel Ojeda wrote:
> On Thu, Nov 12, 2026 at 1:15 PM Giuliano Procida <gprocida@google.com> wrote:
> >
> > Commit 9c3681f9b9fd ("kbuild: Add gendwarfksyms as an alternative to
> > genksyms") added `skip_gendwarfksyms` handling to `cmd_gensymtypes_c` so
> > that `rust/exports.o` could skip symbol version generation, as CRCs are
> > computed directly from the defining Rust and helper object files.
> >
> > `cmd_gensymtypes_S` is meant to mirror `cmd_gensymtypes_c`, as noted in
> > the comments above both definitions, but omitted the
> > `skip_gendwarfksyms` check. Respect `skip_gendwarfksyms` in
> > `cmd_gensymtypes_S` as well so that `rust/exports.c` can be converted to
> > assembly without `getasmexports` attempting to compile undeclared Rust
> > and helper symbols against `<asm/asm-prototypes.h>` when
> > `CONFIG_MODVERSIONS` is enabled.
> >
> > Signed-off-by: Giuliano Procida <gprocida@google.com>
> 
> Cc'ing the Kbuild folks, since this one touches `scripts/Makefile.build`.

Thanks, patch seems fine to me, so I assume it will go with the rest of
the series.

Acked-by: Nathan Chancellor <nathan@kernel.org>

-- 
Cheers,
Nathan
