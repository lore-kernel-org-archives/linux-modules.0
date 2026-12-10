Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796867808;
	b=s8i6qIuPKHRSFcYjkWQAEy9M8tP5Zsw4xWHtlaxqah0zhU8hKvilUYZzshsarcK085fl
	 mk75NBYlBfzX9J9uzIV9H65dAnm7R4PVNIvNjMfnX9ahdQQQikRiYhE7Ky03PVosgSfd4
	 GNtpBto5EU9IS/DkHU/tyt0HRdHbuUVz8xJxrMpLsZpZ75CJ0+lDotyzGR7f9ZmLUXIRZ
	 rKHTRkqfBxaEafduLFbLzKIHix3BWAIGF6SIFGt+JN7LdMAkKU2gy8EMeTExH7ddkEQVd
	 3RIYNXxIKenw756UlQAT1zicqJbSLt78mPZ26+31AEXPginXjmn0UKhAsFb2MAzAiAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
	b=mmPjSME34rZkGYA7IDjhGq0mV80HblDB+h9c16eOSGHgoAkhQbiYHkVy6FtC/NkJPrNa
	 kU3uWxI4C3yY6vIalyq15QTegjAiYdvwRbQJxKCgR/Zw4jWyM5V3fFNvIpoyrU3Jbywo0
	 WVs7w+O9sY29Fv/3ihODfmpEDBCv6auQvk6XxHW0K5nx3/jvyKVKzs4Nr/67Dsu9ycDX8
	 IsAKwJdZh2oGKwK3L932eihgxOwF2U0CTY7gt+Z57X5tTQz9mPEjgzYOjUIDZpaelgfh0
	 a4ZtoaO99V6P9AR2JC/wtZeCHCUD4HkGRcfTbblFKOyLHg0+G0n9y+C1z4O3jmKNW0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hfxHeNWE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897D4606A329
	for <linux-modules@vger.kernel.org>; Thu, 10 Dec 2026 01:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 897D4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hfxHeNWE
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55435ba668so249822266b.0
        for <linux-modules@vger.kernel.org>; Wed, 09 Dec 2026 17:56:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796867807; cv=none;
        d=google.com; s=arc-20260327;
        b=jVGROrzvxFuEc9COYAvT5k2WmNILJP9SFfbdic+Txtnw12sJZVTp/rF1ahKnyvMTUC
         59Ak3dUS+LmuPGLvnTE+Nd93sdV1cNb5lOvBjAu4LZrGS6j/u4I+Z3GtANNWrlb7BgZG
         wStQ+gRqGyOSgkyw8dUDjv/R1phc/AVnIYy0WrMsihYdgKonhlw7aXHjSI0+jGgNDdFX
         vXHxANJekH+OM44xzdMeJvdmPJbFIsmLPOmmBOpnJt/4DUPGxa2+AxB0y/naAyqXNP0r
         55kEKONse4lsGn7sv48O4Xyb3WOZUgpEdyDbs6aAXW7aQeMoAtuDNDt+4bnLg/MtGHL4
         JTPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
        fh=JXu2f731HbGXckGzSvNO1Ux+a0AsMAdzaCG/ly7s2Fk=;
        b=MU4z9FkOfmL/Ijbdl2BuAkyrlbU8KMFERUwJzR6RkbCUcX61jhdnQmznIvVvJT98zv
         U8safpG9KZg4K3S74vTrIRIRLgifZFW7U0Qbet3wIuCeizpxC2dFgzbS7C52XtVTSlNa
         Uch4WXmxRc2jI1+Nr98WLWaLWA+YHMVJ2mEKoeITIwj+GwH3ldXzCJ3gYemfz5x64PUy
         XbrJ09oT6e7WDxe8F9pCX2xoaUpcwI4zr4sE+WEq3gZORdAsz/J9PbTiODLqP4HegEIU
         FrtAKKHxPYXSRZEaIKsdmvwLRXFoXkDZr9ztch1v4Eki3gI8Uq6ffxTfCVaxfppPQxei
         DtPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796867807; x=1797472607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
        b=hfxHeNWExUs4PCfCEU2TuCarmRZ3R6efmFd1kvI5Szh4Y+xmd/IGwEgDF9/nJTYivN
         D6QDsQjqk0Q21dzdj/XHDPQysBRbouvgtt2mqm2fGaQ8aZCVRRYFcf9VMlKRwiChriQI
         sFrMYUmH/d5frPlM0huBSztkXdzY/RdbvYwgntKDb2stcCi/LuXYt6+pFdzerWWGKbyR
         p87zBk6x+UcGWCeUaE8QpR7vIv2XHzbe1A1Ecea5b0fTZ0OpVZWCq4c/5bIQGY0K/V1J
         TmswIp/e0PmWMbzuQaeHxJX2VLNyResO1Z0We5dCQtAbW3tYEugyedytk56EQC0Phrvx
         aHnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867807; x=1797472607;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
        b=zKloDrx7i4LsIDZIcnP6CHrN5WN1Lv3hsha2p3pelmrQ01K1gkpVMeH5MNWd9FKIiJ
         LBaZTprJShrcMZpzQ0EhsLfg3257KUGDEQkWZaH8ztReqp8DSU5P2+Y9oNAM3OweXHPP
         l+Z8d2hyfgQDe9evUEO0jhigv18jmr75SLP+VTKm/5aQTsbTJKauWveU9tSQjhSIiKCS
         JynPSOvsk/LeJdb1zQToHs5ixuo2XKprZFdUYimlXH1z0cPAgkYsRwvFFYA58Ha+DpT+
         DbYy6QOVVEVGw07bCTKZ3xnCLz2fYFXg+ek/RzJe2By0NViODXQPgwjPA0wHnIvsDJlz
         YQBQ==
