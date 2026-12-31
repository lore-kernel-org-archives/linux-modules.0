Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798727736;
	b=J6jnbxrhKeQrgZ+jS6PH9aromnOzlyvESKlCXmQz0GnTICaSa7R5t+l2q7+u1h8G8kmA
	 aN8VmkpgkdoIVoSzClMvBuQQwjsUGK2FSW2xxxoYuxYKMPox6cHU9j0SKVosZJFVMN+I6
	 eevBI6/LpQsAhLHURSCnZ9gYV7EopQMiXfzV2OxiCWwfEHASQbn/IMslb0lz5Mjh+Atdz
	 T2850wCwcQgC/nefv1Dg/kt7UIfjXJHzaZ/ZadBTavDIxQAjrAyTiK/hdHuc3av9bc+lD
	 rYUqqsemlLZEUamq2VLI+oo+k5ycgZg6orZEN3TuFVpa/yhgh7E5deAvrXVQYgN4Y0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727736;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=adUxmlwj/hTLINlWxKMcOdV1lo1SeSegv86ZZRL0nMQ=;
	b=4rp+q6KgWKD/j7+sbIioF94DSRCZg3gDpgeOVxZU3m26tnnGr9anCvjNq/To4bMaL7xZ
	 SfYOawugcY8AslMf9NK3KF2uky93LVC4qvR7QgHmTCeu96VwUtnTFsb51q3fftAnjfLyt
	 8fKWH2HeVacCwyZoOoTLqSW3Aikumu3SKX5pJHbO+H2ggL4safqnS7/R/WlWOgaVJer0q
	 R6wh3kTS45QPuybtv6aG0Ya+6vu6f4elOeN+QKPcmhsRJ69o++YQncTEYoUe1qf6HklnR
	 CKq57DGOBCk0lobLitppn4h9kWmLeVmk3JvFVV7R/t5t8Zl54xjLdbI8h5r8ulq4JQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YG3n7tzK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82085606A31F;
	Thu, 31 Dec 2026 14:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YG3n7tzK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08A141F000DA;
	Thu, 31 Dec 2026 14:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798727736;
	bh=adUxmlwj/hTLINlWxKMcOdV1lo1SeSegv86ZZRL0nMQ=;
	h=From:To:Cc:Subject:Date;
	b=YG3n7tzKFq6gKFUh8ksCi4Qc8t13xRqwZR5JCOHFUt4TavpU7bv8nysjcqBFa8N0p
	 2JcSqtbTEL2EhsWHRi5oxLU8XWhfar5Sv3icVKf6f6NVriDjDPZm5hT/YdMbt8t709
	 vHM+AK69ZJRSW55Rs8V13LFxyfaHiOD3+YDrFZDm+2mAiyGN/HnXhz4j5/fhwc2DTR
	 TOBxU/n8DuI1eS+rgv+HEtXhZt+djOAMvgcBex7tQ51gIbY+EUClHKNSC/AJ3sK7bC
	 sX3JBBC6i5cFEVPBwWxpexXlkzvAOOqhe0thewIpCIZXN1LGQ6K1amDLB6kksDozRY
	 Tc/naUvnNiJKg==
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
Subject: [PATCH v2] module: do not BUG on an address lookup that races with the end of init
Date: Thu, 31 Dec 2026 09:35:33 -0500
Message-ID: <20261231143533.2134187-1-sashal@kernel.org>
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

Remove the assertion. A check that returns NULL in its place would
guarantee the callers nothing, since the ranges can be cleared right
after it too. RCU protects the module and its init memory from being
freed, not the ranges.

The lookup has to be of an init address, right when init ends. A stack
dump on x86 makes such a lookup for every word on the stack that may be
a text address, first in __kernel_text_address() and then again to print
the symbol with %pBb. The trace above is from an unmodified kernel. A
test module left the address of its init text on the stack of a thread
that called dump_stack(), and held that thread right after mod_find()
with a kprobe until init had returned. Holding the lookup that %pBb
makes in module_address_lookup() instead fails the same assertion.
Without a kprobe, a kernel with KCSAN hit the BUG in sprint_symbol() on
the init address of a module that another CPU loaded and unloaded in a
loop.

Fixes: 93c2e105f6bc ("module: Optimize __module_address() using a latched RB-tree")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
v2:
- Remove the assertion instead of replacing it with a check that returns
  NULL: Petr Pavlu pointed out that the ranges can be cleared right
  after such a check as well.
- Say in the kernel-doc that the init ranges can go away under RCU.
- The changelog said that the BUG had not been seen without a kprobe,
  and was not clear about where the kprobe held the thread.
v1: https://lore.kernel.org/all/20261227010903.3143006-1-sashal@kernel.org/

Tested on f69035c81d74 in a two CPU guest with KCSAN, 300 loads and
unloads of a test module while a thread calls sprint_symbol() on its init
address. With a 300 us delay after mod_find() for init addresses (test
only), the unpatched kernel hits the BUG during the first load. With this
patch and the same delay all 300 pass, and module_address_lookup() got a
module that no longer had the address 149 times. Without the delay both
kernels pass the 300 cycles here; the unpatched one hit the BUG that way
in an earlier run of 100.

 kernel/module/main.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/kernel/module/main.c b/kernel/module/main.c
index 3fda27a55ab3b..c91162ef4af80 100644
--- a/kernel/module/main.c
+++ b/kernel/module/main.c
@@ -3961,7 +3961,10 @@ bool is_module_address(unsigned long addr)
  * @addr: the address.
  *
  * Must be called within RCU read section or module mutex held so that
- * module doesn't get freed during this.
+ * module doesn't get freed during this. RCU alone does not keep the init
+ * ranges of the module in place: do_init_module() clears them without
+ * waiting for readers, so an init address can be outside of the module
+ * returned for it.
  */
 struct module *__module_address(unsigned long addr)
 {
@@ -3979,11 +3982,8 @@ struct module *__module_address(unsigned long addr)
 
 lookup:
 	mod = mod_find(addr, &mod_tree);
-	if (mod) {
-		BUG_ON(!within_module(addr, mod));
-		if (mod->state == MODULE_STATE_UNFORMED)
-			mod = NULL;
-	}
+	if (mod && mod->state == MODULE_STATE_UNFORMED)
+		mod = NULL;
 	return mod;
 }
 

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

