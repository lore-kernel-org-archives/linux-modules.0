Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228147;
	b=WHzznyo8w5TJodpyTLnv0ZWso2thn5iGxm3R7jZgFSlkY2rXuDjk076hStfSxVrikUKB
	 UW8SNGBWSnjB63UZiIo7j0kmq32ozrIosXgOtwkq/P9WvxD9Zm7jsQZkT/NZoq4GYx5Wi
	 ot3agGUljPrWhALVWNOPpPKe80cqKN5hHO1fLkzbi7BZZ6OXDUUJm6TTuLA5jPdZKp6sJ
	 9D4SNDbsN+NQoQMlI47Pga9xvll+4rHBstXMkQ/wtvdxb2hz4341nPtacqzDnpzi42PSZ
	 aEMyovm8qemqNWMZtA/SU+veex90tuD0UCmrO9gU6gejfhjAo5hsNczq97j4xNunugw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=DA/CxwgIMYdB2gcClV8DF59dKtA6jbI67hyQB6fMIqA=;
	b=g8Yw/g9z7oKqS4qfNhf20EEWTeOce4eEHZ2ml/Fza5ld7VLQBR8e/s1cMeQRO9Xm6Ayf
	 qosih+jluDeAC5rIY9J83Qww7AkNJmHsDevNxFI4/8cNZD6sLkOfebqSwNj4HQgEa7d/P
	 XWOab8sqK0rkOlh4ZnQaD+elflVwjvx9Vt16B3ZzDhbu3ZduPnIvPkyJJgWVj2ndt2Zcc
	 HqAkKRCF1u41OH2ojTaHYHlQtnCaJPAqyFnkOVmzq2AquvHlmKhRk49VSmymVd0yupU3U
	 4qSusSbpOtmdJNag8Bl4yAYHX8MBuOBv4Ym3u4Sbp63isihqdGrCfKVkF6bNBqyDKDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Qpt+YApz;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA38606A322
	for <linux-modules@vger.kernel.org>; Wed,  2 Dec 2026 16:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EA38606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Qpt+YApz
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so11897659f8f.1
        for <linux-modules@vger.kernel.org>; Wed, 02 Dec 2026 08:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796228145; x=1796832945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DA/CxwgIMYdB2gcClV8DF59dKtA6jbI67hyQB6fMIqA=;
        b=Qpt+YApz2wQE19WGrtlmh6fUlHd27ZVTBG4Erm3rdaAty7KqL3sQayoqRIJ8PlZUko
         vJhbaYY/Yjj7lFbk9lFsz0W3V8Ryg/uzW0IszqkTrOhJccipGYwbEEm0OTlxcfjDyuD8
         98PMJdvTMTLO9i7+deliwjykntRlxyhQTKyTuMA4gsvXLKDhwi99+ouwo2ulidlVCySi
         t3GEgIiMylARFNtw/PCrgDfffxdkKUQxCAeGpQtu01TwlczkWnHaOFDsYCjCuAFVnCiG
         Umcv/5bVVay2k7Col8FrrN4KWTXvK8XCkEu/NZ4w/rW9e1dmk7zrOyb9zTBxyCoGQiYS
         dqOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228145; x=1796832945;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DA/CxwgIMYdB2gcClV8DF59dKtA6jbI67hyQB6fMIqA=;
        b=Uo3chmmcT1Cq/RzmisQbZAoAljBm29KMNn+WmvjJsT6qNaGlgcX6Kblj1pIc4kXnPZ
         Jj9somFjdzJNMd76viJqk3Q856zXBIpC16dFsAw+5zbdP4qd5xfVgdH/OK7z/xYn4mxY
         Kls8z10VrM4eT3dx72PGY+T+kXi8WSEjaBeJfSH6saZeLqa3BCLq+fGZF5wXpVm3Dn9S
         M/AiIlWrd8+p0m5QsDihxVmWzgc+v/p0nAIeOPQ9Zmkaa5MHwjbwoyUGKNwltQrIhj03
         6X/r2egx59ZTdG0G1H2Gtp5uVtkQ4X4+LEfS71SX4SPvba6X219pl0eCtqZ4D1lrQaui
         Qngg==
X-Forwarded-Encrypted: i=1; AL+hErFMF76DnKE9RSc8fF2mZxYDNMoYuy9Oe/IBoWnaBLhFgWCa3YCeI5GXMnB/LUVw99vRcvkiU/9cR26DcVBw@vger.kernel.org
X-Gm-Message-State: APuU4Z8A/+lLulPjK5gWmtWWG8cF66iw10dKkDYI81eykdbRthdYprzq
	4vMPHvpVlnE1TxsV18N2+A+3JVRfEdvsQ4AFYZ/uR0Gr+L4L7jUW5PZ410aoKh1sX00=
