Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798531295;
	b=BzQPmH4akRGZ0NCAGykixhkqO6e13w3y67GEw+4+jmyQ/qNRVwwlY4QPQmpHHvlFoghX
	 YoskBA9lRSz5ntZ+cZntcQN7rd85WCj/DOyacT3i1ufEcITJVOlvdJgeR4ymVN+a2wi52
	 KpgniFepWEC7mOwmzZZB7u85TtsJa2lAHK8KFlpyYv2s7qbFiACxT8Kv4tCmIiQ/r8NtV
	 IuUKZ+a0z0NZX6eJlI1OXx2wjVaf+WwdygrL/SYoyWk5sLZY4VAC/9nByU1Y3WEmJGZJc
	 EayrNJC1DKzVrWUzlMBFPUAETKiePfMOOmKl67nsFdqzicsgsjycA3Xj9o4HsOcD6mQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Dc6Pz8GAYEUIp61BBTEjdwHqTFgFirVNXaWZjJ4ka54=;
	b=QJUFbTJGmVdkDLY0MEi04m5ZH/NB+x/B6i7+RTPYCPl8+W+fn8X7f1DtL5jH03sVwDrH
	 TTansn0JckOmdQSyn08DpmMK+Pe5Ufklexz+BB2ITVYd+AfKX3tGAwEEYUZVu/WGyz6Kv
	 Qt3Z1E4AsKl2pMqtlgjwO4JhPXSZf1Fws5bFwilfPjJoM907lqj7ErDiOB/0Q0oWSpPGU
	 y6x40Z1m008QjxfIQcFHEoGyvQXzRTy+FZjnvZ7Y4i8dYo13RnqF/+A2v/0hoPW1n8W5G
	 93Rt1DYdHHoMuslGFDxneY2o0djNFb7iyCSIxLSKOw0fEsiedR1iziFTT/izcOzfzNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pB/kI0R3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53548606A335
	for <linux-modules@vger.kernel.org>; Tue, 29 Dec 2026 08:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53548606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pB/kI0R3
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-9a3962e0ca3so1215400241.2
        for <linux-modules@vger.kernel.org>; Tue, 29 Dec 2026 00:01:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798531294; cv=none;
        d=google.com; s=arc-20260327;
        b=Q84gULIVUluEzUp0l6/ah4P91G8RKUPbeLCSe/FUVcyv1YNT5mDsBXQMaFi+bCWtC7
         A5gFWkiSccp6LYwG9XcwgoeF/CtM3LZnK69O8+Zpg3rcTy8yfyc5JBrXG9hl630aqo8v
         HUask6JaGwQtUBqPy/gy9+BajLD416PGGeCF3qnDftkT80ChID5QvIwbi5TOl42ADmGu
         zIjYLp0LxCQULS5MnE4SO4mza5WZLaQh8UAnEg76CM/7BTmDsrfNTSi67RjqSDnwbXPZ
         Hdk+1on8eCIZ2ermxNVA7Am6olvBFBXqnsBuICKfU6dUDmyjguQgre5jY/hVJVCro3XU
         dB3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Dc6Pz8GAYEUIp61BBTEjdwHqTFgFirVNXaWZjJ4ka54=;
        fh=C56EKDChnDVEk3epd8TgSup1hGIOuU/joYxcYxhHysU=;
        b=Z4N6DG/Tmv2sapkatwEgnqIC7fHN410g4LqAhTRzb4v+yknZmBD6qpZzUKmVb29/SZ
         G2+BPyPunFC7Drli+PfaLQcaS2R3Zlz8jNbpmy2hKGHP8Kg2qJvVEs2eMhXmKXp3TpE2
         KPNnbm1d90EZfSFxSW/wvzxSS3PzLjFbqmI8shFWndYNtbtW7w9A9QjgketrmxAXtwCJ
         sjrvrHHiIrgMOovfyyyJKM+gGWT/ihmh2QLxMiG9CWs/swEWfRDw5MbIjMZ43E6Ui+8N
         fiaZ9mFU/w9XAB2GXERwKj3qVUAs/VvvG+7qi106CgGDmn+p5mhUGlSAFZOq+8dkLCQR
         C1xA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798531294; x=1799136094; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Dc6Pz8GAYEUIp61BBTEjdwHqTFgFirVNXaWZjJ4ka54=;
        b=pB/kI0R3ks7KupS8xDbn04moV7OeVNrheSuY0XmCZ22plLxkpRhTJHVXEiLi3yVyxP
         sdmmDHgoLQlcduYkxIXX4H/2qHyfuzhtlYaSzUx7D8PqkdPFZxu+4bw3DhLxfFrj/F5O
         X+7ft+QaFVJMsh0vF6M1CpNOjNQMU5mYSJNwTcqDFLJK3x4AgsRjToo9a0x1hLpfYpAz
         5/8DC//SeEKuMQwJ7i9BP2OeJ/P7TJzxdfjKOLYWcO3mJt2mD+5IOycoGfRk/V8H/bbX
         7S+4yBrRvTHsqvvKIDUFCSYvTbKrxV2AXatjGxUCqUiWcF1caj2sk1gmE11mDgZTknty
         K11A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798531294; x=1799136094;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Dc6Pz8GAYEUIp61BBTEjdwHqTFgFirVNXaWZjJ4ka54=;
        b=lkploRga4TIGTHiY3WR4DKGkp8Q5hRtngqvMeShba0pmy+05tWYDo+clscR375UvH6
         rjZR3N+7PcdXG2DRH1HN/qjzhmN1s7RRax8L+fMrcwHVL4sW1DlVpMd/nzUeBGjRAYJK
         5zbntK06upbknK4f73a7gq3xeEATdICXpQkTb7mvC4LbQIK2E118+Vw6zZUiB0mDluZE
         spgik+pCKgJnrmOf8GyyMq+mFjX5EZUMFh9saoY853If/+vFPWqj3iOfK+vhvhQ6O5FZ
         qnfzCMQW8TwvGeSov5H887j/VpaBFc1fwnUo25ElOlXL9TlAWwBiBzXWBMHd8buVhx8A
         pCOQ==
