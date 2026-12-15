Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328622;
	b=K+eyszclWjysRWlbjCG7XnE7OzImYFKJoqxvQM4HjpfmMtsBs3zSDehI7mfigl9DoMz8
	 t2do2z54bHzPbsExTQwwwPzG6U7vwbd/bjJXOJJx/v5lAKaX7nN0Mgjxg+cUVAq/Y7XcF
	 P3xlCE+Ha7PK0hrMwXBPbdXmSqlp6sMcvIzQEn3dfxFPvNovkdxmD6H8uE/w7r+SX9DD6
	 Io5d1k9Gn66LuKvubJ45VQZAaaj4SkV13VrGZpkEMkyrGCutlwv+dcHxOL5/4K21h26IT
	 1PLVyoyaFxgDJiv9ZotmTSavNvQyh96sc96qoq3qKm4hR32ss1QzCzs2nr7dqhR3N8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bpyKHk3zy7fkvImwcTop2S7F5STHJX0Sw9+kIGh6JvQ=;
	b=H4kwaLkkjVq7czU9ddt5lTGFcDpgCbECReWIGXB0nMLKC8xGp/6qrX7jpij1bCryQYrp
	 7ZnxW21mXPxU17J2BTjrw4ubhnhg4tUsO8CosZLLeq8oWvrD3mxy6r/lNMKjb5FMlTIih
	 yUyXiWLTItKsdiG/NE4EE+M6y3ECSPxc9v6NzK44M/PURd9ekHyL5hwmuqFN7KVCLodRM
	 I6CJaQuynC4Iq1mWOsxA1PEFHbmkUDzppWefK/KFF0PC367AV1NQZc0LK/ar+zuoFWTFi
	 3Z5MjDjShvkAjXjFDlHddwTnG1HOuhyRgBgfajz9G++8cR8tezbGfghtARRsm1yrBsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0u7y5zr;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A66606A322
	for <linux-modules@vger.kernel.org>; Tue, 15 Dec 2026 09:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40A66606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0u7y5zr
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c37939f91fso387601e87.0
        for <linux-modules@vger.kernel.org>; Tue, 15 Dec 2026 01:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797328619; x=1797933419; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bpyKHk3zy7fkvImwcTop2S7F5STHJX0Sw9+kIGh6JvQ=;
        b=d0u7y5zrMwXFWsUJiH4Mwbmwgi43gfvaVIwCiufk728xsle9/95WUEMb/+3ai/PNo+
         Zi6XyqaIyM37rRcTaTOUI6O6HOufYm3SCJMibP9gPEJVbIJsK8kFZeKaZsZDobn5UqyZ
         mU73Dy31WGPZBAdFWmfHH9PnOmlqVsXbZ7WB0JgYkIZCMzh5YnDgZp4iN0YiV2PhWXp+
         0Deg70YLOEYLv9SMWaJ91EznnkyZO9lHTEFzc+fhOyYOnMoA649HIuCV7kUQgB+xIy9M
         MnTCfdcUF6HuFvbTkfQYSzoMWKLxNip1zAncwj0R1EShdSjwM6TUsIsbgq5cuanUEXa7
         c3iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328619; x=1797933419;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bpyKHk3zy7fkvImwcTop2S7F5STHJX0Sw9+kIGh6JvQ=;
        b=gVeCGbrr7ZsEalPj2Q+aJKW7sXy2BSAUX8fes8ctmXY+DNpt4A+o8ZH84LmSLrFax2
         sd9MwlRkJ0SEgOS4D5zTFevWDXtZXLR5qaQz45o6rqG/E+Fq4wabzmG7/byzlKett2Fj
         jqGXPzPujBjufw4qAVCp5gV6R2j2SbS5XXcmTUpyl6INSJnUzUy1JWa5dqbClihqo4xX
         xeX14FqHn9jF/7oix97FQPE3OUsfCJDMbGVs6h79fI8AMbbphTOiRIonrg+dC0iO+DRK
         cDEmeMwdiS2K9XokNwSIGsyouHlqO1wNAdnhfYpLr92a9Q25vjgLOg0eVyOszf1KftYT
         MYpQ==
X-Forwarded-Encrypted: i=1; AL+hErF3Qvjd0oFLxix8IIJHsWXqHhZh3kkkodS8xY7IRTAiGDqRFrZi/CYOARIgZBTAZCI/FB+9dQsba7n4/Pc/@vger.kernel.org
X-Gm-Message-State: AB4q+uEmF2C7fAfry9tH6ZffS1DV9FmrNUv1ADxjXGvsrKdZfOK1aH+u
	EMcDpooudVWvSxRYwIFSftGkFnJk4KPli+GcB7YuRt+VstERqtdEFnNCKqePo0g2
