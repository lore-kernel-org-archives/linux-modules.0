Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548522;
	b=xIETBX31+GhD46BoKxTi9TnrhYOfku4TkJQlrlekLinsNkP3ZeNzijuMcg4xI5Y5v+2v
	 yuMIVKwdQDKJ1XJgcW41mfS1T1w3rZWtkAddOJ/idg15AXt0IjR11PA50Spb9v49ST5oH
	 MBKWHyCLhNquRB3KfavU+b3jlkFsErW9MoX8P/E5ez49nP7fHjX6nh/DWtT8a3Uay44ae
	 SOW+2z5i1YUVQ6/7ynfyY4MU9R0KUTWhvvq8U8Tlw+NKm3RiwNpkiY2CxLTBklrVL945d
	 Ym8E/B+8QUi59a01+QFTPEAYIwEhnO/H6RQ249KNGItd5f5L++m2nKpZh7Ng/q2eJLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548522;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zEdFDhUVlvK6xf242jNEjw36TmBwf0F0KTaUMpmZzWA=;
	b=abh2zMdLWVV1iCaUKLGPFdfqqLTGw/K84Kc3rLv10mpvQhPA/ohZ5123NBdNKsuXYsBc
	 +tX9R4xJacLqSOn7YdO0NdspAKvzFK53d//75ceYvgXR8HDD+IHV7xpw1/eIUUkCO14KT
	 dugjpTvSW16BiDGkGP1+glTzeTr9afEPL76UP2y8dh6Kgh/1A5x6++/UAJjYehLrWR/fV
	 GSvVwEFdBPFYF0pVGCamqKOvRbRUAOLsve2EO+EErsodhQvdBh6HKmZMYgeyE7k5b7Uvv
	 4Rt6/EjfbwuWtmxmGo1X+Grsmsq1jv+jEwLvKmrJFxSmWbusoyECH7o5oSz9gzUB6QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJE1syUe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 422E2606A682
	for <linux-modules@vger.kernel.org>; Tue, 29 Dec 2026 12:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJE1syUe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AD2A1F000D9;
	Tue, 29 Dec 2026 12:48:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548522;
	bh=zEdFDhUVlvK6xf242jNEjw36TmBwf0F0KTaUMpmZzWA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=aJE1syUe+xFGqScmTM+x7Fxwsjjq2tPtcNAoe1hCtQoWd6NeNKUOsr4hee8dKqAMG
	 oOlavVBg2QmzhodC2AyVwu4nxw/6DPl008yi0OcdBfbSOQ7JvsJnG0MDJ2ys3ufXGK
	 wm7dphr0djb2RxzfZlm9I0PPTlZ6M3pXeV6oKFYw5q7Xi3WNtQU9xRH92Z2WJdlvnT
	 F4TWZUDMvp+xX7cdzJnd1MiFInzd568tITqlCe2xTqZjE002PI9xTdQBiiQOplbGy2
	 XhoodyqVVIHxwgusR0VAWmMtI9A2vvoa1nJxlr2CGQAjfj+UTIXGW0PZMJ5xo7yI5G
	 1LMbC5w81wbAg==
Message-ID: <sashiko-outbox-291534@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] params: Fix a module_kobject leak when
 lookup_or_create_module_kobject() fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petr Pavlu" <petr.pavlu@suse.com>, linux-modules@vger.kernel.org
In-Reply-To: <20261229123803.622158-1-petr.pavlu@suse.com>
References: <20261229123803.622158-1-petr.pavlu@suse.com>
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
Date: Tue, 29 Dec 2026 12:48:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] params: slab UAF in module_add_driver() via kfree() in
  module_kobj_release()
--

commit 376f1cda60f6ddee637f0bc342e86123366dbb38
Author: Petr Pavlu <petr.pavlu@suse.com>

params: Fix a module_kobject leak when lookup_or_create_module_kobject() fa=
ils

This commit updates module_kobj_release() to free standalone module_kobject
instances belonging to built-in modules when mk->kobj_completion is NULL.

> diff --git a/kernel/params.c b/kernel/params.c
> index 8b25133fed242..49d8252782528 100644
> --- a/kernel/params.c
> +++ b/kernel/params.c
> @@ -932,8 +932,15 @@ static void module_kobj_release(struct kobject *kobj)
>  {
>  	struct module_kobject *mk =3D to_module_kobject(kobj);
> =20
> +	/*
> +	 * Loadable modules embed the module_kobject in struct module, so signal
> +	 * mod_kobject_put() that the module can now be freed. Built-in modules
> +	 * allocate it separately, so free it directly.
> +	 */
>  	if (mk->kobj_completion)
>  		complete(mk->kobj_completion);
> +	else
> +		kfree(mk);
>  }

[Severity: Medium]
Can freeing mk here cause a slab use-after-free in module_add_driver()?

lookup_or_create_module_kobject() does not serialize lookup and creation, a=
nd
kobject_init_and_add() adds mk->kobj to module_kset before initialization
finishes.  module_add_driver() stores mk in drv->p->mkobj and drops its
kobject reference before using mk:

CPU0                                    CPU1
lookup_or_create_module_kobject()
  kobject_init_and_add(&mk->kobj, ...)
    kobj_kset_join(&mk->kobj)  [kref=3D1]
                                        module_add_driver()
                                          lookup_or_create_module_kobject()
                                            kset_find_obj()    [kref=3D2]
  sysfs_create_file() fails
  kobject_put(&mk->kobj)       [kref=3D1]
                                          drv->p->mkobj =3D mk
                                          kobject_put(&mk->kobj) [kref=3D0]
                                            module_kobj_release()
                                              kfree(mk)
                                          sysfs_create_link(..., &mk->kobj)
                                            <-- use-after-free

Once mk is freed, sysfs_create_link() -> sysfs_do_create_link_sd() reads
target_kobj->sd from freed slab memory.  If the link succeeds before release
runs, module_create_drivers_dir() can also write mk->drivers_dir and leave a
dangling drv->p->mkobj for module_remove_driver().

Separately, if kernel_add_sysfs_param() hits this race and allocates mk->mp
and mk->mp->grp.attrs before dropping the last reference, freeing mk here
leaks those allocations.

Serializing lookup and creation in lookup_or_create_module_kobject(), or
holding the kobject reference across module_add_driver() until
module_remove_driver(), would prevent mk from being freed while still in us=
e.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229123803.6221=
58-1-petr.pavlu@suse.com?part=3D1
