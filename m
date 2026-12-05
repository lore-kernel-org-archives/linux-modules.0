Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796485376;
	b=osKEc54YFJRCvwo3+CCKuWgEQcEDNgZvRQ1DzA/ZvPMuZ/BPGkE4RYJEle556wzAmLAv
	 IQJ36grHQe4coXfUZUObczPuO1Go55fPyfKRjoWhmX78Y/+c61acOuLr6DlQUssqMB/P5
	 ZtusrMQ7Sw4U2QVWaq6JxVtbi9EcRd3uct+6JRZqIDhXcz9vnshnFbdHcVrPdZeTsxT6g
	 WFfKO5SrOw7y2inRJ+nve4I0L76xcOjBstVdgAVaMDw8Z6DtIXw+Feu3Cd+Fe9h33B0nu
	 SGJH7n5nGw/VguyjYZO8T2wyP8FfI6TywuveFX+x7q03go6JklkB4uj6PGEOOgfF7Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WPCgAb1/cyLmuHL+Iu4aLGLGpNZDFXDYm8nEMgBRKjc=;
	b=yKM3RzQ9ODVGvFo48Vk0hKoyoPhyOos9ltbQf9UE06ljh2H1jdzq+EmFjf0cF2x70eyz
	 YEbT5GFAQG4BP41FJQLH2bVgDsVRjKy/FPsse0AI4nDNpM5MQfrHg2Dn3NGpO/bn+dekE
	 meHrVAAxp7qg9pxhoBY2ZTB1UW3CAJbwQrSiXNKfa3WShU21k6k8ZEIaYeCj8yrfllM/8
	 vOGIbeqSrVIceFcNekFEZh92ZVMAmXsZHbejYW+399P7Ke9lwC5mEDkymwaiMxrl3B3gV
	 OtGzG+8k47HKzYyEGNemzm0+iI0cgMD25kuRVHFuRv+WdkJwFNVWr9qraAsv36fs3AQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTySCn6M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 543D2606A332
	for <linux-modules@vger.kernel.org>; Sat,  5 Dec 2026 15:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 543D2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTySCn6M
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3afef63434bso2462621fa.1
        for <linux-modules@vger.kernel.org>; Sat, 05 Dec 2026 07:42:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796485374; cv=none;
        d=google.com; s=arc-20260327;
        b=fxJDuF8PVnz1hfT75y4GSQcFUEA5iPZD4p7LTYwTzrRixN2GsmQcVuzBwY7+4qvthR
         z8J4/xOfBNDsr+JhZRdTktAGi66qbOgeX5ZKHFKEsaodCgN5npG3Fqgbli9fNF73N5Gs
         k+U5uUETMkj5NH4Q6xPg8niSZgiBSvueH8GROmiIizNeV7KyM8E1PJu8L+stwhfCGRx+
         kCRGKgtOyMlpHVIOc8qw4NCQ8sE9ktA3GwEeOdr030p074ZLgyRJABtcMdLyxa/RzSNf
         dBSjmiKm2BzPZi/L8C7lmO41PUxKKNk9ZXZ8qOxJvhGtd6ZkTyKLpg6nM80cODd0xwR4
         OzFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WPCgAb1/cyLmuHL+Iu4aLGLGpNZDFXDYm8nEMgBRKjc=;
        fh=xuPpLDiVjNv5k5N0nTX9xUPc/8MY5c1Jefp9/iRTBSw=;
        b=kDp7INZfYM/aepobEwdoo+kX3hINR/70o9u6IU5AJktlYNgapew8DwgUz1CiLWi04c
         ER5vrnZYFCW0618T2fnyeeZY+Zi5RUwqH3iG0jbT6lVBzZj5UOOwWOix3b7z9CUXrTzg
         GPmYdovp4+fZJweY7xKySeDUAzEQBm9IvVm2ct+MkGI7XOE2nPx9yyayz5YQ5DLDOfyF
         wNfPtV17i7KpmjP4YvnEmCmZzfkpHLxl9pDZ4YDC4KGaS0pJEPfZBpV58+Bdi1BmuyYD
         d8q6uaNA9YQ4bBDy5Ad74K7lSvu9STA4mIFaAGzXxrtJf3G3VO4l53/ll6/6Hn51gzxT
         Tkjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796485374; x=1797090174; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WPCgAb1/cyLmuHL+Iu4aLGLGpNZDFXDYm8nEMgBRKjc=;
        b=pTySCn6M07I1xfUHDaTTClHu7Xzxe4r7/t4zLBjSaJUIOPv4kBW3grt5hMcQAUjPDa
         der6fTt8uzKRgDUqxo/I1txbTwNO11yAH/8S0/ou9uyig4yBzXpf3ySXyRYGFIoyTpPS
         aF0aGpBc3G8cFQ8/xWlxPhzGGhnjkMOHMPgWJW8NFO5xxbI09UZkvg5WSlImNNpqNU7j
         iMU7QD7loN87ISQNDO+2mzO5rlwxZCt3Xu6OefEf97TxOhKvSx4soNxZ//oxooD08Ec+
         qu946/SvfSW5Yuiz55/+7SqITOQoVq6NmqdrU6+AXghg6pBPKk2akKNdMARQuhFzFDPs
         Jccw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796485374; x=1797090174;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WPCgAb1/cyLmuHL+Iu4aLGLGpNZDFXDYm8nEMgBRKjc=;
        b=Q9Ity4Y4Z3c/Y/q6hVFtAHI8EdwQWW6vvVa3Sflp1deQWH1td/KkqiN7+arcIjorDK
         gfPqxd0Cvq+sP9RRxUwLgfZGMQlyTHzJqGw8Dw5ja5jSTVmWoYMDjRcO96q6sAH3PCzq
         Nc0hHGW9wNgxn9WaDRrOq+rALzadLancbqUDgzjvznsizp7P95aN9je4x4mYZINBXpcu
         qTEMCSBG8e1mJJxGgXQgremcTsognMHbVagCEM4O9vOEKVmZoq1xVUEFOezWzz/MS8Ah
         kIrg++fz6Vv9PTZxj2Y/8loGdq05iDj7/JWaHnhjdS+C25qab0qPiiKJ7D3ixuNUsL3n
         5Ryg==