X-Gm-Gg: AZFdTZdW1OczC/2bDJpUS4LXwc2fNF2OHZ0D+HSw7XJEKHo/jzTKvmTw1IMT5+bMMaV
	9XV+ulys65Diqu6l/L4xoa1a5LdSfWWGT+K9vEicl+3vIBTcm7FqNX+OD1C9VT0eaSd2JdCXjlc
	0iPm/0Dn4M0mMONPxjBX//UmogThjsElbrLEcFcjjZ3PD4EUpOInBAsx+7rwkdOqM2rg+m7Ofg4
	kiCaNx+fSbe8li8bpTCl03SWvhnz73Bj41HIzhdCrEuIdW/jRrh5y7OseVPlOEvcvuelWSOpOD6
	wkhgzMKqLGXy73to/GnEf/uVPexGlg0WUkGOoTeEc1tcgSGZwkFkaW7oDVhDw01Rr/t8/PyKfY0
	EKDuhijs/9n1RVBvTec4SU8U4U4NM6dj7w3iE++p6/ndpjxu5zdrFrtSVCzpQtV6Sd1Hqfe2ko9
	dpQJDPALRvwzbDC+0OUd23nynGMDKpwzY3Cl4HEU/lXdmHkTazNXu6XlLVMMjzxkj9jEoM/nAYp
	7rXnMus6XooyTUAnlaFQ6QGXkmEk3X0piRzB46b1FlWctWHKX3uT5pJ6yk3sX8TnaEKirPjiLMs
	JsPP2nQBbMqQTOg1kQRCnW+BOlT/AMI3iUueogfPGMZIXD8HeK5DT4wqJ4sZsHZBpg==
X-Received: by 2002:a05:600c:628e:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bd8b92dce2mr40367465e9.16.1797328608021;
        Tue, 15 Dec 2026 01:56:48 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790912sm69113615e9.7.2026.12.15.01.56.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:56:47 -0800 (PST)
Date: Tue, 15 Dec 2026 09:56:46 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Julian Braha <julianbraha@gmail.com>
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
 Sasha Levin <sashal@kernel.org>, Sami Tolvanen <samitolvanen@google.com>,
 linux-kernel@vger.kernel.org, linux-modules@vger.kernel.org,
 linux-kbuild@vger.kernel.org, torvalds@linux-foundation.org, ljs@kernel.org
Subject: Re: [PATCH v2 2/3] scripts: use the high hash bits to select host
 hash table buckets
Message-ID: <20261215095646.171df36d@pumpkin>
In-Reply-To: <20261215-b4-hashtable-fix-v2-2-36e49820a90e@gmail.com>
References: <20261215-b4-hashtable-fix-v2-0-36e49820a90e@gmail.com>
	<20261215-b4-hashtable-fix-v2-2-36e49820a90e@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 02:37:13 +0000
Julian Braha <julianbraha@gmail.com> wrote:

> As Linus noted when reporting the 'make oldconfig' performance issue,
> when the kernel's internal hash table implementation was copied over for
> Kconfig to use, it also passed '(key) % HASH_SIZE(table)' to hash_head()
> causing it to use the low hash bits to select the bucket.
> 
> To keep the hash table interface simplified (since all of the host hash
> tables have constant sizes), let's keep track of the size within the
> implementation. To do this efficiently, we make the hash table a union and
> track the hash table size in the array length of its 'hash_bits' field.
> 
> Add HASHTABLE_DEFINE_EXTERN() so Kconfig can define its two tables
> with the same types as their extern declarations.
> 
> With this change, the longest bucket chain is shortened from an average of
> 631 entries to 35, and the number of occupied buckets also increases from
> an average of 6,316 to 16,382 out of 16,384. Benchmarks used across 100
> runs of 'make oldconfig' on x86-64.
> 
> Reported-by: Linus Torvalds <torvalds@linux-foundation.org>
> Closes: https://lore.kernel.org/all/CAHk-=wi_GuySe0L-uCAM2+nScCLYGBp5BLi6UUPR1gALmNM_3w@mail.gmail.com/
> Suggested-by: Linus Torvalds <torvalds@linux-foundation.org>
> Acked-by: Linus Torvalds <torvalds@linux-foundation.org>
> Signed-off-by: Julian Braha <julianbraha@gmail.com>
> ---
>  scripts/include/hashtable.h | 29 +++++++++++++++++------------
>  scripts/kconfig/expr.c      |  2 +-
>  scripts/kconfig/symbol.c    |  2 +-
>  3 files changed, 19 insertions(+), 14 deletions(-)
> 
> diff --git a/scripts/include/hashtable.h b/scripts/include/hashtable.h
> index c529caa83775..78d63eb96fc4 100644
> --- a/scripts/include/hashtable.h
> +++ b/scripts/include/hashtable.h
> @@ -5,15 +5,23 @@
>  #include "array_size.h"
>  #include "list.h"
>  
> -#define HASH_SIZE(name) (ARRAY_SIZE(name))
> +#define HASHTABLE_DECLARE(name, bits)			\
> +	union {						\
> +		struct hlist_head hlist[1 << (bits)];	\
> +		char hash_bits[bits];			\
> +	} name
>  
> -#define HASHTABLE_DECLARE(name, bits)		struct hlist_head name[1 << (bits)]
> +#define HASHTABLE_DEFINE(name, bits) \
> +	HASHTABLE_DECLARE(name, bits) = { { [0 ... ((1 << (bits)) - 1)] = HLIST_HEAD_INIT } }

