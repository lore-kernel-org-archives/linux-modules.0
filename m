Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798311086;
	b=WmfAFEFrC2VR+4j8aaxI9oC0kjAzkZNv2oX0HJWkFnErSQvSG7yBmhwutLr6+0F9oxuk
	 aB+fyamwUk58JLd0U/ktHJV4RC+lxkqccdy72hRAQI9zPb2wd2uv5kKPhbkxqgY6121TY
	 MMc+t8QzdkMk/gOQnNEoLHllmfEsKcSRYAJvohpaT3PM7LVR5LHjvUe8TE2UBaiZKwLtE
	 rM4RKHkiHMZi6jg1+hbcSGATWVbqZwsj+xTRIjnFj006u67V+mAuEz3+8BopchPD+dS1W
	 Z5guP28BThUF/m8rEF+Dae5RZ78cTJZ9QcfROpEVaiXeftbyFRjF5reAr2GRI9UYTKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798311086;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+RQOzphAvhPHgCv1HUuR4mSoY490JbVvz0ZgN9jX6qE=;
	b=hwIY49krhhpun/HVu7jYxQTXSzvSgdcStRjMBOkXYuug+SR6OEoPpb2uJpcG/il0b6u4
	 XDLOUPEduSBsAYRgiPqchLdj0QD/sd+RwVHlCNwojQqkgvdSMmYPTpQVtbbc0iZtGyZfI
	 zWQ3Evb3i95VDmdOshgGxC9iOzYbLTbf+DfzPFhmJZyYga2ieK0TLjujfpybNZz2KimXi
	 yfoVt2wQlTx1DBcVXm7thCUagjrb64xQGa3Kkel2Kkr2yO8MeDxr+/61Qw2MIUCZNjzNV
	 utjPrnesZjCHHwr5s2Iel+QzSL34epEkoKYoQbLDLIbHS0r4oryaDtY9PBUgaRX28QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNR2SiHl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84605606A31A
	for <linux-modules@vger.kernel.org>; Sat, 26 Dec 2026 18:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNR2SiHl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 273FF1F000D9;
	Sat, 26 Dec 2026 18:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798311086;
	bh=+RQOzphAvhPHgCv1HUuR4mSoY490JbVvz0ZgN9jX6qE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PNR2SiHlCdy5IntBcPCiWaX5dN65vwpckmud6eixJv+rMfVQfQu42sdpwWd49y7A+
	 4TTFVIaQJ2nsj5i11BZlfif1cAaNUP3+AHbcDyNcEoQFtzx8xpg5PI7IjlZB1clypU
	 /kQm6TKBy943E9J2BCUwmGza4fI69qLol/YFEsU3eMBMTFcrHGxs/EVJqwKuyz5G97
	 U+pHnsom2PVoLp3OE4MdIoYeD8kSLHBklSkVBcBN7Du0tBK2JDfpTBfmjQFbiVdJMY
	 1y30ksl0w5WANMSfKwmHMJAz7lCj9s//z9g1jiZ7xVbJ6ei3Gj5BcIVwGhXgy7xEIp
	 +t7ntmqnboymA==
Message-ID: <sashiko-outbox-289187@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/6] vmlinux.lds.h: enforce ALIGN(8) in
 BOUNDED_SECTION_* macros
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: linux-modules@vger.kernel.org, "Petr Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261226-vmlinux-lds-v3-3-245fba1c80de@gmail.com>
References: <20261226-vmlinux-lds-v3-0-245fba1c80de@gmail.com>
 <20261226-vmlinux-lds-v3-3-245fba1c80de@gmail.com>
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
Date: Sat, 26 Dec 2026 18:51:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] vmlinux.lds.h: inner ALIGN(8) pads unaligned standalone
  output sections
--

commit 780f324259de6a2d24bb5f3e47905f47afc7e1bf
Author: Jim Cromie <jim.cromie@gmail.com>

vmlinux.lds.h: enforce ALIGN(8) in BOUNDED_SECTION_* macros

