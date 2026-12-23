Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994584;
	b=mP3hFMy3WRE1tPsHjVAqhzHwPuQekRjB6flXCQbXvuryY2Du+ASlj4KQmn/1pZNil5YT
	 QjiKLE4w37OnzzuJFgWUyzs28DwdIq7oiX/Ftf4kypKC8cmxNrL8nqN7x0sWCnjtZ/Gh+
	 GeHFZpP7LpX3cajkEEz7xIz1cLkcEQKgpUoC/0cqJpmF6HGC1gbw2ItNlmiPUgdnzy0KR
	 ZdnhpDYpTWpo43YkHTERKnAmZueAPcsbQRx5ubSLpj9whXu0Dm7fJMA+FvbefOBr9r5c+
	 fOEPrURP5q19ep3CVneSrkIsLzYwZ4GApD8vTrHLxta2eZpm722bncQTTB/wGu2Df0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994584;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=vB01BMOsj4OJHUZ0GhUOSXNDQltKu61pJmX8422aU1g=;
	b=LPyreIju1dugTxL9hVtdShPrynfbge/5U/bKD/oikDIIH1D3RApa8/jS+So1vosr+wpf
	 xrLoIkv9G24T/9PRLYn1qYFY8zcWXGnqwPZiJtl5uW3Tl3yrI9QhANXzBypbGjliKBZ0V
	 wVuWMNhE4+vogLxpvUKgPwdTD1PsLUE07pwNc6OQ3Z4QiV10XRiTwvj3gjZL8UPLSeCXs
	 0sOu5+PLN3f7FOFvFGfKbg7L3zg5rPRzDYCskBgsmkUP2SmlhKWunpyIPH8fVgXEC3Az3
	 xqAjh4UviQfD1yKWA6ks2twTlYZQZUqF3KpDGKwx42e1xdQLgABPX9g08qL234VtT5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=T9QR0erT;
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1069C606A333;
	Wed, 23 Dec 2026 02:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1069C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=T9QR0erT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=vB01BMOsj4OJHUZ0GhUOS
	XNDQltKu61pJmX8422aU1g=; b=T9QR0erTtuxmokxUW7Wf57JPkrlE6opAREvU3
	UkgikvTcdjNCq9ebrxo4XrQoMTYm3LBcKyuVuNDCHyNIcm1sHUiMxaye1IZLeIFf
	qnTS+hDjcU0ZRVcDIqbBMxMTjCf1o2HhXD+ZArVMngIPoXNnJDNkdXCKKyr9QHxB
	MYAEQA=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgAH_BZOOCtrLdGNAA--.57216S2;
	Wed, 23 Dec 2026 10:56:14 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.96.95])
	by mtasvr (Coremail) with SMTP id _____wB3f18yOCtrTcIfAQ--.3910S5;
	Wed, 23 Dec 2026 10:56:13 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Petr Pavlu <petr.pavlu@suse.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 linux-kernel@vger.kernel.org, linux-modules@vger.kernel.org
Subject:
 Re: [PATCH v2] lib/test_kmod: avoid calling kthread_stop() under thread_mutex
Date: Wed, 23 Dec 2026 10:55:41 +0800
Message-ID: <179799454116.30141.7831736882189694992@whu.edu.cn>
In-Reply-To: <7bc2a8c5-9dc8-464e-8e59-1d83986cd67e@suse.com>
References: <179786275472.243262.15567369516526165570@whu.edu.cn>
 <179792231620.288180.6804066420542818467@whu.edu.cn>
 <7bc2a8c5-9dc8-464e-8e59-1d83986cd67e@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgAH_BZOOCtrLdGNAA--.57216S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOs7k0a2IF6F4UM7kC6x804xWl1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxSw2
	x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxVW8
	Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Av7VCY1x0262k0Y48FwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48J
	MxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx26r4xMxAqzxv262
	kKe7AKxVWUAVWUtwCF54CYxVCY1x0262kKe7AKxVWUAVWUtwCFx2IqxVCFs4IE7xkEbVWU
	JVW8JwCFI7km07C267AKxVWUXVWUAwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4
	vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IY
	x2IY67AKxVW8JVW5JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26c
	xKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAF
	wI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07UOqXdUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgUKCGsqmLUWKgAAsV

Hi Petr,

Thank you for the pointer to the earlier fix on linux-modules.  I will
drop this duplicate patch.

Best regards,
Keqin Zhang

