Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796485552;
	b=o/Jpjph+g4x9ccaqr51iY5ulWI0Suym75yjSq04/cSoTogQ5o4GEiX8p6+uJl26VxmE4
	 qa1RfS5HlmLaTiFPaj0ruTemT37e73AXhFST1EoUTvJyfoHJE9t7PYA5b6+TBtCC97/Fj
	 DgQktlQpaMOo7nNkVzxLnzIzEMVNoKpfevI2pGw80EV1P7iUO5d4wVjsLwE67UQ52bewg
	 sEHDd7OEObC5WBUNDImSlJX4K8+8pDjCdU8DOpmg+Wp6T3YDVR7oHyEoguRq59JnNFiGf
	 R18nw0zbeF4Q/gzg/MQBazCbWi5u75lqhgP/KHzKmD6yJg5EL/hdosxnRL15L6GJC/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8AdpZBjrTMGFXKffZuXODDxI1NZq6D9jxbHf8I3K8kw=;
	b=21TSXuFhClhC8ZAPdLT84d0CYw8c8bfuKGArAeUwv23TC49rdc4VeHL3aiy+/vMVCsMJ
	 zL8Tq729to/1XZEpK6f4KyA4j3eg8A74FE2bwln+3S1Q3DHAHAFt262XCL4OTb9A+IzM+
	 6g1lBuQ/2+Qe6LDspndO9J0dddFPp3czj6pAt52CxBBbb7xsv8+KA/IGSYPuovKkXyMcH
	 lAZWwBGPU3H+NPjlIXz7FjHt/rO45luDY3h/P2oAhndad9KbiAuB1crdLPukWCK2s4h9f
	 Uw479F3RElZCLQGftmNjfWXk4nglpT+uMq2LQ+YPL3l96NV5li/d4dcMoCKEqQB/Bhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFjPCmpN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B2F606A32F
	for <linux-modules@vger.kernel.org>; Sat,  5 Dec 2026 15:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70B2F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFjPCmpN
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c39701f12bso727e87.2
        for <linux-modules@vger.kernel.org>; Sat, 05 Dec 2026 07:45:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796485551; cv=none;
        d=google.com; s=arc-20260327;
        b=YWyP668hAjF2RxjZfDn9MEnc3Mmq0PT/08eChmdW1ovtMWM+9JGZZVNvwfOwWdTGhR
         cLFrnwb0F6OGSZSxYdDtw3egalpIV8lx+fgib2NxVHLMMaSzfgaElsSTA0nEdW/oUySd
         kcy286dagRed+NhBNU3219IhjA+jZYeeOdRfX3IHKsXs+Z4m+aj8/WjuJ/QPZupYtBzD
         o6zci8vGhcYW6ZI4zgOcpcsY6+LNa07dr2oKoFprZ9mR0EFzBaKtXyZx1afzewXrZdrU
         DUTsmICm5JCJD7Ak0mriUI6ee7KIPH6ZJkHOahpDCEo+uPDea6trSkpW0OEzutNx6y4f
         abDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8AdpZBjrTMGFXKffZuXODDxI1NZq6D9jxbHf8I3K8kw=;
        fh=xJXNQSJCyoKWAhnIZzl1DkXDr8dzgxHAGxqf7XbSPlU=;
        b=DzKYq+em/ZSenfkT7ZA5veMAVJ53aAMH4ScrXVgI6yw+R7NMol0UbHmCtd+KJ6dxPs
         StTbMEZnnkX155XpZldznHgVHD/cToUXKR6sySFjvaTG6vTEVSK+Cv2jY7AnDufEhkOi
         e5BshHV646l5VdH6Fwq30rYrhCZuNDoNPW3ft1+Bv8EpJ0dCn25+BJTmwWz5XJlpCk1k
         u6yI1AUotza4aKElwF5TblAlbgXpMx2+qTujdf0ExkB47LJu/aD5065lS/SDuCbuITq8
         aYks3eY7GXjzGc8rSRSFBVVN8zMh7At4y6H1sXALCfrGYZ9d+xmv6Jpul/m4VcIETcFS
         3SHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796485551; x=1797090351; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8AdpZBjrTMGFXKffZuXODDxI1NZq6D9jxbHf8I3K8kw=;
        b=hFjPCmpNn2sqaPfCdrSDOSvCmzXi43sUOCSUNML6MiF2RPS/VYbTz8xzIPJ9vYEYrc
         XTBQyTWGR47K2GF/rqC1gEJ0eQtggMpLD0910G1T6ayN3VrVaw31S4viehRJo2zINfMf
         x/OMljFb1i1Oi3upZB1Sc2D4NAKYfAtMVbhcWsweDxeHHbLyeErr/LuWOYkiVaM7Bavf
         PBM+IXLxckth1d/eMZHPoU7bytv13ehPoKpVIQUQN0dt+DdP6EJrQwBvkHvHbeXEKz/W
         dItVLmzvjwLupWzkDR7Xx1KfoESU/O6EiId3ruhjLvSKZnCGX8OBuzuUCSGyJ2YLnMpy
         5QjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796485551; x=1797090351;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8AdpZBjrTMGFXKffZuXODDxI1NZq6D9jxbHf8I3K8kw=;
        b=WAqNieSTO28U06UsC3ffHILVNxi8aTbSnIB5AB593tb+nGHy1wiuLcRD7RetCg6IJE
         KxKL9iivwz2XhcWaEG5w1cTKW9atKHSofyZikQurXYDdx6J4aeUWpr2BFuR28d2C3cGw
         tQ4zaElWHZi/uICcrwJTyrEEHnxwrSE1Tm7fddOma+Rt/TJAb4RaZUW8ra6BMkj0aWH2
         yAqG1wnjScnsWjMsMUwFrTLOkJ9ygJKMNhoz4LUV+jLvMKq5eRJd+KkbIAjSqIIyKkMK
         w1DA2/aTMi57j6DcJ19Wv6kSFtb3v/YTVVhpL3m7uu6F2vUvoKSmS4TYFkiRhieCWJ2b
         78gQ==
