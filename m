Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908729;
	b=ZO3kTUHm8+8zr99bF2q3Rtp3OOwsgnDx3kOrFhLLNfkXe9orMa5WFjoZi96x7Q5Z+vPx
	 3kn/PnmYeOjlIzcxn2WudeE4k4JkRYcv+lHWPmc0gBPs0LzuafNuCopEEufdlmSoyqFdi
	 xivUJ5goOdE6x/XN8kq+0pQhZl6W9bx211EQMCe4caLiQaK/xZ4DaJXxHa08JwVwquvGV
	 0rtLnrW9Y+Y+Fs4nQC9/ByGjOaVSKKOtNN5oIIO+LlqmxnbXLf9I8ujd//Q/O8tGtMFN+
	 cLgYq/BiuRMiXRsd6GktMr8LYNVniBkbL7NCwl537BV6gHGu8kCP00zkAJx6RyBCeZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908729;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AkC8QEqAK8oePy9NXYIWBeG32zVfweiFetuL7ymY9s8=;
	b=0OD0jNHIXGfzkqWywrcbO8UIffyTCHM3MpFBk61SYFyyqIjBS6q3v1DP5wJ79ntZbFrN
	 TkQb7LSQdJ9DwFtcaYqwC98HL9ZLt+EonxzCyzYhjAyEfmVerTeGr7THM3JLHKFLpUmqD
	 h/0QMTaqFPBkO3lUAMVfCsOyhNoIfRONhpIkz/ma1Njdx46SI+Y6BtX3UkC4Izip8Ykwn
	 g8rwRMIkU9Geh7ze+L/nVyJW/bKf4W/9NRlVeqKbJiSyYqGTB/ZGaZ7lLoEriuGL07ogF
	 Jzk6plWXu82looN1AkklrerCiG2VDcEDIaGZrYhrc6Rz3rOrd6iOXzHe14lUz6KcQwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWaNAyIy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE46606A329
	for <linux-modules@vger.kernel.org>; Thu, 10 Dec 2026 13:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWaNAyIy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C12FB1F0092B;
	Thu, 10 Dec 2026 13:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908728;
	bh=AkC8QEqAK8oePy9NXYIWBeG32zVfweiFetuL7ymY9s8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gWaNAyIykcV98zmS2U9a69tUffGMQAS9ItFVIstSXAiD6Gy9nlMvRVCiK9EAeAQwW
	 04Q9OZkFRg11rwKl66iNHsTUYvJKssletJcabllXAIqjt6x7m0MwIbX0E8PR6aSek6
	 jKW8TBISSHIA+ApO9gHJFZeCpN5E4IblIVLR22OSWR279g2wltjxap5svt0tpbcySi
	 zDMx51A6+WBxN1miFytMt4kBnDRZZoCZkefGSuuLSOJT5Fszo7ZjjcmyYYfN4oVJzI
	 WuFKuuSBo4Ky+l6wCEiVXhTr8aQiHUP7zMnNcz3A9MbhZ4pNsa9UnZ9bsPTYcDB48N
	 Fo4OJXYaP1unw==
Message-ID: <sashiko-outbox-261135@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] module: pass load_info to try_to_force_load
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chao Huang" <958028483@qq.com>
Cc: linux-modules@vger.kernel.org, "Petr Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <tencent_C95831172BF4708FAFB5B15064E46605DB0A@qq.com>
References: <sashiko-outbox-260323@kernel.org>
 <20261210130854.848816-1-958028483@qq.com>
 <tencent_C95831172BF4708FAFB5B15064E46605DB0A@qq.com>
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
Date: Thu, 10 Dec 2026 13:18:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] module: missing Fixes trailer for struct module randstruct fix
--

commit e429efddac4c97c77d363e3798ffbae6e3e68e28
Author: Chao Huang <huangchao@kylinos.cn>

> module: pass load_info to try_to_force_load
>
> try_to_force_load() can be called while checking module_layout, before
> the module's struct module layout has been validated. Reading mod->name
> at that point may use an incorrect field offset when the module was built
> with a different randomized layout.
>
> Pass struct load_info to try_to_force_load() and use info->name in the
> forced-load warning. Update the callers to pass the loading context
> through to the helper while preserving the existing taint handling.
>
> Link: https://lore.kernel.org/linux-modules/sashiko-outbox-260323@kernel.=
org/
> Signed-off-by: Chao Huang <huangchao@kylinos.cn>

[Severity: Low]
This fixes reading mod->name before struct module layout validation when
the struct layout is randomized.  Should this include:

  Fixes: 3859a271a003 ("randstruct: Mark various structs for randomization")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_C95831172BF=
4708FAFB5B15064E46605DB0A@qq.com?part=3D1
