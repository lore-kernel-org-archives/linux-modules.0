Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981768;
	b=2vPtBUw+d3//Cwh8qhYri4oSFZQ49R7p5cTpV9bz3f7CTqdBfzJCt/UG4BQKoOQu89BD
	 1HmC+sVUuDwFhcE2cmVZAqqhXXyGVNZrjrAjFMST5KceDqZurhMOO9vN5lIX1zsXq2GTj
	 rkX+IasbyPvWfAbz9QvlcjMuio8UtFkLc9KlSby/PKDwt8rG3sxbCj8FMk9iFryoazwSi
	 5Mwaiwf0AbqTlSSScrVQgMhfNk1ZoCXGNzpdoSXCB7Y7ikcsRueaA6JYqumdoEw4hDhmW
	 u+30x6STxIsD6AqAwFeP55GHbr2YDz1dXyaVnNA76WHJkpwV49vik9mhX0BU6aks00Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ogos29G9WcHqNS3VsCo2KIrPGb4gBg77We4jVij7iuc=;
	b=jJvmssAbmXqwGvUxj+gSwLe5N7MMFxhBfuB0Zv9xltGEMxDPuQq58WTJ5nKUDtOqBNfn
	 35MMWv+SGFxbhWGyykvgt1jl4+YRJcO/1hHQOTgUwwp38ssTFlutdDxh5FN/RfJmN58tP
	 hfIG1yjppP4gD6o05fTXGBz0fZoLDfgypTYdaX11XgSd2CiqRD/8p/tIxCk0yfMFRUguL
	 kaK5jXylFMbBAEHfshDzeuUJ29CHqsLvQQWqOowUwFYmXQb1Ts65dExnDPz+O9R684qkz
	 iXy03DJUPVOuItgAPjDQFH+Seh+n8u1a/P7kd/RNvUOYfdJlhjWElqlwtkG6jjclNEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TAykcTHZ;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9A3606A31D
	for <linux-modules@vger.kernel.org>; Fri, 11 Dec 2026 09:36:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D9A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TAykcTHZ
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e09aa5264so336440f8f.2
        for <linux-modules@vger.kernel.org>; Fri, 11 Dec 2026 01:36:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981767; x=1797586567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ogos29G9WcHqNS3VsCo2KIrPGb4gBg77We4jVij7iuc=;
        b=TAykcTHZbE2FcvDtHNa4HATaO9ltifO83/4wUvN3AGsBXA96DN9GIGJfL4C1z2sYr5
         MdI7kLu5cRUbPbSrPL6tcjI2IqWpHOJTZwrfqJAfFOffEdVyBs3owbqiXMvpI13UscZM
         AIdl8JtQGFhYmoe6L4/xvLqIXDKMNRrObKqHiaedBvcRS6jMDlddwOIMy0KGVkYTSIoH
         krm7zEFW9kDUpX2MUNyXyViNoTJbAWImnFbkJ9qnxsRiFCaykj76XvW4S8nSa/4+sO6h
         jfb4m4WGHrojxIKR6UxKc/c8aOzy577jov5sfgUhgK3h46k75eUrIs1zG+JWziCeUR8D
         le+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981767; x=1797586567;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ogos29G9WcHqNS3VsCo2KIrPGb4gBg77We4jVij7iuc=;
        b=CGzkEKjHQ2rtP+QepBA3bp2sjlxbyyKEjIEej2t7EuMcVzuV6b+aI6dneivOSkaLsC
         txhsglz2q3XlzMp0aFAgxspuPDToH6BrTD26vin1XWPOB9XRBqztOOL1ZCoCg5pP/xg8
         7QVcDyqx4KnCHsAkLyNrQrwuOU1LlSOKFWF2hZNopD2SxzUHa2ix1dpA8W8+0krjD7dH
         REQufYjhcaYIXQN/ghAaxTFshFY/+/GOje9XINkt+X8Oybx1zW/b6dwYehrPShu7Vv1c
         hCp0iWdAW8xuYf6CUSma+CFaEI+ftXgPysLyHg9fB4Dzd/o9CMbs5fpi36oV0UlBcdVe
         b7gA==
X-Forwarded-Encrypted: i=1; AL+hErGwxUCINQ18/415o+g/re1CThNBrXlFyqkGG9+rqiJWLgBlzvSJFiVn7cZvvbNEwWBkstTZYGHNR9FC3oAo@vger.kernel.org
X-Gm-Message-State: APuU4Z/6PEsho5GZ9YB4mP4wKttq4/lfxzb5EzaYYk0Ku8/GFgJKrADX
	5yk+TwZ4Q5bkTseV671qzkPxeR0bvSevmjrpQKHKaHv+HjQqtFlrSyiz
