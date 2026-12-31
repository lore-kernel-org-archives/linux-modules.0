Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798727446;
	b=dFbmY/p9NDZpJKoHQCOq0byTYH8hlvDJv7FqHYV87Lxwy7jEcG58o/wckSHhq0yUa1Hu
	 4UjkgujXrU0vri4sK1g4JSF8QKW5NBbRT/MFhhCqihmlC4QhGXMLxLZijzR9hsdps5tPq
	 RXLGT4nQg2w1J3ocTYYjVYRyI3BFzr0UQTTm3DgBSc6ZpjU1B+Q1H+pGicUk8DiR1YIwU
	 8RTh+0uHH+UTrAGSJ8PUL1HGeKGNUU/bL7QJqVSxHGeGNYWoHlDftlimsMY4hGUOU070f
	 HdZ+MIUY+X2sAGLzdkf98IkAFe/me+CN5XcWgXimXPoAwR5jBBrTtAdQtYmreB+7qEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727446;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=u6mUNIdOyieDL3HmNAyx4W2XmpYvmZ7um5uRwgASK9U=;
	b=rY2tQxYYhE7HOHBLotOr21Yh/8s6RmOIKvfMTbqVgaF1rvdxLxUzdx3orAI44R30TawK
	 J3vGLvH2MerlEcsMt+8f1a2m6fn9EKJ9e8lmGu5OSW9gsLQlhdRG5qOkYRRH6wZ5J2Otp
	 UCumXIIooWZRV7ATuIi5UBpf/bTTO0C39A/kv+i+ssVydWz3K7lNKG1sYZbt/j1SWF24k
	 rGCx/UwiX+Q03NwTB06xnSwUyE2aKBIYwpEC1/zVHS1K6gYMsp3sTLLC045lVr+k0MyNY
	 +uEeeU7vMWJMSyxDyiLQ5B1f4ECZwSDnIynTNVL12CUtRjWaexisQwh0euha1MsNzPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G08HpZJ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F7C606A31F;
	Thu, 31 Dec 2026 14:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G08HpZJ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EECD41F000DA;
	Thu, 31 Dec 2026 14:30:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798727446;
	bh=u6mUNIdOyieDL3HmNAyx4W2XmpYvmZ7um5uRwgASK9U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G08HpZJ7cPXidjIynRRpMT+9/xVGqHDV7yYTyhVN0KHSkkHTGSE0uXDp0QKH/JG9w
	 9nGTVG5bAbPBOwE4bkrRtu/Yjml/fRh2f7WXX5qUuDFvogOQvO2jCQlnir7uelvhqF
	 cv0TuUaBqrxFVpIE40/aemNNPvKynzftNL29EnSu2Y57GLu5OrOCM8JUe2kQSs3Q0H
	 ZUJnwds+lj+daCyH6Bb1c5PuBulgFdAiwP9XauoeqpFYKz0R+OArbyujqetBDjYJ4F
	 dU5qgyJBMirnpE5UQk2mE5QdQUAvkpyNnwRHknydP3x5KS5vHxnTuz+OpQFxQWMRvl
	 4VKiUMY8ZJniw==
From: Sasha Levin <sashal@kernel.org>
To: Petr Pavlu <petr.pavlu@suse.com>
Cc: Luis Chamberlain <mcgrof@kernel.org>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Aaron Tomlin <atomlin@atomlin.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Rusty Russell <rusty@rustcorp.com.au>,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] module: do not BUG on an address lookup that races with the end of init
Date: Thu, 31 Dec 2026 09:30:43 -0500
Message-ID: <20261231143043.1660793-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <c81baf77-186a-4e62-bde6-a5d8bcedf684@suse.com>
References: <20261227010903.3143006-1-sashal@kernel.org> <c81baf77-186a-4e62-bde6-a5d8bcedf684@suse.com>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 30, 2026 at 02:34:51PM +0100, Petr Pavlu wrote:
>If the previous 'BUG_ON(!within_module())' can legitimately trigger,
>what is the reason for keeping the condition as an if-check? What if
>a concurrent do_init_module() clears mod->mem[MOD_INIT_*] right after
>this check?

Then the caller has a module that doesn't contain the address anymore, so
you're right, the check guarantees nothing. It only makes the window
smaller.

RCU keeps the module and its init memory from being freed under the
caller. It doesn't keep the ranges. Some callers test a range again and
take a miss as not found, like __module_text_address() and
find_kallsyms_symbol().

The one caller that worries me is check_kprobe_address_safe(). It tests
within_module_init() after the lookup and outside of RCU, so a probe on
init text can pass it if init ends in between. That's the same with and
without the BUG_ON, and I'll look at it separately.

I'll send a v2 that just removes the BUG_ON.

-- 
Thanks,
Sasha
