Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396174;
	b=4RcZFw4dt+yfqNtKxm4GmsLskXnSPIiI9J+kEjWhZV0mABpsP6hZgvMUEi7AYBEetGmp
	 lce2x0D5FTTIp0U4GYCClwju/ujm3BNVfopV9p5loOhLRdyd/XlaegggAsBMZc8uRsdwg
	 T31Wt/s6opIpXwGuohLone8G27x9wd8wBCE9zQyH58FEUScZiB0W8Mr42der7CgIwBbRg
	 feELKpT1GErGNAz5CxMV8MkRWe1xifP9h1nDssd1D0MJj2pK12gUad2lOKBNsXhZVBIM9
	 pJICWFAG4HqNkc3cQEc45FTq2vvfqeKrhySjojjeH7tVq1ep32waS1lBboauKN2j5ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RCFTvxnDKdsN7IqSsgzL02AVCE2ZQ8Ab/17APIxCINY=;
	b=nEWLQJ8vhWFu9zNxfJ7Y3lDWzU1VnO9VvkDXdIsEVO5UPwoBrI+EJYbbtoOH5BtEAbBv
	 VK5bGXqJuYYqraB1T2JS3DET0IQPnFObb0o6GzP4CZosokoPrkCbeGQcrya3fW0eLwi8B
	 sOkbGqVRWfaN5mRrluebr1o1SFNGgn+Xo3N7JCzwuDyQ5EMerz9GF7m3u3X9Uot4/g6gD
	 yPxqryiSFwDzkARRO1Tep/A1jS8dqf9L82LZM8wLiiU6rcjxLvd0zz9VDONC4ZtBYnkOv
	 APb9yI5ZFIQ6Wq+nAgmf2X2uY+DCVkOontkKXS7ZL1Yy2t5yvbZuP+NL8StG2pIVS6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="G/BnayBp";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2049B606A69B
	for <linux-modules@vger.kernel.org>; Fri,  4 Dec 2026 14:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2049B606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=G/BnayBp
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so9279415e9.3
        for <linux-modules@vger.kernel.org>; Fri, 04 Dec 2026 06:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796396171; x=1797000971; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RCFTvxnDKdsN7IqSsgzL02AVCE2ZQ8Ab/17APIxCINY=;
        b=G/BnayBpYKsP7vIFiDwex9lcVP6dt8PEslQn+M0Ii/EnSZ+8gsACVciIv0cLkTTGzn
         5tAtGvUYrGoOKh2sP3XyaGXnwpcNeyERjI3G5el8Oy8KzFtqu6jzOtnEHjqJ/fXvoofk
         Ve+EqL+JLgGUPxQTvtj0/pW7XgHBjvdRV87T9oCjuZ/37Qv5Nd0ousl+LzJ0ixzALfRF
         CXvG6ZUTDvrwQxn8mpqUKS6eD1WF/JCWqFqRsEus1ejcx9KuANxhuGarbWQh6CCfGxy+
         U/K9q/zLpTmQWag6AQKJpdYfRHqNxwFrvqQNQArT7VprXXTGLT1oW7jN80myzVU3bJCM
         Xu7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796396171; x=1797000971;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RCFTvxnDKdsN7IqSsgzL02AVCE2ZQ8Ab/17APIxCINY=;
        b=vBmdfjbZrjX6urRitIliun6Mw5OEAJrApM7YSSQ2+oyutzIJZs8+8IwLqbceM7D4PZ
         QP+yshGOIRx5tBeDlsNlFFi/yq03hnnKMmKyzn0Z/ZvQ6NRtB+cKmgntjWHsM2H9s5HY
         nRI5taU4hTwooWZOzodUIR0hbIgHl6gjavPSWhAVN3gG92mYrhhGDsjGxC8iITQDF9IL
         e22sgU1d9pQoy4sdbgd7yObIz4FEqrjE3js2tPHVl3vRwZZ5Yth4lLZglKH+OoP9NSmh
         oT5ZgvZoyQV/507us1MQ4gcgd5hFEtiGSnW9xZqbRo996pIGo+5goIGswhIrNU1X9mdo
         PsAw==
X-Forwarded-Encrypted: i=1; AL+hErFKs2BIZma4+3DT07RKlqQEDCLp5iX+7CWqzAcOGffrLSVDVeCPD7DO4WS9Rjc7VziPSff/TilLGl51G4Fr@vger.kernel.org
X-Gm-Message-State: APuU4Z/Qj3athsZu8aw0Dvc5Eq8IjUPtVt5YblW9abJGjHKUiXzW45Qv
	uMjem74dtZGnih+yxc/N6vMp3HC58EDyuNmClkr774u4Np6Gngv6WjAKnvZ7hdeHyDc=
