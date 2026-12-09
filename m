Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821081;
	b=0IdmHwqNVKMIIudw65dr0ihE2FwcQNefRuwPHt/PPq0XOJ5McnK4jbdQVLJYVa7NYZC8
	 Hq5ZOK9Q4WA4NCVqSTDeyFD8iYF4ytAGOemQpVSnr2APmY7FJS1v/tR9vSoLcYWlpnAW0
	 +c8XcVpRp/IaNbUTjhXQv1bsEchty5PEeWMyz/8CXpHJ20vYFOAubkFiFfXBdN+WAIVH4
	 eHdl/7rtfKqF5gh3qikjRg1Mbayrry40b6NZVYTPdfiWMDK7YhqOjxAucJC36e3Hc5mWY
	 TSa8qvxoxc9CzQ79hlmpWalTdFejDBFnBI6xhwDsZDG754x938eALjyy18b7hQMA25Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/MaxTP2Tv6ItS6Z4YG57PNphk7z7O3PuIm5BtfGf7Hk=;
	b=HE08tPbVB3xBTzwrnWiQSR/6tEPJ94dZv8dTuumbes0/e62nojPTS3GHqNec//2yrI11
	 WsIf8IYbevFbe7BTfTi5mdMMkQRoi0GPVqMyQ1zG5ukAo6mpgABQezXGH12IKXaJP/3RM
	 ccBdlfwC3awJgS8UpzpO8nJZCemnlLJ1Ihjd5m35MXnTCgqZZGWwFKs2Faiu6E7ZEQ47D
	 /CVYEvp0iD1Sitcm6wuDEoJWfpLJ7saBZvX8nPZEi3pEZdAw96imPNsv0PYxA/Lpeynoi
	 HbGal2nCPxxSXUbB39q1JH3tceQoQmS/VJq7FCRDzqpuUQlhM2HM+nT3UtmEKY7HOZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gTsHSLLZ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6048E606A31D
	for <linux-modules@vger.kernel.org>; Wed,  9 Dec 2026 12:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6048E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gTsHSLLZ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so6301345e9.0
        for <linux-modules@vger.kernel.org>; Wed, 09 Dec 2026 04:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796821079; x=1797425879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/MaxTP2Tv6ItS6Z4YG57PNphk7z7O3PuIm5BtfGf7Hk=;
        b=gTsHSLLZ29hU/o43iNqLQRgXQa3icH0eQnFhSJOZPMxPjvfCBoccJJur3hjQBhFb/h
         NwEJqjj212JARy6bAHCAZvwDJwg60qWKzJf2Yf2XtSgng+iDyzMuRb3qeCd1Fr+YHS86
         U2ttHLkUMETAc344FnVwDsOsbkxEWdWNAe/UPlyBGd6xYcoJuixQJFvJ1UOi9JAJ83GX
         oosq7TCULOa65B7pDTBECynT2C5f1BmK3h9G9K5CSl3ad4npjr3fqSQub7aCatZ4NeB+
         7MLRYrrpgnpGQrKWYt+IAyEloxnL5YHs0KQe92xMZbgNYZAumb2fd5YV+gFXSUVfaUII
         PxpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821079; x=1797425879;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/MaxTP2Tv6ItS6Z4YG57PNphk7z7O3PuIm5BtfGf7Hk=;
        b=wtcTDGaFtzSParS/07FH9eFEjLBc1G2gNYbhZPX9flcI+py/2YicR4B5PI1UWKEMF+
         Q77ucSIwIpSTjoPWTTI8ihYP/r/MUHR4CRVwwitorlh/jDHvHpD0JnM4/b1LZgr4w2Uq
         isaMkweseGGPZuUOBmb3Usxg074rv9C9dz95VTxl0vdPxE1kuZzISu1EsX4hiFNHISfa
         kVP+c+4wONo6fXOyDmOztd9oZ4jIJ12tniVXksO4wgMFDlZEAHpJeeJmQPEL/8da3kjQ
         cAXUd+oilZ1LXilFGseK0vuriMgrLt4yUqcGpWwmKFJA0/653Q3AOLJKSMNoEnzqDgx1
         L2JA==
X-Gm-Message-State: APuU4Z/hXsYmAGTblRvtxs+/8avrvyWuCJHb8rAA0HkxlihyrYMhPEMe
	W80lza9aD+eAwUzhkgiqucxaAceHCQezOpg/WnoNLW7XFrz9xjPQQffOM9PVI5QC33A=
