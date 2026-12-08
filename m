Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733553;
	b=OjzKCgye/V6Zcx1SkcHYRnflMxOKOuF0zo3ppA8jC3tlFQ42+yTaNirM31DxcC2QkdNN
	 RGFaaepTFzlb22bKOMNjTrImppsbbxow38WyKx5D17ilQy8OKX7WZh0a+BNovArxkLJOS
	 7J5XN0dF758d7XW1fnakWhLuphZFu0TbiD+hhLbaE1V3NjX0rn0uBAOeSwNLHbweuW9AR
	 MXbRuXHU0WLd7bVYmsZeuxcdwQuFqMNZqMBQgjs4B2uDcLmuu+wj8zkteW4dnqb0gLo+W
	 eHha26wBjHpRWymSiIQSAdowuUxQKtz82w5knUqsVA0LEq1tHcY6gYLcMvImL6hUuwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733553;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=0TNqxkpfJopedQ3qm6ScmjdHLH+RpC0KFVRHcbyH3UQ=;
	b=dELFwufwKsrBCkA9PmaA7LbJSOL/Dje5h7Yf2GPfcy6nc0IDXj3aMZyf9CBPiYmeu3/P
	 sTy59QEycwhc+g8Pazuzdd/2i+4YKahlS3RlUfYySYMCck7HgeaD323UXSR6DvW6lLnbK
	 VAa/uigNMvn0N5caGLnY47EaT9FjixxeNmRw6SilOgqEqdOxb56nHICYHBrznH0UYPPhh
	 IqTN0rsgcQbE1kp10ucSqAkj1UswzccIHbsxAuuSWePwTR5TrH1+oMw2UMvMxtqY+GdYi
	 sUIOCvKUFsolaaMIfYOpd5T4UHkmxcV/ZOKdsI943GwtF1+pfSgahhmBBSGghfy0Lvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=jUYXvgqs;
	arc=none smtp.remote-ip=212.77.101.12
