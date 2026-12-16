Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435105;
	b=JaGOYjjxw/PKXvHujWRBweWVl9zVR8+FJ8ZUAsnn6vtyAZCHyZqN47YgUjEylwUr8Q64
	 Dr75227v/9KSVDWUlJqb5TVgSgsEYOYgwh04dDlyMWinW9nCLxrbv4UWGZ2yEgfzlkRJ3
	 QjgXuSzOCeRregKCrgYddLql0JcyWqIr6et5v4r3LLNv0sfTO+dNFR3UZ9s/OOF0jhvX2
	 eTvxXH6VRu9IhImj1ZIFn+mIIZ+mZt5rjTVMwvRB07GBlUpBwcrZzthUVVRXNuJre/mj4
	 NpHg4iu4cyDTJmqdyj/8Z49C+gy/TqjESUeVj/U187zrAK+GW1Dl3KV71ebNyGTeq7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+meVkULPgwhGknbNX676I4hnJp1e0Fc2x+6KFZGoDQ0=;
	b=f/6TV8nCN2gYtE9h98C/OioOWNppR35VY+3AvzNPc13YD1M/4iRq5o+/vMZYiY009ZwQ
	 sk7c9RzON15kQGlLPom9wbsioP8c11DbsDJmZb8Ajdf0LnoK9E2iIaiOX8P7/8XeZA/g0
	 8FFlfZWg32Z+o13GrScxSn28dOzCxxRhwsvWyzMgFZMBElR69J2iFvGVU7dLku03ljVzl
	 QhYi3BOrunPEl+HS7G0ZbjUyt9P916jyO9XYFqvn6wu03H3KXTiz7rj1wzbGr3U6DPcbT
	 ae9h+xyC1RqqyKh/HsegQPvCgH18oPMmTz1ltLEyCWNfx7iNiKqeFxCfqjuWaZf3fhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPyCdNxj;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B4F606A32E
	for <linux-modules@vger.kernel.org>; Wed, 16 Dec 2026 15:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90B4F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPyCdNxj
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so15826895e9.2
        for <linux-modules@vger.kernel.org>; Wed, 16 Dec 2026 07:31:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435104; x=1798039904; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+meVkULPgwhGknbNX676I4hnJp1e0Fc2x+6KFZGoDQ0=;
        b=zPyCdNxj3ONp3yW5ynpxCw9Z9ntQhMyxZomc1UtDSfvG/byMOGxyu+thzR9E6gzRb5
         6N0NzUNpDxdyhW/tj1iG3FI+z+my4evJJMvrD0OiMev2ckipfdOv5yt7vAjLGE4qRYUX
         Mk18/EwbzzwuVHx9lSRVz8iAGJD4eUURtgOC4O1Eq8XmrLcCi+ThpJk8CEI9gRjxizsZ
         6wNU1/ChwuPjg4i5GEe8irIDgdaXSnbgA3y72zwmSOmDkjflxCGAsfbpahtDMBiuLHb2
         SZoWO4QeyFSehYdZaLTLiNIbf7fVaFsX8ca0X2udlmvS24znztWec4slDG38ZsNYg3Kp
         39WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435104; x=1798039904;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+meVkULPgwhGknbNX676I4hnJp1e0Fc2x+6KFZGoDQ0=;
        b=CKhurcNwhrGpwvObZsevuWZ1S43BzCqrUMfNUkpXprzfr43OCAd9R7bQc37x53mTG5
         ZMWRcvwCwYy5/osQTaS6hugsqAl/4tPGlHOy5NMwpigGl/MatJl80YQwbueGYyhq94ay
         oH7GecEpsYrRWhySU7fKf6R0WiIiHso1PK6RN+X291XjQn3DoKbYPZt14k2tcyXaP1gI
         8iVJMgEX+641RFw8u1bYjLsPy0NiltmfrAoi3ss1UxpJ4Ab1+GgKGmRhODepoE1s62nS
         oS04sW95KDWqD2owqo0b5DvtFpAJ8uoNhx7a7JVARWcliiPVyHdSKm2d+rLHDiG+suol
         NjzA==
