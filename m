Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629962;
	b=MUfDd4eUlwe+gjYSYPyjOCKi+laW3fn3/cABvI7S1slYIyU703RAx+v9pc4snxJYaFcX
	 0vgxkVUbxAbDBaelUc2HrkjMdwuW7ZbSlWMHpWFmYwOMYRaQFeST40S9ZzQi4CjsHOCT/
	 HNJ7/Z1HB22kMxQDx6PLbNX64TmRy4agbRQ3xSXmah0LhOzeAtECjKuHr0qb2Vbed0hH7
	 kiSg5UKUO+U2S8ARqCIc6TPaW9rosmHNNrBpugaCTG0WgspDiro130jI/bK6NzLb2D7sJ
	 xnTvHNhIo76snWRpVTlkmtkxYkb5fEbvUOeptux0Q+UyEx2jK8nUkQ5iB3zxppvpm4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629962;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Bbc615omsK7HaegkvMLEwg1EFkXLMcnC08wqbqp2Sto=;
	b=X1/b00oCLlvTwVt01BjGGHbJZe1p/WPw0FsOZB9ZkuwTiaibN1RZjmUOc1apzYriNqSz
	 eRa8/ITW5XLaTaZQmFOtKFh6CFPIfWZ7i4z4BOIH8fsVMMFXTdGDL9nUvZeucefOvHXnl
	 kfrY5jPnMv9DegIFYgg6jujjtb0lPFRX/triqTOEV6iWWzCJsKS80+ffOGQjCh/5fiX8x
	 rvEPy5O2bnUf2/aJA06uWi34cCOl5fNqj+F4E8CzFY3rLV3OGjHC7Y/F+npnGLm8wCsXG
	 F9AcfsN6CCgXbLQIGPT/d8BghsqSCXGi5IoynWL/tR2hQVs2yHXkKL+vIvEQvPdP6sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=i5SReeRn;
	arc=none smtp.remote-ip=115.124.28.219
Received: from out28-219.mail.aliyun.com (out28-219.mail.aliyun.com [115.124.28.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B07F606A322;
	Mon,  7 Dec 2026 07:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B07F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=i5SReeRn
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796629951; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Bbc615omsK7HaegkvMLEwg1EFkXLMcnC08wqbqp2Sto=;
	b=i5SReeRnaqZKtfoQZXV2ekDjvKPpD5nxzB+FrolKg4ls9UZCftkaUm9Dljpsp+sFTs4ZfLElY3PTB9FagrJC9Wd6KVjTv+eiL54NnzQb0BDlKWe7XP3p/7hdxzh0+znnmEKoy4ccCXWJIYbUWAhV6EWyA4lDlek/cVNyXF+ix6o=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.04440594|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0123785-0.000652669-0.986969;FP=15538571037723133651|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kIItWxR_1796629949;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kIItWxR_1796629949 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 15:52:30 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>
Cc: Aaron Tomlin <atomlin@atomlin.com>,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] module: Require SHT_PROGBITS for the .gnu.linkonce.this_module section
Date: Mon,  7 Dec 2026 15:52:29 +0800
Message-ID: <20261207075229.81491-1-fangxy@xiaopeng.com>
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

Fixes: 46752820f9ab ("module: add sanity check for ELF module section")
Cc: stable@vger.kernel.org
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---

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

