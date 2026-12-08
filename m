Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722881;
	b=rgaz6vZRPgSm3Wb01rTAhjUM9pn4XZVR6dfbGxRiOY3JT4LxZVTlehUZEU8ExLO6xKHi
	 TfvYOTQ1v57piq7QgHJ029i/pF3fadP0iL7RqpcY0b3qlsbUwJZqBL33rUIeKfi2MyN7H
	 9M1eUvFwNDuG7Wf7Lyg9wL9Ee3EGTmYcc9IRHUGfd/+73SjgOoavbeXvIOLWOIvrljdFy
	 4DnA+9OMR5aCgWXQdPYoc/nJxGC9JzQFK+WIlrHL5LiVK0J8kG4YUPc4uSMnvRmf+2Bsr
	 TOFmHFYAXwmkrKpmGJ3ztm/bfac7Zg4F64WSVKLaQ6VIrbALRvBQPwDoU0eTF+Dk/QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=b1jpha94r4LwBvQ9E1jyrLRvB6KmZFhxf45ZAOdJBUA=;
	b=LD75tPoe93Z2ZxhBmSlgGOHU3q4OYxAOzIhKUP1ZIi//x9AvrGd58UQ8f3PB6/Raz1tF
	 Pm9rdINDw6WtM4m/3OfEBt92CcSy0k6TI+sH2656gTPf809cX8sjx/YE/disOLgf5yRTJ
	 48eUvLGQ0FTXkY8Fi8jd92avgda04toC0XI5HsDgSW9IkWZGLXPNFuSETm+856aZHWyea
	 kKhL6jXUeMQQMC9/LmFnFiMNqgwQtE/KkVtYsirTAQcE7Z4FzFSCFe3kvBi+ao4Ybnv+4
	 ljtWI/m0fneCURhs18ACO50qxFtbwgLuqTS3KRGRORasC1ZjIm1puCGmNx8cGz35m8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IkGh+aEw;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D2F1606A32D
	for <linux-modules@vger.kernel.org>; Tue,  8 Dec 2026 09:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D2F1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IkGh+aEw
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so42511215e9.3
        for <linux-modules@vger.kernel.org>; Tue, 08 Dec 2026 01:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796722878; x=1797327678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b1jpha94r4LwBvQ9E1jyrLRvB6KmZFhxf45ZAOdJBUA=;
        b=IkGh+aEwUkes9ow0MzIUsC6sipanRaa364l4sgd+1bYUkFKyctv2YCpbqWqbbMysbr
         RDpWTVlAd9vJSuoIlwiiC2xbBoCjtkaY+Vr6jtkh5ewW41EgPRh96nuUeOkOWlNCuXeq
         OWRHn1qRnfWaIJrvPPGop579L7xdpEeX32cxttJL44MWIKZ9MQu14pJt5Y9hgBOjRsHr
         ZUC3r2e3x3V3P6n6tJUbow05mfMx96sPa6pSTm2yblF/zy5KhEQlzucNhZM7GNjY1qyT
         f9+WeVJzuSCe3acPiqstEMOTOnYPqI51JUDgWV2/T3s41uX8k8IcyKVvqIzvPXSYu3QW
         s3pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796722878; x=1797327678;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b1jpha94r4LwBvQ9E1jyrLRvB6KmZFhxf45ZAOdJBUA=;
        b=kWXUsvDEAS2sAIDXfoeQ1NgPV4vi0roujjKV5QnPcBwAaNZ6KAdflCC6h3eI3iQxCt
         Hve6hKhpOwcY373OMsXL+3Mn0gwzFz5iDCtS9p0+G4wPp/5Ln0lTDvzmG/UB32j9TS5u
         LNSnQc8QmHoSXtzG2Z+VZTq4xViw3DtIPvW6WKs6yzcBdOZdDftsf7ncckj7JCK5dLEK
         4xc5iVd7VxkU8ex9rxb34f6OOZUTdzyiJFIHMhZ4HdQtInsuvdgEXIQhLRpClRdMt7UK
         zOMz6dtC0mNFqn0eUfSU+YlmhBeHoU8hbf7dGNQ/UyDyctOKY5SqqmQgVExoWyGyEUos
         QysQ==
