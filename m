Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143611;
	b=AQQ10ZuCWN/zlGlAXuVx456yYF/b6nMQIpekdJckqOijV+l5dsN0O+X//EryNKB9//5e
	 y1YnDoxfoqe7+Z30YXJ89lJBPMuSvxSSEQCpfCtHpzqSp9uGU9RprEsn0YYr4IMc/U2gP
	 AhjePYlQRLaDmJnDltNQkEUMvPgpI0TJE3gXBF59DLGuThJ70oj8iNlOviABre6peMG9p
	 YDZz+bJwaGRZd6G4T9A7ceVEGWR3uyY3yBWsYKE9o7GAhKaQx53AXuJnUO11ob11hHNTW
	 UGzgHALeu+5tO54MNvL2x33UXi7ZiN98Kjw0C6m0KbI7Y1lSiIbmhWExt01N9PrauYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+MrhW6o9UagtvVcCw2DvXsc+Q6Y/B5NrqzIJzSNNwNE=;
	b=MnXkhnJ1rEcqS9PpUCxCuFjf9NbpksNAgKaIX653GlIfVi1aTO6D3QqecEkvon8BzVK1
	 9tduX68oomkxE+m2lSS5DUs7w1ZEwojlfzKvRxTld2dd9VVFA/+DzfTzwOYxt8ZxI/bnw
	 keop7TIatz8JWDgXVCR/QC0X8XA6k4Khh+WwsMuc2Yf95q3QWhUBsOaw8pWUU9fcLQY2/
	 eIEje787Ah0sM1q7Fb4QXz+VxtU/TvaeOT1oL+VQ2S+x+K/HgvpL87kRNUf3Eue3pDX9+
	 TixENorztEXD5wrqy5B7kaTOuyyjoxZYrryV7sTX9MPx7VViKKcuk69NIoD4JzxO67Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DFG/2SiQ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0424606A322
	for <linux-modules@vger.kernel.org>; Tue,  1 Dec 2026 16:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0424606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DFG/2SiQ
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c00c727a21so1002200e87.1
        for <linux-modules@vger.kernel.org>; Tue, 01 Dec 2026 08:46:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143609; cv=none;
        d=google.com; s=arc-20260327;
        b=Mc7U6o9l+Lp3l5Iqe6/iuoGgb2PSCpmMP+/3fZa0rk+yqrnoVHWBIdFHLT+sAsglz3
         3pHqFvCCWPqQcHH31Hiti+42SE5LTLLFKTzk7tcNAQjnwdX5pA5KE6dzq4SYHF7wW7mZ
         xtDJJraQHsR6eBWGSUL7htV6fR3kjY+y2ucROvoH4EBxlb37DbcgV6VdGBKl0wH4+LXP
         u5Q30XY2eYBjv91FLtgzrE0akWURVQZBwa5314R4xBRWuluQlF0VftXdl+8ZPfzkLg5V
         ckRuLb4xbQKrvytiVKcGiUoRWLoHKerS6+frlnWkYR4ALGszPsbvPWiD1h18TVHTHGDz
         9EhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+MrhW6o9UagtvVcCw2DvXsc+Q6Y/B5NrqzIJzSNNwNE=;
        fh=FfV6xbOW5YLCQBGT6jpijt2trcSY7VoCzUQOlCv8H1k=;
        b=kNggqY2yyNKYCLQELXkDB15H5kMwlbJ5CdVZUu4KPzNN7TdCu7rOTKDs9V+23prby0
         +ZpswlcSboRVxVN4fmbkv4Uhy9/w9Bg+FV8xaPc4l+bM6JooCBC4nC5XFIElLzLcdbjJ
         GuCK148Co55L0U+QSC6vahL4rJvXbKI9oXS/JiD0JBU0h4et+e/+rP55sBc24hjX2SNe
         dMsih+nVXa6N6TYX5YMzA7Nwgo2w8sCUT1Oc9XehupIlTE+ftjk2cMLoapZcURKm3oTP
         XYxudYYIdMpCuFA3Du+lBckI5lHcH6ZVBTByCBUlER3RKkCw5bWO8hTrrnt1lgQGiP3+
         /B1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143609; x=1796748409; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+MrhW6o9UagtvVcCw2DvXsc+Q6Y/B5NrqzIJzSNNwNE=;
        b=DFG/2SiQ4gxjICqtQHbtt5RgV6XkdX9NdD3s3tvpX88l9GGSxlObgtlwQvQH5APCl0
         Uhfq6MY0aqFrYm5hi616FQcOvstvOJOjRbBHZRVg87EiPXm8U5m5Ko+IDyYcm+YUxIWm
         VgN9jSxZ8R3g86i5jdeUeNjQ6se2/5kIXF8scGQW/dUSJhVPtcm3rJNU1do7aTJ0ieff
         FWfVt37pUW3MmWeKkA6XSlWYPKDaCo3OXx3anFMg3o4J+M+YmKTwMos6IULZpPuoWBEk
         exo6fe0miGNULhqoRiInyaADI2NhUKodIiLEjhoHX2m7MJ15YHuvlfIJFzeOnQHCDaHj
         WeaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143609; x=1796748409;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+MrhW6o9UagtvVcCw2DvXsc+Q6Y/B5NrqzIJzSNNwNE=;
        b=2ikmcEZjt4i7OcRGtszekhwROUrxtxMSyHJ2Zsd6Mv6Get2n6qCsxDgvbBWViMLniU
         J6LDcUv+hi0wyoJggPnxKT0VidET/m6PK0c7OE4/vaq2q0Xg5g/fFPGCV4h1RokMHS3W
         0d41Ni1iUFahVDgVXXRHOyRVxb6HiZpd4yeILEeJ6jNfHvnQLWFeLbaAJ7ApOBFYVsXh
         nw3Z1o2NcD0VDX7o9ZXAlDxb0oMHvroXEnNwPbGJYGabrHI25m+qJWGflBqkMDVnfID1
         Q33nlERDiRVSut3yb1BO5YSwH66KRuT2sYukNyCDmSB2nKgaxAp0UvyTx4ed/K5n6OkJ
         /ITA==
