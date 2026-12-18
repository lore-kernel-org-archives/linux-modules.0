Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611031;
	b=beAoTqcbIuTBvt2DGSgHV0ie/3FTcegkddotzL/siIb66JAVMTE+dyiQsmp8Fo2+WMm5
	 oxBcPBctvBz6ZP8z1e+xq+J87Z5+E2M+XdINNd6S1xmQvgcV9rKJ/AhrXQZtubmBkOhT6
	 eC3jwNIbJ7k5+t14dQQ5fSup8ShFph5mI9sZtXJF2ePlKFacg7783UtOSG6A4b1lzgDyn
	 uY7/qWx5DEv5lT9usX8zexVyx0SHs5Rf5C2zDhtjhk3MH1+fVGEb7Npl2R0F2p8LRtx8a
	 Y/OcD64rBPZm+4DgHZiLBPrJVQW5+2ugW2FAEkW1nU2pmYXP57BO9EpPR9w6FTJwIbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=YGfNjb/y/Hxc+pdrNYTcXjJHV7SciFasccMtmcLyh18=;
	b=PJLieuyTIgXVFSyWwQQZZumdLvJq4vHKUJpbWBSYuC70KNpo9fXoZSvvABti1wchmP2l
	 W4I5TIKcDwJTFvLlFeMfwy4L+TLam/vEAf0riFAUt44JG5HH717AyLvHW7Uk4VFKGcnxX
	 2b5h37wEeufzfdvEtwRExjNZ3dHTxEx0objXpG02SHfL42Sz1f/YfwliTtSoQHHDg0XbB
	 Q9jNW+aylT2/I08CjFscX/t6WSvQciCIHAoGeHF34U04N62r39+yFi9mdl7H1OaHkb3wx
	 4ydl/TZW3Hnt/yj4UWW0tpOBvdYUlC94vLKSj6FL6/y4I8piO7tmdl12SsUtBH712MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L8WDMOE/";
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C2F2606A6A5
	for <linux-modules@vger.kernel.org>; Fri, 18 Dec 2026 16:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C2F2606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L8WDMOE/
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f1c50656d8so507237e0c.2
        for <linux-modules@vger.kernel.org>; Fri, 18 Dec 2026 08:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611030; x=1798215830; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YGfNjb/y/Hxc+pdrNYTcXjJHV7SciFasccMtmcLyh18=;
        b=L8WDMOE/2xt2WYW+WAQZLdHNmgVtdvNEJb5ISm0Kjs+2pwoautqRXbelsoSlIl4iTl
         efPwbiROk7fDC8mv21Jz04203ClLSSEOUNNysiI5SAY0CRz5HkqANVQBXx7nM4Q0RXny
         2iXRCfSUSF6iM5a4PLPYUr0PLYbISXH2V+jBBpbugj3HQ5VY8+eJHZo6QYkob3YMj0RI
         h3EUmjPHrBAvlfZeBg604mpoGqOEOBNKVGBJKNPPjvu4ztXrQUGwrgBI59AJFv9+t2Zx
         MJOwsLEMQEqfcUhXD41iDUuONx6E3fxiA+dT18lnApZAsyWBi8VKkK63057jgukD2x99
         Mucw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611030; x=1798215830;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YGfNjb/y/Hxc+pdrNYTcXjJHV7SciFasccMtmcLyh18=;
        b=NVJX8kzUX5Vj2uuqbsQ05GBB3jf9vwLqBCjqaK2/3gHKDUaonsvbj33dwyz0BNVOHg
         XqavFItSGKxgKWKZKUFDKNolkx1jxNhSgXE9D5P/CPd78gPCAEuTduGTVOX3/hQtLPqA
         d1nZ9+tPjj+n9sJ/6RK0j3RulokAkAi/wLSpFS5mtY+rXOojR42HyQMu5YsGLtWYoVyD
         s0rafIPhxHMo9Ehg5C+9P4FTTkhqmktYnVqNAgzl8eR8g5i2R1p1UKUX2mC5J1iECTiW
         dn8Wsp8lXYP40l+NqMFwt/658AnAHs+RuYP3e/JnRnbJl28j4EtNYL2XQN/w6pMXHkkj
         HPMA==
