Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359079;
	b=L6zhqNceFDZ2FV96inL6YfTRd0npVxNQ8gsGoyKCQR6BkiEAfmNdz9TKEiWFT7Z4RxHY
	 ND20MRnVx7vdSSmegGGuvYrFPjtrwIErtjlLc6Ltl1XZ3m5IPS4lbikcZdYEXSq9ng11E
	 WHHVK37lxYOJZqUfYDXMA2vp7Bvit97tyXzwm+Gmo8UKEZmNy469a+pAj34g6+m0p3tJC
	 S3PkED41/cXhWhpckHC47kN1e+ajpHlqHklpT/iMc9d0yVBeAvoXyw62nbBKWXf1UFczF
	 o7yk/2+klaT9GxxqqH/3Upa80Pz8c4stR5MSY6s5lBHxDqhxmPxxrfH8R0X8f/MuylQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359079;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YBZbMqlOrTQlw9bc8LtnUGxeT2OymNewHOO14JjNcws=;
	b=1fjQmlgXxCnTNaQNJsGSoe2XplJwiqNf14E/hovyefii6hkcg4dlvJz1v7ZzCoMki97q
	 spjDaCsZoZGcwvrzWE8Vzq7tTY/c/J86OX4v0Yv2GBnPmYB6YkHjVXrxmf88NaJu/iTwv
	 jyri9yF1XXwDUM0e8rzOF1En1xPILH43zdcZz2NIQxDwTNU8HaaYzLO9+6DmB8OUDl6Ib
	 scpebe6ccxFr6vy8zlZyMEBZgch0FpJHQG9s3PqiwyibYesp5THr0N2uMUgrr7HCwGi7b
	 3sTR82G80s+811RNu7UUuDTaxSDVaVvCrU9FY11yWdei2zlYy1YRyoZM7t6tbtfsbWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=es53N4H0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B705606A31D;
	Tue, 15 Dec 2026 18:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=es53N4H0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B8871F00936;
	Tue, 15 Dec 2026 18:24:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359078;
	bh=YBZbMqlOrTQlw9bc8LtnUGxeT2OymNewHOO14JjNcws=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=es53N4H0CZXoqIegu6HN2kFQI0ZlrpFuAFaR2KDlJ7IOXczx918V6/nhVchW1OfC6
	 TxLEEuOAXdrynVtoIxtkrEkx3lQ84dCiDlwrp4VrV31w72T5uXJpcEysPRztIF0uAh
	 quWic8AVAmND9eSSBZvKAEtoKtmx0kawTZww9SnaTTANidcvDfuW+dtuN1lEY4BmHa
	 3PWC0Xv9sqvKLcTcvb8aZzgStiTvQfsc2GPmB+kD+lZJ0VqeVw9O479Y9YSPFLlXUQ
	 LTtEdl+DIXwkKmY29RNpDQTe+x9+MRnXetdufwsiIqw4u/sJMp0iyCtRVByYNESKs7
	 +w4ffMzo9ueRg==
Date: Tue, 15 Dec 2026 12:24:37 -0600
From: Lucas De Marchi <demarchi@kernel.org>
To: Petr Pavlu <petr.pavlu@suse.com>
Cc: Luis Chamberlain <mcgrof@kernel.org>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Shuah Khan <shuah@kernel.org>, Aaron Tomlin <atomlin@atomlin.com>, 
	linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests: kmod: Remove the kmod binary and version
 checks
Message-ID: <ayGEKhyljBfIN7B5@rpl>
References: <20261215142518.11252-1-petr.pavlu@suse.com>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261215142518.11252-1-petr.pavlu@suse.com>

On Tue, Dec 15, 2026 at 03:24:46PM +0100, Petr Pavlu wrote:
>The kmod selftest checks that the kmod utility is present and that its
>version is 20 or higher. The version is parsed using
>"kmod --version | awk '{print $3}'". However, "kmod --version" prints two
>lines: the kmod version and a list of compiled-in features. Because awk
>prints the third field of every line, the result also includes a spurious
>feature if more than two are reported. The version comparison then fails
>with:
>
>  ./kmod.sh: line 119: [[: 34.4
>  +ZLIB: arithmetic syntax error: invalid arithmetic operator (error token is ".4
>  +ZLIB")
>
>The version parsing could be easily fixed, but kmod 20 was released back in
>2015, so the check is no longer very useful. Checking for the kmod binary
>itself is then unnecessary as well because the test only invokes modprobe.
>Therefore, remove both checks.
>
>Signed-off-by: Petr Pavlu <petr.pavlu@suse.com>
>---
> tools/testing/selftests/kmod/kmod.sh | 19 -------------------
> 1 file changed, 19 deletions(-)
>
>diff --git a/tools/testing/selftests/kmod/kmod.sh b/tools/testing/selftests/kmod/kmod.sh
>index 7189715d7960..77b6b1ce14a2 100755
>--- a/tools/testing/selftests/kmod/kmod.sh
>+++ b/tools/testing/selftests/kmod/kmod.sh
>@@ -104,25 +104,6 @@ test_reqs()
> 		exit $ksft_skip
> 	fi
>
>-	if ! which kmod 2> /dev/null > /dev/null; then
>-		echo "$0: You need kmod installed" >&2
>-		exit $ksft_skip
>-	fi
>-
>-	# kmod 19 has a bad bug where it returns 0 when modprobe
>-	# gets called *even* if the module was not loaded due to
>-	# some bad heuristics. For details see:

I believe it, but can't see :)

glad it's fixed for a long time. We do have stable releases now and distros
have always backported fixes, so it was always odd to check for version.

Reviewed-by: Lucas De Marchi <demarchi@kernel.org>

thanks,
Lucas De Marchi


>-	#
>-	# A work around is possible in-kernel but its rather
>-	# complex.
>-	KMOD_VERSION=$(kmod --version | awk '{print $3}')
>-	if [[ $KMOD_VERSION  -le 19 ]]; then
>-		echo "$0: You need at least kmod 20" >&2
>-		echo "kmod <= 19 is buggy, for details see:" >&2
>-		echo "https://git.kernel.org/cgit/utils/kernel/kmod/kmod.git/commit/libkmod/libkmod-module.c?id=fd44a98ae2eb5eb32161088954ab21e58e19dfc4" >&2
>-		exit $ksft_skip
>-	fi
>-
> 	uid=$(id -u)
> 	if [ $uid -ne 0 ]; then
> 		echo $msg must be run as root >&2
>
>base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
>-- 
>2.56.1
