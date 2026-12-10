Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796864393;
	b=5F6f1IugRqAUgO3wMP53w/Nzz4xc1/Vs79eRlcai186LM/AWW/SpMKz73MfN99TzUdlr
	 O3hZxeupnJAZLvG/To8y9EMQuUWRfpDCIHZZBwzjR0SLnjmYWCfBQEVsakPECNEITyRrH
	 jaEu+UVirMhsvOBlJG7uqNMqwRNDCsnBTz6Rra8OqFmikQNY3r+2fhdajxztBOdQxnzE2
	 Wsmiun+zdzamEjhJv/oq7L6KxBYerPbWAVj/LssKA1lYyVhMelJg7GJTk3/O24KfLLYK3
	 UwFkLR1Hs8tjZtOuz0n55jNqPAzy1fpXxLOtCHdQqAQY1l3IsrgFnPltcMPQXnyZM0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xejAZHOop9pfdKvsbe498xV13RA3mlWEOfjDxZL8Upo=;
	b=Ktizi9gSj0er9DX19NvWirfm6xFVL4LzkXebAM38laHsYNOfsn7KTb/VUnwfKLk+905a
	 C0RIFNIv4kcrKKW+wBM3E0cKso/r6pzKzy1KraY/0E0Sp3enNEs0ALXTCC/WTEE1x18Y3
	 hzT6Xo1YX2HbgAWamB0cYCb4R3epiA81Epq5Rhu6rHibovId+M6U/PagHP96CJrUwDjGb
	 JuEepcLQpjYp9BrzmHTDHkcEpPxREQcC5n3URAYFoba9rxGjBwFthD15VlmdhCMdsHH/u
	 vPQmgOIGPlc3NLcSsliRUQvKNZDdxAjq0riPrJiZHPWprm6w9W1+yNFY5Vo6f6rrqCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k/77kdTu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742C0606A325
	for <linux-modules@vger.kernel.org>; Thu, 10 Dec 2026 00:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 742C0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/77kdTu
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so13325775e9.1
        for <linux-modules@vger.kernel.org>; Wed, 09 Dec 2026 16:59:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796864391; cv=none;
        d=google.com; s=arc-20260327;
        b=g5rz7G5kKwIlASs+7AUveKqWX9ja3kbx4t/JPV74kIrN13Cr4uJ3IA/qfqAO5gT9/8
         3BHN4SFkKowVm75WWqfBWVbn/2qJzdDn8JGu+9ZpZugH/X77HGobE2OtlLAMUTWpyno6
         0H+3Jc+IrBS/ExvsPDRq8e0K+uI+KR3HJCNYbuBXYTGa/lJ4BhtcEZz5lJWElDZ8Kd3n
         fi8krKlGhCToYRPK+fWTJptwB6zTfu9qM1Aqsiae15973NTsBiNdwZkP43lOZAarB3fn
         JXUVQZXtCwkCv2hOqeFERM5eJdrrK+e3G1XUVfubqr90SQ0jcJfaVC5z8nLRLmK+BoPU
         SeKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xejAZHOop9pfdKvsbe498xV13RA3mlWEOfjDxZL8Upo=;
        fh=uMpx/TF3oKzqJpQlSz3SVBFd6ZuzTcHK3Zj34/53hJc=;
        b=FIjt5nFocMatOZY93epykDI0G397maCzWgl1LB2ZrVh8rnA01s7X2w4RucsNw33g+G
         A70e2OB99N3yMxlem4wcG8mjlxmpozNEI+WAYdGKRzGVIs47sxp1X5fCSOotQCesaesJ
         9vwtc1ZIiB3k37dr2NIPK/A+3KcKbY12Wsxj5JgIoDaS65PuPOeKQewFB2YDiebXymkz
         0V9hm4arpquYdvqmLqmaYYWKtV0fISZkcy9Qq0QsDxNKiQDvKZ4m1kHYIqsWuAKQqLbV
         A6I9T88+rxTs2dumO9VeQIAHqQkqKC/ww2XwrmQVGtuVeyweDXguUSvl/34pk1SBikqB
         Ajzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796864391; x=1797469191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xejAZHOop9pfdKvsbe498xV13RA3mlWEOfjDxZL8Upo=;
        b=k/77kdTutOp1YXUr/X/TfpV6N8FBCbJzzSRXrAPUEmqv1X5zovLntfhB0Fv6opOgod
         4j6cyAKj18luIt2v+IKOu/Jr2w1zLX0MWoT8MqbNSI4mlLS2hkXdrc12BQfrf+Hvr9TJ
         2rOTlAmMU5ZK7XIjY6fDMHesQ9024sgco7srDXtF49EKNdN4T5IDxjzFQo7wtXgfrvUY
         puCd6geu2vYN9uG4jHJzPvxPaJX/XyAdCNhx8R8i0ERkXgNQsAfRvuhyNPQXkgyCRCJv
         zFoCC3LV3dNxSbTThgcQrvxLy91fJ+Y7p9gG3e4t1/q2ZNvfg4+M8+rcJS0jXxZp+IHj
         GMdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864391; x=1797469191;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xejAZHOop9pfdKvsbe498xV13RA3mlWEOfjDxZL8Upo=;
        b=hj/dcQmfv7bivEX1tHZPBPpvML3wSdB49adPdbTSk4c+YLBLsqNQRYh64rzRQZIWEi
         uEkNcfzjQ9pmszaM3D8UIr59G1m5CmfNxysBPA1RBs59OjI0p147QOa3KRpr42MisZov
         hyq4eU27bITqKUwbG/ZP/YLD748lo9GAvQNoUfEGYPPVzLb/cCsmr2LS+zjYgTRbB23m
         jBUSrxyPWhMXALbFNbg7gxzZG6RCkpKjr623LeqemqhzS4xy34F/XiPekcbuyW+Emd/5
         oexMaTBsQykQ9iq1Y7T/Y2HXC9xa9kWwyuRO4nDyARyCGq7+jyFWurS4CFCtrNpHJCGd
         mUqw==