X-Forwarded-Encrypted: i=1; AL+hErGb1DzAeUbc2LGigtijFKskwmKHel0dg6eWrUQRvAdmUui6FVsAUBe+8d6VdOe3RMniS7VS8KcMKa5R2Is9@vger.kernel.org
X-Gm-Message-State: AB4q+uGC7stuXnbbAbUIELRw8NqNnZsIQeMD7MwWCCKZMultHVJo3Vu6
	OudnS9Tm/BUNhZBEnRqgcn4TbYrp9XQQ1WmN/NtBTgVBYwAxtHkAP3DbnsFScJf/VzIGyCKgwrI
	S+VoQIg8Gjb82NKT5fHK9d/s6nNqN3fo=
X-Gm-Gg: AZFdTZfk3pJgRcVbQZ9rqI0/RaDjDl1ob6PrvTeN0ND8aSjmD03R2YlYsT98vuyQHA7
	NXWtyuCmQ4mDQBT//T0ajd4eR0ONFUYOhQKw1mBkUxkRt6NY1YoASRZUBrxs2bEwlP8z3ibPAw+
	IeenE6bkAXU9HtQsHVqsCZSmzrVcXcQ+4b1RUX9vxN/Jj3sG5LYweWI97p9R5dYHnOni1n5QYTk
	20yLX2jYN2yLkPDxG3uy5ohTf5yxJudxTk07gm649KjLRRJVDdiYWXfrV0j1q/BnRYTpo1JWYS5
	8i28dtgzRhpJhi3UN9xHJssrIqfQpqsgeW0yQBALGxN2o0TkrGqeJYwBQjznP3/npdMFKumxQVA
	ymVYjeYSAmiDMmtJaCp1pUHw1Ss8YJt97Mam/Ce+oSRB1nGzfBpzfKMfRr3fmUXdw/DhrmdxGlR
	T/BEDryGwgNXx70x3IyJJyfsThNXgaqfT/1r1QKQgv8AtSwnkeGWFVELxawMS5DVoWjLcL5iMMH
	tEeKJUcymH7cxnUot2lVYpIdg==
X-Received: by 2002:a05:6102:5112:b0:7be:37d8:1567 with SMTP id
 ada2fe7eead31-7ddbffe557bmr5624591137.10.1798531294144; Tue, 29 Dec 2026
 00:01:34 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 00:01:32 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 08:01:30 +0000
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 29 Dec 2026 00:01:14 -0800
In-Reply-To: <f87d7267-8bcd-409f-aba2-53ecbb8355df@suse.com>
References: <20261123-rust-helper-namespace-v3-1-b83e2923324b@gmail.com> <f87d7267-8bcd-409f-aba2-53ecbb8355df@suse.com>
From: Peder Bergan <peder.bergan@gmail.com>
Date: Tue, 29 Dec 2026 00:01:32 -0800
X-Gm-Features: Aa3M54rZj2w7EjiViWnWnUYrTbrgPzzbcIPwe2doaSOuyObPzQJ7qyPcvQFHTtY
Message-ID: <CAKHwh-HAbyM9TFbYS+nVp-Hj_8DrvTu1eac2S8h0WmMKjLhmbw@mail.gmail.com>
Subject: Re: [PATCH v3] rust: put C helper exports in a dedicated namespace
To: Petr Pavlu <petr.pavlu@suse.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, 
	rust-for-linux@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Wedson Almeida Filho <wedsonaf@gmail.com>, Giuliano Procida <gprocida@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Petr,

On Tue, Dec 22, 2026 at 11:13:58AM +0100, Petr Pavlu wrote:
> Is that of practical concern? If so, should the logic also somehow
> distinguish C and Rust objects in mixed-source modules?

I couldn't find any in-tree C modules calling these helpers. In my
v3 test, modpost rejected a C-only module for missing the RUST_HELPERS
import. Linking in two Rust functions that just returned zero was
enough to get the automatic import. Both helper calls still came from C.

I don't think it's worth tracking individual callers. Matching on the
namespace alone would also lose the diagnostic for C-only modules.

For v4 I'd drop the marker and the modpost changes, and use v2's
imports on top of Giuliano's assembly conversion. With out-of-line
helpers, module! would supply the import for loadable Rust modules.
The only manual import I needed was in kasan_test, where the C file
provides the module metadata.

Miguel, Petr, would that work for you?

Thanks,
Peder
