Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424275;
	b=BSYpckEa4AisZBXIvdJlPafeu4b3gGzoRqGjPAv2WRRYVqB5ZXd1ZCShVrIGqgSChkSC
	 YLmfxPTtZYfp/yysxvC1I/QYPH7gK+oXdnGRKybscjM+sp9DuyhNJzwSVdQu6Wv1Blkvj
	 1hS2Ss/nUMOvINmFDdCNKcFAtF/ZqjcEsQ1uS9KTaoHzgLqh/irFRpQlc8WyTAVObOKhL
	 L4A+hdx6+oP5fqwBluXLXoTiUUzqcqWC4EOMhbZ8ifKcyOz8EOxZSqEyHMBh9tLnRUciP
	 4+2LMgk0PYbSOOUYvPl8ezG7BiRhW8GUnjynjoKJHIhOz5DQc6oFcIp4pQW2SaRptCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6gcUH6iddiUah5VqVG6WmAIp4OAJaOcDPLSqTXRnh0A=;
	b=T7vziu+B/ex9Ta21c2Jp2xDJFBYJVUQZ9eg6gvM/lDEy+6SIP4M9ob5y3POCefjp5lQI
	 5gLVjrlh0DcXt/MOjGJOLUCxIiboVx1xCLdWej1zc3ZTGQGrX6vVcw97TDpBOPM7TRrkA
	 1YqpKo7bVWcA7UK+B+LhBP2Ahg7XFT/B/KQT0mskBVUTVfkv0LmOGddhukaJ0frKCwcW3
	 GUKBYps8DSVenvvVshd47OX0Vo+DSFOyJURhCtHVHNwBC+/z/XopYJpaztP0jKZy6nD7Z
	 VenjPPVcPTmeCkvLq3MBElNomXobyMOL0yI3AwN/YpOXNv0pj3CIzBDLQ0m6HMyZHJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HudryUzn;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C606606A320
	for <linux-modules@vger.kernel.org>; Wed, 16 Dec 2026 12:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C606606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HudryUzn
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c94d1ef71fso818705a12.2
        for <linux-modules@vger.kernel.org>; Wed, 16 Dec 2026 04:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797424273; x=1798029073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6gcUH6iddiUah5VqVG6WmAIp4OAJaOcDPLSqTXRnh0A=;
        b=HudryUznGQ1xUIKqCxUvI3zDE4w2Vfp10keCYhGxMMJdiHEjevAXHmtpuB+PuhQwsa
         pYXhEJQPH6sXPHt6vnL1VfyRi+amZQQf63p9eq37Ia7eONade5nml/yhOZ4sUJi+HPub
         hRBMSJdmeX0n1LYvnQnoLwITNJGRCIvhesHApJNptlS2Vjg8vjC0OH+Tt8OM3srf101o
         SqtKV/hLJE2k3iqqyUMRmOarvVuq7uutmB8YetIegginnOA4BFsGDfru+X2cZ41tWnF+
         B6iBgHuHKUaNRhPU4HtZUw8/TPPe64AV8Qn7Vw4Bhm3vbBS4a7CuVqajWc1jlPDF5I2z
         vI9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424273; x=1798029073;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6gcUH6iddiUah5VqVG6WmAIp4OAJaOcDPLSqTXRnh0A=;
        b=tykjLqnhcKmUM2UR6cm+yVGComS3kwZgP7L5q7PpF0/iy2EVHn6GsLW2zBtcOd9qmC
         MJ/g4kHKd40tEzEfIjK21ZO0vWebzrCd6joV0E8gGvbF3Z7PZ26hS22fpbSnkWvJgDqA
         2FQX5JGpWTcyQrD7ubjbAcbNPeUWmTyhnPShDCPRKyR1MPGwEMkjxXBRqSq/VHKPou8G
         MrzToEQd2fBLQdwvGpfPJz5icEWqGIqAH3vGOmOtax6BXAcv7wPXc4bvBGnBFLlJ2jrB
         V35/cLJ4Cm2DQp599lNp8TWtNybS0jKHYYpT2iarTjMdC575pjrPjDkRWMrNQlMtQZ3y
         Ffeg==