X-Forwarded-Encrypted: i=1; AL+hErEd6qhc1ZlysH6cTtz+l+hFLXVhtPacnU0RUuGL+I0+alSI54isE6jbbSOO0qhSbB0lz0lz3GUKCbGAOMnL@vger.kernel.org
X-Gm-Message-State: APuU4Z/aINOjP6k95L3CQmsYq3XT9MiLaOcLFt76hcheGSZA2gWOiDks
	+cwOgolatdu70DOwTyILCTUKKEw3f8YuQGS12JyH+fQwrUr4kFpBYa6elzdEN0LmX+IoO7sX7jn
	F71XBoraKaYF5UZ5Xp9OoSjNYwq4gpNw=
X-Gm-Gg: AZFdTZdw5FMCkObdaynoW7ox4vnGcR007FXM1ahfPRnfhaTmDDj85KDqHkwVRYAEqUo
	TjF0OEvbZIRhhbVwvpCQJR3tWmMf0oHW2RDOfGa+A/jN45GDBAQzZhvC6jS38syIRUWiMgzKLvM
	BrTizivmpqnrdpgXdI1+7VPjeVv5khfF3rRU9IOE8Bmhp+WxH/QuV+XCgWltQ9K+8e8DQ7yPrnO
	4DengIebR6AQlAIc7IBceFSL62FdwejFc28JA8sDm8vbeBnKJvZFVmudvuAO5kBoBPupkh2O2R6
	pjDMFCncuZWkhMBhZRDdc+5K/sSpDHbMoD2H+eljRdiWs1ZQqysbedNDiJ5Pw4JhuQ29W9iOTEC
	ZuJO6RC5Yo2UYEy8OIFjdL4DA3fHp3mDGj9wfkIItb2JAiAIj8VksEyBvhIfyowSXT8vTLOXIv7
	zkM16KLi4XpRi1CZfmlROEEMQmL3hrFgI6UnlybUMbpD2oezTBd8yT434d0Dr1s3g1Kt+FLWbeo
	ukLHMuikN5P5aUSuZU7v3d5m2dwbzg6lzH0oD5mlzTRuvv4JtYrtJi45B+Pdxm/Dk2IRAZz
X-Received: by 2002:a05:6512:2381:b0:5c0:b5c:4084 with SMTP id
 2adb3069b0e04-5c1bc69bf21mr13477490e87.1.1796143609151; Tue, 01 Dec 2026
 08:46:49 -0800 (PST)
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119-fix-rust-build-error-modversions-v2-1-1c2271cbcab5@gmail.com>
In-Reply-To: <20261119-fix-rust-build-error-modversions-v2-1-1c2271cbcab5@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 17:46:37 +0100
X-Gm-Features: Aa3M54pcNWRbmz8FBiULx-gALZ8K5fLNt-1awAB3CpY2xrjGjYuUcNOOX-wLKEk
Message-ID: <CANiq72n8uwO5ST7Rw3ihFnpw5F5-=D_Akm=YERQHbmw2A1syJQ@mail.gmail.com>
Subject: Re: [PATCH v2] rust: kbuild: generate a symbol version for rust_build_error
To: peder.bergan@gmail.com
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Matthew Maurer <mmaurer@google.com>, 
	Masahiro Yamada <masahiroy@kernel.org>, Gwan-gyeong Mun <gwan-gyeong.mun@intel.com>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kbuild@vger.kernel.org, linux-modules@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 19, 2026 at 11:19=E2=80=AFAM Peder Bergan via B4 Relay
<devnull+peder.bergan.gmail.com@kernel.org> wrote:
>
> From: Peder Bergan <peder.bergan@gmail.com>
>
> CONFIG_RUST_BUILD_ASSERT_ALLOW exports rust_build_error to modules.
> When CONFIG_MODVERSIONS is also enabled, modpost warns that the export
> has no symbol version and records a zero CRC because the build_error.o
> rule skips gendwarfksyms.
>
> Let the existing Rust library rule run gendwarfksyms for build_error.o
> so modpost gets a version calculated from the Rust definition.
>
> Fixes: ac61506bf2d1 ("rust: Use gendwarfksyms + extended modversions for =
CONFIG_MODVERSIONS")
> Reported-by: Gwan-gyeong Mun <gwan-gyeong.mun@intel.com>
> Closes: https://github.com/Rust-for-Linux/linux/issues/1201
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>

Applied to `rust-next` -- thanks everyone!

    [ For reference, the warning looks like:

        WARNING: modpost: vmlinux: EXPORT symbol 'rust_build_error'
version generation failed, symbol will not be versioned.
        Is 'rust_build_error' prototyped in <asm/asm-prototypes.h>?

          - Miguel ]

Cheers,
Miguel
