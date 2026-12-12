Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053264;
	b=VDD9zA7of7vh6LWGasWc4Fa/9SphU4CFZMi7n5muuOvuy/asWJ73WTI3pssz7yobQsMf
	 6caEHVZgUwf2deYra3/VLVm23rc98t+JIyPsAt2JbQ/kc7RyRKYDx755Gseeo2MGRFN7B
	 7cF9imlQvK1a/1b5/z9geIKzYDWdkmiNymZiI7rlddEb28HjPMZt2gtovxRw4P5QUPzBN
	 qLpbK1rfa9Q8W4m4xrs6FiRyGCDQw8y9uXXeGgWiCSS21B+QCGAQUd8YzfQkseGEJdFBh
	 4SjzPuZRkupQEB76HqoJGjz2Arn3nU/J8yGubm+toc+ek2LC1CzLvRzvXgSAFdlHYsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
	b=Tvk4m7238ntsH5lb9+68MZrENoih5smNTqckPAVwU+36cLGwtEoWi2Pxi7uQBXjhsh0w
	 oaStmA1j8kHp/J9Shd97ZWVx3ORnTaVsS0/q4Gb16xqlBahU/n86690CNQq9jkRLrWfm7
	 C+bVga5hp663pTghsuDzZqqLZaOsvm7nOQckE+ml9iiumZAx9QEhDGUee1QXe9qpePVF9
	 /kXgu9xgVVLgItljqC0GJEO2IDhrs+6AshwigO/VOtr0ZzUl8f8ys7qjcC9CJEhDVFWur
	 33cM7zCfP0zlmFm2lZMrD5ZeH8PnaEk307QWFBXmOj96ui6UUsDdYfUuh17JSudQzBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bb9oEZCz;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332FB606A325
	for <linux-modules@vger.kernel.org>; Sat, 12 Dec 2026 05:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 332FB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bb9oEZCz
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7a6e560f580so1170796137.1
        for <linux-modules@vger.kernel.org>; Fri, 11 Dec 2026 21:27:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797053263; x=1797658063; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
        b=Bb9oEZCzCeeGW4clIevc/mUBb+0HgnQDzj9t3EwtLqM73vpohP2LJcetCp91n+1BXi
         7hMhXzCy4TKmhW38YzIHGUMmfXRO70HBbe/clHA8Dt7bKD3upay9oNO9NVvJbA2ikwX6
         OLv1N3inJS8bE02c1GUihBfJhjnEuaNuJXR8nrZ2KPzRIbK/kUuEhpqxA+mOZNZrTYpJ
         Kei2V0hGq5rujpsdSZOj82JrpBtOAfofy5zmFXLoVPTEpykDGCxUKjc1xmyBB8mmuPX/
         UcfhG2mZZQcssiKCg0pW1foV9RkKxCsuhMcw0XoeFfLiMze1javIsl0pXI4ThLUlEnIc
         w1tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797053263; x=1797658063;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
        b=aFfU7SxDDIB5QWmN9Tc+8L0JkPMzWJmQIy/1GOAtgVc5pfSvr1USmsWEPOmKCA+YMC
         owMbi7whOV+wsSeDCojtoFM8gv7bcvV24MapYzKxlC6d2nLZ9jC7ZzNQG8dAmNx/hnje
         nrKrBfr+fghFC9Xq80DRFAVi9Itf0u6N4a4XuX6t0r5r2wcYA0FhbDZdgBUqpueBJXP6
         WOSN5Rv1Z3ejCGj74f1VKCcWaDAxNk6v7Cam7sV0LsPlvlhAlUmK7+WKjTPhpFkXQsol
         yPWfdNTtRLr6yrd6humcMjASuCAh0JatHqCMqiCch6fm29ikToistHX3HUpArrU2+9Fh
         Pulg==
