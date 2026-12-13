Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797166639;
	b=naAWhMz8n7qj40joWkmzLewtxU4IkkXIVh4Yj3WeSs/O0l6L8Pw2jAQv1qPxpIfmbvOQ
	 e0KkxGclgZRsvxRdXKlDOCzqIsuvEUUh4phhc6vKqaOltxs02sAaLAGuCsaQl9AUqijw1
	 9Xk8O3RHTj3tAq/FIIQXHqfH7uzzpc1wfyWBvKh4REaZBPqzGYgVCuHoU3VVly5IniJH1
	 D8rxOMZyyCyDyinmfjH3uaX4Ee8kU+SRWFyPhjGHpYGJh+uUFkeoo7fU+4DCc0SpV0mF5
	 BmZPxRgIZ86bmcER8ykVJ+C8/vUGey9/rLdWTPGmK7i2BSa+H9WINbaf6Tb+rc73lRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1ChbQ+gGram2ZukWLs4OqlH8iHPkdJNeGpBSfmLzIsY=;
	b=wFosq+RSS/j/O26EIGQmkV1dYylzT8UBl/X/zR1A+w/qV/ekFzExfRVMJXAaKYbt9mWA
	 UqfgSM7U6hqubVx1ThBtfhID+ZiyswkPfSQl96N3Tjro5izlVV1KYOrO2A3sTRWqJExFn
	 2zbiCgUuMTtKbqYjv9yocy/lbJTnNMvOO6tzkum2sJorDlgnMPUPBMt/iAfeoQmxh3ld4
	 JnfQdRO84077/kHA4ldEAZrRu9kWhCtHojSm03Jyg4ZybcCku0mmm2iuzrRgcFWQ6Va1M
	 0R3LNO7kQ+Yv5k7GhJHpG3laaNvt047CU4Yodvl+lzwgXbRKVGuAxHqy27Oi5/HSQzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ie08sid3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2338606A31D
	for <linux-modules@vger.kernel.org>; Sun, 13 Dec 2026 12:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2338606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ie08sid3
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f47a869962so9652045ad.3
        for <linux-modules@vger.kernel.org>; Sun, 13 Dec 2026 04:57:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797166638; cv=none;
        d=google.com; s=arc-20260327;
        b=ffzim1tHzn72b3+Jcg8WEFU67/p1dGyxucSM43P+rkK7M1sN65uvfdOAxOVtEQ7HEA
         oxYPIbmoA/cSyjeyBwbCqnvXCZqtKcPNY6BrDxP9rBaN0T7CIc8icV1tux2eSln8hgig
         yVm2I/HvVpnXq5zrKfI5tn+PlIIRRy3xCYJPQHHVKn0ecrZT6JaYSBfwgEBmUbIDrzyW
         Y4sQTluJv86TkJDD8O1NN1C5mhCciNXS7tXjv33O/a+n0aE/dzjdvUcEwgQXXcuifTlA
         xztO39h12Nllr8jtJIixX2n+G9PYBTrEx+9+Xpku+qwwk8I/uZ9ughwa2IxnCPX1SPcb
         T55A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1ChbQ+gGram2ZukWLs4OqlH8iHPkdJNeGpBSfmLzIsY=;
        fh=wfSMOc6C8ULIbzz0iO4DNjcy/xwFzUjkZpPgUPIxXto=;
        b=bPjpf4BA4j/3+13cOfHbxRav75m8mnSDAXGRMqYxSHyZN+fWozALWkVtiRHikVsH1g
         yaXvS+WxcGud60cSk/eS71fVhyPA5TKRObO+yEL6xNuZljHzu54SVRzEGdSHA7iBO3RG
         ni1w9oGFRBuh5Jg1n6ckDTHPGQd5WyQU9LkYF/cfVXcti1nD0yp+hfNUs+SiQKQKITlQ
         WgwBzPUgfB/B+34o63Yo9ecqch0lMSvJXweco/QIBPKDnIpFvtUGbDxs5xGdKAFzZem9
         K+d0WnlAOD/Sm9p7vOdbTNogXsE757XB/cU+t1SlNISm7LgBv+JLc7DJeiM0H3kb5SyC
         Y/Pw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797166638; x=1797771438; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ChbQ+gGram2ZukWLs4OqlH8iHPkdJNeGpBSfmLzIsY=;
        b=Ie08sid3+TIo85xTCr9hlxmNjX0yQFq3gqHerEIDW3QBcD83M9BNDtAOAIZXlsfv4f
         54kNcrk2h5tal3PUsnxG/m/GZcXgBlvFPlQMFP5jTyjDlxbnTJHMUHFbeJbt/yPZ5JZl
         PQVYFNWh+GaM2xsN4dBstyQ4cjsivGN7FtHMvgeN/n7La297Tw10sqC3KrhJuP4UxAkE
         49/UCnvT1pO1xMexK3TvkMFFw7/3rzET0KsRHSTCHDT2wKkDUFY7LbNWoky40EwyXysd
         mSn8CYM+L6nDXYEx7hAj22hnyRRaNfB0H8jwaaqR6o2znXf/FBm8+TuF331SbCmCsZB7
         EDYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166638; x=1797771438;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1ChbQ+gGram2ZukWLs4OqlH8iHPkdJNeGpBSfmLzIsY=;
        b=n01GzhrUU+hXAU3Maoa0QiL5aJgfItYDQ+34VF4gT5Ep2ULbEGQN0qTxw0gyBfUYMt
         FmNa4qEASe2yj7Td7AItkUlBX+TQkyoOF/88AnBMd0DIJZBVV++MNmEZICIPIeTtQWlk
         /28vUNkxO1f4L56pG4CKL6SpA/8uN2hFOJ5/nTDLkS6Diw8KKhriLsnFD8DZaCtvUvD8
         ajRfu+Vnx9am964URDGRcPTfxw1h7u4ppJbPIAOf5Y9oWiVBBmj9AQgbPtntUHWfaiRJ
         jY3spmEeYmplNywQ+7A0MpZAjMenJdJ6PwpLwpQhVJhwZnAQhGPXyK3X5lIsDmLsMbkh
         CnGQ==
