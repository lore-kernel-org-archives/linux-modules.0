Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881787;
	b=VfBNEaPCUc8xMyQ+uuh3ES1eCMCjuuzFSMS4w9GZm8+Y/i4OhhADS3K7FRWHjqLmhAIU
	 EpfY0qgrOFXYutNh5A1zbg9bkEL6L2err+vv7FOHvZlgYCkIlo+d7lfuBXBwjpks7WFwM
	 wIUuEuuLMaA7MRgvKzBSuioXMN35KlbSVlo9nSn5aYE37gMGCqsyGm/mAOPnyZHRRnEhb
	 Vwh1ZlDHULt84+mLKrjMKZcI3svMmQVcEKlX75igZbW6jVUatrv/kshfLY6PVPmf3gciI
	 0WXf4n0Wpl4BMlzDR4Pus4IW7hA822J0QrswuY+NY/8bWBVdBebkHoNNo1JTltvQIzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881787;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zxUWyYxYr2e+mkzAi3WUW/+0vc7WiArQWq/G+yLzQNU=;
	b=1MGADmyrAsJuOf7gSX20pNqv4zsEHIfYT7IxzqUiRE+8Yj+5wpwlcZhNtJ+49kS8mkNq
	 EOL9+oOkZF+pKDWHRY7wKY0oZ8o3wQkOjSCbkWmPPhiK+ftKt0lOhMhegc1f54vwhxCjZ
	 vy9PaQm7BB7CatVCPMqADd2HTllXdfAsX2KIDRW2vHF3aqNA0drapw/PT6u+dacLMJWrx
	 8na+g4gGaPYh/CTDnpPCsw2Lpesg5gdzJfGozNV9cbizVebRtO5xQa8wdSYrcO1C9WhVE
	 PrLVQ3gC0pDJXmM83PjQGXGr1BMP6N3vUv2R3E5kgqetgF2k6U62hjVq9i2rBuWzSkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=SYhyozul;
	arc=none smtp.remote-ip=203.205.221.192
Received: from out203-205-221-192.mail.qq.com (out203-205-221-192.mail.qq.com [203.205.221.192])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCAC606A31A;
	Thu, 10 Dec 2026 05:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CCAC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=SYhyozul
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796881776; bh=zxUWyYxYr2e+mkzAi3WUW/+0vc7WiArQWq/G+yLzQNU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SYhyozuly1xA6Epk40g2YtWG2q8mR1xnCfTbrurMba7ikjAuLoF1obmZxbzxNEmq/
	 Xm9NBuRCLXHwGvy+raEDmzMIYgKKfKPZGEntvqeI6ghdy1cQMWb44G9Yl830JKbT2Q
	 hQHJ+Wa6X4G6iXxlApbO3GlKWFZtftTW2y3n0kUA=
Received: from localhost.localdomain ([116.128.244.169])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id C6213082; Thu, 10 Dec 2026 13:49:34 +0800
X-QQ-mid: xmsmtpt1796881774t9nnudaa6
Message-ID: <tencent_396D17ABF5A48CF7B6D55108E54E07C35B0A@qq.com>
X-QQ-XMAILINFO: NbgegmlEc3Jugi8wEdpbiP1x91nVCGVxYSOGc5bZ5+m7wv6pH8CSBhpf9yaI8l
	 TWi1R2PMSj3kDuuTri1ZNRbCXIcpwG0jurOZnFWLuuBzkWMwkhYW4QRwGLJdGlnu5YLRVXdEo+O8
	 fUB8lRbkOo5nEwAa4+0EyOqttSKcELsY1/Pnn/aqlCudoy5S+d1tojo+cNjUJNPkYj6FnyogfrhL
	 3PIDaZxTeCf6PjwN1zPa5UCdqwoUWWB38+b69uOn4PynB2KulYgwqBYmbcRH8O0zSyKkDimjxgfa
	 tcam1P8D/s2/qprlSsLuQQSNAOEV99045rgKEfFciS09HOyCuNkffQ5W+ptZBk2rLNVhOHIGrsDv
	 mlmm+620dh3IKxNOp9AlohDcK0kV/ecLbSMAsxGTSYMyP/R91Ic3aSYQEA+/aLVooF8dc900bNA+
	 Pty2led3uuTYR/fTQ5/Htwo1ME1q+lW6OqvXDJTQSVRZT00hGK9CRrgRizm0OGTzReNHOSIKphBM
	 JYsWL4UPoy/8nt/nxSdbDSDT3fdLgOvocQu/eOwHK7hTsJPzkYVbCICt5nkv2IGKCCWPhm7xJBZm
	 Cok15FNOqXEZ/syCqtkebUvG/M5eUa+UiXvNzB7iGs+8z0MoTqn864IVL8dkzCSui7M+IPRhXFSm
	 D+LKq6JAuX9C0yqxALeoWk9UNGazOce/uTYF3fEUeiSydnEroJihqUILEUK0Ms2GGmnm26ojdeTg
	 ddJtCpbLDMkNU2xZKexFd+Tvvx7HaIh71Ur4Wn7AAngOBxaNgqKPSLSVEwOD0g9B1Ap9Pbe3ZfDE
	 SrqEJijqI1fOAT+0CikQZe0xunWgnM1ItDoYHzeJZV+6Qt4TUzT5ztOqJm2wlWiTxuNR9wEh2f2a
	 NjnUALoir9GhtEddQYOlpfECjHtKwGP7xlzgKzsCZcPvg7yH0q/B2fO+xIUX6gjD3Z4+XEHvpr+4
	 7Sx9DzCq8nVPwSwfZT9GaJWy17u+s7U9MNFgdHK+U1BiSUIFMVZoLsT3QdKSSk5GD4FBNo1LnrXl
	 yYSFMuonz01FhJ9p8H
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Chao Huang <958028483@qq.com>
To: atomlin@atomlin.com
Cc: mcgrof@kernel.org,
	petr.pavlu@suse.com,
	da.gomez@kernel.org,
	samitolvanen@google.com,
	bradley.morgan@linux.dev,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	huangchao@kylinos.cn
Subject: Re: [PATCH] module: report why forced module loading is rejected
Date: Thu, 10 Dec 2026 13:49:33 +0800
X-OQ-MSGID: <20261210054933.186750-1-958028483@qq.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <djxoyv3j3jro2sxf3ncs7z6rhi6pkg74oruup6z7hhf6ttxcno@g2hiu6r4qzl3>
References: <djxoyv3j3jro2sxf3ncs7z6rhi6pkg74oruup6z7hhf6ttxcno@g2hiu6r4qzl3>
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

Hi Aaron,

On Thu, Dec 10, 2026 at 12:13:56AM -0500, Aaron Tomlin wrote:
> How about:
>
>     pr_err("%s: %s: cannot force load: CONFIG_MODULE_FORCE_LOAD is not enabled\n",
>            mod->name, reason);
>
> I think adding "cannot force load" makes it immediately clear why
> CONFIG_MODULE_FORCE_LOAD is relevant.

Agreed, that makes the message clearer. I'll update it as suggested
and send a v2.

> Reviewed-by: Aaron Tomlin <atomlin@atomlin.com>

Thanks for the review!

Chao

