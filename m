Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170579;
	b=ooEvdTBmraRlNTKbYCHH+O0qJM0ZBeDRf0NnbmIbX8Cv+9/lk21OxV/TnTz5pv/MPf3f
	 qPG3X/aYa4V7UfvSpqS7PjOZqOzv3htGNuCNMuEIt9VhDDL+0absjLrJdZ2PqMVio/KjS
	 /HFWNE8Idxp3pAKDopbBd88wwr+msJPAzWT2h8U9rkHD07HYWfY2l7br4JVKlzrfGFg12
	 9s8sltpKa54IaDwOr56nqv1dih2l3xY8VMhVYHDKLmqepyzG/D2LYgve2MyFDuE+ObJQ+
	 qzciVWNOLf+u0EQvqKsF56F1G5BF+qUdDwlZdFVlrfLE/4PbDidIx12S9sw/dj/hcWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=FfeoRE2WgfMFZianO/2oCrm91wE8bE3mESPBwA19XOk=;
	b=BqsPfXxEdHRMBJTU10IHpBnhZ/uz9TMcAw90adf3lonVqgtOeVMpMjRc5CE1cVeK8LOw
	 I+EQeQbvVIRnNVqrAK8OGdcRhRsZkt7bhsc3+3pp8cjh/yhlt7DKCH7pvWprYrxLCvXed
	 oPmy05fSOxHT2xo/9V5TWxBSPySu3DBiRgIHdncRQeZQQFDTcZSsFZNG0Hapo7W6a4bvn
	 MViQ02AEnC8TE1tV7fefvoAEkpt/iuwJzSWuBfwSHSkuZOUrf5UUswCMIjhffEQwa+uro
	 n4qa31yi/KiDTFD70qm19dHWhh243WFeF2Ja3HVRn1m461NUa1irN47AMH/er9isgTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mcNygOcM;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D08606A32E
	for <linux-modules@vger.kernel.org>; Wed,  2 Dec 2026 00:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D08606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mcNygOcM
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-6dd1142710fso18679532eaf.3
        for <linux-modules@vger.kernel.org>; Tue, 01 Dec 2026 16:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170578; x=1796775378; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FfeoRE2WgfMFZianO/2oCrm91wE8bE3mESPBwA19XOk=;
        b=mcNygOcMy38emhcptPeBaOwhNiYP1cqiXeCArazidxl+NZeRQzy5IHRMZ74xf4ccfn
         RSchR9ZlHUIz3Z04pJQGTMHCjS0k+NUBGunWX7GZSy1+VKUmWGG1OyxzuRbrxIP8Gt07
         Ge889MG5GQLTUPgHsPdbIxeddTFv87YbEHpzKNFyc18jCngh0GbbTmTpDnuNmg1di15t
         QuGodYzLp2q1cyL3XbH3qyxAln1mVYojZCzhiFznJ3VCJm08VlsAcZOgDFoPuAhWPsHd
         o/5OqEufn+A8JrG1kL31JqKHVhIilZ1xjwWW45IlDviO+ECHyO0KUXg2HR9gttjvV3AB
         mktA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170578; x=1796775378;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FfeoRE2WgfMFZianO/2oCrm91wE8bE3mESPBwA19XOk=;
        b=tPA3cNA7tsmwcF+hwWyHJcHwlvn4eyMjdKlFl2mzBX/d1G9BVz9eZZ2fLdoWayb3lO
         CRmAcPbQZydMB/5XRwTpdf13sXV9Y/GPzP5OL6/T7klBvSJwylJg1GJ73PZGtv+CMTan
         aBGuLs1BkdCmfD7Fzl5sebSnEpiDGi1+IFAREbwYTE3eBQ5zKZRPyLx4nBViM6E3M/Dr
         z8atfe7feZrnp7VwUl4MXm8o8UNoAu2ho1ZUnOvndXSfQP+JT8YoHW9aAdUZwbfnnc2Y
         4RglAI7CwQYW4m0owrBlGwaz3YznL6CqH9LwBhmzZkQgr+OmfOZqlDyQZ+Zql8rzDXwI
         F/FA==
X-Forwarded-Encrypted: i=1; AL+hErEjS4Y3L/kXzCKef8N1BWdfMIKGfyoQigSy9qUjTEsJIjRjkgCj0tjlOdTEhKQdBGjjRBWE2/+2SGruuH9c@vger.kernel.org
X-Gm-Message-State: APuU4Z+qiYsCOnp3JnCQtWfx8IeP6imcZYWL0UK2JTR30iHK/81+5874
	Dtv+CuBZjSTY/W3W2rGGSdkXXWw1AFwsZd+cTG4HmaQLCOoGQuxRVl+7i3oGb68pCUQD9c0km88
	qvAtcfVgSJLwVKA==
