Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649954;
	b=4/Oci9zUEKCu7gWuFEIx6ihYatNdW9gP9FiMkNNNjv66VssMO0RtZBLyrwtKkWuJ5BOc
	 iM9jNFtdakkC7ygcY00GfZHuDLoKusjz+HzIM3SJrPv/SLkwCoVcn3Yl1i+unD928ytcE
	 zw0+/4UlB3UedqBSCrHNI02+XfIqZUbENud4pOzI+Eq/bvDH99rdIcukkqxp+9ExzT+DM
	 /iEB/luNYSRwvB02WrFJH6J8AhF6p/mckrPS2gB+95pn89TWq33WzNuRvfA2Wv98+Ad64
	 fUwbWC56/pN/vSPnT7gc0eLKjawpKTOvi2B9AYiTV0Az6BXOMN0J8NWQkl1fO7CgL1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xs3IMF03cQGQVGv4mXwgwb/14VCrgz8wqyWEKn36Vkw=;
	b=k90I39/cBetTSraFSREQil3nGv9DLQQpm9BBIpGmLYMz0vFiEA3b8wnKm90zirPqUI/D
	 Gqcp5EQHvw2K99sClzTxiLrl2XuXxW1sGY3HX8Tbt2xG4Zdyt3SCGVZLH0Bi3mPkOw+u5
	 eeTY3QbO1Q1k7MEI0d5HQvUCmfFpjmh7/DLcCIg4rPeDP8WGMniR4pd5sGd8OUq8ivccf
	 FR13FUcLWfaK4s0R969AO6mNl2aauMC1+QCkx8TDV1eW+LA5HGtplchSB2/0mlR3m0VZj
	 iXl7Sfudg/TLcMNHHXy4gspwdq9VtsfThFkFSWRtCYFsiQz/uVjf6jSmeJXbqquJpTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IrsOutDu;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FA2606A684
	for <linux-modules@vger.kernel.org>; Wed, 30 Dec 2026 16:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8FA2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IrsOutDu
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so4160555e9.0
        for <linux-modules@vger.kernel.org>; Wed, 30 Dec 2026 08:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798649952; x=1799254752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xs3IMF03cQGQVGv4mXwgwb/14VCrgz8wqyWEKn36Vkw=;
        b=IrsOutDuKkdg9S/Twpfqm7RSupsXq5oxhPat6tZ2gn+Jhq72lzKbU3urvgrRwMWJqF
         xXJ5t8TSecff10IvebI0cdFWrGwUvmAM+C6XJB/ycW1dni0gJYvrOAR63NMwZXi4Gz+2
         my7GTUlluWWwa7MKwTpstAFiNyFcoNQUSgnmS1/VmtnJRIvnvD6poGNhJcZQsZ8k+Xa4
         0qZCN2goyXBVQW6MjWO3gKVgbn1Dc45aGkAt0OWqp2Dm3HNrKyPqdWYtv/YAw6Fft0yW
         kkUdHqOXPRpQO9ssrUjlqR026ZNzlCaft2qkjn9EQ3h/Gz1vFRSP8HrNpZ7c3UVpy2xx
         6VkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649952; x=1799254752;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xs3IMF03cQGQVGv4mXwgwb/14VCrgz8wqyWEKn36Vkw=;
        b=I2JIcJFzcGjlA1GtbmbxDIG4fQULvKikSKYBubPYYFTwJXIPY26f1N1g+yCzhiLE4c
         THkGyZb1U72nWKcN/zWcUOD/F4QDoMsd5Xp4TV7lCCmtKP80J3qD0U2ucdByJzryIYZL
         /tEUeYjkYJKbuo3PdSW2cO74MsuoEIWhNCeY/0kuGbn3sHmD2TKpCxqVzK7sDIZ8Zlrc
         rFfqcpG0lz4wJpLlea7T9/+Kv5jldGAo/0OLQFr85c9h1sgLQSDuxy4SxClH/LiulzNh
         K4d2m1dsKzz6K5+B7i6HdsevzpAUFAJs98wmhCuYoeoMlV1X+lFh+LEiL6azTsatm9uw
         GE/Q==
X-Forwarded-Encrypted: i=1; AL+hErEXVPhpJ7gjx4adFWb6Du5RgCsaCTjzM4eTjUDsCqC8zii56L2EA9qDoc1ymxG31pIK7JIaoKU9Qrz69CEh@vger.kernel.org
X-Gm-Message-State: AB4q+uFpp/sbKpyw2buln+BeJ9542Qycrk16vyr1ct8LT0w+MR0xwyTX
	BOznFQ2iz2OYPFjv2aZWsDrBIg8LXTxahZJFLIqQhE1E3yIFQKLGpI09wX1op4dSN50=
