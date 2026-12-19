Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797699241;
	b=my1kW/tVwM7nPo1G6F76O4m9Y+OV4v8ojU2lYxenVbJabpH8UxJmEkbqKM9gqfHIew5U
	 l3rRGdiPghjBpndS1SDiJIWAkzel91ef62OtIL2xCe1DndgbgCc0GHL1FFQjISjFN9KiO
	 1OdPLrMFVP8dyfjdQKSLB7UOkIz5Lm2F5FOqhfT63OZfCHXY5clcqT6bEEohroSgujSlN
	 ayu/7m1NRAnUI96FXShA2sELSQ6mYFVWaY0P6dVvK2sB25zmYJhoUpVgvLhVLSQ2nt0Hr
	 1SIGizJ80wN8hwiBq2gq1huLNPTaB+13quNazCrw8G/OnuXIgGjRYIngXGQBa3H6dxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=O8GRBP2XPnjkrojOpe4z6aj2VzU7OE9wGLWBoFejJzI=;
	b=r1VoAcVwugV6L/T9LsFkUc1c/aelw4QDsmqQy7HZtbBGTQOYRyooStziqYQeix3vLg28
	 U7PfFV0Pwz18L/cKzAwtBSNlny03DGKHnB/mQ4HC0v1VFcSZEM7ypE87OoJctf/5Vondp
	 toVDZSPK1E/Z/TszS9JZ/plVCY0dZnBuDbdC73+aBeuE+2+Hvzv27Pts7LygeBxRflLoX
	 aK//vIzQ01XgRolrlvk/BSZGDqzzmrvAJJnBLNgNYFxvYVp8KVMxGvqeqJd5jov10L52N
	 vnVqE8V/VmhoYqu5jp6l802jTgxXI5jZRoFdzJJxINzEWhde28gLG3rMBZZJQHSL2mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=J0JK913B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B385606A333
	for <linux-modules@vger.kernel.org>; Sat, 19 Dec 2026 16:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B385606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=J0JK913B
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so3407560a12.0
        for <linux-modules@vger.kernel.org>; Sat, 19 Dec 2026 08:53:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797699238; cv=none;
        d=google.com; s=arc-20260327;
        b=ddC+YgyOa/byszjrze1YJFnKuHrZGQ5OUsyZgQRtoO7m/lsE7/gM06Ji5dCFKWIktW
         MnnoRwrMwGDKbmC7Fh6sZA9zu2zByTwEAQDhpkfM2BBNto0dl1bg013bbg+Q+N9DFxSD
         c7TJlCqxuhjFkZzoNIGrvbsbGwdaAbJw9t3ngHW5ANtOOx8fAaBa+Db+80Gmc22EPAni
         4Fwg5eEq6zBnSGwmfElT7t39FgqhX3xe5qqtS8hvwXtONEjyknfixyM+p6OGq/tiVIwT
         lDSi0wm+Q1ivOsPeTPlM9WmpHv0OuiYyWIEf0a1+oV7vpiFdztbl4uikgfUF38eqZTVx
         SkOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O8GRBP2XPnjkrojOpe4z6aj2VzU7OE9wGLWBoFejJzI=;
        fh=ZTc+wBxoX4q01betR9UAx7oEdJXlmN34yh4Ql+Vgbsc=;
        b=Zj2nVl5DW3hUrO7QKf3v4BY9aq/H/DFNgW7AwBOPVGs3cgvR2+NKjlTVfv2uKCZk1v
         6kf3AgDaJhfJ4ggXW5q3N2CzrxZrEw50pQ2sOpd5W0WDDqgiVpk07MLsjSw4p2t8gkoQ
         RfzVz6/DbeVVWVJfhRBCNNnbCecveTlqO0HwexVDoh3aJNQdgZ5j04ZQMECkU/VBmukT
         BRe9/cMRkqH9emC1gaJNNdfQGEpMFCAGcSnfyFa4goDpw7F+fF1LNOLlCddkxOIV1iqv
         fpasqpJELeWapDQCXI7XT5SG+GaSct0Th1UHCb2MfekqZl2dBAOZ7/bn6LBYYdzxHaLN
         WhDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1797699238; x=1798304038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O8GRBP2XPnjkrojOpe4z6aj2VzU7OE9wGLWBoFejJzI=;
        b=J0JK913B4WJmQkksRb2ZIB+TUXFIsdQsvbSY18w2QNjSkGkKhhkSZu6uxINnu5p6ww
         j74NPhY0sHKnimN2ByjECEzBPchZXiBadMOlPI4qX+rwy9l7FDsAdDb3ieXxWRg90Gdk
         XF4oT774S/yzqfpZsEvN5fEhFhawTUVk4gzTE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797699238; x=1798304038;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8GRBP2XPnjkrojOpe4z6aj2VzU7OE9wGLWBoFejJzI=;
        b=UgdtEmm95zC+KZLyckfw2N1tfCXZk9+Oq/viA8tQ4zE8xrnkBOhHhEzMCjwyYLnhzW
         0BiUUV8ZYmhEoTqe2o/ceb1Nd13+gbEbMwPM+2y7LVT5m0v2X1R9YAFEZL0q1zGReGvY
         xacnZuEHo1KqN/+SkoQ+ZIXvcIqLF6kSfa3aa9ULqBGOR6+RUHuVu4Q7LUI6U5RgwRX1
         Rvq8XxgtSM+UfrhZQWtSFu0e7c95JKWSllO7H34ImkNYOsEyyOwCghNa98CQtZSCRLW9
         F1D4uOGTr7XwO7Z8lfjc2ox1TJlLl1xSJXU+93yEk1ROUi2Mp1ufWjKDq1uDDtWZ4YqA
         p4tA==
