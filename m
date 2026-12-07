Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655321;
	b=hNJtkI+VKmkFad9gpRZCqcL1TMPCv4CaWi/El3FaT5qjYO+XSVKVLpzRmzl42VYcX1Ce
	 X+QawPozH4ZwOnhjsqJ+T+/PaK0GQz72buRBYi8CKEYlA13nrmhIkanJe5rzfQ1Jmhbg5
	 CpMwaLuxkYgAee0kX8ErJXj5pBQXr6VqxjJjc4AN6doAAYTXBMWatmj2JUQwDLbQotOrf
	 lD/aMJL+YZc3mfD9niNDHu7mnhsOhgvtalwZCgvczVmThTnL/N9cIWHZdh/ORtnmcZGt3
	 Pvi93ozn4zyOCoRtBqfQjV7voUlNp+qwCXEo8x/M5BL+7bqqp0NPjzIlQ1sBT+N4oYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5rCx9FrAs278H/jDnCfcGJ1xfdbDRmERZ9nM7M7Ap6I=;
	b=MLHUb2ACmea4mQu88MkF8y+ZKDC2V26kmiHaInGKffX9hC31n+O2eqw0EmTTz1ANuewO
	 XMxan3QActiOAjhG/6LLqGvxIOteFgC7UXoyKItpHRStgsgE2TM46YmhqB9bkAKfHWh/O
	 nn4HxhLMrDlaqKNVX6NKFjjiPc/tGpRD0GinNZKzVftL6ea6G+yKhmjFuAnrKfMdaAgVN
	 QhwofEvliFWJKbWRk8xscVEAaqX1rccsHT6NHHZX6qo4+wRjGI4AuMGNSnDCBR+HO3bG1
	 QfxEkDA1rXiRaSEwJBQ/rzVNa10BrLSVv2GyAM4+Rf+u1fKiWi3ZX/j0BRaTTiEKTLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="Oi0Q/Zat";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F089606A696
	for <linux-modules@vger.kernel.org>; Mon,  7 Dec 2026 14:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F089606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Oi0Q/Zat
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso33062865e9.3
        for <linux-modules@vger.kernel.org>; Mon, 07 Dec 2026 06:55:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796655319; x=1797260119; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5rCx9FrAs278H/jDnCfcGJ1xfdbDRmERZ9nM7M7Ap6I=;
        b=Oi0Q/ZatNG3Z8/CEDdq5bGqyOTjrHbKEDtqBeLH8KQiQ8EV1t2NaI+Jj/Mig7GM01X
         2ykJlqo0dlA5/T8fDTZd56ftowHr+Ocf3mguO9Y8hmpQ3XvILCMSnIhd30oS36H9nlXr
         mxvSIPtc8HGOb4OtGHEnOcBc/J245cAwjIpFNsX4fp6y36uCNKuS5nQIh3o5sIaMktcc
         raF8HCeyIzsQfqTdPyugwVthE0o/KZZ0H7jVwpSRdxBur88/nehQtXw9e2GXSjBA9oLt
         Y9LAZ7QRgqdTLIA+Gat+3jbHrBpXD4mUKD5AZWBnzXPQ0k5gOJkTmhPTajWrzklnJhu/
         z0YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655319; x=1797260119;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5rCx9FrAs278H/jDnCfcGJ1xfdbDRmERZ9nM7M7Ap6I=;
        b=QzLdwbTU4EzRTX9FiLp95lV28l8etprCKWS2kSPQgow44VGMti2DIaqfDwxayn9rBe
         zsLJo3Ltp3trz2As/Uw5XeWJpcR5Tb1FHcMT+gdso7Fh4vVx+T/I0c0ByWHLmpw7+OQ1
         k7dvAEXhTY9cCYpt6O4s86cQ6yGIar4oMS6V+3cc4tphTLWWL2Qxdn27HI6Uca2VGtAi
         J5Jm64dXX83JMI8DxPdi9PmFRExK1lxtBX6ShTLszNjM3LNCXRSJYFDZawTDbI1MwG8X
         Fs5cOSc2mlMNcHgzqfH6vUPkflflJLyrSDlmLxNHRDjhx5SliNVYmFM2kXgMaK6GwrpX
         aljQ==
