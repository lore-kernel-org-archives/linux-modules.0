Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796862390;
	b=M+xdlXC5Dp0hlhpOEPBeH5275fZih1+aawSubtHimIHQqlVvIxQTQiVK4DBmogUZ+7vB
	 m27whp25dVezBz2rmrk9iBwIXAE1ucRXIVgScG/ntAcFrKTrjizHzoJWQfvVZiqGmEo8y
	 F9zmRck+3V180Ace5dCDNVZZZCrikGrZ1tfPFMl9peCgbXK/nv9C+kU0N8mKsBbuIspOx
	 Nsi4pGcYjl7CVSyGggpcxfBM3L+Wm/f7pFTsCiiVkqgsUymt2l8/rb1WR/8nXDpbwwmm8
	 4Rjq2o4plzV477EjgRzbqMvVJI7CuPh4wa2lJV3p6Va+q+BMCGJdwK13MrIWUzKZD+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
	b=x9qkDMZlqCIsJv3pmADVBANe7E05q12ANxeZOt8XIEl1mbkaAFaCR91Us91bGIp5ip0g
	 oAwGO/W4SD/y+8mv5Dqxdk+eWhkH2fM44fgoxS9CynocuIAgqLeJ2kMZU9JslM6EGSmVf
	 i5++6vCHQ6lJmcNDT66FhDu+9ueTnJ371pb3pm6AZ6FF0SQohv8HdqP5K3DwgNGOwMxSS
	 CipTOSD4bFwVAPW6ZFoZPtXjoPO7h62NoKB+lHTq6toXtYOxE2z/zu4h7kVjSA0tWx2KL
	 uWhVXI25oAUSsufdrJBSgJ35FadDtNT+f4gl6T3mTNhYiBlGNxnt7pGMkfyftf8V4DA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RnLjTwB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1DA606A31D
	for <linux-modules@vger.kernel.org>; Thu, 10 Dec 2026 00:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE1DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RnLjTwB
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso11412765e9.3
        for <linux-modules@vger.kernel.org>; Wed, 09 Dec 2026 16:26:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796862388; cv=none;
        d=google.com; s=arc-20260327;
        b=Z3J7NhOVWCk37my0VklF+hmfeGDrfMT3TGWeBN0/T7BXhmkFrckB3X2MbWlPawf9W3
         h2F896pii+eCLtmyJ6Misk+IakW9HIfYFAiBzz4jt5Jnfo7EbpISXN+ZMEPyffb5yIxk
         NE45TSlHCjQ0C5BHMFvgUKEJCDDES6MmUl5nir9M4ecuZJfnPvkpiviXGIbEfhfLstU9
         4PF7bTLpZ2IK842TLAHBKrfG1qjKJVkoclJ2FuoVty2ubJWPmv4S5B0EHVCjKU1z1jYj
         ccAtMjqJnpCAdTVae6lavwUbQ7lTHanYJj2kyA58Zs6Lz8/1zxSXBHQ0TD8Oo+5tse1y
         Tv9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
        fh=mtjSc3arwESdXXXTQ2FrVOAiRYWXeg1k25Uj+9FKLL0=;
        b=ay82xPzxQo5/e1rKI78xEkUrEeM5906S20lhbPPNIQE4vljhxu0ZppTNilwnr0z8z4
         9B/eLgeKnqSGMH83Tf0hESumAtTRp227Wt/jiGyL1XCgAjcGg+UhFzC6YX2ykHAi8Xes
         8xAIR8l2Cwp8P2+ESOHzGT7etgIaysCrt/8iXlDOCYKNGoUVpX/LFyr3SKpbJvmNWvsK
         NKcsaGKmu6yngPokkJE0kqH745PloPmF0MC8J2VmeeRGcStdWysN4wkXv/DM3caqkyS6
         YTlzcvQ3Qu7zDw5HAgayVZZmX79I4ngWg2Xam6XZA9R2cwZ1Go6G/o1d3wD5NiiIMirX
         7Rlg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862388; x=1797467188; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
        b=0RnLjTwB7hK3NGOFJk8q+9ilF+q+vnssICTlTUWp5UPvBPhDlwW6y90mZWjMLux/qb
         TepGpKrkHTNae02PxeXncsl/sI/As7/DYaK3BTYetJUfm0gn8w8rkN4NtEZvDu8VqSBY
         w3NGrw2ZtiWn3s95ON4rOpAme3YxA3iMREJ5yWUJ52wwjFIoH0Zvpc33biqFc1oeCmIc
         kBIQUJZPqMFedIAAQknBZG4DaT6ehdgSVNFuPMjiI+UOUK8OWAB02aVHDu23gz931kI0
         pDWE1SSCsw+aULBUYVTUF9ynBs7yXpoCj3ow+8yPNTZ7tJ0mRxXxDrCYLwfa+1AZpIfe
         nyWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862388; x=1797467188;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
        b=21GLDuq4NX+hXVDMGtpAdTRfALTYhTsxZzmC+cZ5Dhlzn/J5xTAOt/NIINWcwc2Jja
         TWj+tAtSpKj9zuVoC6u6f1qyvykVZkopfOqgnE5AVoyZkUVkzDUZwShwjbDdGU1fCynL
         uFHmttCxsqaZ+QBGHi2egCPruNUq9/mmpDDP/8/MNz7ivsstLTqaJBUJA1zj7eCMcNci
         z+v4wMB742vDuW8czbZofztPPaUS8trvjteaPUCPpu+T+xbuy+wVPHKJx2GE0EeG+rwd
         eNHSGUroh9pRM9jh0KVPkS1DzN5CgJW1QG+T+ujLteJEeRGxubjOANsQKdR3ktWUQ8vG
         YEAw==
