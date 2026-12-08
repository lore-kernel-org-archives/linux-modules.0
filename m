Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751833;
	b=1o5QjbRmIGmM7UN55Lv3csJYYwBKzGR+bOo+GgzN4wM5YePQpNCPTxNhCbwXuu55qJyW
	 WuHqFr92sGxWgwKrLOxdf8OMhAUum8TbLLWrlnZM/xfNNPDbxbLfoceC1JnJxZbFmlG5d
	 lx3UYfSA5plG6E1KADuuQ30WVagzK/V8HM1PwN2HDGaeHpK3x+5NH4eQ40mjqf8MlUKOL
	 8T+FhnviTi8ncMr94enXpA8icKG1tZp7Lw091SNYPNJGMYdTGTpJfsG/QyvE1mZPWfCvm
	 jrYKEUh2I7SJXGGenJII1T61Dj7JvztXHE1fJQmLJ/sqkHVyWAv9/ATqtbFej5raoxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Tt7gDHyG5PZMnPkF09kAjKLv+RaJrnuYJnYtWZOLJmk=;
	b=c5yJR3+zM0SUDHFtyVI8cXMVszxfU6S5h+4KMV8gPu4n4s2W62tpGgaCOPe1ihfRwYEP
	 Dv0wsG125CceWIcgLtYC5QDdY3rLbrRv3FUfet5U5ZnoPkhej26GM4KylQHKEW9Q7PW4s
	 XO8I5Sg4cO+MHJ9TrMq7sB2FSbhxKyTfZzUJ38Nm2m9mFGATZWyBcNylUWriTfIdvuHdO
	 oXDtTWMDVpmIJGrok8TbAWvfcxT3Z3W1CkJ8/l38WeYQPsVAiDNQSBOZNiH/plfB75hqF
	 3ya2gZN7lDpRsk9T9nJuKShn6sPfhM/ZoRPg6FSPUyfsAchkcbCetidsttBveYlrDYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Whrd0Lda;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B318606A333
	for <linux-modules@vger.kernel.org>; Tue,  8 Dec 2026 17:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B318606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Whrd0Lda
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38747f42472so5875eec.0
        for <linux-modules@vger.kernel.org>; Tue, 08 Dec 2026 09:43:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796751831; x=1797356631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tt7gDHyG5PZMnPkF09kAjKLv+RaJrnuYJnYtWZOLJmk=;
        b=Whrd0Lda6VFEbVBgfQ7iZLXKRrIa1cxKvNqm/NoGdiEHADBeJQFFqmjcZRpKfjSyyb
         UjU2lX9Aw0qEFyp6pPsFqwNicsHN0ZV5dJNIPw1dkfpNYJ+YZtKxtbjJRiBKzFEgiV66
         cqJRM3y3G404AJJHR10zGW/T9HcLv1I1A8V30=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751831; x=1797356631;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tt7gDHyG5PZMnPkF09kAjKLv+RaJrnuYJnYtWZOLJmk=;
        b=sMr1Sn15vohrSIplKS1AyOyFXedQ2XQAJofaW3MWD59Xa52enZTRoWZ5afAWrNHc/4
         SOpUmkkjpUKKzjsO0+Y89pQ66Ni5FKAgyesFPa3aPg2xgy4AvWaX94qP7+Y7wGu5ZzeI
         GwCi0rEyM1jhGFuKwsKb/kxBzKJ7B0Im28r3pA6r9ZYh66m1sddGfoU7pot2xy/X71et
         +F/6Q7MmFZbM24WXU0RpF2mGLQE/d13f5DKPCdvm7jqiON5Y+FKDSrydwxRPKcIG9ys4
         M9kVZe6IVlcXi3M0eZCOEV8N6XIPoSiiir5ehQ4n6/AQOqn0LkUKVJN4UetihTNMK/98
         mOvw==
X-Forwarded-Encrypted: i=1; AL+hErGm53QPpnMDjvODezOHAjNHCmpYRhw7cwCxKm+MScl+ZmtaoYFb5d3Dzg4IkTzByYyMFpvme2ZJjfW5/vL2@vger.kernel.org
X-Gm-Message-State: AB4q+uGL7o4tdrkbWdjfQqMvDzlEPyV2D+IP21ID6tgWXuAC1vUFTQn7
	keQ7Pr6QU8Y/m/bqsOpdiMStqI8ysb/igCh3prnXrJM6VuEFyxAD0kaqegba7Fs6wP8=
