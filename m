Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989268;
	b=DTg8NHf0FiOpay5nSY8m/ZDrfg9zJxzi/AF7y9+KznoMC+FEBSUXBCo5H5P+sPyE16/f
	 YvKV2NlVZannoWuGN2Lv90UiRVqLHo5mzLcd5jpf0gODplE8ALXMzO5iQga29TxTgC3+c
	 LewbQRRBd5759P4pu8ybCIwAyLAKcX/wvyyPr/8TjYiOCktA/OEa1l1OOyonyyoK2K3CB
	 Pqu2Lcht8Kzl8dDLDoXJX8Xy0BsIIymqvM8+HHVR0x1Ls20/2Uan8IP4gXGNT6DspyAQT
	 8w8N7AZEIXbYSd7eCiZt4vEWcJeMrlslzjliHpv0cV5ih8uHqnoxbNJqBqou76B+wGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tImmFBGuznighNMMOFecDbytSYoWnxdFvMVc394rNQg=;
	b=XX5M9jLCwwgRg82qKuOG80hVbmZQTz7cfYt5515QfXmGtWiSeRT+ssuuCOFT5fZiPowb
	 Z+UTuZWOB2z4CkaUP35Z84qy/2+MkrQ2C0Y710Wx1AZvPWvzl7rv3Qr8z3yd4K559ZWKp
	 u6CuB7RnU9ciGH4EokWIPTaMmucYpXpkRNtQ7DTiFzxnK79oY092DW1Rc9WkuabZ0sK0T
	 EU5qmJfC2VscRXVOxfk7ZFkIa/OQU24ltB+2Sy0J+VaWex238AoR4POUhx3dxOrXBpyMq
	 oy2hvIrDWUlNZ85QDZZhA3zQKlZmQUHv1yPyMkDQGWQqYd5981+oT0ZQRkeaxvyKADA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qob2gfKK;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E0A7606A325
	for <linux-modules@vger.kernel.org>; Fri, 11 Dec 2026 11:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E0A7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qob2gfKK
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so9680455e9.1
        for <linux-modules@vger.kernel.org>; Fri, 11 Dec 2026 03:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989266; x=1797594066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tImmFBGuznighNMMOFecDbytSYoWnxdFvMVc394rNQg=;
        b=Qob2gfKKMdMXb6B8lu0fgFA2PLkGeI/y/xC7gYlO4G7I7wUqzDLiXsMy4J+c33CVPo
         6M3kDGX/5Dl2Z5SzTjA7MOlkwlBxQ2koM31WkzNuHfseVUrmw4hK+NgDLEcbZFvefr2o
         Xnqz+oo9PCf6dNRwsjtPGP0ozzpsRNvh7/O7ChAyElBI+Rsl0MaTuA0D8JB604t29ZfJ
         mjUYDC9NuiZO7JsrpWhY0xZhBzQ0gXGUOw6035wUp64LwBdAKry0jUjw7xdCDZ0X/a0h
         NeDx3K4VYy8plG6HY6L3SdER+PTYbYaQV7xV3cIjKGKcNQ5nV1947Hhp2RcsLjlETfr7
         8yiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989266; x=1797594066;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tImmFBGuznighNMMOFecDbytSYoWnxdFvMVc394rNQg=;
        b=dppqRDZuWpwZDcOUHrIlTZHvAaZ/Vdnyxuog1iKmcY/edKvXh5PTz3k0WpLHnBXJe4
         HewnDoM7nP7ORgGvGqyPvLENpJPQs8g452VXgtF72a9QjHQP+sJEJvvbXFJaeXqENewb
         yqwXeKAacsUSyokH5oW+qIn0ohNjYKlBmNbylzLDXRUGvKlEGHykXKEPYx7wuB++plUl
         N5bL15TYoMVnurKBpLt9raLuNBhfk0uwurxeNeEaw/iy8leeAAbUgdUCXpllwCRp2n8k
         Vtd6vl2p2YsMvBEWC0OIyOC2i1+m69Gaom0rFm5SRluQp8WHTkH+DbNNvQoDdZNRZKXB
         25GA==
X-Forwarded-Encrypted: i=1; AL+hErFalSEmxIeu8Pxj52yqSwj4hMW9WU5k1mChEpzN5IYuwNAVCsXEGpXmnYb6U1NMOWHepiT9WUv373zJbnWA@vger.kernel.org
X-Gm-Message-State: APuU4Z/JiCHtEzHMBxfA16nyxkCduAN2jCraPuC//tP6DnvzRwaRRWHA
	u0yONzPI8OubGqxR5Z/2iel2VlJ1UOoWoZmVv0RayjaMyL2wCeOX2wEq
