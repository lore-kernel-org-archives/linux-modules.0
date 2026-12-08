Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.240
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717652;
	b=5nxrvYT6SicxcU+ZLTYmyOuyjVwTLxeiQl/3yiesUM3DgDotPEd9R7erlTd+Tr+3uMSM
	 qoItg3fW5ejlXRfAyiVLbhXMXstsU88tgB20QQ6W/IxqZ8nqoMnzL73J+RynjDPUGu9h3
	 envNf5gmbvItgl1k5GAeKFEIPWEkdE0zC1yrC52xVyBjZMWs7xTVWdKoZv1PyqIX+KPv2
	 EPuH5U9IA4v+hhI806MuAh+EaCaSpnjbDV5W/wfclMfAuue/8Dk57/pN26E8P8bGg10f0
	 TlwhaOtOwYTHfzjtzdUeydoMxu6kgeU0pPMSpwa8YG7RiVNKUEABR3sSEBpR8urSyLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717652;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2VJPhS1j3KiqnTjsjaNdploLGo9QNqxg86tEF1/11k8=;
	b=T7MdKR13aWxDFUSQUAdOADzUlUgpThQlwU4NV3KNv+olkyrArYsydtnw+JW8k2SUaqQo
	 js51rqkzvyBEKM8/8CLlA+DP+6CxqcRhjI5uTJwIkioM3OVLuzI474b1ARXWkFTSoD3Hp
	 bKH1J1TkSzSayNL+ROCclE9BoQ6oy090uwaSX3QIxg0TGAH5NrVbJNLjQGhWvHPl9IgTO
	 rI44uf+qQ1IbssxDRz4jsq5VHtlj1afaesW8Zeub0sG0gG6yfyurkPPRJnn2nXMwQK67v
	 1hOPlxg1dJ0nGhsiTt/bQ7DyyDEzvY9e1orDYoI7aKXFhnt7SrSvz2r0jPD+w/0Wa/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=w5DXqRnW;
	arc=none smtp.remote-ip=203.205.221.240
Received: from out203-205-221-240.mail.qq.com (out203-205-221-240.mail.qq.com [203.205.221.240])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D414606A32D;
	Tue,  8 Dec 2026 08:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D414606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=w5DXqRnW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796717641; bh=2VJPhS1j3KiqnTjsjaNdploLGo9QNqxg86tEF1/11k8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=w5DXqRnWlCovtYcSjAF2/cE+reUw/K2E+OxUQ3G3Px212vNxtFuGlYsD2O7Y74AmU
	 XjIfbzkS9zwty/381Jnx+z4vd/IJryaFG+ijuoYhfVZR1Hme4CqGzMKFgJslvbetlu
	 x3B3K3qbne7+PEseSlTZ0AKaDkquhg1LgPveXpps=
Received: from localhost.localdomain ([116.128.244.169])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 37A956EC; Tue, 08 Dec 2026 16:13:58 +0800
X-QQ-mid: xmsmtpt1796717638tgpr26pri
Message-ID: <tencent_0F8C6BB481537CE6A206DF593D14AFF5200A@qq.com>
X-QQ-XMAILINFO: OZMlMiGBv3y9Ny96D/23otFAuGEVrQ5bI3ur4dRByaiaBAGic08endU8igpb7l
	 2mEtM0dspvzrS2VfuR+o8L5Tz2jJ6dWki34YP1V4Iipg9xYgEiOyAv+zKxVsnWUH5nMc3gxQMNK0
	 WeBAIYlIMFAzayGLBrJrJk3PEMSHsFTccyWmk2gq715DoNJcAMM59CCZApZse0KQvjyES7Vr3evg
	 fMIFgwXsLaCIi4jd3Nv4SJHalcAenTkitLWilaLDeTjtrfq9zZy72K2nQrlGWV3owc7fvxP2QASN
	 BpueqgVCaV1eKRJQXYO/ABAO1zlhBgKXpMPHhzNvcJOuoGsLmBt5yWZfhgSBsM7oQ87DE69bFe/J
	 +4O74ZaGRBCffLlbpmdGxAwP9EGDqUij+URHd8aJ8zLxMi9RaE3m2p4rcM4A7G0Iet9ddAD2bKy1
	 BGT4+s4NFtzys5GewkHAyjxnwigOxEmYweBo98TDqjzyrXMpPeUEKJ8nYe3kccYk2EXU95zUIvnj
	 XRocc0FtiffJHVnjBQPxIFQSSZKse2TgtPqx0YlF8iI5/b8JREuaTLeKf4fB7n1hsyTUI+aZ1UKY
	 xwVYqwJcb18EMmlehhVSDQEmEvKXCeTVVkTCWx+M2fEf1OxWSeiewXvQwXB/nvTiG2Uvh4wmGsjt
	 bYv8Cg0RFlrlOv7g21qXPvCs/CxCZAbCJWRLxUB7stWmLk1B9oAUeRQXbBgEd3pihgTounYDCMP+
	 NWawIe9tCCkyotbez1VftJoIBP/Z1M4ac9Jk3Lyncc2cqXdCw5YF/EV0r4Eb2IXpo4t/JRlwEqW8
	 +zbsopRS4qRvhTx386p9neEeaqhbGitaFkjKuP6m2GVaqMqqwjSaVg2SP3JT+rNMQ7bdiqDH4Kpt
	 nOBu/f6l1gPOtOxCpuLD64cJ4O9FApwJZ7jD8mgL2h/0IUZ3I4yBf9IkYao/Lh19JV4SOGdjQsfh
	 I5iROjO3zw3o1qUWrludmYrmU4ZReaek/0n113KPOltYlJIBrf9oOFuErluhXVvxUb0pfRcsUdFf
	 kSpCrayLE1aWUCnQYpiURKlmK7t0bZoHaP2k4pt8NuTQI/cLZ7qQnYqN55dHYIR5+jpFmm/sPPvJ
	 VBmNXu
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Chao Huang <958028483@qq.com>
To: mcgrof@kernel.org,
	petr.pavlu@suse.com,
	da.gomez@kernel.org,
	samitolvanen@google.com
Cc: atomlin@atomlin.com,
	bradley.morgan@linux.dev,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	huangchao@kylinos.cn
Subject: Re: [PATCH] module: report why forced module loading is rejected
Date: Tue,  8 Dec 2026 16:13:57 +0800
X-OQ-MSGID: <20261208081357.353605-1-958028483@qq.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <tencent_192A8A137B6CC69DDBF028C27205824BAC09@qq.com>
References: <tencent_192A8A137B6CC69DDBF028C27205824BAC09@qq.com>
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

Hi all,

I wanted to follow up on this patch. Thanks again to Bradley for
reviewing it. If there are any remaining questions or concerns, I'd be
happy to address them.

Thanks for your time,
Chao

