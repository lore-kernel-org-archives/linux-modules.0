Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922598;
	b=U9DEHZ3tX6UFFoXEzzGaupCI/pc7CCA+3bEZ/BMBS6/H81Uukrf0WoMqtOBKruxg56qP
	 VVitfFMWuinmvIbQtXTEjH0jc6T2Rp8MWa/2AXS/yPRZSxZzvVgVf5sAneVwIahqnQQvj
	 Rwg9SzgkGY/maMygpx6PyXgttun8NHobcypNFgpS+cjd50Xwg4XvPJNk4uvuvpiGytfYW
	 9uLU7Pj2FncL4B8E7EekZwB3kZYjuP2T+toYgjbOBF18+9l01ibuxpcBzzaNLg54ZRXsc
	 CE7+/qBMKjbaKFwhK547WeH0m08wMRpluEbQ+q1VF1DJ3XfIPsejtryzFK6JkXSvewQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4pLKLSO2Mzc2imA8AKUfrRgxdS+TkEcM6CJcQqdG0eM=;
	b=HvBwR8XxDZXJFNoMbHlr7CSxzjSkYjMGVCGG+EI4pBFFPv26njs97qO67Sv88VAisAGz
	 thLCU6q5lhUIf8b7YQYJKafyFeMe+A+xzvdGqStapuze/5NmPbKzqmXBEoM32HBC4q6I4
	 ZDbcXkvq9QqsNATYIdIAJ2rV2UvBsKllIhxvurb3cLJPTZ0UAAiNC/xA+Lkwm6C5NBfa0
	 9uj44wwlBjBxYWch9iykkyAdMfUwvHu/aUMGBrrYFWsF98mX/NADSXz1Yn7vLWvvWdJhm
	 rodQOzcY4QkhW6XyHwjby73dFNSdWeTpgiXle7LX0vsfHr+AmMJhbU9zqrR8sid3xTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lUxb269Z;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05933606A31A
	for <linux-modules@vger.kernel.org>; Thu, 10 Dec 2026 17:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05933606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lUxb269Z
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-4adea5b7a2fso367904fac.2
        for <linux-modules@vger.kernel.org>; Thu, 10 Dec 2026 09:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922597; x=1797527397; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4pLKLSO2Mzc2imA8AKUfrRgxdS+TkEcM6CJcQqdG0eM=;
        b=lUxb269ZtKIL65jh8rGtuwvwLzf2ntkWPaO1TXAj4+rNzxbYaWgZYasMMaNQC9kLAf
         Bn13na6MK48XhQR17iRt52rjjnnPXUrR2vUsxx1afT8Dz0OJtkmmVGgTzjK3PXyQWLhq
         ArW5deOwfEtlMMHl0jrq//KgREn/7RbW4d0b3nzo0rdXXglfUfcQfjdOZ4l9yDBc6bAI
         R3OCFXt9CBpJ5txPhQo9Ka8dTtFPm/668/0Od8N3P5BdWfHva2BXIwPXWUePjs8WQ6kT
         MZTM1VBtHsV14wXL4oPZDrRTe+VTIMWj5SfzTXpRsmNU0JZV6a4hBJ45tn+TB4PDSslR
         ZZpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922597; x=1797527397;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4pLKLSO2Mzc2imA8AKUfrRgxdS+TkEcM6CJcQqdG0eM=;
        b=MdlE0xpWTMvT1v8a2fmRvi45uDi0GuYLGCvE6dZ1bEi60xTZasuap6VxbFfiiCsh8W
         2+gxNop1vAKMdW/IWsoCqLMg2Q2hg8gXj2UhI5L8e4tS6kX0tfgRLCDAQu6iiJvORTY3
         UIsMd3/nFDs6skUJKDtfEm4JOdxWdzLp7hMWdve2Wa7qY1RfmpEWf7pybSOiwicUD+qe
         bsjuvO8o9v94HI/u2Y6nUj+TtGTxxO66BCMvMHwcCLTkXHYWBEP1d5If6hU8PfdumQdh
         PVJbt0N/XntmGFaNpSzo1dyOsdO9jQnx5vf7dBwjBuT5mVQplZ2gNPpoL3GJtifVyX/s
         gpkA==