X-Forwarded-Encrypted: i=1; AL+hErGVR0MXuRgKbmZjULLy7eB6IplPaKTnMQwkIhqge0vGsx0/cWZbYBixtGESzDzaSCk16RNHdbfQf8PTFJT9@vger.kernel.org
X-Gm-Message-State: APuU4Z8g/INrbgDyE/+6SN7zL1q8TbKe+RdJMPnZCY3FmNqc3o8Vpu6d
	GTjGbO5rcP2Tv1jXhjIyOu1erx931Ww6oyRtEAUA8smS7dlZwW2d4UIk2IpwoguHiryuUVWcDnk
	5TLpTdIu+s1fcNzmdaP/vu5wQllny0Us=
X-Gm-Gg: AZFdTZdHQYz6ptGmhLiYxDQt22xD8jR/Zjwi/ySsc5SS6Tj7Jv7/0uAgi1USrcWSX2y
	qsK9TUmCGG9JIPsfBP5IyhvLOEl7Srw673V9/djsGfRbntqB4sxOq/exqf4NWNY5CpW+hZFVMWk
	J+m6MsS6XakYubEY2kBYeEvm08W+pjf+aWvbWkBrOy9DTgAkhrg+hoMHaZzHuQwK5rpD0yyMqsO
	HgjiVveS8vk63OFYADrkpd06k6QTofPoreTX+PlRuO7xmGz51zTHT1Lbn6ls3dJCSbzZN5oXDha
	qm7+hO8hMh4pNqzFp5Nhfy3yWRZSDZ5zRPUxwsn5jsD9LvSlQLW1R8AvNhOKfcSrpswTgDvuzjD
	eN4yV4ZABdO1mvp+xQo19KJQ2xH53vO/GIBTmu7rdWG7662+/lxC2LffsulqQ9g9Cl0t6v9ivXa
	+/qbE9P/vY/4Inn91qbSlryAy2vkiyQ6AevMWiJ4A=
X-Received: by 2002:a05:600d:8:b0:4b0:a307:46f8 with SMTP id
 5b1f17b1804b1-4bc0ed408dfmr60160455e9.10.1796862387971; Wed, 09 Dec 2026
 16:26:27 -0800 (PST)
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
 <87jyli3tda.fsf@oracle.com>
