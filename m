Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066409;
	b=txCkN+YVsdlX6VTFQmBnW04Tu3lM32eOHE9XYMCGBxodRTFe6jhRGw5McCS/zWcwbPQS
	 Mjf14/RTCJYxz3LB26inusBH9UmB0kLXjwAVQtFAh9wGYaxgmjAbcMNx4+m4Yrtpknslq
	 2Hky5wvWDyJUG2EF42hHk7szMqvQsiw8ziUp3rfmB1uE60SN76/Cnk0sqX2qPXYvi+Eo9
	 aRlHJsjufzAcOf4AphdPQ+OkVz7qIRxY+7C6ZtO8AGTw8PmLvu/koDUkOUllVnUiupksY
	 7Tf1PiZdxnyLyBPyIk+gzk/ATViYAnKSO/s+YOcj7ll3rczawdo0nqX0H2lJaWRFLNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=k1S1AuIVkbXfrrrmQcwDYiBmT9ojnEOi/X1I6IPRtSY=;
	b=rYDOvuTSbDIBxzTpNIPCwwAKd7w7Z/BC3rcPrZElogzhBkdzFGpiXUaMjvOTr4bjSjcT
	 nfs+A8qkkV+FwHu0xQo6imYr/uLiVvSCNEdLblugz5SqV/dVmrv3B986jqOLDmXE6bbD6
	 p/tZd0Fs2ynKVukFw6nyhmJa6JfebbQqt/V2fKoONivaKD4lp4UZ7CLc3EPfunM0FOC3k
	 Fq5mbbpYywCKbHyF7dB5SHCcrbaHtFUOxnfLK68iVM45iDc9rOnZGibNkDaE74ohAWieT
	 0Q5w/lcc+sp/gu0YyQmfZS9MYaG+sN9/TN0SgoSaCPDztdUpE6uPG6Rw8TL5NfeuRMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y2CiT7XY;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C94606A31A
	for <linux-modules@vger.kernel.org>; Sat, 12 Dec 2026 09:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98C94606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y2CiT7XY
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so1628765e9.0
        for <linux-modules@vger.kernel.org>; Sat, 12 Dec 2026 01:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797066407; x=1797671207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k1S1AuIVkbXfrrrmQcwDYiBmT9ojnEOi/X1I6IPRtSY=;
        b=y2CiT7XYQKLGsXCYgqIAHFZhjwUj7lxZ6xEfZRn+1awBTkYC5BupI/aa5FAawglHZk
         LX6oAL3a/nBdpJrW76pR7sycU0kQIJcUCW+pwvFHL8wKhKVlo9paam1+3GFVo8QEeS0v
         B1jF00vn6rTaqyKCC5KOtryQjIwoASaYitZybEzVUjK7oQhv7jiiTbUdGKeQxQXhdrpJ
         OJjelGFcxzC9wQmkeVysoyeaSFWTqt+Pj4hwZUEWSc5/xTtt6txJsjjRUAQCNXDGxTIs
         HYTx/8g1aJo6gIuRP4qWgMkt7cPDrctxem3h0JkMHDvB5ebW1gNkD7aggcgiLfOLj/oc
         KMHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797066407; x=1797671207;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k1S1AuIVkbXfrrrmQcwDYiBmT9ojnEOi/X1I6IPRtSY=;
        b=ttpLLJIgPsOfQKJouU20HlBvvb2S3ab0zGKQpyW0UXHSJrPRao5GDlAI/gjyRvIC5P
         a5BqisUjxJFO0sKNrCwbC5DEYE+CTNdhTBUZzfPZQvoeKtv9EENZMcOojPzIj/lL9yrr
         DYGle+ptxH+evJP2wa2KISDQ5dztN+fT25kHCRpBsqq1LxW+UHhGZV4HChZJitzcUfBi
         GIFpxqY2XspLRarVn/tBF0ZEOtV33s6QeIcFeGWbMbderhTY93gLo4RW8qAFguc5Wwfg
         eURLU0CeJm936GbWbAp4i9qGwT4JTMY5v8aZ0QFeGxjmgInsiEM1hLKYUQLJG//gtbuh
         Jm1A==
X-Forwarded-Encrypted: i=1; AL+hErE0YgyUTMyvCRexVNZMno5nUBTTIccNseXvGA4QsiyXkZoj4T/b3aRncUlG8yqN+A0LxV316XHtcRRsFPmq@vger.kernel.org
X-Gm-Message-State: APuU4Z9QbFRli7aO+lv0Qgz0dA5yVASAFXr/QlWVFFHe7vKhvXfg0FMC
	ALqdiKaON4xt8jSlD1ZQnCK/naDIiOuJZrqjhnv5wsfSLwk/pFXC+T+i
