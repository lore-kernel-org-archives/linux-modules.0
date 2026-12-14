Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259739;
	b=BKLq7sNyi2u3HQ899OMVR1aDqcOHGfklLJg6bhYk5SRcei5MrSPANGAnHcMJpych9zxY
	 v/ExJGcFpv1dnqy26zjrtcz2CO1bsvwisF+daHhGnL790yf5OZwSZomqeCqm/VJAFahcD
	 ajf0EEtp7kkwNyeQrPZXmHD4DE6vTtlzA5HNuAUjXyrTcYkdW0IUcBYDPVQQUhfes116B
	 itSYHbiBaTZLMuDDuWGkhL+ZUbL+kfkzrBLTUqZ32oPVbYt8Q0hPMJCaVLnWfYEOT6ZSc
	 yBs2E35VBHKQWUzqgqaSOBeuF+VozcHWdImT8fhSIPyeCQ1scdug+XDTaCmoRi+MVnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hBSvrmQ7Ovyk2ej5aeES2agVtD3Vuyqr7LeqUPPx1T4=;
	b=uENSrujkELgxJKqJ/FESey4mgZBkq1zxYWOUoZd+DA+tjTizQYD12FUSyFD4zCnskbFJ
	 ZZRP8y7UTkSXz5H45TiBQu565DGyCtSR37SkhLnsZIFPPJ0AjBfTfOP1+jbA53CHLTNuc
	 OaYN0ZardpPzJqdQpk7/E74bujrx8XPVfQpyRVgOMc4gOm3JinPrjmK4HJ/Uf2Ql791zA
	 J/v6qTwOurOpL3BqOGF1x3djtX2+KB/B0W1YXZB5SbnBj9N2y7EA+SfZpNwedBArBLJMV
	 AshuO0lS8fcbibn5+00DfmuhSx2h6BRG+l/y1HfoysYuisnlHMmb6f01UMioAtuXXeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IcP36PVS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A17606AA00
	for <linux-modules@vger.kernel.org>; Mon, 14 Dec 2026 14:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68A17606AA00
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IcP36PVS
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c39b3be1feso261172e87.0
        for <linux-modules@vger.kernel.org>; Mon, 14 Dec 2026 06:48:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797259738; cv=none;
        d=google.com; s=arc-20260327;
        b=njddbsO60kz1o+f1Wkiq5wa8uXSMtOMe7g25XZcO9VyHEfrsbpGthf9n8NkmPz1jjw
         b/7xAsNZ9GS3EUVy5bPRVQsA2zruKgY0jpH4vbXNMB5ZNjXo2O5wQk0nzFma0kAzRNrH
         54x0CRu0vQg9tTIGUqXg6Ebci5awMQWLAERxENeLg3fyDuYGwI+iUO+gVo8bjExDr3i+
         jA53nxABDRuDaJaOPxa8hFbfH9Cy6H9hAtKW2KR2KBJ+/MpOmNlbQIlPaEGI3PZz1wHm
         SqdIHcJW6148tY9c/5QAHh+14Rz3iaeWjK+n7YzVmcg3oYsq2qvTdcADyyRq5SYbBYJ2
         iQ4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hBSvrmQ7Ovyk2ej5aeES2agVtD3Vuyqr7LeqUPPx1T4=;
        fh=f7HxPZ+dBe7oZ1Y6NEpSvJe3j400fa9+G9QfjjrBQmI=;
        b=GrwRexWzoNRCaxuuR7Z17jV3oKtHNnZubYNFHJRLVemslLG8zoFyLK6wUit78ShH4k
         GDbgy9KKWeBm4pgRuxEZblAL6GltRMdWA/5zyNcDJx+m5Z4ZjKMPv/P9vdoETM9Q5pCV
         4ZoC/FwlomTbC12u17VHTuib//07yXVOnuQphhwxWND55IaAtUtAkjZF4VdbMAn6V0/f
         vGTLL71JXHJHbwSGEbJ0AzeL7ZCyVoWAuq3T0EtUHAK4NyjAQmw7hzrMwuHvJDeyvNCd
         njKZ08Ma1sKpVZ+b4udKjvYDXp2eMr36Es9YapKCWJpDKeLQviFtn+TETmhu+VhaXTL9
         Dqdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259738; x=1797864538; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hBSvrmQ7Ovyk2ej5aeES2agVtD3Vuyqr7LeqUPPx1T4=;
        b=IcP36PVS4SCnh5LbISicCA0W3wNvxvtY2boaMpfr6Pw+C6RZ2IL7dnoO5oRQo+IaU1
         7p8MEvFX4CB7rRE+HawxCjnfw7G+oHWjb4SQWTtIcvU7dT55FLJ479awOoAhgTp1I0Al
         ZuqoCGEoAhSnkIj2m/lVInuL7y//zIZ/1HF2ud5hhVx0r9PgKNHMpfiFEU6XE/N5nRbA
         cOqDzww1587r08HQvRQkvzQW87iW8RVhz5T3Bbq8Ge9oVub6L5N+laBYK+z+A/156Q2H
         lXXQ3/0XVR4aqfvidA5dZYebijR5xvPOr7voGxNNT14BDk57/dVoL+nDi+5Reagpz68r
         Emfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259738; x=1797864538;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hBSvrmQ7Ovyk2ej5aeES2agVtD3Vuyqr7LeqUPPx1T4=;
        b=Kt7pac/9dCeMzXGyThItKfoc7EsG3qiWsnie/kCOiOlybWz9sWaBu3j9RzqjKFAedl
         q140VUm7xZsfoSQ4Zp17MoejhQuEzQNpHWxz7SckeYQm9P0qmwwCW4zP+1H8XXuSG/mg
         0rL50mxv4cmkGmEEEiZq3bDSYdKo+0tF+voKbORSCdlw2/l4yIVQr59Q9GY3ENAgNBd8
         TOPLmo3MyK5atWCk8sEcy5NqrLyxw5oIQKwc+ma5oNvdh2fViPH54B3/dyK5oSeH1+ib
         AOfM6rKHuH558Biac1sXedw8pOp7JuqsJjNZ3ho27KpGhPPnQWeSLKYbzyWqU3cHMR8T
         zFWw==
