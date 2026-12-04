Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.42.244.94
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400172;
	b=ykmlmVkX7pF36R+SqGnMBvOr804MzfIAO2tmR9rlwo+x/dXUDSeFg6UMuIRr0954sT/E
	 Dnd/h7sPgv2aaaI2XiWHc1N4zqBNOw2OyaA8ieGdH4rvb+GDXI8lh0CV6OOARdhlrJppd
	 HkP4XubodocBfB+N8zcmlS7fFgyhoNjromrXSDW9OItMjwgQeUYR1UnIcHhtIEBCs4lBl
	 /SErH5rzlz7SaRdwLiuX2jBpJRDg283mYUpviv6ez1ZBobnsq5FR/EUv8Vun584FPytOF
	 5w4tqrRtQuXHpXkDJPUKj0zg8BTDlqwcCsHfxHc5BdsZYktG5NCza7lpLXBkj4xaHUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400172;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization:x-ms-reactions:X-purgate-ID:X-purgate-type:
	 X-purgate-size:X-purgate:X-purgate:X-pfmilter;
	bh=QrXNzbWx5g7bQleTcREXxPLV54nzmWpVKOefEuA1FJQ=;
	b=dpsXe81PHcIbkxdP7NEVGjVaW/qVBz2kTxAmqwF74Q96i9ijsOEH/Dgrmv50wetUPEB8
	 uWGYGoOAx18+wyWKZwqLy84wrFDWWWGiW0fYuYADMspIMSzkAQHo2Rqw5mFs9/PJ7EURX
	 KrFWWLwvyd1w4o8JDfBABQf/vlPCUUI0fl6FKDw5I7XtSAo5FUdUh348o3NelHkw5x2Tt
	 KndqMV+OqAwecg+wpWfFXVmZQxYgchorSk39drdqFyx9cuRCWzjtoDLag9ZFjCKb1TXB4
	 HAWRF20G378GOYVMpS1hDopyodc0FGrh4euFL1bvJXEQNR8EnRhr8hFYBMAdOHxHz/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fritz.com;
	spf=pass smtp.mailfrom=fritz.com;
	dkim=pass header.d=fritz.com header.i=@fritz.com header.a=rsa-sha256 header.s=mail header.b=U4dmrXrX;
	arc=none smtp.remote-ip=212.42.244.94
Received: from mail.avm.de (mail.avm.de [212.42.244.94])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FD9606A32D;
	Fri,  4 Dec 2026 16:02:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5FD9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fritz.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fritz.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fritz.com header.i=@fritz.com header.a=rsa-sha256 header.s=mail header.b=U4dmrXrX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=fritz.com; s=mail;
	t=1796400169; bh=NyIJ5asqgg0Ij7xQkCzDVR6KMldobEE90eZMthOeluU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=U4dmrXrXaq1qiPR1JtzHVaZVDpMoa4e5mB4jxZm7Mq7dqI2CQ4FaJ8ZMDkeIpSVyz
	 gdWDYb4+Qn4IxIDooyqg8ejgBo2T/MxnUZwL7418Xk9zfGykOZouEKZ2rDzMAh6TKB
	 1LJYAvRRypOo0hdgxeLg+x/yKStrjBh5+OsofPyhEjgKq2PhH7Inzz3NgchfXi1IEB
	 NUdhHMFq1zE5C834OfzW4pY90iwnMYGcPmO5Cv56OwyIyGffyBna//sneS7Cc5gAMX
	 FH71FpktjIJD8SBvk1+j6608j1nzS8SaXQpoJgBue311U6UWNEOr1yWykhcFdGNFs1
	 oRaini6+l70lg==
Received: from [2001:bf0:244:244::78] (helo=mail.avm.de)
	by mail.avm.de with ESMTP (eXpurgate 4.57.1)
	(envelope-from <n.schier@fritz.com>)
	id 6b12e429-072e-7f0000032729-7f0000019118-1
	for <multiple-recipients>; Fri, 04 Dec 2026 17:02:49 +0100
Received: from mail-auth.fritz.com (unknown [IPv6:2001:bf0:244:244::78])
	by mail.avm.de (Postfix) with ESMTPS;
	Fri,  4 Dec 2026 17:02:49 +0100 (CET)
Date: Fri, 4 Dec 2026 17:02:47 +0100
From: Nicolas Schier <n.schier@fritz.com>
To: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Aaron Tomlin <atomlin@atomlin.com>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
	linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev, linux-m68k@lists.linux-m68k.org,
	linux-modules@vger.kernel.org, rust-for-linux@vger.kernel.org,
	Kees Cook <kees@kernel.org>
Subject: Re: [PATCH v5 00/11] kbuild: significantly speed up kernel builds
Message-ID: <20261204-impetuous-just-chamois-7df3ba@l-nschier-aarch64>
References: <20261104-build-speedup-v5-0-0f6018be8dae@kernel.org>
 <axLT1tUkIwtwx4W7@monoceros>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <axLT1tUkIwtwx4W7@monoceros>
Organization: FRITZ! Technology GmbH
x-ms-reactions: disallow
X-purgate-ID: 149429::1796400169-6259AA2B-991F2E03/0/0
X-purgate-type: clean
X-purgate-size: 1595
X-purgate: This mail is considered clean (visit https://www.eleven.de for further information)
X-purgate: clean
X-pfmilter: host: postfix-mx-03  mail-id: 4C393A05ED  external: no

On Fri, Dec 04, 2026 at 03:56:08PM +0100, Uwe Kleine-K=C3=B6nig wrote:
> On Wed, Nov 04, 2026 at 06:20:18PM +0000, Lorenzo Stoakes (ARM) wrote:
> > A typical kernel build consists of a frustratingly large amount of time
> > spent stuck in single-threaded bottlenecks.
> >=20
> > It turns out that there's a lot we can do about this and doing so
> > significantly impacts kernel build times.
> >=20
> > This series makes allmodconfig builds up to 36% faster, incremental bui=
lds
> > up to ~70% faster, and noop builds up to ~90% faster.
>=20
> On top of next-20261130 a build test with ARCH=3Dm68k of mine experienced:
>=20
> 	cp vmlinux vmlinux.tmp
> 	m68k-linux-gnu-strip vmlinux.tmp
> 	gzip -9c vmlinux.tmp >vmlinux.gz
> 	cp vmlinux vmlinux.tmp
> 	gzip: vmlinux.tmp: file size changed while zipping
> 	rm vmlinux.tmp
> 	m68k-linux-gnu-strip vmlinux.tmp
> 	m68k-linux-gnu-strip: 'vmlinux.tmp': No such file
> 	make[3]: Leaving directory '/home/uwe/work/kbuild/m68k'
> 	make[3]: *** [/home/uwe/gsrc/linux/arch/m68k/Makefile:107: vmlinux.gz] E=
rror 1
>=20
> It built fine on retrying (which I guess isn't a big surprise).
>=20
> I didn't try to bisect, but it seems to fit the other errors reported
> here, so I just throw in my error, too.

Thanks for the report.  This is actually a long-standing issue that=20
shows up now.  'make -j2 ARCH=3Dm68k vmlinux.gz vmlinux.bz2' was able to=20
trigger that before.  A fix is proposed at
https://lore.kernel.org/r/20261204-kbuild-m68k-use-target-specific-temp-fil=
es-v1-1-afcc9016a0ce@fritz.com

--=20
Nicolas
