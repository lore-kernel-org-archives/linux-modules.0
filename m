Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746660;
	b=NiQegVKpFefEG51xwTcpApV6g3uLqO6OtGCfADiqXIF2uBM8mP53+B708G8HFSxDU+Lb
	 L+4ZP6U5DUvho9iEuCUot9bhGcFnYVfypMjirvFWyXeFbYuVd/4+rXglqU+rdNoGaHIJd
	 G4T7qDXBKUKhEolLAGkafLmX/TWUucskvjiyVCTvDCqcNOCXjauhAfhUNNKV6jDJS81Y+
	 rRzyf8wA5sCM9E62QAjRkmu6QWcNnVtJ4v7NWKzMzgHhWmrjkp+Wxl2bcgwjo6+vWPSJm
	 kZqJT2mrfLxkdyWnpx96WdSkgQ3DoDVGJT5RZVfcyMqtkDnsA66SohKU4RFJtYXp6MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ngjOHwwaBgJJeHFdKcm0GfVHy5W5mEi0w45olOBlBuc=;
	b=08W8y1xMSEqDrB8r/WSdci1Zdly3STsFNL4aF4CWiz5d8nA8bZ6M7zeCrfQkoPCGLzbi
	 CMyLyAxEnGvjiUCzn03lM0JsaNW7PsRjVnliVdIYDJ15M/08bObBuQ2PEGLVI4d+R6/O1
	 kwPj/YMuz7ywVaH5gTVJfyOIad99Erd2eH7aJArIXo1FvlRji6ho73skzNklKFMm4x+J2
	 HEFq4r+sGbB+rdHtPzq2x/zfb4RXkpaFnpSScj0D6BfDnnj7ZlB30DKyjsRe/zLVe7f+r
	 ME+Q+G+c1b/fqeMRsGydDCy1VG19gJ/OIhB/C0r39xh7K7sN17YmcXc5/TGFVnK26uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DhFqqSOA;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D427606A333
	for <linux-modules@vger.kernel.org>; Tue,  8 Dec 2026 16:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D427606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DhFqqSOA
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so46051585e9.2
        for <linux-modules@vger.kernel.org>; Tue, 08 Dec 2026 08:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796746658; x=1797351458; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ngjOHwwaBgJJeHFdKcm0GfVHy5W5mEi0w45olOBlBuc=;
        b=DhFqqSOA33d4FBaJaP7B406ey91KDnusERRvHapfO10o8/8K/os65/ddfj0ETVjhu2
         e4Pv70lPJeSWcyEU7rlcgrc6BKmPXeEMNThcr2W5s8S/rRhTE3DiHRresFi4oP3J3O14
         DAyOinfPRNM58Mlsg+gC6giwHeJ13Trn0ewxsxhyZbmHTCJHaKDA7zR4rT0khCA2Op6i
         /5wV56RWy+o8jtxGIBKt1mS435S2OauxdmuHgJXwzvAbp0FtlQ6dM0L+tHVo0xjGvhBJ
         P5IL0kk4RJgR1gFct8fNP2Ln9W5u00KGtV6noI4Wl4/bx0rt+D0EFKH3NCFq1Z4JMEiV
         BWQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746658; x=1797351458;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ngjOHwwaBgJJeHFdKcm0GfVHy5W5mEi0w45olOBlBuc=;
        b=qUvyhun6u5OYsTSZlYKdUw2Fv5e/GbnB54YvyffKM4tBUhQoPPdfxyFs5swVDx6tpO
         dEP3Z9OcQGrTvECWUD85e2LwHqgyO6l8NGTqyPXWp5aMMGJ9bspR+WdygMYNYle4azD5
         hWYcZWe0lis4cC7Z3AcXdPy8LVfblxR5Pc0TZv4QWbrTWYyetUGc9BynUoMy0kK4vXIS
         Tq7eNVApDr+E5lEVptSbQ0Wo43NLot0Lepl8tkcCcxgCbQmngL/meZPFa8rrzt5i6usz
         E2Ncqrg+S32FhP5F85/8KmdHJGmD2iCzbxoCYXJjXJPv3Z/9oTZMU9PWOKvJATLz5qbn
         ux3w==
X-Gm-Message-State: APuU4Z/PMCwZADw/gC1SAKmmJOHpLbb2JWFwlSI/6M0+E8WoGsGPT6TT
	Ggjs2Ne4kyIgqcqAk/3Cm5QiY1KQvnoAhb7/dNWpKaacH24VmmScLXDI44MJt7OHGno=