X-Forwarded-Encrypted: i=1; AL+hErGL0Nh9UfFG9RnoevNR+yQcVOEAZjfm4g8Sqc8opAM/p30sdkLnqyS6mO3vT1k5EpYzZSzVz1tbN2TI43wh@vger.kernel.org
X-Gm-Message-State: APuU4Z+r9fo8qDWMdb2IbO3NfEjkZLHBExffqYBFEQcHmM6M1YC2gJ8x
	fjMoy1bhSXk7RIKC1uSIRT8+F0U76nRPfs5muSBXsvXxtask1+kH/OXa0DQFouDiEWE6k6Ochnm
	0FAOBZXpIzl1VLcm4Lc+XadeF+2cxv94=
X-Gm-Gg: AZFdTZftJvBx4vaqzzoddq1auk6Ccjtfgv0ulFgA+gQKx6LkTBYNaKtmDvod6UBbByg
	SStXkzjO7TqCR117ERAnDgO3RUP43uvSymDLzZyzBdGHpozm1wTvLqoVWZAgc1pAIhvy5sojy4w
	j8Cx9T1XUEDe12+2iiZiuDnCZac1HLloHTP4wgiHCguUE3batBq5FWya0IYsBKqROna08fgM/wi
	stQVjA23s9nO3My6axxSmPZK4tQx47+G6E68o02b3szNrqPuYbSsh7Fs+0zygtJniqGSc+Z+HwF
	BwqCCMg8dW/PWssLaEWkGfcY5M64fjuYpUy+xVzge7al0tY4+h24cwU9aBHxmCeDsORIqaNGc1+
	zyJoUJfl2jLcgqWrn0YUTchywcUcITM8RVq1SyZoZROo3F3oe2xQtmOqvIZmzyfKmnW70m5Di+c
	yv+Hkw8ZKMaRkQlcKhQywJVE4PIYSiazoZplFDkr8=
