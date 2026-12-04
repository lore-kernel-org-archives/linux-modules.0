Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378752;
	b=rK3z4rfmR3X3THvobP4u4sSyS5NVbXotQxnRbvur58KFlcNHjh7W3AkDp97ci/sPvmv0
	 ZroEF/9RPDu4CEkLUhl4bDEWiAceilUgKTW+IgU2Xq+7XeeGffKgVyT0LIkB15jb+N3fr
	 tdeb+ViAbgMsbmoyLno6kkZS2xrHMFDi5n3bGAMi1b3L/+ioayXTMX1z5kfR+W2vkWiGq
	 uqNt3CDDZPQ3GZ8s/NVDP2ZZ4bK/KoASXrUxBIM9rb25ARKqE3HBET+/YQT+IZQiqv+A6
	 aJiSy18RogRWv1rzzaEcg6hFyiU9VjAb3uovLjV3WwIBo+AP0qVbnUkN5KObJ9WUtwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DttYcUFcUCsZqGv2VoKbpyo3b+B1BSHztbfBFhGy5Vo=;
	b=LPTB7FXDVXJ7Y41BjGhxUWXBQFq44FI5zavZ+X479bF5msC+QeAvle6rs8C94EFnWRTw
	 l6o05+Wn96k7GKZM/GmvhIb1ybUfAc2dE8rHtrM1AFo9cADzpPDTFMPOEjLYy+2f1At7K
	 sjoDOfMn89uCKB15wtI0LLeCwUn7nw5f9eI3ZK4E5b6GRaVIbsxRxLYZHSywb1s/5UAzd
	 l72VFbubk+bQ1jNf5FK60xdW3YvbLQ51SED/9k5HSqW3yBETLX7BKG+SHkCnAoEpS5i8J
	 Bb5/4mDWrnmmmSV+6HtJ742i8ZBtAuF7+1VuJVUNgsPXbdkN9fUnB7WlaARFnW0mKGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rINB9CRN;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A1FD606A334
	for <linux-modules@vger.kernel.org>; Fri,  4 Dec 2026 10:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A1FD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rINB9CRN
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so4204415e9.0
        for <linux-modules@vger.kernel.org>; Fri, 04 Dec 2026 02:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378750; x=1796983550; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DttYcUFcUCsZqGv2VoKbpyo3b+B1BSHztbfBFhGy5Vo=;
        b=rINB9CRNXpLkNVfW9Xbo/e3Kcsop1bkHUibGi6wQdkoDP3HCPR6df+jv+CkrIv1x1K
         JhxRh5CT7uxLkq8rDn3tz8dROYZC89IQVuKJlXzBW5XaZ/f6gsT3wk0/lYWI3+OgD/JC
         ussONPNzY5nsaAfJ5b1jFmFECdYmaqALFtlEDO0u37eaAS0MXrx9oUk63JdiZ2ILw0rx
         2IDU6CHkGcgKGyIFhgemWqp2dcw6629cMkcEQx0+VsPXbSeBxxCYzpOCiOW+76iu0ScW
         GE0NtSZnsqLE+5Ytst6AinSs+9vgejMH/E89wcb0XL2WGg89P85xtevtDB8AJlzDfCpK
         iRaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378750; x=1796983550;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DttYcUFcUCsZqGv2VoKbpyo3b+B1BSHztbfBFhGy5Vo=;
        b=YCdiGGOy/t+RCvlTmpCBIOcKyCKGXX/iYQDb0/83s7rk1lkMcxVWReTpdALF/WP+Bh
         R8KbAo/Fto9NtNDwvJ6QXQ4aIkT0AsMSn8pGGintv0VTvHN7ca4M/XXPsKA8QRFwYSFx
         ynq+WtfXTGVqp6CyEN451nClROiQMPQfWD+8OlAjMKnTnnmmlM0FrwDx1bxdtnhnkQj7
         2Vg/iMEN8QabJNHniiA65JcDboF9ErybbyfOFydEBctt5pXoYE86ppv443r1asbg9Y6M
         EiMEWNuc0QoXeKR+bQ2emMlxfQtR5rgnWszH76HgEaAFC+ZjXEkihjgkWUPB62hRA2oF
         osNQ==
X-Forwarded-Encrypted: i=1; AL+hErFHOcrmUJKOAdtwST6yfr5vLRKuk2BTV/yZ//paTfWz1sVp9N+We0i6ugCMH3yd0+LSR0AC5FfJfv6S9EGC@vger.kernel.org
X-Gm-Message-State: APuU4Z+O8rRV2X0GlE/20Xb3CbTf/9OIX7CudSIjdtzZkwimtew8Tl67
	7kofbdC8M69JSTZ7UQnvZrNl4WA9o5M0OwqQrGGnVI8tQQeXHzGMMcIJoMA7EA==
