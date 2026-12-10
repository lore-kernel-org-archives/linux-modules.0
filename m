Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908156;
	b=VmGv+z0bbNvxjapB+1stgPenkGmL6TCfnpadC7zTzXBPf6koZVx5e6mH6chd1sb0wjf2
	 ALtVqqr9eefhdbMRPFBmJd4H7Eiuhklji1UKlEbWZNXioAQT2bT90G/5Jvi3ihA/UsAfS
	 AdPzQ93jwf1uH9Df59Z8emGjmZnciGBGMhOedikH7Ek89gqnRps0+A1VUzZtwEquIP8JJ
	 /9c2HiMWvp4ICd1lvhY7O56aMu/PwxYCNnLzLxKrf5wAu2LiIKv9i5HV15Cm9lMOvvBDP
	 Q0gH24s45UarFTpmoy/U0CBMVxQ1OyS2oloq/fHpjHAy9CLMtTp/agipro3XHLiFPzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908156;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I96FuR1jRM0tk93Tl/DdN6swSQKZ7DAfyFnEQBdnRe0=;
	b=5PoSRFBRpfcXWJXDOhzBPgCxXky4+fbmLqm8QhEA3aC8+wyGtuTWlsWNq6ZsOEoiU8ph
	 7z9352SkGBmcyIM/6/Qq4PxCGMOJy44y5myvz3ltxxaU6lGv6cbGCIxaVkx27KctVnCuo
	 ZeMWLiPCTH2i1AUhg8qnhlf14uM+QF/md3xWGAojkNCV2x8sQBeQJoRHA1WlQc4K8NQCL
	 M1wtz03WYsILAJBMwmj/xGCziZeU/SL7erxssyOsMzI7RubD4FFNlocAR4nLDzM1grn+6
	 gwZSKVCS6LwZ8256vzwPd1uusEgWzuQKV9hiZlr3X9Q8QriPeK/VBe/9AV/JtNt7v/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="Luic0k/U";
	arc=none smtp.remote-ip=203.205.221.149
Received: from out203-205-221-149.mail.qq.com (out203-205-221-149.mail.qq.com [203.205.221.149])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F03C606A31A;
	Thu, 10 Dec 2026 13:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F03C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Luic0k/U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796908146; bh=I96FuR1jRM0tk93Tl/DdN6swSQKZ7DAfyFnEQBdnRe0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Luic0k/Usgtfku4HVp4wbKr9/9/esuAhGXukIdy95g5zje79YT5kgIiDRzvXgBGbS
	 SGQGX5BfBHwcsuu1qoEjOX/ed2WnDSt8FKhIPvUsr1dwpso1eUVfiyvktmUWKhbY1e
	 50gjA9IGGqrTje9/hUEyPt1dPvBmrEIcumomOeg4=
