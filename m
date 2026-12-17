Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525984;
	b=puzbrjVuS9i8FKPlTyTt8fIVCzSNoQYK8/M9rLQMYmUGrBQPP1orPrn9PsfhqYQWgobs
	 4GTPIRzULZUoCV0rVxoNU2HsPYDvBhLKIsdlCuIa1NyHbDiIUL8+Gn+AzV9nfyzv/XW0x
	 oe3wGcLeLw83/E06ZuxRXo3JLpD0Ti4GLlSUuJ8u1mMfAS0FTE93Kw0wrw/hnnT39j6eb
	 CUojUndRVSFZVT0NNa6dwyGEomIR59+F/D43b/E/TGNuWmr5dYVcab99Atg3lKms+RbEm
	 +4WdosFJvzE4HU6RcxMyUAqKa/bMmrY+E4JmjjVCmjxQD2ZPAPX1BLRFkm37U3H3VAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Opz8P2d1dOZgb4vRoTcFT8QB0wyMxC0WZUITwqH8Usc=;
	b=p7wzzJTHnZzvTaLBp+gGWJgitvE+YnN89ytUm+/CANFPFxiWRz1H30YLWQRm4w5oKOQ/
	 Hmf98daZFEBMz4upiuEtLOAjJhWOcOiYo6kWYqZda+8aect8glc0XPwZacZOg7sWs86YV
	 R5XV9DShWGpkBoPlntia81a4BdfH5qmJ1eHOmArT3tvAMgjOp8gXng3L2A40B8ud7sjPw
	 62Va3oQyqRWO40qjjKWg8NiqEtirucJYokIubac7A+TRVrkbr0KxvJ8pHNzNpNf9UkC9J
	 dfbmuzK/icXfMcxBhqli+XspVVUEEj1loiHqFnlu3hbSeYCFUeQRk+rO4jFzuykjcRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EDtyv6DC;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552AD606A31D
	for <linux-modules@vger.kernel.org>; Thu, 17 Dec 2026 16:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 552AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EDtyv6DC
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd84544573so8133335e9.0
        for <linux-modules@vger.kernel.org>; Thu, 17 Dec 2026 08:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797525983; x=1798130783; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Opz8P2d1dOZgb4vRoTcFT8QB0wyMxC0WZUITwqH8Usc=;
        b=EDtyv6DCT5aTQutvhHOhbTc1G57HS0a6/U4Ftgp7xkA1EuqWfZDnSi3T/b9uJX2FZy
         q99VesrWandyA+9lHulgx68+8bNOt9+oFMY2BKRUOme3Dk0qjIsfHAiaDmfnD+s7bdkF
         dFGxLgBzVJ0sNEmX6fQdZlhQk4q2oNkU8vhwJWRavcr+gtlAU5FeLSWbukoLqm/y3SZK
         VuG/TpVmIC5z3GxeiiGJAUgRSeV9TKfLrHgn9vROnuOVOBYQS//Y/6VqK592nawUPOju
         llNHKXvXTnECGM6+1uGcbvoVuaU+ggIU6Z7zzkNMeVUiFts+fkM02ftlkozJnP5V7aN9
         jejg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525983; x=1798130783;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Opz8P2d1dOZgb4vRoTcFT8QB0wyMxC0WZUITwqH8Usc=;
        b=jr7XDlD4lUtp4HOqojn5LDUU5PC+Su1CiPK9Vd0WkoOXeDSF0on6rllK/75B7PDR7U
         WfPqGoVRUWTO2jogsC/GogwSNIRlNqCIMUkFjk3su1DuxeHdZ8qa4R7unvejXuQdMxu/
         iKizq9sG19bPxwZKP/ofLKIxKJ0dvuy2NgJroSyPm5HrxX4lslsVvHtncQw1WM/wHH11
         16n5NrdGdbCae/FA9HCtXIjXGPqqhuzl9N4eEZPYC7EdYmip39cpe/ookNmL60a2LHl2
         YLDApr5GWxfWQMCGV7JnI2fz+CDaWZxUbUTlkHmrvRfWwMM4bxU6gMCNBMEW6mUWAOZw
         /uDw==
