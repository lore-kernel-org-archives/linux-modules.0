Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884653;
	b=pnfIZMZDM0zGLaCxenwXWUsLvNLZLkvBPaR6xXECiaMpzlYUigHveHn8t2vK5gFHCgcp
	 zImQYvWgM/45tpJVIZCwrie8EHXHnV4P3LNn84EdJoZax6dVcN1YLIUnwuK6TeQwyueWz
	 XJg6kyxJnh2wCWGS4liMudQqcyhx45WvfzguUGtn1x/HINuB/Gj83EgGb7VLncpliPy6C
	 Mxrx4ymPa+HicnPM7s1NIOwFnLzFzjkZmZujYjQf7unjPQ04ov/Z1DfRsCDPWlfn+tYYJ
	 vged7F4bytvfewReMG8NP7Ssa/jdo5tQvFF6Tkdhcw+NcaJr1eQi6JE0d4u9OzyoXhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884653;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s+AwHk/N9nEoZZMtATsFI/7Sjh1tAkrZ29Pk0DGv29o=;
	b=kUoa8gMY4CLknq2QsjlMlL6KB66DXl8t8bmfrHxCLxsntODNFPhGvjhq1qMVg5rw3vsl
	 VB+DmX3bXv894sVizbe33VBM+mh1freTK7HZkBVM4BX2OU8PVni8MV012evnihVk9Yeld
	 uX2GS3CfxnUwXTs1B5pZBBvLHppArftZ8K0RMFP+SoSaRbturq6tFiVJwY6Kjt2BqViiQ
	 1glSRSw+uwd87ujQqa2ogyF77WDrORin6FD+XCjxcphiqhIYAO5NrsKG61s7LWbodxOGm
	 7sgQXlQf4Ejv5JTNvXcpEVXXVYsLPQeZxv751YnRfA3ehX+DxMcqxtv0Dnv1iUPkOnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwSl3CL0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D33606A31A
	for <linux-modules@vger.kernel.org>; Thu, 10 Dec 2026 06:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwSl3CL0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7872C1F0092B;
	Thu, 10 Dec 2026 06:37:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796884652;
	bh=s+AwHk/N9nEoZZMtATsFI/7Sjh1tAkrZ29Pk0DGv29o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IwSl3CL0H/G5ozcx0LiBQhSxeDsq8Np9Ba55u0GTKUFVwVtbe1DBBXlKLDTR8Ragn
	 5H2d+0tU/39X+FpYzkUWkBxWX2cuttRaGFwTyvmSn0xW9cewg/T5IXdrlbZWdODhJi
	 fX/Eq6IWn3AQDVj0nvfqJs9kNdrbIcKdqzoFmyGm8MZSNI1SYH1MZ8eyWXjvjkv6h4
	 nxL1N0BP7DTUdo7Lj6qnWk6OIX1ALaBf8eAGWFhcRBt/8mmRjCjDeyKLUkypBY6sou
	 aiCD9lRdUqfZkgUoX26nt3V31NhirWZaMgVsIT/DzJAggs6H3epx/F64uSwiQcUW5O
	 cIQHD7bIYYxKQ==
Message-ID: <sashiko-outbox-260323@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] module: report why forced module loading is rejected
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chao Huang" <958028483@qq.com>
Cc: linux-modules@vger.kernel.org, "Petr Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <tencent_68ADAC1A8AF57B58C6B1DB0829C072638209@qq.com>
References: <tencent_68ADAC1A8AF57B58C6B1DB0829C072638209@qq.com>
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
Date: Thu, 10 Dec 2026 06:37:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] module: try_to_force_load() reads mod->name before struct
  layout check
--

commit 16b0ad2333f6c22d5b370701a29753c5bda77f42
Author: Chao Huang <huangchao@kylinos.cn>

module: report why forced module loading is rejected

This commit adds a pr_err() log message to try_to_force_load() when
CONFIG_MODULE_FORCE_LOAD is disabled, reporting the module name and
rejection reason before returning -ENOEXEC.

> diff --git a/kernel/module/main.c b/kernel/module/main.c
> index 34e0204ea37c1..b24fdc4fe14bf 100644
> --- a/kernel/module/main.c
> +++ b/kernel/module/main.c
> @@ -1124,6 +1124,8 @@ int try_to_force_load(struct module *mod, const cha=
r *reason)
>  	add_taint_module(mod, TAINT_FORCED_MODULE, LOCKDEP_NOW_UNRELIABLE);
>  	return 0;
>  #else
> +	pr_err("%s: %s: cannot force load: CONFIG_MODULE_FORCE_LOAD is not enab=
led\n",
> +	       mod->name, reason);
>  	return -ENOEXEC;
>  #endif
>  }

[Severity: Medium]
Is it safe to read mod->name here before struct module layout compatibility
has been verified?

early_mod_check() calls try_to_force_load() via check_modstruct_version() ->
check_version() and via check_modinfo() on the unvalidated info->mod.  With
__randomize_layout, a module built with a different CONFIG_RANDSTRUCT seed
can match sizeof(struct module) while placing name at a different offset.

Reading mod->name at a mismatched offset logs empty or garbled text and can
read past the field if those bytes are not null-terminated.  Commit
3e2e857f9c3a ("module: Add module name to modinfo") added info->name for
early diagnostics, as used by check_version() and check_modinfo().

Passing info->name (or struct load_info) to try_to_force_load() would avoid
dereferencing mod->name before layout compatibility is confirmed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_68ADAC1A8AF=
57B58C6B1DB0829C072638209@qq.com?part=3D1
