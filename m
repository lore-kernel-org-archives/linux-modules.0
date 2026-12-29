Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549284;
	b=nxjJ/iRYXemyTfIIxxDk8EyEEcjSkyJZXh8jDJuTevo47zMIakuyrA3a/3YePiLWnVTZ
	 5Ys7jS1qSiAvTaUpQjARgGfH64zuu/g7bmiO4NR9mhIax+n2utAmm8fT2KPlmyIV8ujlZ
	 gRUWEkGx0uAJoQ4Js0ZTSzY3bgwfB5rUh6SktV7VVZuvp4DeBY2cDm3NOJ2Ygz+hoeQD3
	 VLnzAYzAAP6lVLX4eKD/s61Wk5YihVgrebf1eRW8bShP1YCemeHWNEW0iJlLx1wms+z+u
	 G7zYnGHEuNXy2+MY4g2mTnI/GCZHkST1NNNtkiLvdAz2Ui2NhrlK5Dx8GO7OfvXfxzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=j3Sbs58u4UbtPzcCuIP65mPBFGHD435mj4a0qo5N+qk=;
	b=XeW27NoHxbycZXUwtzIDG+4dYAPt9YY0CbyOYQbCibk8aNpRsZHOs/hAJ6bvjuoWKevr
	 JYmcwe9ig5vFxStc/n47OtHxkU6iRsmGuaPoFgRn9hxOP6e3d1D+IWobjUMC2igXFxoyx
	 qEymWRa25pFnqkwE5GNMA6AfjUHZUyN0//FRQJ2FgoqGVCN0oVuyFn6P12I+CJ/PMjNB4
	 M4N6RC3s2hbMq/VXpPiI4zFYrsdMh0rnJruE5rrBfNLP1MNSwKnDJ/ojFzxRVnluCEKzV
	 oRU5ld4RStJZWClGZUKh6m+H+Z77oZgI2fNE7k6/I0ycN8fhwt5Z+w9UgsSd2YTtYSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ge333GPO;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BE4606A31F
	for <linux-modules@vger.kernel.org>; Tue, 29 Dec 2026 13:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1BE4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ge333GPO
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso44467065e9.3
        for <linux-modules@vger.kernel.org>; Tue, 29 Dec 2026 05:01:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798549282; x=1799154082; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j3Sbs58u4UbtPzcCuIP65mPBFGHD435mj4a0qo5N+qk=;
        b=ge333GPOvQnaHZOrI6f4gNK3g0kt3K6IavM4mQqpFbsZPx2BMBf/kLs99YztQwBW0b
         whJr47WQl1vGWL2YC3gNhOZN2e57a/QeJ2r8AaLIkTgE5tHMZA6A6cMJyNocGvcfRO0w
         2NiNH3hiP4YV2FCk6zo/Bq3GEhL4zCeUuZcdUuaRNxt8nVY18NToNfqjgGLU7zQ8NbUr
         d8yw+bblM4BPJSKc10dPCIroiiDoOeyNNEiLD4QE8b+qelAboo1yx2wNfxuUFsm2N4lS
         i2QQbDM9E5TzQU6FMn2fdzJFtD3sMvXGIeyWz4xmOExdz3g2Nw1xeONR4XbUh6upFAo7
         gjYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549282; x=1799154082;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j3Sbs58u4UbtPzcCuIP65mPBFGHD435mj4a0qo5N+qk=;
        b=NgWtQvCVw+AGsIYFvU3emxuMatm5wmc+ayL3O+dwjukbwGp1wAFNPI5jIP+oKMYs00
         ESjM9GzgeLAkD3VSRnE2M4KMr8FnSWtWAodx5nOo4BqwCxr+IKZJw538+FmUo2Kf760y
         uLdPOGDbNGqv4fUqPyT82f799oXXGS3Ep+Sqrq3iReR6n3BnzkjrWqMqpsJ+amuQ5ECi
         2pAOXcwo1MMnlwVb1VeJxokyOLQAx9RWO1x6Cl9eKMU/FHMh3iJL58bXkrqs7R+A9hvm
         WGO/MvpJZtmTJYNuUSOtiuIX+cWdjwWUMvdjfdkavtnxUi0A0glyM/sFWwy0lryGJa0q
         nWwg==
X-Forwarded-Encrypted: i=1; AL+hErH5CSUJ12i2mzIsJZOK/ydirsf41byif/CfeRbZ29bSlI0qYbd+dMc4E2anFSTAZkMOUtjEwB8Ugt/elvgU@vger.kernel.org
X-Gm-Message-State: AB4q+uGl6k0q8YQ4k4AxPXjInK8QdVXYvqECv0JHtCwJ45LMzQV+/GsP
	GyFUzbVcfPEvbvPyoauGxyZLTXFOnhv1m2e04yFc6x2BuirRV/Sbei3ti/cNQHrc33I=
