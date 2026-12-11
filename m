Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013451;
	b=GxTmCTEvl32u4wd8gKrgDyRC9Lw3Y/8XVhauJeWNgKayxXp9D28O+KfLave87mNWOakv
	 Xgx2zNCd0AHlRbeXXHMWarvPzdndQuNMWabK03/o9UtMSOsfCRsvRJSnSkprem0aN5Gng
	 S4nZJq8PRP0rxHJHZQJdtfhXP7PbeyuwrAQoKyvLMnuRbdlSurBZamUx1kZJi0A2h//ng
	 CSgDuApYqnu5oEEL+0Kcn/XEis6BLfqE5D0aVXut2crYGpROnMlO5RL6OnI2HUqIEpO3q
	 jh2aziEucyg92YBWy7oDy3jWcwCC1S5A4T0XxtZhuea+3ycXWO715JDaPkbEGlQanfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
	b=Gd0fy6RHV6eFWPz7lhp2g4tNe1jqXov/HVeJL/L8BWjczQ8I0qp1Uke93HxlECpXyRvf
	 2QU+LRpMnplMgbM/Ll75uSL4BaOEfFfMmFIPY0Gl/cLW5Z5yysLZZvjLiDvy2IHbwWBJ2
	 68yTFzhubyxYkU8HBhDJQh+qXP9ma4P51sTNQn7o6RrRyO0EnZ9lwYxA/cgdaNqFJKqTs
	 uA16r3+J1B5/sQ2YBgaqGEV1k4oVquRVNbNrHb9PFNQvCvZSEKAGGHScJVX9haWaKwMKV
	 bxwYo+c8IdheFiOrBhl2nFcmNA3Zbp2yjQC2neYYrhXhrWDZTU5awSxmJJmLiTnYfRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEjFI4dO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 638A7606A69E
	for <linux-modules@vger.kernel.org>; Fri, 11 Dec 2026 18:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 638A7606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEjFI4dO
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso11030825e9.1
        for <linux-modules@vger.kernel.org>; Fri, 11 Dec 2026 10:24:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797013450; cv=none;
        d=google.com; s=arc-20260327;
        b=kHg7edoLnQxjA108LYBWB5QSiUIWznplAo2PtoRPLJlHrLJCGS1nH3fQpPV92PzhHz
         B8sOx8ojyAjohhmLv3bgtCQvsU5FRSINJT7bl/Ofqrie9r1g7/F1xxDCHeyJm3xY4yWp
         RGx8W+hRt/p489ZVzXv3AKoMIGIaq91xxcQbzSfZkLGlChjP6lY2EM4w98mpQ/fmsnwI
         wDg/C32EBNEOlAgkUuFvMHGe6HXwxoEQynAl0xRKlWZOOac5c3NXFzg2XlLgobwKWV3n
         69oTvnSu/elGSx+lYyt7TOT+65SmrD/YciJIURjwYH9/Em5KUafnqbNg/d2tkHqtLUiZ
         B29Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        fh=UGgSMSsQcJo1KmukYRFYNTdAmPYf+Y6OX3x6+fKeIfE=;
        b=qS7YzY1fHM/nDneQKkIfnIhqskz4zLhFZU3IhUKyEMHE6vgMk9P5vPItomvs8HCI1Q
         TLxPzLWd58CLJLPtNWId7dvwfh98WIpA92PXRxGuWqHiC71lYvOgGOsbaF2L/lRu8V5s
         5RS7JUU1qVK3DwpE3jMOCg1LC+nngD7xJDSPXcg9owbkXbssM873vAdDF64oQFm4pxkl
         j6Zc+/z4ymvKSPyH/bH205sRs51Q3Pw827xyHoNeW3LJNYH7F7xWmT92v172Pn2ucNiY
         MaMLtLb39EisDXOERIITRtrvm39eUlOyTCjQ2uGMubwTRxT9qvRBOrAQa/KSb4tt6RDH
         6qMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797013450; x=1797618250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        b=UEjFI4dOmpxc0wkKH4aiIC98WN4PjVCBbkMf8zjTlxAX7wIQnaIuUgFjGz97FygRp/
         f5m3NONbezlWXRcUfFt5ZrPkrNEmCf++9epZRJ+2wRVXlIrre9NEFhOGTWXe5URi4+er
         n3+Q7ujcZw/9cVANPITqlzNeiwauWIHGXm2LK/7XTYm9c4j9i1rcUKP3Bics5KrGZI4q
         6xKaXtUkbet40wU+yyoT0/vGeFQXLq3+OLeR2VAovaUX07N1yR8W4JmbidwUidUNOkzQ
         el+lb9CVl8h/wSN3GyQ2bDJzV3b3mY+COkWVj/B5UMB5Dm38fuDym6a6sfBjdojqQc6M
         jXvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013450; x=1797618250;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        b=BetMrNWdFKoAbUG4MCM2xoGkex9AJmpkScIcWHIPx/wUFyTT3uM4sdkJMLvP2TeiJu
         SBZW3N1QMtuSYhJRYm3zNOMB1JhZE/kLWfKb8oazkbpu0ek4t0Yujqruym7H+KU70gCn
         nZTJScD9hjNIDVXJnotAObwk6CUTDk3JNObMtvsNNDziFg2yQTrc9WdjFcx3K9Co3pfW
         Vgrsggd34hWZUZ7DQLSzwulWdPRGLzy9slBlKAI2rmQjDoShSoHFjBTG/5h9ThsKlcNg
         NxJrWJxaOZZBA6t01sGjD1FqyAGPIJ3+XBmR6USHWFYQfkNxsLRUkCPlwaAOPDVDAb6D
         yACw==