X-Forwarded-Encrypted: i=1; AL+hErGEflgfdcdb6+CzjdDH5Q9ZuwdqgOFsJ359fL4iiygArJ67Ac21mBU061VTpdS1WFN244jgunVdBop7fcvS@vger.kernel.org
X-Gm-Message-State: AB4q+uH9UnSyTYtM4zqNf8GLifpX1miAx1vwaI+WpPUEQvz7EDXQJNFb
	J2GEoMurKB75Oe4RibB12EwizbrnttHkCPBMN+vvhTnIxFNNrPapKT1le2XySFlydN2WuOTwD4i
	gt+mmQ3czsX3K9CEOpMjmpWArGtANGXLoiGBC
X-Gm-Gg: AZFdTZdtNIWoHMG41rluxdPx05tlf6aIptEj4G5XBx5npYI2AU2P3MohvJr4j0Be6Rg
	QyO3fRD83Awb9LdpOdMKYA8EBCH3voh2QeocYcOraZAyeSdiC/RskMji8U9ClxUW9B/A7e8jmxE
	Y0xGEkW0LoPaMeg2hZHIXSzZwOshsq9NpoDCe8rRTtqtWAB5K0Z5wreonJGXTjPQlvaOKt3fgV2
	B/tU96RmG6J/HTAwjzlHhjMf/xWQgaMUaSFIv+h1rrXIVzBB9e2mne4fMulfCMaxOzcvi9s5igU
	TTvedwCwe1Lg/Uq5OOiYFpVTYwyKp9gjkI36CoyXKw9JvTurwGZHwMzZidN56ms0IkhYnGI8uKI
	8oeFhZzYZJzIIwEE8W1AQ9Yd0bkBwtsXoeg24BjAWgVJ2Vs82fhlIRdekybbks7f9O6Dkp7eyVW
	dLxBt5WwaAekgJBnQlithZ7xMW0L4=
X-Received: by 2002:a17:903:2ac3:b0:2ed:101c:480a with SMTP id
 d9443c01a7336-2f4a92d96f0mr26731205ad.37.1797166637894; Sun, 13 Dec 2026
 04:57:17 -0800 (PST)
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260521133326.2465264-1-kees@kernel.org> <20261004104741.51238-1-anshumantewari123@gmail.com>
 <20261203031550.49186-1-pengpeng@iscas.ac.cn>
In-Reply-To: <20261203031550.49186-1-pengpeng@iscas.ac.cn>
From: Anshuman Tewari <anshumantewari123@gmail.com>
Date: Sun, 13 Dec 2026 18:27:06 +0530
X-Gm-Features: Aa3M54pktytbKaelisr0gjqy8HmAB57ugthCvBNEiywvld5pvE9fQtyRHmVNCgw
Message-ID: <CAJqi8k+Ab0ipxtBxL5e9K+MFqMzF_16tvtvuUA-gQAvMsAdKhw@mail.gmail.com>
Subject: Re: [PATCH 01/11] params: bound array element output to the caller's
 page buffer
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
Cc: kees@kernel.org, linux-kernel@vger.kernel.org, 
	linux-modules@vger.kernel.org, petr.pavlu@suse.com
Content-Type: text/plain; charset="UTF-8"

Thanks for the explanation, Pengpeng, that makes sense.

On Thu, 3 Dec 2026 at 08:45, Pengpeng Hou <pengpeng@iscas.ac.cn> wrote:
>
> Hi Anshuman and Kees,
>
> I'd prefer not to publish a partial element as if it were a complete
> one. Staging each element first lets us check that the separator and
> the whole element fit before changing the output. I'd coordinate that
> choice with Kees's series rather than submit a second version of the
> same bounds fix independently.
>
> Thanks,
> Pengpeng
>
