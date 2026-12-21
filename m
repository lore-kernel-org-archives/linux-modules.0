Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863320;
	b=wAFC8Yex04skogDbZI2akRXmDv1VCJMBTHdyvSQhCaoRd5HiU1i61G8glHSUbheKh99h
	 Y1dM2GKVW6+1XtIHi0aCbAdpQbHk2TuJWHK+fpHvb79UCfcWrep4XT2ikjuVRF84HqjrO
	 gXYfBla4nlf87ez25wtum94XyUQnrbIRNi4zsi2q5Wb4LGUXsksVTtlG9y4ffLMYW+1GH
	 bIDT88z6MK29N2N923rEcSDnQNeiZ3fXNxt74HN8H1ASLTHC00DuC43EuiF43/bR+dreF
	 F4Rg0NX0L0UhjoWsUeuSw7/mtoaRTm7dBFGzWjuJCbaZC+nnwGnhJw4B1kJUHpBTeog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863320;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6L3jZzW8JuccpNgg6ZFdAu45jYWj1JdaqElbhMPb85E=;
	b=YKC0leAO3cyxcWC28CePwVWVtGiZo360UqT9Hft4f/hQVcnedEEXVpjvBduWyil4BuBi
	 7eScaOW8abzDtxHfAvVY7brW0BXWMevzY3Raj8g9i3ENF/tm7B2Uz4u6b5I976tRAO4po
	 EYhJjFL3JHJAxaXkT5VJ5gUp1TEdzl52QgmR8eAR7gvemGa2QLgsUqkWwSE8yM34fRR5C
	 TMhkodVwv3Tv59fuWFJuYfJUFaeT/dTXZAI74gz42pxTTUodW7PHKlS2m0eAQj/9Ltj+x
	 b1YKazPoudIdhyBm49iuLxx3g2Vm7txazHzveA0dawUsf8QwF/mXRCUlnbc09CfE1Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z3M4Pmox;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E269606A31A
	for <linux-modules@vger.kernel.org>; Mon, 21 Dec 2026 14:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z3M4Pmox
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AF591F000D9;
	Mon, 21 Dec 2026 14:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797863320;
	bh=6L3jZzW8JuccpNgg6ZFdAu45jYWj1JdaqElbhMPb85E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z3M4PmoxIeOrqXx8ZKBc9xgsISFaCi3ephzGiXXJZCHHlGZKzowNDX1UK4qJJ8uzz
	 U1yUsdvr45hiPb0o2tJ+wxMdeL0RDVbUWTPzQSJevsKV2huazpCB2aM9j82M1VHF4u
	 Ln7ciLlGPJt9LteHsRE66ld5Jm80DTkufWu60cU/h+HGr0btoHFT6fpLCTeRfLsos6
	 e3eDql2cFZMzSHIBNzJNV6IrLeUjKYOcEPZnb8xekdcNYr30U+Hv2D/oFeWSi0ynNj
	 G7BcZYZLJvioPeA+F3sVoXDqC8qN5IoapbsOOB5Rugu2cu/kgKOnzHLYq/CQAFPX9S
	 WvosSXGkSxJ5Q==
Message-ID: <sashiko-outbox-281803@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] lib/test_kmod: avoid calling kthread_stop() under
 thread_mutex
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keqin Zhang" <2024302183046@whu.edu.cn>
Cc: linux-modules@vger.kernel.org, "Petr Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <179786275472.243262.15567369516526165570@whu.edu.cn>
References: <179786275472.243262.15567369516526165570@whu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 14:28:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] lib/test_kmod: use kthread_stop_put() in
  test_dev_kmod_stop_tests()
--

commit b0618c64bced312a9c6dd9d4f3a1cf92e4ac50e9
Author: Keqin Zhang <2024302183046@whu.edu.cn>

lib/test_kmod: avoid calling kthread_stop() under thread_mutex

This commit takes a task_struct reference under thread_mutex and drops
thread_mutex across kthread_stop() and put_task_struct() in
test_dev_kmod_stop_tests().

> diff --git a/lib/test_kmod.c b/lib/test_kmod.c
> index f0dd092860ea6..99c6f9fa81105 100644
> --- a/lib/test_kmod.c
> +++ b/lib/test_kmod.c

[ ... ]

> @@ -350,18 +351,24 @@ static void test_dev_kmod_stop_tests(struct kmod_te=
st_device *test_dev)
>  {
>  	struct test_config *config =3D &test_dev->config;
>  	struct kmod_test_device_info *info;
> +	struct task_struct *task;
>  	unsigned int i;
> =20
>  	dev_info(test_dev->dev, "Ending request_module() tests\n");
> =20
>  	mutex_lock(&test_dev->thread_mutex);
> =20
> -	for (i=3D0; i < config->num_threads; i++) {
> +	for (i =3D 0; i < config->num_threads; i++) {
>  		info =3D &test_dev->info[i];
> -		if (info->task_sync && !IS_ERR(info->task_sync)) {
> +		task =3D info->task_sync;
> +		if (task && !IS_ERR(task)) {
> +			get_task_struct(task);
> +			mutex_unlock(&test_dev->thread_mutex);
>  			dev_info(test_dev->dev,
>  				 "Stopping still-running thread %i\n", i);
> -			kthread_stop(info->task_sync);
> +			kthread_stop(task);
> +			put_task_struct(task);

[Severity: Low]
Can this use kthread_stop_put(task) instead of calling kthread_stop()
followed by put_task_struct()?  kernel/kthread.c already exports
kthread_stop_put() for stopping a kthread while releasing an extra
get_task_struct() reference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179786275472.243262=
.15567369516526165570@whu.edu.cn?part=3D1