Received: from mx4.wp.pl (mx4.wp.pl [212.77.101.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6042606A32D
	for <linux-modules@vger.kernel.org>; Tue,  8 Dec 2026 12:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6042606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=jUYXvgqs
Received: (wp-smtpd smtp.wp.pl 29230 invoked from network); 8 Dec 2026 13:39:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1796733544; bh=0TNqxkpfJopedQ3qm6ScmjdHLH+RpC0KFVRHcbyH3UQ=;
          h=From:To:Cc:Subject;
          b=jUYXvgqsqz5mVEY4Wn8ajP+7Oj/xpxEXOEVg2Q/i/Nf03mSAWcNMEczMbjecUoPIo
           BV2Rg6ljLU/f9oiUjw8DRQpfL6Mgcp9KQn7870TTM6jSRybl/NQtqUoY/xdOqj/Wis
           oAFny4++UaJqM5HoGIUbbgj9/dzobNM+0ZUcyVe/Nh88sUQjo97TKk+/Ov7bTxFXMm
           DcB6jZmPFM2ZlZ/4flJgfwWFrWmfcEr+CGlryvRI6Hox4h4x8nHUQZ+fgc7c4qmWHn
           BhTmcp9k0WGazG2TJBeh8HqoT1EQj0GAne9JbKqdZgr4MrW3AWwY1u1MA1T2JQ2dXU
           p+kZS+Ns/eNww==
Received: from localhost (77-236-5-223.static.play.pl [77.236.5.223])
          (envelope-sender <stf_xl@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP
          for <david.laight.linux@gmail.com>; 8 Dec 2026 13:39:04 +0100
Date: Tue, 8 Dec 2026 13:39:04 +0100
From: Stanislaw Gruszka <stf_xl@wp.pl>
To: David Laight <david.laight.linux@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, deduce@gmail.com,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Aaron Tomlin <atomlin@atomlin.com>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Yaxiong Tian <tianyaxiong@kylinos.cn>,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Mitch Hen Chez <mitch9654@gmail.com>, linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] ftrace: Drop weak function locations of modules
 when loading them
Message-ID: <axf6aCvtRMOljYGi@wp.pl>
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
In-Reply-To: <20261208112914.689f047c@pumpkin>
X-WP-MailID: 834dbeb510aa51d5bdd4fa02df5c3b40
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [8fNE]                               

On Tue, Dec 08, 2026 at 11:29:14AM +0000, David Laight wrote:
> On Tue, 8 Dec 2026 11:27:52 +0100
> Stanislaw Gruszka <stf_xl@wp.pl> wrote:
> 
> > On Mon, Dec 07, 2026 at 11:31:21PM +0000, David Laight wrote:
> > > On Mon, 7 Dec 2026 22:01:50 +0100
> > > Stanislaw Gruszka <stf_xl@wp.pl> wrote:
> > >   
> > > > On Mon, Dec 07, 2026 at 03:13:09PM -0500, Steven Rostedt wrote:  
> > > > > On Mon, 7 Dec 2026 20:45:16 +0100
> > > > > Stanislaw Gruszka <stf_xl@wp.pl> wrote:
> > > > >     
> > > > > > > Now, I forgot what's the issues to doing sorttable and removing weak
> > > > > > > functions to module code at build time. That would remove the need for this
> > > > > > > patch set.      
> > > > > > 
> > > > > > One possible reason is the build-time overhead. It has to be done for
> > > > > > any build module (or some program has to be run to filter modules
> > > > > > without weak symbols).    
> > > > > 
> > > > > That wasn't the reason I had. It needs to do the work at runtime too
> > > > > (sorting the tables). The overhead of this is really small for build time.
> > > > >     
> > > > > > 
> > > > > > What I'm proposing is essentially like:
> > > > > > 
> > > > > > #define __weak		__attribute__((__weak__)) notrace    
> > > > > 
> > > > > Yeah, but this then does make it impossible to not trace weak functions
> > > > > that are not overridden. It may not be a big deal for you, but it removes
> > > > > the tracing scope.    
> > > > 
> > > > Yes, that would make them impossible to trace. But we are talking about
> > > > only ~30 functions. All but four of them either return a default value
> > > > or have an empty body. It might also be possible to make those four
> > > > functions non-weak by using CONFIG_HAVE_* options, but I haven't checked
> > > > that.  
> > > 
> > > Aren't those the functions that are overridden my a real function (with the
> > > same name).
> > > The ones that aren't overridden still get called and you might want to
> > > trace them..  
> > 
> > Well, yes, my concern is the cost of keeping those few functions
> > traceable.
> > 
> > > I'm not sure whether you can use a weak symbol inside a loadable module
> > > as a stub for one that may be in the kernel.
> > > I'm pretty sure that works for userspace shared libraries.  
> > 
> > FWICT a weak function defined in a module can only be overridden
> > by a strong definition at module build time. So from the .ko file
> > we already know whether the weak or strong definition is used.
> > 
> > What is causing the problem, and being root issue here, is that
> > the linker leaves the weak function's code and its corresponding
> > entry in symtab.
> 
> But doesn't the tracing code have to look up the names in the symbol
> table in order to return the names to the user?

Yes, and for an overridden weak function, the kallsym lookup returns
a different symbol name. More details about the issue can be found
in this thread:
https://lore.kernel.org/all/20250102190105.506164167@goodmis.org/

> That is a slow(ish) path and the symbol table has the weak symbol flag.
> What you need is a marker in the symbol table that the function is
> traceable - then you can scan the symbol table and return the function
> names that have the marker set.
> 
> It wouldn't even matter if the 'call mcount' weren't patched out of the
> weak functions - they shouldn't be called anyway.
> 
> The combination of the 8 byte mcount entry plus the 16 byte per-tracepoint
> data is about 1MB on my system.
> Pretty much never used.
> Yes, if I trace all kernel functions I need all the per-tracepount data.
> But that is a very slow path and slows the kernel down significantly.
> (I've only ever done that to find a call graph.)
> Even if traces are added, they will usually be to a small number of
> functions (to my mind anyway).
> 
> That is really true for both kernel symbols and modules.
> 
> Big modules probably ought to have the compression (etc) done by
> scripts/kallsyms.c done on them.
> Ideally at build time, but I suspect it is doable at load time.
> The patches I posted (did you look at them?) speed up 'lookup by name'
> by a factor of 18 for kernel symbols as well as improving the compression.

I haven't looked at the patches yet. The idea of storing traceability
information in kallsyms sounds reasonable to me, but it would also
require quite amout of rework. I think Steven should comment on that.

Regards
Stanislaw