X-Forwarded-Encrypted: i=1; AL+hErHCTnaGyj1FolYgBh+GExdN3Y6cO3hDQwYlk++bEZCCf7uFWO4dbeY0I6URmoi5kGqp2TbcZb667MZ6AFFc@vger.kernel.org
X-Gm-Message-State: AB4q+uGgmYzpgZEJG8eVGDZ+poxRpS1iMXqTb31H4at9Z7ADVBWiH6R9
	LuqjStSHqye39frmD6yS5oiwF5WWXIGKXCLwvCtrpjZa08UckXTfJ9f2
X-Gm-Gg: AZFdTZeMvy0B9KKC+y4+pHmO7y4bBYtzshv4yBIgA+xgy0NnroM0Im36VAYuD+3k06g
	NPPzp7I4m7xLQjDJ1b0CyFf6SHfZhN7QCMQCGo+IaCwBuqY4EJP/dd+YVRk9XNfP4g//abjjIRT
	pYx8HQEkxeNz1W8QKyRxWLhR4ebvh0ZZTnI88Mzfrg08jhsD8l5LvLk/XwfToFbQ/0JqTC+uFaa
	DcmMzKo9O6a2A9VpQ8ShNJvUF0Qis5Icf70QSkZHJ2tc35bRbqKhCLoWCH8o3JVPNUmFlTZSmm/
	Ognkdr5JorxWsC6VwbLpYgcpzwJwzysqM7X0YBJwwbFh3T+VKZdPDA5BLk3F16wBZqzJeABEQUU
	tpuTC1Y958F50hIcn6LE51zZIDPYa6eqj3P9aUCyPxGUTcp4ToZhNYCSn6ek1fRbS1dmJJeZW7/
	+9vYQw9YKLMZyITSfM/zuRTczPSr9XIzMGHBHHFidXtaB96XeOPX38j1gzo+0kDKOnHevXOCseF
	NINMFLZGkKIlPmmisH6UqNe5o17kN/X11Qk+wgz5TXCuYYcWoKTntDTVLGTKVe9OHe9jaXIiuI8
	Pgq0/xn28NsgYc6w/UC8LtEBTmay6T1YBnSx9v76okArm6YB1hJTzCtcSoTaxOHTAiqmALdiB7n
	p4fRDt965Clianhy+MlR9KoVOI+AnLtTw9A==
X-Received: by 2002:a05:6102:c13:b0:7cc:2712:caf2 with SMTP id ada2fe7eead31-7db8e17bc10mr88975137.23.1797053262967;
        Fri, 11 Dec 2026 21:27:42 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72d5b1adsm1837449137.4.2026.12.11.21.27.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:27:41 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 21:27:39 -0800
Message-Id: <DNII7QHCS1SP.3BDHHU8GJL9WX@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-arch@vger.kernel.org>,
 <linux-debuggers@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-kbuild@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-modules@vger.kernel.org>, "Aaron
 Tomlin" <atomlin@atomlin.com>, "Andrew Morton" <akpm@linux-foundation.org>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Daniel Gomez"
 <da.gomez@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen" <samitolvanen@google.com>,
 "Shuah Khan" <shuah@kernel.org>, "Shuah Khan" <skhan@linuxfoundation.org>,
 "Song Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>,
 "Tony Ambardar" <tony.ambardar@gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, "Andrii Nakryiko"
 <andrii.nakryiko@gmail.com>
In-Reply-To: <875wwz4oxu.fsf@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com> <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com> <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com> <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com> <875wwz4oxu.fsf@oracle.com>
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

On Fri, Dec 11, 2026 at 11:06 AM Stephen Brennan <stephen.s.brennan@oracle.com> wrote:
> This was my approach last year. At the time, the concensus[1]
> seemed to be that adding global variables to the core BTF would
> be too large for some consumers, and the extra ".ko" approach was
> brought up to solve that.

> If the concensus has shifted, and we think it belongs in core (with the
> option for embedded use cases, e.g. Openwrt, to disable), then I'm even
> happier with that. (Ccing Tony from that discussion since he had chimed
> in regarding Openwrt).

I'd go with base btf.
keep the kconfig default n. Then nothing changes for Openwrt.