X-Gm-Gg: AZFdTZfX10PfDgcwNUgfZ04ynFrMGPSaktos1y+f8mh+rGpKXSj1Agwhz7KyGm+8J9a
	CiOwupwVZfFCKg+STqKV97W3XdHhW12zH5ZiwBKXhFp9vetgL5fMQ0Gjp2U7pftv2uAUG36cVRT
	uV+MQrlOFB4goteAqxPhQvlQp3yWTVoB7o9sYjVF6+VDBdj+gEXS8V8r9iWYx3q92SO3UJh7JDO
	8zqX0lVfQVpnmFSvrEUATeCtyykgoiXic4RCWrSfaYaJ+suLp/HIvqwOG1vhVENcacP/TfUtVow
	PykKLsUJ0u0ZnwLO/oZ5/j1/KuD77c5Oag5Ne2Yq+VaQ7zMF2xT5+YCcfwPy75wlwZKIKENs9KI
	WuIaqTlKw5HMDTdpjDOju8vAgGV58bbh9NYc5Cwv3Z0UoNVGob7RN5HWVWfKVCVcx+LOJ3EY77K
	9q66ehYRz25KjEBdGg3QoPe7UuE7Iq6q2YZuHonrnAkgCu/qP0mjVbF/EMpjqZXoLGIkU4FN4cl
	PbeHjTINgk4VqSiohbezB4w8lnb2JZj8UvpLXzmoKj0NKIpHQ9dppHM/NpY8ib+7DazKuTl+hHc
	VTsXlXfLnIGxsmRVYN/FoT9M2xgkJpErWWU9SFHpknTSvYC53ZsESpO1+M2G9bP4
X-Received: by 2002:a5d:4492:0:b0:4a8:1b63:215d with SMTP id ffacd0b85a97d-4abb6eed6e7mr59653193f8f.27.1796228145542;
        Wed, 02 Dec 2026 08:15:45 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b5f6sm73292561f8f.34.2026.12.02.08.15.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:15:45 -0800 (PST)
Message-ID: <e3f3b483-a69c-4bb3-903a-f47dc44e7387@suse.com>
Date: Wed, 2 Dec 2026 17:15:44 +0100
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
Subject: Re: [PATCH v2] module: Fix use-after-free in module_put() tracepoint
From: Petr Pavlu <petr.pavlu@suse.com>
To: Aaron Tomlin <atomlin@atomlin.com>
Cc: mcgrof@kernel.org, da.gomez@kernel.org, samitolvanen@google.com,
 da.anzani@gmail.com, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261022184517.66438-1-atomlin@atomlin.com>
 <2fd1031c-7a86-45cc-a595-bbd13e102d43@suse.com>
Content-Language: en-US
In-Reply-To: <2fd1031c-7a86-45cc-a595-bbd13e102d43@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/9/26 2:47 PM, Petr Pavlu wrote:
> On 10/22/26 8:45 PM, Aaron Tomlin wrote:
>> A use-after-free condition can arise in module_put() should a thread be
>> preempted immediately after decrementing the module's reference count
>> while the module is concurrently being unloaded.
>>
>> In module_put(), the module's reference count is decremented via
>> atomic_dec_if_positive() before the module pointer is passed to
>> trace_module_put(). Consider a scenario where CPU 0 decrements the
>> reference count without reaching the baseline MODULE_REF_BASE level and
>> is immediately preempted: it relinquishes its reference while still
>> retaining a local pointer to the module. If a concurrent CPU 1
>> subsequently drops the final active reference, the module's reference
>> count reaches MODULE_REF_BASE. This permits the module unload sequence
>> (via delete_module() or the initialisation-failure tear-down path) to
>> proceed and invoke free_module().
>>
>> Function free_module() invokes synchronize_rcu() and subsequently
>> releases the memory backing struct module via free_mod_mem(). Because
>> CPU 0 was preempted outside an RCU read-side critical section,
>> synchronize_rcu() does not await CPU 0. When CPU 0 eventually resumes
>> execution, it passes the dangling module pointer to trace_module_put(),
>> which dereferences mod->name and mod->refcnt, culminating in a
>> use-after-free. This sequence of events is illustrated below:
>>
>>     CPU 0                                       CPU 1
>>     -----                                       -----
>>
>>     module_put(module)
>>       atomic_dec_if_positive()
>>       [preempted]
>>                                         module_put(module)
>>                                           atomic_dec_if_positive()
>>                                           // drops final reference
>>                                         free_module(module)
>>                                           synchronize_rcu()
>>                                           free_mod_mem(module)
>>       trace_module_put(module, ...)
>>         mod->name
>>
>> Resolve this by moving trace_module_put() prior to
>> atomic_dec_if_positive(). Because the caller holds an active reference
>> to the module at this point, the module structure and its name are
>> guaranteed to remain valid throughout the tracepoint invocation without
>> requiring preemption disabling or RCU synchronisation.
>>
>> Fixes: cb0b50b813f6 ("module: Remove preempt_disable() from module reference counting.")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Aaron Tomlin <atomlin@atomlin.com>
> 
> This version #2 looks ok to me. I plan to pick it up on the modules
> tree.
I've queued the patch on modules-next.

-- 
Thanks,
Petr
