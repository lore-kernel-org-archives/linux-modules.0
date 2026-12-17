Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494659;
	b=gW+9Z6hJpbF6ER83kNyf3CMpUnNY2pUltL2Bv2toMUREvXrgNYiJfJra9D0mvgCjAqqE
	 JvhT/8/h8TmL2fPlMKaxR6/bIB4onLerUipwXgrXlFe2wp9D8T6PCYN/8yusK56av2tty
	 3Ifw6KOM40ENXBaPljsqMHx/4PHEj5cTbiwc4nEJDT7mcterYR6n7uEwOkY2+Hqgb90Mw
	 7aqAv2z1cUXaEhm/86+P8pwqCkyfKQ4zWwq5O5zRml67BdAGSLEfaNUcIOO3fZdFHdxeu
	 XSjdQPsYvWlfgvZHBirK6og1wb4Zzt+LcnOW2IspOETqztyKioRmZWBq4MWbv4kHlsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rD1RHxDSB9AppBxv41RM0sCUYOypPu/cv9gJexSWX9M=;
	b=zssw2XKeJHnuHz5sOKWX6VA9dcENE0PpC4Qjr8YITGlCAsDqBhLLeSMWKCDh+s3QtXXj
	 mQ50LAafOnt/6LVSMGH0SminIe++qQe/iXAvgWW+d6ldpB4gVeCQbaLEWEXryYeDAhvbU
	 m+bGAzWWOIuSO3kkkD7jtzYXFRify0Tl4NyeF+NdsdlXzm6lJMGNAmtCebqrNCB19WeTN
	 bP63dpkSDY2N+haTZQoMXQSBrOFgV+rDF8jsMXfor/kvbW/VspCa60oe0oiuhrfST/ycQ
	 QadQIeIWG2z44+n9rS7Nma18zOf3ZBGQ3avilS35+kA1sOmWrIJvhMzN1XZQgdNAbPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tt5NU0gS;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E974606A31D
	for <linux-modules@vger.kernel.org>; Thu, 17 Dec 2026 08:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E974606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tt5NU0gS
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so524122c88.1
        for <linux-modules@vger.kernel.org>; Thu, 17 Dec 2026 00:04:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797494658; x=1798099458; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rD1RHxDSB9AppBxv41RM0sCUYOypPu/cv9gJexSWX9M=;
        b=tt5NU0gSAK9UDfikbCm9BDuddE7hq1sZsZH/LMZpRavzUQlYPkhyRiYwOMR/w+k8Yj
         B6pg66ng0Bdw/cTd5LouOP5QK+Yz3PW//lnhKGltimd86HJuluYk1u43f/K9RQpy6C7E
         q/Lx+rwEQ+A4e8Y6fPIX1NwQzaYmrTelp5v0k0aoxue8fleqOvAbMLxjT8QOH54qrl6t
         ar2y0GrpuxRed/uQhfCRx9FbrVN15KDpTr+MCfxjTZZkFFowT+D31GrK+HoPwhUeq7WP
         wbSQ3UAOO4NKzPa7XFGiEpv5rcMiXUE2Y/fW4cA+waWWosc+1B8FalsfvsWLGkiq6uvG
         E8MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797494658; x=1798099458;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rD1RHxDSB9AppBxv41RM0sCUYOypPu/cv9gJexSWX9M=;
        b=hS0ekpHpjrUqlFgDlyq/CRG6Zfmd7NGEqwEdFfNJc3h4HUKuQ+aYtkw4GUx5Efu/W2
         glzkqCcxAPOTHT9AFtDSQfOsS3HtHH4BceOc4gsmrkOEEg2w3EIb4q/HXKIkyntZxAds
         C+11vI95zXdnB1Y12d87ZZo9p+sNpcYcVm5cmKaMSi2be78nHyoi0ciAJsKDyMZ/SWKG
         6FyRof23oEs9AaKTrl8zlmNUuK8I3dOL1y+HPDwOshqc+gPpsfONFaD5Ab9DxKPIUGsG
         rbxMJgHhG/SNGFEVk0Km+WhffUI69knli/mKu5sgYYkRDK8BI+IukrbWv4Da/IABuOHM
         E0Ig==
X-Forwarded-Encrypted: i=1; AL+hErEdwGfDJddfBpKLWfT74pQ5K78baB62UWe6NCzeMuBJ6bbbKHdr+j19fyZ3iG4p/Ic5qQz/3fW8NVJf75vb@vger.kernel.org
X-Gm-Message-State: AB4q+uHYGDXGRDsHRcORYCrLP/y0HoxBRszw8NkEZj9hvGeDItDGqJfI
	oCnBIkHLgyLYSJrnHH4TfR1/dm6fP4Cj8aXIXEEdGim+bK1TYLrJsjT0