X-Received: by 2002:a05:600c:1986:b0:4bb:81b2:c801 with SMTP id
 5b1f17b1804b1-4bc0ed26b08mr80354955e9.20.1796864390708; Wed, 09 Dec 2026
 16:59:50 -0800 (PST)
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
In-Reply-To: <20261202001344.2721429-12-wusamuel@google.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 16:59:38 -0800
X-Gm-Features: Aa3M54r4I2TN8UU3IlkO4JVuTcNHwXpwXFIsLB8PzOmHk7aF0oy3rr9FisS3fJg
Message-ID: <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Samuel Wu <wusamuel@google.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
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
	Justin Stitt <justinstitt@google.com>, david.laight.linux@gmail.com, 
	akpm@linux-foundation.org, pmladek@suse.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-doc@vger.kernel.org, bpf@vger.kernel.org, linux-modules@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 4:15=E2=80=AFPM Samuel Wu <wusamuel@google.com> wrot=
e:
>
> /proc/kallsyms is the primary interface for userspace to query the kernel
> symbol table. However, resolving even a handful of symbols or addresses
> requires reading and parsing the entire text file, which is often several
> megabytes and takes thousands of read() syscalls.
>
> This patchseries adds two ioctl() commands to interface /proc/kallsyms:
> 1. KALLSYMS_QUERY_BY_NAME: Finds a symbol by name, or by prefix with the
>    KALLSYMS_QUERY_NAME_PREFIX flag. The default is to search vmlinux
>    followed by modules, but userspace can specify a specific section with
>    the optional query_module. Each call returns one match along with the
>    match position, such that subsequent ioctl() calls can continue with a
>    (position + 1) call.
> 2. KALLSYMS_QUERY_BY_ADDR: Finds the symbol that covers query_addr. A
>    caller that needs an exact match can compare input, query_addr, with
>    the output, sym_addr.
>
> Both commands fill a shared struct kallsyms_query_sym, with fields:
> address, size, and optional name and module buffers. Buffer lengths are
> in/out; on -ENAMETOOLONG the required sizes are still returned. As with
> the text file, return values adhere to the same permissions (such as at
> open() time), otherwise the ioctls fails with -EPERM.
>
> For version compatibility, each struct carries its own size, so the
> command values do not change when the structs grow.
>
> libbpf uses KALLSYMS_QUERY_BY_NAME to resolve typeless ksyms. It matches
> exact names plus "<name>.llvm." prefixes, as well as indicates if there
> is name ambiguity; this keeps the semantics identical, while still
> getting the performance benefit.
>
> 1. libbpf typeless ksym (8CPU Cuttlefish VM, BPF):
>    Metric                      Text parse  KALLSYMS_QUERY   Change
>    --------------------------  ----------  ---------------  ------------
>    Resolve 11 typeless ksyms   152.6 ms    4.41 ms          ~35x
>
> 2. Perfetto symbolization (8CPU x86-64 VM, 175k-line):
>    Metric                      Text parse  KALLSYMS_QUERY   Change
>    --------------------------  ----------  ---------------  -------
>    Init                        131.0 ms    0.04 ms          ~3000x
>    50k symbolizations          28.6 ms     3.5 ms           ~8x
>    traced_probes VmRSS         15.0 MB     4.5 MB           -70%
>    traced_probes VmHWM         23.7 MB     4.5 MB           -81%
>

The series looks good to me and numbers are pretty great, looking
forward to be able to use this everywhere.

Not sure which tree this ought to go through, though?

Either way, for the series:

Acked-by: Andrii Nakryiko <andrii@kernel.org>

