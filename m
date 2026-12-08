Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744407;
	b=fXK/xkpHNG7Mg6FGZAKtlle6iTsIXGtFYvMq5bMbkPBBDdcaWO/dmT7/Iu8soKNk1kX5
	 lm55lPcBhulLXUC6bZ/w6cGHJ3sgkOv1QS5IRn6hIUtOVZFQR/VGXItIVpjTLINd1eSI4
	 KfqpTYnSJL/XJk9v4KRwJRQ7fsIdw+e6emBwYpbfI+VvyJ2r7plFRQD7NQOKwHDeTV7S1
	 KQyKWA4pCYlZx5p9m/rDMwKOFlCKuuIStnxFfwbsCVSh6TUZtqBYC2Cly7XFyVrgcvG0R
	 rjy9ZNl2uN+tbTwi52mStiu/NjRU7lrkfmhKaf8h09UrIF2M+bh9W80EuGvQjJwNBkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7KqWfWHzbtOt2fzV8L+027WssUqOhhPQ1L+E+/xxatY=;
	b=p5BU/60qvNp0wrzbAL3NR/kzqxDqIO4m5KBSkvhsmzdU4f+zASrSYLPKDjM/MwwmJp2j
	 L5TFXKxRyu0RznIoluTE6jqd066Zc3lIur5wSo3O68YZT7ykwCkf7hU/go05SSGJ+Dctb
	 8dggghFJh/kvfQqRWZev0B90IyuUoOEqMUHTkl2PgIKtd/mqqpvEpfBvA2Uuf3fzWGPUN
	 rMz/ymnX2jsR9D3d3sQqHmmQmbkTlxLE4xMPs4pFzZVNEx/479wNvFDW9H8r1TTljGTBc
	 6r7wCWl4neQ8WV+kILnNd5LhoQgfqg0hZc+J8UeIfFtjdJZHIDzweUwwttfUVkYqBUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVfAjCAR;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2457606A32F
	for <linux-modules@vger.kernel.org>; Tue,  8 Dec 2026 15:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2457606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVfAjCAR
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so33631785e9.2
        for <linux-modules@vger.kernel.org>; Tue, 08 Dec 2026 07:40:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796744405; x=1797349205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7KqWfWHzbtOt2fzV8L+027WssUqOhhPQ1L+E+/xxatY=;
        b=mVfAjCARCx5cJMBReAm2pZKZOSU60gQwSaqgM3gdeVz98m8qyTwKQu2yA0tLuN4E35
         5/v1OUIBtJLk+NA1MljpvGpY1uw+3NYStgY8UCII7owaQQl+MGIcO7bUnXPcXHHuRtsA
         Ju44bESgI7sk0FY5pFcWJFdlPuj7oz6o1tLP8fhy3wgWxSj4oYO80K80yFvA5sfZ79Zq
         rdSEkmbmu6BjhVMGI4ZxwjiQcb+Wq36H+ElhnHLd3Vzn7+aQzVnladrBB/Vwy+dJhl9Y
         XfdaYoTCeIPv5gEQ/BSV/NFNRy+zVqc8nrJbeRp9NrALwuijD9SZvu9o0tD5xNLc5NPl
         e2Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744405; x=1797349205;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7KqWfWHzbtOt2fzV8L+027WssUqOhhPQ1L+E+/xxatY=;
        b=EOPd/xPAGzr3FGeW8Gx9SjiSlJQ4rtQxKPNcWOdPh8xk+frhwi+tQDSzBpHo0dzKUE
         mhQJdd08vL3+XF6HUf8YskSUYxjaO5OqNcnAl+dr92pZOAxv2vF8VPITPqjp2Y4zGzlr
         O36mhfjUt0Os13kHcvkPqXZZirfcvrkm5dt1tlr9quGiJA3JHh9xn/kloNMeONPr0ZHS
         q6tXaR6JNhlWQgrZ2SHaelxLGQL8+OQ43WeVASNFnJs4GFosFUzf03rOrlPhfDfw6mVQ
         N7TBgUsFn+/D/G1vgHl77eMtIcny3R2vUFNtvmmd9+Qnl/Y58upd/pVfVKJhJADnxish
         hT+g==
X-Forwarded-Encrypted: i=1; AL+hErFH+0I9D42T7iQF00CjpfrzWC2AMuacfSuo7KFRJdwHlwGNIKLyDJft0UkfdwGkSO2RlMZXpWrvfCeXCxnQ@vger.kernel.org
X-Gm-Message-State: APuU4Z/JuoI8zj2mkv+sXqfRzirZ2SE2TVnTXAJd9d/vMCJIiIkPKp3W
	hEkO2zO9EQr4HUGzX3gEqeM711EWf9Ys4p5Id95wislxQCjZWhPsxsjL
