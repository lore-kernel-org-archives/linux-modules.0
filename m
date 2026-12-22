Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935913;
	b=c+dTRTbVogn7IE180jT6ukcYOIZf92625nM5H7OBdhccUaullxc+viXpKXSgT3MHzF+b
	 nbB+ouTA1kRjYtZCjVHHmMmOIseZutdkKrsbZVaJ3KbR1KI2QPjnz5qtPP4ZhmIRyOmSL
	 iSUMdizmtB0GLDa3XATiVOgQxTY+MHy803ctmqFNU11WysyB4YXonuQD/RhcAdCY0rvIW
	 O1VX7MzGx2EHm9UFCVrYBk/anhPYGW19Y3M5AcISCr7KThivuZTvvw8/5urojT16nGCxO
	 cqCZBk36ekjpaHaEvvJAZaFXKaYwcUocCA54QhxNkHfOi3yYHNZ0BnLy5HrzLUnvAWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FagGmcV7+niWTJMFMfU5frOapBzpjfywUvbA1EwPYxM=;
	b=Bukq5dnpWXAxLnNqtRs8cxM6z/NtJC+ZSoW3ERx1M3xX1D3D8ul3ttoNX3Y/FA5VcQKJ
	 xQSopQiOseY185tkVcJLYT21LPKFGrgDf2nitOb0QkZLtsW5d+hsq1XOFJLabkBxpz0hJ
	 tV/LoTebkEARuFCE6DPr3u4afpqKUJvlLkxxJl3JbseePinxShzDteaDPO+a75Wy/vXdM
	 HM0+uj4ZsHCn+fOH5yahWxo6khvAi/CIdCidDbkRV53/KUCI27q2pyD554uwAN93UlsyC
	 /hIP7G7dyVPBZEYVgcowHhxASRmAa28o/vG1ahB7MD+uOCJCOe+ICusW6Y6zgMdmu1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dCuBNnYh;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 118A5606A334
	for <linux-modules@vger.kernel.org>; Tue, 22 Dec 2026 10:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 118A5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dCuBNnYh
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so3931515e9.3
        for <linux-modules@vger.kernel.org>; Tue, 22 Dec 2026 02:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797935911; x=1798540711; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FagGmcV7+niWTJMFMfU5frOapBzpjfywUvbA1EwPYxM=;
        b=dCuBNnYhW5SMpOI9HYxnDccxFlUjMs9dkfik/OdnMjE0cR24xkGZ0DcBF2+2I/EM2v
         IRlpIHue6Dopfla0zT/chA76F4ULgMXKYIWGEd+Tr37nsTqZO/FIG1YMBvSld50KlMq4
         00Ne7W2tmtq/AjlLwp+ETHIch+Z3fODKVy9ZshYVkrjeZmSC6CuenOHhoJAlxcE88u37
         ojPQqpEYKxhuJKVv3eMzkMqD0UlUGbXEw2y1P1SmaUZNuw8CzOWNuTRAJVwhk/6gxn+1
         hSjd3K5j2hrDBGVIIbipfG/zfLgkM23mWQbDKTkCjclp0PCz5/FZcYcdhR9OFn5gLEX5
         l71A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935911; x=1798540711;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FagGmcV7+niWTJMFMfU5frOapBzpjfywUvbA1EwPYxM=;
        b=yhnsgYw6kquIjMHiTZHlPxU+wdvAmi/m+Pz1B7D0DSpU8MhnaUrM2Wyo4gT9TFB+f5
         IGDeyMVLhmoRL6QSOP43KB6EiTbNqljUAeK6Kkc6JN6Hb/oLo6HOZZAh/k8bERuhKDWZ
         1WukG9KIII0tLzGoykzISjuMFhP7pa7fHRYyTfvZi2w1oKR3mDQZSOsUDPRhIEKvfA5T
         LxvvJwq9ftbiPe9ZL+nrCS8tKOBblyN6Kz9qsoPf412Sl7UxvNkOj2fFVoB7mTHAtQxI
         PVS18hVF2UV+0LXgDWPV/mK7lh1kvaHk8CJGrwuFQYFn9BgLwxeOShTK4zxj9B8aAGQb
         ATvg==
