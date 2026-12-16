Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797454663;
	b=Roel2vK4wVqu4YTHgtVVd3CGFGWXUMpOyyzYAgdJTZC8DCzYecPBU/UAybAigDNJiBri
	 K4oebexP/oiVDdAs2kQcRIzj32SyZhzOVh4rXmdtsivPuWdknqku5ehA0SSuMNek0r2mG
	 MtiUAA4MmKs3RxljJLhh3FRXPrq2qu6GDERQpSHgG3V1shJMkJBWY28yWv/eJHQRPm7TO
	 bQItkixZP6ktnpQjqpzXo8uQVKzhwTAjQ7ifVL3BQ+d+pI/YsI2twiW0iZTqS3/E/ZQSh
	 pbZ7Ajl+FjOj7Lwb6iw3s8/g0lrKZT6rB0AyA4v0lqu5YAtNOKcLr0hojMgDNnJR3eA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+75ci1aANvO2do3cNYeZRmb6SNAI942BwTVDYg0tpGA=;
	b=1WQGRA0epCHaaMhhqhgJnrVEOoyfWF1D+KoqEhFlP3mg/gC0RRdultIrYWAIwTCOrQFj
	 OI8empB5exabGNAYDhsRE0I93grJGDtIwccORr0aGrU7ck3ElXf3inAERkbH5Gh1mxjOK
	 8y5xz6ba8JeBJ1P9LWzHZveOmZOI6lmtshwClU27GQK6Be9uT3d1gwpAlqQK/x1jlYw1K
	 sjjNgSmNHg5wEdwYuKcuZdRWg/Dp/BlQUHCEZbqCfBkH9gh3ittdPxfo/J8uUNNnPZKap
	 ZnGgFvrSRp3cfdQfE3kp4Jt2uVMguKNGWO1ozsP6lmEB0XEIca0TDaPhSKJtf/5bkMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E+ZqjofD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF3F4606A68D
	for <linux-modules@vger.kernel.org>; Wed, 16 Dec 2026 20:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF3F4606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E+ZqjofD
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-677d35fd1d2so18365d50.1
        for <linux-modules@vger.kernel.org>; Wed, 16 Dec 2026 12:57:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797454662; cv=none;
        d=google.com; s=arc-20260327;
        b=eqNgyNCDbcZ0p+snYL/ZSvMCQoJcq2+urXg5jX8XEj5WQM+g3q76iC+CSjfFrsCWo6
         7dZ2vMgSRkkisEBNd2SqelIfgg+e52bFxiLIDNFw2LM8WhX35iK7PI3MBml9vho4J40s
         jsgFAE3Fasn1aqrUztMLIXQQnzYet976XQqdhLZ94b2ckSr340mqfwSe19zogDIbdR9X
         KlvP6R/NyFrGLy5bAPmTwsiihV+aq0ap8AWai2RjRwrKhOdEVhltAc+zmSLB+GMgi9E7
         3AtSM8o1j+KADA9R0ebtvj8KEMiDzWR3Pfok5LPcvKR49RdTXwVQ4b/vSlT1k1DdswRn
         Wcjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+75ci1aANvO2do3cNYeZRmb6SNAI942BwTVDYg0tpGA=;
        fh=Qhkdlp0xM+IN8cPXWA/O/36eesOFbBxai6wQv9e0zGM=;
        b=Uya13bHt2BIpsGtHuJMeQcb5wbhqrsjNHsiT7ms73Z2l3hq6vKaUH/4P7+53cappty
         GhT1S+mYaK2PXXbhhaGhsd5PSzU5j19+ZwfXbWinrxFvZl8y1/ahWpXFdSB35aiHJxLR
         lzDroV20TFb1vYaKqgvVXYm238Zk800E8XpGqlphkR6YT7ujzRcmTkv3V21yBuRRnWH6
         6XeKDWo+CmSgXKBY7cIYNl601FT/QqGjHUvIzA3TxV4Av5BvLnJN1aaUt6CGAgfIRBpb
         5Ft7G62ffLovZ6DlJHNCSgQ9HJXd3F/GzXYs55PI62pDUgT4tB0eZ+fheesX5dRPhoty
         Xewg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797454662; x=1798059462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+75ci1aANvO2do3cNYeZRmb6SNAI942BwTVDYg0tpGA=;
        b=E+ZqjofDlIdP4NE0V/lg6gTCQKmUdRLZmyra/2cTS8+VUo5YGtcv1qphf4w8maWUdZ
         GixNOF5hh67SvVHctxJYXE1deGOIYsHz4AJFqBgX1EPKjvl6JRhOKG/2fwYjpE9Ngh/B
         maukroUNhgpubaZ1kdgYIg5w3COOT3U1aDnAh1LgRKU/XGGMUu9Jh6+ZlPWcMzT/JOi6
         qgeNrg+Oivmqal+4QKLHBVCIUoVhPlAhXX3zJOuIEdebxtW8E+q8q5w5TJSJ0+ERqmid
         kE/5r/+xnQ22Pf7Y5CKFgb3ROf6IkWhHifvTtxXto10zPSGNtC8URkEhUnatADWRdvxr
         u29w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454662; x=1798059462;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+75ci1aANvO2do3cNYeZRmb6SNAI942BwTVDYg0tpGA=;
        b=CAJKuRz3tXGv/KdorKklrG5js0khHdffFbaxrQDuAKQ4CpMWEGksD2oZlA126ShtuK
         4oxt6+qa7QhmS00dUyvYAHjZMLBBMoTfKaHMvRuWnAr/T5wdRJWs/Rz0y9LPi09qPX6z
         L2scXQWpzlbF5NeYnLp1QVONCjPXneZ/CqPkvMdG2xqTazdNuX3oCDzQR6Rlx834huRK
         nv5sY0cIstwxLso4O+9+WMo5kn5FgrneiY8r9thFDVsDLtAeHyi2aD2DdioW/vmBMfVi
         rWVY8Vr+iA09c2vM7M3THrXLQYUgobtVDgRBHv+WL5y5kpGvW84EG3P+yKTxF7cKjTR5
         Fi3A==
