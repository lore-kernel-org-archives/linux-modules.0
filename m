Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624395;
	b=pMaNGPTz5BP78BLmPCkM/oWk0s+CiEeD3ng8yrE4tEMIouQsHpbw/ia0W+7KrTdTH+m8
	 A4KGP8e6BNO7lqiXF7J67MCHkHLaxaCwDOuoSy0Bo+kcf1/BvhlbN8mEyk6xXx4V8xFWU
	 wr/TWspwV0SNSGqKZ/gn9Os5sHy0A3HXj6Jla5ncfuLVpTfjeOkNCTayD81PLTUd4V7pg
	 mH6HaCntvTbRmUO2o4UXv6bw1rf3YwqbLVX2p+1MPRd6AZn4o7ozudcfKPNuolKRqC8xL
	 C6Hlhe1FT415iOt25Pg1ln6FzKrqtOqGzbeoxNSUMoT+tfIEdHkPdXZD7OOUEvCpXow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624395;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=naCNRFp+6mYeVo6rNocPX8V5Ik0Gg6oZ+RtV9XNd2ZM=;
	b=iZfL4sq4IYBSuAxNTvBWL0JNSPU5c+h1c7DsFYcaIQD+NIUUJa2DiioDa9wi5kaMl8y+
	 3aE4aTo4t7RZDqRW3tjZejlnfskgt4Uk7AW3oiyuYxZ8/vE7HhvbuU24J5X1POayEtlPc
	 BprEJTMzkvOEAt9dlaxrVJtcB0QVDhv1CqPnVbyzeT9RqcIlZxZnRmB+o9e6Cw/Gi4fh3
	 lIMZpoIQZUi4UWj24tT3QtHHS7fVm+1ch6wn2iSgSQ+QchmI4l/8f/2LCj0uuCV288SbS
	 cK9+9xPnAAlaKCA0ZXwPnJ0Oo/1JWiyr5psPxxjzFEolw8F6gsglveSatfC47MqiSGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwqgSoKp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ACC7606A32D;
	Fri, 18 Dec 2026 20:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwqgSoKp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA7811F000D9;
	Fri, 18 Dec 2026 20:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624394;
	bh=naCNRFp+6mYeVo6rNocPX8V5Ik0Gg6oZ+RtV9XNd2ZM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YwqgSoKpr4sSm9tVzz4BZKKeaUVuUWooXn24vJSTxyrOv3AEHmcuEIVXOmltp7LsE
	 CdiXaC/YwqxjDkuQcxDBrFI6sw16voyqUJNc8Md8CRSv+VS56ht8nl7CsqCXbgJ8Ue
	 JdMQRZJcX470DZP7zz+4/bMhLexVKqoF+XmDbwFI6ldTYk8sCLtT0sHKpbrpGKznan
	 XMpZPLpyPE+R6VTC7pmDkWxj/EZSesgIG5oo9GweiASYXl5KcNotGWB8G7d2UXF5v0
	 mUgwPvJavCWhc3+6eE81zgKZqut9LedFzFhBWLt6b1gXCBhcGIlsrlgtM1ovNVDevV
	 SDOGGfI/vJm3Q==
Date: Fri, 18 Dec 2026 12:06:34 -0800
From: Kees Cook <kees@kernel.org>
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
Cc: Anshuman <anshumantewari123@gmail.com>, linux-kernel@vger.kernel.org,
	linux-modules@vger.kernel.org, petr.pavlu@suse.com
Subject: Re: [PATCH 01/11] params: bound array element output to the caller's
 page buffer
Message-ID: <1797502807.a8670d71bf20aa3f@kernel.org>
References: <20260521133326.2465264-1-kees@kernel.org>
 <20261004104741.51238-1-anshumantewari123@gmail.com>
 <20261203031550.49186-1-pengpeng@iscas.ac.cn>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203031550.49186-1-pengpeng@iscas.ac.cn>

On Thu, Dec 03, 2026 at 11:15:50AM +0800, Pengpeng Hou wrote:
> I'd prefer not to publish a partial element as if it were a complete
> one. Staging each element first lets us check that the separator and
> the whole element fit before changing the output. I'd coordinate that
> choice with Kees's series rather than submit a second version of the
> same bounds fix independently.

Please don't wait for my series, I haven't gotten back to it yet. Your
fix should go to stable anyway, so can you send it on its own, with only
whole elements in the output? It still applies to v7.4-rc7, so we can
rebase the rest on top of it.

Thanks for keeping an eye on this!

-Kees

-- 
Kees Cook