X-Forwarded-Encrypted: i=1; AL+hErGV+ZNYm3TIWc9hKxo8Lk9ctpsCvpzacufVWDiRDJEQrWu6v9jUl9doIwNSwTZcF6T7njELAP6JRF0g92n7@vger.kernel.org
X-Gm-Message-State: AB4q+uHuqQ1BKD0KGcwVyTStve4REcadHQGhalLdSssrO3G7oAc/A/iB
	q/uJa/hOl29IzXYs9IXatqI9DbyrBTRRMvysp2ATEBx7S4t5e99aA3SiIsWwRopn0FKPMBWNVfn
	1v3/CigI=
X-Gm-Gg: AZFdTZdQ9SlB6LXtjDc+s1f9HdBqW6YsVYtjR7l7265Yyz8SSqkZ4OiYVcMyYt4g4yH
	y5pQaTUnSkpk9bmwLoNTO8vfYdj2lbFFSi/gtG0iLjyaCs0y4FT2QNZbmEn4PArAMzsw7mtvF/y
	AbzUyU2ovdZxtfxNCE/+SxpWbIf8eIBSMVwBL04DOpdzjbZHOwhQDxecgq2JipuNCkkqqGFEQjT
	KTyCe8COvPXjvRa6xsDjWEk4Q9e5Uu4JDRN0WKugAaPoepmeO8Hnad/lNcwtv5n6lM3aUQ0gEf9
	A0NfVrrniM/ghWa9MXT/nY+95vgbXtW/YnD57uljl1x9gmm9LClGVd3KAKWJmi0HQzk/8iKKPgD
	IlvDIV/sx9eiGfKRjxLMGYM1q2rVXQK5rrS9AIL3NJ/tJu12pnl4Sp4Q/+d68fhVYz4Vp2V86kz
	whznFL3C+CKwrDMloRaAl3B+HvH43iu7HYFF7IFlZtPHBaJl/kNbMVXoPxZv/80OlR2j77AmpRY
	rA8q51gHE87jWuLu19GZruDMYMh1RdXvXCSFLoDo/eO6wRa0dqigFC29bRi6MR7x70MdHCGmhOp
	ktklTqfaTnHmeLyh9iE0sX9zNiHjR5HvY7ww9AHoenkSAnpis8inLL8GDLmZ0wgUUpuBe078YvI
	ClxOfm4KJiC4=
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bdcf8ecfb2mr26213845e9.33.1797935911469;
        Tue, 22 Dec 2026 02:38:31 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm38861225e9.10.2026.12.22.02.38.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 02:38:31 -0800 (PST)
Message-ID: <7bc2a8c5-9dc8-464e-8e59-1d83986cd67e@suse.com>
Date: Tue, 22 Dec 2026 11:38:30 +0100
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
Subject: Re: [PATCH v2] lib/test_kmod: avoid calling kthread_stop() under
 thread_mutex
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 linux-kernel@vger.kernel.org, linux-modules@vger.kernel.org
References: <179786275472.243262.15567369516526165570@whu.edu.cn>
 <179792231620.288180.6804066420542818467@whu.edu.cn>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <179792231620.288180.6804066420542818467@whu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 7:51 AM, Keqin Zhang wrote:
> test_dev_kmod_stop_tests() acquires test_dev->thread_mutex and calls
> kthread_stop(info->task_sync) while still holding it.  However, the
> worker thread run_request() acquires test_dev->thread_mutex before
> clearing info->task_sync and returning.  If test_dev_kmod_stop_tests()
> enters kthread_stop() while run_request() is waiting on thread_mutex
> (or before run_request() reaches it), both contexts deadlock.
> 
> Take a reference on task_sync with get_task_struct() while holding
> thread_mutex, drop thread_mutex across kthread_stop_put(), and then
> re-acquire thread_mutex before clearing info->task_sync.  Holding the
> task_struct reference prevents use-after-free if run_request() exits
> before kthread_stop_put() completes, while both callers of
> test_dev_kmod_stop_tests() already hold trigger_mutex and config_mutex
> so test_dev->info and config->num_threads cannot change.

A fix for this issue was posted earlier and should land in mainline
soon:

https://lore.kernel.org/linux-modules/20261206015533.3417145-1-202300460064@mail.sdu.edu.cn/

-- 
Thanks,
Petr
