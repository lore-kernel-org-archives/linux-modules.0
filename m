Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433962;
	b=ddtY6THG8lHBeHXyy3WQhxich8YdSBXc0zxy+y4Ykr9E4aXe3vLp/4xVN7DYXFR4TpLy
	 Cm1kT53UxTgjz1H5rj7R614+xOGRtxhCjIrEaJeVIVd5O6JBwFZpwrAH1/R6dRjxvblYO
	 TTPRm0VbVUTTn0izGwe8GB9yphJ8qtbJt0eY9nHOW3VXMNnffVy0ViYleKSgIXKWVg7e3
	 IlsTHw4ebSlrZPq3+o+iyznSBeWcL5dyTo8SqVeHGTukX2xSzbdrv3VQ40xjRS9oouKVf
	 eYFUqos32u8P0VslNYlk6Gk7s7z6thu/MM5nDlUvWlGHq/W8BsEE2mCTPpny5qrL+ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EwWCkM165Xw0YYCA7/Cn6hGGl2piOBKIf2d9+U/Umjs=;
	b=UavNRC5i5MLUOl7zmd5BRJ8UoOIqLl5igpQBTsJoRxePl5r8VMRNEUCEx4Q4WlXegizU
	 9IGGt7c6PCh1uqklphDvHFSmO7UoE0RfprgAOUMfunmlBgPLPhOmQ2JJEQyKc8rL2FuX1
	 S4e/IHB15ys4t+AxsnSVxIBxnh32H4INCXaNyHGYxUQZc+gHjhO8S2GLKa0K4zm06wrJj
	 0eKvEAKXPKQHXUSvFwp/NKc+zMUM1uiXzUff6FtfvvOx2VzRwxSnXBTGm/XRULVbyfjEI
	 3xRx95SM4n9FCDt9mYk7sTY2igvX5jNfyDNr/dCd44nbnHo4+A/1hfDdRTaJ2ycmerQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=WvLRfWQl;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D0A606A31D
	for <linux-modules@vger.kernel.org>; Wed, 16 Dec 2026 15:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D0A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=WvLRfWQl
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1573109f8f.3
        for <linux-modules@vger.kernel.org>; Wed, 16 Dec 2026 07:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797433960; x=1798038760; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EwWCkM165Xw0YYCA7/Cn6hGGl2piOBKIf2d9+U/Umjs=;
        b=WvLRfWQltbDEdFxn5lOfAe6y2f5CLTUdQoGNURtw6hZCtF0dhuM5STA1LGuxmZZOLB
         YlLhxAEDc7uNu2KHNSECmjagZ8DHakWMYeVzMirqCkgx0zcswZCTx7QultghW2G8ZZyZ
         JSRikgCYBpSnZ1qmXk43B5zyfABSTLdwJ5SYOd+SLHD0Jv++Sh6PyJLiF9636NSqN/Ta
         qGXz0shYaM5ZeoifncNzwZCf1cHONIIc6M33GTtIpJlh7/ns10iEc1IgUIigpuVMR5nS
         s8hKKCazlVHIRt9OFwtal3Mlq3ZYqbLfSe9GYHx8ox1tRYeQIBsvw1bnSRxKgBLOxVjj
         fVbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433960; x=1798038760;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EwWCkM165Xw0YYCA7/Cn6hGGl2piOBKIf2d9+U/Umjs=;
        b=QAm+NsL+UF4g7xxy8+KN1QiXjIOtDNKEZOuHEz7m6U4fEYS9gjM9u42ae3py446J3M
         odf7humLNIjsez8oYVCYjn+w7su5s5Kmtn8G2QCKeGEBJf3YssnAkZjT6PGGw4t9gR3g
         NMn7HUi/XcVZ1jliiSO0UYP/VmatJHIQjeYMjKt2w0PpciK+JOfj/Q8jgw3+K6315Ytu
         WzARJRncbHa0GvzveXjEzHW2or0tyWDYTVg8wjs6b5IyG6m1gm3Z6UuZ65T3m4Zcou+P
         VKUWge9D7hcVpsGRoQYGN2YsxQm8ZdJaRX/IWfeU7cowiQ0Jx/bUqoDyE0zdM+2nWK7Z
         mArA==
X-Forwarded-Encrypted: i=1; AL+hErE38SVqyRq5htY2m7v8uGuf4a3vei9QFKU78NuzKtUoAe3ppUvRP8HQpastXW2qgv5ztlho5sdf2raqpieO@vger.kernel.org
X-Gm-Message-State: AB4q+uFR2Ganv2K6B7/6g4bhTUWhEevOGWfAuPqB6bPEqKLnO9eWam5p
	RcAU6Ca44KLUF/h2BnuXzrj5oNymoEntveCMe55kp5J43VsAAtu+WXPdYvt1ZNEkqEs=
