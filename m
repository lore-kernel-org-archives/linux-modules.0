Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302243;
	b=P4vYUPMPyl5UOk25vC3BwkaUgd9NQ9yb7WbbU+so06Y9B6OHa0+gk0APi4XK4fV+evQ7
	 b9Qbzbk6Aiajm+PR1+U1Z3oZQDOU3X5UG6OweQUmKg5an/rucHK2/ob9bRy3PtGbg9lUJ
	 R4ZtJ/HtdDRygOCU9Kx1P0JFa62AH/Qf2Wndvajr67TpvogOB6Rp46qMHqsQ4IbEMzZyy
	 8iuK61F571KJCqSnZIXIgcWyam751Zg0dmDDLqMSIrNDXR2MJi1NNJg0wNVelBHzN+xDm
	 JPIpgmc4N+wAOBPn4B9pMt+DCEpVlhwctHITrf2u2Ut1pTIRy7xEQr32y9X3ZEPKIfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZeF6Y/3NLIAJmLIryG7QO7wgkeWIExQGvp9r8OTO2AY=;
	b=KGzJv+notRU5i36aSBdg5XIJPR4DggWLuZ7teNDq/6N5OePp2TIOXfEuI2NdoR5S1+UD
	 xE0q7GpjvalugIoEjGhe0qOPpb2Ukd4cP7y/BD+0CxkB3idoMk3NPC3ui7pKh0/LkovEi
	 BE+EFuQI57/tsOhU5irMThvJ+JdVYlYxSRd6whSXw00COn8v7GW393xPwoGIKtN92g+2A
	 bM7DCjkADntso44YAUU15JommwdbjNsMmXO3+QrKog+K4GvLxe7mmLuMee2jNMD++oQ9P
	 mtGnvY3kJ0oBB6IZI1gRpr7dPac687/L2xpNUOJud9EwZU4nOM8FUFvlqKNT90d2MlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FkjgeATW;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C7AE606A324
	for <linux-modules@vger.kernel.org>; Tue, 15 Dec 2026 02:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C7AE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FkjgeATW
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc28257948so2532625e9.3
        for <linux-modules@vger.kernel.org>; Mon, 14 Dec 2026 18:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797302240; x=1797907040; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZeF6Y/3NLIAJmLIryG7QO7wgkeWIExQGvp9r8OTO2AY=;
        b=FkjgeATWFTPJyYdJcekvKX2kS07ow1/onhdXlY5XGg3yVRz7zf9ZWvcQFABeS6EAyU
         X75/bvFB+FvH8/TrvFqLbn1ch3n5ogEu3m09quXQyR9bk+6Cy4oxu34H2o6nIYrBISW3
         +AAlCTkyou34Lc6DHsDbI7z++rSNauKvTC1ADwBNSyyU9W5hAuD25FdipB2IdszhqQQN
         2dCgkqZeZCwztFBop2oAJ49S+WV85rVDsUlrr1cT4+Rwnq6eU+PqGWvTw629z9ILrTKU
         MNglXrbIeGfd6hBlRVxITA6YXuA1AMYEk47JgRdpkiwpgczRwuB8Rf2+TlZVun8izBQx
         ZxAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302240; x=1797907040;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZeF6Y/3NLIAJmLIryG7QO7wgkeWIExQGvp9r8OTO2AY=;
        b=sq81oksSv65+w7Ewi95fJB+GfMFRRmsODtbAHBNJO9qg0fV+RqgAU9wvrJh3kLfXdD
         36q42lZTTk+BuRPl74FE4TfIA3spEg4Y9aDQhfGmqCD/221JCOdGs1gwCYWc/x4DvSGl
         xI5Uctw+AlD4hrdM6Ft+2LWCOr8AhEF68HNrQiy3gDkYpII2kXy7byybz/KLxeg2BZak
         iMZ2FKR1CMCD64BK3TfSbTTkktNopbw3CXyRv98UQr2mcRaGPh0x/lyx/Lg5CwIL5ykR
         EpRez0cfYpUoeYS3wQwYlh+yczkB9pw9EDWuVkpYRaKhYUgebJhQkTnlN4mFUsEA5US4
         t47Q==
X-Forwarded-Encrypted: i=1; AL+hErH2yztrZSFj2gVx2b8rllC5DQE5GdFIVJvrX3jBosXffMORaD1RQ5FxKcCgIZHmX+EYkgQj4/4yTM151Icj@vger.kernel.org
X-Gm-Message-State: APuU4Z+838i/jpnnSqPYBSFdQ1lmoZs0PoUOx6WaibHQkkxHBrhvx+a4
	QAU47YWl555ADFZIToMfP2qAnPCsFexgKbaQlFhc83FPSBVm4zxLDXIO
