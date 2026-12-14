Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797268860;
	b=AocS48YIaEcXRNLWF8AAffYoZUDmpY1j9rxBizcTRfx95Qq2M5rTR3enTxcfKXxxuKGJ
	 6fKfpE82LAyITrykQXGqK3yDOK4yEQfQ5eMJygxBHCVSW5n7SP1DJ110i5nTJDfoFowvB
	 ksZMM9fAyPtcdWbBFOj9kLyX2f+hfouyq0xOyRZ9UEJo8lAeUllcipX7xPTha+qt4Fg4b
	 j8H3ZShGBWam8pM/VjlMLvFxQVy1vXnXN3HlFKnyLgAEnAvIs3vQQcFP0xpuqxluwrWy8
	 5ELhHM9qyONMRD9Q8nKfazuxluAcSphXL6Zi8ZDbae+vEX1Mm9RvRjy/AC38Yq6g1XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rfq7Zq35pC+HYkCm9bna8TquUuu/7LTD6T71iZ6wS54=;
	b=2U2yA+iagbneKIMGj6mn8QORHRmFm9cVdnQt98ro892m/ldmK/7Fz9IeVrh0nlpcGsdv
	 1XQc9IPxEXp3qOapTjKNOgbyXj96fmY70ChtX3UcbS7XUOL9Bggf2mj+63kXiRn9cDv9D
	 5E065XlCoYXBJkymauQ2mwcv2XM2y261ggptiLmslsYdTYhUE3LvdlDFkS9UIgkKhT4WP
	 idXnbSBYTkZ+Q3gQqaAn9VpSLl51ReaFoCHYZEE5nOipfOjTaqd3ULbxZ7ZhEvmhpxv6X
	 H4tuuKNn13B33Nc8aA9qou8LBvUaKCffE6iE0321KZXTYA9850bcPBeSnQ49NJhajsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x9LJy5xk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A333606A31D
	for <linux-modules@vger.kernel.org>; Mon, 14 Dec 2026 17:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A333606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x9LJy5xk
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b02bf2d335so3020801fa.0
        for <linux-modules@vger.kernel.org>; Mon, 14 Dec 2026 09:20:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797268858; cv=none;
        d=google.com; s=arc-20260327;
        b=b0n+4zMQJeJs6g13dUszekcXh9YG7XdqIZmgr+Z5540R4rN0mnQO/5QxstRvje93ZZ
         Q6r99bz7woVLSAbksL6IOyIuCxu2iGFIp/jeqDPakumFsUNcwzQop4K5VYEt2G1T6u7d
         D0A8tVe0hmL7EkuJHHuhaQgLwDrPqRkYBWdL8uQLZzEP7Y8kA5evP8he1woWWGCFF2Ir
         SLz8gwHrTHEov9CuxIwQz0EH5AOX53O68DtjD+xLhypBgzcmVRO6SVqbG4v5HnVRanPP
         rLg/Y+FV+152StdezkeA5rqxvc1u8EB/l2sv4g+dORDfMyxBrnFzoM1xod5uWk2SPkIR
         H18g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rfq7Zq35pC+HYkCm9bna8TquUuu/7LTD6T71iZ6wS54=;
        fh=PGI0iYI6BcswQrnePPkba/Ma3zJDL3YBJVxMLYDaBtw=;
        b=JDagE6Gj0nECRQqsk9DqK6a7R9+iN7wYiDLTjoa/ahoA3BzREB1e+gCBXaPwYxy9Bf
         sjnugJ9hJzWlg+CnZsLCbWyFeOBEatbUEbyyC6QAnbAugAd6t60qdc2Zn79H5p9ThODy
         /DFTMJuUAebGk80B7KII+/V5tujg6bOuY3G98JxhP8CeGNmsdBR+kPdTFeV40/KScyW+
         zzsjDDYsHhx4B+9FuyQHQ//gLPPle7i9rSGLB3PY8Qdh0rxspDkmzWXvt8tHu+VQF7+Q
         wLcokwuRKeoddDdDeovJ0MpD5NBbiY87GtnXMTSeV2wrUl93Gz2ec3V0PWRv/kRVBW5D
         2BgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797268858; x=1797873658; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rfq7Zq35pC+HYkCm9bna8TquUuu/7LTD6T71iZ6wS54=;
        b=x9LJy5xkyDYnxptEaEi6erLdSfQsrYg21b/QGWSAm2pwKat1MSq+ZZizPDk9FrQq0L
         Ukw1rQowSonAn2RS9VAKRim5CClmX/MUAM/2iTP5LoX+QBebBJGB026s8+TosQTv6SgQ
         lGm8K/0UMkxm5mE+VfsD564CNhMo4T4RACko+P9RRuWZkBvD2hwg3FFw6r5LP3ZScJsD
         AKmrqoYEICfapAl6hc6HmIRSmUcVp+WVFTtq7UdUEpoP/7ltFtDQYAO9o/20jtbs+L7J
         gp+9tTBUpccgCLsk6zYKIhqGx1Gs8XO2t62gBAtYX5Pt3MgFsNUMfN0wSZ3gzh8Ag5t1
         Bf0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268858; x=1797873658;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rfq7Zq35pC+HYkCm9bna8TquUuu/7LTD6T71iZ6wS54=;
        b=qg6aRWYQTfLTwUl1JEbCTFA+lTUXUp4Q/S0+abGIIPu3mJhs0f6kLTH4rxBgbLVmUy
         r1qN+OA7bEjnx2aInq91ibacA6JNKOl8hvmoJYyrFlEFg5B+jy165F1zC0HNtCXXH1NK
         Ou5StSyZhqJln86vR9PNtioMMcnvRhxZGHhMhJOsnZg88ZO33T900+ZFI1dB5fXTkkmo
         d/m7K4Vnq8SmCZn7JnSlqOcEZLL1M5Do8CYD6eBsHMHr0RtIj0e0DW02XnPmZjwwpwNx
         yFU3qDdE35OImBUzCQVuclHEMGxmiXM5QCzYvbCoU027jXKNS3ouK4tMacHUoR8d8zyc
         Jo5A==
