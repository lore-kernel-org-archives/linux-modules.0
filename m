Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797528676;
	b=zjIUtSfNf1YbFGjrflMZn4KTjvUXlvxWMD1OJDw2hzdnJ2N0BFk/o+5tZ0aO076Ef00n
	 CgKiAdFXssJiq1GvCMMn1/Ownu89oFeg8GLL2q1kuctl/M5xagXYhgH2ycgppnYad8EDF
	 01yJk26I51UONxFKDV1HI1xktT3JRWGL9v2Ui+FfJClyie5d9euD78l7HbcpjAyN5h+RD
	 LKAMpEM2c/khg3V2REfuEoFMojZajMYBmeM/WpC0RB+xu/JxuChHGcsUzyQ3NZxMmscvr
	 jG6onT0+/jcC+JnMJEtdXMeMhSKNql/xmqQIwwWprlIC9ZfTebz/HQpbqVTo0aJbw2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
	b=HYK8kLdQFYB+tYfmi1vi4ITHJk7361UFD3kHo0gX6mIZaVBQsQfJLjJlwQKTE3gnAJtv
	 65bhdPzIQT4klqhuxVou3D+hlw8iajGrYSpKzpS1OhJebWWNEwZTQb078dGMyCVf1QzWA
	 CiTECadzsnF5ZkrIJEm28xnHZ//KeX2c/T1W8a8tMYCrHUJXBdRkKGmp2iyIihhZbvqI6
	 wOUtnpJCofz2z3tvUBfNbPJM8VJf3nqmj4vHF9OFrdFsqEyUqfR6pAfWE6aMwV8t9+2Ma
	 7j+m75/n8xOO+zhrYDrlRjCTLhdgpnBjeFB/tkgeRseGrxNZw3fuef2bj3jeezzgUXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aoCJVjth;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E8A606A693
	for <linux-modules@vger.kernel.org>; Thu, 17 Dec 2026 17:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55E8A606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aoCJVjth
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5198302d38so178112366b.0
        for <linux-modules@vger.kernel.org>; Thu, 17 Dec 2026 09:31:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797528675; cv=none;
        d=google.com; s=arc-20260327;
        b=OW538LG1VrtYlUvpzzDSJ2/v9Swwd/kccLO6M4rVYIG8G4ZdgNguGyRPVt/ugcscA4
         JJWsD4ZtIAxjGEE/AooX+5YOn1wrRJr+jGyBxlJrD2dAwx0/ShVbNiPMjE2qb4x56dMB
         R/bW3bfq764cLzaglV6fSC14cfOI90hX27HgTGADWZ1aBsufWfEuHD9kDnyXguKcaBgJ
         QDrwfkrpkNrrVZssQTryRi8DPARdoU56z6IGRGY1wjyFosVqJs4KisuJhU1paqOHiiwp
         JsJFElUUpHIMadoZ2xhMrg33sgVwkRXWcpDlJGJEoceiny7H/3q8o548RYli7uSLqxfb
         kLcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
        fh=ziNMM4oB92xd417CFf2egM7g72HiKc5bdfA/LcyZhhM=;
        b=WWL211S4bASKIhIAJOoEBfM2yc+KoJoBzZR3iGuYPHNNYnKx/GPdl7H/7kkNJPN8Sg
         s+D5zG8W15UqQ7FhYsoySlt/hH9dTsIFvYBP93XFIIC5xDtyUOedYXO5Msc7ikZG1ol6
         vZgPtnISazYHIdNUABDvoS+72SJBGkYz+sKNfqu0cvCDhyC5Ot1GQly5iKDbR8ToC5TQ
         UC4rTMdy767ZUStCWzsRB8YIuX79a2sFYxQfjA7NCbEItYt9MyclTUnL17MYCtcYGbo+
         gHOgTB/v2EB8hmlSlqsvD36WE5QxsOn5HEMcCqOHOIgntvS3hOo9R5RIM+YRioY9vPeA
         aPzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797528675; x=1798133475; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
        b=aoCJVjth0aRjRB/KNE0rrh5sQQqMc4Cje1w4+vybNHP6T33FCLGL2PUmInlhIb4H8D
         hptcbWlNxAzE8Z/CaWPyPmwUCc8NSitEvC8k+HUV9Vxc1h2k+BKc9HuC+zoVq42TNJCN
         B27gb68Ac2RuRWYwiPwyVmhRitmKGyCYTDe0AEPH5MTWW27LVjLpvvNGZ1IvlHi/Vohn
         q/skAdBm/qHfZQ2FkrUTMiEMPVrATy8N+22d675iiS+LKTYIQuaqE7X3uhW0uqmYxgHX
         4lxnwL2K2c8a3CXKnx/TDZWX9Av8WZsqxr7W7/Y6Er0h5r5YX2vb5xPVk7LfvEsjv98h
         VQng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528675; x=1798133475;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
        b=p+6k6kKFMJJEDb/9BHPLjPOY7YwiAcBawu0BvE+ntK62SK+1vfh8LrMl0foCMAroEt
         YUgs88dqvJucQ79YGhhnHZvfliHiyR1PJxS92Jju759SOlAGAVmfPD0rahFXmu3EWiZx
         X5bzHigcLCZq0P8qVi3SFCSBe5L+Ze7tB6dqpvx7unZYWVHkx7pa4DrLvH8vrFFlJ3YG
         mltOd/jFi0/A+JN716L4rRR/3yMwrOMb6A64AvgLRwk0DEkudho5/ZWaCslvoyjxqsAr
         jEHVW0SYT/L3UQiNOkbihnt43B0oLG0UEgSrpMhfrYjBBwLb6+FFnBzdq7dUn4Bai0TB
         MNrQ==
