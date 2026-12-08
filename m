Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734842;
	b=SShKDDTeeex9CQz82hW9NFb/5ZZm0d9xSdTKBMEummOPw0Y05zlnku1yYO3g8tEDI+Fq
	 AfuTjMCP2jOncy3s36njr/Lg690hH2UlVBftsTeOhks8xeXfV/g7v627zMigCiNDQDwUC
	 AP4mTSoeffmQLEYxKwrYr4pv1pMsqeRpLVWkxK5DnvRdEXXSfR4x4EzlMC3nZOy+AwEKk
	 0tZf7FwNZaceTfzjyIGPnfvvxa6vATiDit57TK991yvxRI8lk45odzX7ZD9S/gQSfAljW
	 yM7MDfLM3J66oqGeGrGzLDUvH35tpUspPMCVGYlirCByQ1IJMkBwPrYMoOd20VJCpUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=waUkdiMfqo3APlhDKwgmPZ2NIaKqNdJpr6XbGtIOXDM=;
	b=3PUHedmYc+bGn0XExFcye5Mp9WDgnHVCahKImCGg99nkeZv0eulGyHmVP88xE/9BjQ7J
	 YjgKLjfEprubT7gj/YQ2o7YgBl2BEr1EgwHfXFt0ByHymztwH2tbeLwN7gxcsLKxzylDM
	 1KjgjqSHus87myg3ZhnbjK/ABo+PuwU01ipyyNrQDbCnkXC+SuB7LNIz04CNt4wEyH47q
	 Y8gCti+K/YkJubkaDJKWu83V2pOR7Qz12wKXn3rVUhG8J9eDlxAFGiG+f4PzkFMvu7pTA
	 ByNWTOol/92Ss8EBEtHkIWwHQ82rkYJSr1qJ2XmzSdm49GVwoZF67XTx0CkA2u7B+qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Wc4IO4eu;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C9F606A333
	for <linux-modules@vger.kernel.org>; Tue,  8 Dec 2026 13:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C9F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Wc4IO4eu
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4aa5833c263so3259375f8f.2
        for <linux-modules@vger.kernel.org>; Tue, 08 Dec 2026 05:00:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796734841; x=1797339641; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=waUkdiMfqo3APlhDKwgmPZ2NIaKqNdJpr6XbGtIOXDM=;
        b=Wc4IO4eux6yNJw5CqQ8DInlZqZaG8+qrQ6ouNsxHJA99xgpVPvztfNcEwd8WqCeKys
         EWI9/uNAO/Yv3SUQp3ia/pxQ7aYFywxRgguSxVf+gj3Jvxu/XzlY/e0GOFJPerL/dTa3
         LtaDpLFjVXCluQuCdCyG/QwvsAvsY5Il6QvinIUUPCCC6CaHGPWmhoBVoLeGzPHCDZUg
         2zXBxeDx3Jsd1L9BxTiJh+jXhvYHahPhtuOL7Z5dbUoijzFyFjmxf6bgO9OBcWVPlQn/
         +ll7z/61TDmktRX/9cFC7hkHPvfq4XKiX6swh/QYkmZn/Gnt64pS1xFio+Lc0MTnehDE
         6YRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734841; x=1797339641;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=waUkdiMfqo3APlhDKwgmPZ2NIaKqNdJpr6XbGtIOXDM=;
        b=kLrHVzwDxA1qbAaFwXJPAT8kUziuPAcwHgEyROSE95EikdrRiuU1IR/J/Et0IJj3zs
         U/+p/p1yz0Dwuk6KzC713q2X3Eeirj2FUa7Q8lu77OVkT62YHusImwiC4Onx0dmIBtvX
         Aljox4Gk0mdEikM121zlkaSKphQi9z5ThAHdBAGJfgqrE5mQ97LRqU0QgFj5UgNxU7lp
         2QzchQwQCN5dj55CE/94+xJxLsxZDDyrB+SHAWMTbNHqD4wamESdHG/RTIKeb7XrlMvG
         T2nds8lJ8njYlg19ZAvaT75Kk8RPPrK0mySRaRyvQULuROafLG2VZ+USOGlGN+iNDafU
         vkAA==
X-Forwarded-Encrypted: i=1; AL+hErHe1S5tiRgAEmzk5syMu7j+uL9yNU21dFXGB+G9pR3IWzoezOvjHCL7mRY+eFWbO5VTMTzuRRFejOPtPjrq@vger.kernel.org
X-Gm-Message-State: APuU4Z8/BtITDVMgClpvveftLW2omssSpJn7+WDnzJhNRSuX0nWPX88C
	Qu0oYRMMDCpKJxycos4/G1HTym7k6/6RKU0MArK5O3P0Fy16ztUFK8SDnVoPZEZOrfk=