X-Forwarded-Encrypted: i=1; AL+hErF0NIqCsr5TmOfRUhSI29p1ByHDZLAq8tcSkaIJj6tdniEC6YpxfJkCtNZqGfq6jQsiN+gAfz+3niAWEABl@vger.kernel.org
X-Gm-Message-State: AB4q+uFe1Q2w+o6vQadZADARO42Xh0N1Tulen/tY5IXwPJlYPA2EzpqE
	SswFLXatXGRskSe/BH2by3rCIEAlB2KNDsS51hzeXzSuJDfqRwzfR7VdUykELS+P1iS+nVE8idy
	bqS3iU0n0eU5GHZ8IsCInqxO8pPHiloY=
X-Gm-Gg: AZFdTZcpQBCJ+qk84ykMt/l5vVcnpR6q73M5NLiklvoyyXYmplCK0lTN2KiIuunH70s
	/A519YLjQqYA6lCEOgy+1NxkrbG25iHC21lOjOVZi1yM+uiydYF8Nlzcqi6IKiCPkokYpLZWeFs
	jpj1LNSKONAaS7kLIOr0KL1r+Hu2Cv8B7G6Gp0YGo0w5A4WLgeWNU5NKLqxBOhstoSPJ0Toz8LZ
	+h2lRVz1+pQ3/VflfpqvuMVkX8ogbHFgD8eO96qJMv2P9w/6ZaKuAgCPFtuOzOg/JFpRH6rROQZ
	CA9mVUKCp3EqQaO8Li3sTZru40SK0v+zQCXLgVQjNCTTdP/oDOyDe1V0o5bB48o23Pjo5nz/PvQ
	EG02AAfdPDXINqCH0l0nNP5FpXnL/Mea3YGB5f0DnCC/8jqMfnUqGR2YKlnzG1Yg3xgqM/7xCSA
	iM+5ZVrTJxuLAqLrM06ZyKI8jWzaPLgrXQxviRXnvV2/lzp6AmM/pBE21xgTfHsz6ENWJhxxf/5
	Y/UGx+PMOVjgSptlxepDmrrMagEFePj9HfHe93x0T0vJC3PTlcLl7jYZVE2l18EdPmomqg=
X-Received: by 2002:ac2:4f04:0:b0:5c3:3a8b:9e9 with SMTP id
 2adb3069b0e04-5c512781b4bmr2261577e87.4.1797268857534; Mon, 14 Dec 2026
 09:20:57 -0800 (PST)
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112121512.1670347-1-gprocida@google.com> <20261112121512.1670347-4-gprocida@google.com>
 <CANiq72m3X0j+tu8rX7fDhcPYHA+9e3jyvHeyj801Hf5m43KeUA@mail.gmail.com> <axCZ2ANJN5rUWkHN@jpoimboe>
In-Reply-To: <axCZ2ANJN5rUWkHN@jpoimboe>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 18:20:45 +0100
X-Gm-Features: Aa3M54qpBeE3k-i3rAqLTUqpnl4F4Ibzp_PtnWfobKtCVRx8PcDJ3ojHDY3KtZs
Message-ID: <CANiq72k-yUcO+0Ga1Gyr8o5XF4WbgiTR2ag7aiBNUSrF9thAGA@mail.gmail.com>
Subject: Re: [PATCH v5 3/4] gpu: nova-core: convert nova_core_exports.c to assembly
To: Josh Poimboeuf <jpoimboe@kernel.org>
Cc: Giuliano Procida <gprocida@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Miguel Ojeda <ojeda@kernel.org>, rust-for-linux@vger.kernel.org, 
	Alice Ryhl <aliceryhl@google.com>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-modules@vger.kernel.org, Luis Chamberlain <mcgrof@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:43=E2=80=AFPM Josh Poimboeuf <jpoimboe@kernel.org=
> wrote:
>
> Definitely a bug, presumably the below fixes it?  Feel free to take this
> patch if it's exposed by one of yours, otherwise let me know.

Yes, that is the same change my LLM suggested, which does fix it for
me, thanks! I think it would be nice to carry it with Giuliano's
series, yeah.

Having said that, it also pointed out that `elf_create_rela_section()`
also uses `.symtab` unconditionally:

    rsec->sh.sh_link =3D find_section_by_name(elf, ".symtab")->idx;

e.g. `objtool klp checksum` on that empty object crashes for me.

Cheers,
Miguel
