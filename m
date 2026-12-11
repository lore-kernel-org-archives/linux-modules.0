Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014617;
	b=aqPPe8Ak1fOyMUESguwOpAaMymb8CsHqzk5J05tJe6h5IXk8BTEClXDmsAqJjkFQmCtY
	 /5JKO/nYldo9PkrUi8uShWArUbkZSLsmgVr9OK9iVy5OyEA3ejMgXeErFxl2T+2roe0/6
	 hxKn9I+GkiBqNMbcMQ46M6DTgj0VYcVnmCOFz3taxsW4Qt95aw/BDb8I6O5m7pK6qA5zf
	 jwOIMMoNZFPElzBvX2ho/Mnki8f3TclUf39xuOkRa+ZtqYyl9BTRZlEsi4QfxPVR+XI9p
	 dMVpvl4CTSJPp90cBKfXuFLAj3VaepBtvj8/4mncgxjQa8Ju5QRCQVYBMFCOhBJZyCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=YCcht6UJLpCmh74cnxr9WyZITAmcHyPu+0/PPNTQyoc=;
	b=lmKQEn76Oocia95Yim7j/a3Qkqc5NPAizg/rkR70Nc6dNCY8uWN9p6CUZlNtMMY+fPYk
	 8g3nEH+7SFOpCN7m1g/pCwMSxRzd/1r0mkVL+z4ZHm9PbbKq5mkroKCZ3q6DrMwfuXdAh
	 Z4IWr7jG2QsDcRI8aQjEpA9BH76ACLWRfML/fH1WmaYqhxSHWsSS5DfDteomOVPK7cu7O
	 wWmojMFT6l4y6gxuTW7CxpW2w0pVFmRDDFYLtrvK6o5frqQCG3q2v/Nj+IY/kcIYsuHoN
	 IlGV+plFxBBNuNmwAnjrsDwCPuRtraVooS4PTwIDBT/nLI8Xl2mh4Z6GkPg3MNOLNUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqPm1e1d;
	arc=none smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4648606A325
	for <linux-modules@vger.kernel.org>; Fri, 11 Dec 2026 18:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4648606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqPm1e1d
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7d2da166818so779741137.0
        for <linux-modules@vger.kernel.org>; Fri, 11 Dec 2026 10:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014616; x=1797619416; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YCcht6UJLpCmh74cnxr9WyZITAmcHyPu+0/PPNTQyoc=;
        b=lqPm1e1dWYdAHT93V0CcvZjnTgS6J44qtp7ctZ+ZWGWrV65k3KqKLePiHXRSha/8uw
         UZ6IsBbVeF1eI2Vs3vdchceSvCtwGjpWzgBHFjBIt+MVTF4BKdw7cb2jeRuDpC02/EsM
         CuuROQyvtuZWGntZqyE7xdfhonqhLUegiSZKbtTlczgCBPblEjCbX9Xn3ULxK80mrQW5
         Zmmi0QyFcWmcAezP2QyiT+P4LBRMsebTz3Vqfb1a9kTbNqWCgRW90IcnSQNfbfsYlKRj
         7mszKz//ONBUO1dHHjKANb16v4pzzZfY+zXwGVLK6fRVH8hbDxHdZOhL6dzirCPDM3DD
         In1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014616; x=1797619416;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YCcht6UJLpCmh74cnxr9WyZITAmcHyPu+0/PPNTQyoc=;
        b=f44bgMSeCw5ChSyQ5orjpjg9JyL+tjzeEmqpAou55rhfREOWbmV50BnNLvSlUelEB9
         dYzYZ0zx+Qc4bttVlbiKkKE80ARwnUVbzpOa4Un9pu0wlYXHJsYUi9lXtcTFB/aqzq9V
         X604uNxbPi8uCl6dTR9RFxJOV/JDzyVjOXBYL99d3BbCxWAKfiOXkhZf5tZ38xGOS2tV
         QhAGtj0F+w3mZxZFvTB+Wvi62mgn52GVkD/345E+7S8+r/6xHelJkkoh/f/2cxrXp6By
         BPhb/CbNCOF5poFuCt3OLyTk1G9hbzl4seSvSLuk3iDhcSkdJanp2cHELOYiCUszVFYI
         9HTQ==
