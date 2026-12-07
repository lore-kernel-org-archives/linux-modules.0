Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630998;
	b=c84j2yQoiJ6KKXdmJyBQgF2H2w9zMZED5RH/eKNd4KikWM/gq2BaC/oerzQnNnlcDVHE
	 Y2r/YZ0Ky2w3JGVK1SYrRTrzBLZfitAX3SbcDlg4LlXIlfCz06Ks685oo/Ot7z/mSkJJI
	 D/6icsRe8MuEZGOruGoAnOXZft+YUQT1RbUp+7VCN2+C7TzcoadsaIZk2xAnyk5l1MCG1
	 ntpSKdp8CREowsWbHWqrmtjEXGDrc78z2TM4fBbJcXm4Pm+3Ha75q0OE8GW2Txe4tIqRD
	 5yInGrGh4fQG06lHcE38hZ55ZnHMWsvAvUkA89Ci5PyobonA3UvPOgVcNk6/xf1Yvgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630998;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+2ofMHUYHEsCpVv+L13mX6W3wdUzYE11pEiyhFNwtHs=;
	b=Qxpipfo8UOe6ZMIIOhIZm+kCil+qFgP+3e8LIt5N3UJYN9s6mQXrVv2tGlu34zyFedyn
	 Fv1wNNfH85SbQ+JmqIhoP8F9uqayb7u8FpkujgH0SmGzDjjzdQbDbsKNijhnt9/ViLm9j
	 qAH/dEPRVOAMrO+T7jkc8FtkJydLzFmz3TfQOk5/b7nPmDsBQyOUaKCX0kvPNuNXzMeZH
	 y5BrGn633fXBaiDHS4QGEjqmvt1ZkRjzzBUrF+spKjS4qZXKSuJ7s7cYoZaycSKTXyhG0
	 zZ7QC4mJ1QS9LS0IaFZJ3VWIqm0CeRRJLIvEC68QxhfR5+Z5D14mj1zhuOu8c3vuYow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qx88cJ0k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0C3606A31D
	for <linux-modules@vger.kernel.org>; Mon,  7 Dec 2026 08:09:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qx88cJ0k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7A1A1F00936;
	Mon,  7 Dec 2026 08:09:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796630997;
	bh=+2ofMHUYHEsCpVv+L13mX6W3wdUzYE11pEiyhFNwtHs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qx88cJ0kIUGFuMqCFd8Tcd94IU6xx+8nGzir0OphDuKrlgYmzKkPJ/3jLbPK2quOX
	 8nXuRJnXJCQCA3gXEGUpM96zDkor2N9MOI1TLBRKysyPGnnFEjiZFOnKkWA6PRZyAz
	 dsasZ/7BBhdRHdUhLiQiKLmyflZTGQyFeNgomP+qIgISz0T8L0BmbgqRye1lAMvk82
	 5WJ7d1JGX6Eu7nHpK8yXy7/esqT4jxU0sg3R0PXC2EuW5uXArM+elt2/+U+KWv41mo
	 aU9w/FzbWNyCBAPaKri5XaXepxOPHbfegGbSzsSI5TtFLQcwPr2FDs9VFqkRq3yuQ9
	 /zBAnrJ+MKVew==
Message-ID: <sashiko-outbox-253544@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] module: Require SHT_PROGBITS for the
 .gnu.linkonce.this_module section
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fang Xieyan" <fangxy@xiaopeng.com>
Cc: linux-modules@vger.kernel.org, "Petr Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261207075229.81491-1-fangxy@xiaopeng.com>
References: <20261207075229.81491-1-fangxy@xiaopeng.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:09:57 +0000
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] module: Fixes trailer cites 46752820f9ab instead of 0be41a9367d1
--

commit 45d7495c9e3e5537ec3c409c336b384ee14a91aa
Author: Fang Xieyan <fangxy@xiaopeng.com>

> module: Require SHT_PROGBITS for the .gnu.linkonce.this_module section
>
> elf_validity_cache_index_mod() rejects a SHT_NOBITS
> .gnu.linkonce.this_module section, but not a SHT_NULL one:
>
>         if (shdr->sh_type =3D=3D SHT_NOBITS) {
>
> The generic section validation skips the offset check for SHT_NULL
> too, so a SHT_NULL section with SHF_ALLOC and the right sh_size
> passes with an unvalidated sh_offset. elf_validity_cache_copy()
> turns it into the struct module pointer and early_mod_check() reads
> the module name through it, an out-of-bounds read when sh_offset is
> past the end of the module image:
>
>   BUG: KASAN: vmalloc-out-of-bounds in strlen+0x8f/0xb0
>   Read of size 1 at addr ffa0000000bc6998 by task insmod/79
>   CPU: 0 UID: 0 PID: 79 Comm: insmod Not tainted 7.4.0-rc1-g6628e7d4c6b2 =
#1
>   Call Trace:
>    strlen+0x8f/0xb0
>    module_patient_check_exists.isra.0+0x82/0x250
>    load_module+0x1515/0x71d0
>
> The section holds the initialized struct module and must carry real
> file data. Require SHT_PROGBITS; an offset bound would still accept
> an in-bounds SHT_NULL section and read unrelated image data as
> struct module.
>
> Fixes: 46752820f9ab ("module: add sanity check for ELF module section")
> Cc: stable@vger.kernel.org
> Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>

[Severity: Low]
Should the Fixes tag cite 0be41a9367d1 ("module: Factor out
elf_validity_cache_index_mod") instead of 46752820f9ab ("module: add sanity
check for ELF module section")?

In the earlier commit, .gnu.linkonce.this_module was matched in the default
branch of elf_validity_check(), after SHT_NULL skipped ahead and after
validate_section_offset().  The SHT_NULL bypass was introduced when
elf_validity_cache_index_mod() switched to find_any_unique_sec().

With Cc: stable@vger.kernel.org, the current tag points stable tooling at
older branches that do not have elf_validity_cache_index_mod() or this bug.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207075229.8149=
1-1-fangxy@xiaopeng.com?part=3D1
