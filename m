Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267756;
	b=cjhaIWxgV600RTL7B0u0sWwKfmYM8zRPxSlv92MB8nQH1Ws1+miWSK+DfzxpLMLzlXnm
	 oU1vb+C68K/+iIEFM10RA4dWopXlty+7dvF87iX2NcH9cxLnO4OugAzOdf+4ouVmKsVGW
	 I2ivQR07ZnYjQ10YbQSYyUl6bOZ8zgmoRVEBIk+G3gFwVoJHtBqz/c77uZuiVmfHmEG1s
	 XdAe2O/+AUe3DViyAKyMNIXMofbu7/EG2jvaq0Jjv/aimF0UhL0tJjvJZuj8X9NdJtv4x
	 mtzVLa+pY1DmDRx066/RBrAikK2lnyiKJyUQBsAPUpTmxF58GfDsNpv7GUo3YZgVoCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267756;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=f7qowLBKZ/ph1s0nGiDSpFjYySR92VAm8HF0MFWH6cU=;
	b=pZgXQPQWfQyVaj3sz5fD6/XpxknuKZPC/XndvwDUf717fVIvN9cXg1R2JAu4kklh+7Tx
	 gvmCcuJtL2tOSM7teMUcrpggPkktR0RGxttCVmzI77DvyDNL8t9ldCkvmKovHrutiGLvq
	 uayvOdefELKowiD4jfb8zQ3mfe+PvCGfpri7nlxMzk3Q0TJzU2kaHb9RpH9yI6BnmAHbH
	 QKYSvSmSWRXaJF1GrqjGY5jD59qPF0Cpp36q4brOB0KUmcD2xHXQHtt6Uqij5aNNLFdCn
	 TTa0/myTRmvILWY8FvQXEnkeWYanr2oLiteDXDPBHMQUnhF82mDdeLPjrzNV9xQFmkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E69E606A322;
	Thu,  3 Dec 2026 03:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E69E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAC3wJHp3hBrJV1FAg--.1512S2;
	Thu, 03 Dec 2026 11:15:53 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Anshuman <anshumantewari123@gmail.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	kees@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-modules@vger.kernel.org,
	petr.pavlu@suse.com
Subject: Re: [PATCH 01/11] params: bound array element output to the caller's page buffer
Date: Thu,  3 Dec 2026 11:15:50 +0800
Message-ID: <20261203031550.49186-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261004104741.51238-1-anshumantewari123@gmail.com>
References: <20260521133326.2465264-1-kees@kernel.org> <20261004104741.51238-1-anshumantewari123@gmail.com>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:rQCowAC3wJHp3hBrJV1FAg--.1512S2
X-Coremail-Antispam: 1UD129KBjvdXoWrAF48Gw1DKw1UZr4rKw1ftFb_yoWxArb_Wa
	yqkF1kJ3y0vFnFvw47ua15t39xCayUZ340k34DtrZxJw1rGa1kWrZ0qrn3CFs7Ga17ZF97
	KFnrt3WxKr43ZjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUb4AFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2IYs7xG
	6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8w
	A2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr0_
	Gr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Cr
	1j6rxdM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj
	6xIIjxv20xvE14v26r126r1DMcIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr
	0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7MxkF7I0En4kS14v2
	6r126r1DMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrV
	AFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCI
	c40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267
	AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_
	Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7VUjiID7
	UUUUU==
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Anshuman and Kees,

Yes, the bounded copy in 01/11 can leave part of the last element.
The intention was to keep writes inside the sysfs page, not to define
a partial element as a valid representation. Mainline still calls the
element getter at buffer + off; the truncating copy you're asking
about is in the proposed series.

I'd prefer not to publish a partial element as if it were a complete
one. Staging each element first lets us check that the separator and
the whole element fit before changing the output. I'd coordinate that
choice with Kees's series rather than submit a second version of the
same bounds fix independently.

Thanks,
Pengpeng

