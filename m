Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055323;
	b=OqVyk7vrRd5QMFAPaYkBN1o8zr5CD/kM2QeV8AAKTfGiXG694oEzQAuoeb9QFXoED4nm
	 AcUDGvpej7he2GiRIcsTw0JGrhHNTcwWh4NWjf+wtlem+09oOfP2yrDIiy7n45f5a2TOm
	 nnLv+nQozp4ItGswv3sils5oJbllbf5CnZdxZbHNC3kY+oI2M1q/h2duT1BIWU3m5kvEm
	 Vg7ZeRaDoAvTren6FXNjdO5tY1i4Uczlmbgi398uGvIx6660L0sCIpFUcCnF02gPx1OhU
	 mP9zrKmqQZsvvN9JhiPN0Rh/oYeF2tg4ummmYdjPBU1tY0OALIfKPJmDVGLX/H0+UAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055323;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eNUu9ZkjKluKtQKze42mL+cGZVlwBAlXDgoTClEfHuA=;
	b=dcyN3fOcv8y/NI/ur5AsIc+/UR1203C5hziee7YGqaV0L+zfPadcnBBPEj7Pe4Ak8TBs
	 laZPit6rLuozCuWD0f32w2R2GBIYb0kJs5+hXBLbQtgJwza26XsaU/h6fVILe/k+6aRfA
	 Gy2xJj0FZTcasqTuiwmmvCgwlGOnwLiS3Z6n+WTyUBHDxcJN1KeUdtKGTAx8olw+TjobG
	 F6SVfkSCHfsndmfFWJ8qcFth9C3a4y7jee7ZOvtSf5ZrGYyRnvd6zO59x97Mj/jK9vGeP
	 RefHoBMZemiDk5kLqSt1K1ElHsF1JrFZikur4bgNgU2ZKOKSqf3SznYDmuxUNUKPs1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atomlin.com;
	spf=pass smtp.mailfrom=atomlin.com;
	dkim=pass header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=gYuGEamH;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=ooKcLX2T;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF1D9606A320
	for <linux-modules@vger.kernel.org>; Mon, 30 Nov 2026 16:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF1D9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atomlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atomlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=gYuGEamH;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=ooKcLX2T
DKIM-Signature: a=rsa-sha256; b=gYuGEamHx3ixOteqzm/I5/4POzvXpnAmFHGYX4u6TZEKVB9BxuD/F/NxtLmmYeJqVJzmmSSk+ZuL0giOXRomKRXPuKw9z/ATbRFeeE867M4ge7xXhEC64WY38QmZcaKqUZzcO0BvK3kmB0wvl55vP2lfswkj/0moiZorcdAJmJ3KO4X4I+fOYK58NYhPd+Ddw3Tjx6Tk83kHybgl0+XAYbfqjv/b5EaUsy7M3drTPk+wqekHilnPeTbsFdEpxd0J5lLijiC7TehN3UmkjBJkkkxuEAPkz9hsmebFCDlbENn64bxxHWIP0CcL5p8X5Xw29h8UEw2ZSIaFE/638ezd9Q==; s=purelymail3; d=atomlin.com; v=1; bh=BYk5RT5KLxBh/MuYEsMm91p5gzy5Skc/CwGBL/Mz+n8=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=ooKcLX2T/LCl4XGVUXmt4fYXAKsZvZigfj1ytEBr5TG4qeDWgvGzV7kveKOuV7Er3AY/14PbBIwEq8LYQL0IWptkhm+2AQFVNww6XWrw65aiKSyXAbR9runlQAGYISZ/a/i+uqPXz8+6I17tFbF0Qo5+/Vjt39Z88S/BPL6yBYCVN+klGVNetcfYXzOpW6S6iJv2Y18C84H+7FfoBJTmEnfmcQblx9t9N19bOfgVRq9y9g52HO7uloOdb42wZcgnQSHEQ0fAu/4DLuqkq8rrPT++Oix5AQbDJ99sLXtNkEzs+6KSkPViNXwdA3OPEStpKeo9ogBLyGVW/58K0URWZw==; s=purelymail3; d=purelymail.com; v=1; bh=BYk5RT5KLxBh/MuYEsMm91p5gzy5Skc/CwGBL/Mz+n8=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: linux-modules@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1334232522;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Mon, 30 Nov 2026 16:14:48 +0000 (UTC)
Date: Mon, 30 Nov 2026 11:14:46 -0500
From: Aaron Tomlin <atomlin@atomlin.com>
To: Alejandro Colomar <alx@kernel.org>
Cc: Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	linux-modules@vger.kernel.org
Subject: Re: [PATCH] module/kallsyms: Add missing const
Message-ID: <d6ko5whapuf4zzvj3wuvau4hny7q4hsgxpvxx7tekqsctpv5jr@elhluxkt46sk>
References: <20c798e8dd466896b3302b1de8b838b037d0b22d.1795629256.git.alx@kernel.org>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20c798e8dd466896b3302b1de8b838b037d0b22d.1795629256.git.alx@kernel.org>

On Wed, Nov 25, 2026 at 06:55:31PM +0100, Alejandro Colomar wrote:
> This pointer is derived from other const pointers.
> 
> Signed-off-by: Alejandro Colomar <alx@kernel.org>
> ---
> 
> Hi,
> 
> This was found when changing some <linux/string.h> APIs to preserve the
> const qualifier in the return type.
> 
> 
> Have a lovely night!
> Alex
> 
>  kernel/module/kallsyms.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/module/kallsyms.c b/kernel/module/kallsyms.c
> index 1ff8ce857d92..65537faeb2df 100644
> --- a/kernel/module/kallsyms.c
> +++ b/kernel/module/kallsyms.c
> @@ -425,7 +425,7 @@ static unsigned long __find_kallsyms_symbol_value(struct module *mod, const char
>  static unsigned long __module_kallsyms_lookup_name(const char *name)
>  {
>  	struct module *mod;
> -	char *colon;
> +	const char *colon;
>  
>  	colon = strnchr(name, MODULE_NAME_LEN, ':');
>  	if (colon) {
> -- 
> 2.55.0
> 

Thank you Alejandro.

Reviewed-by: Aaron Tomlin <atomlin@atomlin.com>

-- 
Aaron Tomlin
