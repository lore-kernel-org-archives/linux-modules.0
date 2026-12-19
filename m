Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663396;
	b=rZs3UWoX6WWolt+sTSKCzzQpGwnvukiTLOBFO8uVSd8vtnhpRosJAK9aUX9KTBwWnI39
	 8T0pNR1o0MarzXtS2OX5TMHcubrpUxIdIojA1Bx4ETloJ3pbttKNMZltJfUnH/PwmTCmY
	 WZmhp8Ij+AU1B/AflgniBxufInHz37QtzRVw1qxMp7ozwHrfRkoqA9TyK/PeYw9Eil6rI
	 2/yOOiGdcOD4XhV7+YOsQMR6cDNpAwJiwBNif2T7cgwXWrChn1uqqnOMM2PrUmyWWkVCz
	 cmU3r/rRwan7S8mRwmFldgHp665MKbCyPkj9a8a08ymSPXANWfNg09B6VYVoaD3POaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=iArmiSglU9/3ksaKCji2siJazi/qRmHycqd3ZUd4AlI=;
	b=JCwCAnxfKsxTfyN0SN8kTJFYtHW+cy3DgPdcqfCDl3WFhC0X3lhI4dpQKjBr9jyszlN3
	 wvw06BOFntyVkjIDTGbg28fo2RUojWkbjQ8RdPPsn8qiM+NR9jfj/PVxj0AyZka9/HTID
	 YZEaviM+7SG65x+IEXuOpvbnKRoC0JTbDzegaXSN+QbCuq9DSBUbkIE6N5SgrOalqsrIN
	 d4Fb9p8NU8Qy1lRSCI+3Ex61eA4LH8su+EykqxPy3DPWNDgCi+bxxpEkEtb3h+GfRXJil
	 uRwuSuw8tx7E9DSt7ebJMyB6e8AqCGHRhPM9eF9sjEeBSMM6L2CL8+XiuPjMpldaSOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rRs/BS0F";
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21EF9606A331
	for <linux-modules@vger.kernel.org>; Sat, 19 Dec 2026 06:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21EF9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rRs/BS0F
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f038c6f3beso948912e0c.0
        for <linux-modules@vger.kernel.org>; Fri, 18 Dec 2026 22:56:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797663395; x=1798268195; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iArmiSglU9/3ksaKCji2siJazi/qRmHycqd3ZUd4AlI=;
        b=rRs/BS0FS2/0paA1tfhbC48ilB1AIihBghHiELjQ4RpTfZc5KL8YUFgPEYNzGWtxD+
         TIylVhWBTafyzztHbUOjzQUBMEaynGL3rX7WSF/5W6jIcJXh0OuPwE9oD/b2NcxjjFzC
         AFVxxyQcAt46IihD+J+ebZ2biABzuS4MyIQrqEjH746W0aZILiJNeRvK3se7vtpqmR1L
         80j44xu80/eExnzg4TFDrrRfgMyGE2QmjnindxLexx8gn+odRuI/zhahAKnX66toowZT
         63O13fnaSwV+DphQeFO3PD2waWT8CdZ42Cqm2HsgDVORJadzW4dtIIvJMmiwHFamHDqt
         xn4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663395; x=1798268195;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iArmiSglU9/3ksaKCji2siJazi/qRmHycqd3ZUd4AlI=;
        b=uzSJNnnP4RZoQnzg5Y6NWzus0OpZ11YTnQVdsi0gGvVtnyIrqoxdzTNpJRAB9x8GMn
         770s2004LOar+Q55cM9eiOGwit3bAeFzxia6iy5PuFEXnssT+l0h9GKHi4ESmtaeJj+k
         hHm1pu/Re+FeftX/Mdkj59vNZp9v2uWWU5FoY4Y2vDGypwQTPnReIkF1HjzexBsnLGNf
         iUtgQyM6CN2DgQpXQDuIXmRsZYJrTHqJkSMGxIWjxxbOULS7FAi9KkseaYPuPXyNJk7U
         dpyO21KDOejNFV1lQq1t7PI8UxdASHQgtV4xxet+BIwcbnbZG/C1ZVo717PwgDvOuwXh
         xvAA==
