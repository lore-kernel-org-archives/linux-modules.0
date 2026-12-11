Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968419;
	b=X0eLnmNuWUQRUqhdGq/JCPvUZIHE44p9XPCNJDVD8kCuSAJCyNsPggQHDoj0C9eD7s8p
	 knEr13btSZtMvg5gLb2Pg/fIFf+xI2h6iFZbB+AQ8jii7x5FYkf2lXHxDiGO3QJVHEjhI
	 cynvVrjVKPC07gU/ICsAKxtjlxqhgvrJv7LQRoVOiRX41YVa3JX44AsWgHRM2x+jVNJnL
	 DDccHshSurBUQtqrAuBe4bFOstINopEvZmVYh4gy2CmBiNnloj/+l05aMEbaqa11NVa9o
	 kP0JYDbppH1LijPl3tBssTHzfhvp1krAFh+EhMyz/jLnFlD9Y6WG4b7atQ8WN3f2+Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XJCNkPMiZRblgFvsjNn6Ed37RNVRTZhErF4Uq7F8ieQ=;
	b=QL1pCr805eUYsB9ZhF3sAAiNN73gDmjvtRl/GcyzPykj88Rqjq/5zA8c3xsZknPQ7QtD
	 Tba6QALIYugfAGVIL2tuL4Z+8GwZe3gPxZLhXDp80wQpZNZ6YrWKxT9ICvUK7uSxp2jJV
	 QYNhpJ4r6biWTeWTOVVd8tOTpjxtw3PLrvQ/4dwjK7xDCVbIM26bKZMr8Gi+V/NsaWbGd
	 ZjArBH1eA0PAQs2mUP8Dk1W2F8FtNPRyPfGZepDXDiZQG2TXI6h9/1c8EIpDjzsJ35tFn
	 Gfb5b1dAAWHaWisMjWE5SbaBhsS20d2y10t2rAQ+vhAkLeeRbvmawJoF5okhTFnmdDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=osandov.com;
	spf=none smtp.mailfrom=osandov.com;
	dkim=pass header.d=osandov-com.20260707.gappssmtp.com header.i=@osandov-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="JoKaZ/91";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39B0606A32D
	for <linux-modules@vger.kernel.org>; Fri, 11 Dec 2026 05:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F39B0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=osandov.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=osandov.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osandov-com.20260707.gappssmtp.com header.i=@osandov-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JoKaZ/91
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b5912156e9so66526a91.2
        for <linux-modules@vger.kernel.org>; Thu, 10 Dec 2026 21:53:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=osandov-com.20260707.gappssmtp.com; s=20260707; t=1796968418; x=1797573218; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XJCNkPMiZRblgFvsjNn6Ed37RNVRTZhErF4Uq7F8ieQ=;
        b=JoKaZ/91hg3xwiCdzzktY3PvTh1HbULYYTuRsXwb813zgyzTyZZ7prbhF+cZIZvoIF
         V9UdB1vmw8FBXAOv6iJrcZBM4MDrvTYejD0ASvtLwg8Q370J3rJKe7NSBcAUuCM1iGp/
         fdpcusaaVyBFtQ8wBA2IY26bJamssvoz57neubVkPjAcFMUlOtF7xAYmBz5BiTgF2pcO
         vnvDfh5lP4d/uyTRWZlf7n85lDvtquOdOyhQ5z2FusBq704oCDjJTsjnHkiZ+pJcLpz2
         iUY/S3stQEJGVV5xRniddfmf0NgGV1gIxjV7V9n4b0LTs58ixSjMOfQgm1uhZXmVzlN8
         /1mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968418; x=1797573218;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XJCNkPMiZRblgFvsjNn6Ed37RNVRTZhErF4Uq7F8ieQ=;
        b=00wQh/LhINBVzmSF6UjjMUQWrdhmx5N+wD3nwfbGwcEOcExSPdr4+EaR+Q6sstOnHP
         gfrSvIxKluQO1uZFnLsGd2Qa5ngzi1EhUB/l2tdUkgrQTkdiUcnd++YiZ/vF4BN9tCLj
         I65YCFDYWDogV8q9kRjL8GNQv2XkALeNyeks21h8jiR/nQFLF2k+3GZshXOhjeWPt84t
         PCyWXcZgbQW5+nygFrPp2mnhQQvh8C1hL5iXJkSt0C7h5shsCfSvjYUI367nTTx3VfDn
         QSfxLlE8sU5QtQbFPQ9fyCOBywoET29+b+hBebUVmrWvUnwy9d8732MGv/aWJ1Lwdisk
         7fGw==
X-Forwarded-Encrypted: i=1; AL+hErHWuX2q13Z8y5so7cHGrDgtRur+hbGqX2jxKeM7jmFHUVfG30bNIATX/CAAWCEEINlm34+Ys0WxqMYaLhnP@vger.kernel.org
X-Gm-Message-State: AB4q+uEegnWkNG9v99Kz2jgN0KPqYurRuahh/7X2K41zM2YWf35ai8Vw
	VeYWW1ITMh8nYiqAZ2BDATq99QSXqlyCM+0V/r0vtgZ0dbEwmzPh4bpIajOmyUfZbaY=
