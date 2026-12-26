Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798310771;
	b=hF8ALFxAg+pld/h2SZKFV6/RI0TvTzNscaged4kby6t8EdxWHu2CqSiq3CZRPH6tJQ+7
	 92bjYuhiuBFgcdfJuSFYAHdKlNnwe1H29961zCoH0TVhHSWtiHlWw2SpThhqhT9EIiLgg
	 XRfIUGxx4I47rrKwoB06aKZElJFdCR7RtmhEKYI5L5Fq/4ZsQY0tDhZZVpAdhzAgeB9cI
	 35VFngPjnUBcH4EAbAIE8zJVXc7+3w4y+KX5VOmk62KQbrLUSRU5JM0cxyhWhDKTMdYci
	 57JNg46/BE6GeOJgs3/rvaYHFcpq2pmGpCbLq3oWr5vmPhugsxsBawvMvvt4n/FOSeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310771;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IpaQpYajL5T0342VoLxgneOoh4YUzuH90LMCrhfwbQs=;
	b=ItMRTb4/+6TsyGB+fjJPSakQWTo28hViMg3A1tnL50bok7i9cHm8F9TY7nbAQbJC2ZKp
	 tnHOcdJkKRTDMZ1/xQTDqf6BEzYkLG+zWOQvfLxdtkxaRY1iZgy5puai7fCNI81NGek9s
	 LFA+zvwW447mQBW+eLqWvGjq1lWT9ktvYZO62ozYTK3TCEExlJ8RZk+oq4KIL0EwckJ5V
	 Y171kYL2jm2DD64G02XwWT7JDauQ91Ie9Ag9ivuUrOX0l6JF/IFawWjW3ndZmW14VaXRT
	 +0qgjgHG2AcRzmCdklev3OPxpvY9zb1aS0cjFXNMCviAfFOJB00AB3qe40SIy+m0Sfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCfupCPF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA7A6606A31A
	for <linux-modules@vger.kernel.org>; Sat, 26 Dec 2026 18:46:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCfupCPF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59CCA1F000DA;
	Sat, 26 Dec 2026 18:46:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798310770;
	bh=IpaQpYajL5T0342VoLxgneOoh4YUzuH90LMCrhfwbQs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VCfupCPFtP7yHn8sjHAzZa0YHvUMh7TUnQxbUTvlWEKdQSjWdZG3J/LdN8S4SiXhe
	 C13uTVvVUK+AW+dAoa3hgGgKGomHdIIITo8JGbRLW6mu8MKtBBAq//DSy8cxHOsT0W
	 R5SpbFEI9Z1qh72aajNz5CA98YCY+4xUAroXF3QbZC8zLxYf4XKM4/GXkCgjHS1RcR
	 o0jhDdtzNOyQZVQkMz/qA2WZQj5bGEfNCV6E63ROY1fCgElZG8esaBFjbkCcMOs/zd
	 YilPrIznMDZDGvuw6rQIS+uxnHmw2Q5KHZvnuNcvRl9ymyCv9rb5BVIj/ZcJxl6PQ/
	 J2t0Pg5d8G4mA==
Message-ID: <sashiko-outbox-289186@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/6] checkpatch: generalize linker script exceptions
 to *.lds.h
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: linux-modules@vger.kernel.org, "Petr Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261226-vmlinux-lds-v3-6-245fba1c80de@gmail.com>
References: <20261226-vmlinux-lds-v3-0-245fba1c80de@gmail.com>
 <20261226-vmlinux-lds-v3-6-245fba1c80de@gmail.com>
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
Date: Sat, 26 Dec 2026 18:46:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] checkpatch: destructive s///ge on $line in process() for
  *.lds.h files
--

commit 3cc1ff04a7d8c7438c6c6b4bbd2e0790e22b3bf7
Author: Jim Cromie <jim.cromie@gmail.com>

checkpatch: generalize linker script exceptions to *.lds.h

This patch introduces $is_linker_file to match *.lds.h and uses it across
the four linker script special cases in scripts/checkpatch.pl.

> diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
> index 2e43deadc4a2e..b37b52ede8cff 100755
> --- a/scripts/checkpatch.pl
> +++ b/scripts/checkpatch.pl

[ ... ]

> @@ -6187,7 +6188,7 @@ sub process {
> =20
>  # check for line continuations outside of #defines, preprocessor #, and =
asm
> =20
> -		} elsif ($realfile =3D~ m@/vmlinux.lds.h$@) {
> +		} elsif ($realfile =3D~ /$is_linker_file/) {
>  		    $line =3D~ s/(\w+)/$maybe_linker_symbol{$1}++/ge;
>  		    #print "REAL: $realfile\nln: $line\nkeys:", sort keys %maybe_linke=
r_symbol;
>  		} else {

[Severity: Medium]
Does widening this branch expose all non-vmlinux *.lds.h headers to
destructive substitution on $line?

With "use warnings;" enabled, post-incrementing an unseen entry in
%maybe_linker_symbol returns undef.  That emits Perl uninitialized-value
warnings, erases first-seen words, and replaces repeats with digits; since
process() uses "foreach my $line (@lines)", @lines is mutated in place too.

Downstream checks in process() then see mutilated text and silently miss
violations, while offset-based slicing against $rawline (such as under
--fix string handling) can corrupt edits.

Because this branch is chained as an elsif on the #define check, *.lds.h
files also bypass the line continuation check in the else branch.

Collecting symbols with a separate "while ($line =3D~ /(\w+)/g)" loop
outside the if/else chain would avoid the warnings, preserve $line and
@lines, and keep the line continuation check working.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-vmlinux-ld=
s-v3-0-245fba1c80de@gmail.com?part=3D6
