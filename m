Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798310585;
	b=i4858jxo52kRMGjTCSeTGBdKoc6gF2IE/2JlH0ib5NXuacCEF3Q2YAlIw7MHC7+cUvd/
	 1QUMJkSN0tVY45xQqeYCYtJtEasq5v1I9TZtwNWtgtuuQbhyx0ZrgbFIaZqlPskpwbYP+
	 JPx9u05QQgUNi2vz7oGq3S8mS0rrKAbdJRGNr3YbGjODbydJTolRHEOmPacBFGDSn2c9w
	 TJnWisDAYHOY0JUKL8hC/eJsSAoyspPku4efGMf79JnzvR2vahw0aP2QeRa4kiW95iyfX
	 mMvK1jDwoJCQY3EuhxSPrYPOoUnPntISUu04x1rJCPBLnSf9LkzTLhTfRrWrrQyvHKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310585;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xYQM3agiyEYi4If++Qt/ka6wp2pFgWH2Mb2nxGlTOvg=;
	b=GThVJXQ8YRtuvby18IZmmDQ4Hqz0cdyC+b1LSSuTlHUjXBVbSFjHYKVNOJeYsmyqlfwp
	 H+fePgBO3g5UkukGbzgoslS7oTbuYvu7VExtEMUKlO77yoZH5eEewWmIeAM1R0HjFljRH
	 wPGrDtwbCy2d9wJa7uP+LqeDDRpURVc8wDyFeba7OkRXNSCZyGwoV6XF4dR/oe9zFib0C
	 1qays7FVCHy1DbZSQ4siKkTFeWC9sFWZuONE8x3KIy/klrvfM6/9CepeiItW3UUtJBXZJ
	 0aPl13M627grIL3+cPze1521niAA2Sz1yieZgKXdXLcYNQpV01nTyh+4jjaHApH95KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVDByndZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9045A606A31A
	for <linux-modules@vger.kernel.org>; Sat, 26 Dec 2026 18:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVDByndZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E4EE1F000D9;
	Sat, 26 Dec 2026 18:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798310585;
	bh=xYQM3agiyEYi4If++Qt/ka6wp2pFgWH2Mb2nxGlTOvg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NVDByndZn/ln5S4evOdDb9Mi9ba4Hi83QeFk4hW7DNOJBpgDWopBE2oRnSGAO0gM+
	 5gnH2I8RDxDj253NycdxvRL1gVC2s2+csx7lDemv0pFNgDPzyXSkO9y6XD2PimHYKb
	 23aqhmOoDSs0mOjjDkYMNUMYqc0PZq0SBMtG1C5ircDmQjFkevD9X/TE9IiG6vOUgf
	 StB4GDGJ3bkfB5xbl18xkYKqO8VgJ6PvFWHwjoC176jhy6lJH77DqkIVsdaqwuAizh
	 Guv7Z0blO6QPzgX4S169urqKN2VvQnwOvjNTpNDLqAwuDolEL5hxPjWaMEf4oWVN2S
	 tmpoeI2OzdnbQ==
Message-ID: <sashiko-outbox-289181@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/6] vmlinux.lds.h: remove redundant ALIGN(8)
 directives
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: linux-modules@vger.kernel.org, "Petr Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261226-vmlinux-lds-v3-4-245fba1c80de@gmail.com>
References: <20261226-vmlinux-lds-v3-0-245fba1c80de@gmail.com>
 <20261226-vmlinux-lds-v3-4-245fba1c80de@gmail.com>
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
Date: Sat, 26 Dec 2026 18:43:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] vmlinux.lds.h: INIT_SETUP() keeps duplicate
  ALIGN(initsetup_align)
--

commit c0c0ba80be03735026b318e9e6f0029761da06fa
Author: Jim Cromie <jim.cromie@gmail.com>

vmlinux.lds.h: remove redundant ALIGN(8) directives

This commit removes explicit . =3D ALIGN(8); directives before naked
BOUNDED_SECTION_* macro calls in include/asm-generic/vmlinux.lds.h, since
those macros now enforce 8-byte alignment themselves.

> diff --git a/include/asm-generic/vmlinux.lds.h b/include/asm-generic/vmli=
nux.lds.h
> index 8db449a31b29d..aff2a57daede8 100644
> --- a/include/asm-generic/vmlinux.lds.h
> +++ b/include/asm-generic/vmlinux.lds.h

[ ... ]

> @@ -994,12 +982,10 @@
> =20
>  /* Alignment must be consistent with (kunit_suite *) in include/kunit/te=
st.h */
>  #define KUNIT_TABLE()							\
> -		. =3D ALIGN(8);						\
>  		BOUNDED_SECTION_POST_LABEL(.kunit_test_suites, __kunit_suites, _start,=
 _end)
> =20
>  /* Alignment must be consistent with (kunit_suite *) in include/kunit/te=
st.h */
>  #define KUNIT_INIT_TABLE()						\
> -		. =3D ALIGN(8);						\
>  		BOUNDED_SECTION_POST_LABEL(.kunit_init_test_suites, \
>  				__kunit_init_suites, _start, _end)

[Severity: Low]
Should INIT_SETUP() in include/asm-generic/vmlinux.lds.h also drop its
leading . =3D ALIGN(initsetup_align); directive?

include/asm-generic/vmlinux.lds.h:INIT_SETUP()
#define INIT_SETUP(initsetup_align)					\
		. =3D ALIGN(initsetup_align);				\
		BOUNDED_SECTION_POST_LABEL_ALIGNED(.init.setup, __setup,	\
						   _start, _end, initsetup_align)

BOUNDED_SECTION_POST_LABEL_ALIGNED() already emits . =3D ALIGN(_ALIGNED_);
as its first statement, and INIT_SETUP() is invoked inside an open output
section with no intervening section header.  Keeping the outer directive
leaves a duplicate alignment statement in the expanded linker script.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-vmlinux-ld=
s-v3-0-245fba1c80de@gmail.com?part=3D4