X-Forwarded-Encrypted: i=1; AL+hErFoNbsHf3o1OkYFbsZBlBq+Ab/QvxNupyxEWiO08socAOIVaWhNUGPEgubbgkofMHlk65gQ3cGM7wj9KWe9@vger.kernel.org
X-Gm-Message-State: APuU4Z+iBUFQQfBZdMrbTwM8wBROUnYodDvmPMVLjalACTZd8n2qVUdm
	1KlUhowx+Zfn2XeudLr4q1n1wS7+NJBAYZ/hX32JYuQHgC+WI5tB4QLQ5dNbU74+EQ4=
X-Gm-Gg: AZFdTZdp7aZWSJ386orVP1RCx/zsqLcYYcy5ROqZlVFyCubGOx0beWNNkMhTcq5slGa
	QvKmnY/t+qX+Na8vaoq1cdsWH6vNUn4tLN/Le7J790SSJmneSHLSPwJeLLuXfbqe4AiVhpEAwwn
	QJGpSosJFqOQg3voGrfWkZoO50sxOPqz5Ekd9cwwmdvMBfh9EEEGSlUF1T2squLFsNiZ1PIB85I
	dk6x0faMmp4w/ZV/IFWqbCDmijCCLotCNX/7f851o60Kl25bbOJd2PBCT0gYGIGcZkzHz2SID/Q
	isYhtPqRnzJv+xYzc2muDf2CLmSk6CA33eDZBaUyERDuUsFldzjoRS2d/w7XGr6eZC8cXRB3g3e
	cKw90X376Ed0gffEv27sL5lXe8yMI74OkIhLZxR+NIdO0Ywsiza9VhehE12dxCCYk67KVwbBo+P
	LjBrzmA51rQTsw09zi3ZuKn8DftM69kdvEvR28gvfDzwjT+/eLAzo7F/TgvzgKyH9cmprWlEeEI
	x6+YdQkU7OsPw4sNZVBrATLfxoF06jl6X8ldY3qKfYwQpcLFE4tMVIraODZwttSMVzdZyRQGFqs
	J62ztpl47s+4W4GXrNyUPO2bxDPF+gnFltnO8DNo8kV/lQj1bmAmyIKHEt4H2i8GbbzUP8jGNYm
	BX2Hg1ZIVUw==
X-Received: by 2002:a05:600c:8581:b0:4bc:5e8:80e6 with SMTP id 5b1f17b1804b1-4bc05e883c6mr3931205e9.29.1796655318843;
        Mon, 07 Dec 2026 06:55:18 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm286255515e9.3.2026.12.07.06.55.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 06:55:18 -0800 (PST)
Message-ID: <f4f574c3-672b-42aa-8a7e-3af46a5bbbb3@suse.com>
Date: Mon, 7 Dec 2026 15:55:17 +0100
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
Subject: Re: [PATCH] module: Clarify purpose and description of
 elf_validity_cache_copy()
To: Petr Pavlu <petr.pavlu@suse.com>
Cc: Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261119-module-elf-validation-v1-1-69a74a84552c@suse.com>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261119-module-elf-validation-v1-1-69a74a84552c@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/19/26 5:25 PM, Petr Pavlu wrote:
> With the advent of LLM agents, a number of recent patches and bug reports
> for the module loader focus on its validation of module ELF metadata.
> However, many of them are misguided.
> 
> Loading a module is a privileged operation. The ELF metadata can normally
> be trusted, just as the module code itself is expected to be correct. The
> checks in elf_validity_cache_copy() are intended to catch accidental
> corruption and basic violations of the ELF format, rather than to provide
> exhaustive validation. The only requirement is that enough of the ELF data
> is validated for the module loader to safely reach the blacklist check
> without crashing on a corrupted module file. This allows a broken module to
> be blacklisted and prevented from loading.
> 
> Clarify the purpose of elf_validity_cache_copy() and otherwise clean up its
> description. Hopefully, LLM agents will take this into account and the
> number of validation-related reports will decrease.
> 
> Signed-off-by: Petr Pavlu <petr.pavlu@suse.com>
I've queued the patch on modules-next.

-- Petr
