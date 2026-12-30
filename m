Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637694;
	b=iw1jcCDByC0BbX7XNv7THlN3xZCq1j14jWcuN6XbVQPUOJVZ9MdN1WIMyBcvytwgIR/Z
	 TO6sJfuMcMCq2faaSR+UaI+7++SDSGgYNR0OdOzDWy3OjpNTCbRImmwpDmbHaohFmSkA1
	 zWsz5BO+JOIfuCIRB3Dk3jfT/BJSKl6dTeNpPok7df9QowNySasqMisHWKZV3AWh8x3s/
	 +TP47KPZXmzzxhBslCbmUOQQc1qHf/8Nc0CJDPXLOUTkTmSspisRz/6qbBUPWeDUBu+e9
	 /qPuFsaxuI7p5ymvxRHTn75a6e0JmB+J9mC38brLpO7qriuEpCXJBpJDLP5YFbg6iIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+l93GdtstlRMJftMckCvzbUYNsGKaBB1J8crj+sJ7WI=;
	b=FjPIUIe8YjFbGTDaNT86b8oUXXlDNJtuqTJzHGtx5+a3dQugT9gX/37DjFTLa6q7XryJ
	 GOTRhWNDuUzWcQgQAUv27f+mZsosvyKibgMIcX7NC4CD2IIn6axayTk5TtzMMgOIA6S+4
	 kNsKMzuc/rN+VYPRoes1oMockav6fbFUOlXX1DQG79koNx04AqIe5jbttDbWHE8gMkAss
	 kEbYE2Z6M4acsDcXKz9U15VPUEj96PZvgVg4qD+jAIDCBoJ/nt9wuUZUU0zI3NtwRC412
	 VPk+VwsHJ96/LHcrl/KVR4ZAPrMSwyYDfCLVVZJ158AGTUaauwECdv+K22fxBobCU5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ckTPtL12;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AECA5606A335
	for <linux-modules@vger.kernel.org>; Wed, 30 Dec 2026 13:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AECA5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ckTPtL12
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so65363475e9.0
        for <linux-modules@vger.kernel.org>; Wed, 30 Dec 2026 05:34:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798637692; x=1799242492; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+l93GdtstlRMJftMckCvzbUYNsGKaBB1J8crj+sJ7WI=;
        b=ckTPtL12w3BhMA3J3iAAzNwI2SrGHPMHu8uI0RTNHMUpY3M/zjTAP34T1XhqCIvWib
         czK3f4K/eW5xUn6DBRpOMjQZBqcSemmgohuN9TceX/a66pYU1BLeWME5X9tewWo9kekd
         G8TxQOO97F2Ff8sVR0MX86cYVWQ7dMcbK4QTR4pZpcoBEJuT1Xm0q14W/dCvAqCt3ChW
         ta/SpOD2bKCEYEahAISBalikNjFXB/vBfK1KFVWIwC3bebhJrn6KsU5gWXZB/57UkC5N
         eVJtgsL/chcpydm69W68SfXW8tYsLi3VwM+2IaxERHpSsF0v8Dpkq8wsogakTIJz5DzT
         4NSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798637692; x=1799242492;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+l93GdtstlRMJftMckCvzbUYNsGKaBB1J8crj+sJ7WI=;
        b=qFAGEoIxtGhUGQBHsgQV/k1YDO2jajIC+Ef35pWID00AqTNYkH+eQ9JlYetSJNs/fD
         8vbV1ETAcRcAM2v6xi+uHywnDRB6FvbY75t0pXb68hOvUW9VDuQyKzYtbG/fvYqke09v
         K2phPRv1HFqhr5sgZXzd6jW7DUjnpTqY7g07JsdzlHrgNzw5/V5eDCJka72x13pyQq2V
         XF6DkvhptJPsanfoTvIG2gTgvK9ciIa4yXa8wqkjTxUfesML1Rl9L2Vx62YXvFKjhfgF
         1u297TQS1rmUOBZAhPWb4Zc85Gr91DmmeQOzmWyQBJln7PjIvUIAuhxMRbX/VZUgxkGJ
         uQTQ==
X-Forwarded-Encrypted: i=1; AL+hErFkLC9iy1TbNdcGmjyFi9zcfFmGEr9SmwGO3oEGYO1Feoid/3gP9+HnDRvswQgB+8qaG0CkL1xYWpM6Qhpx@vger.kernel.org
X-Gm-Message-State: AB4q+uGnGFjRIg221nJBK8fTVZbX4/gpisWhxNeF2Q4ksX/qqsWm7Mbm
	Dyrx9PouTKW/z4otwzonjPgJdkC53eACTl7CjUT8Tv0wW8NZgLqdyv5orObH/S7gsAM5NCW0saR
	A22Xz60U=
