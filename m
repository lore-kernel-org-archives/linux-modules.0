Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952850;
	b=CDrYtZ3WlwhPjzNUnxUEJcJBXdIrtYIo9e400AhA1YArnWV+CaHED0JFkoejejobxmOO
	 fhsbhgHfc7nIXC1+6DMi2GNn9/PuWo8B1xlkG2CwmoZEyxz5m7RmqlViFH236VQGFy/nc
	 aAmESrUMItit2GC7FqVRv9+dvoHAWrMmfJ/h4HdUJr4adbyeJm3dVpUof4mPV9w1gAhxB
	 rfTis5hTWJ7JlfZcfKLHEjp74kPWVwGYD84ewSFCTYA/9hbIlTsg4py8NcMEalF/DrMg7
	 41il84luL8CMRwkTIRAm38A3/dJhruTW4F6Lo5O5lxcSUeOi+ZJ3fdatpxR0fN9AG4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ncciUP+58FF2Wjto1P5OO1c/gtwr3Cz41718bD3U2ds=;
	b=MHSwTMh72aF/YRCVETtTQTtign7nK22hsRSI0ABP6lcgvnDC+MKqjBQvvRt+dyJ3TLXw
	 S8+AocXgvCPBrZEXDZiDJ+x+Q+cey+FWMS8DIL7Dd+Nd8/RyicrIB6Nu9kLrlpjuo+ERm
	 KnrKlMPY9cti1KaCbgEKeip3bEYA6PS868YWClpdxR9X7bJmvO8q+QFUKssMdRmLF6S0b
	 Yu85A1dZR+tuced4IaTs4JzFP05+be8ilSTu8ezdzvjMSo8TznzmEWRmpCjLK1TO2MG8M
	 QqPrupbJBuDG8h4Npp0RacgEAJVCS4rZEJL0IrjWSfN/qm/UxicpueH/qT2lXLXAvrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GkKryLGp;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79BED606A330
	for <linux-modules@vger.kernel.org>; Fri, 11 Dec 2026 01:34:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79BED606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GkKryLGp
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5b37993ecso447502c88.0
        for <linux-modules@vger.kernel.org>; Thu, 10 Dec 2026 17:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796952850; x=1797557650; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ncciUP+58FF2Wjto1P5OO1c/gtwr3Cz41718bD3U2ds=;
        b=GkKryLGplTHQXxnWIqS0E2ytBiXCGy+en3LjVR/NzREUbOFNukL1VJX2uKHYYOQm1i
         dNpsZLSkdp4lYkCtlK7EW9kqCS1FUbOmDkEZmz2tcO9GowHXDNqumNJLaZj14kRwzMu2
         HYuaZLBVuXs+sidF14g9819zVFAXstsbJMwpydYS3cqG2gchJw1zX8pz/kYP36JZBgP3
         sggCt4hI/67TRsk5O5nlGUZQ+t0LcM6qA7Tz1phE/wKXsH8sGLle2wlNpWMLeEMfJG9e
         2e3ALsNFRrkNafvrEpTY/TxjvheXxKvpFfuT2cCsPyWvBpsRJT+gkbxe4qt31iX8I4jy
         /K4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796952850; x=1797557650;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ncciUP+58FF2Wjto1P5OO1c/gtwr3Cz41718bD3U2ds=;
        b=MSQhBbW9ERBHdcLv7YXjNJGG8PxjOLxQIOovHInoLSsSctDgpawm1ufatAN9PNnjlf
         xkX4VP1tfBPqzv690mvWeBXPl74i9IdMDRx/jZnhV10ZSqfpn6YU/AOfqMSWdzUXgPZj
         zljUiSyp/obq9K1W1aFT4DNom+IFNnQB8T0j7yLA66D4L4DOObOJnIJjCMwMGgAUVqJl
         u/klatvRRa4c29MLOz3bv6jL1FSiF1t2y3MP8PGbBWw77vQASq+KBH1rC3NvHyieEW2P
         AoBdImo6KJ8wOsnRaX5BdgtpxH1R7msSbIQ+n++3X4ZPARgRSpwP/xSa5yYXB/psKp3/
         SFCA==
X-Forwarded-Encrypted: i=1; AL+hErH4yPk7tUjIAX/FtXZOOSw4NVdB0LJzDna6VlOH/On+oqO/hVi9SXzrhtZSKTfVK5z/qkVBkvxYvLQpJbRw@vger.kernel.org
X-Gm-Message-State: AB4q+uGLqd7GQeBlNRFihBxujrln+Cmf6Or8sqbCzwJkUmo86YscLs1t
	h9Zizp+w60YEc/dEBZayxs0mXPSD5qjbQ912cZxLTyUA4bASGhTPBgm9g6zdgy8ednxgXoQ4UWR
	iIkhOYpzeqnIFkQ==
X-Received: from dycqb9.prod.google.com ([2002:a05:7300:fe89:b0:386:b61f:b88e])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:4902:b0:384:988d:6ec2 with SMTP id 5a478bee46e88-389e3680112mr970116eec.33.1796952849328;
 Thu, 10 Dec 2026 17:34:09 -0800 (PST)
Date: Thu, 10 Dec 2026 17:32:18 -0800
In-Reply-To: <20261211013215.2443888-10-wusamuel@google.com>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211013215.2443888-10-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211013215.2443888-16-wusamuel@google.com>
Subject: [PATCH v5 6/8] docs/procfs: Document KALLSYMS_QUERY_* ioctls on /proc/kallsyms
From: Samuel Wu <wusamuel@google.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Samuel Wu <wusamuel@google.com>, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-doc@vger.kernel.org, bpf@vger.kernel.org, linux-modules@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add kallsyms to the /proc file table, and a short section that refers to
the KALLSYMS_QUERY_* definitions in include/uapi/linux/fs.h.

Acked-by: Andrii Nakryiko <andrii@kernel.org>
Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 Documentation/filesystems/proc.rst | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index fa7a468e8edf..442aae9ebd9e 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -761,6 +761,7 @@ files are there, and which are missing.
  ioports      I/O port usage
  irq 	      Masks for irq to cpu affinity			(2.4)(smp?)
  isapnp       ISA PnP (Plug&Play) Info				(2.4)
+ kallsyms     All kernel symbols (see text)
  kcore        Kernel core image (can be ELF or A.OUT(deprecated in 2.4))
  kmsg         Kernel messages
  ksyms        Kernel symbol table
@@ -1368,6 +1369,14 @@ Provides counts of softirq handlers serviced since boot time, for each CPU.
     HRTIMER:         0          0          0          0
 	RCU:      1678       1769       2178       2250
 
+kallsyms
+~~~~~~~~
+
+Lists the kernel symbols of vmlinux, loaded modules, and dynamic sources such
+as BPF JIT images. The ``KALLSYMS_QUERY_BY_NAME`` and ``KALLSYMS_QUERY_BY_ADDR``
+ioctls find one symbol by name or by address without parsing the text. See
+``include/uapi/linux/fs.h`` for their structs and errors.
+
 1.3 Networking info in /proc/net
 --------------------------------
 
-- 
2.56.1.987.g2ec0ab4260-goog

