Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908153;
	b=XZp4JM18YmcQCnYaSZisUi/4tmL0oR+CF7o2pfxIooP/DdmMUApf8Yoaf1+JqS/a9QoK
	 5zSnbY7jDO+fWbvYVOfz1ac8MMtM3mOHzDO7nowWipe2pBTCAm4CU/CFV2yz8PoO5Bohf
	 xPZZh6xnpAN7NPzc2Pv71/Yi5ohxT+hHsbr36WwxHOvJ2n0AHPKm/lsKPpHq0kM7IIEtb
	 1gf4oHqAhFs6sytrQvW7MESZP7taokYl0CBfH+xJH7a6wmO3TMeIhj+VE66tejOpg9sIm
	 5Bb3CLAUs/OWW3n5BdaNNc5n3kVSXGKHXDssqvjzG0qR3cesi/yqCRVdl0JLcmcxkzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908153;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/j+okrGLyEIGUnZPSRKlTzikrQ4tAEKaXAsUstlYZWo=;
	b=egrxOM3NP8D3JL7+nERHoKE2JCPktDPXDweg39yDTONHVOgEOgNtSWmRFn9Izh83Ozd8
	 xZvDtPM8MNlIEbD6P402CgwRsAdftBiF6nSDxz2VCQJD51rztaZl4T4PA2LYYOPaFUUAE
	 6TPKl/qpp1EezBNZXWqIw9iqGqf9ki//0Gvt4PckRMBZIOi1o0yR15mJB0M+VmS3DJ1zX
	 xW0XYYRXKoXpwGEubhsbTl992YuxVa6sZGAIvslqmezr2wN7k17EtckXPdfXzqS/fy5pj
	 44UeeHldvy8TiFXj39kudFuAnEI1A+5N3c/F7Z7SW7tg9HLYTmnqxBRGx8hSmDV+4nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=OI3LdLGb;
	arc=none smtp.remote-ip=203.205.221.153
Received: from out203-205-221-153.mail.qq.com (out203-205-221-153.mail.qq.com [203.205.221.153])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE8F606A330;
	Thu, 10 Dec 2026 13:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CE8F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=OI3LdLGb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796908144; bh=/j+okrGLyEIGUnZPSRKlTzikrQ4tAEKaXAsUstlYZWo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OI3LdLGbMchJJ64M4K1Q4Fa2AvNDhU+tbgJWCmnu0kFScXfH4IeBp13A/4uaHmGfJ
	 avwHTqnNGAfb2MqYeDzB8ApiseeqIxOZlSUv8O6NPdvey5Z9ancESu0cbyDgkVEVUo
	 1DNeVqU8vCUt+6MImDYJjEAknD7ZU4bvv+0moOcY=
Received: from localhost.localdomain ([116.128.244.169])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 239A785F; Thu, 10 Dec 2026 21:08:57 +0800
X-QQ-mid: xmsmtpt1796908139tdxff195d
Message-ID: <tencent_C95831172BF4708FAFB5B15064E46605DB0A@qq.com>
X-QQ-XMAILINFO: OIJV+wUmQOUAjDzCB8F0Um7NImQWeJvamCFlBfeXgEvhSiunz0z7AClFlzoJHQ
	 rZiL5w49nbdYf7OeForGLbTye8nKS5ujAQx3j6gSRLWcAfAtU1CzmOnBnl1cD6fKplcAviV6tQ7u
	 PS0H7nDTBvNavsrotBAWWSEIMVR7Npa/9EVkFhsoO70hlOyKBZek8dlPDlCHdqit6NGdssvti4sU
	 YE7if1dpc26U7OzHLqtz34ahEJ1mq3pJaDABcmfWZWAnxYpHcVnen1rfiTD1uENQoZUIVuhKnf41
	 9EbiDLFAfu1rIimITBZOdM1NFrzj5htrB3trR5rDFd0Qj87GMwV2AwWlDcLyi4pgvJtjr825DeBv
	 48aZyZ3NG10fvC7Ca1fSN9yc7KVTadTBqJE8/VR5KYAEvUJFAHl+NiJ2ishlyI5JqMp9Zt95ACjo
	 QEWFSS7R0qNm6XMuISPrp/MVq9yeUtpfgwuJ/r0ydwhgUlh2nX+wt6ZMzeBd2YWhcmBGGqrbrV+g
	 dOLEo2RDArdyCt/z8egtbL5s6PXjI8X3BcsQ8qKJYaK2dbKW/2TvTpOT1/c9qaAFBm/cUrfXMUG3
	 +ktdkhQrYDnkCLE+P1kBujDElyXvj3NT638mJVjs9OFogz0KN3pfQmwhTUzwSll4quKVK7CgtS2L
	 3LsDAjSglJPhF6COD+n8ZJ3KTdjUKVbYemEJjhfYB/oruDM0Pco904VJmUfR3rsGGdQJ/mTlrX3x
	 1SJkmmFwJlJB7Nsd+iNHXuvwrS+nm44dTwKHWDL8v9rX6mAdeCzgvGWkXat2+9CRoUgLRzpQTvgC
	 opKOYWJfayTFkF8cIDDH+xO0KQMcRABAHz8dal1I8GyfS2q/34KiqRD+fyy0JMhEYh0DZnnzsDhb
	 YNfrniJWfK864TZhWGMFG12pYtBUe3nhwArahZdNgbjgLsFB8DQ0eyodPnJGxKvbB9vxe+75TwSY
	 +b1LKI1x/mVYkQOVRFBbGzPGEW0fz2x0rTn9Fh/jJzHnbAlMTRanz4uH1hMsxepQwVk1QDgK/krD
	 TJUSfhYgCf6QqCw8/H5vsiQJh3SlwtBnqwVTKPy+QlLrna0R70FQsSFh7Zf1QJqx6i/Ms557Zi8P
	 riuOg0OFkS+UIK77w=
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
Subject: [PATCH v3 1/2] module: pass load_info to try_to_force_load
Date: Thu, 10 Dec 2026 21:08:53 +0800
X-OQ-MSGID: <20261210130854.848816-2-958028483@qq.com>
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

