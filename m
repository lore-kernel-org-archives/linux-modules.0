Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796858081;
	b=neawXSCrJbL/o3h0jrhU6ae0cxHAyVe2CmNowKOLwrulQ4Gkw+ebrPBgeo2x49SX30th
	 udrjYA9TyzsrzqUcBz9TB2z+ak10YjuD4lZQLEZgCscD4qZVi2vk7kHJHV5Q9LD/aELuQ
	 TEBwQ/pFkU4uSNIwGyOY6I3u6eGf10gODee+Qfh5WXbnKTHtdaiSqv5ua2yO8nZt+nCS1
	 FM0ByJwlj3fBLK7DLzdMI5T7jHrEltmQ/OU01mSZZMbtYAjd88LkJ+GPA1vOpoyeQWzHX
	 sJBXNQ6j9vmwV2nlqL59/i07X0cwEoIGs5qUmbU+dmrPDKsWGHQ9ZcipL4fNrtCZlWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
	b=r9dx+/muZa+F927tNPD2J1dj9uBMQbWyvcruU1iDVaKD8aMmGOpNBldcPuJsW+iMDF3O
	 O/c0/YXDuSYzRMj8aEEBuAMSQmwJDrpid7l8L/mBoLYFP+FhpYV3Vcq7OXLYfT7Qq51+O
	 WToshkmaxnf4EWbG1KOv2f11WIlcHrST0p+A187q0gdfLkvZXqal2HGSvy0ysHcEAa4VP
	 O2CsyEuDwh+NKq4ZufTDegf5S3HvOkZXAifS0JfDlVE3J+3lBL9C7Bd80ZmJDzXJbZT1U
	 KJLTdVT4JhpFcsDWcbzN8a0EZawp16xIx4lT83EEoXXalD2FP/ztaBRmdXRPXgutugA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IsQnFh4f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5839606A31A
	for <linux-modules@vger.kernel.org>; Wed,  9 Dec 2026 23:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5839606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IsQnFh4f
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so27300f8f.0
        for <linux-modules@vger.kernel.org>; Wed, 09 Dec 2026 15:14:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796858079; cv=none;
        d=google.com; s=arc-20260327;
        b=IRaxDlpE+t/Jb5aqnFYP+H6K6ABb5jAj6A+0xx04HbB3NaFh+0dN+atIqqaGQYRVdA
         dfQA2UQzTcceeHQPSBTmoBJ0ZGKxWYwJy8fB7Hcagx2RSKztc5rAtcK+0CyeIDjhUJd2
         9R+CNx4mpmQ0wz7aozDLcWX2TZVG7D9ry4qvI8cfajBGYIcsY+ynFCTvvU8eWKh5GS32
         G7ENMcYir1xvHf6mtjocBFljArZpUipS/Ifm1ZcY6ONlKtIVbanDN26gTsiOh5CzO+TZ
         jBZ+aHE34J9Y/d2UVhE2jeE77gTpIkmczJz7XKJ65rTWiC2RRBsM+mmWfw7qsaisX5P8
         O8wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        fh=VdP8+dtsbne6DX412oDAsTOIwIUGFAD4Ucr0QYiOdMU=;
        b=dpGNcGTnaxfE4VQA6XdN/0Pitny9FxTsWQgg1WMa8tGyZYyu22JHJ6iT76lGUIvcxn
         ejBG60gM9x42gH/RTvUSrs62HtMDnOOilMiKeKmz2l4t1TL6M8HpNh22A7g3p6kqaIs3
         J8IQ5J+uiCerRpBpMol1R3gB61JhNLN26xjJJJxQZoScBLKZluf8OSgEBM9tMm61S3pK
         VSy56Id0e1vkl3zCyHbAqY6sgmbsXd/K9gtDs1bsvzPX6RC/pC3+fJ0fS4USkU0BjQYN
         RH+YC3dQTjha8HTqPmrjKsHLKGxAzRqjAZPsM/BhQu767gvd5fvbtKGsEI89XHytrCAo
         7Iig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796858079; x=1797462879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        b=IsQnFh4fgYmw4GEqzbBlDtgPuDQnP4gSCh/7PUYeLapjTX1XSESN/dBXBD3cqe7KK3
         EHjCw0B94IDr0aOCPc2aesNGouoeTgdt9WIs1e2JeS+BHOqpnWnmoogG6EcW3pr3gDxw
         AO01I2HJ10o2oBTHgbaQNADRUZBehFNuADLYLX8tEkjlPDE2UBx00l65pX4HzWYkIVj+
         49rPmHHWnC+Jg4ookbu4selYOjzgUMcMPuirUaKHLJ/RRaXyyyEIM/303u7rNh8Q9Czz
         jS2NQKkUHobY1kvPe+HF9O4ldRxKkyhJzbfoIiTNfXCpNOwlrJJF9IgsyV+C2CPQiL/l
         tGDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858079; x=1797462879;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        b=1+ph/h0t+lqVEP8lwNJ7fxXhE4AuCpClSooMGVCdHhqTlDAjFoQ8Fo0IKG8PPsZ8pD
         gbFa0UeMe1N8MakWXMXXVCdEHcWIZPXA5gmMC2/tNfISAaQ6Ul6M3Ql16xL7ljLwiHcP
         uhkEuYdznZagn8J9uoy4e4vzpxoHUQw1pCA5arSc4lJTFwTfpnLlrnMkXGiUVTH+Wkiy
         /6Cv02Sih/Kd8RXxLHivqOSCD0jMOkeNrAjDdUtkXZvuC8XruAUcVCCXmNJrCD6XJVo+
         GJXfzPlNksxOE8TL1Diob5Wl19V7cFr80NV1UnvPLvPKKr19N1OyeMXzaStasXeioKKC
         G0ww==