X-Forwarded-Encrypted: i=1; AL+hErH9KHz7SNT1ZdiNk/hHql23MGgB5p9dJjnaObdD7ptBkvwNzcsWdUmRX8f+A5EkbcSLdSU3XZFZH/VRPMBN@vger.kernel.org
X-Gm-Message-State: AB4q+uHXrTLEqYIY8glS8JigvgY8hBgxqFvRPfb6Nf6Y47vGJK9ru2Ee
	FG6wXOLCPVFpBKoC6wVYH6Vlhj5/oINJ+ivtOAjzn6XSsSpKlnHH45CPuJlO7ESl6dvG92JDMuj
	ieaUTypx02Ga2iHUdPhq/MvhfhPiroN4=
X-Gm-Gg: AZFdTZdBUlBisqnZ8SrTsdt1pVOw2HkKTFrZUunas6Ae4TamDouEL8leSiqCP/nfZqB
	un6h8YXN3V1rcQ2bO7sFGAMTZJeCyNUFdGpURtuybasUwXl1CbCw300aWnNrxFVheAVtyPUnJ3d
	3RFssGlhyQUKvmgZaWIUY7odnryJjJ5PAlan1ACh2oTg79xjpHUFRBj+TtBMF+m/LyfVUb+CYy9
	RWtsixC5UUyNrIojO4ibaaew/eQfgeegOsAz7fkzJexL3scxHcymDUO24xWpvi6GccZCA9R4/Ce
	KmX7fS/tFnf1PJOu1m5UaIm4a3ui62h9Hh5U34j//FmLWnIkn9IoCNus+SsLvWVa8er6Ii4MLFt
	4BN7/r5t7YG6wXcXKMc1nA16Pu/fm8wWNQ+E0jtI2+euTZ2OniZLKCzlOS+DZ4SLLm8ytvo4E7z
	qC3T5RVZ8K8Mdjrm++Ef2rEtVZxaZeA81zAU08tY4AllPfk1XXwtPNcZR8gPDPr29nC3wa3KOhA
	osUbBH0Zx45CuS/hTdHyrrFhnLkDzo1AF4u1H8WiuidJ/R2n8/Km1aFi7gChLrlTkaYDg==
X-Received: by 2002:a05:6512:308e:b0:5bf:d00a:b6c0 with SMTP id
 2adb3069b0e04-5c38bad17d0mr866828e87.3.1796485550366; Sat, 05 Dec 2026
 07:45:50 -0800 (PST)
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106164521.116168-1-atomlin@atomlin.com> <4jn4wweentbrpxjcac62gubxhsk6pirtxhf5g47oiqo52osejz@mxaj2w5ib2ga>
 <CANiq72k_fYQXEHT_dtTYz4P6ooA=6DTSbdqqrOeQQBeqA-tZvg@mail.gmail.com>
In-Reply-To: <CANiq72k_fYQXEHT_dtTYz4P6ooA=6DTSbdqqrOeQQBeqA-tZvg@mail.gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sat, 5 Dec 2026 16:45:38 +0100
X-Gm-Features: Aa3M54pEHC2FeBraTh6G7vGppE3Qn2R3e9f7jbY2IlEJr7I9Gzs2FRfSiB2JE5k
Message-ID: <CANiq72mBXcRsO7eS8XugniQxH9cZcMDGD2iMFXgh81t5ErrABg@mail.gmail.com>
Subject: Re: [PATCH v14 0/3] module: Extend module_blacklist parameter to
 built-in modules
To: Aaron Tomlin <atomlin@atomlin.com>
Cc: jpoimboe@kernel.org, arnd@arndb.de, mcgrof@kernel.org, petr.pavlu@suse.com, 
	da.gomez@kernel.org, samitolvanen@google.com, peterz@infradead.org, 
	ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net, 
	akpm@linux-foundation.org, gregkh@linuxfoundation.org, mhiramat@kernel.org, 
	neelx@suse.com, da.anzani@gmail.com, sean@ashe.io, chjohnst@mail.com, 
	mproche@mail.com, nick.lane@mail.com, linux-arch@vger.kernel.org, 
	linux-modules@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 4:42=E2=80=AFPM Miguel Ojeda
<miguel.ojeda.sandonis@gmail.com> wrote:
>
> Thanks!

I just got a few email bounces -- is the Cc up to date? By the way, if
you send a new version, please also take the chance to send it to all
the people mentioned in the "RUST" list.

Cheers,
Miguel