X-Forwarded-Encrypted: i=1; AL+hErFYurR1yI8kO3tlMPG8tlNe0nAKWsm4PhCpxyyqHhXaghN51RcrjW5Sxs7Q1WBfFP2r/bEHB5zUY6gFCDG3@vger.kernel.org
X-Gm-Message-State: AB4q+uHTST3auymaUobgM0LFU+74PFH2WciRJc1LXmBhJXT/Z22yErNu
	PWAJ9URgsb0bl0bfwAZDS+kFFZ8Gp6jMASOHfVLj/x/cqpCil/lrHnaO
X-Gm-Gg: AZFdTZdkYOPHHqIJZSh3k+5VQdY6C4TY31ii+hjH46f3C30idSM2HyemI/s7bzrDFD7
	lVBvOJTLF+MNKbEoxswgM7cvwaX6t9Rt/27VV+i4EdJ8wocA48RwuZqZnU3Z/zwGXtsJpgVHwJi
	L8XcnR79W+aWtvkm1jUGuhg17ZZv6NlGfzO2O6A9sxfSUIOS+8RjgUwZomEeJRq7xBjNcIor8xK
	CN9wi+sp8NadDr6rOiDkP/WoOhqQ5K8GcjZNvbeeKjD0UV/HawO0+i6hutgNF8lwIQ8bOgLsGn6
	QybK4mI7qMVPIMeNEsLITZ6lInEKpcwcG1vmeLqAa+AS6oGaLBLUnqoqcOLddtktJYngZqt6n/b
	C4UgAy6f0YZNpz23U+Gut3REVzRD4rk2ylhIe+n+cvyjSBln/sUgoypMLmW6g1D+ZIIwe0OiVBW
	stDLAVq7eClsXfgHX1Sr7FyNr2ZNxkAUFkjhIEzwWmfkL2rcqSrZ+99L/lx/BNYnz6AsU+E9fiq
	1MfdiE3SgXaBcXEwmT7+qLCqMWmlRMmIIecC0zq7XNSzcSLN4LtsIqwyOKPmi9f2Ap48/s+wzp8
	aYSD7Dv2vppcJwUdYhB6e/QW8sVxVDnGaKsNt41ubA77DDO541um9NOoeQnBdbT2md1xHzJt9qe
	SKPuJrP5w8e02Wqv563WU6/1y4bzwT/vADQ==
X-Received: by 2002:a05:6102:4414:b0:7db:276f:bfe1 with SMTP id ada2fe7eead31-7db732960d6mr2983403137.26.1797014615386;
        Fri, 11 Dec 2026 10:43:35 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d148762sm1314599241.1.2026.12.11.10.43.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:43:34 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 10:43:33 -0800
Message-Id: <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrii Nakryiko" <andrii.nakryiko@gmail.com>
Cc: "Stephen Brennan" <stephen.s.brennan@oracle.com>, <bpf@vger.kernel.org>,
 <linux-arch@vger.kernel.org>, <linux-debuggers@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kbuild@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-modules@vger.kernel.org>, "Aaron Tomlin" <atomlin@atomlin.com>,
 "Andrew Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Daniel Gomez" <da.gomez@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Jonathan Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai
 Lau" <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>,
 "Nicolas Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Randy Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen"
 <samitolvanen@google.com>, "Shuah Khan" <shuah@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
In-Reply-To: <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com> <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com> <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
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

On Fri, Dec 11, 2026 at 10:23 AM Andrii Nakryiko <andrii.nakryiko@gmail.com> wrote:
> Seems like Omar and Stephen would really benefit from having ability
> to have global variables embedded, while keeping much larger "tracing
> extras" BTF separately, so that's just another vote for a separation.

I see. so the main use case is to keep global vars in vmcore memory.
Fine, but then there is no need for separate .ko, ELF section
and sysfs file.
Just add them to base BTF under bool kconfig?
bpf progs will be able to use them via typed __ksym.
That would be a plus.

If we go with separate ko then it can still be one 12M ko
with global and inlines and kdump service will load it
at boot.
I'd think for drgn run in kdump the inline func info will also
be useful to stack traces at least.

