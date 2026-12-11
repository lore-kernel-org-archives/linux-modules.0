Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952857;
	b=xSRUhw94Z716ZPj+4+v1eIH5dcMchCwoKwLJnvTRNrDwVZg9ejYwBVXxLgovUGzlhcEB
	 8NDpwYrr7jLzYV0G3C0VLWrC/lT5gUT5v6AL9ZxpmpMQy7RLjmnvFdXiZQWBgImXl6xjR
	 xkw0xRuYUUsrr78HmBseQZSNC3CXiqRyqDrC45ApbzHvDRajmiZ0pS1LzFmPfVrJHQZop
	 2fBP5CLjbe2R0iTnCjyOpARdBAiF1Q3McQJuhjUA+I1sgLjf0dSrWBGxHNAqkOtakO0d4
	 rayJ2NApCUISwq7KrU+In4ZZv5QZR8g9hpkbK9BMGJa0rSmORg4fchJUp1EHLfUvNWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/gHEIVIHZ3OypaPiU18oS0hEwe6WihCTiCKy0U+6uo0=;
	b=oTlOnUI7Qq+ok8e5cr+JFgZ1sCCxpw13RQTck4HggLT0g1z2lUVujxxMU3EFpTVK32Oc
	 2oaKKd/PluDIOem4z8SKVYpNegVZrOxDi80+DGzUXA0Hr0coyqaMUeoNY3g38sz5FZzvG
	 Ys6YKAGJB1ihR68UJIfl9oYTPJv4U0F8W5XWalnGYpMpHru/BrssHtZX3v85LkIrdF8HX
	 QegAhyrlgBH9ZuPTj9XUFKGbkJUJgUUesqIvfOOZoq01734lGr41gLZ6eFhhoREnALb3h
	 8CvqbcOSOAV0oNtDkKDFxk+PCJoF0zCK285HviYMvzGvfIERlXKM5TEYbiGqYYE4f8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dhqSvMwV;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46014606A331
	for <linux-modules@vger.kernel.org>; Fri, 11 Dec 2026 01:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46014606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dhqSvMwV
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5f27b91so437166c88.1
        for <linux-modules@vger.kernel.org>; Thu, 10 Dec 2026 17:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796952855; x=1797557655; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/gHEIVIHZ3OypaPiU18oS0hEwe6WihCTiCKy0U+6uo0=;
        b=dhqSvMwVSc5GyURnvDoljLpMCfYKCGgvO4FQ61sLFq0Ik3Zhw86HBYlRFAPqMuiwSp
         By7RZrMbTVe5SVu9sCQRVyxkJQ+rVi6SLH1Y1wW7dXOIotegHBAqA0Hir1u2i30ECD3j
         SA/dcKmKN495V/02o+8co6zvs7s9q9RrqYJ94MimbIb5qkJAKIw0m8DAVzypUVKQCMzC
         CNw1q/355kUVrDL7/yZe2FyKHOHKlwMu9xmvM76lIc7B9MEMf0LD3Mki/mpFlH1So976
         yrbkhu5B6RYwyoesrdMhlXLXiqagVxrbOAjXoPWPqITb4x+8zk/0qpxHfGXYCL1FK122
         K7Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796952855; x=1797557655;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/gHEIVIHZ3OypaPiU18oS0hEwe6WihCTiCKy0U+6uo0=;
        b=zwWm7yCNRkiQyvybL+yOL8ZKQPp18tqQJUbrc/2UoYK5PifwB7N0fmKblix4nWFLe1
         nnOWg5Vc4jFdTlaDBS3lawgPDxMUoSsVj8cvxea1icN6qjkA2jtxFEUIrFkBpaIgoBit
         /D7cULHu1f3zf/LRTi+HBFDVbcRpChw4f2UG4UFAEV+11m+CaDdPgtPoIpUfe15DBSTw
         KroQBblHEZcLG34SbNn9I/rlBo3C7LTJnjwt9WVA1adesXICS0xahY62p66j6Tuf63bS
         4vf8E220zuaYMGknC8xTaDwdiF+NK/EQA2qP1TGBLFIV9gP5YiedQiVXFDyjIzBO9xc7
         o7BQ==
X-Forwarded-Encrypted: i=1; AL+hErHYKDuZLjXO3qk93h3e1GUCn7DF/OV9ALKsBus17nKvPac3xOnY/PO4UtGRVRF9PzgfXoUa2erdglkd0fq0@vger.kernel.org
X-Gm-Message-State: APuU4Z83+zqUKJzNTC4VEuPkMqyn8batZO6mlfZnwdArbBhskE54e7js
	TUEALyOJPRyLyb0CTDhbs2Wr0YiQrfbcaoZh9x0RvDswI7urgQMmGPlzcBHcvOppRTUShAyS7FC
	5fUan65KtE3cBJg==