> Note: Main reason v4 numbers are slower than v2 is that ambiguity
> resolution in libbpf requires extra ioctl() calls.
>
> Patch overview:
> - Patch 1: register existing PROCFS_IOCTL range in ioctl-number.rst
> - Patch 2-3: Add linear scan for modules and BPF JIT symbols
> - Patch 4-5: Add ioctls to QUERY_BY_NAME and QUERY_BY_ADDR
> - Patch 6: Document new ioctls
> - Patch 7: Sync new ioctl UAPI definitions into tools
> - Patch 8: Add proc selftest for both ioctls
> - Patch 9-10: Use QUERY_BY_NAME in libbpf and add BPF selftest
>
> Changes in v4:
> - Added linear scan in bpf_kallsyms_query_name() and cond_resched() in
>   kprobe loop (per bpf-ci)
> - Renaming few functions and variables for consistency with existing
>   convention (per Andrii and Petr)
> - Return first error in kallsyms_copy_sym_to_user() (per Andrii)
> - libbpf: dropped the local #ifndef (per Andrii)
> - Rebase patchseries on bpf-next
> - v3 link: https://lore.kernel.org/all/20261113221248.3535369-11-wusamuel=
@google.com/
>
> Changes in v3:
> - Add new and missing ioctls in ioctl-number.rst (Randy)
> - Split into two ioctls() BY_NAME and BY_ADDR (Andrii, David)
> - Add shared struct for both commands (Andrii)
> - Add optional name and module inputs (Andrii)
> - Encode size 0 in commands and keep the sizes in structs (Andrii)
> - Add an optional module_filter (Andrii)
> - BY_NAME searches vmlinux, modules, ftrace, BPF JIT and kprobes (Andrii)
> - Add one-by-one pagination for BY_NAME (Andrii, David)
> - Add prefix matching (David)
> - Do not return hidden BPF JIT symbols (bpf-ci)
> - libbpf: retain semantics (match ".llvm", fail on ambiguous matches) and
>   fall back to text parser on error (bpf-ci, Andrii)
> - Added module_kallsyms_find_name() as a separate patch
> - Selftests: report skips with a reason (sashiko)
> - v2 link: https://lore.kernel.org/all/20261023001603.560210-8-wusamuel@g=
oogle.com/
>
> Changes in v2:
> - Replaced the BPF syscall approach in libbpf with the more generalizable
>   KALLSYMS_QUERY ioctl() on /proc/kallsyms, per Andrii
> - Added KALLSYMS_QUERY_BY_ADDR for address-to-symbol lookup
> - Added proc and bpf selftests and procfs documentation
> - v1 link: https://lore.kernel.org/all/20261009130708.1370675-1-wusamuel@=
google.com/
>
> Samuel Wu (10):
>   Documentation: ioctl-number: Add PROCFS_IOCTL_MAGIC range 0x10-0x11
>   module: Add module_kallsyms_query_name()
>   bpf: Add bpf_kallsyms_query_name()
>   kallsyms: Add KALLSYMS_QUERY_BY_NAME ioctl to /proc/kallsyms
>   kallsyms: Add KALLSYMS_QUERY_BY_ADDR ioctl to /proc/kallsyms
>   docs/procfs: Document KALLSYMS_QUERY_* ioctls on /proc/kallsyms
>   tools: Copy KALLSYMS_QUERY_* definitions to linux/fs.h
>   selftests/proc: Add KALLSYMS_QUERY_* ioctl tests
>   libbpf: Resolve typeless ksyms via KALLSYMS_QUERY_BY_NAME ioctl
>   selftests/bpf: Test typeless module ksym resolution
>
>  Documentation/filesystems/proc.rst            |   9 +
>  .../userspace-api/ioctl/ioctl-number.rst      |   2 +
>  include/linux/filter.h                        |  11 +
>  include/linux/kallsyms.h                      |  10 +
>  include/linux/module.h                        |  13 +
>  include/uapi/linux/fs.h                       |  58 +++
>  kernel/bpf/core.c                             |  25 ++
>  kernel/kallsyms.c                             | 357 ++++++++++++++++++
>  kernel/module/kallsyms.c                      |  57 +++
>  tools/include/uapi/linux/fs.h                 |  58 +++
>  tools/lib/bpf/libbpf.c                        |  69 +++-
>  .../testing/selftests/bpf/prog_tests/ksyms.c  |   9 +
>  .../testing/selftests/bpf/progs/test_ksyms.c  |   4 +
>  tools/testing/selftests/proc/.gitignore       |   1 +
>  tools/testing/selftests/proc/Makefile         |   1 +
>  .../selftests/proc/proc-kallsyms-query.c      | 248 ++++++++++++
>  16 files changed, 930 insertions(+), 2 deletions(-)
>  create mode 100644 tools/testing/selftests/proc/proc-kallsyms-query.c
>
> base-commit: 595782f6799a3eeed50b3dd1fb954cc8ce3689ac
> --
> 2.56.1.911.g883d8bcb20-goog
>