X-Gm-Gg: AZFdTZd0LslfVvyCMgN/ByIjHJyGrKQtagwkVg1OshBzyW4RzcZC7VD1Fzw+MzfRoKq
	v+eyFLRP5exem1UmMOnsOVtKXKK/WgIYh6QTK14F0dDwsSwSO6/LCUedEDiC1zPeyEOesowhee1
	GL12GzNQgbYwm5CYg6rxW2aalKI9xCzzsPTAiA4fW11ZFy8zoGvSe00mmVpVrMcE3vmDWubcZ+x
	d7Wd96alSP37+8Nk1HCzRPubuxXvEfJXrF3JibUPh9Y3p64PBNu2i3EtdbeUMI45BK1oODBzdhF
	adD5VCvnMLbjQej9B6X5pjG18l0/PYAZgBGBpqggeNFWlB4YOdMtpWOMKzwrtjKjadDiPV8tX5i
	xPMJL+3pDAhffwiU1hNWz3lUSBDOtQq4QkWHU2B1Cv8jqfutX3P+tA4K6HMzbfcOJ+G91XhnpHO
	ycDifQrLR/W0/AnUXG/M657YZzpYXJSYp/Nl1GJKAFFtA1o0V5R8bVuXhexBqrxW/nGo7C22FgZ
	usUsGHM44/hHi65TAwZYhKwd3wmYx5COmVCY5axc+L1jUAAuvvpbRB4adxZnbM50jRDoqZCkRLv
	Q0kUvpJfS6+Yya3AT2kFHV6XcW3E7/Z7YlVlpp+CSe5INAyIt70CWdXoy70icZmXZxdof5kOfz3
	9eufKk214uaA=
X-Received: by 2002:a05:600c:34c3:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bdcf8ba15amr420707735e9.6.1798649952229;
        Wed, 30 Dec 2026 08:59:12 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm663805105e9.2.2026.12.30.08.59.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 08:59:11 -0800 (PST)
Message-ID: <e05e55f8-b5a5-45c6-9aaf-55fbed95d619@suse.com>
Date: Wed, 30 Dec 2026 17:59:11 +0100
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
Subject: Re: [PATCH v3 5/6] dyndbg.lds.h: keep __dyndbg sections explicitly in
 module linker script
To: jim.cromie@gmail.com
Cc: Arnd Bergmann <arnd@arndb.de>, Jason Baron <jbaron@akamai.com>,
 Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-modules@vger.kernel.org,
 Andy Whitcroft <apw@canonical.com>, Joe Perches <joe@perches.com>
References: <20261226-vmlinux-lds-v3-0-245fba1c80de@gmail.com>
 <20261226-vmlinux-lds-v3-5-245fba1c80de@gmail.com>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261226-vmlinux-lds-v3-5-245fba1c80de@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/26/26 7:35 PM, Jim Cromie via B4 Relay wrote:
> From: Jim Cromie <jim.cromie@gmail.com>
> 
> Isolate dynamic-debug's linker script sections into
> include/asm-generic/dyndbg.lds.h with 2 macros:
> 
> - DYNDBG_SECTIONS(): move the 2 BOUNDED_SECTION_BY(__dyndbg*) calls
>   out of vmlinux.lds.h DATA_DATA into dyndbg.lds.h, preserving their
>   __dyndbg_classes then __dyndbg order.  vmlinux.lds.h now includes
>   dyndbg.lds.h and calls DYNDBG_SECTIONS().  DYNDBG_SECTIONS() stays
>   unguarded here to match existing vmlinux.lds.h behavior.
> 
> - MOD_DYNDBG_SECTIONS(): keeps the 2 sections by name with KEEP(),
>   aligns them to 8 bytes, and sets the output section base address to
>   0 for relocatable module linking.
> 
> dyndbg.lds.h includes bounded_sections.lds.h for BOUNDED_SECTION_BY().
> 
> scripts/module.lds.S now includes dyndbg.lds.h and calls
> MOD_DYNDBG_SECTIONS() right before MOD_SEPARATE_CODETAG_SECTIONS()
> (consistent with their placements in vmlinux.lds.h).
> 
> This isolates vmlinux.lds.h from further __dyndbg section additions.
> 
> Cc: Arnd Bergmann <arnd@arndb.de>
> Signed-off-by: Jim Cromie <jim.cromie@gmail.com>

The subject line should be adjusted, as the patch is now primarily about
isolating the dyndbg declarations into include/asm-generic/dyndbg.lds.h.

Looking at this again, there should currently be no need to explicitly
keep any sections in modules, since they are not linked with
--gc-sections. Strictly speaking, defining the dyndbg module sections in
MOD_DYNDBG_SECTIONS() is unnecessary, as the default linker behavior
should be sufficient.

Nonetheless, if you prefer to define these sections explicitly in
include/asm-generic/dyndbg.lds.h, I see no harm in adding
MOD_DYNDBG_SECTIONS().

Acked-by: Petr Pavlu <petr.pavlu@suse.com>

-- 
Cheers,
Petr