X-Forwarded-Encrypted: i=1; AL+hErF2wb8uUHHyc1aoSamzRbQKUJrLjI6nYRb7VoI85VUCOOS3K6T38VmruOAIGVhCES7SLOjOzCPpVxtQNVZY@vger.kernel.org
X-Gm-Message-State: AB4q+uG/7oAGPTp4Sg2Q30dSuAIa42k9Lb/7rF+CkQVnliHNPdozLYSu
	NYWFY0nZG/cI0KEqyYlEl908tvQwihrqpfdizmUdN4MTLiv78rTYdcmO
X-Gm-Gg: AZFdTZfhkpM2wn8OA2Rph3yueY0EvG/CeAmD/q/QbT5gJMY3xm4owXR6eGutrmLb50g
	o4pFuyc0aEixaegYDrmVZh2BODXa3mVByRe6difuE4TwII2UGzFCgZlxDziMPbU9qCBtAxjBJOv
	fxjj5Mz8KEqmixht4cne0/4hXilPw/cOfPghkONSU404nGXMjuMJyKitnLw4EDN4AxdbYnMaSul
	lxYycAVhBRTtllnlEoKtvpX+LfhpgisX2p4WMW5gemXwBhprbdF4nXZXSrKbrJufM85JfICCAnl
	to+b8kubEotje7ug2mRsW2ESR+6k8Zt7IZ/qEvSvB+cLlKyguIgcUNFWF0IQXFRa8KiwQ2fokNz
	YMwdsLEvnKrMH30tMpEaRMturMqc8ejWO1FCJmxzJl8s61dOjf6dTGuS8jQWdz7nG1jBp3zPX5L
	PkiOsQFMIstZxj/1rtByTwpcvcSLXN66Bxn6yBlaWRUu/qwmIy4ypy7U9PU13WifxNJJ2Tw67LZ
	1sPeo36FAEbGf50FRuTKp/arR9LFdYtJttfgpjY+rCBXl65pIbjnyjQlak2BGC3JzIr0YtFEnY+
	CdmC004++1gd0IPUhFRgHo1uW5yfsAy9Wyr2s2yQ2ochrUI7gPyYC7RABZ0iMF1LJOfFIoFSWcZ
	BknXuCBZmjShI/3/sx8cM6fCKmoMjuFQGxfY0xneeZImeOqt6DaSv2S+vLUF+6IP7ygf46/WBTE
	BL
X-Received: by 2002:a05:6102:370e:b0:7db:b809:81f4 with SMTP id ada2fe7eead31-7dd930943b5mr123605137.25.1797663394907;
        Fri, 18 Dec 2026 22:56:34 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359247d3asm245741241.8.2026.12.18.22.56.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:56:33 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 22:56:31 -0800
Message-Id: <DNOIHL82V5AX.AEYTVNQJO339@gmail.com>
Cc: "Aaron Tomlin" <atomlin@atomlin.com>, "Kapil Vaswani"
 <kapil@presceralabs.ai>, "Andrii Nakryiko" <andrii@kernel.org>
Subject: Re: [PATCH] module: Ignore SHT_NOBITS sections in
 any_section_objs()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Piyus Kedia" <piyus@iiitd.ac.in>, "Luis Chamberlain"
 <mcgrof@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>, "Daniel Gomez"
 <da.gomez@kernel.org>, "Sami Tolvanen" <samitolvanen@google.com>,
 <linux-modules@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <bpf@vger.kernel.org>
In-Reply-To: <20261208174344.478067-1-piyus@iiitd.ac.in>
References: <20261208174344.478067-1-piyus@iiitd.ac.in>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 08, 2026 at 09:43 AM Piyus Kedia <piyus@iiitd.ac.in> wrote:
> Only a caller with CAP_SYS_MODULE can load such a module, and with
> module.sig_enforce=1 an unsigned one is rejected before it is parsed.
> By the code, without KASAN the copy reads kernel memory outside the
> image and oopses if it reaches an unmapped page.

That's not a bug. The same module can run any code in the kernel.
The loader trusts ELF after the signature and blacklist checks.
find_module_sections() runs after both.
See Petr's patch in modules-next:
https://lore.kernel.org/all/20261119-module-elf-validation-v1-1-69a74a84552c@suse.com/

pw-bot: cr