X-Gm-Gg: AZFdTZdSXinszof1YL00r0xNyXaD/JpSKACth7I5xK129VEn4+UOVgiz70tA8HI3ibb
	OiSpYxsqKy90y2xQv9PHhTQJn+T77sNOLCPOt7r8PWuKXLmIWXMhzHnBH366DK2fXuLo2VKLjbE
	Drok71WbyDBAa4Zt37k6P8GGkEQObqQjoP5rX+yW7Vasjd40Wh2bEaBjTSqN2SiXpOgDt+Vvc2q
	2FhvETF7JIHLdVnqfguBlcuSZ8Lzn1CwCiDQyKElLcFpDLCdLDrQXWEa7FQg6ZqTAFJ4qmIM52z
	bqPT/zPEzr2meLsuOutR9h5cuVbkgvmWr/ey6rSEVEFVUf297MwTsfZl+CSnOL9ycGQeXLGeopS
	+C8j1Hiuriq43GiBnxy8/H/GMI9TC8lus8ypMhXEph/80kWl65BqqfBuTQdYjN5e1woX/BMUYdR
	tTuwAwDWo0n4AnXqA8vBWiAqzJqfYHtZn/a1aYGQ+tSu+c9PmiTaaJrVA//BE4iEfEy0GmRpqti
	r1Qq0b3G4gtlAf3kN+IvJpiAfV1/mEdxS45xZwyVVwVIXVdzi7c29KN8GwXQfTH8rd8dkl9IVQz
	pvmMVNk60fWJebWRYEjnTszuxAmIXvN+fdoQb7+8JnM4V10KE7lqtRYFkIS/oER8
X-Received: by 2002:a05:600c:848d:b0:4bb:6947:3e1d with SMTP id 5b1f17b1804b1-4bbeb8eb88amr246457895e9.20.1796744405063;
        Tue, 08 Dec 2026 07:40:05 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bae488sm95804195e9.4.2026.12.08.07.40.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:40:04 -0800 (PST)
Date: Tue, 8 Dec 2026 15:40:03 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Stanislaw Gruszka <stf_xl@wp.pl>, deduce@gmail.com, Masami Hiramatsu
 <mhiramat@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>, Luis Chamberlain
 <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez
 <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, Aaron
 Tomlin <atomlin@atomlin.com>, Krzysztof =?UTF-8?B?V2lsY3p5xYRza2k=?=
 <kwilczynski@kernel.org>, Yaxiong Tian <tianyaxiong@kylinos.cn>, Tiezhu
 Yang <yangtiezhu@loongson.cn>, Mitch Hen Chez <mitch9654@gmail.com>,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] ftrace: Drop weak function locations of modules
 when loading them
Message-ID: <20261208154003.4de9ed25@pumpkin>
In-Reply-To: <20261208093217.78d9ac07@gandalf.local.home>
References: <20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
	<axbZLf14HnDcko0K@wp.pl>
	<20261207181941.3384cac2@pumpkin>
	<20261207133246.566a3ae9@gandalf.local.home>
	<axcMzCDtSkvU_6Oo@wp.pl>
	<20261207151259.6856a23e@gandalf.local.home>
	<axcevklltJ7smt4e@wp.pl>
	<20261207233121.3be2a7f0@pumpkin>
	<axfbqM9a1IV-qRjg@wp.pl>
	<20261208112914.689f047c@pumpkin>
	<axf6aCvtRMOljYGi@wp.pl>
	<20261208093217.78d9ac07@gandalf.local.home>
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

On Tue, 8 Dec 2026 09:32:17 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Tue, 8 Dec 2026 13:39:04 +0100
> Stanislaw Gruszka <stf_xl@wp.pl> wrote:
> 
> > I haven't looked at the patches yet. The idea of storing traceability
> > information in kallsyms sounds reasonable to me, but it would also
> > require quite amout of rework. I think Steven should comment on that.  
> 
> The thing is, the tables have to be ordered by address not name. The
> setting of the events are done by name but that's the slow path as it's
> human controlled. Finding ftrace locations is done at run time by kprobes
> and other functions at execution time (hot path) based on the address of
> the function so the way the data is stored is optimized for that.

Does that need to find all possibly locations, or just those that
have already had a trace attached (normally much smaller).

> I really do not see the advantage of storing tracing data with kallsyms
> especially as a lot of symbols are not traced.

The kallsyms code has three big tables:
1) Symbol addresses offsets in address order, 4 bytes per symbol.
2) Symbol names, variable length records in the same order as (1).
3) Sorted symbol names, indexes into (1) (current kernel) or (2)
   (with my speedups).
There is a much smaller table that contains the offsets into (2) for
every 'nth' symbol. Currently every 256th, but 64 is a better choice.
The kernel I'm running has 124k symbols.

The mcount_loc table is 8 bytes per call and has 47k entries.
So you could add 3 bytes to every kallsyms symbol for the same memory use.
All you need is the offset to the place to be patched.

kernel startup reports 46k symbols and allocates 184 pages (16 bytes per symbol).
In total that is about 1MB of memory that is rarely used.
I'm sure that could be allocated 'on demand'.

I just looked at amdgpu.ko.
About 18k symbols in .text, all but 250 of which have mcount_loc entries.
Most of those are perf_trace_xxx, trace_event_raw_xxx, trace_raw_output_xxx
and __bpf_trace_xxx.

David

> 
> -- Steve