X-Gm-Gg: AZFdTZdbKaITV1maBaF18/N6Bxm8sHvC9jAaD71gV0McCekfK3M1B+nvQePgAyY9oe2
	83hYP+kdUbSFD/LAEq/zEflwJLMrUs3ob90c29SF9Kif9IshEshfKdD1ET5xl9hISIw7X0LOqVw
	qyicBn2J5u2HuYXASBXX+iAKY9sCAXbZRSpqFgHyDSUuOKeVabSBLVoCirB1H81VXVV34hKzE2Z
	5BHZRORiQuh7x6ZOSUnjyNnc8ZOt//IKNdQlY0ZRyJ1GrY8OJxAMjm1/yYbW70CTpU0r5RJgVgu
	l+lj1kcy7eYYmYUX0Dr9IqCyQWUn/LmRgdfxSrNTZBVfCyu4y5TunXNdADGZ1cSk4imdnyPL31b
	kOExRo9aQB8v0a8q4JARcMWF/l1sEhuSzTtquVzCN4DdK5UmYt0W9uJBgYHlBjQdxmTV+YQRJ0C
	R1S0VHoHYk2OjxjkTGnqW8k4Dwo+f+6wQ4VV/vI7Qa38HbEog7T/c3duvxv5TqdTRk99SkoRB+g
	tN+h+WqZ6Qagh+YVmxsgIRfQXPNeD988gVNCBi2gkA5IVnzq7GXArZRock4y2Z0JXZcCNg9wtqM
	sBaaHikfAm5XT+OyTNDL1aH1ivAlNrP1P7h9wVkfDa9JFlYlttljNoMR2Tq1Ekg6JQIPGylLN2l
	R5n2wqoCa5io=
X-Received: by 2002:a05:600d:82c4:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bdcf8d7c60mr358907765e9.25.1798549281671;
        Tue, 29 Dec 2026 05:01:21 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm730389115e9.15.2026.12.29.05.01.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 05:01:21 -0800 (PST)
Message-ID: <ad2a705b-ffc1-4706-86fa-8e1f3b99411c@suse.com>
Date: Tue, 29 Dec 2026 14:01:20 +0100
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
Subject: Re: [PATCH] params: Fix a module_kobject leak when
 lookup_or_create_module_kobject() fails
To: sashiko-reviews@lists.linux.dev, linux-modules@vger.kernel.org
References: <20261229123803.622158-1-petr.pavlu@suse.com>
 <sashiko-outbox-291534@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <sashiko-outbox-291534@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 1:48 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] params: slab UAF in module_add_driver() via kfree() in
>   module_kobj_release()
> --
> 
> commit 376f1cda60f6ddee637f0bc342e86123366dbb38
> Author: Petr Pavlu <petr.pavlu@suse.com>
> 
> params: Fix a module_kobject leak when lookup_or_create_module_kobject() fails
> 
> This commit updates module_kobj_release() to free standalone module_kobject
> instances belonging to built-in modules when mk->kobj_completion is NULL.
> 
>> diff --git a/kernel/params.c b/kernel/params.c
>> index 8b25133fed242..49d8252782528 100644
>> --- a/kernel/params.c
>> +++ b/kernel/params.c
>> @@ -932,8 +932,15 @@ static void module_kobj_release(struct kobject *kobj)
>>  {
>>  	struct module_kobject *mk = to_module_kobject(kobj);
>>  
>> +	/*
>> +	 * Loadable modules embed the module_kobject in struct module, so signal
>> +	 * mod_kobject_put() that the module can now be freed. Built-in modules
>> +	 * allocate it separately, so free it directly.
>> +	 */
>>  	if (mk->kobj_completion)
>>  		complete(mk->kobj_completion);
>> +	else
>> +		kfree(mk);
>>  }
> 
> [Severity: Medium]
> Can freeing mk here cause a slab use-after-free in module_add_driver()?
> 
> lookup_or_create_module_kobject() does not serialize lookup and creation, and
> kobject_init_and_add() adds mk->kobj to module_kset before initialization
> finishes.  module_add_driver() stores mk in drv->p->mkobj and drops its
> kobject reference before using mk:
> 
> CPU0                                    CPU1
> lookup_or_create_module_kobject()
>   kobject_init_and_add(&mk->kobj, ...)
>     kobj_kset_join(&mk->kobj)  [kref=1]
>                                         module_add_driver()
>                                           lookup_or_create_module_kobject()
>                                             kset_find_obj()    [kref=2]
>   sysfs_create_file() fails
>   kobject_put(&mk->kobj)       [kref=1]
>                                           drv->p->mkobj = mk
>                                           kobject_put(&mk->kobj) [kref=0]
>                                             module_kobj_release()
>                                               kfree(mk)
>                                           sysfs_create_link(..., &mk->kobj)
>                                             <-- use-after-free
> 
> Once mk is freed, sysfs_create_link() -> sysfs_do_create_link_sd() reads
> target_kobj->sd from freed slab memory.  If the link succeeds before release
> runs, module_create_drivers_dir() can also write mk->drivers_dir and leave a
> dangling drv->p->mkobj for module_remove_driver().
> 
> Separately, if kernel_add_sysfs_param() hits this race and allocates mk->mp
> and mk->mp->grp.attrs before dropping the last reference, freeing mk here
> leaks those allocations.
> 
> Serializing lookup and creation in lookup_or_create_module_kobject(), or
> holding the kobject reference across module_add_driver() until
> module_remove_driver(), would prevent mk from being freed while still in use.

This was fixed separately in 375ab03e4cda ("params: serialize
lookup_or_create_module_kobject()").

https://git.kernel.org/torvalds/c/375ab03e4cda

-- Petr
