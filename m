Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869407;
	b=t2IfgA5veUoDUCEE6gIcL0KTNZhqJUPMPkk38Wvj7qQh4roMg6lb2p2zSMn/CmSLrTeo
	 BO3uW1Rsatra7hV/HmrBcyVCl99BF7mKP+bZd5WgitHc/Vile/4gjFnyHf5gCD6lJyqq0
	 jkmhr1sOkNgYu8B18ulKzSYtKrLqiOtrCofznwdHEIebrdQpcsfURw/qGE7dQqVCykEdG
	 DLPqVIbEdaO7wwCTFNvLelzqLaFiAPyclinDz6S9URUN89qEjJoFk1rw6dzZKnEoiJbFO
	 dLcQqYYmd2VujBl9moPovhnwINYWrq+A8zqJLhlVPR/kPw7JeoTCH/DFF97DagHGI9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
	b=URu/xcSDc5ljY5kfYriQvXdGsYbOBH0Em3+P70DGyzbhlRqDrEyW15xOu6PwtleAG6jf
	 pmMDdIzAZSUQuXim5xwaW+JPxci4/CiZQ4qqYYBuXzKJ0ELwW/qUY0FRSDZ1fgdriYYYu
	 10SEGaJv91AR31vNa/K/iT45IH4TgxS2SmYOjiXjdcLcEjM9zzQIQ2hKcMp7rqgZBUf5A
	 cM/9eG8j0tQm0Xva49sNtyE2dvI/1zopwQe+rhfc+AtSqST0sYmewWO5+u6VM12Z41RI+
	 jZz85hZ3w2IL7539Eu1onazxK3Xpgexwjk7N+8y6ihDw3XLvmo51voTLyig6nixINyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfXYx3UP;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8866A606A32E
	for <linux-modules@vger.kernel.org>; Thu, 10 Dec 2026 02:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8866A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfXYx3UP
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f046b0adc0so11572125ad.1
        for <linux-modules@vger.kernel.org>; Wed, 09 Dec 2026 18:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869407; x=1797474207; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
        b=CfXYx3UPW7jaUMua71x774VQTIRXDa4u4KhiEMtPOXXVCy+lBPo0nxzTdN+i/s5jo4
         IBcq4szqANYQ4ryuDpNM31FQTLLLCIAB+AbIwEfF2SQAPU6h2IpfE0n2bANhrM5RDtRx
         lFUkl0JOiVz0P+kZMY6vnr291sYt7W5vFtsfntqLCDSpgHNTC7bSygrmu8EkYTqJTZ9n
         SgUKKCb4uPeluvJ8lnzyPYGD+BRz4+tesykzlO2iN00Je5FVP2l1yn5TuVE3oRNflTjV
         +1IH8sWFGTCrWmIbh+fzrBetLNOT0SdsG/j9pta8ylvcAAoplo2NCfO+qqiu+YI8pBiA
         Hqaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869407; x=1797474207;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
        b=yIPItLedcppkZeFJ9UzExet2XbiaraiGUQWE+rdwYWS7IfdI7ady+TpbvmOhwdfS+w
         fWr3fjsMr2BFc4xMk0r0NaIpc1EcGnaDHVWvA9sGfwKNMUAr7VJ1b3MrtJALZlu/c6Jn
         mkY11XcIrZ2/TnTwselYyTXNvMdHBYjzeDaDeuYUaiKQQQDDviQPejGVcFb46hvpoKWj
         Rql8saVwE5LtqzX6Hb9U3SRtmkRAq4/85DUejG/OKdvhyPOx2CTxy3VmeVpcPjK0rxIn
         HVOqBjB4J7Ph6oacfnlxCNjIXZ+6PBSnby4dp4XNC754u+/0rF0nKqR5Efd30Ns925XT
         ZaBg==