X-Forwarded-Encrypted: i=1; AL+hErH16d1SPbDgzWhAnf5dh6fXcVVwLTHeJ1KxxkIYAIdAU5KziEInShEMIPBQO0Ef0nwHGIJeGK92xAJmQU6E@vger.kernel.org
X-Gm-Message-State: AB4q+uF8YuKcJgG3q1jmNzNIyVpC/x0UJ0+EyhuxyihGbrRZWVLC9A0D
	pK7usWkbkml6b8B48uKKCvTwBwFwq1rjqhvltdw17xmoMYGwJplV8c+Dp2wmlAdDDypxgBBaYxJ
	TjnNmpviWVRq4n+KO2DCsvyiLgf0mGa0=
X-Gm-Gg: AZFdTZeSbkYOSg1NwpVkvuxBHOUwqsZELukKJFuBlvxuYJT5PY24Q7jGaXxqCiKwxp1
	iDEOBDbYlRveZrKFKZ8CIlSnVKsEJVoyo8PJk5LTRplcZLMtyQwtwJUEwAejqF+PQAH6PlYSOHu
	QHP7AH7wmmZmhV7pjhKq4NtcOCtbLvIxsm3CVjrzIFErMcQhuSDch7QSpTdnEO0ZShPfpiWMcA3
	PvoP0ddZS/IKGzk+ugtdIsR+cAxOH4rpFn+MY4E90jK1INEHNmoD5M254lMIaoyOfsuqkLLAmja
	4x3GN+ki5OGUVIymb9oW+Xcumh58wrObc8RmQEpxECojYvDxH3pvK/XBTaupS5s0oTUqJmhJ/ta
	QsWy+VDY2grstfDmlwO8ECsYDxOJrskRftSLaM6wm3ofjbZc6CQEZZgGCy0Uo6E9sabMBTHjBQA
	0BvCgORJXogkEvNSQX1TTgfJQ1qj9AWmVKsqTqJi1iDg4mcDBkcJeY+jIQvgC+28WeewtgTuPwK
	RlHbndudYtjoCW7SIaGA9c7DL/D2V6vADILHV3Mx46cMtgA+a0Cq1awzSUxh0ScvMTwamMv
X-Received: by 2002:a05:6512:224d:b0:5bf:a48b:7827 with SMTP id
 2adb3069b0e04-5c5125039d8mr2243109e87.2.1797259737427; Mon, 14 Dec 2026
 06:48:57 -0800 (PST)
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112121512.1670347-1-gprocida@google.com> <20261112121512.1670347-5-gprocida@google.com>
In-Reply-To: <20261112121512.1670347-5-gprocida@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 15:48:45 +0100
X-Gm-Features: Aa3M54qmm4E3hQDJ29Epca2K031ghhBu_sclc4_p2_Kd6eOpobLM7G8Dci7CXf8
Message-ID: <CANiq72kcLWzS6N2wQ0ahe6guBDTdR9tw-9zvefieLfvy+N1QPA@mail.gmail.com>
Subject: Re: [PATCH v5 4/4] scripts/sbom: update rust export macro in nm
 parser test
To: Giuliano Procida <gprocida@google.com>, Luis Augenstein <luis.augenstein@tngtech.com>, 
	Maximilian Huber <maximilian.huber@tngtech.com>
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
> Update the sample `rust/Makefile` export generation command in `test_nm`
> to match the conversion from `EXPORT_SYMBOL_RUST_GPL(%s);` to
> `EXPORT_SYMBOL_GPL(%s)`.
>
> Signed-off-by: Giuliano Procida <gprocida@google.com>

This seems obvious, but nevertheless it should Cc the SBOM team, so
doing so here.

Cheers,
Miguel
