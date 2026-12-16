Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433211;
	b=g44Dobi79UejM9+hlU7ac0v1ejjqlWO520LHSzOiaqJ48gTe6dGUUk45VVYBZcUky0lw
	 1UiH4Q4GG00Oy6dK2/rAGSh5bOiaWWUSDU5wq0Btqbb5hXRT+a/AnDf/NLGFnns/0h60B
	 J8TAG1AV72ApCRu9fbbmetojgOnLjHepTheMJ/7ybstDNYOLgcsqQQ1QBE+gG+zu+fjrv
	 9glY1NjiJb64tNlIT8PsfJnrqONlDUPgLpfkocIELWg/pkoYCQTIXSF/GAnjd4f/5RJ/L
	 96POFOAM2mi/Z1SG3o176I+X1GFZvlEa7tvovPKJ6iMr9lbgBLjToZYIdJQrt649NRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iEV9D39PYRUjegU96obxjMRd09e0yASKk9Mj/wo3EoA=;
	b=b9fmknAmRxHjfNOj7znnUcVjdku9y+9I6ekgz6xYDK5XAGKxxKaMN/qjkeaPC4wwQlxU
	 dNPwALx6YQUp9ViLJYmo5FPs3rE0UGBh+JWNsdD85mZGiizhHDRGVO4+psuN2Z/c6sVqD
	 5W9xsD9/BTUOB1FcZbBxCm/n0+ESW72Ef4C9WCVpOjgVVHRCqZUFVFd8Lb2fauAYG5dwK
	 1w9A9deMNBf+sve4fy7ZeaK8sLliOxzckvg3rlZ+nIu0myxwWnyiI9MsoYgrg2CnzsB3Y
	 TJQTWkELnWbC1Jvvv5F7E2uKdFYYgb1FXBNUR2yGF/jFVEFjgv9yYUhy3ifRQ/ueAAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ea9zN3Cq;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AA8606A33A
	for <linux-modules@vger.kernel.org>; Wed, 16 Dec 2026 15:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1AA8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ea9zN3Cq
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b22635df33so20357211fa.1
        for <linux-modules@vger.kernel.org>; Wed, 16 Dec 2026 07:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797433209; x=1798038009; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iEV9D39PYRUjegU96obxjMRd09e0yASKk9Mj/wo3EoA=;
        b=Ea9zN3Cq/63ypbzOudrsImtw/YWHaPZ5LKzVlijjb8S90/6InGsVZhFqpsmYhFxp34
         YFIYi9soDElt12ODdi8xvJCbJo8SbXwnALK44B1Jg2Br28YvFrBEo5wNiyKdLON6l0Kx
         xWAF7Mu5S/szw2JPrEKloXXFG16MAvX+8tAlRXagvBi3gt1A8lhLCRR5FzIoKBUO3Tn2
         HCfLNOu/yNjoZtXGLnw/XSGBSGctrzOr9M8p3FZaGEHV1RaraZpKQcvaFEQe5Jp+ifXE
         +Qy5cau+fY9Yavxb7X4hnl/5vjN/0tmRIvrl5MgceXwH774nd8O1SeF3EI3cDrrblMZP
         D7qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433209; x=1798038009;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iEV9D39PYRUjegU96obxjMRd09e0yASKk9Mj/wo3EoA=;
        b=AP8CfkvjLAxrBJUScnynFMqtQIGgMDWy280pNCuZU12nazYIzykpoi8GWfcvdGyuBB
         Oo7A2kbGyP7d69fL9RpVA5OFX1eherX7/lU3Gq1lOD7gxNwwwI0pzMiJw3A22OR0GJxj
         99nRvkxiEwSR0w7fsqmPBJf8gt5+fntCHD4iWQjmXVUqR7kktxFKjxbqaGahUrzPYMrz
         5oevgd3auj0Ma6J94/YvTX0P4X0P0UHCz0A8JSdbkuqmvYmYW63PWxOQWza2TILripAD
         TAkJ7FpPXNoxhfuCvamEcfUB54lcZy5ML7UwVzgwz3YAl15++odjmESHVK/fhGrMGsdx
         JaeA==
