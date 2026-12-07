Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645631;
	b=yE0faOkXO/ogHOozFf4wVTcC2VOBRdPrlNuNDuzUwKF33IYQMifjNWCoVBvQ4FstU8gj
	 7K7Zmkb2v20zay3cbSoRyNPCmhCJfCxVjPKISFirUeeWY+y4GH6Jevy2Yp1XMpkdRHHbP
	 ppHqdYArbGhrJEqpmQ124fiZKY9jRJSFur+DXNgY4AizLlchoJ3rDfgY/1XVTFn4hTyjh
	 hkvFRvUwyQHoF+JhCtzwYkoUdsrx2OgSFCyCWIQREy7H8qsC4tdWglH7+32RvLFP06zEQ
	 dRwC5FmUuGy8so+EhcbwEDNNA7kXt1s+hmnJpydwxVCZKjqmbM1F1WkIYgx3d15IcyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5J0+1MEB+vLtCj/kAXdWZIzCAVLGs00640frMHET5GY=;
	b=dyOVpfBpHcALsHVMmgd6YGyLXe0qEhb9VWaCpWXQMGhqKkh0U2MmCzzTP5cLDiHOh7lE
	 Yvyv20pG0Wr2+89B3J/8Gsfo1NmXhtus3U78barFvjnmTIWvV8Gc04DM4z2yR+8fv6Bq8
	 frLjHZWnYioFd3vGriikRhdk+HtVZrGaRZOHhtCP94nlA5Y8rdbAclLtxhNk8LsDQNjYO
	 TqJAQf2vD5U8U2VmH/GaQMcHtAZn1UvWmpLvTbZ99zDPe6B3IRCZaDudFzPUTCnkvsdno
	 7M2N45orgI+H8WLH6tSoDvm6pvYCPxgJCbCqwNM6Y0XLOn+DZ15AVadoLG/s5/8afKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="NKw/MlIZ";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79C9606A321
	for <linux-modules@vger.kernel.org>; Mon,  7 Dec 2026 12:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D79C9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NKw/MlIZ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so29406825e9.1
        for <linux-modules@vger.kernel.org>; Mon, 07 Dec 2026 04:13:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796645629; x=1797250429; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5J0+1MEB+vLtCj/kAXdWZIzCAVLGs00640frMHET5GY=;
        b=NKw/MlIZpJacZmlBDXiFJkR5baBWZV+/xeYDoh2T8bNqXz0GcOvJsztOGmN2MeoteI
         3InzMVe13Oml6G28XWmlAXVtXmCaXoqJDOZHW+YCw0i/nFd0Yx7qn8csXGwxmxL35ypy
         pcihJtDtvsgvuya51lQdltW/ksTo0nT8wF8dCNtye9GL+j1bDWfd4PObrA0D2MsX57o+
         zMVXVMk2DjWdG7Y3ZhesJNHu5QCZxV7JWwYoLPbyfEDl2wTRl2XsUBEbZiMdtrFuHRuD
         C7e6LUn6mOUhsw6W0D3W3pRx2OKKRtkhAAGU43fnlXKbFGu+zPqeWoh0u3L5JBjcgm9X
         jluw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645629; x=1797250429;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5J0+1MEB+vLtCj/kAXdWZIzCAVLGs00640frMHET5GY=;
        b=ax+Su+NxVMykCI8ugrBGF695na4ub5sBQcLonZwaS1jcUMgsyuwGo6mR0B7ZfBuU1h
         MHTpMomH+6RWWz/oAAIXZiRKNyV83M6sYTnM7b4H+RwQJbRw3eULFX2gNmpIBhtsBGEI
         owjKkA78E8gu7O5WXBtKA6CArw1oHUmQkiRF97IMXbaieHBTi7Id0t2alCpN1y66bJ0+
         6TJXlyhYqH+cZNd+9i8tMUEFvmy1votJ1RND8VSqHOR1YUpaxRp7x4ZHcdqIHskHcn7U
         DW2MS4kCY9CeKjIcEyEjoVenulhbktbGyfDqEZSjvoE3IwsrLyQW3//HKsua1mpkWhAR
         vg2Q==
X-Forwarded-Encrypted: i=1; AL+hErGm6LwDoTUXNqAU6QaCSRNRL9T1hXFy6lDKNHculgz9ssOnLcla5mtMca1i2vWXa/uscm0HqJKTvzoFPLbW@vger.kernel.org
X-Gm-Message-State: APuU4Z/53LxoLelTMz5OfFMZlINH2i6/djYWkztgdyAkJAUC0acow/+8
	qBvy1IaQMsHRzUoBmluZqGudUBIcyCt0zEmU+6IZyDRpk7DxzK11otZ8Af/qKUz7xSM=
X-Gm-Gg: AZFdTZcUrVJgj6COdoPqBhI56cOxdNaSWFZLAZvivSDNzfk1fFu34OS6Ks802F698Nz
	5iposo6Lw1WQQTY/4E4hdd7JMN37ELI+RzZ6FI3Je9D39LHIv3WjVfaS7c9en3AL5KuZPIHCcob
	tgU0Wlr6GEg8a8hILUhkYJkg4jP3RsespjDzEcydmEJIrA8Dh/GGpVKLsoRepU/NHT3VC4wZ3ox
	6aZ+/nNvPuUIlevnidg4mbpuUqt6ylKeUryS8/2HksA8WUcGU59/fL9yEgN+qKPRnAfSoRz9IvU
	E9MGucwj58T+8w593PaT0HV9IIw1I5S36CZvVTilFaINxvb2RCwozVP8KfjGl0Lt4lNhVJmUntD
	uw3eQer3lwzxpwsYlnvi/Ib6sQ+FPP3ukI59BYIhin6IePNDllqbWHaHunhM8msv2yiNwWa8JaK
	uFu8sWZLxqGh9GS44kChHoM08O6Bc8ibmCEvzjHBBFbvhQ0ZT7WR3Cdi1yO/YoTCHCvmWztf9uF
	m1lg0jDgvvhwTbtostIcPWv1U1i0cXYBpEXvIJ+5QZfoCZiu2Ad4/6KDzQO3fnSGB8WA9Nrhxgj
	vZsrJTxFGCVRnIAHXF4fWE/t0SW8mD6uVVd1DUt0xcYhk2Lh0u32X+GgwMKkBrLI
X-Received: by 2002:a05:600c:37cd:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bbeb8eca86mr206030135e9.28.1796645629288;
        Mon, 07 Dec 2026 04:13:49 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm23757094f8f.22.2026.12.07.04.13.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:13:48 -0800 (PST)
Message-ID: <9692cd76-c689-49f0-b2ca-b86bb89d0320@suse.com>
Date: Mon, 7 Dec 2026 13:13:47 +0100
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
Subject: Re: [PATCH bpf 2/2] bpf: Reject kprobe_multi links on coming modules
To: Chris Mason <mason@kernel.org>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, jolsa@kernel.org, song@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, yonghong.song@linux.dev,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, rostedt@goodmis.org,
 mhiramat@kernel.org, mathieu.desnoyers@efficios.com, mjambigi@linux.ibm.com,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261203202617.31741-1-mason@kernel.org>
 <20261203202617.31741-3-mason@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261203202617.31741-3-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 9:26 PM, Chris Mason wrote:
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

The checks added in both patches are mostly an open-coded implementation
of strong_try_module_get(). I think a cleaner approach would be to
export this function from the module loader and have the BPF code use
it.

-- 
Thanks,
Petr
