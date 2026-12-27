Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798351180;
	b=H86kUjI+mC/pOrGaMnEzrEgsFpjAtHnkMl2rmt4xqG1kP9+N4FsRBRofvh27K2XSgGBs
	 KVERBm++nYrG6h+PJ5gyJGRTxqjNV3QjylKIl4HdjoGbr7WAZqPtBk6GUjyTpJXdtlE2O
	 qcoB3N9/jlC0EZtX0e0Dw/xOQGXeKVhwxtkFLEWER+78TVu9Hgj5KI9uwm90ibDEB0TuI
	 EgT21ALEADgrBxrV2bfx7MrhR2UYDDT6eZLhOhLLEmGi1lKwypve43JIblDzkD2USYp06
	 FbuCJL4I8TAvKwEMiF52kh+RVBt2C1l9ntW5Mt2V9vc4V4oC370FruoFxmV/F+qNRxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351180;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=L6Mw7jMe5YZ1m17tYvuZ8/UfNlVXbBcw+F5qdoPpp/w=;
	b=NyTjPqOSTAU+sTTkHecWomFEU7toHe3fq0zPhPwnZIBjkWu+6MUMNfeb4Pck4mghbsg+
	 uxJ7oFUXT0x7NONKtLV7E2/ow7i6He04soABODL+sGqV7YaWac4TgcRk73VpfBEc38lYR
	 492HNYx4fIafxx0+SLmEW4mmeEgl+RnU+VWbjUHIhzkpV8mc/xwJLeCAVWSabgtIFt2LC
	 DGiU6UG8xGxJRcg9wrMMnJa9+icbdI5Kb7Fn3ZfwYI9cubQa0ww5UvrF9KVvKtzjOC3N4
	 MjcCgud1TrcY/hcHajgy00l+t9U1Bjou0s2zzkpYx8Dp10r82uzRhSWYIkjfsLc3AFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WR6PSmBG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F4E606A31A;
	Sun, 27 Dec 2026 05:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WR6PSmBG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798351180;
	b=S9NSPLI1Vw9rlpvVrwMuVjX0fiQd/0rmz93ephqee3Hsq3s0rBBZ56WFIvG/67XJKzB6
	 72/Pf3TI4WRCiQuanvarhMB80ML0tATZXNm+jWq7ZkWFvgu3vldI8Zw1fEkhl2vyI4HPr
	 lE+02aoYeVhlbGUu33A4fw7YafTuc9k9Xfy7ZKWsKrR7ux/ny5p2010GATSGN7LKOUTNz
	 cj2KwgunfG1B8eYVPi71ESdnD3GDBQ7c4vg4ONhSgK6twZ9LsSJq7o8FN3MMhIQ6HOdYL
	 UISB78at59lVUvalqNoWAMg92dDORb7brf6k96FZ1oe+4NTu9Kie9mbFa5+2CZ5Ca1Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798351180;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=L6Mw7jMe5YZ1m17tYvuZ8/UfNlVXbBcw+F5qdoPpp/w=;
	b=xXsvkbru8AiMlpaIMHFtN55UmzZB7UP1U5ysyLut8yR6O7RTpkDlIVB+Nyjb9VlZZ5Y8
	 VGx4Oj2Q9VwmxnzCPD2ZyBig+XAC3BzDpEiTADkw1jRot4sRXGn8XhVALINJP8XfUdYti
	 1neVg0eBcQx3C8tg5HODDOQamZV7M6nE3KpQ1nYUY3X5rp0KSqqXtB/DVzfyH6qWfCxlW
	 /txOf2gz1jzZ4KRD/57k/emp+bD4Gf+FqX6P4ZQewCr9W0IbqRShJk40fySgz01+/ODzX
	 4bAlGg8GRmEwC/h4Z9Sbau4aubjuRfHQjIlextHKcPys2mnRY8bLM7yR47mvLOjjrVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C95BB1F000D9;
	Sun, 27 Dec 2026 05:59:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798351180;
	bh=L6Mw7jMe5YZ1m17tYvuZ8/UfNlVXbBcw+F5qdoPpp/w=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=WR6PSmBGT07MffwXAfiUmj+M9F5Aln6BwEIcnp+EfM87t7IaNSCGp4MlfqBPI+1zD
	 bPD8Gq6d1Vpo0Encnow9SIiGnGpEOWIQ1LcWZ/Rh+Cy7ZIlJElCqC0hkTmYzcWlpGu
	 VUzGa6vwRaqgh0CUq2obTPwMtnjMcl//2G6hWV8HGAYx8nInxqTWoqCya2q+S4GcOQ
	 kCkN0gD/pi5GD04SHXl+ilYl3XbZlMH4dlpR2p9vLJUKwzVVRarcZn+8dEeKoZcPI1
	 VlgKu5CxdgfknFZW9hrqv1DNrUTu/bZLIkSKl+WqpGxmE2mHNXVoTE/7kZdM7pHRzZ
	 54/uxjVu9jYew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2815D57FC5;
	Sun, 27 Dec 2026 05:59:39 +0000 (UTC)
