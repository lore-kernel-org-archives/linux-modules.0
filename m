Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763166;
	b=NSPKQbCTEbZJydbkIn//pHkjlUWowoeKwd10rd3ylRdNXA2usc6o/GOYZZ/LEZjEjmGk
	 FstlOX6v+bbJuyZ1i33friv8XR5rgUk2Zgsh/0oV+joZQs84AYLBghZN8N1XnzAXo2QEI
	 ufaFRjsagb+stoZcTO+4T+u8Knlkwf9P+a6JQfBVZSmtR2FM5xh/9CN4x+go7RL+Wdujf
	 UgWyx4efP+O9zPRxsbLx5CgyK1NTa2pKOJcQnjDgqELcqlliTWvNCdsDpk70MfcshwnXU
	 a+KbdZNLgUAW5DAdsnFDlDFIj4k/7t3eli0puN+aujO8qsf8B5PpwAse3k3+tNiob4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763166;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/QT6wkjx1tUrTIpsLIDY/jSY5AaeJyGfD1sOVKcsLXM=;
	b=C11Ke8lWvVERlz/66cPE3PfkgNO3zx6/mK+xcmjSmrqQNgTK6A9flueVnHq3dwWFwUas
	 HMEIpEC+JLMGAZ69XSr29jI8GOwXNa15I7wxL/tiwsGaMMlDuZc0gzpBFdWW8b576T3pV
	 8ry+Ml/Rb47TH+QF/6xl8UgudCADb6dLuEC7j8nNerDducXasCID4uJEmq+oNFZbhZVUD
	 xqrym8hU+vZTbcDZN1rFBLBAbiW1Ag54Rppsy0T0tr8J6A9cR+G+HudxWwmM1QEldbOob
	 vkBj3gUqYZ+76QyIkOxsO9iOiu0y+GNpD7sij6RTtpvRO3Qr2WmRciQxjjRM3VqtYwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qaxFlSGd;
	arc=none smtp.remote-ip=91.218.175.130
Received: from mta0.migadu.com (out-130.mta0.migadu.com [91.218.175.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC988606A32D
	for <linux-modules@vger.kernel.org>; Tue,  8 Dec 2026 20:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC988606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qaxFlSGd
X-Envelope-To: linux-modules@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/QT6wkjx1tUrTIpsLIDY/jSY5AaeJyGfD1sOVKcsLXM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796763163; v=1; x=1797367963;
 b=qaxFlSGd5ikPyvpWeucnImvWC7UllvlvMGuz9wo5pry8ll4AqTSTXDaepJXBJtAmyD/ppXb0
 Xk4k9Ku5RtAGpHkBNjLGbTvIez+JNbiP9SjQ6ME4i2Fd+qTxpk4QEMUbj90s/Pa4wlQyd+nZv05
 HQAVX4QRu+qVc0cSGxPVBTnk=
X-Envelope-To: linux-modules@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c5cf2d444fc242f4;
	Tue, 08 Dec 2026 20:52:43 +0000
X-Mizu-Trace-ID: c5cf2d444fc242f4
X-Migadu-Flow: FLOW_OUT
Date: Tue, 08 Dec 2026 20:52:43 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Chao Huang <958028483@qq.com>, mcgrof@kernel.org, petr.pavlu@suse.com,
 da.gomez@kernel.org, samitolvanen@google.com
CC: atomlin@atomlin.com, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, huangchao@kylinos.cn
Subject: Re: [PATCH] module: report why forced module loading is rejected
In-Reply-To: <tencent_0F8C6BB481537CE6A206DF593D14AFF5200A@qq.com>
References: <tencent_192A8A137B6CC69DDBF028C27205824BAC09@qq.com> <tencent_0F8C6BB481537CE6A206DF593D14AFF5200A@qq.com>
Message-ID: <0D25BCAB-03B6-4703-89D7-FA64AB8E30B8@linux.dev>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 8 December 2026 08:13:57 GMT, Chao Huang <958028483@qq.com> wrote:
>Hi all,
>
>I wanted to follow up on this patch. Thanks again to Bradley for
>reviewing it. If there are any remaining questions or concerns, I'd be
>happy to address them.

hey guys, could you acknowledge his patch? like, if there's any issues
please say.. :(

>
>Thanks for your time,
>Chao
>
>

--- Thanks!
