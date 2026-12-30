Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641708;
	b=DEVj0qpkaW+gsLVN2iY78e7Vr7BoAsU7i/x1VoeSNj9wZi9hzXZISEiVnPkU5sY7SKdU
	 wVyLXRLscG2u+8z5A16pL8ahrYlzbZFDicsD2VaTC6PRXNdhbEEkx/Mgt+KVa82Kcp/YL
	 8hvoumhnfBS1hKJM/eahzTv/YGhj+zX1tDAQp+fNYNnAcN4+PbzlIvjiwuoeGbORZYjCa
	 Aami+a7tc8x0ikMu2NwPxuMdgOJSc9CFbGAg8AgCTR/zBJwmi1EYcWRWuOBnmiBQ+N1//
	 QjbVm0Z5iYIdFx1QgHfPNTkwR04vDpUZYNlDJEXi4MZMltSswJalP1j6SrietuHvWcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject;
	bh=rutA3X2ZYHOPvQGeVILed2H3dbDyAOylkIiCPR8tPig=;
	b=VF3ZC2NQ1wnyEvlHhLl4OhqpnvbjAw4Adkjjn8mH+k/rMIVjd7ct91wZhhBqoOaNFC/q
	 7t+6WhoGdEDkTxZrC4TiKqTBNfODuWttXtcgfEQJ/m2PFvCoWTNxRy1E8y7UjRfoQB34U
	 oAtFcppBPlHMGz/aawz1SwYiM+mPz58rNfufo9MZ5S3ter6+0IdEdv2xl64NDu8PYIo0D
	 PEwj5KgW30mtkE8f7xFTo5TyqAujz1oOd0IxL3QLdgUOag/3uB7KMf6V9sgExUbwORh4M
	 YllL0oHVlvuqJDx8+cUSbLtb98/1/Q71xRtTT6O6xZ/1weMzGGs/I+33hyCjHFVJgRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=RouAEfwO;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EFC5606A683
	for <linux-modules@vger.kernel.org>; Wed, 30 Dec 2026 14:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EFC5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=RouAEfwO
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ac3fbf066so992443eec.0
        for <linux-modules@vger.kernel.org>; Wed, 30 Dec 2026 06:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798641707; x=1799246507; darn=vger.kernel.org;
        h=subject:cc:to:from:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rutA3X2ZYHOPvQGeVILed2H3dbDyAOylkIiCPR8tPig=;
        b=RouAEfwOHUGiFq5VgPnlL70MLmfZxnS9P3heoG0f/zrdTRM/pCfpAOZEcRYDjZFjVW
         YZ+Z+HKtV8/9IfA6oS7oeinQtZ+4BKLVopFRJ9929Bs7R+r2LZBXrOKd9PDtPh3GJZio
         znv1A5nexKGNYTsK8Y4wfXOLR6eR4lrd5amtZitQZAZqLl+rh0NlO4m1LETEOqlZLhkT
         FGPqb6RvLHhguHC8L/6zFrgCyZpSCXPRxdDzoO6kbSlOQZjKacIh5tDdLRO9pku1+alt
         fqh1t3lhCHGUtWOWwvq4hR2zrfkym+Gz8G2eD76r9eB+RmNWvptKhcGlTXUzIxSt/YAx
         +6+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641707; x=1799246507;
        h=subject:cc:to:from:date:message-id:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rutA3X2ZYHOPvQGeVILed2H3dbDyAOylkIiCPR8tPig=;
        b=REYWAwzSe6SI82jzFcUxnJIyqLJbzkwQrysSicU/Ay+g2rpiuepXgzY88kUBLezRMa
         xPlVCr6H0qGd2HBMpDNdxgr9noInLv90oHpu93fO2GVkU15EEbVWQvTD3RN1ZxCLYOce
         6l5cgtQtdxfC7ZjzcZ/xq8WUYHqy6+/GN6wbcp97w5PHNTabzPpGWmAtMg8GKYlNnb9b
         IgyC1plHj5fCPHLAb/3r3Ee4gnNq5OlG0ymbAh+buUiwO7nsQQjbOErfgf9F/nvontKg
         T85y//GWDGB0zUKFA4VP+gErY0GIF18gJaFheCEsycxHIiSJeajBNPZStaF+5+UepI4Z
         IPwg==
X-Gm-Message-State: AB4q+uHuAf3FMFbpBAtNL3JkJe1/ydx6Jn2PhmEhYU4mUpVvsUaw0taD
	NXKjlCU83iGtXFihZwDLGBRKDcw/M0RNiTcjyzm2GC/J7sx6sZF0y5TLFZmsQ8EcwA==