Received: from localhost.localdomain ([116.128.244.169])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 239A785F; Thu, 10 Dec 2026 21:08:57 +0800
X-QQ-mid: xmsmtpt1796908143tue4h4k8i
Message-ID: <tencent_01B44153E8E79606175985160FF7608C2F0A@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnLDOYjhDqxkxhe+ZoMv6tFN3kySyPJ5f/Zerc4RyKvcU35/q4/1n
	 VRcP2c/DgGio2t3Td3LxUap5gVi8xy8+GuhLIy7LiDRNTCyKlg6m8hT5ID8T4UWMsgCdeUzL6q9G
	 Lh77OZVDoKh3jnsDJDKAu0bv+o0Zm37FPm4K7VVdPbnhSLiDZ0oRpaaENKUymIIxygpHeqFaQDnQ
	 8Ws9biYlvopZCCnKoCy+CJ8H76j9aUXOe+E+bZN9bHyGEZ2sdoFxMjqBZjEXieFudnyUaN/c8Rpd
	 oN4zqvQrIidSqQ/d/sNQK23r5bU8m9B21lP5cxW2QHo+REh+VtuIMRgbAY1apPWiHBm6Oe6awKAp
	 z+adwsuwNc3IsZCNLbWLY+j3hLLsTY5x5i1H6u+NFf8zZIq4HNab/oJ6B8dpLXoc3EZNlL08X5d9
	 fX+asAVW/EWk0mAczMqsVk6dhV33syPGsIWRBvY0JkgKRaFMn4zMlQTO+7bC1TO3XkuXK8QIrfsV
	 l0+IjnyHwkk6dkMbl9I1G0BqYZz5wfms01n+h5512Aka9bvH1DYumGK7s8SoYs1yVz9UkrBCb1/o
	 Q1N3KXceUMOdmucP1NJrJsSykHgvdIyfGBW+acCgRcZ5RK0XhmQaLTCT6RQZMu6JDmsQLAUKUqKx
	 x2jpHYw9gdPIS1SSZ4Nd2IfF5buHZuFZRciIEA2UeiYwyKrs0BfQgrAgOh52xJq8qgmH7Gr7bMxQ
	 9gKoXiE3vvmdeDP4BPPJecNvBBZBOX/iRDx+w+OxOAgrIIME3HGJhTanKEg5FEZ96pWnANR4Ut++
	 hfZVsKlji21zOWzqZD8ejy/CfseMqoPe4Hy3HTWpdz5D+6zOY6lJ4gdKx0aiSIIIMjEo65pBHzXw
	 K6g+ZhBJhCo0y1IIsIkKjDHdB1Mi7PbE4J57KitHP/UfnlJQzQU3aM8wdYrLAiNhNnywoc8haLQg
	 eiumJLnSYz14ord/86UoZfjqZPeCAbTe12xKCbw+edBpY10pMVtWyVQviVFQIvGOPKnkRq/ExM4+
	 GdjZHx5oFGc1BGIhP6ALPMelbHp2fdJDc27RUGSqkx7mgf/39cafK++HW54i73ZygUCGHPIQ==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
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
Subject: [PATCH v3 2/2] module: report why forced module loading is rejected
Date: Thu, 10 Dec 2026 21:08:54 +0800
X-OQ-MSGID: <20261210130854.848816-3-958028483@qq.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210130854.848816-1-958028483@qq.com>
References: <sashiko-outbox-260323@kernel.org>
 <20261210130854.848816-1-958028483@qq.com>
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

When CONFIG_MODULE_FORCE_LOAD is disabled, try_to_force_load() returns
-ENOEXEC without logging why the module was rejected. For example, with
CONFIG_MODVERSIONS enabled, finit_module() with
MODULE_INIT_IGNORE_MODVERSIONS suppresses the version sections and causes
the module_layout version check to take this path. Users only see
"Invalid module format" from insmod, without a diagnostic in the kernel
log explaining the failure.

Log the module name and the supplied reason, and state that
CONFIG_MODULE_FORCE_LOAD is not enabled before returning -ENOEXEC. This
also diagnoses the missing vermagic and exported-symbol version paths
that use the same helper.

Fixes: 826e4506a0ac ("Make forced module loading optional")
Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
Reviewed-by: Aaron Tomlin <atomlin@atomlin.com>
Signed-off-by: Chao Huang <huangchao@kylinos.cn>
---
 kernel/module/main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/module/main.c b/kernel/module/main.c
index 039c2cb481d3..69d16b43c0e8 100644
--- a/kernel/module/main.c
+++ b/kernel/module/main.c
@@ -1125,6 +1125,8 @@ int try_to_force_load(struct module *mod, const struct load_info *info,
 	add_taint_module(mod, TAINT_FORCED_MODULE, LOCKDEP_NOW_UNRELIABLE);
 	return 0;
 #else
+	pr_err("%s: %s: cannot force load: CONFIG_MODULE_FORCE_LOAD is not enabled\n",
+	       info->name, reason);
 	return -ENOEXEC;
 #endif
 }
-- 
2.25.1

