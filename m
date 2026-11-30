Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796058651;
	b=REQG0spXhyzWNEmjc5+LxNa20qTixDH/mtXVFfY3PG6xtn2N/eWEQLKhtzc1Pvl/LXSx
	 FmGwfWF6tHd17MMuGVboRT9DGxt46IjVMvftgkVhvaT931hJBaBfUEds0qkIPdI3nPamc
	 3ztqSmfR1Txy2NbKl5Wi34yEMfFFbmepAg5FBcffeGmhW6ES9Wa+eXeljR6ObiOss92dm
	 vR0FOBYMtnS+XGJGuRSx5rFCTa0LqXYA06BvTTNFUyH1e33tqNwKHoOPz/zE4phr/ef76
	 nMnRTN8lIQMjX6iNyvbhRHElMl0dL7rPxb48oTf1Vj0OFiuy0cuQgyhTFY2f2r3L65g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ib9Cz76xpwXsSJtDuf7+zFaCbQty4vaj54h9RIpez4A=;
	b=YdLKakpurbkOMc/kmkcUoMncdIE3pBK4VYgK9ZRJ2VKoQIAK6yeGF2JoIRAwNsWNdGqV
	 3iRtoaVK38jURFTMAxNkPppXvBG6UZq73MTm3PZjuz/rxfG06JG4Te1loD3mNjA2hnCuD
	 er5HgFkmV3G0Yl1WaKp06KNHPYiz3PP3dSjoyk8fP9Nv9+4W/02q/D0VCS4iNCzHIvkrq
	 E4NW1W/3UzMIylUWlC1P6ZF4c2ArW6ZvNVfg7KqBhL1hXay7wiXPuT/Z4eJhj39E8cUc2
	 0TCQHTEoP7zdjBhmapL7biWbtwpMzYsW1BeNRs07PMlvSJBHc7Md6hTsmsAeOykEEPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uks7g9Fa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7655D606A31C
	for <linux-modules@vger.kernel.org>; Mon, 30 Nov 2026 17:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7655D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uks7g9Fa
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5be4716d76fso1079261e87.2
        for <linux-modules@vger.kernel.org>; Mon, 30 Nov 2026 09:10:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796058650; cv=none;
        d=google.com; s=arc-20260327;
        b=ArDVGElmZW3gW0csFhE4JW25ux7wB42qvMu5zrbTASo0C1VebPaaGRrfyigcJB/vGr
         z1Y8OHFQ2T+hh1zlDYl9/GWJITza0O+pknb7DNAkRwQujALjx8gPZRjYJTVhzWqbmyTB
         ycPt/MmH23EqxuB3ylc1gHxooST4YabUokgu/xsGLARjB52aS6NARPvC/0L++jAJ7QFU
         qM77h6PRCp9qyGKWeJVF4ucRjP6RbogIzu/Au/7/pntimIm0DbcvLl8twLjQ6DVf7ACl
         XNA7CYVN1i4r10Z7SynsFNGGEtsai204/PiNXsdyP9ERixQJmTRNNyDzv3TwmEscVR8G
         m1MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ib9Cz76xpwXsSJtDuf7+zFaCbQty4vaj54h9RIpez4A=;
        fh=PhGu/gZ1Pw3hj+PpSZjlMQAdnr+N0/WL1FScD9LtmHc=;
        b=VdjSpylkEjL58Az5CgHN9vhxpeTB3w1A7pr1QFxjKX/W4IVvReNmC2I9WbwnIaCuxJ
         CDaCS97vu+SPAjDjrZJtXVBbZQ0GDX9UwReOIsS2zdL8g8wO4jm1JE8mH/i2Gl3LniMP
         jkxmXiR6WD7X4hQwMQ8ccECiqr8u23pc61TaxH09z3zak3FX7ZxKqK3JYagVy8hXpw+O
         hMqLEBwujSiO5M65b2TwOwCtOHabkriGry3Jq/t+yw9RNqZLryWJvmx7Q6Dt/AW2gH/K
         aA2BscK+y6P14oR4XOUIfLfRm9WRBUmN7jlMUG7lipneq4su5s7+AjmAMRC9xgUtpV7b
         zqOg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058650; x=1796663450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ib9Cz76xpwXsSJtDuf7+zFaCbQty4vaj54h9RIpez4A=;
        b=Uks7g9FaT6OSrb5PAr5iFTFJZk0M8VGJHxamTC4cTunhJYDfKwgayayXL76HKdguXA
         pK4q+JEuxfsejdPsm2AkSH3/hxh/8F+kMdeIBOVIq4rXAFsyWfqOjfTTQUYvp3aVWE46
         VJWpisa1HzQVaGk+plrOYnFCZierdNNbrC1x8pHF8WgUE72c2c7TDMt/snECFUcmaPvI
         jig5n2dH25Wy1NTCbJ/C/e0Ic9KSIKgZuAfAgmpJfDC/xoBI6tlfNfdq2j9uxTsLdT5o
         Je9/61mGeysZKMLzuZlpwX9ZVfEe30wbIqgEP++FfqhGzdS+J+yPS8T7AfZzztRNreCz
         hl1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058650; x=1796663450;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ib9Cz76xpwXsSJtDuf7+zFaCbQty4vaj54h9RIpez4A=;
        b=yecQIFa0hBlCElr7OaI85K8fZn1MaOJh8n9JvbvHSSzseKtaue28It0t4TvKoA/1ig
         rFI+Enkl44WqzcsmxT72fsYg6W/8J/rnCzTDIZE55/MNp1BLNVmfGMkBHoM30oY5C5uz
         LdRhzmox6ahrEn1Enu7s9xMp2UERJwHllG0KwlDB8WiYaqzPXz5uqiJlD9c+6dbSHLcP
         h/3mQqI1tQx0o0II+HlUHGm/BUhF9GMyD8nfRJuAvJ1aDTPEtj7P737AWw+TXzcUIwMs
         firPwZB9n9Ur/3ORaefmKJByebRoW2DKC++VPOFu9j+EcMgDfBQAHoMao4kcom6Ya1yz
         yolA==