X-Forwarded-Encrypted: i=1; AL+hErGlFOO2XC3EXl+AUcqzpvW+9QVOO9JpL+PKTPKy28VLCApzYXS4xB0LmKxzdA2UN5rWqO0+A/CwyA/lPgx/@vger.kernel.org
X-Gm-Message-State: AB4q+uFJy7BVe0wz3O5QCXn7yLqMf37GRGZmz2U7huYgf8k77MzmwdLJ
	F0Mb7zBkIv3g0I1OfGhRaQYz8mROkjYA87qxB3q9zoDCNpS/t5vff2INVzzJbor23dnzW+cdH/O
	fzv++FXSXPCdOGiI6wGVLwrLZA39DyVfm+d0raffEzA==
X-Gm-Gg: AZFdTZdPwqMMjpfZRZKYk5hnNep2kxDclvDmoNqmhBsvDv/19kcqdLf3NrNI8moX1D1
	8+W2mbfsw0BFUAePWoIYswp/fvKBhdErLA1tfKn75JzndcZFn2MQ9rDV+KgqtFVmQ5kWjJTHLRZ
	lpnTnF2tsTkNVZ+k93HMwikfAmIYF9DVph1eWR45iaU1newKPqEkvPhQ719Y45vu+XcZYrC+xIG
	URVd/bUbmw0QT4swgf9/Z7oTo224R7Ua0oCEDw6AfIHo0yzw3KS2QoSj/sdbZD5KkqEXt7JY5Z0
	PAFeT0VFvgOpoNKHsgTPeI08FY72Nun+r/4XtEecqcTanAcdzEgdLvJTQIADcMhIeklAIQQ6NDs
	9dDq61UFVzJpMmIx1NL5ZXEGRpzVIiSrWMasiDgXxsdFg0dV6ChKtmQvn06gz80k6/jedOdl62O
	eEgAjr3KxICh/81nsSvNi2YrdYZwB27ovj6q1AXw2LemvB3u2E6Z7EAh8d+S2q3GQs7Q6R0T4Ae
	v6rCA==
X-Received: by 2002:a05:6402:a01c:b0:6ba:9b7c:d897 with SMTP id
 4fb4d7f45d1cf-6ce6468805bmr838797a12.33.1797699238010; Sat, 19 Dec 2026
 08:53:58 -0800 (PST)
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208174344.478067-1-piyus@iiitd.ac.in> <DNOIHL82V5AX.AEYTVNQJO339@gmail.com>
In-Reply-To: <DNOIHL82V5AX.AEYTVNQJO339@gmail.com>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Sat, 19 Dec 2026 22:23:47 +0530
X-Gm-Features: Aa3M54qAK1nb3vr6GWNL_VTJVh8yRPRJ0hR8omjmFYboR7T6UK_ubOD3C8ZDk-E
Message-ID: <CADq=QSxt5hXmR8-uKPaPP+Wx30FC4fyFSbTNQmSbm3W6QU9JwA@mail.gmail.com>
Subject: Re: [PATCH] module: Ignore SHT_NOBITS sections in any_section_objs()
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, Aaron Tomlin <atomlin@atomlin.com>, 
	Kapil Vaswani <kapil@presceralabs.ai>, Andrii Nakryiko <andrii@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alexei,

Thank you for reviewing it and letting us know!

Best,
Piyus

On Sat, Dec 19, 2026 at 12:26=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Tue, Dec 08, 2026 at 09:43 AM Piyus Kedia <piyus@iiitd.ac.in> wrote:
> > Only a caller with CAP_SYS_MODULE can load such a module, and with
> > module.sig_enforce=3D1 an unsigned one is rejected before it is parsed.
> > By the code, without KASAN the copy reads kernel memory outside the
> > image and oopses if it reaches an unmapped page.
>
> That's not a bug. The same module can run any code in the kernel.
> The loader trusts ELF after the signature and blacklist checks.
> find_module_sections() runs after both.
> See Petr's patch in modules-next:
> https://lore.kernel.org/all/20261119-module-elf-validation-v1-1-69a74a845=
52c@suse.com/
>
> pw-bot: cr