try_to_force_load() can be called while checking module_layout, before
the module's struct module layout has been validated. Reading mod->name
at that point may use an incorrect field offset when the module was built
with a different randomized layout.

Pass struct load_info to try_to_force_load() and use info->name in the
forced-load warning. Update the callers to pass the loading context
through to the helper while preserving the existing taint handling.

Link: https://lore.kernel.org/linux-modules/sashiko-outbox-260323@kernel.org/
Signed-off-by: Chao Huang <huangchao@kylinos.cn>
---
 kernel/module/internal.h |  3 ++-
 kernel/module/main.c     | 14 ++++++++------
 kernel/module/version.c  |  2 +-
 3 files changed, 11 insertions(+), 8 deletions(-)

diff --git a/kernel/module/internal.h b/kernel/module/internal.h
index 061161cc79d9..3a584785e124 100644
--- a/kernel/module/internal.h
+++ b/kernel/module/internal.h
@@ -118,7 +118,8 @@ struct module_use {
 };
 
 int mod_verify_sig(const void *mod, struct load_info *info);
-int try_to_force_load(struct module *mod, const char *reason);
+int try_to_force_load(struct module *mod, const struct load_info *info,
+		      const char *reason);
 bool find_symbol(struct find_symbol_arg *fsa);
 struct module *find_module_all(const char *name, size_t len, bool even_unformed);
 int cmp_name(const void *name, const void *sym);
diff --git a/kernel/module/main.c b/kernel/module/main.c
index 34e0204ea37c..039c2cb481d3 100644
--- a/kernel/module/main.c
+++ b/kernel/module/main.c
@@ -1116,11 +1116,12 @@ const size_t modinfo_attrs_count = ARRAY_SIZE(modinfo_attrs);
 
 static const char vermagic[] = VERMAGIC_STRING;
 
-int try_to_force_load(struct module *mod, const char *reason)
+int try_to_force_load(struct module *mod, const struct load_info *info,
+		      const char *reason)
 {
 #ifdef CONFIG_MODULE_FORCE_LOAD
 	if (!test_taint(TAINT_FORCED_MODULE))
-		pr_warn("%s: %s: kernel tainted.\n", mod->name, reason);
+		pr_warn("%s: %s: kernel tainted.\n", info->name, reason);
 	add_taint_module(mod, TAINT_FORCED_MODULE, LOCKDEP_NOW_UNRELIABLE);
 	return 0;
 #else
@@ -2663,7 +2664,7 @@ static int check_modinfo(struct module *mod, struct load_info *info, int flags)
 
 	/* This is allowed: modprobe --force will invalidate it. */
 	if (!modmagic) {
-		err = try_to_force_load(mod, "bad vermagic");
+		err = try_to_force_load(mod, info, "bad vermagic");
 		if (err)
 			return err;
 	} else if (!same_magic(modmagic, vermagic, info->index.vers)) {
@@ -2901,7 +2902,8 @@ static int move_module(struct module *mod, struct load_info *info)
 	return ret;
 }
 
-static int check_export_symbol_sections(struct module *mod)
+static int check_export_symbol_sections(struct module *mod,
+					const struct load_info *info)
 {
 	if (mod->num_syms && !mod->flagstab) {
 		pr_err("%s: no flags for exported symbols\n", mod->name);
@@ -2909,7 +2911,7 @@ static int check_export_symbol_sections(struct module *mod)
 	}
 #ifdef CONFIG_MODVERSIONS
 	if (mod->num_syms && !mod->crcs) {
-		return try_to_force_load(mod,
+		return try_to_force_load(mod, info,
 					 "no versions for exported symbols");
 	}
 #endif
@@ -3528,7 +3530,7 @@ static int load_module(struct load_info *info, const char __user *uargs,
 	if (err)
 		goto free_unload;
 
-	err = check_export_symbol_sections(mod);
+	err = check_export_symbol_sections(mod, info);
 	if (err)
 		goto free_unload;
 
diff --git a/kernel/module/version.c b/kernel/module/version.c
index 2beefeba82d9..be74afe2af51 100644
--- a/kernel/module/version.c
+++ b/kernel/module/version.c
@@ -43,7 +43,7 @@ int check_version(const struct load_info *info,
 
 	/* No versions at all?  modprobe --force does this. */
 	if (versindex == 0)
-		return try_to_force_load(mod, symname) == 0;
+		return try_to_force_load(mod, info, symname) == 0;
 
 	versions = (void *)sechdrs[versindex].sh_addr;
 	num_versions = sechdrs[versindex].sh_size
-- 
2.25.1

