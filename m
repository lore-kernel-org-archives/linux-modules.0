Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908151;
	b=hjxXUPPGQbKyWE9Q5y2mfYnsf2SL0jjC96NUMslyHMzlEsl52Fquo+HzNGHw2ZyswAfc
	 kfVR5Iq8uIfy89Cq9BRzCplg3R1Q/yYoTmrCN8QXNuab5yWQDNz2LCPqDDSfDsDzZz8b5
	 gxbKHz6XWK7nFUc2eHsL32gpRbKAbEH3fvw27A3g551MaMoOxOlRkwoXZblnXNx6x2SXt
	 P7mDtjCq+5Tubs/F3vjXvwo6wpdsvOpOSLRr/odgmWVlChg7gc7n9Ymv2atOHqFypfQ60
	 LqccOZCHUnJ47Z2hGthQdPQRdJjpzDICWIms3WHKWKi606BcOUoqqWjfnSyeDnm1tsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908151;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/hFoyh1HQCRNz3DAl9aAvNyWasmbu5W+W4Z0dly0c+c=;
	b=hBU0HqS2XrQtMk8yrbvm//KqNoCvsHBb0gLQmFrdHmOeCaTbDyIic5S04Ji/I5uUKALh
	 pKxm6QCzcsqNYS1MjBFm/O9P1/idFpWR8i48jcAeybfc9v/btK/X8+bLoXRc/l+KWuBbH
	 6eA3jD3vkzqfidOFjvNhY89hauOdqmOh4xrAZ9eqZjf14gXo/faUe0ep9cC5P3olr/bOH
	 1MHuLndiSYLBgn16fdZfkcxqSiEKWqg40cgDyEepRWzPN78x+Zxpje8+yvaGuQDC4ZDyP
	 VQExRpWdOEbIrgZbPZPlV2Wqu5Ntoq8M7QaWzZp++2mDq/fFRPI5PENUvAEKtMcYpRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=v4kC44wC;
	arc=none smtp.remote-ip=203.205.221.202
Received: from out203-205-221-202.mail.qq.com (out203-205-221-202.mail.qq.com [203.205.221.202])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E394606A31A;
	Thu, 10 Dec 2026 13:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E394606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=v4kC44wC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796908140; bh=/hFoyh1HQCRNz3DAl9aAvNyWasmbu5W+W4Z0dly0c+c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v4kC44wCuIidUsSptpjX2OfGK8Rk1Nce6y6B2F2dBosuFrDL/3mMnc9KR8toKGCIU
	 NK1x8Far1rLt/DAoCyYX69tha/Oua5i9UHbL1M5xXv0lznkeqRrWAKSRpP1kN4oO/H
	 l7xBq6nLLyt3kGX9WBnczFtXaWiJnT+cKDH2MoRU=
Received: from localhost.localdomain ([116.128.244.169])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 239A785F; Thu, 10 Dec 2026 21:08:57 +0800
X-QQ-mid: xmsmtpt1796908137tx185a81x
Message-ID: <tencent_D339D72978C00AB4F8B68763BCBBCD9A0205@qq.com>
X-QQ-XMAILINFO: MzNwb/pqyJTk0IKgzN+sjRl5fWBpqbzhIbB19QbbUmT/Z25vETr6ns6Ni8N0a6
	 nO+0NtlKQXlr+8Xnd5P6r4+B1mi1xfuuS5KJbe34mC6tJu0U3keZj5VIOYt+FFscBWURlq5VByLD
	 H0V4k7dO1rj9lnjdMrW/tZaO+wcX4ZfhIIo7a8FCNWPKMw1NkYGloQoQMhw14h3BnynPTchSYD1P
	 ET0Vl8RMEgNdimlQt6xHxWdDQIEblHQ6nvKudAjRwlDLp8LRMAxmsmh+id6+/C5xPGx755H7n2jt
	 jknRoGySV8eZTmKEUkuuL3vEBzJkoTcySPuoqvgLSU88EIeUSuGXBk0fAu0+WkhWteLJfwEAksh8
	 40HQwsoOGpjFmSU5woo1rnJVAy2vF83AI+bFha+VmejsYgnXrH/hwsJIguWF7bK8D3uNZ20u4/mQ
	 M3vq4IeiNldaFTa7B8UboV4La5BEg94Bddvbs6q2x28HfJWaClk2LcxlCBnxt/zF20UqWNcaQROz
	 y3NQ6XyLCCaUtAu5uuRIr4bHccChXmH6IE4nn53IWxNqM7ndQ4CUsdH//Bo0/OwTIPkaNzvXw4J2
	 dY6FbJqQwZetfWfb4WNPoS84kpvC03t/VurIyHJcv9sgeQLDvHjM6KL7hOu2WIpvRh0DTZmgfYfn
	 r0l0udT/7m0/FVYcm3qI2vvd1RvpN+xbpetvmRw8yZg7nJGEGk3ihSU2J8akCbHDvr6uo0gBnBso
	 /Cc8xqsbpo8oBUmP0O444Dio6tWeAyjtqVmC3omHLdOB6W9S4mWDNVEbp047NoWOyoxPh/pu5WsH
	 kM8LQPPfDIOcFvNZ0aXo66h8qzD7DKIucpSumrCAOfOidZM24U6ED7mUBAx9OfyfRvyso7Yx4YaG
	 s4YqXGXJgRF83+ZBenCHwApK4NRuJnXtvvhCt6cDXoQYc/j5CdGfvkih8eadWlrysDlUJs/xgNFG
	 /VyWz6EW5DHrOujX2iYHAbMRdhdXu6c/6zruAdnmA3HDrFiA0GjgxFn3qUai6ejvi5t5Eru1IYHj
	 gsOyLrTdD4gWitkODB60lTQiYdGyyx/1GjJ1d+HtCgNAfgbabvEQdqqMG7d9M=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Chao Huang <958028483@qq.com>
