Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259877;
	b=xnaQDVZ4DqkC8qiUyJuePFhQ9uodQzNacfWfAvBCHddB4135F5IHsxW+DGOtubJLW4X2
	 /NrPQEviiddUmARspXd45uScAhlID4kpfLY7YrgwlrjhVOTvHDelVhx+pZGWuN4WMBQju
	 TJavmDEOwxZb8mOeuv0ScOUuOZERtRipODnIWjKNxnBvemdhqsPR7HdemU+dywthb9v33
	 CweRK8cbjZIgzA2yOa4z84UM4TlzCGCCFWVW8ujWK8nkz0BHjNNPqc9H77RuLHnGJah1B
	 pXUMJehVd9SjD8hku6GqCqzSaciO6okNVB8drTpAzacJlyKhpANjT5iB+H3znRZ5uEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ZnCNeBzqyvQpKUaFh/5TUYCsqYS2mcLFY9A4xKbMD38=;
	b=icntp2taGwiPZXpbiR62CmBeWw/8BXlMPejesAGbFpg2LY2lSser1JTgF1vXJaNUQ1Ix
	 6mT2PJdxkiykYXfMT0UQPX9RkGTpLKqlcjrM37NH9Tyg89mP4nJFS6wAQMqwaQ9MeaPd2
	 O16bPkk1Qc8RFKajeYo7htoBjCAVhcyqDfcNbUyLT/nXUHACCvzDZBLMc3/VAQvtYBcdN
	 JSOHpdl/ewVmSHk+1hkHAmU7PhT4Tx1S6aU4ZviBh6vyO4Zf4UdESAFtOdo+yge9PcUU0
	 RAICLvO8Wie93LfHLLTT1x6Npv7TFs6PIobwl9j2Jy7XA7VCb029T7EAtcqKpnJ2OqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O8OuU/tL";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A926606AB73
	for <linux-modules@vger.kernel.org>; Mon, 14 Dec 2026 14:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A926606AB73
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O8OuU/tL
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c50f9f5082so116944e87.0
        for <linux-modules@vger.kernel.org>; Mon, 14 Dec 2026 06:51:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797259876; cv=none;
        d=google.com; s=arc-20260327;
        b=Wi+RmDIs1s9UgZV/80HgRD/NjnHnx4h4hDyWzq+g4V7HnHPSj1k5atPpZ5z1sEsZx8
         vkYDYVESTYE7VzGD1iKe1bvSxYanOms1hD0no5b89B/NanxFUkVlXzSzO+YGCpOfNzuU
         Mc+xSFkTKkat6h3x5r4rbupDZok1VCnsM/Sc/SsGsdzIsG8g4L4OlrAVRYeXqH2kaR2R
         Z49k6EkuOhr+PEYbCXjL3xia2qplqYG+9m380bx6GctfF+i6UTfdYxaZqBSjf4COyvyD
         7J2V7IsiswU6dAfqC4X0NOX/58OXzLkY+PR0IsJpnIzqV87n4nEwHDYxp0+hQ4K1sUw/
         hDZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ZnCNeBzqyvQpKUaFh/5TUYCsqYS2mcLFY9A4xKbMD38=;
        fh=D9e8rZN/EZHijCXfDMgPd/Gf1+h11w5VT7YmkG5UKA0=;
        b=WS+wca5E5CIKdkM+q/116ffMNtG5hCHRpB/l0MahQ0G9K5pVja0f3dQY6CyLLfLrKS
         sIk4jrT2JnjByLOf2EUTZNPeGUI5QYOnrDWYzmWPZuPHJ57c9Akm8Wp0cDIyp3MdbcsB
         5IIwMaQWSPpePYaBynn4fIavsqBkMup34jbdEppWgGU3+2x37N4dACLXMqI09ao8xXBm
         0/xR+Zn2rUB7c2teezu3Q+C4eOXhNjKQCsQk8wN58oOs3wiRSOm0Us9nrUCFxFqKPLji
         S8gAWVapoW/JoHkW++wmJOk2aK8UDjr5rw+FKemCIgPIYG/sjjW7tfb2Lm3fZBhrONsE
         Syyw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259876; x=1797864676; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZnCNeBzqyvQpKUaFh/5TUYCsqYS2mcLFY9A4xKbMD38=;
        b=O8OuU/tLgFT8jzMhgrtl2W+oNXuwLnV6/P6qgg55Iu2cxXH8lprNj4wXb8d2WDZUIO
         0dx/5te6qZXddafA954/oZ6eAujmLLBeFdeUFPkRMvIy3NvwWSOo6cLiwz3BiyUJypzo
         Bd+u9CyznY9wHFobtMtCuEn4l3sI1lrCxomo23k61E/SfkIhf6HhaMIP3GJzg/10n8Xc
         aatZl48FsVs9Mn26t2qGKyjIRofWtSBQZUEpYdSBnMoJhcBpulKb3ch0IiHby1GLfgyT
         XiM8yuZrBc3u+f829UeUTzGxre7s0R/NSeAn4znLbH5pDUEwSJxcfMNXqGOfTI6QgIN5
         nj5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259876; x=1797864676;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZnCNeBzqyvQpKUaFh/5TUYCsqYS2mcLFY9A4xKbMD38=;
        b=arIVhi2zeIWrafuzpxBxi2I7oYN0bxpGOBKUbqX50iQ9m2VEZ7pWT1wHKYT8UHmpyz
         kch3yDLyAYmRcQ+sr9KGruWsr8kTmvgkAwP20VN76qrH4+qvMznNAXEyYMH1h06PYqrI
         xM2k4y6linJHVQ920dOT+giPH/VW8tDyp9KsMpFoU4HDeKxa2NP1ljjio5vIPvFgpVNc
         nsvWcqcL1zSWbAwaUCdWgVIWw/cHOeDl4B97Y9H3qjwqIc3m4tyLQ9zHw2pFpeaN+YOP
         sVq9Y2N7ZjpzroD2w/chbVkVn2pUACVaBXU/OfDDIsJhMeedDyqbYMZQnwf6IFYxaRlT
         F+9g==
