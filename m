Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884017;
	b=xD8p2SuNt9TEujzPdm6oh+8QqaISVVr5M3EETbG98JeD1GXJra6YXum/3jc9lDp3xgKH
	 M4YvYQCnuvmmMYKfJc5Us6da7HRikgTh6fq1Eu1/VnHweGr5TSuhaBRu7iYhCk72m7lzd
	 cAV7aESc4NtgLC/C69GTMxZnhvVkplFEfjbpkpZN5R5HVkmkG3uR5oVhGUlVj8xaAWzem
	 jdyGar6AqcOoagMJo/TJPnniNRxQryJ8GDZpV/4P0xmOBmCbgQPDQdeNatMzH4PrYdax/
	 IG9HifxX0AJGRmYkYX7E2B1koiZm294IdL1couXbA3+iWodtDV+8DG+GtoyYN0CPf0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884017;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EH/V0vtwVZwscsP5EVTev9eKalNVSKQE4K36dZtvw44=;
	b=rVog03hw+7oQv0wPXWxcqHx9q753vxvi84oqz/5nZrFKWo8gDZlQb8npIYx6sbcELoAz
	 cdaAtlT6YMjfuEnJdkZtNZFSOC8FlJwIalBPAX4qlP82xxSjCW2nAjRZDZLGhjBdoo58I
	 yC1kewEB22vaiDz7rZ8Ye0H0fkaK15NwX7OCCETIE9GS0Zxi1IL2UOvDnLAOx+ShMB1Mq
	 pkWkR/3SFmrofW7rU5gJts/LVrTFOrnbesFqbd2MFUIKz0fSs2q0F0LmkM8WuM1AEwtLR
	 yBSYKwpwJyxYTwHkVIpktdJfBDUxvKLL+wETI2U2mqmQ2jQUxqqYio+z2BJFlIKDzlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=pz1Q3Aur;
	arc=none smtp.remote-ip=162.62.58.211
