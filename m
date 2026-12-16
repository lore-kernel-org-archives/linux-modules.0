Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397219;
	b=BgyArubLnsh9EfquGOgCDoR7U+7z8SqE1ezA5xI9AD3UpttM+H3j4pito1zfrnodW37u
	 xkty5yn/2NPcGP+uReX1sZTKtJcXMNFDuX+15ok6F90lU1TdqDBJSKJ2yvE0TEhPBbfPi
	 cRaLjzBz1pvCaQgmitfwvODhAFwHTRcZayJOlVepNPsXJnY9MSvD1Xm7TtJahBr3Tm6+T
	 yB/yQ8QQTqVydXsGM1zVWF+cOX6z5aNT/T4P6Q77uHKdVe1XpUzIGtru1DwSQPGnGzqfa
	 8U2BeERrqd/5uI/bgLF0p8N8LBWGuVuRrFWR243oq/XMfF0iJoaYMs0I9uXd6Fkym3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
	b=XHPuoflJ747s7IbiGoKOlMfjYqWZNx0/lNFFUclv0Ytx5QWQiEOUNpu60OD4pLR9M596
	 JB81+bc9tbFj0sF5pYio5nBxrouujRncn5miyX1HBJnjKLiEl7Dme+FQ0QF3uxN5HqZCZ
	 mQaMrr/gmsSBfly3BzxV/qQl6SbbM5jb0j6eh5+ZUf2kikG3PGR7RyGzapBl2YM09eADb
	 B6gUUtli2qubToliXc/poZEuPTIyaNt5YJHzm5ue5NKHTzy8PEgXhZFDqd6UvA/eY3jsY
	 FI6u/BlfI9pUaJNfVNjgVbW0w20lwlhIN3H7Dzwex+1L0deXtQR0P0b6gIxHCgx/1Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZ2txz7s;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C9FF606A31F
	for <linux-modules@vger.kernel.org>; Wed, 16 Dec 2026 05:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C9FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZ2txz7s
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f039516555so479184e0c.2
        for <linux-modules@vger.kernel.org>; Tue, 15 Dec 2026 21:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797397218; x=1798002018; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
        b=hZ2txz7ssUGDxfNsebWB55qH6uelE3Pr9UTivW6+KVHAcDdluitCVFbr6C4b9OzXns
         ir01wZwajVLgio8hYV8cVXKqDRBIo5fUDd9RekoHjOt7TJSVP0+PoO61KE/FzyKMUdl+
         r9hod+RB1gXhCJVmEivR9FMgce0UJ7Y9gAL/XJuA3wmn8iEBadWYK3YL4+B6DTX+zIct
         Av5KGu7xqmI2vBz9P8oePeuSmG0GxjHKxT7f7uKenJyaMew/R8XkikiN6ge0qK42MVs6
         2Yts77iOnoqUAWLyhJRTgjyulI8RYcvXTSEIgd/xEqPDrgwYfYfMtDFfrmpxoidi/8rh
         9TlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397218; x=1798002018;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
        b=Tp6qwM4kH8PU0gkwP2HKvm+d2N84N/a9aoRUNmbY7r2fT8ev4gOGQEhArUchFVb+AD
         2tF0/6haLmenMCJplmlebOQJNi5TiCrywm+JuooYY+382ZWqRO6+VsroFPe4vnVcTxCB
         LFceYZkOErbbC3TDDmNUq2vN72u7CTh2V/lSHULORF4+LLsRS6Kmv0ut16phA4MSRjGp
         Mg0xYh5wNePvILrSNKRTIeyTXy0AcAG7RXsQaYLyUEMSOOl23Jy0N8rRsLG32Zttsli0
         LeY9zN4MCsD4wNEHbEiCrx5Tw/g65Jf5YjljYhcTDt3/cM9raHNkiIimstUNeo/jK13G
         QaFw==
X-Forwarded-Encrypted: i=1; AL+hErHyM+Sx9/4vtOIb0Jf9anKL2OhTlPdZl5Qdg86N+jpB1FbIAmub2aUyZncB+iXFjGw4kOyjqy0OY8hy4XtK@vger.kernel.org
X-Gm-Message-State: AB4q+uG4KsMIeOElj40MeFAU+4Y7L4QjSv939yd92IHy6b7/h4J4i59r
	E5aR9jOdcDjOlVZxXVzyM/Z10YZxUOvO5yfmfHfwsvnUErVqau25KECS
X-Gm-Gg: AZFdTZe4GiOzTjurkg80YyHCd6luulL8pa5Ow1Ion9jKgYDafDEheQkEeibHbmWXeJt
	t0r03bVqfY4RUN1Y3sIh2UIPYEjsPtS0e0j6CTfW7p8CYL9e2hM67cXGQSCy48YHjHCm7iEIOpb
	Pn0RykertoOABvnkyIxB8uXqXIZDWxlzWkbY9FscS83Ghx1PTqvn88JcU6GYIKHxv7/7Y2YPg9C
	4dGq12N3hm1eRfqn1Y7TvbaLJUgsW4Raf8lf0gpFBxL6CUXkgaHpquVoQUdMuwtB4sG0ZIcN088
	ml7OnxFV1+iurSy3lm5E0AzHigv/nlRqjxgywQpJ93Mp08E7AIkvfL/wlnw9Ym0e2aYY5s2JbQo
	SqLXT9J09xUkTMfIR5iTr4WpUp98yJyApwkL7DlUq1v+yt4nfgyDJEHe69NKoWpO1sf4G7Ww80C
	RdmxPCRR3EjwmaNbIdYcfrepqeHFER24cpdneFl3KWxXTi1M/vJFo/f4P2uKGlNNxtzDJ9M+Fn0
	aF+b1T3262U05xz+FItwYRUP6ZQr5CHiqsUKAPDwAYFEo7gNNrY4+04iZUJ8s7ONwn73DUW5Wb5
	e2SyJPj2VbcWtZE7axaVrpqOMprZiC1x3xPsWiUPhgeya7AzEq+6Odnki5DttOACTTO2bcup3Gb
	s8Y6w63u6HKUHtPwCVgb23S28T5pwvbCrY1sWjuD6Rv+R8yILUEcHDjGp
X-Received: by 2002:a05:6122:3113:b0:5f0:3ce7:832d with SMTP id 71dfb90a1353d-5f1adcef952mr361969e0c.22.1797397217841;
        Tue, 15 Dec 2026 21:00:17 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1ab0e5c5dsm519517e0c.6.2026.12.15.21.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:00:16 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 20:59:15 -0800
Message-Id: <DNLW468JDIFA.1WY25HFR76SKA@gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, "Andrii Nakryiko"
 <andrii.nakryiko@gmail.com>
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
In-Reply-To: <8733ry3tz5.fsf@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com> <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com> <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com> <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com> <875wwz4oxu.fsf@oracle.com> <DNII7QHCS1SP.3BDHHU8GJL9WX@gmail.com> <8733ry3tz5.fsf@oracle.com>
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

On Tue, Dec 15, 2026 at 05:16 PM Stephen Brennan <stephen.s.brennan@oracle.com> wrote:
> That sounds good to me. To sum up what I'll do for v2:
> - Put globals into main BTF, with a boolean Kconfig default n.
> - Drop DATASEC from the main BTF.

All makes sense to me.
Just double checking that you're not removing
.data..percpu DATASEC.
Only dropping your new DATASEC.

Send it to the list asap. The merge window is days away.
