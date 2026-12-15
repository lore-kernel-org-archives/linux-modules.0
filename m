Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344981;
	b=amdnpXGFEXisD3xItZIaZDws5Sp5Hy/vn6LzflSGX0ixISJjqidVSzxlZVBQXp4bt0lL
	 0st1yOp++5HjHoZNPkh/9/KiOcx8EapIwPH40xTDugJhtCeHdKIB6XEE2Ppwh2xITxXT6
	 AOAVWaNpmn3QFBkwhdghRv41oZjZ1So0+vHL12jza8n5Nnt1MBQNwn7iyGf1sC1GaYSTb
	 1gqK9yLJSaWQMfdeQlFWjVwPRePAFbMp005WqKPXqFQkHnO0DyYyiW5ZKYMvJ61NieWm/
	 m6ZQnz8T3CSqjJoSv3/XHxBUsZX+zVA3u5GInVjJ8zlD3UWDwhh92fj1ciFI5BuNztg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344981;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fduEe86TMhIPswmUkFgXbcG447WzZczyo/Q2H1bwX7Q=;
	b=koFIWw0lB/OMtKnmpY+K3Ckc904rGM00upHNz0vMChr3RWN7q4biRSQIJX0nc02JMLab
	 JLK7jhxiWQAN0q41CciXjowfi82BebQlt3D62y44+gLhJDAFPHt7PsjNHSu73IFsf7pB/
	 WvxRHVCnA7WrJJkZR4P5SaCeb8q6eLrjxU+M6Lpooa6R3WRrdpb+2on02m0RsneZon7HZ
	 n4PkOe/kijacJiLiWATA5vhTHcaKIxiML0c8PvEwYCzn5c4pv3hLbv25BL6Zt02jaBTz4
	 mOEzZi1aHk/kKVYboIVukE8mBbJ+GU3/5zSUmwVp/vRG5xfLMKFX5SDmbud8DrXqVhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYyNu5nI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E91606A31D
	for <linux-modules@vger.kernel.org>; Tue, 15 Dec 2026 14:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYyNu5nI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EF621F00936;
	Tue, 15 Dec 2026 14:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344980;
	bh=fduEe86TMhIPswmUkFgXbcG447WzZczyo/Q2H1bwX7Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YYyNu5nIQDqraj5uCZ7vwvz5HWHzpyTv9b9zem6F9RpLbKXreylkik0czqm0FdjMa
	 XIZFIrmhzwLdjySIT+7FYI/NON/oSJFm+qo+ct6K7IkEk0wi0C8UgQAX3jM/+ybokg
	 DLH+VIx08L4M7SXAuDlSva+Zj7YyYI2qIyg5TiDZ5szQN8P8KP5i7gYoiHCEn9KQ+W
	 AJHVGkSUIKIB6eF+EHnIzcGGSWPlMrf+pANJ09dJuQRnkTQCufGhkSp+pIJ1ikP59z
	 v4O5jZweVXgdz7Tk1XzC+xRTg5VnS3E1Eg4TOEjMwMIkwaOMKR63RS/fI8JDVlud3L
	 K7CJctXXsDAWg==
Message-ID: <sashiko-outbox-270813@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests: kmod: Remove the kmod binary and version
 checks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petr Pavlu" <petr.pavlu@suse.com>
Cc: linux-modules@vger.kernel.org
In-Reply-To: <20261215142518.11252-1-petr.pavlu@suse.com>
References: <20261215142518.11252-1-petr.pavlu@suse.com>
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
Date: Tue, 15 Dec 2026 14:29:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: kmod: missing Fixes trailer for test_reqs() bug fix
--

commit 548e8450b32aa2a60e0bd049067f758222601106
Author: Petr Pavlu <petr.pavlu@suse.com>

> selftests: kmod: Remove the kmod binary and version checks
>
> The kmod selftest checks that the kmod utility is present and that its
> version is 20 or higher. The version is parsed using
> "kmod --version | awk '{print $3}'". However, "kmod --version" prints two
> lines: the kmod version and a list of compiled-in features. Because awk
> prints the third field of every line, the result also includes a spurious
> feature if more than two are reported. The version comparison then fails
> with:
>
>   ./kmod.sh: line 119: [[: 34.4
>   +ZLIB: arithmetic syntax error: invalid arithmetic operator (error toke=
n is ".4
>   +ZLIB")
>
> The version parsing could be easily fixed, but kmod 20 was released back =
in
> 2015, so the check is no longer very useful. Checking for the kmod binary
> itself is then unnecessary as well because the test only invokes modprobe.
> Therefore, remove both checks.
>
> Signed-off-by: Petr Pavlu <petr.pavlu@suse.com>

[Severity: Low]
This fixes the kmod version parsing and comparison failure in test_reqs().
Should this include:

  Fixes: d9c6a72d6fa2 ("kmod: add test driver to stress test the module loa=
der")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215142518.1125=
2-1-petr.pavlu@suse.com?part=3D1