X-Forwarded-Encrypted: i=1; AL+hErExWsis+alOa4JvbojGKBKXXxs/9vMdnqtpgg2Pi/5RrP7f3NfSkNpCMhDSOJW1KNgjl+Ye7ja+zkQ820D5@vger.kernel.org
X-Gm-Message-State: AB4q+uGTZcdcKV6hWvZWj9o/uhZuolbXvg/FYiROPcQV5+AkfPbb1Dov
	Q298Xm/bumJtO/ByysOMsQON/Lcu9VyTQAFHv3DuoLQIPgFD2PCLjpTF
X-Gm-Gg: AZFdTZfL4tV0dylMLeicRUi2EsfwQKNKJn76/T2PZ6RZ/PLX/AkJiTuIXD5oUR4Yf+F
	iNqYzl5NOF/yPLakAEN8peHDNaKQ1wSUjuBXe5jbSAQX/ipkW87MeDz9CnyZV6O9ro/mwBUSCha
	e4rIyn8BwnkYuOqiBZeFVY6jRwb3npsoOd+sWU6EitVIX/hKarSwdr4POIUy5prJna0/8ZEOxkP
	7JptU26oMVAUJechv7d6p7d3sBIvmA2D2StDPX93oSLPbelmmEGeGjAF+mje9bf1r1+wVjThMfP
	KYDE4jRQ7BjVLJWchGadRsI0vPRGuIPuLirOZCIhiKPM0HJ891crNyd2Oi+lD+Cwl5luWVAaRI3
	eg4rHbGYCll0lZclznXjA9InRwYGjY8FSMC/mXsmQt90DTIMEr7Rtw0pIRhswX4cq+zzpLmFFCq
	xscEovtf0B4+vSyKYmyHfSRuXWIWjTEEGLUdeQv7c8d768GFIPOId+JDorCbR6oKTia+fhhQR8E
	EFhk0YBy0/CyM+PraKLjf5Gu9OwFm4NqRi32vVh8IxtFGE46dAA959WiJASz78h/mW97DeCYwHF
	V7dHgUMO1TcVpao9IAhF3hvs4HEVmSTxl+L6jtNv34JX9n74WhJdtdS4hir4dZzcNlm1Mhn2+Mk
	eXSKNpcTdbYAJTO/okNRO3ONb4QNHwUtUcdM=
X-Received: by 2002:a17:902:cecd:b0:2f0:e66c:4c3a with SMTP id d9443c01a7336-2f42c43549bmr44803245ad.48.1796869406684;
        Wed, 09 Dec 2026 18:23:26 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f7610sm27787805ad.63.2026.12.09.18.23.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 18:23:26 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 02:23:25 +0000
Message-Id: <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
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
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrii Nakryiko" <andrii.nakryiko@gmail.com>
In-Reply-To: <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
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

On Wed, Dec 09, 2026 at 03:14 PM Andrii Nakryiko <andrii.nakryiko@gmail.com> wrote:
>> Let's put the VARs into .BTF.inline instead.
>
> two different data sets for two different use cases, is it really a
> good idea to lump them together? I'm trying to understand what's the
> really disadvantage to separate vmlinux.global set of BTFs, and I
> don't see much. why not?

In my mind BTF for inline and for globals is for user space debuggers
or in case of inline for libbpf re: Jiri's series.

The kernel doesn't use them.
So I don't buy size concern of combining two together.
2Mbyte or 13Mbyte mmaped is the same thing for user space.

Also if we start forking such inline vs global now it won't scale.
resolve_btfid, sysfs, build system even packaing would need
to be aware of such things.
Then CI test matrix and kconfig multipliers
I'd rather rename vmlinux.inline to .extra of whatever name
and keep adding all future things to it.


>> Also drop DATASECs. kallsyms has the addresses.
>> Without the offsets there is nothing to dedup, nothing overlaps, and
>> kallsyms can stay where it is.
>
> for static globals name is not unique, so having offset/address would
> allow to disambiguate them, no?

idead of encoding file/CU in BTF makes sense to me.

I mainly didn't like datasec because of dedup special cases.
If you feel dedup concerns are overblown, then sure.

but vmlinux.global, vmlinux.macros (I'd love if we could store
#defines into BTF somehow), and all other future BTF extensions
for debugging and for userspace should go into one.