X-Forwarded-Encrypted: i=1; AL+hErE0NTYIxwh2ylo6IwFVkAAgLg4zOGWgvymsMh9v0h/uLpnGlPXgEQ/WwdxnkXYfjxDudS/VFX6ArG+IWSkD@vger.kernel.org
X-Gm-Message-State: AB4q+uGDs9BQPbqvvRiv/Qh8Z3oQ47bWbKy+uiowKBfuJDjCoFMndZWx
	dya9sp6S7UJqe5uSJQmhqk/8iZH6U++Dq7yYrMpTYPdlJe+eLnkuNadKpY/mkfhSXJ6y4QQQqCi
	Ww6vilNqMDXxWF8HpPZd5xlAJl92jnOk=
X-Gm-Gg: AZFdTZfWIXQpVHF2JQBsHUoKKi+QdRs9cOgdvFI/Ufl20Nkz1HlXf1xWEA16UkHqpaV
	1onNCw56olrktjlvXbVzDsC2vmHDRuiV38KuqcVfH3TmVzPAQSFmzk7ctYrwGRFtOUJnY3yCRZ2
	KWF0TUptwHwA8Fudz3S4pReaSEZk2TGnvZOyOB254xS2mxca8zyIJPIaT4nj7zfkcc31SgIQxg4
	VMovzvUEvux7jbWkF0BxetpzF0NZevWM6q0Uw6fn1UmeRuFUTw80DRiNMGejuwoLdZlqeKaJMe/
	VCTK2Snl/R0wh96Cw9oOazghD6B1wmPZT8NyVeJpB4PKxSMX9eHBCca8u3TgoTffLsEukBrdnEE
	OjMfIEpfauuqO8eFzYSw7QLtsym60bHsxmB4V3YsT3Gb9w8OBB7f410kZcKfYGHGV98piuCE48b
	aIbu4G995jDUwnvzhcEycr/czkEwzpsYcPuV2OwFZWNYJF31itCSAk0pI9lI3vPdwxruMW7VdF/
	yepiweNgjD51YTxlUamlHyv/kgp0lUgnd3AsLnmOX8x9EEBE2YKm13OoNWTU4z+8JBfvgs=
X-Received: by 2002:a05:6512:2526:b0:5bf:f87e:3d25 with SMTP id
 2adb3069b0e04-5c5123059bbmr2360779e87.2.1797259875564; Mon, 14 Dec 2026
 06:51:15 -0800 (PST)
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112121512.1670347-1-gprocida@google.com>
In-Reply-To: <20261112121512.1670347-1-gprocida@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 15:51:04 +0100
X-Gm-Features: Aa3M54qqawFPK9fXyDfqXiiwIQuCnMSmLeqUX9qvDxSnKneOql5Cb-G4hnMUQRI
Message-ID: <CANiq72k5Ooyoz=yMrXJdiMaS7x3yhenwYQY9L0-Ueu8pO1NwUg@mail.gmail.com>
Subject: Re: [PATCH v5 0/4] clean up EXPORT_SYMBOL_RUST_GPL
To: Giuliano Procida <gprocida@google.com>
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

On Thu, Nov 12, 2026 at 1:15 PM Giuliano Procida <gprocida@google.com> wrote:
>
> This is a complete rework of the previous series to switch to assembly
> as suggested by Gary Guo <gary@garyguo.net> in a review comment.

Luis, Petr, Daniel, Sami: should this one go through modules, or
should I pick it?

Thanks!

Cheers,
Miguel
