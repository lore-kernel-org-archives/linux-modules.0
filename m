Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795976844;
	b=ETNOVCblH9eigdPkdk63eoJ2W9U4APHuDgYyXN7FHihX0g+mDmuX0d+neOnE2bCyc+Lm
	 7964UJB4HEE8eAvCPg/YGZGj4cLf246Fo6CQGx1NnBW70zrhsztHCZIjTUSTfzKR7u8fd
	 JvP0aQHSCOZ6Yh/Ja47GxeIv47Khdzldfp6xxlEk4Cf3IwFuWHWOMrR7fwE2Bfu+epeUB
	 Y1LjqdonJdI508AS6/+x/cFJsOEotEhzQTNTLqPkVUb0cnbvbtz3Etfk/QwN/hLLhHzUh
	 AygLSdzqBdaIdVuXQ5ZX3AkuoeKe73zm0xpzcBpSxOLJor2RM4tMyXICuZJV5wh7ljQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795976844;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SAiCl7tJPVN5JJTidqc02y4J3duwohczAy+gjwL6z4A=;
	b=w2mpVcDmrlUhZ8F1lGY3CTXVrFUDHAhwkt1xKkHFLuS5tPenvrTk2xJsBClNVxZDHv2Q
	 IeRTPHWhVNsQe9ViJrMA4pz87nazVXhxqlMAxo4ykpWxf0pPT+1d3M4jYAAyCtwMPVm5T
	 iMUU4FnmT3d3a7R9TF8/+JS9a4IzgSAL1ExTsFvtgZWvAxrdUHO8QXKe/vdAZL6mCLrZ0
	 00rVqxH9I4OlssR3JETXVN8pqOlKYYSaFySnDzvFL1X2TOZL7v6s832/WfFVRvVBph7l0
	 3vPlXMFrMBjeOdVmDZPw50rdlHt91FX2yRdYGIjFNpbZbQGw3EMUDV3XMG/MnxTzEAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4jIfGTw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D8FB606A31C;
	Sun, 29 Nov 2026 18:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4jIfGTw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795976842;
	b=TQ2v+gnIAFOGVwJd2yVe0SvhvzMUdEb4r9Uq6/83CYrEbwwupPazffzC2AdyQvvwZdLU
	 AZV5iv6e7YTPglctlmPhFUOpnkq0a182dOpSfHEPtvVkXD5W0oPn6SKXDrZt59r5JnlL6
	 w8kzVc/yZ8Iv3Ov1+9JkDF1HTI8Px89XcBObr1X/zKtXwhrmF2GeggySdSscmwDtTfVd+
	 6Oslcf9Ta7XuSdJn/BRBQgQviWMNu+eKS5kp0Vm/NHinmyEAUI5nVU44pFiyrDXGHZ9V+
	 aLaU83lNbPma4v3E3vdIVdyaTpXzn4vG9SPFMy766JFNyhZEAZrugFtHRmT7TTFodyg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795976842;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SAiCl7tJPVN5JJTidqc02y4J3duwohczAy+gjwL6z4A=;
	b=k22eL0EnBl9OT+jfxWqv4oG1Hj9feU01/9VV7GyPQH6kp/4qFZBy9821k3qE6B6N8O/8
	 NVCpV/c7R+/Jbcj3yyfZwqflwSPTklHmPipCQk4/yRT0l9fqJ6OkT1btUQ4Sstq3R2koF
	 mZ/MzPDCrBW5oO4ZMtrqu3Zv2WKETGWe5BrUvgb6wPjSyfVofGQ//pWVTM0LHdloapbt3
	 vMTH6z0VZawBWPh2qnPR/LfJRI8m04bHutBOrCRKUdSNCkmQbEsJNY8R8Dcd1pnW9rwOk
	 rWpMHcNMh1hbOtGJtG6LW62UtDE5z3/PKXqLeKD7ZJLvXXkG9PY4EMDRCZUJM0fikOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7B0511F00899;
	Sun, 29 Nov 2026 18:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795976842;
	bh=SAiCl7tJPVN5JJTidqc02y4J3duwohczAy+gjwL6z4A=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=L4jIfGTwpMFUObygXRCeh0RS4VtUgAfZE5h6gzfQcsuJ8BJVJNUN/Ydmqx45l71ie
	 XkmS1pKf9LUrKXjudL0hOYbuFjGsEojJ34GIlREtPEb+Ip8TTk1VhAZyIeQqW8kzzh
	 3phubNlLeyhK620jnrs96+0LE4latCIAuX2ongIvlVt8f0GT9mXCI5U3/QLH/kUSOx
	 j7FO0+I2BNrYyHEK6Y3wnQOlZFovxn06DjuNKgnxFefbR+DNXk67r1CmzhW1382C69
	 qaJUf2Nlw9SvfZbqgkazt9e7Kw9LMUcSGZ+MeKByg6YcYdQ5xyMJCfxI7BXBLBGYyX
	 zq9dDp1Jfih9g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CB89D4E554;
	Sun, 29 Nov 2026 18:27:14 +0000 (UTC)