In-Reply-To: <87jyli3tda.fsf@oracle.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 16:26:16 -0800
X-Gm-Features: Aa3M54rAI8W6lsM1EYjBApgjRD6LHXAZ_t_hChrDmLj25oc9EDM1chcosSu6ZoQ
Message-ID: <CAEf4BzbLi_0g=xPp9BkpzUkCxKiv4uFnz+T=YdV3K8R_v=ZQBQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux & module BTF
To: Stephen Brennan <stephen.s.brennan@oracle.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org, 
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

On Wed, Dec 9, 2026 at 3:51=E2=80=AFPM Stephen Brennan
<stephen.s.brennan@oracle.com> wrote:
>
> Andrii Nakryiko <andrii.nakryiko@gmail.com> writes:
> > On Mon, Dec 7, 2026 at 8:17=E2=80=AFPM Alexei Starovoitov
> > <alexei.starovoitov@gmail.com> wrote:
> >>
> >> On Mon, Dec 07, 2026 at 05:03 PM Stephen Brennan <stephen.s.brennan@or=
acle.com> wrote:
> >> > Since this extra BTF data is not expected to be frequently used, we =
need
> >> > a way to have it enabled without costing much system memory. We use =
the
> >> > same tristate approach as was introduced for BTF inline call site in=
fo:
> >> > a new "vmlinux.global" sysfs file is created. The data itself can be
> >> > built-in, or built as a module which is loaded on demand.
> >>
> >> Let's put the VARs into .BTF.inline instead.
> >
> > two different data sets for two different use cases, is it really a
> > good idea to lump them together? I'm trying to understand what's the
> > really disadvantage to separate vmlinux.global set of BTFs, and I
> > don't see much. why not?
>
> I can't really speak to this. I'll let Alexei explain his reasoning.
> I'm willing to go either way maintainers prefer. At this point I have
> both approaches implemented and ready to share :)
>
> >> vmlinux.inline is loaded on demand already.
> >> Then no need for the 2nd tristate, ko, ELF section and sysfs file.
> >> The kernel code doesn't change, and the next kind of debug info can go
> >> there too.
> >>
> >> Also drop DATASECs. kallsyms has the addresses.
> >> Without the offsets there is nothing to dedup, nothing overlaps, and
> >> kallsyms can stay where it is.
> >>
> >
> > for static globals name is not unique, so having offset/address would
> > allow to disambiguate them, no?
>
> Yes, though this isn't as helpful as you'd think. It does avoid type
> mismatches. However, unless there is a way for a user to specify *which*
> static global by that name they want, the user can't reliably look up
> that variable anyway. Most of the time we lookup variables by name, not
> memory address.

user can at least enumerate all of them and have their type and
address. you can imagine situations where what you got is address and
you'd like to figure out which global variable it overlaps with (if
any).

also, why can't we encode CU path in DATASEC name or something along
those lines? or, you can have decl_tag attached to each VAR with
file:line info, or something.

all this is super custom convention, which is why having it in
separate vmlinux.globals would make it a bit more palatable, IMO

>
> Drgn can disambiguate variables using the filename of the CU that
> defines them[1]. This works for DWARF, but BTF doesn't have the
> necessary info.  It would be interesting to add such information to the
> BTF, if feasible. But I don't think it's necessary for this to be very
> useful as-is. Oracle currently uses drgn with CTF, which doesn't have
> the capability to disambiguate duplicate static globals either. It
> hasn't posed a problem to us.
>
> [1]: https://drgn.readthedocs.io/en/latest/api_reference.html#drgn.Progra=
m.variable
>
> Thanks,
> Stephen
>
> >> The cost: a debugger that needs only the VARs loads 11.6 MiB more.
> >> The name .inline doesn't fit then. It's new in 7.4, so it can still be
> >> renamed. The diff doesn't do that.
> >>
> >> It replaces the whole series:
> >>
> >
> > [...]
