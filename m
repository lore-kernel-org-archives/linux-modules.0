Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865106;
	b=n4CiwV5ssUKDkeQQnqzuxdUoLPIcitnNYZRwEjKCDhl4eHhQ7gBGcDC1gF5/f6NSNgOQ
	 ZEviXdmG909X2/ZSxxwNgNtSI8YhEpnC9gGja0VbaSbMNuqs+ctQMdyuW1lVheuO/1VUh
	 KDSdX0Fj1Cv88/c/rPjacC2dBLSmmlw+fh2QBkHErtL9uenJ011297TuG8QiPUI7At8Ks
	 ZqysDgbLAoQOZN09fkYD2lE1yWleJBLfJahW91EniQXmvSKchIJp0eEVRC0Pej9WxhIVj
	 qmBGvFAvatA61M3YEYaQJbH8N2qvMPCDCo90xt4CbgMfO9C+7QeCxewQvV/Ty/d0tiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Content-Language:To:Cc:From:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=WGjSUx47ovoeqW9PvKj98uB43GXsc6ZICLNrGxw4D70=;
	b=gQPeIK5T2w4kZ9oaZg0I240FKH+j7HOKPKGfdkI+LwZVNMAm71dIIFcYsgHKw2EXqRya
	 VViEp8AI38U0vV8NIfxQmA2UElekL23WPbhvZPsp3n5wfv6nX7pxiJxGzoReWbT06lTbJ
	 /BcG+cdmvrv2Xz0lcEbtYYFzLMcrK4qZ0V7WEwGIB3ftuTM3AD3ixZYAHPSFgU5BhAaFa
	 +hFAfSIxaquuKd3/LYZcbOAMeHux4pHDMZBBgpNy09UR381J7GVzeZOf0K9YB8F+JAsSq
	 +3aHt1colGgKsDvEeALQ3Omtqn3iPxpjCiLYwxJzHx6R810zOxvOtBVO4ZXZygX/POA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fI8YpKV2;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 303BB606A333
	for <linux-modules@vger.kernel.org>; Mon, 21 Dec 2026 14:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 303BB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fI8YpKV2
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so5968725e9.3
        for <linux-modules@vger.kernel.org>; Mon, 21 Dec 2026 06:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797865103; x=1798469903; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WGjSUx47ovoeqW9PvKj98uB43GXsc6ZICLNrGxw4D70=;
        b=fI8YpKV21uBRnJB6DjSY+E1toTAIRKP3pPOGmJtwAW+YmhJDsJBPBJCzjcG0L8jO3b
         oiXuSC7tS7aVz9f+zT9IxnzFf8j+sn7BqdCxBgr+G8MnrkVQ7g8hq/0YeOpi27m1TEOI
         or43Jfe9Ykf8d2TQlDtGGqUQSfahWrcK5NAgWqzV9DJaHo+YRzie+0Y7jAdxwz5+QsZY
         /xS24y1RGE6APtKsQ9k/dJXf986JAIY41QUAfGpRdspSb+QmY8QeqO+R6C0gnmqA/IeT
         MRdVQ5Y0N8rx9JBs+SyckjViwuAwnLul5HhdCabrFsJQg1Qg/Q9JI+BhBy5IJlA40y+h
         SItQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865103; x=1798469903;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WGjSUx47ovoeqW9PvKj98uB43GXsc6ZICLNrGxw4D70=;
        b=vFW6q63VenlCD2tqfZx+ZerbkD8kblDuEPmpuhbhSwSqKK2MYqZV+ZtWEO9moTUXiD
         FUOyD9b1ITSqAZZ6GzD2vZNwnk4SrNuRNTE4T21o/Bv36ISzx2Ug/rK+QPU7vcdXOb1J
         CLn3cMruWh+loJFx5Bk7WwbEHhjfwcRr8gkc/DveAqrURo1bA7L6GbhoHII5yyCV1m3A
         Nl8jb4lGWf9YsPC/NovGWX/FtPGRaNTW4GCB5LoaWOGBCQiCOuMISB2Ry44JQw8+KLkh
         uwcsu1kTmSt01AKDtqbKN0rc4AR46zKkFc2u20jqHk9v1RSMTB5qqNJ2R/7ubcsaGhQk
         lSgQ==
X-Forwarded-Encrypted: i=1; AL+hErHMwyW4eCpe8S4x3q9eRNn+ca54zgLkZ7k9KVfrOjG2gO+zlv56tTonn/vgGLqJG41x+W85kuE3aCUU8DqP@vger.kernel.org
X-Gm-Message-State: AB4q+uGkBR8EKnP7fH0lMIpxIgBY9SMw7mw544WAkaTgEhCjqOemtFEf
	7l3agpAXDw2WqOAL7umUy5TsfzGKIpYpeiyXfMETF0omNr7318PbeljCDAvV5ODeUSI=
