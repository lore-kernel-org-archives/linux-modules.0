Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591781;
	b=27RhjyQaKwi2VTJg4KPJB0CsibGszsR5SrwllZPlVTv45rNVRVIkK9hcCfUrZDrDzXbL
	 synfrXzD83wOi9JqOfu62hx4T/r4/Z52il19z2llbuT+Dq3HuA/gqtcdRpFnkqoBoUsg7
	 G/9pIjkNpxauX9MpSn6eFcpX4u45Ih4kSbzs4ksoDL1w47JHlx2nFPCE54zvjtN5EcHFt
	 qd5EfHo4qSs9Wu5BCrDqzJ+ADwKhjZtxl45LtLry9gYOqBxBTw2lSRoefKL/S65gqKbbZ
	 5ezVR6MRuKtH/au0tTv3BnjTyfudAqvZVBRhaQvYdz3Qtr4F4dgY7Hkm52WiiVDYnRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591781;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sgOM4sjrn5Wz83XrnC01j9spdCLsPu2A5peAMopST8w=;
	b=Pu2jkZxfUkykn7MdCYVmtZLhkeEpVMTv/uoDFzs0tRFQfm+GzaUvnPXWldiKVAvhRNdb
	 QIABdWXuu0EBSZfdGZimUuAKOph5Ws6P1et+QkAmgbJ6S/iTMKkSfF5ygpahCJrM7QD5n
	 p8liczdBQExUJkFFQEkpIEdZoToqItMzGh7Xcn7uZxQD29Q9h/umTydgZKeizsiPQ8eLu
	 TUJGFT5T0FrToonSTuhXX4VUCLwLmfpRagzMhgAtWUtpd0YlFv6OKtNP15oFuQTjimnT3
	 PZLr0RgzEDCW7bJBKd++mr9Q6I3n11A55Q4NGyZVwbFyNAQPpANFTBe5xzOIiNtYeMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UcXdMOJw;
	arc=none smtp.remote-ip=95.215.58.108
Received: from out-108.mta1.migadu.com (out-108.mta1.migadu.com [95.215.58.108])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC66606A31F
	for <linux-modules@vger.kernel.org>; Wed, 30 Dec 2026 00:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CC66606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UcXdMOJw
X-Envelope-To: linux-modules@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aCRkH4NMCGn7CuGQ0B/v2Ng1MOH0Rqbl0LHeMJX4o4o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798591778; v=1; x=1799196578;
 b=UcXdMOJwE3PuJ58tJJUEfVEPKes49LW7ce++IfhnG8x43CgYjiPHhWp/cUW4uRbJ/Vk9VNMU
 QuWNJwX2Wlv8zUrOcURqPl2GYAY4FZSZ8C83fHR6Mj6iLerRR5PGqrS5seMqXt/ugXkKhvS9rml
 Scdp67rQoh8bYlsqsR3kXTXc=
X-Envelope-To: linux-modules@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id beb15adc066e534a;
	Wed, 30 Dec 2026 00:49:38 +0000
X-Mizu-Trace-ID: beb15adc066e534a
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 00:49:39 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: petr.pavlu@suse.com
CC: akpm@linux-foundation.org, atomlin@atomlin.com, da.gomez@kernel.org,
 linux-kernel@vger.kernel.org, linux-modules@vger.kernel.org,
 mcgrof@kernel.org, samitolvanen@google.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_params=3A_Fix_a_module=5Fkobject_leak?=
 =?US-ASCII?Q?_when_lookup=5For=5Fcreate=5Fmodule=5Fkobject=28=29_fails?=
In-Reply-To: <20261229123803.622158-1-petr.pavlu@suse.com>
Message-ID: <470CFFFC-5CA7-422E-BA39-23CA12EC8017@linux.dev>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 29 December 2026 12:37:18 GMT, Petr Pavlu <petr.pavlu@suse.com> wrote:
>If lookup_or_create_module_kobject() fails to create a standalone
>module_kobject for a built-in module, it calls kobject_put() to release
>the
>allocated object, which eventually invokes module_kobj_release(). However,
>module_kobj_release() assumes that the object is embedded in a module
>struct. It only signals the module loader waiting in mod_kobject_put()
>that
>the module can now be freed. For a standalone module_kobject, the function
>does nothing and the object is leaked.
>
>Fix this by freeing the module_kobject in module_kobj_release() when it is
>a standalone object belonging to a built-in module.
>
>Fixes: 74c5b597e9c2 ("modules: better error messages when modules fail to load due to a sysfs problem.")

Cheers, 

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>

I really need to catch up on my reviewing nowadays 

>Signed-off-by: Petr Pavlu <petr.pavlu@suse.com>
>---
> kernel/params.c | 7 +++++++
> 1 file changed, 7 insertions(+)
>
>diff --git a/kernel/params.c b/kernel/params.c
>index 8b25133fed24..49d825278252 100644
>--- a/kernel/params.c
>+++ b/kernel/params.c
>@@ -932,8 +932,15 @@ static void module_kobj_release(struct kobject *kobj)
> {
> 	struct module_kobject *mk = to_module_kobject(kobj);
> 
>+	/*
>+	 * Loadable modules embed the module_kobject in struct module, so signal
>+	 * mod_kobject_put() that the module can now be freed. Built-in modules
>+	 * allocate it separately, so free it directly.
>+	 */
> 	if (mk->kobj_completion)
> 		complete(mk->kobj_completion);
>+	else
>+		kfree(mk);
> }
> 
> const struct kobj_type module_ktype = {
>
>base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
>

--- Thanks!