X-Gm-Gg: AZFdTZeYJ/SK86CBJa0ArHo+UEMwqP66dmOoIO9+AlRmFpRoLCBhCM+rwA7J9ZVkzVv
	SGdrInp6Iv6kkWqL04iM8gtmOf6cGO1iulMmrqi1oU7UiqJy0HU1VkqSkj8AF/MGBNCjElKrM8C
	ADlxQaqSuRZkipiDXM1Wwgl4N13GoueXP5mQ6ewJ0kc5CkSKqPyRAzPSb9vrzay45O9bB3FlNcv
	uFVBDt0IfAdVUlnAMssUw0Mlsx6HbOI8y1YpeY7Pc827sZ9UzaRB2Kf0fJdW4sXUTkZfG79NMHR
	TbzNr0xWKC0waNrvCD7lpwkOtreZr/BrnThjNlMfRtrGoK0+3hftVKW60AdnT/ZKk4Y/DWmT0Ch
	2x7nr1rz8IcBx7c+xV8KY93eB2IvSMhpKtEYfNtnolDeSbDENycs6NzN2CJ9oUO0HltG8wnSKqz
	H9ZH7LP795URHVD7N22nUKXzR2I1AQoZ+pyH0e3F832IqwFbk5llHoRYCoJpfn7L67fcM/olUGu
	q4HZuuuy82S0lxqSCa5CMp2WnCA00YjVRHD3PTLlQTh+k9dJcOQ0tNx2HC6Lg0UN4LCiCjbDVFR
	TxYCsRfw/V7OAlpwkuJ5uIP0MP7fFQ0/LFFET6Sf670vKDnps+cp7cXheKT8ctVL2Et+vQs41Uj
	l532gpVYE8A==
X-Received: by 2002:a05:600c:4595:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bbeb8795damr269314235e9.9.1796734838904;
        Tue, 08 Dec 2026 05:00:38 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c5206bsm71330875e9.13.2026.12.08.05.00.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:00:38 -0800 (PST)
Message-ID: <92159c20-baf7-4a07-9f23-4e7835cc7edb@suse.com>
Date: Tue, 8 Dec 2026 14:00:37 +0100
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 3/7] modpost: cache section relocation mismatch state
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Geert Uytterhoeven <geert@linux-m68k.org>,
 Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>,
 Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Nicolas Schier <n.schier@fritz.com>, Kees Cook <kees@kernel.org>,
 linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev, linux-m68k@lists.linux-m68k.org,
 linux-modules@vger.kernel.org, rust-for-linux@vger.kernel.org
References: <20261204-build-speedup-v7-0-19a89034d8d1@kernel.org>
 <20261204-build-speedup-v7-3-19a89034d8d1@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261204-build-speedup-v7-3-19a89034d8d1@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 9:27 PM, Lorenzo Stoakes (ARM) wrote:
> diff --git a/scripts/mod/modpost.c b/scripts/mod/modpost.c
> index 75374c64b8cc..b23b2bd727a8 100644
> --- a/scripts/mod/modpost.c
> +++ b/scripts/mod/modpost.c
> @@ -886,6 +886,10 @@ static const struct sectioncheck sectioncheck[] = {
>  }
>  };
>  
> +#define NR_SECTION_CHECKS	ARRAY_SIZE(sectioncheck)
> +/* A source section's class is the set of sectioncheck[] entries matching it. */
> +#define SECTION_CHECK_CLASSES	(1U << NR_SECTION_CHECKS)
> +
>  static const struct sectioncheck *section_mismatch(
>  		const char *fromsec, const char *tosec)
>  {
> [...]
> @@ -1155,12 +1159,79 @@ static void check_export_symbol(struct module *mod, struct elf_info *elf,
>  			 name);
>  }
>  
> +/* Which sectioncheck[] entries apply to a source section decides the result. */
> +static unsigned int section_check_mask(const char *fromsec)
> +{
> +	unsigned int mask = 0;
> +	int i;
> +
> +	for (i = 0; i < NR_SECTION_CHECKS; i++) {
> +		if (match(fromsec, sectioncheck[i].fromsec))
> +			mask |= 1U << i;
> +	}
> +
> +	return mask;
> +}
> +
> +static void init_mismatch_caches(struct elf_info *elf)
> +{
> +	elf->mismatch_caches = xcalloc(SECTION_CHECK_CLASSES * elf->num_sections,
> +				       sizeof(*elf->mismatch_caches));

Doesn't mismatch_caches end up rather sparse? The entries in
sectioncheck have disjoint fromsec selectors, so most of the entries in
mismatch_caches never get used.

section_mismatch() currently iterates over all entries in sectioncheck
until it finds the first problem, but it could also be changed to stop
at the first fromsec match.

> diff --git a/scripts/mod/modpost.h b/scripts/mod/modpost.h
> index 666beca685e4..98c06e78db38 100644
> --- a/scripts/mod/modpost.h
> +++ b/scripts/mod/modpost.h
> @@ -160,6 +160,17 @@ struct elf_info {
>  	Elf32_Word   *symtab_shndx_stop;
>  
>  	struct symsearch *symsearch;
> +
> +	/*
> +	 * Section mismatch caches, one per class of source section (the
> +	 * sectioncheck[] entries matching it), indexed by destination section:
> +	 *   0 - uncached.
> +	 *  -1 - no mismatch.
> +	 *  >0 - mismatch index + 1.
> +	 * mismatch_cache is the one for the section being checked.
> +	 */
> +	int *mismatch_caches;
> +	int *mismatch_cache;

mismatch_cache(s) could be declared as 'char *' to reduce their memory
usage. Potentially, this could be reduced to 2 bits per tosec by taking
advantage of the fact that the mismatch index is already encoded in the
row selected from mismatch_caches.

-- 
Thanks,
Petr