X-Gm-Gg: AZFdTZcUYe7i4zXQSXSzpMtGNz8uIEG27hbIjecG5gAx7pAehguKz1SaOHC7eHKyFOr
	WXLxpbdaAw3Mjq33DzJeH67+XHvSkQFaKNlPF3+g10p6oL5g6J+a4brWR/XCjhzehK1lYGwA8Yn
	4D5OTcUvSE5mRWdkO1lRMltlHdxEWqJHAVCpc1rE2wWHREPA92GBdzu2oAt4S3K2jn2TRZkAfX/
	VMvAm2efFc8zBpndTYRMIoc/uuYUgOZDUnJ9d2QGtAQQ/AWWisW3BUE30tSzYeiacMDE/Yi8v5p
	nYSH19iEgkGN46RzbPvf66ZBfRWV0iq/cbgH3f2EsOPl+6fZUkCirgjj/GuXhi3Dq22SkmarN3/
	nKrIuCm4BVhocyM5XnO1OQJfiLhHmX6/g4gv6jUqH1UiwL5fUvWog6xAKckjh2Kx9sCC2L9pkkg
	uEdvylHVlKqfIpx572iPloJT6LKcZoMtFHYRVxuLV4m3tAJdGph+stqdBqoknOYvMnm6uPlLxyH
	Ycta9Cyxv2btRzrhKuDwLD4eBznJ8BEKf6jgaSpLzpNrsBaWhpX8jAhiPHKzo7aFkHzaGrnO0bz
	1sAlaTpYFc8MigF/M64YGvUBxGMl9MuStVYaFAuin99ptDwsJI+Ao6OutrCJgMyMNbtqqg9xPbt
	DAJ1vQVVb13Pn0i7dk8L9I14Q7lKSbdOS
X-Received: by 2002:adf:e00c:0:10b0:4a9:760f:1824 with SMTP id ffacd0b85a97d-4ea5bf526f8mr4506034f8f.21.1797433959842;
        Wed, 16 Dec 2026 07:12:39 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ab0csm6793746f8f.7.2026.12.16.07.12.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:12:39 -0800 (PST)
Message-ID: <1f37dba1-c120-4ace-b092-731c4c4fb35f@suse.com>
Date: Wed, 16 Dec 2026 16:12:38 +0100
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
Subject: Re: [PATCH v3 2/2] module: report why forced module loading is
 rejected
To: Chao Huang <958028483@qq.com>, da.gomez@kernel.org,
 Jinchao Wang <wangjinchao600@gmail.com>
Cc: mcgrof@kernel.org, samitolvanen@google.com, atomlin@atomlin.com,
 bradley.morgan@linux.dev, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, huangchao@kylinos.cn
References: <sashiko-outbox-260323@kernel.org>
 <20261210130854.848816-1-958028483@qq.com>
 <tencent_01B44153E8E79606175985160FF7608C2F0A@qq.com>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <tencent_01B44153E8E79606175985160FF7608C2F0A@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 2:08 PM, Chao Huang wrote:
> From: Chao Huang <huangchao@kylinos.cn>
> 
> When CONFIG_MODULE_FORCE_LOAD is disabled, try_to_force_load() returns
> -ENOEXEC without logging why the module was rejected. For example, with
> CONFIG_MODVERSIONS enabled, finit_module() with
> MODULE_INIT_IGNORE_MODVERSIONS suppresses the version sections and causes
> the module_layout version check to take this path. Users only see
> "Invalid module format" from insmod, without a diagnostic in the kernel
> log explaining the failure.
> 
> Log the module name and the supplied reason, and state that
> CONFIG_MODULE_FORCE_LOAD is not enabled before returning -ENOEXEC. This
> also diagnoses the missing vermagic and exported-symbol version paths
> that use the same helper.
> 
> Fixes: 826e4506a0ac ("Make forced module loading optional")
> Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
> Reviewed-by: Aaron Tomlin <atomlin@atomlin.com>
> Signed-off-by: Chao Huang <huangchao@kylinos.cn>
> ---
>  kernel/module/main.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/kernel/module/main.c b/kernel/module/main.c
> index 039c2cb481d3..69d16b43c0e8 100644
> --- a/kernel/module/main.c
> +++ b/kernel/module/main.c
> @@ -1125,6 +1125,8 @@ int try_to_force_load(struct module *mod, const struct load_info *info,
>  	add_taint_module(mod, TAINT_FORCED_MODULE, LOCKDEP_NOW_UNRELIABLE);
>  	return 0;
>  #else
> +	pr_err("%s: %s: cannot force load: CONFIG_MODULE_FORCE_LOAD is not enabled\n",
> +	       info->name, reason);
>  	return -ENOEXEC;
>  #endif
>  }

A fix for this issue was posted some time ago by Jinchao [1] but Daniel
had concerns about how the error was reported and the series was never
picked up. I think adding this error still makes sense and we should
merge the earlier series, which also included additional improvements.

[1] https://lore.kernel.org/linux-modules/20250829084927.156676-1-wangjinchao600@gmail.com/

-- 
Thanks,
Petr