X-Forwarded-Encrypted: i=1; AL+hErEIQRnDOfBkhuSpsCaJVwh6ftM5H9bqhywOWZvxTCgM4pGJhILoQPMFgQpsqiiuvL0ROhyz9Mq2d9hKfhXR@vger.kernel.org
X-Gm-Message-State: APuU4Z/yDmjXh6VqM/D/q+hfM0kZi2WkRlKHFIV6PA5uA+/750gZuK6S
	VyN9ksLC5F3afXocuNNBrkf1qf+6SbBVWAD4eVnpT5Crbaqt6ZEI9mknfwdZ0VY68y2LIvxKPx8
	5FmoihwqAfFTftqB+Si7EyP3qPtWMVsE=
X-Gm-Gg: AZFdTZduHD1U/x3OYNYZqbEY/JhTRy50WkjMa7vCncYmsbCoL3BfzOlX/J7qU1Of054
	hkTSiXhkdpFxRoNlMsNUIgDf7/bwtIkjHWWrP9932TEJkfL8x2QJ3B4paYeJIasSCJGke1x/1js
	wggvB6MJLaYugPPIJG4kpssq3T4/ClGQlB9o6JJweiq/od0zBfpokiKiIMHZlm4HO89WZmcw0tL
	w894WEufh+xFitJijTnDX2I7GMKJvGi2K3/aigN1ICFQu97dBxlr1JMj3fnb9Cxm2S5J3KLqD9a
	0bXNqiARGiWD4GJfSU2Hl9luLxNWIxfXhd9WJPGdIzN1SudbSbSscE6zxQPimye+TqzIUI/Xxx+
	bx+WDM1OmJ+ic7AC9t+PqNwOAIDb2DNDapyqBd6HDYc6Q7nR+w9J38fzcsH5/L2v9nP3FMSSUbu
	NAKaJ9F+sSn1EI7rtdcG2ivn+iOU2DngT+PCoYzObiUeCiT93PEfP16OMnTESLO5PxcnTNWFzdH
	BNgxyJ39m5oOf1TLGlTsJxS1VRyPpFGzq41QLV0iUgqLIEeni6i8xyD8AGJ79d/0AEvH3hj
X-Received: by 2002:a05:6512:1394:b0:5c0:da9:407b with SMTP id
 2adb3069b0e04-5c1bc8722ffmr12456636e87.5.1796058649673; Mon, 30 Nov 2026
 09:10:49 -0800 (PST)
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
In-Reply-To: <20261112121512.1670347-4-gprocida@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 30 Nov 2026 18:10:37 +0100
X-Gm-Features: Aa3M54qHQq6HyEPFTV8b7jLcKEuDy0VL9UzOUOX7s_j8Fk3JEjleig9gLy6mn8s
Message-ID: <CANiq72m3X0j+tu8rX7fDhcPYHA+9e3jyvHeyj801Hf5m43KeUA@mail.gmail.com>
Subject: Re: [PATCH v5 3/4] gpu: nova-core: convert nova_core_exports.c to assembly
To: Giuliano Procida <gprocida@google.com>, Josh Poimboeuf <jpoimboe@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, rust-for-linux@vger.kernel.org, 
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

On Thu, Nov 12, 2026 at 1:15=E2=80=AFPM Giuliano Procida <gprocida@google.c=
om> wrote:
>
> Convert `nova_core_exports.c` to `nova_core_exports.S`, emit
> `EXPORT_SYMBOL_GPL(sym)` directly in `exports_nova_core_generated.h`

With GCC, `X86_KERNEL_IBT=3Dn` and `NOVA_CORE` without `DRM_NOVA`, I see:

    drivers/gpu/nova-core/nova_core_exports.o: error: objtool: no .symtab

The export list is empty in that case, GNU as does not write a symbol
table for an empty file, and objtool rejects such an object since
commit 4ed9d82bf5b2 ("objtool: Speed up SHT_GROUP reindexing") -- any
empty `.S` would.

Cc'ing Josh and Peter: is that intended? `read_symbols()` still has a
comment saying that a missing symbol table is possible for an empty
`.o`.

Cheers,
Miguel
