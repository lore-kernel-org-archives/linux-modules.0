Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646574;
	b=TIkHc5Inrxofenl/d0L3BqaDRAcEskmztCrMuX3PK0EDs54L0T3QVX1dSUGGNrimFQvj
	 oz6awUWgFKZWDus5tQlK9dHwcsm9tm3mhTfhszCv1tyUe5vJr+ciMtPG3GSOpuDciT/1V
	 PLmGpFE2tFOLYKXLNR/UER63jqpvmkvxffgHXC6X2cxj4DgE6ca4C+L7oKj0P9Pxyd5ft
	 zZfbLFqCV/w3C/u8JvQ9U6leH3O9jUPo7kUWUl2XaPT847uptJUh2n3OgCidTGL7sTMiy
	 sr9Mp5GKeRGZhhLhk99KPOsj/5HtsB00W0X7tcWfpLj0se3N2JgMOi3GfrFoocskWHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1cddHBerSlShT85PSjabVt+USrkULVgn8QKn+2kRtrk=;
	b=C93zBxLj8yHak+1274n+eLOOe9b40ZhUPUBKB/ovvlUWBHqpbJcWYIYHGWLT/67orlCk
	 lXIPX7U/jZFNpFQftDaZs4BH9376cUdxoKaTyVFsZ4cubF7LGJGFIE4ls4TErsdHi1+Ll
	 ZNkHeAGzYMIPqjwohtSSmuvXb+3Cp9MYGIA6q8zaU8V8f8OfaMHpXEB20LP7g/TQ0a6QX
	 iExqPD5TW2HoazGz6xx0oGiPgFj/kTH1sSN79JqLwzFH9WE5vUg74enbou/BjbeRLNeyZ
	 k9NQ8iBAyESNIZ2mqWJXWRC6e5d1rF/KMEukGkmTkgMLBe8+67qcrgbUyC4o6udXDLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=epozrajo;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07322606A684
	for <linux-modules@vger.kernel.org>; Wed, 30 Dec 2026 16:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07322606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=epozrajo
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so47958215e9.1
        for <linux-modules@vger.kernel.org>; Wed, 30 Dec 2026 08:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798646572; x=1799251372; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1cddHBerSlShT85PSjabVt+USrkULVgn8QKn+2kRtrk=;
        b=epozrajobjehHFqI7tzV/HNeK72c/qsU/G8ooyzGzBzH3B9jD+3wZTe/+3EHhNBUjD
         QXlVn+lylwhAHuo2n5o+hfpxOe8kfW/VSeLCcCpCEb+gXkhDRSBl3o3zhjrpIFsSXu7N
         reDFYtROhJ9PzEf84BwQ4Fy0FmdrCe6uRkPgqkAWkQ43wOScOkJgXvOBJZZTy9VZ2EGV
         TjZdLcqToZlvQ5T2mP2iPDvCRGUz2QgZ7M5ofjd3LlAQYnoGTAWYszoHjAC9HW7fZqM0
         epBiLTzUk73AUdYQVDOsSiNEC+Jo4xOsjW8oI2WC9vzRgdW5s4EyLVIeTubSfeE0uKwr
         sEvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646572; x=1799251372;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1cddHBerSlShT85PSjabVt+USrkULVgn8QKn+2kRtrk=;
        b=21/h5/xhNaCZL3DKPONx5SjHqlfS6s17hes/TDpLd0I73u197PG2DGTgBOwPnOCACx
         Cr4AmSrEaQxH6JFrDVnXXadCTAbDroaAj26+1s0tPKoYJ+Ap6uycX5/htSxAFqIgpsuz
         LzHILRJBgdTNX4etn2dvwhYgy2u3iRQ6K9ONgtmzRYK083uPCJWgVD2G0OvV7l3DlvSb
         AY7LQIs8hYxU+jr0sdmzFzqZQW+xdbmNcTlo5xQcz5czgzV7h7K1Zr8EZNO7NgnJnaUM
         qS6qtzJy68SRJaSU6yx59E2OV9WIMLxO3iP0Ux7ysHwqDR7F5wI2cPjJQLRsfpkQahwz
         So9w==