X-Received: from oakt7-n1.prod.google.com ([2002:a05:687c:41c7:10b0:494:50e2:71dd])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c319:b0:71a:fce5:c67b with SMTP id 006d021491bc7-71b394959b1mr25521883eaf.45.1796170578095;
 Tue, 01 Dec 2026 16:16:18 -0800 (PST)
Date: Tue,  1 Dec 2026 16:13:51 -0800
In-Reply-To: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001344.2721429-22-wusamuel@google.com>
Subject: [PATCH bpf-next v4 10/10] selftests/bpf: Test typeless module ksym resolution
From: Samuel Wu <wusamuel@google.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>
Cc: david.laight.linux@gmail.com, akpm@linux-foundation.org, pmladek@suse.com, 
	Samuel Wu <wusamuel@google.com>, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

The module ksym tests use typed ksyms, which libbpf resolves through
BTF. Add a weak typeless module ksym to the ksyms test, to cover the
module path of KALLSYMS_QUERY_BY_NAME.

Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 tools/testing/selftests/bpf/prog_tests/ksyms.c | 9 +++++++++
 tools/testing/selftests/bpf/progs/test_ksyms.c | 4 ++++
 2 files changed, 13 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/ksyms.c b/tools/testing/selftests/bpf/prog_tests/ksyms.c
index dc7aab532fb1..801d38560473 100644
--- a/tools/testing/selftests/bpf/prog_tests/ksyms.c
+++ b/tools/testing/selftests/bpf/prog_tests/ksyms.c
@@ -11,6 +11,7 @@ void test_ksyms(void)
 	struct test_ksyms *skel;
 	struct test_ksyms__data *data;
 	__u64 link_fops_addr, per_cpu_start_addr;
+	__u64 testmod_ksym_addr = 0;
 	struct stat st;
 	__u64 btf_size;
 	int err;
@@ -27,6 +28,12 @@ void test_ksyms(void)
 	if (!ASSERT_NEQ(err, -ENOENT, "__per_cpu_start: ksym_find"))
 		return;
 
+	if (env.has_testmod &&
+	    !ASSERT_OK(kallsyms_find("bpf_testmod_ksym_percpu",
+				     &testmod_ksym_addr),
+		       "bpf_testmod_ksym_percpu: kallsyms_find"))
+		return;
+
 	if (!ASSERT_OK(stat(btf_path, &st), "stat_btf"))
 		return;
 	btf_size = st.st_size;
@@ -47,6 +54,8 @@ void test_ksyms(void)
 	ASSERT_EQ(data->out__bpf_link_fops1, 0, "bpf_link_fops1");
 	ASSERT_EQ(data->out__btf_size, btf_size, "btf_size");
 	ASSERT_EQ(data->out__per_cpu_start, per_cpu_start_addr, "__per_cpu_start");
+	ASSERT_EQ(data->out__bpf_testmod_ksym_percpu, testmod_ksym_addr,
+		  "bpf_testmod_ksym_percpu");
 
 cleanup:
 	test_ksyms__destroy(skel);
diff --git a/tools/testing/selftests/bpf/progs/test_ksyms.c b/tools/testing/selftests/bpf/progs/test_ksyms.c
index 6c9cbb5a3bdf..0506bb574c4a 100644
--- a/tools/testing/selftests/bpf/progs/test_ksyms.c
+++ b/tools/testing/selftests/bpf/progs/test_ksyms.c
@@ -9,6 +9,7 @@ __u64 out__bpf_link_fops = -1;
 __u64 out__bpf_link_fops1 = -1;
 __u64 out__btf_size = -1;
 __u64 out__per_cpu_start = -1;
+__u64 out__bpf_testmod_ksym_percpu = -1;
 
 extern const void bpf_link_fops __ksym;
 extern const void __start_BTF __ksym;
@@ -16,6 +17,8 @@ extern const void __stop_BTF __ksym;
 extern const void __per_cpu_start __ksym;
 /* non-existing symbol, weak, default to zero */
 extern const void bpf_link_fops1 __ksym __weak;
+/* module symbol, weak, zero if bpf_testmod is not loaded */
+extern const void bpf_testmod_ksym_percpu __ksym __weak;
 
 SEC("raw_tp/sys_enter")
 int handler(const void *ctx)
@@ -25,6 +28,7 @@ int handler(const void *ctx)
 	out__per_cpu_start = (__u64)&__per_cpu_start;
 
 	out__bpf_link_fops1 = (__u64)&bpf_link_fops1;
+	out__bpf_testmod_ksym_percpu = (__u64)&bpf_testmod_ksym_percpu;
 
 	return 0;
 }
-- 
2.56.1.911.g883d8bcb20-goog