X-Gm-Gg: AZFdTZfGPbsEdoWrPPn7Pm78a48o5dmVGK5JoRu9Sh4THTGzy6Qt3nSCr5gFWsPv2nN
	0ghQr8Zr5DH7LeODxjJfjta+36pc+Y9B5bedifvK90aZ6Glp17CJ/PjfZ9evqrGWALP3D3UWFdD
	w9fSSaq123JP4VdZ1aYbJbM3FyzPT44xEg3C2FCynHevtMb/PRiR7AMPDw9D6Jd0eNOFDYmD72I
	Xy+0pt8iBBoosK4hS40bLXS5U8jcqR3t6YF5bFpgPAHgLHcQHTxHtUaN6cm9A1I6BpH/j3Vjjvb
	gWI+I5WGM3kyjd2+hU/5NvWP2bROIU5tYJlt/SXtldmOwlk+OyNn/WCX/9p00MrmfoeEhanjGJF
	6d1jGSorVLjANMN91/KN0qaYXt7ILnKRiJV9cd1KVrl6us0bPoAvdhUPM2Il+1DNMQVhKX9vmHA
	yQhdJ1mhcB0/1SwdUOOATjAUzO3d2wiHx21Lx440l5UhLxQ6ciU2H6bANaUwpcpAu7G2aHls+2V
	Dk7azfmLB7zaMgPWTiCu6ZLWrE1UwogICULTIuX68Y15ruZxa/Gyp5Y/GDEIITtzCK6bmqm6DVc
	4dgMtZRO+myV5O2UMfrZ+dqI3GyUdmPj4NR1x4OlCrs83F56ajOB4SdMqtz6Yp17kcA=
X-Received: by 2002:a05:600c:1daa:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bc27be245amr36369075e9.31.1796981766462;
        Fri, 11 Dec 2026 01:36:06 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d559sm32030355e9.9.2026.12.11.01.36.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:36:06 -0800 (PST)
Date: Fri, 11 Dec 2026 09:36:04 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Lawrence Lin <deduce@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Petr Pavlu <petr.pavlu@suse.com>,
 Stanislaw Gruszka <stf_xl@wp.pl>, Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Luis Chamberlain <mcgrof@kernel.org>,
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen
 <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, Krzysztof
 =?UTF-8?B?V2lsY3p5xYRza2k=?= <kwilczynski@kernel.org>, Yaxiong Tian
 <tianyaxiong@kylinos.cn>, Tiezhu Yang <yangtiezhu@loongson.cn>, Mitch Hen
 Chez <mitch9654@gmail.com>, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] ftrace: Drop weak function locations of modules
 when loading them
Message-ID: <20261211093604.7a207671@pumpkin>
In-Reply-To: <20261210170918.983659-1-deduce@gmail.com>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
	<20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
	<axbZLf14HnDcko0K@wp.pl>
	<20261207181941.3384cac2@pumpkin>
	<20261207133246.566a3ae9@gandalf.local.home>
	<20261210170918.983659-1-deduce@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 11:08:45 -0600
Lawrence Lin <deduce@gmail.com> wrote:

> They differ on a module whose local symbols were stripped. After
> "strip --strip-unneeded" amdgpu.ko has no symbol for 8234 of its 15957
> ftrace locations:
> 
> - for-next disables those 8234 records and lists them as
>   __ftrace_invalid_address___.
> - v3 zeroes them along with the weak ones, leaving 7723 records. This
>   is what the sashiko review of v3 pointed out.
> - The build-time kernel keeps all 15957 records, as the weak ones were
>   decided before the strip (kvm.ko still loses exactly its 18). But
>   with the check gone the 8234 are no longer disabled, and reading
>   available_filter_functions hits the WARN_ON_ONCE() in t_show().
> 
> So deciding at build time is the only one of the three that tells a
> weak function from a stripped static one, but ftrace_module_enable()
> then still needs some answer for records without a symbol. If it keeps
> the check for them, it is back to what for-next costs at enable time,
> and the build step only removes the placeholders.

Just zapping the reloc type a build time doesn't work.
The full list of relocated mcount_loc addresses is needed to patch out
the calls to mcount.
For x86 the 'call mcount' could be converted to 'cmp $mcount,%eax'
(both are 5 bytes) in the .ko file at build time.
But that won't work for calls that aren't in .text or for architectures
that have absolute addresses in call instructions (nios2 at least).

I wonder if some of the work could be done by the module loader?
It has access to the entire .ko file.
(I've not looked at the module loader code.)

David