X-Gm-Gg: AZFdTZe9pmRUS1jiRo0rB5d3omBJe5n9bis0sqDIe3vq+XHGEO8A8LzTQL+0kwEFHor
	id8TytjqGr4ZKm2YONMxtpeK2ovCowSsyZR2qUZmwfMuUQKOOWCJx6YUiex1zQLEYzi4kF4S1ov
	8a8d6t+nInqs6ZwijpN6bP27nzVaJ5H54xXisGlfKTTSxywHT5eYgQ39YIHAOGmHrN+IbcKD7NY
	pX+hGs5mfYUNLamHl+01F9Zyl/BJePsc5/A4XtqZh44ytV/iPGcLi0E11MPtiRuq5xlo8iIoOLy
	6Mmmtm1+Y6MAckKGDkyl54fGlKX6W9nvh+CEOS0J4uUL79JoG0Barcj5IKo+Rt/xG5QyFxViPPz
	cWIDc3+jQnxAtxCTJO9NAAzwry/3pdT/cB5WARm//aLK3CSnNts3pEh6/tetMMU6cmwM//NqAFV
	3jvyyJfPfrnrT4DL0pEi2Yr69OREBjv1Fs+4etMXQLMB9IQyDF08iahJoZsEHsxbgWSlJY5i2e3
	u2ds8kQf5GFzkzRO/R6a/W/ttfbjTe2JYYk5Z+Fk8hefr2sBtMPP4GhZ/t7ag==
X-Received: by 2002:a05:600c:8b64:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bbeb89563bmr25599105e9.16.1796378750321;
        Fri, 04 Dec 2026 02:05:50 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f3635csm4325016f8f.26.2026.12.04.02.05.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:49 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Fri, 4 Dec 2026 11:05:47 +0100
To: Chris Mason <mason@kernel.org>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, song@kernel.org, eddyz87@gmail.com,
	memxor@gmail.com, martin.lau@linux.dev, yonghong.song@linux.dev,
	emil@etsalapatis.com, ihor.solodrai@linux.dev, rostedt@goodmis.org,
	mhiramat@kernel.org, mathieu.desnoyers@efficios.com,
	mjambigi@linux.ibm.com, petr.pavlu@suse.com,
	linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf 2/2] bpf: Reject kprobe_multi links on coming modules
Message-ID: <axKQe6swZjR5d65A@krava>
References: <20261203202617.31741-1-mason@kernel.org>
 <20261203202617.31741-3-mason@kernel.org>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203202617.31741-3-mason@kernel.org>

On Thu, Dec 03, 2026 at 03:26:17PM -0500, Chris Mason wrote:
> bpf_kprobe_multi_link_release() hits a use-after-free on struct module
> if a probed module fails to load.
> 
> get_modules_for_addrs() pins each probed module with try_module_get(),
> which also succeeds in MODULE_STATE_COMING. But the error paths of
> load_module() and do_init_module() free the module without checking
> refcnt:
> 
>     module load                         kprobe_multi link
>     ===========                         =================
>     complete_formation()
>       mod->state = MODULE_STATE_COMING
>                                         bpf_kprobe_multi_link_attach()
>                                           get_modules_for_addrs()
>                                             try_module_get()
>     do_init_module()
>       mod->init() fails
>       free_module()
>                                         bpf_kprobe_multi_link_release()
>                                           module_put()
>                                             /* use after free */
> 
> The fix used here is to pin a module only once it is live, as
> btf_try_get_module() does.

I wonder this is a problem in other places as well, like in
trace_event_try_get_ref and possibly other places

jirka


> 
> Fixes: e22061b2d309 ("bpf: Take module reference on kprobe_multi link")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
>  kernel/trace/bpf_trace.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
> index 7ad178c3d04db..dbe68a0805db9 100644
> --- a/kernel/trace/bpf_trace.c
> +++ b/kernel/trace/bpf_trace.c
> @@ -2780,7 +2780,10 @@ static int get_modules_for_addrs(struct module ***mods, unsigned long *addrs, u3
>  				skip_add = true;
>  				break; /* scoped_guard */
>  			}
> -			if (!try_module_get(mod))
> +			/* A failed load frees the module despite references */
> +			if (module_is_coming(mod))
> +				err = -EBUSY;
> +			else if (mod->state != MODULE_STATE_LIVE || !try_module_get(mod))
>  				err = -EINVAL;
>  		}
>  		if (skip_add)
> -- 
> 2.55.0
> 
