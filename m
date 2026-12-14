Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259773;
	b=WfdFiYVNmvXJBXEU3WtmTB2PqxlUYTsDfFCkgNTb6mJl/jTfuLHqg/pF2xxTaDYDrFLt
	 8WzvY//68Lwwkiqy0TaiaFEbKZGTMmOO8PuB2vkybWph1gu+DX/VZ0HTbiOVo2i83qvxi
	 gdfe/sTB5KL1/nkfyh3KeUqB92Q7U5UoYsl4uD0Hsd/oqg80WYuRbK82ihsf1vmNdbBHz
	 dzP0ved32gK7yeOu0UAyNEXZZ7toyltF/fuFVZSvVr+YnkQCtcN9/gXj1qJc6C5HTelb/
	 yDNSCQSpiu/uLGcKVLJnrD+ialJld1txnwGQYrdLGkL/c9JxTA7ZGA6K+OiVwBjI2XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FQfJZB/JzsY6EnNIEUXvbcGsj6DnI8EdNCNHplOx/S0=;
	b=F4rYmUYRJSY38eYqY7tM8b5W6P8JIvlDqzzJ3pchdjR3R6zx+awSTNXpOzeSnRnFDXSC
	 zcm8zxI8huCI8nq0c1JgcICUkmnsV5HkZPeG6Tdm+fhJ9yTDu4w79koIBLcfqDnGFdecJ
	 1PetkSU1VfB1vyaUm6cnuhIzPrv5XwbnZcL9oWrldAk5S3CIIYIEhn6RN61kHKO0azfzY
	 exNCLhMpl7OPIwp4xMRKIC9ZOmHx4hiDPyJjjedQcpSiLddYVwnJ3ZbUQxiG0W6UPD0kl
	 v4m60nDJLgZtkes/knIBL+pji89KprVGR8tT1xQMgYe5Xa9KdnMdW5VOAcNO4RQnx5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrRhqpZM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D70C60712F4
	for <linux-modules@vger.kernel.org>; Mon, 14 Dec 2026 14:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D70C60712F4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrRhqpZM
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c50f9f5082so116759e87.0
        for <linux-modules@vger.kernel.org>; Mon, 14 Dec 2026 06:49:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797259771; cv=none;
        d=google.com; s=arc-20260327;
        b=fj5OyAV7tjovK5xGeTuuzNmdoOzgkmHqlNGDrQVOzEQ9nx39uD97UqwdlFzSIp4Zpi
         50aw2i4F2X6chhLBzHr2SOmjl2bpYJ2RgFoW2/I7EvJBukSmql3ALwJHCompkbzonJwK
         zwEDBr7O+0HDaOgTHRho9qdwrAFtiD8SzsTyBVdPXDEBFLgmlHGKXG6giAPfwisPOFCP
         LHnqgs0PRUmR18K5RPaoAEXuqnD/j1Xp1w1viX+41804QRuO6zIbJwoXM8Hon9QFMBc/
         b0Deu8nCE6qP62pQbA0ubdJs+h82Hp1gyX812HuMCsCyFmPOsi/ENEIrgyuHk/N3Xh7x
         i8ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FQfJZB/JzsY6EnNIEUXvbcGsj6DnI8EdNCNHplOx/S0=;
        fh=qsvdXm2LJ/6ebntc+2KL0iszTyx675l2bEDcYr+40QE=;
        b=c8l74NeRzZWJTjv/livsHgGpyKcEYVKOMmu7Sm93ZKxxDAfqvX3FVnoYWvFFGVjcse
         QEcbsfSpkTU15fodnYpzyVJpz1qa8mBIdKIlmIiWIaHiEXpEouPMQcWzLc6Pabzzr/QU
         3/XMP00OY0RmUcZbnafxoWddQEmOdubIJ5iCcCqvlJhMfYGa7V13KIhUAhnycK7MKLDP
         8nMEoYgr99DpGEBQFaUPkEU4cFB1uztvpCC+q9Q4xNuWjnuYEWe/hEJYIRbpYXjaLMVm
         4Nm/uY+wnz/u09Sto4Pql9iZ5WTU8rcbhNqenXtBErIRH2nVPJd1pRwfxu1/rAl46vHj
         s6Lg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259771; x=1797864571; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FQfJZB/JzsY6EnNIEUXvbcGsj6DnI8EdNCNHplOx/S0=;
        b=qrRhqpZMuYqDxLb07nkatMlUKrBXmBf4YB9MR54CCG+RYdo0JEedg1tVLabYX3/9yO
         wz/rSPolMltqWAdlEx6QSM2iqHwcevMLnuMk5UKgmADUmXfSS4H4JPtwdGHHEJZNN2wv
         ea4Nm71OFxfiFDLO9Y1jGh+Hat4Xu75B51y9NvvQIUorSb8q3hGpH9D52tbhArFxLnar
         6GfDagavo9QiuLIcRVZ0fKwbTEEKQ+IiFMcryNSns5H+1I/A8wbNvWsaQIJXFIiLjfEq
         RtKCttjmVtIcufEnGHWg42qCVTAu1AmkjYxHZVGuQq6XWNvLbBtM+ckF0uMIURnaHh6u
         xhtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259771; x=1797864571;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FQfJZB/JzsY6EnNIEUXvbcGsj6DnI8EdNCNHplOx/S0=;
        b=GCZzxKEsWD2QQLYbu353eVwVDj+0NOmcu6BCGoe98NpcBEGHQ/HK3WIvveDCZONeS8
         2g8v/L6CSBA+3WF+3i35C9RHxjwR92fOtc0MRLy95gGXKA/Knt/bkUTm+e0R036nRvhm
         nfHp46Ptv72fVcV+TiopLgkHAeKJmVnTPZ6Hk7e78bDm86mDbj4wRy3mNdlrs0U2R0Gt
         AvGKjK/N2jo0OlcuEJ0q+NtBBWNli51CkU7qkfXVJ/I6/PfOCJRNh+HHRk3oekk2OSHJ
         HgnrGEKKw1AjMXfmExrPXfLmfpTGSjwjSZvbvUbLFsraGuOTggUU5gwoYAynNxKfkadB
         Jy9w==