From: Markus Rankl via B4 Relay <devnull+markus.rankl.mesutronic.de@kernel.org>
Date: Sun, 29 Nov 2026 19:26:49 +0100
Subject: [PATCH] module/decompress: fix kunmap_local() address in gzip path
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
Message-Id: <20261129-module-decompress-fix-v1-1-c05da174f5fe@mesutronic.de>
X-B4-Tracking: v=1; b=H4sIAGhuDGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyNL3dz8lNKcVN2U1OT83IKi1OJi3bTMCl2TVCNDUwsjyyRjw1QloF6
 gDFAYbG50bG0tAGdPr+BnAAAA
X-Change-ID: 20261129-module-decompress-fix-4e215829b31e
To: Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
 Aaron Tomlin <atomlin@atomlin.com>
Cc: "Fabio M. De Francesco" <fabio.m.de.francesco@linux.intel.com>, 
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Markus Rankl <markus.rankl@mesutronic.de>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795976834; l=2565;
 i=markus.rankl@mesutronic.de; s=20261129; h=from:subject:message-id;
 bh=fPBray6HW+YQ82tFVGAH1q1nkvy7JJAiJgDc6/1+8wg=;
 b=PaXEcz9m0mxCnEvl/lQtp+CVAz5mMcBcWfczxLDb7ELzVOmf8sQhMflJSRu4U7dfcHzKGj6T8
 zCCJLqk2/tdBdFtqrNEUMxoiOLBnY9YQojNQeMq3PCrCXNYJTXZysEQ
X-Developer-Key: i=markus.rankl@mesutronic.de; a=ed25519;
 pk=Ao4GDNbVJL4M31lfTKVK7L7wpGzHciEyvreSAMHbkKw=
X-Endpoint-Received: by B4 Relay for markus.rankl@mesutronic.de/20261129
 with auth_id=1687
X-Original-From: Markus Rankl <markus.rankl@mesutronic.de>
Reply-To: markus.rankl@mesutronic.de
Content-Transfer-Encoding: 7bit

From: Markus Rankl <markus.rankl@mesutronic.de>

zlib_inflate() advances s.next_out past the bytes it has written, and
module_gzip_decompress() then passes that pointer to kunmap_local().
kunmap_local() rounds the address down to its page, so this works while
the page is only partly filled. All pages of a module except the last
one are filled completely, though, and s.next_out then points to the
start of the following page.

For a highmem page that address is the neighbouring kmap_local fixmap
slot. kunmap_local_indexed() warns about the mismatch, clears the wrong
PTE and leaves the page mapped, and a later kmap_local_page() on that
slot hits the BUG_ON() in __kmap_local_pfn_prot(). Lowmem pages are not
affected because kunmap_local() does nothing for them.

Seen on a 32-bit ARM board (AM437x, 1 GiB RAM, CONFIG_HIGHMEM) loading
gzip-compressed modules with CONFIG_MODULE_DECOMPRESS:

  WARNING: CPU: 0 PID: 224 at mm/highmem.c:623 kunmap_local_indexed+0x17c/0x184
  Call trace:
   kunmap_local_indexed from module_decompress+0x1ac/0x2d0
   module_decompress from init_module_from_file+0xc8/0xe4
   init_module_from_file from sys_finit_module+0x13c/0x304
   sys_finit_module from ret_fast_syscall+0x0/0x54
  ...
  kernel BUG at mm/highmem.c:565!
  PC is at __kmap_local_pfn_prot+0x164/0x168

Unmap the address returned by kmap_local_page(), as the xz and zstd
paths do.

Fixes: 554694ba120b ("module: Replace kmap() with kmap_local_page()")
Cc: stable@vger.kernel.org
Signed-off-by: Markus Rankl <markus.rankl@mesutronic.de>
---
 kernel/module/decompress.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/module/decompress.c b/kernel/module/decompress.c
index cce098671be97513e67c64bc38f0f72c6e790e11..67894a78ccf60c0ae53ea05c883f0ceede413c6d 100644
--- a/kernel/module/decompress.c
+++ b/kernel/module/decompress.c
@@ -113,16 +113,18 @@ static ssize_t module_gzip_decompress(struct load_info *info,
 
 	do {
 		struct page *page = module_get_next_page(info);
+		void *dst;
 
 		if (IS_ERR(page)) {
 			retval = PTR_ERR(page);
 			goto out_inflate_end;
 		}
 
-		s.next_out = kmap_local_page(page);
+		dst = kmap_local_page(page);
+		s.next_out = dst;
 		s.avail_out = PAGE_SIZE;
 		rc = zlib_inflate(&s, 0);
-		kunmap_local(s.next_out);
+		kunmap_local(dst);
 
 		new_size += PAGE_SIZE - s.avail_out;
 	} while (rc == Z_OK);

---
base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
change-id: 20261129-module-decompress-fix-4e215829b31e

Best regards,
-- 
Markus Rankl <markus.rankl@mesutronic.de>