X-Forwarded-Encrypted: i=1; AL+hErF1RswjPSKDi/TqR3glZc1yEOpIfKuQedKf3j1A9fryT0fsyUw3aPf5/yXze+wCRp+yDLqSnc51QRLdGBal@vger.kernel.org
X-Gm-Message-State: APuU4Z+m4ybgKxb/tOOtL8mNC7Cisxnalp8U2PSsuOw0ONQpJOuSl5CU
	FFJmGiUB2KGgsJnAS6klua2+9+FSUK/dRfZYGSV1HAJFkVv6tcJ5ihSz
X-Gm-Gg: AZFdTZc3oXHTiQvMihErirFlncnMNfQSn7CHvA3wSi7wAn6tLvn0RlPnFFt3JVHJJsl
	bNAsj8Wje6FKbljka/3hvo8AZPFxoD5LrP3QN/VrmFrqUVlPODVdSj07Gc8WADEvHPhLS6BNce1
	rbRtV8knI8qycMqCFsr4VsDSZmWz6jPhVz4LAS1/LGfOU07OfUhv11dmvH1UaSpXL5pDlpNkHqq
	U5G3WcDG8MicIARxBFPcDZ/eidIvvHAoNxgrTCRHwGlivy9u/ghpCkSsfnehgQh9qQL/wb+V2VB
	Rw7nt2MLgGiDVzq4KHwUfCHRVyLEXw+i7TiYfffwI5sbs+yzNVGeONQBdqa6IVMcz4Xh4z98yDA
	Poio4mhVUiJU4snFXk6xQ97CqDG8pvke+yimbnZzjuSBZJtiukyS+HvpxyXoBl05VD+9IJ4Q+rp
	0ktVqzf04MmTUmnjYZaCBpDdCLCKVxNF+bw/I9JkWdLl2+sUhs7IG4u6zPG7ewmJ6Dk8Nn2Sy5F
	8+98mak+8mK8deqI5MN+AFpHkMjqf/gyI8pvazqoYwhVeYXjiI2Lgy5QnFXHB6Ah3zfN4KULdtN
	ExOixbT7s3LaYCWV6YyDf/5NVbMa2bm51WRvNO/Nv9K/EiQQ49Ml/jeRw1o1Ainlcr9r+HwzMtM
	KFbART19TVk4sZu6rj4kd5pdktVkeZ9tn7ienNov+QE8LSliGX9/oyWaFjw6Deg==
X-Received: by 2002:a05:6870:511b:b0:475:e2e9:4f4b with SMTP id 586e51a60fabf-4f513cb0ccfmr5113104fac.25.1796922596609;
        Thu, 10 Dec 2026 09:09:56 -0800 (PST)
Received: from starship.unifi.local (107-216-42-6.lightspeed.austtx.sbcglobal.net. [107.216.42.6])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c0647f2bsm4621568fac.8.2026.12.10.09.09.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:09:50 -0800 (PST)
From: Lawrence Lin <deduce@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Lawrence Lin <deduce@gmail.com>,
	Petr Pavlu <petr.pavlu@suse.com>,
	David Laight <david.laight.linux@gmail.com>,
	Stanislaw Gruszka <stf_xl@wp.pl>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Aaron Tomlin <atomlin@atomlin.com>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Yaxiong Tian <tianyaxiong@kylinos.cn>,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Mitch Hen Chez <mitch9654@gmail.com>,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] ftrace: Drop weak function locations of modules when loading them
Date: Thu, 10 Dec 2026 11:08:45 -0600
Message-ID: <20261210170918.983659-1-deduce@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207133246.566a3ae9@gandalf.local.home>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com> <20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com> <axbZLf14HnDcko0K@wp.pl> <20261207181941.3384cac2@pumpkin> <20261207133246.566a3ae9@gandalf.local.home>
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

