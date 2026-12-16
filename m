Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423232;
	b=XTCU25D43RqioC8r2f2Ylqt9pl5QAzMcefN22w0aIOw9vmjJP1fzLdwOY2Ree4rYLYb+
	 KTz9Ajc9MApy43HJ3obLonixdlfXUhw8AD6PB4kyemF6nmIxN7kGjDMUdMD1196d2WJje
	 NFCttZ4tv8ooKYVLGaYDQvX7bVSQqocaMHRLDOEUQCERPCKbWsI/jpbBUZxJyOjpuJRNq
	 pHxDSwZcOjuqOF9MzCBroiC6NiQXMgYjxCJyqZZMm8XYGwgPKJOStuwkpJQsBS4Cut2Ns
	 HY6WGYNKJyZXZ++EwpD5leIX+Pc99rBYjuEDFo0IVt0TBJufHn+OepISbvLXHas/pCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BeYgGkG34RAFD7p9U1D0l6cGdIGxx7CyiFfWq5kAl2U=;
	b=d7fX4DspHnc64inAI1+jnk0IePE+yLIzl7PGBAd1q34Y3Y1x0fzIOF3aqaGKkGXKRjHN
	 fOGr26kq+QhzgLGNq7HQQRdFa8jExoHAZF8keWlW8qRFVbVpp27HjdGP72+y3cNWbkFsW
	 C+L1Z+lsC4YuwnJDIt/MmR2cYOYMs6VZAOVB7EpNk7L5JDYqNr3G+Sx/iriUyvIduJNc6
	 PCSBEz8iAkw0LSknYFMguqQc4i0E8u6IQwr2RTJppsXr1MynNCVP0hJLMeJ/JKtjjIzId
	 4F8dUlR1wojf/emQ3eqJaM01wUoe0oIF8mCwCnWAxObHMO0CGXxoLghNPl5UUE/0Uaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LzxVU2+y;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B819606A321
	for <linux-modules@vger.kernel.org>; Wed, 16 Dec 2026 12:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B819606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LzxVU2+y
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1178950f8f.2
        for <linux-modules@vger.kernel.org>; Wed, 16 Dec 2026 04:13:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797423230; x=1798028030; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BeYgGkG34RAFD7p9U1D0l6cGdIGxx7CyiFfWq5kAl2U=;
        b=LzxVU2+yr6Mke51BPaZ2WbbQArdSc9THV5SM1iQX4SI2AdZmtwMrqJf55AkUJV6Tt3
         ZY52USS0eg3SpOXAJ1vYwbFStSqYzV0mUSSQzcBbMjRVCPVIVzYPsOI0XkwjpjWUDOFY
         KAjRJWw+CeCY3qWFS9uWRyGJSyytRYF4276Nz1f0j6A5o0JK/KLo94VjbY45AcaMS0lO
         rxHRVbgsWQxgHcW/JlIncxDdJZGKKIJ8b2M/Z+CBwkUOhP05IVLapjsQAsh1O0pptSar
         F3frgVTBvBQQ2i5ea/oVtFflIfdnwJLTpldIzJsQJo20HyStkaLWB/sUoX+5rzeQ1mj3
         MCag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423230; x=1798028030;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BeYgGkG34RAFD7p9U1D0l6cGdIGxx7CyiFfWq5kAl2U=;
        b=y7awSX8jQs66+sOwxJQy+fMJQFtbHfE5/GKdi28flSGQDodQt+q4VxV/0kyZ9w6MXu
         /PBzhJpf8UxeNeyw024ljTVeCu7x4J3gHUde4OYq5UDdvfdVl544n3qNVAoaROzkQfRj
         1Z710LdsHaHG71L7yy2BWoquLlaVBP3iU1OgwWMmDew/5TDLRpE9+CdyprZtKUdBgvGn
         CHhSTtB4T0fa60UVZqQ4ArNOUlXWOf3f1a54OO6WJeKnv580pPmyJusTLZ3h4+NLWPx4
         71S3JLQKe72+ovn9kc6CblXegQrJ1lg39Fi5ptQOf9xE2pGbby2inBKAID+x8TbSWa6h
         VcSA==