X-Forwarded-Encrypted: i=1; AL+hErFYQrSkYZyeletYWjDX56ghidcEn8kd0ThlQzQoNXS5e5IkcX/XVAM17unCqKezyNuzGsqtaGkkanUCjQyL@vger.kernel.org
X-Gm-Message-State: AB4q+uFhqp0SIXJq8Fw83h8Gbx96rO6lIIzpjjW+vPmpWmulSZJ7JLDk
	6RiwWG+1EHI8swpj2FJ6Gt9b/o7rOB8mrlzeF6JqAI0OY/wOGGhZDQEj
X-Gm-Gg: AZFdTZfWiLZELFMF/lqO/F/TPXNoYlFmzbSHw9ZZSb8YvCGpeIHYXtU6/a6q8SuYWpP
	h/vGjGt/HzeNBLXnBIW1ic/GDUM0/Lve4lt8MBTZU/YdgqjPR9MKX9Ol3c7Y+nvWtS2dpk2u4Ek
	3mei7kYdUdd8xC2DJXLTsDkqGpJdA0D38PtRKsiT5MjkEP9Hf2wnFg10BdefuAovAkgs6fbg1qd
	vr3mIddAikUgWTCFzCsv6V3/8EzF9ht884ZYio2ic+ae0p3RnnVFNQ9WBwbQhmt+bUdNn2G11HX
	p7QgJ/MLEQJx3u0J+jfKWM/14u+C1y2xGgEofyqW+QQ+57h9ExBD5jnjIG6DfeZgJnDkoEfSuW8
	5HbwNF77+9GxfLOVwpmW++hXl8Tqs2TS3CUoQo3R5Bt2mtlt0xpDa6yuyP87G1ZDzaueWa9VpFx
	GfX1AlmB4SVzr7MwXl79q1gVZnGOTpJutP9Z9tMGfrspka9weA5KtndtRn7Sdx90L1G6CKqmwh5
	EULZy+ix47BL/cX+rLYcXL3RRIlKYUilHjRa0IWGJtubh8jBHgttnCbutAfDdb9WoaAauuOi7ih
	qRwZ68T8J+ugmgD2iOVXQzAAlrWWknHglH84b+2Oj7AfZjZRBCTaz+u9w1iRxCNVHitiMNnbcI1
	mTKDzitTl90nqzbIsAtNq585eue8S6HhiTF+AN0swXMknDZB9d6WpmiA=
X-Received: by 2002:a05:6122:1286:b0:5f1:c972:5f4e with SMTP id 71dfb90a1353d-5f1c9725f51mr1168117e0c.23.1797611029794;
        Fri, 18 Dec 2026 08:23:49 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1cc2e90a3sm704864e0c.0.2026.12.18.08.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:23:49 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 08:23:47 -0800
Message-Id: <DNNZXDNUC1BF.HHNHER7BQFBM@gmail.com>
Cc: <kernel-team@android.com>, <linux-kernel@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <bpf@vger.kernel.org>, <linux-modules@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH v5 0/8] kallsyms: Add KALLSYMS_QUERY_BY_NAME and
 KALLSYMS_QUERY_BY_ADDR ioctls
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Christian Brauner" <brauner@kernel.org>, "Jonathan Corbet"
 <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap"
 <rdunlap@infradead.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "John Fastabend" <john.fastabend@gmail.com>,
 "Luis Chamberlain" <mcgrof@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Daniel Gomez" <da.gomez@kernel.org>, "Sami Tolvanen"
 <samitolvanen@google.com>, "Aaron Tomlin" <atomlin@atomlin.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, "Samuel Wu"
 <wusamuel@google.com>
In-Reply-To: <20261218-imstande-beiwohnen-entnimmt-732463346627@brauner>
References: <20261211013215.2443888-10-wusamuel@google.com> <20261218-imstande-beiwohnen-entnimmt-732463346627@brauner>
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

On Fri, Dec 18, 2026 at 11:14 AM Christian Brauner <brauner@kernel.org> wrote:
> [3/8] bpf: Add bpf_kallsyms_query_name()
>       https://git.kernel.org/vfs/vfs/c/be3b1d4466a6

FYI there is a conflict with Emil's
commit eb7f20bd44b7 ("bpf: Speed up kallsyms dumps") in bpf-next.
It's one trivial hunk in include/linux/filter.h.
