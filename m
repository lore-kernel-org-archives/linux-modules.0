Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013665;
	b=GfHuFWrI4J+HJ1gDb+GepodPtnxcfXrfbrdZIPe/+mzWf0pVsf0YpnI9XC49ZDAid+iF
	 BcRacoKCX51aAPw5L7g0NTdj560VvGtfyi5+N+2aFcCwkGo9N06kfgpxXGTPP9vXdRKdi
	 8H8+hT93rJo8kjhpPhQQlsQ/vhQZuRINP9HmobLlJ1W20zevwdDIL5KU5rApLcEohyxEw
	 f7DYOWXs1KAnRRZNPplbUy2Uy4Zt91kmhfTC6MZbdLvZnIkz3zI2q7r1R+p/9+esscYUW
	 HkAxoKyTka76x+nPtOnY/xCdWTY9N8n7IF4vQ34eXqEO4wBXp5K2JYzCL/O1BfbVZvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
	b=DSVqEbbJwRLFHi/EE7aQV7DkHLOb7xuchDHhQ/01TgD9Hh/HX0EnsViScbydQo+hjrqu
	 eTE9AltDkI9qnuSVA2mJOatB+dt9halH9I78rcKD0X7jQXwFH1I1cxQgkPuaUz4jrxp82
	 vFWvq46ISFNkAHnH4iTCYO6rlxrVpcHZWiAD6FtDBkmSBd0TRd2k//44B2ppAmL89duOR
	 6J3BDKpd9wexvnaG6ewsIq+3LBDfWNYbTmcW+9luN85EOiX7Do+kfZkj8ja7K8USZqUYx
	 WD1Fy+eWkwvxCFaAwRsfSuhUzdCSdgxc8a7BkmSIIrBkZBz9Dz1Q+VoUZF/Y1Yi06+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scS1LXpI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 694F2606A32F
	for <linux-modules@vger.kernel.org>; Fri, 11 Dec 2026 18:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 694F2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scS1LXpI
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so7495155e9.0
        for <linux-modules@vger.kernel.org>; Fri, 11 Dec 2026 10:27:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797013664; cv=none;
        d=google.com; s=arc-20260327;
        b=DVQix2ynQvk8Ggtlw53jDOMwwUzhFrX/wKy7FO2MKZC7irgMOj5oUR7+BKhFESdX2S
         igwIV5qPtlQB6WPSWk48nV+8aRlnLXLyaR2yAgtLLFxZM8Rg6nWHQMMjRt0FeQ2d8g5+
         j1AKL8CH9P5FQNWD0BvpJBXWRvwEFZ+ExwGEVbzszL1hfE3tMMv+rZXVIPphczbXoJ8A
         eZY6zi8rAKuHCQOxQAVAH5YuKhktQVVTjzHOXP8gLkzhTiZOk9MJjHAcHEA9gIp3qam/
         cVQoJfe1sckIf4CUukHum8P84DIBDxpcSZAVsi8TwCJiRBzNOOQ4Z1ruYMoarEP8nHMy
         3Fuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
        fh=SdhiuypDhZRHHzWiUjCkNZKIk2tVP8YYLgMMsA6/TW4=;
        b=ClzKRIGFIZBVCNGqEtC2jIDYPwovesfNTzu/2t/sNmvmR4QmmteoldNzZtumevktSq
         k+iWKLZZuZfza1qmPIc3VHrtpMv87zwp/jlmzfoCgZgXIIv9HMEvLrTdrpJQchW3N9ls
         svR9bhLfSsth0IS5UZ0cnCngm9ENBgin5Dfa5QQ6LMx/Ew4VgmdW68Mmhi6riDDQJ/hR
         QDDX+nvMf7CW2OnxINpMYv0vKP5DaMgpdyPkIk8+ub5ry2+JC7znSID9GPznp69HjU7x
         KYqCs8x4fUVDTR6VwP4fe5QvDkADqSEpa1Eq1nzxC3ISTr5zza5kGNz/bgowG7e+Be8s
         sfjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797013664; x=1797618464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
        b=scS1LXpIVvkRf2J1OrLz7Ita5zuLHSi5c/iiFdfyUNCfCykD0xd1i3f4H/dWdYihS4
         mgSr1BfsBnYpKyJkW8nBhXWMMdh9nl0AL0ey7/OURBUDFto/cO2rGXksr7dnDS6hhIpn
         b9eq8Mp9nnqlYRoRA3eH/5hNDKeNEg7YC7zMTud2JhteGHGnF9ZMThbbQ/NvJLG9ltId
         g0wN2DEf2Yl9iLsnQDrKdMNoxyopi5un2Q47zRozbGVDwM/OMUNmOGovW1ae7Iup41BJ
         smIYX4Hcx1qJ3k6GXaaM7XJJo/TJ3JIP8Iicm27CT20mWoOpQSRgy5Pbp+RyjC8q3D6c
         WfwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013664; x=1797618464;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
        b=Dqfnva2i2B+SIsAvl0w10tjYEj/7BkEp9AxwkAvGjVSmSpVu7lgvFOjLXNdK3S6D0s
         ZjQUCTPap5ybrDaG3+bHlyiGKdF4senBl6FkcoR3H+YiG+oKAuZyBda03ICGa8Qsk2Aj
         NIyPSYr2kt4DZg8Uyddtuujc20siVR09lNsqpFmDW8KGR9lQHIS6mtOsKKlDZx9JZ2/i
         qWPmE7grJf6MNV0d9rZrGUidihmiXq5aKmK/76hRp1X9MQ8B2+hYAykb/F8UELZmoS11
         YZjl9uZk31NaBFVZNep5/4IPS8IMSpHM52rXAshVejdWQxuVRIUha+von30yuKXmz8hN
         VcSQ==