X-Forwarded-Encrypted: i=1; AL+hErHrSYx0Ww5ZWhriu7tpVkc97oQpVkmnJ2Vc4SzKpNQzxl0FgQzzibkahYSXy49dH7dJGQLnwCNbfmXzkQnG@vger.kernel.org
X-Gm-Message-State: APuU4Z/WXJd1omIeGDILsH9/HCQPlRUB3Ag3h/WmBiSaJa9JmzxJ58eL
	NdcHxhyyDpWWwYYxIhG0cZrX830ZFm/wLTimgj8exNcgGmJdhgz+L5SAAo/nMqUSlaKlyDE9GjL
	fHamaU/eaIN/7aUIbdJa4baX6K2JeLAY=
X-Gm-Gg: AZFdTZdpMJN5bOrZL9GB+wZh0n4BtOReqpYcTCsszqFfUwobolsg6WjMaxJe+HnKh3M
	Hd4iTzZJrbUcF4znCoum+6Y+G8bAk0e7qW3rQpL1sLAJLj6BpemIOtu/y69r2Tf0qoucm4TgwCs
	r+kg33n1I2236iWlY4MCmkM4jN7b6BkcWvivMP4rnkrE9GRAoC1QoY2BHvLhJSkWMHh9UMMG6X+
	qEaxfWB9ODT/pnpyhNovnTh/K0no6aLJibmlvBBWPhEuWhIPbYqI2Wg9vLCmQCJWnGYNQuDKkqh
	Uc6UJsE1bOxpkuFcVZm6Jk2lC+iDZEz5bf1O3Caf0TkT/8OQ8GjlyJF/wChotC9ohRK0Lulv3dN
	tXOzpXHLQ/YVhTRZk7l07Y0PhhIQyTMaLk4RhQdjgdR7a7ZT8ifGmnXeEzhJLU0DEq+2Gi7/lgp
	2GYwu4Kd9bKlfUI5Z9EMjCN+gLiIhIBEsRKX8C4Xo=
X-Received: by 2002:a05:600c:e548:10b0:4bc:4a5:e2de with SMTP id
 5b1f17b1804b1-4bc279c5d34mr49221935e9.1.1797013449296; Fri, 11 Dec 2026
 10:24:09 -0800 (PST)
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
 <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
In-Reply-To: <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 10:23:58 -0800
X-Gm-Features: Aa3M54pWX4OkEKbadh8JtyyLOCxabT0tB4F0K5q5Bm9PmU0ByLwffAl9_VPXOCA
Message-ID: <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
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

On Wed, Dec 9, 2026 at 6:23=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 03:14 PM Andrii Nakryiko <andrii.nakryiko@gmail.c=
om> wrote:
> >> Let's put the VARs into .BTF.inline instead.
> >
> > two different data sets for two different use cases, is it really a
> > good idea to lump them together? I'm trying to understand what's the
> > really disadvantage to separate vmlinux.global set of BTFs, and I
> > don't see much. why not?
>
> In my mind BTF for inline and for globals is for user space debuggers
> or in case of inline for libbpf re: Jiri's series.
>
> The kernel doesn't use them.
> So I don't buy size concern of combining two together.
> 2Mbyte or 13Mbyte mmaped is the same thing for user space.

I agree about kernel doesn't use it, but I think it's two different
use cases. Inlines (and any extras we'll include later on), is mostly
for tracers/profilers. Global variables might be useful, but certainly
isn't something that is assumed to be understood by tracers today, it
seems.

Seems like Omar and Stephen would really benefit from having ability
to have global variables embedded, while keeping much larger "tracing
extras" BTF separately, so that's just another vote for a separation.

But I do agree that maybe we should generalize vmlinux.inlines into
vmlinux.extras or something, so the naming makes more sense.

>
> Also if we start forking such inline vs global now it won't scale.
> resolve_btfid, sysfs, build system even packaing would need
> to be aware of such things.
> Then CI test matrix and kconfig multipliers
> I'd rather rename vmlinux.inline to .extra of whatever name
> and keep adding all future things to it.
>

+1 on rename and keeping proliferation of vmlinux.X to a minimum, but
some unbundling might be necessary and ok, perhaps?..

>
> >> Also drop DATASECs. kallsyms has the addresses.
> >> Without the offsets there is nothing to dedup, nothing overlaps, and
> >> kallsyms can stay where it is.
> >
> > for static globals name is not unique, so having offset/address would
> > allow to disambiguate them, no?
>
> idead of encoding file/CU in BTF makes sense to me.
>
> I mainly didn't like datasec because of dedup special cases.
> If you feel dedup concerns are overblown, then sure.

tbh, I haven't looked at the code and what extra complexity was added,
but I think we should start with what representation makes the most
sense, and then deal with implementation complexities. so let's settle
the former, and then we'll deal with the latter

>
> but vmlinux.global, vmlinux.macros (I'd love if we could store
> #defines into BTF somehow), and all other future BTF extensions
> for debugging and for userspace should go into one.
>
