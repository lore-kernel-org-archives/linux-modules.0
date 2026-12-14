Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256057;
	b=m6xsABXxvU9Bh6Qhxa1eNUDWFayoAHctSi5h0WdKmYKcgIFAECW2Wn2HrI+1OYVYPFQz
	 /k2xbKhZA7CzKfgbjz6xOKqAedCwL0Lx8vySktApoAeNNwt3SrfDb49HPdDPSVGZalW0a
	 19aKJ9z8ferW1U4hcqYaowNjoV1gRlvleqZPYXWrMyy0HPdfHYicMnuvAzwyHx+eQ9EvH
	 LbD5/yQ4cuULDIMynzOEEDDtCNOp0UYYBepE+yDeurRlFswahgqP7hnkpDx+hOXqBua9K
	 /fyrVNBw9p7gH7WsgQE8XnUMIJwYKDB89lNFzDsxH38lHa3uTRUjmSWyZk+1D0ni9pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aOeIckVn/DsV2uC0T0jtlehXhfGQAwVlukxJ13BeoLc=;
	b=iFEOP4OKcWZUKxPQFzXgrGWNlrL5PVRYhKAxC/bW6cq50bwJ65jKWkb1T73XDwYnA9ul
	 ctS5x9v9mYuUcmqv0cU3e5fCmC1XxDJ5rNHN81yJftYGRfaxagKdbubxhzSmfxf9nDZVm
	 I0Av25k3gtnYA5Oy89wcF9roEuB4AokTEVa8hXmEJlNSpSj3RQUy0eHSwLKeFG3Vh7/Vk
	 IKBeNT8bQxPpOfMFRR2wwetkAjvP7Fcs8+C3E75lqxpW9Ni2Gr8//XzAVtz7Qj33Wki7t
	 xqHcrst3+Lhx7yEp58nzBamGWRYeNmbg8CVjTIQF6yDivbezuDTThZIQ4rthcJWCIww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=AOYVHf19;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5051C606A327
	for <linux-modules@vger.kernel.org>; Mon, 14 Dec 2026 13:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5051C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=AOYVHf19
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso17291825e9.3
        for <linux-modules@vger.kernel.org>; Mon, 14 Dec 2026 05:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797256055; x=1797860855; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aOeIckVn/DsV2uC0T0jtlehXhfGQAwVlukxJ13BeoLc=;
        b=AOYVHf19srn3QyGxjhIeqQx0R4ktLrISjDyKnP4RwYCxbmPiJRY4mB5KYCgQ5UqfST
         Lvlb7aKwMTAjjEDO3LGPKZKziW1WifWtpMu6xRq48G/MOkQ2rU27tiVTo1/0P/cCtsMC
         ix5Bl+oJxbszdNTxZptEqUgg73k4itu/lPrgf61AAWmgMCc5jzL67e7hywpBgKLgsSbq
         0eInoM8NAihpPDmQ09fNs1jm8GaBGTSr2k5+bXwIsyzv7DTAwj3+vGpqRhpEQLdExuqX
         0XHXrl4O/Z1kpvSGxBO7DS/sNyEEViIhS5013r5dgJQ8PBpBTpNVMvZR4cq1oUjRdeuZ
         6MYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256055; x=1797860855;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aOeIckVn/DsV2uC0T0jtlehXhfGQAwVlukxJ13BeoLc=;
        b=DRFl00DzotcbcRDfl36o342blN++Tkm3/lJJMgj7GGbifC/3hsGJRbNpvZoSTKI4op
         AqNsVQL9pB2I9oAnvYJtIBiegeDM9OjcOgrpm44PbkiRlZaWsTYJPxeHkPmdvKZUM6YE
         S2CmX4MZlGRtm8XN05Uypy70DfN+CwC8CyTXhkyHZ/7FPugJXQzDvk1n/yPTg57KUTUC
         DOwbc/CgsaajzjQakSOZy6ngCYgDLdcKzI+BD1CZDZDebEfXXGHgBgV641mKCVdvh6VA
         Hacoyt32SzWKBICiZxh2yzI91QlaJ0JAz77t7uXn3TOlq576PnUYREMq3kbuyG21q+gA
         iqLg==
X-Forwarded-Encrypted: i=1; AL+hErGMTvwaN10n9AIyMnr8lQ35JjG0x7jwjr+2l97CB1BcbW/meD3MXF2fYfn5ppj0nyhWTvfWplu8xVey1LSR@vger.kernel.org
X-Gm-Message-State: APuU4Z/MW+1+I1tlv73nUxh5nb43gnQwjEFYSM8c/nEXTb+18Jb5f+1x
	+3kGhTPWwdlOl/ixz8i+ipF8jTn/jBGtyiWPWOFmjXRitJI4+peGg4QUDiecIgLU2KM=
X-Gm-Gg: AZFdTZd8ult0GUIUblTULjNfkvoEnsTWSUF4hiH5gSFRHLShBaZtwcumel4oGR9bm8S
	Qr7q4uQB2yjzEUvYDkMWOJeM6PI4IDQus2VHyDgNXkVFsbLj1Maq39VWAPn2+CK35jECt2wSzJz
	d/GGGKqbpiWQr1I48mPPpJ+aH6DvHTo9OzpPjxxumNqu/TpOYmwrxrQzM6ygt/i1ZrIhzuccv8o
	CxJ/Y7HUPhszzGWnNjO8iOBrpjRMaK2MfupzYE70LlgQMZ+LtZm9Yhb1ku2Fizb3LkqhOx/hj+z
	x7kfljJOW5oilpojBa8Om2CjRV3d/zqtQsEwrZve6mZZRueXJ+G+rNNKOfi+jCFFrCA02nVCBne
	x5g1zx5c1b34dw1I41wi2fpc6iePhIeIgQ/evNhquv3GqVkNfO9guMKjVDW8W84ES76fD48J9j7
	irsREUjqBMzaQQrXZPm7QSq5hQxq1x+AAZJ9aYWulFDZDbNatlUaUo9Qyq24glXLG1HOoR0A1XD
	/IEwpvaM8NMcsT05ph+n1TLX/wvA9ynB97hHUeRwKJViXVY6+ytxa0NmNd7prB1c08FO/SdyCdH
	HDd/kHXfXEpHUyZE9HhPqUU510cQSxoyTkmpAPesz1jN4dHQg6SQNOspsjDy7Pp7lg==
X-Received: by 2002:a05:600d:82d0:b0:4bb:d924:fc00 with SMTP id 5b1f17b1804b1-4bc34d95228mr151117095e9.33.1797256054544;
        Mon, 14 Dec 2026 05:47:34 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm258740575e9.5.2026.12.14.05.47.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:47:34 -0800 (PST)
Message-ID: <0398fc29-8f08-459c-b6a8-d06b72f2c078@suse.com>
Date: Mon, 14 Dec 2026 14:47:33 +0100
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

I've queued the patch on modules-next for v7.5-rc1.

-- 
Thanks,
Petr