X-Gm-Gg: AZFdTZdN2ub2680TPWbVzuKuF67D3cfArdg0ny9Y32BmZ9UXVynDuwjyFpKDoln3oB6
	cA0ECH/Il8i2ZybC9ioP5yuI/IMkeIEIuJBeqCpkVax/RvKhbABlTRd/jVOW51+zYPlV4PKIn8P
	HwM+FyBeWt5mpOLqi8upsG16piBOGEZIRfQY86ume+/C+srmGiiBHgssPx/GIrZpLaqzGbGSGOE
	d03d2/qen/vuLKypY4vre7M3Ov8gU6wZF52k4IvTYHR55lF9leoFnHewbppZmzS1ombn575unkb
	Sak1cF8pKNM8woDbt7kUTUUZQTKg2e+poS2LZaJ86QPAoHAvcEpUSUoNc+eJOSDEBfEXnjTH3nq
	caqXy4sNbRLIYaYwlHhdsMpFunbLD1JFyK1ZOibi2QXjwEajsanenOkpRAqqdwRgK9crepx0TXk
	3c+qRUkG2UudG9xBL4mhIY8GpMOCzZPa/2E/riNuACyBD1tEorRBA+Eu+t1kzKN6QZH2ymfB81k
	Bk9A0ir9ZbFaIAXEvmaZcxOg4DYJSZP6xDXp0Tv0OnW2PtPhxxl88DbdqFHy6teNntEAmlDNS2J
	bbIGHbQnZBYwvX5t82GRp3kq0ItIPNtKhMmun9U6QFlLKVfoy/EIQHzCHBaG8mOuIfyeN71QFIO
	7rI/ths/0GxkPIgkEkONRe/B6M9kNXGS9oQKj++UBBfyUjKHUZhGsXFBXAwo6BaeC
X-Received: by 2002:a05:7300:7f26:b0:381:d92e:ecab with SMTP id 5a478bee46e88-389bc32a39fmr186644eec.11.1796751831148;
        Tue, 08 Dec 2026 09:43:51 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm59682241eec.14.2026.12.08.09.43.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:43:50 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Cc: Aaron Tomlin <atomlin@atomlin.com>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Andrii Nakryiko <andrii@kernel.org>
Subject: [PATCH] module: Ignore SHT_NOBITS sections in any_section_objs()
Date: Tue,  8 Dec 2026 23:13:44 +0530
Message-Id: <20261208174344.478067-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

find_module_sections() looks up .BTF, .BTF.base and .BTF.inline with
any_section_objs(), which returns sh_addr and sh_size whatever the
section type.  elf_validity_cache_sechdrs() does not check SHT_NOBITS
sections against the image, and move_module() skips one without
SHF_ALLOC, so its sh_addr is left pointing into the temporary image at
an unchecked sh_offset.  btf_parse_module() then copies sh_size bytes
from there.  A module whose .BTF is SHT_NOBITS at offset 0 and one byte
longer than the image gives:

  BUG: KASAN: vmalloc-out-of-bounds in kvmemdup+0x46/0x60
  Read of size 2217 at addr ffffc90001696000 by task hunt/9466
   kvmemdup (mm/util.c:178)
   btf_parse_split (kernel/bpf/btf.c:6995)
   btf_parse_module (kernel/bpf/btf.c:7132)
   btf_module_notify (kernel/bpf/btf.c:9510)
   prepare_coming_module (kernel/module/main.c:3387)
   load_module (kernel/module/main.c:3572)

Only a caller with CAP_SYS_MODULE can load such a module, and with
module.sig_enforce=1 an unsigned one is rejected before it is parsed.
By the code, without KASAN the copy reads kernel memory outside the
image and oopses if it reaches an unmapped page.

A SHT_NOBITS section has no data in the image, so treat it as missing.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 36e68442d1af ("bpf: Load and verify kernel module BTFs")
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on d70570cf8003 with KASAN and CONFIG_DEBUG_INFO_BTF_MODULES=y:
20 of 20 such loads hit the report before, 0 of 20 after, where
init_module() returns 0 and the module has no BTF.  Modules with a valid
.BTF or none load as before.  A SHT_NOBITS .modinfo or __versions makes
get_next_modinfo() or check_version() read past the image the same way;
that is not changed here.  Reproducer available on request.

 kernel/module/main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/module/main.c b/kernel/module/main.c
index 34e0204ea37c..3b0e0d191acc 100644
--- a/kernel/module/main.c
+++ b/kernel/module/main.c
@@ -336,6 +336,10 @@ static __maybe_unused void *any_section_objs(const struct load_info *info,
 {
 	unsigned int sec = find_any_sec(info, name);
 
+	/* A SHT_NOBITS section has no data in the image. */
+	if (info->sechdrs[sec].sh_type == SHT_NOBITS)
+		sec = 0;
+
 	/* Section 0 has sh_addr 0 and sh_size 0. */
 	*num = info->sechdrs[sec].sh_size / object_size;
 	return (void *)info->sechdrs[sec].sh_addr;
-- 
2.34.1