This commit emits . =3D ALIGN(_ALIGNED_); inside the BOUNDED_SECTION_*
linker macros with a default alignment of 8, and adds _ALIGNED variants
for sections with explicit non-8-byte alignment.

Link: https://lore.kernel.org/lkml/177402491426.6181.12855763650074831089.b=
4-review@b4/

> diff --git a/include/asm-generic/bounded_sections.lds.h b/include/asm-gen=
eric/bounded_sections.lds.h
> index 3c89f914b0f37..fff1a6ac19592 100644
> --- a/include/asm-generic/bounded_sections.lds.h
> +++ b/include/asm-generic/bounded_sections.lds.h
> @@ -2,19 +2,30 @@
>  #ifndef __ASM_GENERIC_BOUNDED_SECTIONS_LDS_H
>  #define __ASM_GENERIC_BOUNDED_SECTIONS_LDS_H
> =20
> -#define BOUNDED_SECTION_PRE_LABEL(_sec_, _label_, _BEGIN_, _END_)	\
> +#define BOUNDED_SECTION_PRE_LABEL_ALIGNED(_sec_, _label_, _BEGIN_, _END_=
, _ALIGNED_) \
> +	. =3D ALIGN(_ALIGNED_);						\
>  	_BEGIN_##_label_ =3D .;						\
>  	KEEP(*(_sec_))							\
>  	_END_##_label_ =3D .;
> =20
> -#define BOUNDED_SECTION_POST_LABEL(_sec_, _label_, _BEGIN_, _END_)	\
> +#define BOUNDED_SECTION_PRE_LABEL(_sec_, _label_, _BEGIN_, _END_)	\
> +	BOUNDED_SECTION_PRE_LABEL_ALIGNED(_sec_, _label_, _BEGIN_, _END_, 8)
> +
> +#define BOUNDED_SECTION_POST_LABEL_ALIGNED(_sec_, _label_, _BEGIN_, _END=
_, _ALIGNED_) \
> +	. =3D ALIGN(_ALIGNED_);						\
>  	_label_##_BEGIN_ =3D .;						\
>  	KEEP(*(_sec_))							\
>  	_label_##_END_ =3D .;
> =20
> +#define BOUNDED_SECTION_POST_LABEL(_sec_, _label_, _BEGIN_, _END_)	\
> +	BOUNDED_SECTION_POST_LABEL_ALIGNED(_sec_, _label_, _BEGIN_, _END_, 8)

[Severity: Medium]
Does putting . =3D ALIGN(8); inside BOUNDED_SECTION_* break standalone
output sections that lack an outer . =3D ALIGN(8);?

In GNU ld and LLD, . =3D ALIGN(N); inside an output section body does not
raise the section's start alignment (sh_addralign).  The linker starts
the section at the maximum alignment of its input sections, or 1 if
empty, and advances the location counter inside the body.

Several standalone sections in include/asm-generic/vmlinux.lds.h
(.pci_fixup, __param, __modver, __kcfi_traps, and .printk_index) and
.con_initcall.init in arch/microblaze/kernel/vmlinux.lds.S and
arch/um/include/asm/common.lds.S lack outer 8-byte alignment.

When .pci_fixup is empty (CONFIG_PCI=3Dn) after 1-byte-aligned .rodata1,
inner ALIGN(8) advances dot and forces a non-empty SHT_NOBITS section
in RO_DATA.  This splits PT_LOAD segments on arches without explicit
PHDRS (such as arm64 and riscv) and marks its symbols as b in kallsyms.

For non-empty 4-byte-aligned sections like __kcfi_traps starting at
4 mod 8, sh_addralign stays 4 and inner ALIGN(8) inserts 4 bytes of
leading padding before __start___kcfi_traps, breaking sh_addr =3D=3D
__start_* and contradicting the commit message.

Adding a matching outer . =3D ALIGN(N); or output-section header ALIGN(N)
on each standalone section wrapping BOUNDED_SECTION_* avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-vmlinux-ld=
s-v3-0-245fba1c80de@gmail.com?part=3D3
