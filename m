Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596476;
	b=qiadh0lf4xlYfpGAUOoqWroRd28iId2wVNA1he7U7rkMQpkHiv4Fmm8m9wUN/UyCeawC
	 zrX/ktlMReQjorV/5+ssQnQPVNxJd+2IheLhHA4e2JKVjGJLLIE/TVjCXFlDyIIsmZKyH
	 L6mLOtT3AIfsTV7uYJiqqORAcf6AFJAu9vFsFu0leqRMryByTck5272YQAb45ymvC4w7u
	 OfNv4H7+jVFGfwRxOx5/WefkNsGA+rsbQqFe4MF6VbE6b3ximH0ocL4IJb6NmVB4oprzP
	 raMDlodVZK8jwrJf/f0/tF5+zNF/lyc5l7JDfDq+ZHl3YtQ3mIjDhghNIWLp+aOTnGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596476;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jo23aPf9oseJxpEWZDh5hq6VR3+WDByNIMbjA6tPVXw=;
	b=V8awPrrocf+Um6MyCPt17A1nRllwUio8YapYTKErLLDqn7C/PtepmAY/hq3PImMRDoG0
	 29OC/MW6TRqIVWVAbSCN6Sb094HfIhhefOjORF61RuWJFX5NQQ9V19yZEcD7NmKDhr2tD
	 f/8oXkRv6d0F5nUxKV//HW/jLiBpspkbR4v/5vS9WtQKvL3r6v+U7wsR7bSnavhISjifn
	 4Eroezr8YU7kDIH5aMWMLKgxetbcv3MYBwlbIg5C88oC/3F16D4Viwgrzn2or/UN1cw+n
	 EBavwqNQ1bIHbD0CBDAe6Y5Eki7fcq3S35zZPuvsAuz1Fhr2wtpC6DpBK9cLlgbybUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGyKVxcI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D85606A32D;
	Fri, 18 Dec 2026 12:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGyKVxcI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54C4A1F000DA;
	Fri, 18 Dec 2026 12:21:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596475;
	bh=Jo23aPf9oseJxpEWZDh5hq6VR3+WDByNIMbjA6tPVXw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bGyKVxcIqy+u47kNfpmYzUKtIIDI3fQrMnmi1y4ehDo7YBTHMifkLNE7mhR6o2obF
	 okkGsPvnbR+4satyRQMPS90lEeUo7xnVbpJ+sbHNxnn+CqtcMrDJ7Yf9QjUun4Me6v
	 LeObeWXoIiKedOuDz/+bpaVHGpcl4YPmloavmSmj5u4IH4XTfpLrsyuxz0N35BGmaF
	 uFIJoZK3CC5vcqBl1N4qVrcn4i0guRwMfiZkeSMbgccIJSunLuz1DymsT8rCZy88Vk
	 ZwLOSkERXEiMTMx6lNHi82cdXEYJLCaBlGPwqgxD6QBm3XvTsmGs/QNeupcneDX2G/
	 vz72d+x5nFPFQ==
Message-ID: <sashiko-outbox-277586@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] module: make MODULE_DEVICE_TABLE({of,acpi}, ...) a
 no-op when CONFIG_{OF,ACPI}=n
Reply-To: sashiko-reviews@lists.linux.dev
To: "Victor Chernyakin" <chernyakin.victor.j@outlook.com>
Cc: linux-modules@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <SN1PR12MB25280156A5E882AD220B9E63A55C2@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB25280156A5E882AD220B9E63A55C2@SN1PR12MB2528.namprd12.prod.outlook.com>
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
Date: Fri, 18 Dec 2026 12:21:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] module: gating OF device tables solely on CONFIG_OF breaks ACPI
  PRP0001
--

commit 60171759c55ffac8ef1eaed448253e1fe815c2c0
Author: Victor Chernyakin <chernyakin.victor.j@outlook.com>

module: make MODULE_DEVICE_TABLE({of,acpi}, ...) a no-op when CONFIG_{OF,AC=
PI}=3Dn

This commit changes MODULE_DEVICE_TABLE() to annotate the alias with
__maybe_unused instead of __always_used when CONFIG_OF or CONFIG_ACPI is
disabled, allowing the compiler to drop unused device tables.

> diff --git a/include/linux/module.h b/include/linux/module.h
> index ea191558ba337..81cabd2f9f1ab 100644
> --- a/include/linux/module.h
> +++ b/include/linux/module.h
> @@ -251,10 +251,20 @@ struct module_kobject *lookup_or_create_module_kobj=
ect(const char *name);
>  	__PASTE(type,			\
>  	__PASTE(__, name))))))
> =20
> +/* Evaluates to __maybe_unused if cond evaluates to 0, __always_used oth=
erwise.
> + * Modelled after the implementation of macros like __and() in kconfig.h.
> + */
> +#define __used_if_placeholder_0 0,
> +#define __used_if(cond) ___used_if(__PASTE(__used_if_placeholder_, cond))
> +#define ___used_if(cond) __take_second_arg(cond __maybe_unused, __always=
_used)
> +
> +#define __is_device_table_enabled_acpi	IS_ENABLED(CONFIG_ACPI)
> +#define __is_device_table_enabled_of	IS_ENABLED(CONFIG_OF)
> +
>  /* Creates an alias so file2alias.c can find device table. */
>  #define MODULE_DEVICE_TABLE(type, name)					\
>  static typeof(name) __mod_device_table(type, name)			\
> -  __attribute__ ((used, alias(__stringify(name))))
> +	__used_if(__PASTE(__is_device_table_enabled_, type)) __alias(name)

[Severity: High]
Does gating __is_device_table_enabled_of solely on CONFIG_OF break module
autoloading for ACPI PRP0001 devices when CONFIG_ACPI=3Dy and CONFIG_OF=3Dn?

With CONFIG_OF disabled, the compiler drops the static __mod_device_table
alias, so file2alias.c no longer emits of: modaliases.  ACPI still uses
PRP0001 matching without CONFIG_OF: __acpi_device_uevent_modalias() emits
of: modaliases and acpi_driver_match_device() matches drv->of_match_table.

Drivers like drivers/hid/i2c-hid/i2c-hid-acpi-prp0001.c rely on
MODULE_DEVICE_TABLE(of, ...) on ACPI-only systems, so this regression
prevents udev from autoloading them.

Using __or(IS_ENABLED(CONFIG_OF), IS_ENABLED(CONFIG_ACPI)) for
__is_device_table_enabled_of would keep PRP0001 autoloading working while
still expanding to a single 0 or 1 token for __used_if().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/SN1PR12MB25280156A5=
E882AD220B9E63A55C2@SN1PR12MB2528.namprd12.prod.outlook.com?part=3D1