X-Forwarded-Encrypted: i=1; AL+hErGs1ji71Qp3LhsOoQmYC1eNrwF24SCPh6yecGBQ9DfIHVCCjPRNhQaKb9pUYiTrRLJxdViI3uHlbHAp2OvO@vger.kernel.org
X-Gm-Message-State: AB4q+uHkt3LCSZCDiHCtdVNYMzMvBrlSJUPshrJkhKBhEeq89e27nmdB
	BuxM5BahFvHl+SlkbiGcPWr7YtGt3raNQfae05PD35dW6XZsbKCimv9l9lCgADgfvAc=
X-Gm-Gg: AZFdTZeW/nCG94PQQt31r4+fjN33dlxSsKqgfgUFqxZHeCzBzeEGuY53WDZ4t75HKGz
	iq0WDnft/kBOYfQluHbskfQFMsf4aMvMo1jZboaGnUKVhVvly8oxjuSFFGDlRfH2F8Fx3AotfoT
	GadNdX4jSipOKnZCMqrHEPS2rsQjDh+6tmMqQICO/FMnOm99v9O/2wx92YeBRa7qkv9T1/jpT0x
	BK1wybUqgLxw02RaNwjOsH1rpaisIAomwMA2LqEU/XWEz90nI80VD5RwzL2wiRJZNO3Y+Apfil7
	mGg/7PNP8jRqVhT99u/B+uRFFtY2O/WvSDbeIQNHJDGTuusl06eq37TeS7QN+Iu3KUotZvDbyIO
	AcQTrLJjClTQIMOF5R1gLnKlOz6wrxuJh1xpyNgni+9LL8MeZQdp3ngkeoF8pGV8Fz1wFZFkKWa
	f7NR4f8nNgJyLEZt4Mjvp1EJ1nAB4UoZc/kXfRCyLL5XUNLd7Z8PnrbdTjTTF7kqJDlnmFxCBES
	MzZPjn5m6aASpRbdiknXx51RPW+2ZoZCXoMnfzHxEgDe189Z8TK4b7W5S5ErXoezjal2XJEH6rN
	SfoSi6Jg+MffenETKCmBMjBJHGMifOnzbWxdQKXYu32gEDBp+0DuzzTe7LBl04+Ng72E6Q/xcHn
	UJex5lcccNQg=
X-Received: by 2002:a05:600c:621b:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bd9e0da903mr43475585e9.24.1797525982600;
        Thu, 17 Dec 2026 08:46:22 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36c6bb3sm1512125e9.1.2026.12.17.08.46.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 08:46:22 -0800 (PST)
Message-ID: <63048bcb-ef0e-4145-8368-643e4ab6f281@suse.com>
Date: Thu, 17 Dec 2026 17:46:21 +0100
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
Subject: Re: [PATCH v5 0/4] clean up EXPORT_SYMBOL_RUST_GPL
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Giuliano Procida <gprocida@google.com>, Miguel Ojeda <ojeda@kernel.org>,
 rust-for-linux@vger.kernel.org, Alice Ryhl <aliceryhl@google.com>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 linux-modules@vger.kernel.org, Luis Chamberlain <mcgrof@kernel.org>,
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>,
 Aaron Tomlin <atomlin@atomlin.com>
References: <20261112121512.1670347-1-gprocida@google.com>
 <CANiq72k5Ooyoz=yMrXJdiMaS7x3yhenwYQY9L0-Ueu8pO1NwUg@mail.gmail.com>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <CANiq72k5Ooyoz=yMrXJdiMaS7x3yhenwYQY9L0-Ueu8pO1NwUg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 3:51 PM, Miguel Ojeda wrote:
> On Thu, Nov 12, 2026 at 1:15 PM Giuliano Procida <gprocida@google.com> wrote:
>>
>> This is a complete rework of the previous series to switch to assembly
>> as suggested by Gary Guo <gary@garyguo.net> in a review comment.
> 
> Luis, Petr, Daniel, Sami: should this one go through modules, or
> should I pick it?
Please take it through the Rust tree. The changes look ok to me.

-- 
Thanks,
Petr