On Mon, 7 Dec 2026 13:32:46 -0500, Steven Rostedt wrote:
> Now, I forgot what's the issues to doing sorttable and removing weak
> functions to module code at build time. That would remove the need for this
> patch set.

Petr suggested the same on the v2 thread [1], so I prototyped it to have
numbers next to v3 before sending anything else.

The prototype is a small host tool that Makefile.modfinal runs on each
.ko right after "ld -r". For every relocation of __mcount_loc it checks
whether the target lies inside a function symbol of the same section,
which is the rule sorttable applies to vmlinux, and if not it turns the
relocation into R_X86_64_NONE, so the entry is still zero after the
module is loaded and ftrace_process_locs() skips it. On the kernel side
it only removes the per-record check from ftrace_module_enable(), that
is, the deletions of patch 2/2 without its additions. It is a separate
tool rather than a sorttable mode only to keep the experiment small, it
handles x86_64 only, and it was written with an AI assistant; it is not
meant for merging as it is.

Three kernels on ftrace/for-next (976c208caaf2) with the same config,
under virtme-ng on a Ryzen 7 8745HS. Time spent in ftrace_module_init()
plus ftrace_module_enable(), taken with ktime_get_ns() around the two
calls in kernel/module/main.c, median of 10 loads of each module:

                 for-next        v3    build time
  amdgpu          16.3 ms    8.1 ms       5.7 ms
  xfs              6.1 ms    2.3 ms       1.5 ms
  i915             5.6 ms    2.9 ms       2.1 ms
  xe               5.1 ms    2.5 ms       1.7 ms
  nouveau          3.9 ms    1.9 ms       1.4 ms
  btrfs            2.1 ms    0.9 ms       0.6 ms
  radeon           1.8 ms    0.8 ms       0.6 ms
  kvm              1.8 ms    0.7 ms       0.4 ms
  mac80211         1.5 ms    0.6 ms       0.4 ms
  total           44.4 ms   20.8 ms      14.4 ms

For amdgpu that splits into:

                 for-next        v3    build time
  module_init      5.7 ms    8.1 ms       5.7 ms
  module_enable   10.6 ms   0.07 ms      0.05 ms

So both get rid of what the enable-time check costs, and doing it at
build time also saves what v3 spends on zeroing at load, 2.4 ms for
amdgpu. The tool takes 4.4 ms on amdgpu.ko, whose "ld -r" takes 1.3 s,
and 39 ms for all 52 modules of this config.

With the modules as built, available_filter_functions is the same for
v3 and the build-time kernel, apart from the function v3 itself adds:
the 18 placeholders of kvm are gone and nothing else changes.

They differ on a module whose local symbols were stripped. After
"strip --strip-unneeded" amdgpu.ko has no symbol for 8234 of its 15957
ftrace locations:

- for-next disables those 8234 records and lists them as
  __ftrace_invalid_address___.
- v3 zeroes them along with the weak ones, leaving 7723 records. This
  is what the sashiko review of v3 pointed out.
- The build-time kernel keeps all 15957 records, as the weak ones were
  decided before the strip (kvm.ko still loses exactly its 18). But
  with the check gone the 8234 are no longer disabled, and reading
  available_filter_functions hits the WARN_ON_ONCE() in t_show().

So deciding at build time is the only one of the three that tells a
weak function from a stripped static one, but ftrace_module_enable()
then still needs some answer for records without a symbol. If it keeps
the check for them, it is back to what for-next costs at enable time,
and the build step only removes the placeholders.

Before I write a v4, which would you prefer?

1. Build time: I would redo the prototype as part of sorttable, for
   the architectures that zero weak functions in vmlinux today. Should
   ftrace_module_enable() then keep its check for symbol-less records,
   or is there a cheaper way you would accept to keep them disabled?

2. Load time: v3 with the review comments addressed, including not
   zeroing locations in modules that were stripped.

[1] https://lore.kernel.org/all/48dcc9e2-74a7-46a8-8701-6233d251c0ea@suse.com/

Thanks,
Lawrence