X-Gm-Gg: AZFdTZcv2XB93COTxpL4V05kwTJQC67D37Wa0S56m5TcRK2ZVWehKrHo/CCD/GCrq0x
	YrLJAz1441Bey8YJ/hk5A4MogyHWdRqlFaZRobTR8tBbQM1JWT5H4GX/WpNjOAVsmO/IRRzE+KU
	6/1c9kWGwuTLgcedPrzAl2Q6GJf6VqV+e+6vRAPgWhHZDUGXo1EtarZT13sB5EFWb5WdMIDQcvr
	28LRjmQNeus5n9Vhj3RFxW9DQscOTMGJBJtmD+1DbRG4uFzaBDEuDG/wK48MchhRDrlq1SzxJfT
	fAE07//ONhgCyypTsGhKvpruhyN+4F6dQ05LYmvuSCv95zqgAZXn24zQTai6hJpx6rnzNNRKOUM
	wwO82JHZZHKFYCMIbbDxbaHVpyFm1cSFkOo+pnf+XmqTrbzavpqZAk+tpWD98wtgGhxdNemAY3u
	dxkYA9yIKdiVUH3ck2FPoZcKKz/No8DzsmOj4rhbEFo2/wkbuQ5EmyRsiuKn/9knzLbIrDWjQZa
	BBCsveZkDVVn88Z7zfULP7AINPlzUrfPfqkhluNYYSKLcjyC9cQybj/uvEisnwN0mqmd2P54kjP
	vmuVZw+MwqWaiXMJK4j8u7/lXkzU22UcBBJa5Y0Fgnp4ByPlg8qrR8vMm/8AJ+BYcRw=
X-Received: by 2002:a05:600c:3508:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bc3507d308mr17740355e9.34.1797066406845;
        Sat, 12 Dec 2026 01:06:46 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3496sm10644763f8f.18.2026.12.12.01.06.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:06:46 -0800 (PST)
Date: Sat, 12 Dec 2026 09:06:45 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Lawrence Lin <deduce@gmail.com>, Petr Pavlu <petr.pavlu@suse.com>,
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
Message-ID: <20261212090645.7087d6d2@pumpkin>
In-Reply-To: <20261211170315.3a0fc351@gandalf.local.home>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
	<20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
	<axbZLf14HnDcko0K@wp.pl>
	<20261207181941.3384cac2@pumpkin>
	<20261207133246.566a3ae9@gandalf.local.home>
	<20261210170918.983659-1-deduce@gmail.com>
	<20261211093604.7a207671@pumpkin>
	<20261211170315.3a0fc351@gandalf.local.home>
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

On Fri, 11 Dec 2026 17:03:15 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Fri, 11 Dec 2026 09:36:04 +0000
> David Laight <david.laight.linux@gmail.com> wrote:
> 
> > On Thu, 10 Dec 2026 11:08:45 -0600
> > Lawrence Lin <deduce@gmail.com> wrote:
> >   
> > > They differ on a module whose local symbols were stripped. After
> > > "strip --strip-unneeded" amdgpu.ko has no symbol for 8234 of its 15957
> > > ftrace locations:
> > > 
> > > - for-next disables those 8234 records and lists them as
> > >   __ftrace_invalid_address___.
> > > - v3 zeroes them along with the weak ones, leaving 7723 records. This
> > >   is what the sashiko review of v3 pointed out.
> > > - The build-time kernel keeps all 15957 records, as the weak ones were
> > >   decided before the strip (kvm.ko still loses exactly its 18). But
> > >   with the check gone the 8234 are no longer disabled, and reading
> > >   available_filter_functions hits the WARN_ON_ONCE() in t_show().
> > > 
> > > So deciding at build time is the only one of the three that tells a
> > > weak function from a stripped static one, but ftrace_module_enable()
> > > then still needs some answer for records without a symbol. If it keeps
> > > the check for them, it is back to what for-next costs at enable time,
> > > and the build step only removes the placeholders.    
> > 
> > Just zapping the reloc type a build time doesn't work.  
> 
> Why? If they are unused weak functions that code will never be executed.
> Why do we care if it's updated or not? We just don't want them in the
> ftrace tables.
> 
> Or am I misunderstanding something here?

It doesn't matter for weak symbols (they should never get called).
But you don't want to leave in the calls to mcount in functions that get
removed from the symbol table by 'strip --strip-unneeded'.
(Whether strip-unneeded is a sensible think to do is another matter...)

David

> 
> -- Steve
> 
> 
> > The full list of relocated mcount_loc addresses is needed to patch out
> > the calls to mcount.
> > For x86 the 'call mcount' could be converted to 'cmp $mcount,%eax'
> > (both are 5 bytes) in the .ko file at build time.
> > But that won't work for calls that aren't in .text or for architectures
> > that have absolute addresses in call instructions (nios2 at least).
> > 
> > I wonder if some of the work could be done by the module loader?
> > It has access to the entire .ko file.
> > (I've not looked at the module loader code.)
> > 
> > David  
> 