X-Forwarded-Encrypted: i=1; AL+hErFELzQp+AOjDCR/yrvPHuOd5Lai0MsMObWlDVbfoq0MgsjOct5RkIaqpkmI/xSy6e/sROLtJ51zNyqZFoAc@vger.kernel.org
X-Gm-Message-State: APuU4Z9tCXYJoLy6/m3SsjMV2WE6cP8Np86f8ksyk50xn3lRwvjcW4gW
	on+5KwEnhlzIy8hYIxOA8hKsVKpyB2sugzPArT3JgX1xYdqhnfvueYO/TSL/rSCgbfk=
X-Gm-Gg: AZFdTZewG7ASD1Xzy4VGgSU2ftXrpetpZJeEUqpftQ5geP7fVeEk5cEaxyIekQmrFbo
	dwtffPJtapMKp9Ayh6HorVZ6se1+JeAEEPAzRiY8zHm2jhAgOYSsNrjGRXh7EwoUeBy9EpkJBST
	stJyXxWxcZOgWMuw0vy3hPGrlwFsCy5RFTEzVgwb5rHEpYd6pJlUPwS/lRyL42VcRdgp2+n9nLM
	Y04JC4pw9Eedp9++fMAoiiOhR06IjqNsEHuO1mYDRdDLXyJlSEZfpsTYYYYBf6w9zZIGQrTTOX6
	F8NpGiHcDBWq9A4jOSgY2eieSkC1+yywt5pA2OnB1lG+XQZB8xFCTWQzfwiE1C82bWj6sLWZBuJ
	1uN/aqVF4EmwkXjkIxc52O43ZRnUpZMqSoMulJ0jUtCxjgdwSYearslUaoeALrpeVR5GlneY4FU
	b3uRQGVyV+nObOkP5Z7pk1viNZnWDsSWB3g/nUmxtnyQ+QJUb5fh4CC1kgFEngdh3dnMmWjpmDw
	WaKap+78y0iUXsqSXH2mdBSf1jowx3a6wRjKfVsedVnrz0IDHYn0G0zNdDjbRP5vZgkWQBy+xTb
	E0W9dUzwsaScE/qsuv7hcXXZSQiQa27zUYP9P8qnOJzpIAuBtxapH7wd5a2SwO6zD+QQgd5OSrg
	fHke1VlrqjQ==
X-Received: by 2002:a05:600c:470a:b0:4bb:aa4f:c027 with SMTP id 5b1f17b1804b1-4bbeb603179mr280417935e9.0.1796722878451;
        Tue, 08 Dec 2026 01:41:18 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bd2e70sm57932095e9.8.2026.12.08.01.41.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:41:18 -0800 (PST)
Message-ID: <b3c269a8-2e9e-4516-b5a9-9641e2faa091@suse.com>
Date: Tue, 8 Dec 2026 10:41:17 +0100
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
Subject: Re: [PATCH] test_kmod: Stop worker threads outside thread_mutex
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: mcgrof@kernel.org, da.gomez@kernel.org, samitolvanen@google.com,
 atomlin@atomlin.com, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261206015533.3417145-1-202300460064@mail.sdu.edu.cn>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261206015533.3417145-1-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/6/26 2:55 AM, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> test_dev_kmod_stop_tests() holds thread_mutex while kthread_stop()
> waits for a worker to exit. The worker needs that same mutex to
> clear its task slot and record completion, so cleanup can deadlock.
> 
> Take a reference to the task under thread_mutex, release the mutex
> while stopping the task, then clear the slot under the mutex. This
> also clears the slot when the worker is stopped before its thread
> function runs.
> 
> Release the filesystem module reference in the worker that acquires
> it and retain only the lookup result in the slot. Reusing a slot
> then leaves the stop path with no filesystem reference to release.
> 
> Fixes: d9c6a72d6fa2 ("kmod: add test driver to stress test the module loader")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Looks ok to me.

Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>

> @@ -346,33 +317,31 @@ static int try_one_request(struct kmod_test_device *test_dev, unsigned int idx)
>  	return fail_ret;
>  }
>  
> +/* Both callers hold trigger_mutex and config_mutex. */
>  static void test_dev_kmod_stop_tests(struct kmod_test_device *test_dev)

Nit: This comment-only note is consistent with the rest of the
lib/test_kmod.c code. In the future, the module could instead use sparse
annotations or lockdep assertions to describe its locking. Here, that
would look something like this:

static void test_dev_kmod_stop_tests(struct kmod_test_device *test_dev)
    __must_hold(&test_dev->trigger_mutex, &test_dev->config_mutex)

-- 
Thanks,
Petr