X-Forwarded-Encrypted: i=1; AL+hErEV0bcIFXqDIJE0ceZXkc7RYbzi6WgaP5pKD/jjfLNCzfYcad/XVqX/sHsfPTdkYF7F4tawQl4RQt+q+UU+@vger.kernel.org
X-Gm-Message-State: AB4q+uFrCXOa+P0ukB/MCfZqaD33xGTJPXbPJrYOy5qOjHR7tCu1oI4E
	8uQku7fEAwPTu4gujcbOKhD36sFF0HHB2y6aXZo+2IMLnCMgZbUjW07qcuVPNz7Ic+SdvWs84Ha
	QC//NS85g+xSZRy+yU2xL/iY0vME39iNATw==
X-Gm-Gg: AZFdTZcYp86ZQ4wfhfRnpu+NV2NqJokRzVcTpYM/yVRmOJbgYKnr210/TPjx3E3jG/8
	RuhHfldrgm+9fBvHfXEHZOq/r8yANaDIuP16+GB8WEMs6qk1BAXg8HJg6v6blcs56tOLfk/Qe7e
	pq5ZLbB3NUf0XnF/vSgcFrtAoEvs7FVVN4BdDzjtUEEVOU9I2VBW1SsPBrw9Oc6KeUHSZHTIKI6
	E3hjKDkEeM8pzTodq27eeib9kQjT75LOmrnKSJD33mRqlvA8xbOEh8A2VmO88tQbflPRYsah98S
	J++LOSuAGyREw/cJ7Xbwc/B59uYmH2jIizjQ+2urtTi2B1heoNXGnS6jThtfnKdKHL6zBwL0vyp
	ofOPFVOIJ5wflyvAEvWB9tN9IGVUebeZihMng4bXrGlDuGQyTctnE8vQry3oJkW4J+8fJppq917
	OpC/snuDubCZPi/yIYrXZUbMxFk+pxIPaokYM7zaUqsuEac4tYnEr6qvCL2P596IaKdGn+XazEE
	mzP7q6VAihBMt9wCdIgT2QZLkWEVmBct33lFYseNNkMCdwcP4sVMxuL5b+ifXDmZ+MpoyY=
X-Received: by 2002:a05:6512:224d:b0:5c3:9015:772e with SMTP id
 2adb3069b0e04-5c5122fabdamr2147539e87.1.1797259770450; Mon, 14 Dec 2026
 06:49:30 -0800 (PST)
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112121512.1670347-1-gprocida@google.com> <20261112121512.1670347-2-gprocida@google.com>
In-Reply-To: <20261112121512.1670347-2-gprocida@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 15:49:17 +0100
X-Gm-Features: Aa3M54pCJXF8EB1Sd5QgxQKNHA4CD891AKAvT8EHHo0wysS6KGQ3gN140oOSlMk
Message-ID: <CANiq72n7=R6Lto5v7beUr5Np+qOpW1jajebRSKHCrRhyDvPfZA@mail.gmail.com>
Subject: Re: [PATCH v5 1/4] kbuild: respect skip_gendwarfksyms in cmd_gensymtypes_S
To: Giuliano Procida <gprocida@google.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, rust-for-linux@vger.kernel.org, 
	Alice Ryhl <aliceryhl@google.com>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-modules@vger.kernel.org, Luis Chamberlain <mcgrof@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, 
	Linux Kbuild mailing list <linux-kbuild@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 12, 2026 at 1:15=E2=80=AFPM Giuliano Procida <gprocida@google.c=
om> wrote:
>
> Commit 9c3681f9b9fd ("kbuild: Add gendwarfksyms as an alternative to
> genksyms") added `skip_gendwarfksyms` handling to `cmd_gensymtypes_c` so
> that `rust/exports.o` could skip symbol version generation, as CRCs are
> computed directly from the defining Rust and helper object files.
>
> `cmd_gensymtypes_S` is meant to mirror `cmd_gensymtypes_c`, as noted in
> the comments above both definitions, but omitted the
> `skip_gendwarfksyms` check. Respect `skip_gendwarfksyms` in
> `cmd_gensymtypes_S` as well so that `rust/exports.c` can be converted to
> assembly without `getasmexports` attempting to compile undeclared Rust
> and helper symbols against `<asm/asm-prototypes.h>` when
> `CONFIG_MODVERSIONS` is enabled.
>
> Signed-off-by: Giuliano Procida <gprocida@google.com>

Cc'ing the Kbuild folks, since this one touches `scripts/Makefile.build`.

The series, which is also interesting, is at:

  https://lore.kernel.org/all/20261112121512.1670347-1-gprocida@google.com/

Cheers,
Miguel