X-Forwarded-Encrypted: i=1; AL+hErGsCm0EhDONLHwa83CmLSJkVO5sXWqSJ6Hjnqb6G9MTzy3tYD/ku8az0DFt3bYKMm3GrR9Axio5+0ZlJgCn@vger.kernel.org
X-Gm-Message-State: AB4q+uEusCWShZdLH9jezkkGCK5rmfJlwwDiSQ7bBjuxK/3OK5J5TtEr
	K/MxhL9GcTXjXChRZL7mVkuIa/q56XJy/rChzNJZnoJevDoZ8d/W6I4V
X-Gm-Gg: AZFdTZfSNECiyGYFo+bZXBzeZQvco//pL1PhLhsous3CRFt9hWzPX7Pf5onQlKJUChG
	V4a5bQ9Pty805e6WZHga9H62ZVvBSBb1oYFS5uGQc7TZ6rA+i8ji+BbFSKOmuNvZwV5Ifvl02e1
	WvksxxArKT773a7f2NWbjmI3sAbQwG34uEkRkLlzt0F77EKS/CekgkI4ycdiqhmqCvDGUX2qZTq
	Bl6tN9ESEaGJquDihL5zuGxH5fFZ+B68BnSkp1TNlbEk/1SugR7B25Av8xP0VkmbSCvhFqUm3gS
	b2npZufOQTP6iUaC03XuT1ccQyQ/qENIHreuuXQ/cJ+pqhXG3NRBMq0vinZGQUxFGteh6p1/DpE
	WpQDMiVFC+9gxS6vSZsAtOxNIZ/ROKXe6zGT9/32YjshLWZN99/lzdeexFmQFVFy1bbC0IUxypI
	CZVOxsyv/pPO710AI+d+nz9wAC2Mkrk5y6o463t3Vi75jABTLOxvZUrNbRo+6FxRWid1UhQ62sq
	uc9+mS42h4ASXH2hfCUvbJKyCO803GkRaZas9QFaP39szIHEMu1RcgyF0P47eRB1HagRkpC34le
	pHN8NhpPuMEiaflrSPak1UAtj/mSFOgnjbFrrQab7lkROfjfCq7kzfjr+i7gua64flPM5FzqsDW
	t9y+zi6TEiZ0=
X-Received: by 2002:a05:600c:1d2a:b0:4bd:8bd5:f38a with SMTP id 5b1f17b1804b1-4bd936a263cmr49471655e9.10.1797435103889;
        Wed, 16 Dec 2026 07:31:43 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9281374esm31827235e9.0.2026.12.16.07.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:31:43 -0800 (PST)
Date: Wed, 16 Dec 2026 15:31:42 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Lawrence Lin via B4 Relay <devnull+deduce.gmail.com@kernel.org>,
 deduce@gmail.com, Masami Hiramatsu <mhiramat@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Petr Pavlu <petr.pavlu@suse.com>, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>, Luis Chamberlain <mcgrof@kernel.org>,
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen
 <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, Stanislaw
 Gruszka <stf_xl@wp.pl>, Krzysztof =?UTF-8?B?V2lsY3p5xYRza2k=?=
 <kwilczynski@kernel.org>, Yaxiong Tian <tianyaxiong@kylinos.cn>, Tiezhu
 Yang <yangtiezhu@loongson.cn>, Mitch Hen Chez <mitch9654@gmail.com>,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-kbuild@vger.kernel.org
Subject: Re: [PATCH RFC 0/2] ftrace: Drop weak function entries of modules
 at build time
Message-ID: <20261216153142.043ad2ff@pumpkin>
In-Reply-To: <20261216092130.58e4b857@gandalf.local.home>
References: <20261212-ftrace-mod-weak-buildtime-v1-0-65531f7459df@gmail.com>
	<20261215155952.40471032@gandalf.local.home>
	<20261215222547.2715a8a8@pumpkin>
	<20261216092130.58e4b857@gandalf.local.home>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 16 Dec 2026 09:21:30 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Tue, 15 Dec 2026 22:25:47 +0000
> David Laight <david.laight.linux@gmail.com> wrote:
> 
> > Is it worth putting that code into the module loader?
> > It processes the symbol table, elf sections and relocation information
> > while the module code is still writeable.
> > It could probably use the relocation info from the mcount section to
> > directly patch out the calls as well as determining which symbols
> > (if any) they apply to.  
> 
> You mean on the user space side of the module loader?

I've not looked at which bits do what.
But I thought most of it was in kernel since 2.6?

David

> 
> -- Steve
> 