X-Forwarded-Encrypted: i=1; AL+hErEmw3qqFDPqhNAr1gXTlF0TN+IrMGbFdGffE8dNgSJ7s73IFwz/Z4IkUIYW5OSCsY2Ht8fKREx0TDNJ2qSI@vger.kernel.org
X-Gm-Message-State: AB4q+uFdFnwSxH4I2fXR6JVnDXZsTfBSkrQttbvo2xWGxo1sRClb1JI/
	Ar9de29MZZvy7+exI+5d4csAJEQqGHO3LKrepP9gJ0k3396c12SOGn5xdGSllSArgE/epj77pkp
	mA0rYHvJ/gPBECLkIi+pRR8PwRA9GPI8=
X-Gm-Gg: AZFdTZeyUEh21ZhfvOFkT6LjTFT+IMDLw2TisEGQ7aRnOzrQBa/XNk4Oci1P0S4s+xv
	3DGYQ80H0hYAe1tmRM0Coeawu/VcjhOxp420wqgUdjQwG4Pe1WQcqTB77kX4w2WCkPNAnvShZ1o
	rvxt2F6MsHaqynGCJm3fFkKdjWzf7YFkun8I8kWE6L591Eh87KFNRGwxWrIjeCuc7zrMGBIkUMD
	zWy/Zs9FbscDEnM3gx6xKZJi20604Pex0k+UztW13kNA9TwUn86SsTsSCzooTHLg28kM07UHU5y
	AtHuWICIINMBVrLuxIw/We3IdyoBdSz2CTiIxNsqApICEVjuJmuUHXCn6lZ/btjP+97ZmnqzC92
	5sUYmuTdTT5Tw2vSZf2j6Obqodwh+JEweusUI+n7c6MKnwnp5hL0tORow5mL0/jm8ry3H+gesX+
	w/0UpD4Kw9Nnt0iOSmhbWe1xrBgUVtDo/wOKRGNbM=
X-Received: by 2002:a05:6000:3106:b0:4a6:a5f0:be41 with SMTP id
 ffacd0b85a97d-4e04a82cc13mr6640890f8f.54.1796858078930; Wed, 09 Dec 2026
 15:14:38 -0800 (PST)
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
In-Reply-To: <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 15:14:27 -0800
X-Gm-Features: Aa3M54pYp2FMtLyGNC2mWNdFX6kh5z4cPmZmedsrUlsJKQxy6A8NHh7vt2ds3y8
Message-ID: <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux & module BTF
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Stephen Brennan <stephen.s.brennan@oracle.com>, bpf@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-debuggers@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-modules@vger.kernel.org, Aaron Tomlin <atomlin@atomlin.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Andrii Nakryiko <andrii@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Daniel Borkmann <daniel@iogearbox.net>, Daniel Gomez <da.gomez@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:17=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Mon, Dec 07, 2026 at 05:03 PM Stephen Brennan <stephen.s.brennan@oracl=
e.com> wrote:
> > Since this extra BTF data is not expected to be frequently used, we nee=
d
> > a way to have it enabled without costing much system memory. We use the
> > same tristate approach as was introduced for BTF inline call site info:
> > a new "vmlinux.global" sysfs file is created. The data itself can be
> > built-in, or built as a module which is loaded on demand.
>
> Let's put the VARs into .BTF.inline instead.

two different data sets for two different use cases, is it really a
good idea to lump them together? I'm trying to understand what's the
really disadvantage to separate vmlinux.global set of BTFs, and I
don't see much. why not?

> vmlinux.inline is loaded on demand already.
> Then no need for the 2nd tristate, ko, ELF section and sysfs file.
> The kernel code doesn't change, and the next kind of debug info can go
> there too.
>
> Also drop DATASECs. kallsyms has the addresses.
> Without the offsets there is nothing to dedup, nothing overlaps, and
> kallsyms can stay where it is.
>

for static globals name is not unique, so having offset/address would
allow to disambiguate them, no?

> The cost: a debugger that needs only the VARs loads 11.6 MiB more.
> The name .inline doesn't fit then. It's new in 7.4, so it can still be
> renamed. The diff doesn't do that.
>
> It replaces the whole series:
>

[...]