To: mcgrof@kernel.org,
	petr.pavlu@suse.com,
	da.gomez@kernel.org,
	samitolvanen@google.com,
	atomlin@atomlin.com
Cc: bradley.morgan@linux.dev,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	huangchao@kylinos.cn
Subject: [PATCH v3 0/2] module: report why forced module loading is rejected
Date: Thu, 10 Dec 2026 21:08:52 +0800
X-OQ-MSGID: <20261210130854.848816-1-958028483@qq.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-260323@kernel.org>
References: <sashiko-outbox-260323@kernel.org>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Chao Huang <huangchao@kylinos.cn>

When CONFIG_MODULE_FORCE_LOAD is disabled, forced module loading fails with
-ENOEXEC and no explanation in the kernel log. This series adds a diagnostic
that includes the module name, the supplied reason and the disabled option.

Patch 1 passes load_info alongside the module argument so diagnostics use
info->name. The module argument remains the target for forced-load tainting.
Patch 2 adds the rejection diagnostic using that interface.

Changes in v3:
- Split the series into two patches: pass load_info to try_to_force_load()
  first, then add the forced-load rejection diagnostic.
- Pass load_info alongside the module argument at all call sites and use
  info->name in the helper's diagnostics.
- Carry Bradley Morgan's and Aaron Tomlin's Reviewed-by tags on patch 2.
- Build and test the four core loading cases with
  CONFIG_MODULE_FORCE_LOAD=y/n under vng.

Changes in v2:
- Add "cannot force load" to the error message, as suggested by Aaron
  Tomlin, to explain why CONFIG_MODULE_FORCE_LOAD is relevant.
- Carry Bradley Morgan's Reviewed-by and add Aaron Tomlin's Reviewed-by.
- Rebuild and rerun the four normal/force-flag loading cases under vng.

v1:
- Add a diagnostic to try_to_force_load() when CONFIG_MODULE_FORCE_LOAD
  is disabled, reporting the module name, supplied reason and disabled
  configuration option before returning -ENOEXEC.
- Verify normal load/unload and MODULE_INIT_IGNORE_MODVERSIONS,
  MODULE_INIT_IGNORE_VERMAGIC, and both flags under vng.

Previous versions:
v2:
https://lore.kernel.org/r/tencent_68ADAC1A8AF57B58C6B1DB0829C072638209@qq.com/
v1:
https://lore.kernel.org/r/tencent_192A8A137B6CC69DDBF028C27205824BAC09@qq.com/

Related report:
https://lore.kernel.org/linux-modules/sashiko-outbox-260323@kernel.org/

Testing:
- Built patch 1's main.o and version.o with CONFIG_MODULE_FORCE_LOAD=y/n.
- Built x86_64 bzImage and modules for the complete series with
  CONFIG_MODVERSIONS=y and CONFIG_MODULE_FORCE_LOAD=y/n, without warnings.
- Booted each kernel with:

    vng --run out/arch/x86/boot/bzImage \
        --cpus 2 --memory 2G --disable-microvm --verbose

  Automated probes ran as root via --exec inside the guest.
- Test the following four cases with each configuration:
  1. Normal module loading and unloading.
  2. finit_module() with MODULE_INIT_IGNORE_MODVERSIONS.
  3. finit_module() with MODULE_INIT_IGNORE_VERMAGIC.
  4. finit_module() with both flags.
  Normal loading and unloading succeeded with both configurations. With
  forced loading disabled, the three force-flag cases returned ENOEXEC,
  logged the expected reason and set no forced-load taint. With forced
  loading enabled, they loaded successfully and set the module's F taint
  and the kernel's TAINT_FORCED_MODULE flag.
- Built the kernel and test module with different RANDSTRUCT seeds. Both
  struct module layouts were 0x3c0 bytes, with name at offsets 0x2c0 and
  0x138, respectively. Since the RANDSTRUCT hash is part of vermagic,
  changed only that hash in the test module to reach the modversions check
  with MODULE_INIT_IGNORE_MODVERSIONS. Loading returned ENOEXEC and logged
  the module_layout rejection using the .modinfo name, without an Oops or
  forced-load taint.
- git diff --check and strict checkpatch passed.

Chao Huang (2):
  module: pass load_info to try_to_force_load
  module: report why forced module loading is rejected

 kernel/module/internal.h |  3 ++-
 kernel/module/main.c     | 16 ++++++++++------
 kernel/module/version.c  |  2 +-
 3 files changed, 13 insertions(+), 8 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.25.1