Received: from out162-62-58-211.mail.qq.com (out162-62-58-211.mail.qq.com [162.62.58.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C846606A31D;
	Thu, 10 Dec 2026 06:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C846606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=pz1Q3Aur
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796884004; bh=EH/V0vtwVZwscsP5EVTev9eKalNVSKQE4K36dZtvw44=;
	h=From:To:Cc:Subject:Date;
	b=pz1Q3AurAyBP2QhlVJlfD/f+LysClF+l4w8FmkrAGja74IgOkN+wr0vaC/sHsXH6b
	 V7W+fluOLtaR5BHnHhb/EL0LhnF1Pq/iMD30TzsVNzSGfg6w/wOJkKVN9zOfVGa6Z7
	 UJdt2C9tdrqWse3JECpt8JYK0Dr7EqabtbEHEX+g=
Received: from localhost.localdomain ([116.128.244.169])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 6AA2EC45; Thu, 10 Dec 2026 14:26:42 +0800
X-QQ-mid: xmsmtpt1796884002tezxpox9e
Message-ID: <tencent_68ADAC1A8AF57B58C6B1DB0829C072638209@qq.com>
X-QQ-XMAILINFO: Nvb7z5mI5731pbMBkZSxZIQfnUNSehE24b9bKDUYSVFAObUYYy3GbKcbl2q9wt
	 ArVClFqO4tS0OU06+SVTFMORTsqHDMeV+bI7V2ipx0M4i4HI/3ddFTao0NeuQxNWZ3AdcmnwB4zA
	 5GioQfeX4WJRcZH3cLJ4Gk2da8b08lHxNyCjqy1JcNz+r9xeoDum1t1MZiRDXQnEoBlq4DbIOLm+
	 faRnnEOcfAWUkaHh3KBT/6fyowoDRgisRTelZ3Gg9/sGj4WHpLKVjEZocqp9977w7fV3Ya6N/GFr
	 FIAge3VBLaNmwHs8T5CRnGSXJJ2UluFX0dKJN43J7DEcbAPdeMjbqjFRYjihg+lEbShiHim7VFs9
	 Hv4xxlG9awwsK9CIQZz5QF2ajGjojhLkFFFRzjDV9kq2xlYpB4sUEb1H+kr/1/9+9sawtB1PpZIm
	 LqcKr+UVYSMrfbMgdp5Yw7c/ZtnKnkTMbBil2qM/z+wtF78cMTuBDzZVTHMtEdILNIckgriqJE+r
	 ziv77Z4n9/jXlcoDK5ap1ApoK0I3mjDK8YSI6F94m9RSHnBjHmsSm4UlHhonNsT3wlSv3881z9wd
	 +xSCCw74rFA8P/GL6HRs3abgGJq+3JlV+VDk4MaeUonVyLxnNDW+Zq+6I6qjwd4BWpo4ikxyRUZA
	 P7xwlGnIHNU2HHnmwArK1IBXVqAvEIq8Z8m4sPxpi8OXyqfjkOSIGChp8YFbH4ZN4FCg52/QsjoR
	 RZYSUCiImoONDhmjYitgRMxhBEQHHiA3NhEfXj1be8yAM77pWFR301rrgLiHEQFFvFEgMa6umGya
	 ffaCjjDIfw7k+wNZp6DYw3n8sCSpuh24KrPpgtEsYnKDwiF4gab1yx5FY/zM90Q7vmWlK++AWa7Z
	 P/ZbbyiosR5gBvQp+EuLc6JOHE8vS3xRwMvYTI7NguOOGoL46jaEPUfMMQBkRr2jCPcFUwrVc8mS
	 /oHOqpulXLNBzp7RrusL+v1SC7oLiMQg+kysM48Z/003y52reI6NaACOjjibRSlHt0an0AGVQlJM
	 /c1xkg1m2PPLrt/iLuTrE5+0W3fsX5e3CMKSftvXAPUnAKff1BFrgUP3EkYzHhNYgd7YWMCiS080
	 YifzhpwyPoxcC+UM0=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Chao Huang <958028483@qq.com>
To: atomlin@atomlin.com,
	mcgrof@kernel.org,
	petr.pavlu@suse.com,
	da.gomez@kernel.org,
	samitolvanen@google.com
Cc: bradley.morgan@linux.dev,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	huangchao@kylinos.cn
Subject: [PATCH v2] module: report why forced module loading is rejected
Date: Thu, 10 Dec 2026 14:26:07 +0800
X-OQ-MSGID: <20261210062607.231447-1-958028483@qq.com>
X-Mailer: git-send-email 2.25.1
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
Changes in v2:
- Add "cannot force load" to the error message, as suggested by Aaron
  Tomlin, to explain why CONFIG_MODULE_FORCE_LOAD is relevant.
- Carry Bradley Morgan's Reviewed-by and add Aaron Tomlin's Reviewed-by.
- Rebuild and rerun all four module loading cases under vng; all passed.
- Link to v1: https://lore.kernel.org/r/tencent_192A8A137B6CC69DDBF028C27205824BAC09@qq.com

Testing: built the x86_64 bzImage and a matching test module with
CONFIG_MODVERSIONS=y and CONFIG_MODULE_FORCE_LOAD disabled, then ran:

  vng --run out/arch/x86/boot/bzImage --cpus 2 --memory 2G \
      --disable-microvm --verbose

Normal loading and unloading succeeded. finit_module() with
MODULE_INIT_IGNORE_MODVERSIONS, MODULE_INIT_IGNORE_VERMAGIC, or both
failed with ENOEXEC and logged the updated diagnostic. All four cases
passed; rejected loads did not leave the module loaded or set
TAINT_FORCED_MODULE. Strict checkpatch passed.

 kernel/module/main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/module/main.c b/kernel/module/main.c
index 34e0204ea37c..b24fdc4fe14b 100644
--- a/kernel/module/main.c
+++ b/kernel/module/main.c
@@ -1124,6 +1124,8 @@ int try_to_force_load(struct module *mod, const char *reason)
 	add_taint_module(mod, TAINT_FORCED_MODULE, LOCKDEP_NOW_UNRELIABLE);
 	return 0;
 #else
+	pr_err("%s: %s: cannot force load: CONFIG_MODULE_FORCE_LOAD is not enabled\n",
+	       mod->name, reason);
 	return -ENOEXEC;
 #endif
 }

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.25.1

