Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827984;
	b=Lo8/xBO9aAyQVQRsOfidNKZgwMBd61LOPZ+ZThWYjsdlTsMaI++ChsS7e62NtNKjJPxB
	 zyZk64pdznEEdtegb2xtz9o9bQ6lS2o1RpZP6R+wTj9yvyMZqbY5jYBGxWv5i+3CewzyF
	 whUh6SxQMEl5z+I+ppipy7dAY3tDlHzwA1ltml57UizewY1rvKNcpZcJyjyC+CmGnNrfl
	 oE9u+Emhp4akYKHHP2Ej7pTayneU2k9+dbkkR5XvsbmJ2b2rYBtLoLSc7ZzP66IZvJ+R5
	 /rNUrt7dn5/FcDzQZtJHm062pBhUb1/Uyb4wLgwxL1bp8K2BNFqXgwMdaNC8nTp24Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827984;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qnaSeZmA/5MPBF3j9GZUQV1jUTGF2FV9o12rMG2KprI=;
	b=D9IUZ6GY0XvqVGFSQOL2ZY3z9poth8/ulgDwpBXEwx1W/Hghwb+oQZTEK2rG4OhYXUHD
	 AY0U7562175pr6aFbQNKB4rFyImyrTBS0kkzd9P1hFdi7w5asy3VRAdcE0S7eLHL0X85e
	 xoM7FSuaa4CNgFYHN6lyF7sB/FmnyBoVwOpUowpllTnR+7Fyq7vlb5+D/+ll7K0XxF2+x
	 ohq2gZN6cZNTyseMg9Hq/c+ZQHm8tXoe+4QbQQ1nMxOrzL4qLP1QHWLfg7qAEfrviTAGm
	 a0aIZmEcrgpBafTgpC7HQQTCJXBPNF2NIx9tGEdKCNKmACkv5Yuhm3cpj+jZ9LrWp+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b="QxqxV7/D";
	arc=none smtp.remote-ip=115.124.28.5
Received: from out28-5.mail.aliyun.com (out28-5.mail.aliyun.com [115.124.28.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78BAA606A6A2;
	Wed,  9 Dec 2026 14:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78BAA606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=QxqxV7/D
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796827974; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=qnaSeZmA/5MPBF3j9GZUQV1jUTGF2FV9o12rMG2KprI=;
	b=QxqxV7/DLxDoka5hT3glxHxzaTpcISbOwprnM9pc9PCkaMD85OAegSuDK8b84cw+8mRRWPeINkl2s0pyODsEGYGAIXLlkg1L4fnSP/8oi0je0VluUlQFoyabU1I1++CtvdA7gVcpi12BoDdl6BEG4wF5iFlJU/rlOCOTLXvlIMg=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.04440752|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0137655-0.00103832-0.985196;FP=15538606222363657939|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kKBIlbs_1796827972;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kKBIlbs_1796827972 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 22:52:53 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Matthew Maurer <mmaurer@google.com>
Cc: Aaron Tomlin <atomlin@atomlin.com>,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] module: Require SHT_PROGBITS for the .gnu.linkonce.this_module section
Date: Wed,  9 Dec 2026 22:52:51 +0800
Message-ID: <20261209145251.90778-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

elf_validity_cache_index_mod() rejects a SHT_NOBITS
.gnu.linkonce.this_module section, but not a SHT_NULL one:

	if (shdr->sh_type == SHT_NOBITS) {

The generic section validation skips the offset check for SHT_NULL
too, so a SHT_NULL section with SHF_ALLOC and the right sh_size
passes with an unvalidated sh_offset. elf_validity_cache_copy()
turns it into the struct module pointer and early_mod_check() reads
the module name through it, an out-of-bounds read when sh_offset is
past the end of the module image:

  BUG: KASAN: vmalloc-out-of-bounds in strlen+0x8f/0xb0
  Read of size 1 at addr ffa0000000bc6998 by task insmod/79
  CPU: 0 UID: 0 PID: 79 Comm: insmod Not tainted 7.4.0-rc1-g6628e7d4c6b2 #1
  Call Trace:
   strlen+0x8f/0xb0
   module_patient_check_exists.isra.0+0x82/0x250
   load_module+0x1515/0x71d0

The section holds the initialized struct module and must carry real
file data. Require SHT_PROGBITS; an offset bound would still accept
an in-bounds SHT_NULL section and read unrelated image data as
struct module.

Fixes: 0be41a9367d1 ("module: Factor out elf_validity_cache_index_mod")
Cc: stable@vger.kernel.org
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---

Changes in v2:
  - Fixes: tag corrected to 0be41a9367d1 (the commit that introduced
    elf_validity_cache_index_mod and the type-agnostic lookup).
  - v1: https://lore.kernel.org/all/20261207075229.81491-1-fangxy@xiaopeng.com/

Reproducer: a normal .ko with the .gnu.linkonce.this_module section
header rewritten to set sh_type = SHT_NULL, retaining SHF_ALLOC and
the original sh_size. With an out-of-bounds sh_offset the load
triggers the KASAN report above; that failure occurs before
move_module() copies sh_size bytes from the same out-of-bounds
address. With an in-bounds sh_offset, the loader gets past the early
checks and later rejects the module during relocation with "Invalid
relocation target". The patched kernel rejects both with -ENOEXEC;
an unmodified module still loads.

Tested on 6628e7d4c6b2 (v7.4-rc1), x86_64 defconfig plus
CONFIG_KASAN_GENERIC and CONFIG_KASAN_VMALLOC, gcc 9.4.0, QEMU TCG;
both kernels built from identical .config files, differing only by
this patch.

 kernel/module/main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/module/main.c b/kernel/module/main.c
index 34e0204..c9920a2 100644
--- a/kernel/module/main.c
+++ b/kernel/module/main.c
@@ -2157,8 +2157,8 @@ static int elf_validity_cache_index_mod(struct load_info *info)
 
 	shdr = &info->sechdrs[mod_idx];
 
-	if (shdr->sh_type == SHT_NOBITS) {
-		pr_err("module %s: .gnu.linkonce.this_module section must have a size set\n",
+	if (shdr->sh_type != SHT_PROGBITS) {
+		pr_err("module %s: .gnu.linkonce.this_module section must be of type SHT_PROGBITS\n",
 		       info->name ?: "(missing .modinfo section or name field)");
 		return -ENOEXEC;
 	}
-- 
2.50.1 (Apple Git-155)