I'd use the designated initialiser { .hlist = {
You can also use HASH_SIZE() here (as in HASHTABLE_DEFINE_EXTERN below).
That also means you can have a common:
#define HLIST_INIT(name) { .hlist = { [0 ... HASH_SIZE(name) - 1] = HLIST_HEAD_INIT } }

>  
> -#define HASHTABLE_DEFINE(name, bits)						\
> -	HASHTABLE_DECLARE(name, bits) =						\
> -			{ [0 ... ((1 << (bits)) - 1)] = HLIST_HEAD_INIT }
> +/* Define a table already declared extern with HASHTABLE_DECLARE() */
> +#define HASHTABLE_DEFINE_EXTERN(name) \
> +	typeof(name) name = { { [0 ... HASH_SIZE(name) - 1] = HLIST_HEAD_INIT } }

That is badly named, it doesn't define an 'extern' of anything.

David

>  
> -#define hash_head(table, key)		(&(table)[(key) % HASH_SIZE(table)])
> +#define HASH_BITS(name) (sizeof((name).hash_bits))
> +#define HASH_SIZE(name) ARRAY_SIZE((name).hlist)
> +
> +#define hash_head(table, key)	(&(table).hlist[(unsigned)(key) >> (32-HASH_BITS(table))])
>  
>  static inline void __hash_init(struct hlist_head *ht, unsigned int sz)
>  {
> @@ -26,11 +34,8 @@ static inline void __hash_init(struct hlist_head *ht, unsigned int sz)
>  /**
>   * hash_init - initialize a hash table
>   * @table: hashtable to be initialized
> - *
> - * This has to be a macro since HASH_SIZE() will not work on pointers since
> - * it calculates the size during preprocessing.
>   */
> -#define hash_init(table) __hash_init(table, HASH_SIZE(table))
> +#define hash_init(table) __hash_init((table).hlist, HASH_SIZE(table))
>  
>  /**
>   * hash_add - add an object to a hashtable
> @@ -58,7 +63,7 @@ static inline void hash_del(struct hlist_node *node)
>   */
>  #define hash_for_each(table, obj, member)				\
>  	for (int _bkt = 0; _bkt < HASH_SIZE(table); _bkt++)		\
> -		hlist_for_each_entry(obj, &table[_bkt], member)
> +		hlist_for_each_entry(obj, &(table).hlist[_bkt], member)
>  
>  /**
>   * hash_for_each_safe - iterate over a hashtable safe against removal of
> @@ -70,7 +75,7 @@ static inline void hash_del(struct hlist_node *node)
>   */
>  #define hash_for_each_safe(table, obj, tmp, member)			\
>  	for (int _bkt = 0; _bkt < HASH_SIZE(table); _bkt++)		\
> -		hlist_for_each_entry_safe(obj, tmp, &table[_bkt], member)
> +		hlist_for_each_entry_safe(obj, tmp, &(table).hlist[_bkt], member)
>  
>  /**
>   * hash_for_each_possible - iterate over all possible objects hashing to the
> diff --git a/scripts/kconfig/expr.c b/scripts/kconfig/expr.c
> index 27278830de98..26b0a64b5cb5 100644
> --- a/scripts/kconfig/expr.c
> +++ b/scripts/kconfig/expr.c
> @@ -16,7 +16,7 @@
>  
>  #define DEBUG_EXPR	0
>  
> -HASHTABLE_DEFINE(expr_hashtable, EXPR_HASH_BITS);
> +HASHTABLE_DEFINE_EXTERN(expr_hashtable);
>  
>  static struct expr *expr_eliminate_yn(struct expr *e);
>  
> diff --git a/scripts/kconfig/symbol.c b/scripts/kconfig/symbol.c
> index 87b88b6feeaa..c20cd000c273 100644
> --- a/scripts/kconfig/symbol.c
> +++ b/scripts/kconfig/symbol.c
> @@ -971,7 +971,7 @@ bool sym_is_choice_value(const struct symbol *sym)
>  	return !list_empty(&sym->choice_link);
>  }
>  
> -HASHTABLE_DEFINE(sym_hashtable, SYMBOL_HASH_BITS);
> +HASHTABLE_DEFINE_EXTERN(sym_hashtable);
>  
>  struct symbol *sym_lookup(const char *name, int flags)
>  {
> 