X-Forwarded-Encrypted: i=1; AL+hErElBbevggLzvknAFWIypv1YeUs3yt9aG761siGMnyLK41YsLo5bVRkITM5Y7sawV/PermhabxZAxAodaqd1@vger.kernel.org
X-Gm-Message-State: AB4q+uHcWBZ9O7mN5B+lBQn+JaR35OQ6D79O/IauQenjawGdeKvBs5mS
	ZaLxijDKTqUKWx1IGtHh7kWr8d4yYIP08Va0znSmxNMWzuPbWNyxgj4kUqDgZScW1fA=
X-Gm-Gg: AZFdTZdej5mJJVXhcWpEok7KFncrm482D2Jop57Jx8CRHYJ/dirpbvApKbwc3b8vL5l
	JFkIuEVhybFFaujQmC6h1feX3dAOwPoYE5ys8vLHSjUpbnoknrUwSWpvxjN89cZK23hGsLnZyq2
	XyUq7S2eeOmbMKkrifSsaCP3JF72Lo72mLdEYwu1aEPext5bVwm6bC6A630K6eLrvjpMouCKArW
	yzfDmfONdiL9o4Nn3p9DsyUX4nuVuQEfYASb3vn2v9YASOoE1BvTIRQYab1S4eVSUBJbsyrew62
	6GxVpWaUPLTLTXEEb0XDTK5Xxf7HynzZRRUsYiXdQCBkW4yjo4sISiYGFvc2VKhV0zsJU3odGB4
	mT9qtsiyjIfSaNhHNVVbBQVuwhtwO+mZjGEkNIYVdE4vezlcJ6NHoby5CooB0jpTzTQ0qPUaA4K
	Axnjnt1M3/diH2CMQ92S8yODThJTdFjKQKaffsOGn53Ps9dUgLHIIhSEJVNPm2IWFeSgO0rIYhV
	w72VwXBgvApxBelcpPg38YyWrUtiIIRKoQJLDGbGsVI6e+qoGfYXdtyKY8lG1Hs3lYIYMuetu/5
	KRmn8sXQCQYjDRpMlRBTvOl+UfoJdiV2S2heO3krHqFZjp0YP+ajxa5O4tgxQGZgX6zeosV/NEh
	b4jExSj6lOo4=
X-Received: by 2002:a05:651c:a331:b0:3ab:3f1c:c2c7 with SMTP id 38308e7fff4ca-3b9c383d379mr9971471fa.0.1797433208837;
        Wed, 16 Dec 2026 07:00:08 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dddbda81sm7239241fa.8.2026.12.16.07.00.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:00:08 -0800 (PST)
Message-ID: <778fa967-183f-4c62-9c73-73d85f6204cd@suse.com>
Date: Wed, 16 Dec 2026 16:00:07 +0100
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
Subject: Re: [PATCH v3 1/2] module: pass load_info to try_to_force_load
To: Chao Huang <958028483@qq.com>
Cc: mcgrof@kernel.org, da.gomez@kernel.org, samitolvanen@google.com,
 atomlin@atomlin.com, bradley.morgan@linux.dev,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org,
 huangchao@kylinos.cn
References: <sashiko-outbox-260323@kernel.org>
 <20261210130854.848816-1-958028483@qq.com>
 <tencent_C95831172BF4708FAFB5B15064E46605DB0A@qq.com>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <tencent_C95831172BF4708FAFB5B15064E46605DB0A@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 2:08 PM, Chao Huang wrote:
> From: Chao Huang <huangchao@kylinos.cn>
> 
> try_to_force_load() can be called while checking module_layout, before
> the module's struct module layout has been validated. Reading mod->name
> at that point may use an incorrect field offset when the module was built
> with a different randomized layout.
> 
> Pass struct load_info to try_to_force_load() and use info->name in the
> forced-load warning. Update the callers to pass the loading context
> through to the helper while preserving the existing taint handling.
> 
> Link: https://lore.kernel.org/linux-modules/sashiko-outbox-260323@kernel.org/
> Signed-off-by: Chao Huang <huangchao@kylinos.cn>

Looks ok to me.

Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>

-- 
Cheers,
Petr