X-Forwarded-Encrypted: i=1; AL+hErHWe3M/sL8qvc4S3+Y4UP2PhJOCZQeD7lbJzD6QCUAvU+GCqitSrHOym7v51dtOSyV5o9x8UWt/rDSh5PO+@vger.kernel.org
X-Gm-Message-State: AB4q+uGQZF6qxNifEk37HA4GwuQ+V8CCcwJznR/e8tJJ4l5uyRxAC+3i
	yWZx18ogZ+zDbxZTB2KAfJzY8RLz34ZuD/+ddFH/gPa2AaajPMdUVQjqYBMHEB3AeTQvWmoVA8C
	x6JU4D6V8/xWSfaYOj48CnWBb83AhPUZKxeuqb9Vz
X-Gm-Gg: AZFdTZcXZuHiVhhgYO80BwLE2nROyszrfUUS3XPsv+VHegPbTyIZMQ7TMJozscojECy
	1Krh7xflsSyPc3HekfpZTVXZ9osSPhSOEyIUTAvY8FL4AmBxeNL9Jygp9V8cs7K2u5WtrPkv/Co
	esESoK8/hUrzSGmqgezuQe+b/DdopztLkHycmXlSxhBzZG6MjC0U61tRLfcd/hvFCoH53QUApEp
	WCbXtor5bAlaSpoyzpnSk0c+P8zIjXVHSFKYUyzOB+c9MBF5xPS9Q/KV151deQeAV/WZi0MYex5
	Luhnqrlfm+6kkqztD0X4ktJYSs18fkKSwR+8sld8xV6u86GSVG2hPOLyOKiNkrDfclcRKqe0Oi1
	sg4xcQDhZkO9swVYNapCEUwv1LmRb4Sul/VFHwdHt+YMukajB2pG5qw/MgDjeSLNfjkYBB1CIet
	YDTEsrVWbYXbFu
X-Received: by 2002:a17:907:3f9b:b0:c55:8918:ef26 with SMTP id
 a640c23a62f3a-c56a375b3c9mr187453466b.36.1797528674005; Thu, 17 Dec 2026
 09:31:14 -0800 (PST)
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
 <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
 <CAG2Kctpx=dB6SvS812Ex+u20MhYqExMHu=jAb+0ix14L3=8HMw@mail.gmail.com>
 <20261210-unbeschadet-vagabunden-trugbild-319ad196026e@brauner> <CAEf4BzbVhQRvc4B8CWjnKKrnRf=vVy2ANmSgsCoA471Ha_2gwA@mail.gmail.com>
In-Reply-To: <CAEf4BzbVhQRvc4B8CWjnKKrnRf=vVy2ANmSgsCoA471Ha_2gwA@mail.gmail.com>
From: Samuel Wu <wusamuel@google.com>
Date: Thu, 17 Dec 2026 09:31:02 -0800
X-Gm-Features: Aa3M54o3g6DF4GvVrw2E5FnHAiw6ydfxfp_fhsxOUdOQMZh0hhl9mnYaFdQxXJM
Message-ID: <CAG2KctpD8h8vZjAhQ8SiQ9eMXJvxTjN435d2GhrP-0oMvtt6GQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>, Christian Brauner <brauner@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, david.laight.linux@gmail.com, 
	pmladek@suse.com, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 10:27=E2=80=AFAM Andrii Nakryiko
<andrii.nakryiko@gmail.com> wrote:
>
> On Thu, Dec 10, 2026 at 2:35=E2=80=AFPM Christian Brauner <brauner@kernel=
.org> wrote:
[...]
> >
> > Let's split it instead. Please rebase 1-6 and 8 onto vfs-7.5.procfs and
> > I'll take them through the vfs tree. The rest can go via bpf-next once
> > the kernel side is in mainline.
>
> yeah, works for me, thanks!

Hi Christian,

Friendly ping- I split and rebased patches 1-8 onto vfs-7.5.procfs in
v5 here (includes patch 7 since selftests/proc includes
tools/include/uapi/linux/fs.h):

https://lore.kernel.org/all/20261211013215.2443888-10-wusamuel@google.com/

Thanks!
Sam