X-Forwarded-Encrypted: i=1; AL+hErHrh5Ygj6s+G/Mbo5+vLVWES/jujd1ray0okmqutUJjYBU8EcxtuhPD8z8Ow+6U9QGoVKZRRjaOyBVO13k4@vger.kernel.org
X-Gm-Message-State: AB4q+uGuawcBSvK4jWLBdbnDQ5aiGqKxXaZiBBzaqhZCN00EZlTj3U3K
	aP9RDJVrdwFpH/xxP2A4ZQLhCQUCswEZQdnaaiBCzmUlKWIjfCgU1aZWe0FmHMz6pf5Yvym0w8w
	NvKpQgqE=
X-Gm-Gg: AZFdTZfnsqOAwf3hN7YE1crT6R7j1DsCMlPc5fyw/8vqY+t4ziOt8vU10WGhVB6xRc1
	32zorwRwO8O2ZKGwdk81+lplYUvva7I1AZfH5yFPPieeMQgAu5bZGYnhaj3V0jUzhW+zLmxPNVZ
	pPypNVacpXBaL+vD2mVjJ7OJNtm0Uqdl7lPV7Hv+Znl7AV/mVZE7Mz3S/0NkNBF3S0C/zv9DQ2j
	uRBU6M36Gg14cWAKlFOfdXenzJB9uRk0bLItxZjB7QJWwYhr+bjMlG99aDp3yHhabvrrPFp0L9h
	gRfW4s0HFZHYu/eyY+f1Q7Dz6LOUul0Wr4vSx8SHBHxwAXutWkrxqV/m1KJzT0YDeZMHSAGEh0/
	BIjbIhjywCxp8hHnFJsBkbOUFiHRoDp0NAoHCxJSJsGjvnubpGqeyVGSRmpe3RqMkJ6vgbqFdMo
	hHCKX44fpe2YRaRlfH8/4N9tCTQSzkRpIFzCIxP+zhJK9GoNxqyOvA3JrRRo69jzrcJmJa/1WFo
	xoYPvIBwN78CXUEIsu5KwJr5NnEiuj9QBqcxlhTAJYpLCC6POb5eyXpi+GTDT+ZeyZmrvV/iWae
	6lEcF31mIrarswPY0eUjvmEGc9jnOsAWSz3DpMHLYQWQKWpnTSeWKTHWlj5FJYSIaFcTwbb9grY
	LJKMY02pKM/o=
X-Received: by 2002:a17:907:3e20:b0:c55:cb9a:e7bd with SMTP id a640c23a62f3a-c56750297a4mr151262166b.21.1797424272481;
        Wed, 16 Dec 2026 04:31:12 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm5256353f8f.20.2026.12.16.04.31.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:31:12 -0800 (PST)
Message-ID: <cd54e333-00f3-4145-b377-b640d8cf6d5c@suse.com>
Date: Wed, 16 Dec 2026 13:31:11 +0100
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/4] module: Move strong_try_module_get() to module.h
To: Chris Mason <mason@kernel.org>
Cc: rostedt@goodmis.org, mhiramat@kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org,
 mathieu.desnoyers@efficios.com, mcgrof@kernel.org, da.gomez@kernel.org,
 samitolvanen@google.com, atomlin@atomlin.com, jolsa@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208005001.15208-1-mason@kernel.org>
 <20261208005001.15208-3-mason@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261208005001.15208-3-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 10:29 PM, Chris Mason wrote:
> This is a prep patch that allows us to call strong_try_module_get() from
> tracing code.
> 
> The later commit "tracing: Reject event references on coming modules"
> uses it to refuse references to modules that are still loading.
> 
> Signed-off-by: Chris Mason <mason@kernel.org>

Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>

Clearer documentation providing guidance on when to use
strong_try_module_get() instead of try_module_get() will likely be
needed, but this looks ok to me for now.

-- 
Thanks,
Petr