X-Forwarded-Encrypted: i=1; AL+hErFSLdEtcMMZOmZbSpS/vpSOQ8xbQI9EyvrRJmrhRUBE3qfdl4ZL29tHLiPygz40W0F4nfX2fqpUKtTufs3a@vger.kernel.org
X-Gm-Message-State: APuU4Z/Kog+aMB1PEdzTPEsSoB1pOPLHfqqV1EVbXGqFZQ72iqSANJG7
	NKku94JwAtqRSImdxNkFmTYxF3Kdh4JHNcUx1+LdHl8Vs5gqilW5vrt5UFid7z5ILDc4l4u8V/U
	m+MdP3GJU9NdecU8fuevI5qs5YTOqr5k=
X-Gm-Gg: AZFdTZdzsI94WvvShxOuMoL7xCLzzZvPE1fHRsxnho0u+N8ah+Gzb7SfGVhn2/4w2b2
	QxfYRX3O/+qYV2+Czdjmxsld6lDHdQs8tQLAs987evN8C57yjGvHDsFKBRYj6qUn5RQQeoGuRff
	DkWfIAsR6u019a2hQ1vlBhOmplM6YGJhwarJ11YTOBs5iREhztKlE/DBTqHMPsDnJhM5A6Qg6fc
	skctTqD0l4lOBT7DZp82MKlLUVOr2q6yqqgvXMI2mg/DEKVgzUagEY4u7oWUga69VLcFn4ZjV3P
	6+0zTuq46XHqqFo5PVHMTD66tEY2KdvyovihDBa+kiz3FomDI4qGTUlarBLiElFzvh7btG9gjHi
	2hgwMhqIZzE756dtcUwb3RFuWg6dQl9MaNmzwskYXRQYsB0kvpLw1VFwOSKLG3B4ANahD0fQJ0n
	vFdUNSVMCMAKny2uADsgFQD/C5ngAnV0fRGjM0ReWOt/XKfrr3vYBxNqSn+L2M
X-Received: by 2002:a05:600c:8010:b0:4bc:2553:87af with SMTP id
 5b1f17b1804b1-4bc27a4d92amr68946435e9.33.1797013663689; Fri, 11 Dec 2026
 10:27:43 -0800 (PST)
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
 <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
 <CAG2Kctpx=dB6SvS812Ex+u20MhYqExMHu=jAb+0ix14L3=8HMw@mail.gmail.com> <20261210-unbeschadet-vagabunden-trugbild-319ad196026e@brauner>
In-Reply-To: <20261210-unbeschadet-vagabunden-trugbild-319ad196026e@brauner>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 10:27:32 -0800
X-Gm-Features: Aa3M54p__EgNFNCAsHF2U11xt8-pkK9VikJwdJMFLnCFsEB1SIxgQHjE-QY2Z0I
Message-ID: <CAEf4BzbVhQRvc4B8CWjnKKrnRf=vVy2ANmSgsCoA471Ha_2gwA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Christian Brauner <brauner@kernel.org>
Cc: Samuel Wu <wusamuel@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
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

On Thu, Dec 10, 2026 at 2:35=E2=80=AFPM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Wed, Dec 09, 2026 at 05:56:35PM -0800, Samuel Wu wrote:
> > Christian, Andrew: with Reviewed-by from Randy on patch 1 and Petr on
> > patch 2, would you be okay with the remaining non-bpf patches (patches
> > 4-6, 8; fs.h, kallsyms.c, selftests/proc) going through bpf-next with
> > your ack?
>
> That won't work. vfs-7.5.procfs gives /proc/kallsyms its own
> file_operations for exactly these ioctls and drops ->proc_ioctl() and
> ->proc_compat_ioctl() completely:
>
>   7627a0f7e81b ("kallsyms: give /proc/kallsyms its own file_operations")
>   340f92d82f0f ("proc: drop ->proc_ioctl() and ->proc_compat_ioctl()")
>
> So 4 and 5 don't build on top of it. Both commits are in the middle of
> the procfs conversion so there's no small stable branch I could hand
> out either.
>
> Let's split it instead. Please rebase 1-6 and 8 onto vfs-7.5.procfs and
> I'll take them through the vfs tree. The rest can go via bpf-next once
> the kernel side is in mainline.

yeah, works for me, thanks!