X-Forwarded-Encrypted: i=1; AL+hErGvHM0U9YGWT0+YDqBttkYkOZSK4IkoPVOHjNULFM3ZJZXY4stCwpq+yns9efQ7kGCgvMA+Q9+En633x28M@vger.kernel.org
X-Gm-Message-State: AB4q+uHCG6HbQQWb0IcAW03vFKHPkazRWRG2HMGDVmfV9b0rhdfKATHL
	m20n01EorcANXmYe/LQjPbKhWdC6z/dzM9S7xCLG4dDVSf4J8HdtJ5STtMOyqP54WsU=
X-Gm-Gg: AZFdTZcRXaCIO/JCc4HcbEbzLYVqoccWbLocNGgBwO6nOqdvGG+frM5d/HQ/IHtAsdW
	Yjpzcl2EbptYi+4Yp5tVB0pInAR/ai5r7EtxrIDAlIXd/Yl6WuOmAk4OgPvTg1y4vwxzJcfyIjw
	dVnsIg3rwCniWAetWFE7s4yZqNrZd1ka/O4wjlF586Ae/4a//rvHaeKBr245d285bXgwiOfa54F
	bro/dj3Sd5aEatF+c0qWTXFdQQcqScJqZ0yQyU1zTBRA5wHL3N4S+Xjv7o7vN4cCUT7QEwdfY80
	XrkuTVEAJDGyoQLdNfAoNTWvfxAoHelt2WWvBWR2cDgCfs3IImn85Je17HdVVyh9gKbxaZr18w/
	FqHdUPkDrTVceNY+pWoUbcyLS8mfnK5yNzbtym0/g3aOIRXioCx0kNxFI71LNIAvlgmOU1vbKJX
	od9iR4tWzz9VUoVKi9b/2xN2EFBFTewfeI3YBdj9yz8yLyqEmj2+7NYfaKi2jr5QDH1wnMawUgk
	WHPMP3uIP5UtfsoLDOfWPYi0+3fXLYKL5Vz/KT2h+EajvBxkf3aSbfkAsAGcUsDf1B5+vh1X6px
	IuGAP4DnQpelhWpZoav1djB3FrAT969YOnH3maTNl3zmKTbtFmq7RHhBLkCb4RFv/3lrcY+/t2o
	rBss1m82Q55I=
X-Received: by 2002:a05:600c:6986:b0:4bd:8f32:ac08 with SMTP id 5b1f17b1804b1-4bd936a268dmr38686865e9.6.1797423229811;
        Wed, 16 Dec 2026 04:13:49 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm134189925e9.13.2026.12.16.04.13.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:13:49 -0800 (PST)
Message-ID: <57a08488-c57d-4256-b9f3-9c6049261591@suse.com>
Date: Wed, 16 Dec 2026 13:13:48 +0100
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
Subject: Re: [PATCH v3 1/4] module: Remove BUG_ON() from
 strong_try_module_get()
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
 <20261208005001.15208-2-mason@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261208005001.15208-2-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 10:29 PM, Chris Mason wrote:
> symbol_get() causes a use-after-free if it races with a failed load of
> the symbol's module, and oopses if it races with an unload.
> 
> find_symbol() skips modules in MODULE_STATE_UNFORMED, but free_module()
> can set that state right afterwards. strong_try_module_get() then hits
> its BUG_ON().
> 
> If free_module() sets that state right after the BUG_ON() check,
> try_module_get() only fails if refcnt is 0. After a failed load, refcnt
> is still 1, so symbol_get() succeeds:
> 
>     symbol lookup                 module load
>     =============                 ===========
>                                   mod->init() fails
>                                   mod->state = MODULE_STATE_GOING
>     symbol_get()
>       find_symbol()
>       strong_try_module_get()
>                                   free_module()
>                                     mod->state = MODULE_STATE_UNFORMED
>         try_module_get()
>     use the symbol
>       /* use after free */
> 
> The fix used here is to accept only modules in MODULE_STATE_LIVE.
> 
> Fixes: 944a1fa01266 ("module: don't unlink the module until we've removed all exposure.")
> Signed-off-by: Chris Mason <mason@kernel.org>

Looks ok to me.

Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>

As a side note, I think find_symbol() could take a parameter indicating
whether it should consider only MODULE_STATE_LIVE modules or also
MODULE_STATE_COMING ones, which would allow checking earlier if a given
symbol is really available. It seems like only verify_exported_symbols()
needs to consider symbols in MODULE_STATE_COMING modules.

-- 
Cheers,
Petr