X-Gm-Gg: AZFdTZdA12qC94aOpxYjVSyisHfmbm3AfxoHQa1Qvz90ZJvR4coeSw2qcJb8/WQzvH1
	hQim0Aq41aLKUftZPRqKI7eoJjL9F+nYbpgIde4JhSIjmkdcm5D5vVrL1Nmj1ksEp/Zx5whqlp+
	aSsWDi6mN8f/akYziFUZ0zVvBFr2N3Ry2ugOcDldAzQ2kpuHvMuf1f71o766zvmpk7fwPlptoYS
	djGPAqXeaDkCD/lvcbKCKfGx+PY2Py/dT0tHTUMurZgGGXsKS4pWMUbwEZVQq8g7A4+mTBTllYM
	PuY6T6FEUm0tFZbS6CXwgIMZmAgHXa3f1aIeEenogMfDHEtL46SKQmY36zvkhRxSKUnjvA9Z1Ha
	5qg/nuaDJ+w9ZkZ2K7Ljvl1lnHCvRDypjYHrbVmXoY+1HnYXIEqMV+piMh/lGMu93d/mCnVMA2d
	ukARr/aElYGyj7utgH51X8Gho5snS8e26BZeDsUS0EbUVO8bFTZexN4+PmZbcA46pRsmM9o1VRy
	58JjtbdeAnpDU+Wbanq4vFxEonGUpTbaxHltWsvOlzWZgFs4Ig7Ax3hHh6GCedUovMrfIWh/Bdd
	4Cap23l8C45kfhngoyDCjBs6dios0RGzYAxIkatyoT/9vFlVv4jMRJ2g8n13vvf1Uw7q59ccTHK
	li5xw7BTiUfou4bkokFa7TWhAiT7lujgTV4dR
X-Received: by 2002:a05:600c:4514:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bbeb8bf3a0mr46150975e9.27.1796396171586;
        Fri, 04 Dec 2026 06:56:11 -0800 (PST)
Received: from localhost (p200300f65f125a0859527fc260e5ded0.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:5952:7fc2:60e5:ded0])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbeeef5176sm26952705e9.0.2026.12.04.06.56.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:56:10 -0800 (PST)
Date: Fri, 4 Dec 2026 15:56:08 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Josh Poimboeuf <jpoimboe@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, linux-m68k@lists.linux-m68k.org, linux-modules@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, Nicolas Schier <n.schier@fritz.com>, Kees Cook <kees@kernel.org>
Subject: Re: [PATCH v5 00/11] kbuild: significantly speed up kernel builds
Message-ID: <axLT1tUkIwtwx4W7@monoceros>
References: <20261104-build-speedup-v5-0-0f6018be8dae@kernel.org>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ix4uzfxd66drmf5n"
Content-Disposition: inline
In-Reply-To: <20261104-build-speedup-v5-0-0f6018be8dae@kernel.org>


--ix4uzfxd66drmf5n
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v5 00/11] kbuild: significantly speed up kernel builds
MIME-Version: 1.0

On Wed, Nov 04, 2026 at 06:20:18PM +0000, Lorenzo Stoakes (ARM) wrote:
> A typical kernel build consists of a frustratingly large amount of time
> spent stuck in single-threaded bottlenecks.
>=20
> It turns out that there's a lot we can do about this and doing so
> significantly impacts kernel build times.
>=20
> This series makes allmodconfig builds up to 36% faster, incremental builds
> up to ~70% faster, and noop builds up to ~90% faster.

On top of next-20261130 a build test with ARCH=3Dm68k of mine experienced:

	cp vmlinux vmlinux.tmp
	m68k-linux-gnu-strip vmlinux.tmp
	gzip -9c vmlinux.tmp >vmlinux.gz
	cp vmlinux vmlinux.tmp
	gzip: vmlinux.tmp: file size changed while zipping
	rm vmlinux.tmp
	m68k-linux-gnu-strip vmlinux.tmp
	m68k-linux-gnu-strip: 'vmlinux.tmp': No such file
	make[3]: Leaving directory '/home/uwe/work/kbuild/m68k'
	make[3]: *** [/home/uwe/gsrc/linux/arch/m68k/Makefile:107: vmlinux.gz] Err=
or 1

It built fine on retrying (which I guess isn't a big surprise).

I didn't try to bisect, but it seems to fit the other errors reported
here, so I just throw in my error, too.

Best regards
Uwe

--ix4uzfxd66drmf5n
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsS1IQACgkQj4D7WH0S
/k4pVQf9GaknatzHtEUZLl4OcA0dZad5ZhSE0DcQGKQjU1atSYzwbnkhKNNTWYnV
QDDyHPl5FOSQO1BFWWkoscGCVJ87EvIoNisfqOXlXaZpAtl1gVNFIupPnq9NqH+I
WCosWrGBwRvZ6PN2pNppvrC1B94T8IibjcPZ0/bkFJUIybx9C/1/1Q6P16yYjxZp
yUGzTCQjauKkwdxPVfuwj/gRsTPrOF+rDS4PeVgiCDTwEaX/JVH7Zk9zA1NEVunm
DPC+J+kT8nmTSTHuizukjq4sLi+/I6MS7fYTdvJb8rQVGkjw3NZiEg5Yp8RZ1NBK
0Gs+BJa4HyMF4sdfz95cMgv314gLqw==
=BbP1
-----END PGP SIGNATURE-----

--ix4uzfxd66drmf5n--