X-Forwarded-Encrypted: i=1; AL+hErGkypV5nBYGHdlhTYC56Kw3kGxpBcejvQrH8wtPqQvEjP9onQPRKIwZNYxSrWSckrfuCABQX4dZYXPcTY5v@vger.kernel.org
X-Gm-Message-State: AB4q+uGtt1rllQC3h/4ib3phMFkXUs1Rp8yScrkSb4FFCQrWpqob/PTV
	pKW7lLYNCIQyDdxGingUyjzdK/XYCi/DZKR0mwDpTjoWBwiso/9C+63Emrj/mIvYzEk1OcOZz8G
	8mmFvB+u6xdkEixLJZj8mbmB5zXed8g0=
X-Gm-Gg: AZFdTZdA9ATTSVHDoYgvyYAQhmyHmyzLg1inprZ0J3Pzh52quFaVUvxz7WCY10znsv2
	tvcp92R47x5T0yldvmgd3X7tJeYfXu5r4nc62QfuCx4alM2w+1BBpuNCy+IC2DT2CbddbVTMvxr
	bt5P63dH2TmUahmzZJiHVh133ij/uf48qMB/AIB2psFgWO/n7c1T8UXzgD9dZT7IU/IKw31p26L
	fTeHmXmTcgDttmaA7Usx9+zOms1A1btxMT2e3mFOG5Fk7Wyv/O+jKkKv+4MPpj/x252CplqRCoQ
	x0T0RJ7lKq3pajwNiosV3gPMSBI3RGW+vwPMQUlu10b1eKmhuAe5qhCT1oDT/OKkUSGv12+3qEt
	cixRVYCmpp8MA7q/9kgDt+oSq4F09Q367BnRCtyjAXXl62h7jiPVPlqquwYSmCTKOnRt2jtFIc7
	yUv3aeGtyPwsBGfjtt2FHKdpkC/+jTEMJwrh1Vnca8HBy3ujlFEiB+yxAqTqSjZwcDam5JCSLvv
	dv7DFyWNl2CZB/vnktS0s5LIdZjF+09qw9KzpbFKYYXAclCaCOmm7JUkTHOadbbNZ0umQ==
X-Received: by 2002:a05:6512:304a:b0:5c0:465:3fc6 with SMTP id
 2adb3069b0e04-5c38baffaf3mr765913e87.4.1796485374109; Sat, 05 Dec 2026
 07:42:54 -0800 (PST)
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106164521.116168-1-atomlin@atomlin.com> <4jn4wweentbrpxjcac62gubxhsk6pirtxhf5g47oiqo52osejz@mxaj2w5ib2ga>
In-Reply-To: <4jn4wweentbrpxjcac62gubxhsk6pirtxhf5g47oiqo52osejz@mxaj2w5ib2ga>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sat, 5 Dec 2026 16:42:42 +0100
X-Gm-Features: Aa3M54qoX6ytJruWtQR89rMYCyC1i_t3DgjZqQowipRcc7xpsm3JSxEWniqhJJ8
Message-ID: <CANiq72k_fYQXEHT_dtTYz4P6ooA=6DTSbdqqrOeQQBeqA-tZvg@mail.gmail.com>
Subject: Re: [PATCH v14 0/3] module: Extend module_blacklist parameter to
 built-in modules
To: Aaron Tomlin <atomlin@atomlin.com>
Cc: jpoimboe@kernel.org, arnd@arndb.de, mcgrof@kernel.org, petr.pavlu@suse.com, 
	da.gomez@kernel.org, samitolvanen@google.com, peterz@infradead.org, 
	ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net, 
	akpm@linux-foundation.org, gregkh@linuxfoundation.org, mhiramat@kernel.org, 
	neelx@suse.com, da.anzani@gmail.com, sean@ashe.io, chjohnst@mail.com, 
	mproche@mail.com, nick.lane@mail.com, linux-arch@vger.kernel.org, 
	linux-modules@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 3:45=E2=80=AFAM Aaron Tomlin <atomlin@atomlin.com> w=
rote:
>
> Since v11, this revision has also fixed CONFIG_RUST=3Dy build issues for
> built-in Rust modules (moving struct initcall_modname outside #ifndef
> MODULE for bindgen, adding the Sync wrapper InitcallModname, and allowing
> non_upper_case_globals) as well as handling __modname_ symbols in

This is referring to issues introduced in the series themselves,
right? i.e. the new `initcall_modname` struct. If this is not correct,
then please use a separate Fixes patch.

I am also not sure I understand the "MODULE for bindgen" bit -- unless
I am missing something, it is simply that one shouldn't add the
entries to the sections if it is not a module, just like in `init.h`.
In other words, it is unrelated to `bindgen`.

Thanks!

Cheers,
Miguel