X-Forwarded-Encrypted: i=1; AL+hErGFw9Nq6mOwlvR+EWfxsqWTSLVE7dZkFrFubQ16RF+p1CP85bs+gj0duCSxxgx2Pr2647LqlgMGDKeHEJNS@vger.kernel.org
X-Gm-Message-State: AB4q+uGJR+VgxMyinqc6odQhLWBzgU3bKZtvVGj49VlQR6sHJ/RPPQuS
	KtnMHCJD5Z24yB8wmcHOyAuUuwGqK2BsLQO6nJMfH4ddfo20aD80zSRuf4EeKHa47Jw=
X-Gm-Gg: AZFdTZdhgkIxnpbgPaiX0GrkiIuex+EmFbXuI3LX1uzN2KUv4Uelzo0ACLvN1qFhNSc
	MCW+eReAsXezRkwpntVHP9wEJnlrP21iblE7bcOCqgOEoGTC1ro5Z9Jr16IN69G6YfM1gYO6GlU
	nt+kjBXQdpuaY20HhhaZPEjXGUyM6knru7BC0Aq0hiWQh4a/nsUtdtgoleUxiqTvQXpoKzR1qhr
	S0ylWyS0ZaJq/YX7Q9KZFzFC0WDCL1jYIxmFS5ayN8W6MtEubDQAtYLp4xYuyZxmrKop0z1ifun
	qznqyNLB1YzV7vHLFsvJdsy70gKlN9QgtImofDxUBsNFL3okLFpGl3QjVEEakhS37mbg2hypJ1d
	ZZLAs3Bmu644SkmKVUH0x0Y7ZnL0KaPlsLJVHSwdnQOo2c++wDp+/XjB0bVRAiS6bpCUH4+Ok16
	SoTrZmT1tLMfDLgsUJcEQrLXovlC68uLLCxNuUpKDN+L7farEZeY9cf0Lhpl+4CHjeWM207fgjh
	rUKau/Y60YcvF3abWTevgESnl4xoupUtp1U0CMBiumEQQSOrbonFDgGteZNdNYt44lXS4UhWnbR
	0PWGtADV59E0Z03wdi57+geUNbPlVgCPSJQ6NqMIuZydGncftG1BuG0v7dbPDgoKygoFpmelwl5
	udv14N952v8E=
X-Received: by 2002:a05:600c:4e4b:b0:4bd:d4b0:93f2 with SMTP id 5b1f17b1804b1-4bdd4b0941bmr399316475e9.16.1798646572249;
        Wed, 30 Dec 2026 08:02:52 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm827783425e9.15.2026.12.30.08.02.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 08:02:50 -0800 (PST)
Message-ID: <40dc1f37-a04d-4a73-9405-31f80aec1c68@suse.com>
Date: Wed, 30 Dec 2026 17:02:50 +0100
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
Subject: Re: [PATCH] module: load codetags before parsing parameters
To: desmitry@gmail.com
Cc: Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 Suren Baghdasaryan <surenb@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Kent Overstreet <kent.overstreet@linux.dev>, Hao Ge <hao.ge@linux.dev>,
 linux-mm@kvack.org, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261227-module-codetag-params-v1-1-f1d036a153fc@gmail.com>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261227-module-codetag-params-v1-1-f1d036a153fc@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/27/26 6:59 AM, Dmitry Bakhmatov via B4 Relay wrote:
> From: Dmitry Bakhmatov <desmitry@gmail.com>
> 
> The callback of a module parameter may allocate memory. With memory
> allocation profiling enabled, the allocation is accounted to a tag of the
> module, but load_module() calls parse_args() before codetag_load_module()
> allocates the per-CPU counters of the tags. The kernel then writes through
> a NULL per-CPU pointer:
> 
>   BUG: unable to handle page fault for address: ffff88809db24008
>   RIP: 0010:__alloc_tagging_slab_alloc_hook+0xf7/0x130
>   Call Trace:
>    __kmalloc_noprof+0x17c/0x190
>    quirks_param_set+0xd7/0x340 [nvme]
>    parse_args+0x12c/0x260
>    load_module+0x168a/0x1890
> 
> This one is nvme.quirks= with nvme built as a module. When it happens in
> the initramfs, the machine doesn't find its root disk.
> 
> Load the codetags right before parse_args(). Unload them when one of the
> steps that follow fails; that wasn't needed as long as
> codetag_load_module() came last.
> 
> Fixes: 12ca42c23775 ("alloc_tag: allocate percpu counters for module tags dynamically")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Dmitry Bakhmatov <desmitry@gmail.com>

Looks ok to me from the module loader's perspective.

Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>

-- 
Thanks,
Petr