X-Gm-Gg: AZFdTZcfElM9cabp+PN6udguIhaMqwGVOPAZ1LF7YuH5NtDzNtSGfZgfjj+0zJ4/Lpl
	Pmi3Qjtr+Uxab4Dadi0W+pipK2CkiFqyhKOdI3/C9JLAjqPneA+IpUqwsiwNFSmwAVGWW9POvmP
	3a0pNLM716HI+Pja5IZHkz2itRf/iLa/H3WJm2VukcJwcTQTglhgug2mre8K1706qGXdFy8bLN1
	9JMy+bE5TUxk41MajtmE6GpVDXeaozpt5UvzkDEz3Pg6bGMEWQRF/ZOI0mmsFEpJvEskC6JhnOj
	K3wdZPNz1tjabdD+kUixMEzHoYI5A2WCYk+1KP3SyKESflSDogN4ZzPdIi2sTbKL3EvLUMdZb08
	PnWoQ/Ifh+eEJwwNe6/XnGFF88DkFVR0nugyNrMa6/6hFq3Hno51q6RyZfUtEL0Lqs3luOZmIXK
	M+aiqCBeWBsHV2iP44Na+/CCcfDm3vyXoSNsHK+z0F9hsL/JsrhJbtQTq/WuEb484EFtMJjzlae
	7rdqfYrD6sXiX5Dhq/Uoyo6DsFeHbvmFkhqXVTWOvBO38iM7aH7jqCxhpwsTOt7liDpyn9icyg1
	NQxOBlSVVeoarW8w391/JFiVMzvFIl3Q/+lLQ8CyuKD/R+WlUe+mTYrVqleFK2j+qSvRxu0GrxE
	badV+OC+u9ie41oF3PDvkfs4+V49SP7g16pJz8A==
X-Received: by 2002:a05:600d:11:b0:4bc:3ac7:ad24 with SMTP id 5b1f17b1804b1-4bd8c2f12f0mr6977655e9.19.1797302240578;
        Mon, 14 Dec 2026 18:37:20 -0800 (PST)
Received: from [127.0.0.2] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm17394385e9.1.2026.12.14.18.37.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:37:20 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
Date: Tue, 15 Dec 2026 02:37:14 +0000
Subject: [PATCH v2 3/3] kconfig: replace XOR with addition for
 expr_lookup() key generation
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-b4-hashtable-fix-v2-3-36e49820a90e@gmail.com>
References: <20261215-b4-hashtable-fix-v2-0-36e49820a90e@gmail.com>
In-Reply-To: <20261215-b4-hashtable-fix-v2-0-36e49820a90e@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>, 
 Sami Tolvanen <samitolvanen@google.com>, 
 Julian Braha <julianbraha@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-modules@vger.kernel.org, linux-kbuild@vger.kernel.org, 
 torvalds@linux-foundation.org, ljs@kernel.org, david.laight.linux@gmail.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1562; i=julianbraha@gmail.com;
 h=from:subject:message-id; bh=/0iBYYRKWdAW/C0TFWkmbmLtNvx41qUSdUD3+CT69l0=;
 b=owGbwMvMwCV2ZGrzIdbiQgXG02pJDNkKy+/cUfWRfmTo/uP7/4hC+0tV94I3eqfIXlLk9PT96
 1F5KSO1o5SFQYyLQVZMkeXXKsvU3689xAVrfJ1h5rAygQxh4OIUgImoRDD8Mwp1Ll9ib7+PU3i6
 aNn3FYnrS/7rLWfe1bBnbhHvJWnRTwz/Q07qNf3es4UzW3u/zrHfytOX2WhfSLcyCLD7rp6m5m7
 OAgA=
X-Developer-Key: i=julianbraha@gmail.com; a=openpgp;
 fpr=DEF5E89D3A6C6B7C39450AA90664101D2FC252D1

As Linus noted when reporting the 'make oldconfig' performance issue [1],
XOR of the hash_ptr() values will clear the shared bits, increasing hash
table collisions when l == r. In Kconfig, this happens when two sides of
an expression are equal, for example 'range 1 1' in fs/erofs/Kconfig.

Replace the XOR usage with addition, as Linus suggested.

With this change, the longest bucket chain is shortened from an average of
35 entries to 24.
The number of occupied buckets has a negligible change: from an average of
16,381.87 to 16,382.31, which may just be noise.
Benchmarks used across 100 runs of 'make oldconfig' on x86-64.

Link: https://lore.kernel.org/all/CAHk-=wi_GuySe0L-uCAM2+nScCLYGBp5BLi6UUPR1gALmNM_3w@mail.gmail.com/ [1]
Suggested-by: Linus Torvalds <torvalds@linux-foundation.org>
Acked-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 scripts/kconfig/expr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/kconfig/expr.c b/scripts/kconfig/expr.c
index 26b0a64b5cb5..91b4046caa76 100644
--- a/scripts/kconfig/expr.c
+++ b/scripts/kconfig/expr.c
@@ -35,7 +35,7 @@ static struct expr *expr_lookup(enum expr_type type, void *l, void *r)
 	struct expr *e;
 	int hash;
 
-	hash = hash_32((unsigned int)type ^ hash_ptr(l) ^ hash_ptr(r));
+	hash = hash_32((unsigned int)type + hash_ptr(l) + hash_ptr(r));
 
 	hash_for_each_possible(expr_hashtable, e, node, hash) {
 		if (e->type == type && e->left._initdata == l &&

-- 
2.56.1

