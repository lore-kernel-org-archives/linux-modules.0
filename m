Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798333746;
	b=sCx+Qt70W9xXgPLSR6gcnDuhS3boNsH8LJEtLUifjNY8y1N+8OT06pcbIHlaZa5GhH02
	 ENiT9M6kjUjxlNGL8GL1ewilZ6GBeHTHmEZ1NWwXH9Ng1wrZzqYu1rbzrl8juQOrZBV7x
	 ke+2o6QQ2yWPUQMYpok3BfN5/ZpgZXshUmGSFPl3UVB6ZQ5ySKPowVRm74JthiR5d3bab
	 Xo1dPN8LTPrmtHqe/uhoRQOb0aQgFoRAXmHKg6mexN6MrWIsUV1GxKBUbIMH2jkdyx6Y1
	 L+3o0gHF8AL4Xro25+AszH8pTVmtPsVb6QeJWLDJQUYy7aHUfMV+S4rYfpjv+gS0agg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798333746;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jxH0ko3Dn3PdCOYFAFCArCHYUtJtYV+4kwZseKaBdbM=;
	b=WhjklsQSbJhILJPDyPU0RJj/+KyG9FPp/GPvPZRaehuq5Xfds/96J5d6WBezPw7i7maS
	 sF5/2MgXeO2RmEBMG1FVeD3uWPxD2P/G0ALVrs1tjs/lSqct6RSjM5ZCd9+wGRYOffae9
	 MM0A7TOCx69gCJf4dckMhRL2kQvGnLr75QaNLHtRFYug5pYh2JuEQc4NNljpXmXU/zayA
	 MgFuXrATnUEifTZ9D5K5kMLv4WcMW3gXHfmjIIqD8G9b6Y5E39DzglX1x3Cb/jgUMZ8Vl
	 T9Yzjp+1VhOax77u9uFld0aNHbcq7WZk/WEpFka6ThEoRN4jX9FlR1h+SRm9VhMJ/zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxbsYNmk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87FA2606A31A;
	Sun, 27 Dec 2026 01:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxbsYNmk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DFA31F000D9;
	Sun, 27 Dec 2026 01:09:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798333746;
	bh=jxH0ko3Dn3PdCOYFAFCArCHYUtJtYV+4kwZseKaBdbM=;
	h=From:To:Cc:Subject:Date;
	b=QxbsYNmkNr8zMv+U8MAr/gp01xPc0VradIuHt7i/yas4MlIMc+FgbBYO8xcmfhWNA
	 wJ6Zk1Md5yKSb7lzX4GZfFa4D2ecfzmPns+IvG5Qd2PSaL0e7WhUQ/FJEzaSsCeSIr
	 CaiqreCyIl2q2v0fKGBw3yxcMhwV1Jqizw3hK9zwQGOwH9b9C/DoDaOBDWnCLWepRp
	 0Tzos4+P3yUTc10n6oquZbGBHzu3hgGyqd/AKcLvxRc1gp0RBndubphdrtK73XWLnE
	 JTn90dwMQwsaQt1hejhwKkMtTHTRzxnyEWd3BBou9bJmTzCJxeI0j5nFjwovGEBHAb
	 954mQztRVY7Xw==
From: Sasha Levin <sashal@kernel.org>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>
Cc: Aaron Tomlin <atomlin@atomlin.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Rusty Russell <rusty@rustcorp.com.au>,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] module: do not BUG on an address lookup that races with the end of init
Date: Sat, 26 Dec 2026 20:09:03 -0500
Message-ID: <20261227010903.3143006-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

__module_address() finds a module in the address tree and then asserts
that the address is within the module. When the init function of a
module returns, do_init_module() takes its init ranges out of the tree
and clears them. It does not wait for lookups that are under way, so one
that found the module by an init address a moment before fails the
assertion:

  kernel BUG at kernel/module/main.c:3966!
  RIP: 0010:__module_address+0x81/0xa0
  Call Trace:
   __module_text_address+0x9/0x40
   is_module_text_address+0xa/0x20
   kernel_text_address+0x2a/0x70
   __kernel_text_address+0x9/0x30
   __show_trace_log_lvl+0x1a4/0x290
   dump_stack_lvl+0x49/0x70

Return NULL instead. The address is in no module anymore.

The lookup has to be of an init address, right when init ends. A stack
dump on x86 makes such a lookup for every word on the stack that may be
a text address, first in __kernel_text_address() and then again to print
the symbol with %pB. The trace above is from an unmodified kernel. A
test module left the address of its init text on the stack of a thread
that called dump_stack(), and held that thread between the two steps
with a kprobe until init had returned. Holding the lookup that %pB makes
in module_address_lookup() instead fails the same assertion. The BUG
has not been seen without a kprobe that holds the lookup.

Fixes: 93c2e105f6bc ("module: Optimize __module_address() using a latched RB-tree")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/module/main.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/kernel/module/main.c b/kernel/module/main.c
index 296a3c57adf60..b19a67f33a844 100644
--- a/kernel/module/main.c
+++ b/kernel/module/main.c
@@ -3963,8 +3963,14 @@ struct module *__module_address(unsigned long addr)
 lookup:
 	mod = mod_find(addr, &mod_tree);
 	if (mod) {
-		BUG_ON(!within_module(addr, mod));
-		if (mod->state == MODULE_STATE_UNFORMED)
+		/*
+		 * do_init_module() takes the init ranges of a module out of
+		 * the tree and clears them right away. It does not wait for
+		 * a lookup that already found the module by one of them, and
+		 * for that one the address is in no module anymore.
+		 */
+		if (!within_module(addr, mod) ||
+		    mod->state == MODULE_STATE_UNFORMED)
 			mod = NULL;
 	}
 	return mod;
-- 
2.53.0