From: Dmitry Bakhmatov via B4 Relay <devnull+desmitry.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 10:59:38 +0500
Subject: [PATCH] module: load codetags before parsing parameters
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-module-codetag-params-v1-1-f1d036a153fc@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAxA0auQrm0CjULwKsZF6VQoEYZMwZgQ7
 u6oy7f4fwfXZOpwLXZI+jK3OGdUpwJk4LlXtJANVFJdETU4xbA9FSUGXbnHhRNPjmeuqb00FEQ
 6yO2S9GHv3/d2/9u3blRZvzM4jg+QuGPdeQAAAA==
X-Change-ID: 20261227-module-codetag-params-4a629572dccb
To: Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
 Aaron Tomlin <atomlin@atomlin.com>, Suren Baghdasaryan <surenb@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: Kent Overstreet <kent.overstreet@linux.dev>, Hao Ge <hao.ge@linux.dev>, 
 linux-mm@kvack.org, linux-modules@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Dmitry Bakhmatov <desmitry@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798351178; l=3333;
 i=desmitry@gmail.com; s=20261226; h=from:subject:message-id;
 bh=rDSfPgSC+bHgCI7SUM+RVvJ64oHj3VBXfuZLy7jy0Vc=;
 b=EFrQMsSlAeWKydFhF/C9MHI2xY8tjqYeExUC9Tf0MULva7K7Fyf2dZGGOFg6PSDbJt+hEU6Dk
 bClMWvfHJC2CUmz3ZmnxM1RoE0Fzxv1OZhHsRFeXZ1yRBnrFvDtDBI0
X-Developer-Key: i=desmitry@gmail.com; a=ed25519;
 pk=lJv59z4AIW1AfI0D9dlxK1pliw24aDiWFTmi63+OrQI=
X-Endpoint-Received: by B4 Relay for desmitry@gmail.com/20261226 with
 auth_id=2000
X-Original-From: Dmitry Bakhmatov <desmitry@gmail.com>
Reply-To: desmitry@gmail.com
Content-Transfer-Encoding: 7bit

From: Dmitry Bakhmatov <desmitry@gmail.com>

The callback of a module parameter may allocate memory. With memory
allocation profiling enabled, the allocation is accounted to a tag of the
module, but load_module() calls parse_args() before codetag_load_module()
allocates the per-CPU counters of the tags. The kernel then writes through
a NULL per-CPU pointer:

  BUG: unable to handle page fault for address: ffff88809db24008
  RIP: 0010:__alloc_tagging_slab_alloc_hook+0xf7/0x130
  Call Trace:
   __kmalloc_noprof+0x17c/0x190
   quirks_param_set+0xd7/0x340 [nvme]
   parse_args+0x12c/0x260
   load_module+0x168a/0x1890

This one is nvme.quirks= with nvme built as a module. When it happens in
the initramfs, the machine doesn't find its root disk.

Load the codetags right before parse_args(). Unload them when one of the
steps that follow fails; that wasn't needed as long as
codetag_load_module() came last.

Fixes: 12ca42c23775 ("alloc_tag: allocate percpu counters for module tags dynamically")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dmitry Bakhmatov <desmitry@gmail.com>
---
Tested with 7.4.0 in QEMU, before and after: nvme.quirks=, and a small
module with a parameter that allocates. Loading, a bad second parameter,
a failing init function, loading again and unloading all work now.

A callback that frees its memory in .free is still reported as "has N
allocated at module unload", because free_module() unloads the codetags
before it calls module_destroy_params(). The same happens today when such a
parameter is written through sysfs, so I left that alone.

Found when a laptop didn't boot with nvme.quirks=. Investigated and written
with the help of Claude Code (Opus 5.6 Max).
---
 kernel/module/main.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/kernel/module/main.c b/kernel/module/main.c
index 3fda27a55a..367f4a75fd 100644
--- a/kernel/module/main.c
+++ b/kernel/module/main.c
@@ -3616,6 +3616,11 @@ static int load_module(struct load_info *info, const char __user *uargs,
 	if (err)
 		goto bug_cleanup;
 
+	/* Parsing args may allocate memory in the module, so do this first. */
+	err = codetag_load_module(mod);
+	if (err)
+		goto coming_cleanup;
+
 	mod->async_probe_requested = async_probe;
 
 	/* Module is ready to execute: parsing args may do that. */
@@ -3643,10 +3648,6 @@ static int load_module(struct load_info *info, const char __user *uargs,
 			goto sysfs_cleanup;
 	}
 
-	err = codetag_load_module(mod);
-	if (err)
-		goto livepatch_cleanup;
-
 	/* Get rid of temporary copy. */
 	free_copy(info, flags);
 
@@ -3655,14 +3656,12 @@ static int load_module(struct load_info *info, const char __user *uargs,
 
 	return do_init_module(mod);
 
- livepatch_cleanup:
-	if (is_livepatch_module(mod))
-		free_module_elf(mod);
  sysfs_cleanup:
 	mod_sysfs_teardown(mod);
  coming_cleanup:
 	mod->state = MODULE_STATE_GOING;
 	module_destroy_params(mod->kp, mod->num_kp);
+	codetag_unload_module(mod);
 	blocking_notifier_call_chain(&module_notify_list,
 				     MODULE_STATE_GOING, mod);
 	klp_module_going(mod);

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-module-codetag-params-4a629572dccb

Best regards,
--  
Dmitry Bakhmatov <desmitry@gmail.com>