X-Forwarded-Encrypted: i=1; AL+hErEluXT10BdE4dw55QgWCbDCtWM8mnFBCxwKVIrrFTkgCb0doypbIzpRGZUN/Mhj7U+sMSgt04TLwiYzx5eJ@vger.kernel.org
X-Gm-Message-State: AB4q+uGRZC0UVokM7KXR0POcfK8ynvxNZFrNDelKklXx7BCVGi9IBCGK
	s987YWVAPkCdgkcsQEzvIrlbSlLWDF8XHUmaegscki74XiKyq1sxcTyFvHrR0prXoV4lBrv2vYA
	Ud/nO0P/XgMB9cp+VZ8gnBCDoxPkmpAEcYiuID9Uz
X-Gm-Gg: AZFdTZfhYpxCD30DmNTtb9hQzqdeNcvC3QkhDseHsBlqJU2gkAELBvVipFa5balUHDW
	aC9J48IczEZO4sNjqRI5HnGM3rnyddrG4DjYInJCePf3TOZWK1OWaBwMGRSZ8Sc6wKGA44To7Qr
	1SF67xeujbu72UaN1dUqEeyVPU7ULsyu27p07ra1Hy9ocP5lItdnx6bBHWvjqPbrWFq9vcVxVdP
	k3tP9L9LHj86IpsmX4UjkXUkJAldtZ/wUWhKZAd7sAxt1Qnk4AnYGXWqaSvtBaO84YeGvUnqxfx
	bnaoP/cue6pllxpVD3cwMHmIsQRrll+sLTQ2pFJ0aSpnZ52kqzUg3SLF4c+bxVTv44xfwvxJj5G
	9neBTwkxWzLLSG/cxLPgIRKsrO26k0dNZlDt0oZtQlHn+m8m/DOQ6Q3frfNnWDo7uAEJ4/O4R2j
	sl6nxb4w3Y5VpIY0iw
X-Received: by 2002:a17:907:7f88:b0:c55:8f9e:ad15 with SMTP id
 a640c23a62f3a-c5596609b62mr337813266b.43.1796867806625; Wed, 09 Dec 2026
 17:56:46 -0800 (PST)
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com> <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
In-Reply-To: <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
From: Samuel Wu <wusamuel@google.com>
Date: Wed, 9 Dec 2026 17:56:35 -0800
X-Gm-Features: Aa3M54o03mR4tWuSfpG35gf3DM_U-cTnHbvEXzLuVekVhkqQiK8C0sYTxmyKBnI
Message-ID: <CAG2Kctpx=dB6SvS812Ex+u20MhYqExMHu=jAb+0ix14L3=8HMw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>, Christian Brauner <brauner@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, david.laight.linux@gmail.com, 
	pmladek@suse.com, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:59=E2=80=AFPM Andrii Nakryiko
<andrii.nakryiko@gmail.com> wrote:
>
> On Tue, Dec 1, 2026 at 4:15=E2=80=AFPM Samuel Wu <wusamuel@google.com> wr=
ote:
> > 1. libbpf typeless ksym (8CPU Cuttlefish VM, BPF):
> >    Metric                      Text parse  KALLSYMS_QUERY   Change
> >    --------------------------  ----------  ---------------  -----------=
-
> >    Resolve 11 typeless ksyms   152.6 ms    4.41 ms          ~35x
> >
> > 2. Perfetto symbolization (8CPU x86-64 VM, 175k-line):
> >    Metric                      Text parse  KALLSYMS_QUERY   Change
> >    --------------------------  ----------  ---------------  -------
> >    Init                        131.0 ms    0.04 ms          ~3000x
> >    50k symbolizations          28.6 ms     3.5 ms           ~8x
> >    traced_probes VmRSS         15.0 MB     4.5 MB           -70%
> >    traced_probes VmHWM         23.7 MB     4.5 MB           -81%
> >
>
> The series looks good to me and numbers are pretty great, looking
> forward to be able to use this everywhere.
>
> Not sure which tree this ought to go through, though?
>
> Either way, for the series:
>
> Acked-by: Andrii Nakryiko <andrii@kernel.org>

Thanks Andrii!

Since patches 3, 7, 9, and 10 touch bpf, routing them through bpf-next
seems natural.

Christian, Andrew: with Reviewed-by from Randy on patch 1 and Petr on
patch 2, would you be okay with the remaining non-bpf patches (patches
4-6, 8; fs.h, kallsyms.c, selftests/proc) going through bpf-next with
your ack?

--Sam
