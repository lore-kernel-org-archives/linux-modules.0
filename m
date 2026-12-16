Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388648;
	b=XlP+gF8pz1lmaEgoWSJqcLBzmlanqdVnkAPNBvNRNUXdSdmxhJbW+Lrq/XwWCwyQ9GLG
	 D7GM/9OsCq+CCRCC5SJG0FKtsxfv/UvXh/Z0kCxgf15DoIf2o1Wgd5a9PxRTUXsahFeP4
	 ahjtI6MvsSZcMW5RKylCbaO1tGcn6iu4Gy2V8e0Vwy+Iylf3gosZQYGqiAeJqOsKa7a+o
	 FbEsIpF5/a3K2ihmrTbtkAUPBwnJmPPxsGYG1PHKi8zehyDra1jfjc9naUKpvV40uPIrW
	 wREbEwuuRhfS16jNAgxZFWruosVvBQJQUNHJAwjBkgVwKURdv4nGCWNXmizlHvEqHYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388648;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yhQG8T1KyUyLhqmCX03X6PznB/ES7KvV+o+geFvyxdc=;
	b=Mi6A7yBZhsikNZszlHxlJsS5YTmQCk9dprtx+LbXbjzN9DHYKaZikQ9AgSvbtTeH4Moj
	 9mEKpEqj97FSBhxHOD0ySAxR45Y6lJZrz/y8lVkLsfXDIA5k+ELNVD/48fSX2lBXJFS11
	 hxkMYKQ7Fwzuj42YoWGaA24c5Ko/lKPy3lnwLHgcwR5Ehtojl8FXSTkkpsVdLOlFdTx9S
	 qWg+BhOSbPXdE2suE9K9Cr5jURqVqoU3ayNq7spZokwMc2GZ0b0/+dKg1TArSQH6jdSfu
	 s4j4mDw/2GbxuO3pB5886iFGHSglbOL8Hf0i8HJUKlnk7DjhZSpalbJtYQeGFVf96SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfQiiuX0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B912606A680;
	Wed, 16 Dec 2026 02:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfQiiuX0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33D481F00936;
	Wed, 16 Dec 2026 02:37:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797388647;
	bh=yhQG8T1KyUyLhqmCX03X6PznB/ES7KvV+o+geFvyxdc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nfQiiuX0TEaaKXWGa/lXKNcL1q+/rV3KKUsnVQGNY2+N1MYHZ/MizE8y0quPZ6ssN
	 9X+bj9+R/AkeRHN1L0bcoJ8owqiII7+0bI0XVBzH+uIeuixCEVmApB7GhNo/RuCFlv
	 pkatf3/Zb3277GYJ6GOlBG0CKwsTAugXbE/Um9RDTs3AiPkqwEfbNh6lbYgZN1DFo9
	 xZRhMkdnvK13cYVs2pIW9wWmdBTbxbbAfsrWduKcBsqKIxQbTe5c9LluKR9ONumM7z
	 c9wP8QCtn3Nk3rARIm3EQLE7q4ko2VoVOfbnkAVZpFO56g6zWMvTboXIW9EwXFryQP
	 412g43ufqaxPg==
Message-ID: <sashiko-outbox-271887@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] scripts: use the high hash bits to select host
 hash table buckets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julian Braha" <julianbraha@gmail.com>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>
Cc: "Sasha Levin" <sashal@kernel.org>, "Sami Tolvanen" <samitolvanen@google.com>, linux-modules@vger.kernel.org, linux-kbuild@vger.kernel.org, torvalds@linux-foundation.org, ljs@kernel.org, david.laight.linux@gmail.com, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261215-b4-hashtable-fix-v2-2-36e49820a90e@gmail.com>
References: <20261215-b4-hashtable-fix-v2-0-36e49820a90e@gmail.com>
 <20261215-b4-hashtable-fix-v2-2-36e49820a90e@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 02:37:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scripts: missing Fixes tag for commit introducing modulo in
  hash_head()
--

commit 3e8e9535dc948c81a74bd6a8ff404ee879d83d4d
Author: Julian Braha <julianbraha@gmail.com>

> scripts: use the high hash bits to select host hash table buckets
>
> As Linus noted when reporting the 'make oldconfig' performance issue,
> when the kernel's internal hash table implementation was copied over for
> Kconfig to use, it also passed '(key) % HASH_SIZE(table)' to hash_head()
> causing it to use the low hash bits to select the bucket.
>
> To keep the hash table interface simplified (since all of the host hash
> tables have constant sizes), let's keep track of the size within the
> implementation. To do this efficiently, we make the hash table a union and
> track the hash table size in the array length of its 'hash_bits' field.
>
> Add HASHTABLE_DEFINE_EXTERN() so Kconfig can define its two tables
> with the same types as their extern declarations.
>
> With this change, the longest bucket chain is shortened from an average of
> 631 entries to 35, and the number of occupied buckets also increases from
> an average of 6,316 to 16,382 out of 16,384. Benchmarks used across 100
> runs of 'make oldconfig' on x86-64.
>
> Reported-by: Linus Torvalds <torvalds@linux-foundation.org>
> Closes: https://lore.kernel.org/all/CAHk-=3Dwi_GuySe0L-uCAM2+nScCLYGBp5BL=
i6UUPR1gALmNM_3w@mail.gmail.com/
> Suggested-by: Linus Torvalds <torvalds@linux-foundation.org>
> Acked-by: Linus Torvalds <torvalds@linux-foundation.org>
> Signed-off-by: Julian Braha <julianbraha@gmail.com>

[Severity: Low]
This fixes the low-bit modulo selection in hash_head() behind the
reported make oldconfig performance issue.  Should this include:

  Fixes: 0a3128e75108 ("kconfig: add macros useful for hashtable")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-hashtab=
le-fix-v2-0-36e49820a90e@gmail.com?part=3D2