X-Gm-Gg: AZFdTZc9PWxQRu3/5wBUgvqbPHH8P/EUptLOrj785SB2PMMhaanIeVtkKz1FkyixboX
	e3GhjP6NaXcUZ4aMbdEkb43fVyinzZWEX8TkCscWIFjlkND8Ctg1omorpGQxIYpKqSoD9O30BaP
	KmiJSSKU/VIZs3uzclreHPaVskvU2r5ayXPtbsaInpJoLBZY2BhfpkTHR2IF3knjJFFfSy05JgE
	n9/oZie91HwTxBx62WHCR9HEXIClEZyyqYxRds2BzDksZlkp3l2ac/yqOV3LiQdFXYG58N6l4Pe
	qiA5bzG1Kl3aHgZy2Egxs50xihRRX+w7jkb+qjTfg0klt5zFpbAnf4H0j5JIt+whzRXLpfgwghQ
	zYARodMKb2tv4f8/glKiCpqG2gFc7htAnAKtplLDvfqcfMiTzwVi6wrFx8KXxfkAvIKEpLktsho
	+LLAkUbLDyN04jW2eU1pVczJK1G+OA/J8ftfLadv8X3sWv4eIFNKCjrcvxxFvbrxNcF659bJ1DF
	m5XaK+bZdQiOY8+hhE5aMZcv1DPHT8Q0WgAOfIf8KKJXKPVA88Y6XVUckgHScUR/dGsggxIVsN5
	c5qwGbqXwENdBBknVsZEkMpeBHLu8q8=
X-Received: by 2002:a05:693c:87c2:10b0:38d:33a3:754b with SMTP id 5a478bee46e88-38d33a383edmr22531689eec.2.1798641707198;
        Wed, 30 Dec 2026 06:41:47 -0800 (PST)
Received: from 19-modprobe-path-rewrite.eml ([2607:fb91:4185:7cd1:5f20:2b64:a0bc:3a59])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm127710431eec.24.2026.12.30.06.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:41:46 -0800 (PST)
Message-ID: <6b35182a.4e338e4d.35c78d.1a08@mx.google.com>
Date: Wed, 30 Dec 2026 06:41:46 -0800 (PST)
From: Rahul Priolkar <rahul.priolkar@asu.edu>
To: "Luis Chamberlain" <mcgrof@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Daniel Gomez" <da.gomez@kernel.org>,
 "Sami Tolvanen" <samitolvanen@google.com>,
 "Aaron Tomlin" <atomlin@atomlin.com>
Cc: linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [BUG] module: helper invocation can observe a mixed modprobe_path
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list

Hello,

We have identified a race in the module helper path. A module request
overlapping a change to kernel.modprobe can invoke the helper with a
mixed pathname.

call_modprobe() stores the global modprobe_path array itself as
argv[0] and as the helper path, without copying it or holding a
lock. The kernel.modprobe handler, proc_dostring(), rewrites that
same array in place, byte by byte, and the helper thread only
copies the path later, when it execs. A rewrite overlapping that
copy can therefore leave the copied path with bytes from both the
old and the new settings.

  T1: request_module()               T2: write kernel.modprobe
    |                                    |
    |-- call_modprobe()                  |
    |   argv[0] = modprobe_path          |
    |   path = modprobe_path             |
    |   helper thread:                   |
    |   copied_path[first] =             |
    |     modprobe_path[first]           |
    |                                    |
    |                                    |-- proc_dostring():
    |                                    |   modprobe_path[...] =
    |                                    |     new bytes, in place
    |                                    |
    |-- helper thread:                   |
    |   copied_path[rest] =              |
    |     modprobe_path[rest]            |

The copied path can mix old and new bytes.

We reproduced the issue on v7.4 (87b69755cfd3) using x86_64 KVM guests.
On v7.4, 66 helper invocations used a mixed pathname in 60 seconds when
the two settings had the same length (55,558 helper triggers).

We found the following data race on v7.4:

[   18.931486][ T5049] BUG: KCSAN: data-race in __request_module / proc_dostring
[   18.931494][ T5049] 
[   18.931496][ T5049] write to 0xffffffff8ae28bf0 of 1 bytes by task 5045 on cpu 2:
[   18.931501][ T5049]  proc_dostring+0x2db/0x440
[   18.931507][ T5049]  proc_sys_call_handler+0x34f/0x580
[   18.931514][ T5049]  proc_sys_write+0x2c/0x40
[   18.931519][ T5049]  vfs_write+0x775/0x800
[   18.931525][ T5049]  ksys_write+0xe9/0x1b0
[   18.931531][ T5049]  __x64_sys_write+0x4a/0x60
[   18.931537][ T5049]  x64_sys_call+0x1565/0x2660
[   18.931543][ T5049]  do_syscall_64+0x171/0x590
[   18.931550][ T5049]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   18.931555][ T5049] 
[   18.931556][ T5049] read (reordered) to 0xffffffff8ae28bf0 of 1 bytes by task 5049 on cpu 3:
[   18.931561][ T5049]  __request_module+0x9c/0x4d0
[   18.931566][ T5049]  __sock_create+0x28e/0x7d0
[   18.931574][ T5049]  __sys_socket+0xb9/0x190
[   18.931580][ T5049]  __x64_sys_socket+0x49/0x60
[   18.931587][ T5049]  x64_sys_call+0x254e/0x2660
[   18.931593][ T5049]  do_syscall_64+0x171/0x590
[   18.931599][ T5049]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   18.931604][ T5049]   |
[   18.931604][ T5049]   +-> reordered to: __request_module+0xed/0x4d0
[   18.931609][ T5049] 
[   18.931610][ T5049] Reported by Kernel Concurrency Sanitizer on:
[   18.931614][ T5049] CPU: 3 UID: 0 PID: 5049 Comm: modprobe-path-r Not tainted 7.4.0 #1 PREEMPT(full) 
[   18.931621][ T5049] Hardware name: QEMU Ubuntu 26.04 PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014

Could you please confirm this finding in the module helper?

Thank you,
Rahul Priolkar