X-Gm-Gg: AZFdTZc/5m2YOTL7mfETAyde8ALOzNqQfJPg37uo1j8dtEmnSltwchNCk94i3PYmHfz
	bWWxMLEjoarzULqg52KxD2BwFf/7FqISPpQsCFXBXKNcyU8P3aQths7WXkpL2qVZieve/SyuV1m
	4075u9nv7Z3mY9FvCuxvw90O7Y1O7q7CVqDcU0cc3/mvpSqK6bO6SiVIrz2Dz8UQWuexDaDuGYK
	uBaLe/sudvYuDalL+LaSQxIUMsU4+O2u4exNszBAgdJY1IHRj6zxlM5BBG789DgfMpBuIiT5xkX
	CHh1/foiN3S4u43brDNtQ5HlCJXmTC8/t6unX6fOiiKQuP3ZsoANhNtNmYsboOi3OwbeeWMP6dT
	OPvsETBUZtp7+SrQyhPaLGTCC7JTGjZwD5v7gp20rMCGxL+DUW/q4S5xVHLZo28vlOOeg7G/s5d
	9XajpQZuy+ugvI1XifAxOjUBwJcsZrU4YgMi1EhKxLJOwmN9Lr661K76gj3h1geDLhgsoMwiYsq
	VDKCvGEUF9t8g698J4/70gh+8r80kQOQfyTFkRGod1MtxqFiYXBWYofaDZIppqiqoU0MXBbHT9K
	bJCUly09+iW4ISPeRvX9VJsrn5Ji6wfLiK4MIJSbRD+J/s53BSYlWSdPDuUNfpzx
X-Received: by 2002:a05:600c:5486:b0:4ac:86c9:b09c with SMTP id 5b1f17b1804b1-4bc0ed1114bmr51259495e9.13.1796821078893;
        Wed, 09 Dec 2026 04:57:58 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dad090sm30572995e9.14.2026.12.09.04.57.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 04:57:58 -0800 (PST)
Message-ID: <4b57dfed-5e53-48ab-9416-879664d6fa37@suse.com>
Date: Wed, 9 Dec 2026 13:57:57 +0100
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
Subject: Re: [PATCH v3 3/3] module/kallsyms: enable indexed text lookup for
 livepatch modules
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: linux-modules@vger.kernel.org, Sami Tolvanen <samitolvanen@google.com>,
 Luis Chamberlain <mcgrof@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 Daniel Gomez <da.gomez@kernel.org>, Aaron Tomlin <atomlin@atomlin.com>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Jordan Rome <linux@jordanrome.com>,
 Viktor Malik <vmalik@redhat.com>, Petr Mladek <pmladek@suse.com>
References: <20261118145125.29399-1-stf_xl@wp.pl>
 <20261118145125.29399-4-stf_xl@wp.pl>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261118145125.29399-4-stf_xl@wp.pl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/18/26 3:51 PM, Stanislaw Gruszka wrote:
> is_core_symbol() returns early for livepatch modules, preventing their
> core text symbols from entering the sorted index. Address lookup
> therefore falls back to a linear scan.
> 
> Allow eligible core text symbols to be indexed while preserving all
> livepatch symbols, so core text address lookups can use binary search.
> 
> Signed-off-by: Stanislaw Gruszka <stf_xl@wp.pl>
> ---
>  kernel/module/kallsyms.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
> 
> diff --git a/kernel/module/kallsyms.c b/kernel/module/kallsyms.c
> index 4e7a1c5a3b8b..8f8ac540ab5f 100644
> --- a/kernel/module/kallsyms.c
> +++ b/kernel/module/kallsyms.c
> @@ -82,17 +82,18 @@ static unsigned int is_core_symbol(struct module *mod,
>  {
>  	const Elf_Shdr *sec;
>  	enum mod_mem_type type;
> +	bool is_lp = is_livepatch_module(mod);
>  
> -	if (symnum == 0 || is_livepatch_module(mod))
> +	if (symnum == 0)
>  		return 1;
>  
>  	if (src->st_shndx == SHN_UNDEF ||
>  	    src->st_shndx >= info->hdr->e_shnum ||
>  	    !src->st_name)
> -		return 0;
> +		return is_lp;
>  
>  	if (is_ignored_kernel_symbol(&info->strtab[src->st_name]))
> -		return 0;
> +		return is_lp;
>  
>  #ifdef CONFIG_KALLSYMS_ALL
>  	if (src->st_shndx == info->index.pcpu)
> @@ -106,7 +107,7 @@ static unsigned int is_core_symbol(struct module *mod,
>  	    || !(sec->sh_flags & SHF_EXECINSTR)
>  #endif
>  	    || mod_mem_type_is_init(type))
> -		return 0;
> +		return is_lp;
>  
>  	return 1 << (type == MOD_TEXT);
>  }

Looks ok to me. If is_core_symbol() is updated to return an enum as I'm
proposing on patch 2, the variable can be changed to something like:

	enum symbol_class lp_or_ignored =
		is_livepatch_module(mod) ? SYM_CORE_OTHER : SYM_IGNORED;

-- 
Thanks,
Petr