X-Gm-Gg: AZFdTZejdrjJHAXA3yCikSXivzqEuDRDA/usOkJTtrAClpNxvlbd7+78ebHOvnKN29B
	ECozo0Uq29yjviSmvdwHHLTRMADme2fd27WR9eawGugOIZeo/SqE8oO6PZZ593WsOAc5/wXDP5T
	QXO72ajAkntUWuS4LdJ5dej5zNnqLtibzCjlyB/7EzWjCNNHtqhOzHmC8lCQ0vQz4e8QdGCfqhZ
	l1PbL8iKVoTuBfCcqXjaGbmW0+SK1xk1HOoyhQS/3kHadzPQ5bQ+++5qcm+huRcRMdWHOFf1R8R
	tPxeKNs2dSb6WuwoWsOtDd12ixLZv6qMLbDP+DgNGoBNIZdIbsg14cJDO4bBEpgWq3fCrmhqsm6
	MxcJf0gA2XT23phRsdSL20ZQHYVS2vpz7rF8aKEubN8EYtKVi0b/b8h1dW2tLYQ+b5Wh/AYCA+y
	gz++haS+kVCt9uwoc+78fRDaAjmdAroHZ7Jg6NSA/Bwa6HeQLfXsMOnvpBfHwpgxVTm4bg5qj1C
	HcRvn2SYcums9cKwZgwoC+MgvtSBa+FTK/tqBou0qTOubRwyOpxtnyFR/kNMJa6DHNIoycudqUE
	do+fDCI/XuIsETzcJ5Anqs5wmp0aT1FfbuI/NcOh2LvFXeVZHccTyYmZey3ujJ7hE6hG0ULV2m1
	GsdQtdQ6bLw8gZsEhCUy58iwbaX7GmQ6CavF8JXB9Kou1plmMddysK87gt8S3PekKD5zXXLxt4z
	efRg==
X-Received: by 2002:a17:90b:5244:b0:3b5:29e:11bc with SMTP id 98e67ed59e1d1-3b8ba9d72afmr2174327a91.6.1796968418321;
        Thu, 10 Dec 2026 21:53:38 -0800 (PST)
Received: from os-N5J97HY9XQ.tail2dda0.ts.net (c-67-185-21-237.hsd1.wa.comcast.net. [67.185.21.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf00470fsm1628229a91.5.2026.12.10.21.53.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:53:37 -0800 (PST)
Date: Thu, 10 Dec 2026 21:53:36 -0800
From: Omar Sandoval <osandov@osandov.com>
To: Stephen Brennan <stephen.s.brennan@oracle.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Andrii Nakryiko <andrii.nakryiko@gmail.com>, bpf@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-debuggers@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-modules@vger.kernel.org, Aaron Tomlin <atomlin@atomlin.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Daniel Gomez <da.gomez@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux & module
 BTF
Message-ID: <axuP4PQ4-RUCh1NV@os-N5J97HY9XQ.tail2dda0.ts.net>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
 <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
 <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
 <87bj6t3tbt.fsf@oracle.com>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87bj6t3tbt.fsf@oracle.com>

On Thu, Dec 10, 2026 at 10:04:54AM -0800, Stephen Brennan wrote:
> "Alexei Starovoitov" <alexei.starovoitov@gmail.com> writes:
> > This Message Is From an External Sender 
> > This message came from outside your organization. 
> > Report Suspicious 
> >  
> > On Wed, Dec 09, 2026 at 03:14 PM Andrii Nakryiko <andrii.nakryiko@gmail.com> wrote:
> >>> Let's put the VARs into .BTF.inline instead.
> >>
> >> two different data sets for two different use cases, is it really a
> >> good idea to lump them together? I'm trying to understand what's the
> >> really disadvantage to separate vmlinux.global set of BTFs, and I
> >> don't see much. why not?
> >
> > In my mind BTF for inline and for globals is for user space debuggers
> > or in case of inline for libbpf re: Jiri's series.
> >
> > The kernel doesn't use them.
> > So I don't buy size concern of combining two together.
> > 2Mbyte or 13Mbyte mmaped is the same thing for user space.
> 
> This doesn't account for vmcore/core dump debugging.
> 
> If you handed me a vmcore from a kernel with this patch series, I would
> be able to use drgn to debug it using just the vmcore file, without any
> external resource like debuginfo. Nearly all of drgn's built-in helpers
> and scripts would work unmodified. But they key requirement is that BTF
> global variables MUST be in the crashed kernel's memory (and thus
> included in the vmcore). This is where the size matters.
> 
> If you're a distro who wants to have automatic kernel crash
> reporting, you want BTF global variables in-memory at runtime. That
> simplifies everything: you run a drgn script on reboot after a crash,
> collect what you need (without requiring debuginfo!), and send off a
> crash report if the user is okay with it.
> 
> If you want to skip vmcore generation and just generate a small crash
> report in the kexec kernel, this is important too. If global variable
> BTF is already in the crashed kernel's memory, then you can run drgn
> directly from a crash initrd. No need to mount filesystems to search for
> vmlinux_btf_extra.ko.
> 
> The inline BTF, and the other extensions you describe, can be useful
> additions to the debugging, but not truly required for the basic
> functionality of a debugger.
> 
> So the 2 MiB is much more attractive for these distros, and it's the
> minimum necessary to unlock such a feature. The 11 MiB is still useful
> but could be left up to the user (e.g. GLOBAL=y, INLINE=m).
> 
> Thanks,
> Stephen

Alexei, FWIW, this is exactly how I'd like us to use it internally
(build global variable BTF into the kernel so that it's always available
in the vmcore). I don't have a burning need for inline data, so it'd be
dead weight to force them to be together. Not a big deal for typical
servers, but for distros, GLOBAL=y, INLINE=m would be a reasonable
default.

Thanks,
Omar