X-Gm-Gg: AZFdTZeuH36kDf2sn+LSGBL5BhJJcZxWpXp8VZFZODk2+TH8ioOI4YZBd1vtiRW5fJm
	0ksQt0pnwVRMt5ivYnnFPGbbFeWMhhIcACkT7sujFlQir7yS/55LcsrtgJVUcXhbHaj4ihFBoFo
	Mv82s7EbEVLdVu3lWJKlsAYHp07yasxxB5uUCTcSfrZV2fPGcMs4mEd8COb5qJBhFmvAAmdQwxK
	TlJbRFBQ4SqrUytzMAcy3KydH3LBCMPrroSkxzxXSmwVLreYrzNnwGbcVAO+QRz6GLdkHOkS/K3
	t4U2yFCZAyaO71mn4E0imDmbxxqOnNZ354J1FNpx9VbRgp6V/xSmDVLklgm/IjU6DFYDvJvSKgD
	ohNKrWRfbl+u38z9cGjKyM1NWwp8a2LmZhhjTbwlxR9PbgaF7FHIfE399ItzD+N5Sf6VYFZpcEq
	mmPeBdCupeh3Puz3x4HQF0LoVFZuyVk/b1+7CIP3/ZH6wdITJtrPfzWxnjSteLc1M1o+W9sVEjV
	FxjwYNN0V//pTmpzrg7JdcTcKP8imguvor/+TnOzRa17hK2gnaNf//a5nemuSPq6p4o2t8GZMp0
	sPT3zv8kv/LF7IBe2LpV4B058F4exzEWSMz8CLdDJC4tNkC3cJ6qEot1f3y6GbNugv1LX1MYXoH
	xzclGpSlBwF0=
X-Received: by 2002:a05:600d:82e8:b0:4bc:9068:fc4f with SMTP id 5b1f17b1804b1-4bdb2552e1emr120921055e9.17.1797865103472;
        Mon, 21 Dec 2026 06:58:23 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm227180695e9.5.2026.12.21.06.58.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 06:58:23 -0800 (PST)
Message-ID: <96b57d36-67d9-464c-af2a-e3cbd191b11a@suse.com>
Date: Mon, 21 Dec 2026 15:58:22 +0100
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>,
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>,
 Aaron Tomlin <atomlin@atomlin.com>, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, Alejandro Colomar <alx@kernel.org>,
 Markus Rankl <markus.rankl@mesutronic.de>,
 Paul Menzel <pmenzel@molgen.mpg.de>,
 Tian Xuechen <202300460064@mail.sdu.edu.cn>
From: Petr Pavlu <petr.pavlu@suse.com>
Subject: [GIT PULL] Modules changes for v7.5-rc1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/modules/linux.git/ tags/modules-7.5-rc1

for you to fetch changes up to d23daa5be1191f38eb780cb88e7119164817828e:

  test_kmod: Stop worker threads outside thread_mutex (2026-12-14 13:46:21 +0100)

----------------------------------------------------------------
Modules changes for v7.4-rc1

- Fix two issues in module decompression: correct the address passed to
  kunmap_local() in the gzip path to avoid unmapping the wrong highmem
  page, and use the proper type for the zstd decompressed size to prevent
  narrowing issues when the size is 2 GiB or larger.

- Fix a use-after-free in the module_put() tracepoint that can occur when
  it races with free_module().

- Fix two issues in tracking unloaded tainted modules: correct duplicate
  entry detection so all taint flags are recorded, and address a race on
  the counter that could cause torn reads on 32-bit systems.

- Fix a deadlock when stopping test_kmod worker threads.

- Add kernel/module/stubs.c for CONFIG_MODULES=n to hold more complex stubs
  that don't fit in module.h.

- The remaining changes are other small fixes and cleanups.

----------------------------------------------------------------
Aaron Tomlin (1):
      module: Fix use-after-free in module_put() tracepoint

Alejandro Colomar (1):
      module/kallsyms: Add missing const

Markus Rankl (1):
      module/decompress: fix kunmap_local() address in gzip path

Paul Menzel (1):
      module/decompress: Use ssize_t for the zstd decompressed size

Petr Pavlu (6):
      module: Remove obsolete __MODULE_STRING()
      module: Fix missing taint flags for unloaded modules
      module: Fix data race on mod_unload_taint::count
      module: Move mod_unload_taint to tracking.c
      module: Add stubs.c for CONFIG_MODULES=n module_put_and_kthread_exit()
      module: Clarify purpose and description of elf_validity_cache_copy()

Tian Xuechen (1):
      test_kmod: Stop worker threads outside thread_mutex

 include/linux/module.h     | 13 ++------
 kernel/Makefile            |  2 +-
 kernel/bpf/verifier.c      |  2 --
 kernel/module/Makefile     |  4 +++
 kernel/module/decompress.c | 10 +++---
 kernel/module/internal.h   |  7 ----
 kernel/module/kallsyms.c   |  2 +-
 kernel/module/main.c       | 40 ++++++++++++++---------
 kernel/module/stubs.c      | 16 +++++++++
 kernel/module/tracking.c   | 28 ++++++++++++----
 lib/test_kmod.c            | 81 ++++++++++++++--------------------------------
 11 files changed, 103 insertions(+), 102 deletions(-)
 create mode 100644 kernel/module/stubs.c