X-Gm-Gg: AZFdTZdaziG6KEAIgTwOskkCIGuUKuijKkfrwfDa2VemrxZeid/XByXcwQY9rGtoxyA
	dv7xMqe4LD42YU0RcPRXQ9QjzJlZyvpMr84nFpbUC8Tr65ts5CE3xMZwmWtCdUIwLNYMRR7Qmw6
	KS8XC7Rx+bJo9RvLx8puJ6QANHig6beOIttZIRkA3BT2q/vPRpAGU5sH3QFz2TlMhYa8j99X2E2
	7fTQQzMw/gvOvvBJJ0pVlRPbaBFqCeGiK7hC+7/6t+/2WhCjyjM8tl84IQjmfn1shFEjYeDPL1d
	C520kAJFU36NpflhDAgin0rwfX75F5xzL4ihZ45vrfsQ7jhepOB6II2giTDbG7hVEypmWd3v+EX
	NGfS6Jn5T2gQ6OW6pROBQT8LwLh53PdS17dKE9A3sqEwRaokSYw/xXbAODJELg9P8eSPgNBwZOs
	fcy5MSEB249t4f3you8fbF9VIfXkFVSeQitx3v4j794fGzh0a5RLmXc8hMnApfy/8G0q0b2gn6c
	Cj8EudHbpU1Q+hEPbOMfWmBffE+e65hCBqznhf7+TFx1PrILC5DFQLzzk14y7dsehI5kNTz1tcJ
	xqaGJrhZLBXoSi8oxU3MVMonBHxpN1bjIkXlQSBnlS/hZRr/2BGeJu2eqc2dPH3cOZKePhCULQB
	MI0jLGhfc7ks=
X-Received: by 2002:a05:600c:8287:b0:4bd:813f:5587 with SMTP id 5b1f17b1804b1-4bdcf8b5828mr428746905e9.21.1798637692083;
        Wed, 30 Dec 2026 05:34:52 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm72054684f8f.59.2026.12.30.05.34.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 05:34:51 -0800 (PST)
Message-ID: <c81baf77-186a-4e62-bde6-a5d8bcedf684@suse.com>
Date: Wed, 30 Dec 2026 14:34:51 +0100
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
Subject: Re: [PATCH] module: do not BUG on an address lookup that races with
 the end of init
To: Sasha Levin <sashal@kernel.org>
Cc: Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 Peter Zijlstra <peterz@infradead.org>, Rusty Russell
 <rusty@rustcorp.com.au>, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261227010903.3143006-1-sashal@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261227010903.3143006-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/27/26 2:09 AM, Sasha Levin wrote:
> diff --git a/kernel/module/main.c b/kernel/module/main.c
> index 296a3c57adf60..b19a67f33a844 100644
> --- a/kernel/module/main.c
> +++ b/kernel/module/main.c
> @@ -3963,8 +3963,14 @@ struct module *__module_address(unsigned long addr)
>  lookup:
>  	mod = mod_find(addr, &mod_tree);
>  	if (mod) {
> -		BUG_ON(!within_module(addr, mod));
> -		if (mod->state == MODULE_STATE_UNFORMED)
> +		/*
> +		 * do_init_module() takes the init ranges of a module out of
> +		 * the tree and clears them right away. It does not wait for
> +		 * a lookup that already found the module by one of them, and
> +		 * for that one the address is in no module anymore.
> +		 */
> +		if (!within_module(addr, mod) ||
> +		    mod->state == MODULE_STATE_UNFORMED)
>  			mod = NULL;
>  	}
>  	return mod;

If the previous 'BUG_ON(!within_module())' can legitimately trigger,
what is the reason for keeping the condition as an if-check? What if
a concurrent do_init_module() clears mod->mem[MOD_INIT_*] right after
this check?

If I understand correctly, a __module_address() caller can currently
obtain a mod pointer for which the result of within_module(addr, mod)
may change while the caller is still in the RCU read-side critical
section. This might be acceptable, in which case the
'if (!within_module())' check in __module_address() doesn't add much, or
it isn't, in which case the synchronization to free the init data should
be revisited.

-- 
Thanks,
Petr