X-Gm-Gg: AZFdTZc46MOHFyvxwjCzbOmiOEOBnSaCe8WjlOl1qsyNZNlq3guS6tR1mp2aD8ugYqc
	oS3D1y8jQmb+I7R6fVizHxY8ompnG4SCtdhmBgNF2M7uZ35+PHF/llrhAOuMRsbVKr9sXAkZqiB
	syT4q5t3lLr/KAzCA33t53ML7NL1eTbjhWbTNG8chxk5oPAfBe1oyqOsbKTxW7r1r/VY9mp92D5
	I1RG4DWIdzcTesQwfuPA57VOEMLc2GCFAPvEQLg9OKauKFoK0zJKWMYJxGCISMYu1GNGPPUocOp
	3iqv5RMiZbWH9OzEFSplsd+0q2wK29WQN3Bs2JTQ9RxFSp/so/1v8Lf5nxmc8nkfMjxKmV7Rwex
	pspUMUPQdtVbFMfK7E4sVGsxcSJNgWwkuGc6duqaESrMt8UL8v54IpQxS5DNhHWPlAl/qAfNh49
	+rW5Eta4HHyazscZhAa/UdSRNB2PRc6eG23GSAgru1uFtKXdVQctXtmLGfSjHuAloTpuZu84PJf
	TmivyC/WIxYMQ20Ov0OVsBpdzoV6/o96cIt4kPhmftDJboytg3BXTv/8T16JQt0yX+eJGE0NrIU
	yYC3qXEt/YqnFz8fRHm+djGeLD8UY+vz81+iubvExnqwxEhZ4SdvGA==
X-Received: by 2002:a05:701b:4650:10b0:1b7:750e:6036 with SMTP id a92af1059eb24-1bc089dc592mr941636c88.12.1797494657557;
        Thu, 17 Dec 2026 00:04:17 -0800 (PST)
Received: from jinchao-win.localdomain ([2604:a840:3:1e0::105f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm15907695c88.3.2026.12.17.00.04.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:04:17 -0800 (PST)
Date: Thu, 17 Dec 2026 01:03:56 -0700
From: Jinchao Wang <wangjinchao600@gmail.com>
To: Chao Huang <958028483@qq.com>
Cc: Petr Pavlu <petr.pavlu@suse.com>, "da.gomez" <da.gomez@kernel.org>,
	mcgrof <mcgrof@kernel.org>, samitolvanen <samitolvanen@google.com>,
	atomlin <atomlin@atomlin.com>,
	"bradley.morgan" <bradley.morgan@linux.dev>,
	linux-modules <linux-modules@vger.kernel.org>,
	linux-kernel <linux-kernel@vger.kernel.org>,
	huangchao <huangchao@kylinos.cn>
Subject: Re: [PATCH v3 2/2] module: report why forced module loading is
 rejected
Message-ID: <ayOXbDUZznuVDP7s@jinchao-win.localdomain>
References: <sashiko-outbox-260323@kernel.org>
 <20261210130854.848816-1-958028483@qq.com>
 <tencent_01B44153E8E79606175985160FF7608C2F0A@qq.com>
 <1f37dba1-c120-4ace-b092-731c4c4fb35f@suse.com>
 <tencent_82C4284872418219AC708B757B42C6CFDA09@qq.com>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
In-Reply-To: <tencent_82C4284872418219AC708B757B42C6CFDA09@qq.com>

On Thu, Dec 17, 2026 at 11:24:48AM +0800, Chao Huang wrote:
>On Wed, Dec 16, 2026 at 4:12 PM +0100, Petr Pavlu wrote:
>> A fix for this issue was posted some time ago by Jinchao [1] but Daniel
>> had concerns about how the error was reported and the series was never
>> picked up. I think adding this error still makes sense and we should
>> merge the earlier series, which also included additional improvements.
>>
>> [1] https://lore.kernel.org/linux-modules/20250829084927.156676-1-wangjinchao600@gmail.com/
>
>Thank you for reviewing patch 1 and for pointing me to Jinchao's series.
Glad to see this error report getting picked up again.

>
>I reviewed the earlier series. Its diagnostic patch reads mod->name before
>the module's struct layout has been validated. Patch 1 in my series passes
>load_info so the helper can use info->name safely.
Agreed.

>
>How would you prefer me to handle the patches? Should I adapt the earlier
>series and include its other changes, or continue with this focused series
>and its load_info prerequisite? I would also appreciate your and Daniel's
>guidance on whether this diagnostic should be logged in the kernel and, if
>so, at what level.
>
Feel free to pick up any parts of my series, or just proceed with yours.

-- 
Thanks,
Jinchao