X-Forwarded-Encrypted: i=1; AL+hErE4W/6y2jRpem6C4zW9inuvN5HHHuLLjeBMGqfgltGPs+jrTPCSPKgA1HjxEjBhm40ECp+49zx55Ev5F618@vger.kernel.org
X-Gm-Message-State: AB4q+uHMO7ElUXplJRGu5ZFv98+jVwj4TxkmxmxxWPlIm/j0XpXnoSFa
	0blaf1Sd5qQ7F0C5iAs1gufCfrzU6l0MhjsOwJOaN1Y/XPRrhXZw2LLPlVScKHoFF1mKYmPkoHn
	ksA6lh8dy0ZYb5XkhreIPcaN5Nc74CdY=
X-Gm-Gg: AZFdTZcYg2lfY6Z6i6r9AbrWQZKmpWU23TnYPamQcs2y6z6LFPGv43Qflj4sNfK9Bu0
	5NCywYB264SfFYdFRubRNppX/R33X3w7ZCDWHyu334/O/gzS4CQ/aob6QSzlj2nNDOlr2r2y2aK
	5mDGrMT+Lfc0IMLkVFYxs7z7VotX5dTW6dA2YkNTyDBNsmUIx8I1iIdoMR0aJ1SmlfqfH2L7WbT
	HDzUfzaaiV/ZKKYjzsig76OS29yDrn6+kWrRojzBVzQxhtXVBIHgePr4DfOoq/qdGwU+GBpwYgX
	5+DnLn+kUetJLqNuN6tzT5/dFjZ6x40LOHQg6zqLWBf82csDxs6m2dOviGC/ZwYyO4H66UkPiM6
	MaKljKIckqzHDRHvPGaZ7wWTD3elypDdXcEbFgYoeNbWYoHG3qO+uPl2IXA2N/poxCLq4JTRA84
	p83JFZuz5ErdgKGRVTJx3eKjAD1UIhJRQdCgB0Ig==
X-Received: by 2002:a05:690e:47c8:10b0:680:4750:926 with SMTP id
 956f58d0204a3-680a59ff641mr1039220d50.18.1797454661944; Wed, 16 Dec 2026
 12:57:41 -0800 (PST)
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123-vmlinux-lds-v2-0-6f608abfa042@gmail.com> <27fccf72-7642-4a16-83fc-fff7309b6fe9@app.fastmail.com>
In-Reply-To: <27fccf72-7642-4a16-83fc-fff7309b6fe9@app.fastmail.com>
From: jim.cromie@gmail.com
Date: Wed, 16 Dec 2026 13:57:15 -0700
X-Gm-Features: Aa3M54oKSI9p51r4C7GFjQBqpA1LAyqjTwqgzjr_pyWzw1dGeYoZAaLvO4GOy20
Message-ID: <CAJfuBxxihhbnwsSqu3oKX=k5sM-R_hu5bofcs5e-kOr0843xFQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/6] dyndbg,vmlinux.lds.h: fix i386 section alignment
 in BOUNDED_SECTION macros
To: Arnd Bergmann <arnd@arndb.de>
Cc: Jason Baron <jbaron@akamai.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, 
	Linux-Arch <linux-arch@vger.kernel.org>, linux-modules@vger.kernel.org, 
	Louis Chauvet <louis.chauvet@bootlin.com>, Joe Perches <joe@perches.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 3:35=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote=
:
>
> On Tue, Nov 24, 2026, at 02:30, Jim Cromie via B4 Relay wrote:
> > This series fixes a latent i386 section-alignment bug by adding
> > explicit alignments to the BOUNDED_SECTION_* linker script macros.
> > On i386, struct _ddebug_classmap is 28 bytes, so without an explicit
> > ALIGN(8) in the macro, a following __dyndbg section inherits 4-byte
> > alignment instead of 8-byte alignment, causing a NULL pointer
> > dereference in dynamic_debug_init().
...
> > Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
>
> Acked-by: Arnd Bergmann <arnd@arndb.de>
>
> for merging the include/asm-generic changes through some other tree,
> not sure who would best pick up the patches.
>
> I can merge it through the asm-generic tree as well, but in that
> case I'd like someone else to properly review the linker script
> changes.
>
>       Arnd

FYI,

this passed lkp-robot's many-target build test.
Im unsure whether that includes a boot test for them.

the report never hit a public list, so I cannot share a link.
but heres the top of it...

[jimc:vmlinux-lds] BUILD SUCCESS 01f970f1c2fd25fbf8763e57b4976d82a690422e

kernel test robot
Tue, Dec 15, 8:24=E2=80=AFPM (17 hours ago)
to me, "=C5=81ukasz

tree/branch: https://github.com/jimc/linux.git vmlinux-lds
branch HEAD: 01f970f1c2fd25fbf8763e57b4976d82a690422e  checkpatch:
generalize linker script macro exceptions

elapsed time: 3081m