X-Received: from dlbuy13.prod.google.com ([2002:a05:7022:1e0d:b0:1a7:17d1:fc4a])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:7f0e:b0:1b5:330f:6209 with SMTP id a92af1059eb24-1b614dc23a0mr1016231c88.20.1796952854846;
 Thu, 10 Dec 2026 17:34:14 -0800 (PST)
Date: Thu, 10 Dec 2026 17:32:19 -0800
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
Message-ID: <20261211013215.2443888-17-wusamuel@google.com>
Subject: [PATCH v5 7/8] tools: Copy KALLSYMS_QUERY_* definitions to linux/fs.h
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

Copy the KALLSYMS_QUERY_* definitions from include/uapi/linux/fs.h for
the proc selftests.

Acked-by: Andrii Nakryiko <andrii@kernel.org>
Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 tools/include/uapi/linux/fs.h | 58 +++++++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/tools/include/uapi/linux/fs.h b/tools/include/uapi/linux/fs.h
index f0a26309b6d5..302e74ed4c39 100644
--- a/tools/include/uapi/linux/fs.h
+++ b/tools/include/uapi/linux/fs.h
@@ -567,4 +567,62 @@ struct procmap_query {
 	__u64 build_id_addr;		/* in */
 };
 
+/* /proc/kallsyms ioctls. -EPERM if the opener cannot see kernel addresses. */
+#define KALLSYMS_QUERY_BY_NAME	_IOC(_IOC_READ | _IOC_WRITE, PROCFS_IOCTL_MAGIC, 48, 0)
+#define KALLSYMS_QUERY_BY_ADDR	_IOC(_IOC_READ | _IOC_WRITE, PROCFS_IOCTL_MAGIC, 49, 0)
+
+enum kallsyms_query_flags {
+	/* Match query_name as a prefix. */
+	KALLSYMS_QUERY_NAME_PREFIX = 0x01,
+};
+
+/*
+ * Symbol returned by a query. Each buffer pointer and its *_len must both be
+ * set or both be 0. When set, the kernel sets *_len to the string size
+ * including the NUL, even if the buffer is too small and the ioctl fails with
+ * -ENAMETOOLONG. The module name of a vmlinux symbol is "".
+ */
+struct kallsyms_query_sym {
+	__u64 sym_addr;		/* out - start address */
+	__u64 sym_size;		/* out - bytes to next symbol, 0 if unknown */
+	__u64 sym_name;		/* in - user ptr to name buffer, or 0 */
+	__u64 sym_name_len;	/* in/out - buffer size / string size */
+	__u64 sym_module;	/* in - user ptr to module name buffer, or 0 */
+	__u64 sym_module_len;	/* in/out - buffer size / string size */
+};
+
+/*
+ * Find a symbol by exact name, or by prefix with KALLSYMS_QUERY_NAME_PREFIX,
+ * in the entries of /proc/kallsyms, except undefined module symbols. vmlinux
+ * matches come first. A query_module of "vmlinux" selects the core kernel;
+ * any other name selects that module's symbol table, excluding freed init
+ * functions and pseudo-modules ("bpf", "__builtin__*").
+ *
+ * Each call returns one match and sets pos to its position, even on
+ * -ENAMETOOLONG. Start with pos 0 and use pos + 1 for the next match, until
+ * -ENOENT. Use pos only with the same query. Matches can be skipped or
+ * repeated if symbols change between calls.
+ */
+struct kallsyms_query_by_name {
+	__u64 size;		/* in - sizeof(struct kallsyms_query_by_name) */
+	__u64 query_flags;	/* in - enum kallsyms_query_flags */
+	__u64 query_name;	/* in - user ptr to name or prefix */
+	__u64 query_module;	/* in - user ptr to "vmlinux", module name, or 0 */
+	__u64 pos;		/* in/out - start position / match position */
+	__u64 sym;		/* in - user ptr to struct kallsyms_query_sym */
+	__u64 sym_len;		/* in - sizeof(struct kallsyms_query_sym) */
+};
+
+/*
+ * Find the /proc/kallsyms entry that covers query_addr, or return -ENOENT.
+ * ftrace trampolines and kprobe pages are not resolved yet.
+ */
+struct kallsyms_query_by_addr {
+	__u64 size;		/* in - sizeof(struct kallsyms_query_by_addr) */
+	__u64 query_flags;	/* in - must be 0 */
+	__u64 query_addr;	/* in - kernel address */
+	__u64 sym;		/* in - user ptr to struct kallsyms_query_sym */
+	__u64 sym_len;		/* in - sizeof(struct kallsyms_query_sym) */
+};
+
 #endif /* _UAPI_LINUX_FS_H */
-- 
2.56.1.987.g2ec0ab4260-goog