X-Gm-Gg: AZFdTZd8xJae7rus9grXnJWkXBnOcNuxI6Li5zYnEZCn9ek5erwzDqPbQHYbW7IpaaI
	VVybMoz4cvG/ZJduNS2m4lkTrw4IqYOJRhJesQJRXvk2rZ6TGQxeKGxe5jVJVNp/82ptDGsIeuo
	F3nVLz4xoD4K21wDlry6kzUh5lQUbeUkm+kggsTdhPBtKj7mBAClPvbZCCZ6isbpal6EF5PdzEK
	TCjmAHRZTA20j17xjV72eLXRfsxUrFmH7rxgS3dhmrn+yIIivohcrQglCNv1YqblosYXGQe2NX6
	5dL0J3DlWBJxnMwgFtNdgivf8eey+Oqh6aOf+IFnHOACBNKG7eMF7yrZ+rnH5iqmI8AuqL3l5Wv
	xaM6Hm4J4Vp4cOYFmDjaI7Ck2Z4afh7YGdpf2umoMFjF6bDXpwE944U+pJD3UCEZL3YZLbO4PyS
	E9aUJs6knWMDJEc3+MzGMqJVikNSWdQEO3fP1ImXeLjYxO4M13LW24NdqxD/qyhi/Zb5hJCEwVu
	IQ5VGEULGxJ0WO0dei2hKTCVdk64PTz5Yi4td2uixcDqRcM4zdpUdI34Yv0WoqCBs0nVIspL+pJ
	ovUWNc6hmC2d5snj3238L8oJfgpU2SztrOYE+faxxZ/Ayy8ZC/6VnaDqujryKqQI
X-Received: by 2002:a05:600c:3b29:b0:4bb:ac6c:de67 with SMTP id 5b1f17b1804b1-4bbeb895630mr302313435e9.14.1796746657693;
        Tue, 08 Dec 2026 08:17:37 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5a54sm19326f8f.11.2026.12.08.08.17.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:17:37 -0800 (PST)
Message-ID: <229d361a-9c67-4f8b-a07f-e59267532554@suse.com>
Date: Tue, 8 Dec 2026 17:17:36 +0100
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
Subject: Re: [PATCH v3 1/3] module/kallsyms: include empty names in
 is_ignored_kernel_symbol()
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: linux-modules@vger.kernel.org, Sami Tolvanen <samitolvanen@google.com>,
 Luis Chamberlain <mcgrof@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 Daniel Gomez <da.gomez@kernel.org>, Aaron Tomlin <atomlin@atomlin.com>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Jordan Rome <linux@jordanrome.com>,
 Viktor Malik <vmalik@redhat.com>, Petr Mladek <pmladek@suse.com>
References: <20261118145125.29399-1-stf_xl@wp.pl>
 <20261118145125.29399-2-stf_xl@wp.pl>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261118145125.29399-2-stf_xl@wp.pl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/18/26 3:51 PM, Stanislaw Gruszka wrote:
> Both modpost and find_kallsyms_symbol() reject empty symbol names.
> Handle them in the shared helper to avoid duplicating this check.
> 
> This also lets is_core_symbol() reject empty names referenced by a
> nonzero st_name. The reserved ELF null symbol at index 0 is preserved
> before calling the helper.
> 
> Signed-off-by: Stanislaw Gruszka <stf_xl@wp.pl>
> ---
>  include/linux/module_symbol.h | 6 ++++--
>  kernel/module/kallsyms.c      | 7 +------
>  scripts/mod/modpost.h         | 2 +-
>  3 files changed, 6 insertions(+), 9 deletions(-)
> 
> diff --git a/include/linux/module_symbol.h b/include/linux/module_symbol.h
> index 698d3db2b37e..b93ef616a3f1 100644
> --- a/include/linux/module_symbol.h
> +++ b/include/linux/module_symbol.h
> @@ -8,11 +8,13 @@ enum ksym_flags {
>  };
>  
>  /*
> - * Ignore local labels (.L*, L0*) and mapping symbols ($*). These symbols are
> - * not useful for the kernel, for example, they should not appear in kallsyms.
> + * Ignore empty names, local labels (.L*, L0*) and mapping symbols ($*).
> + * These symbols are not useful for the kernel and should not appear in kallsyms.
>   */
>  static inline bool is_ignored_kernel_symbol(const char *str)
>  {
> +	if (!str[0])
> +		return true;
>  	if (str[0] == '.' && str[1] == 'L')
>  		return true;
>  	if (str[0] == 'L' && str[1] == '0')
> [...]
> diff --git a/scripts/mod/modpost.h b/scripts/mod/modpost.h
> index 666beca685e4..eb01108702be 100644
> --- a/scripts/mod/modpost.h
> +++ b/scripts/mod/modpost.h
> @@ -196,7 +196,7 @@ static inline bool is_valid_name(struct elf_info *elf, Elf_Sym *sym)
>  {
>  	const char *name = elf->strtab + sym->st_name;
>  
> -	if (!name || !strlen(name))
> +	if (!name)
>  		return false;
>  	return !is_ignored_kernel_symbol(name);
>  }

The NULL check could be moved into is_ignored_kernel_symbol() as well,
but either way, this looks ok to me.

Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>

-- 
Thanks,
Petr