X-Gm-Gg: AZFdTZfI1L60bRXENsLDgrt3zbAck4q6VAOf6XV7nZST/h5y/1XqUD5mz992KjwvWK6
	brHXD/R0BD6+T/m7p8ghxHfFZD3bD/QUtA9r497PpDpZ01Yqcl8zeKplXpSi/mWPAGB6plrkolZ
	SM1xSHzdolvBLH2SbDK+HRBhlMEI4e98imhumC+g0EXyI5tIDWxpGo+qEl3AbGKOrSfbHshT2YV
	rhte0soW9edOqEehUHXwbyfIdAyxY2eel+PjB0OmXCHzIMoi2lEw0/ps5Ei/tDhShphL5PCeOKo
	BmGUfXh0hIzy/nqHK0maomMwB4qBcSWzIZpM2bShzAssgzEtth9nKUONIUKn20OFZWr3ZVl5XM/
	8/qDhvu8e3splNrZ56dUw5YJTLu4gnRjzXEjcpZSug+jAPgi/4RK2ka/6AOUBAPX6A8yRFCnbjE
	oBbf4GE6hpg2h3q2YlSbyL7JfjkiBAniqcRl3cDn0kLbKpMmpA4jrWeGf8aToC1HLXINKm+VPx8
	7+vtianzGTqqxZ+MwNJ/LqVuEjc53XGMwD0Yp24AMi92XxmgS+pSYbLhgJFD9y/rBsnKhiZAO+d
	vEChOJXmJkKNMuO/24fUTTAEkeF2Abu9enH6U8cYG0dbT21TjnnEtHofdllEmGF+7w==
X-Received: by 2002:a05:600d:15:b0:4bb:d8f0:20a4 with SMTP id 5b1f17b1804b1-4bc27a30da0mr40548815e9.26.1796989266340;
        Fri, 11 Dec 2026 03:41:06 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm35119875e9.3.2026.12.11.03.41.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:41:05 -0800 (PST)
Date: Fri, 11 Dec 2026 11:41:04 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Ard Biesheuvel" <ardb@kernel.org>
Cc: "Eric Biggers" <ebiggers@kernel.org>, "Saurabh Singh Sengar"
 <ssengar@linux.microsoft.com>, "Jason A . Donenfeld" <Jason@zx2c4.com>,
 linux-crypto@vger.kernel.org, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Dave Hansen"
 <dave.hansen@linux.intel.com>, x86@kernel.org, "H . Peter Anvin"
 <hpa@zytor.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Petr Pavlu"
 <petr.pavlu@suse.com>, "Daniel Gomez" <da.gomez@kernel.org>, "Sami
 Tolvanen" <samitolvanen@google.com>, "Aaron Tomlin" <atomlin@atomlin.com>,
 linux-modules@vger.kernel.org, "Peter Zijlstra" <peterz@infradead.org>,
 "Mark Rutland" <mark.rutland@arm.com>, linux-kernel@vger.kernel.org,
 ssengar@microsoft.com, srivatsa@csail.mit.edu, jloeser@linux.microsoft.com
Subject: Re: [RFC PATCH] lib/crypto, lib/crc: Select optimized code before
 SMP bringup on x86
Message-ID: <20261211114104.5941e346@pumpkin>
In-Reply-To: <8010a7e2-4ae4-41bb-9c20-637187a482b6@app.fastmail.com>
References: <20261210163806.1246348-2-ssengar@linux.microsoft.com>
	<20261210183100.GA1623288@google.com>
	<axrzOgmhllba6ahx@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
	<9e2aa4dc-0bfd-4491-94e9-45b8823352a6@app.fastmail.com>
	<20261210192427.GC1623288@google.com>
	<8010a7e2-4ae4-41bb-9c20-637187a482b6@app.fastmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 21:59:06 +0100
"Ard Biesheuvel" <ardb@kernel.org> wrote:

> Yeah that goes a bit beyond what I was anticipating.
> 
> I do wonder if the codegen really suffers that much from simply using
> more complex cpu_feature() expressions, especially when they are all
> ANDed together. _static_cpu_has() resolves to a NOP for the 'yes' case,
> and a JMP for the 'no' case, and so there would just be a sequence of
> NOPs rather than a single one.

Could the cpu_feature() logic manage to support a logical AND of multiple
feature flags provided they are in the same flag word?
Seems like an exercise on getting the pre-processor to turn a list of
bit numbers into a bitmask?
(Which I did for the nolibc printf code.)

David
 
