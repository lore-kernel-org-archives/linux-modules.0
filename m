Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726396;
	b=ssYBCXt0ttComc4d76OEGClz3fNHaJzWJEP0e9IiYpg1yJdqUdDwsPEufpVqxyX4ldDW
	 THTkzQF5yYJZ1UbwnMusrqNtN9KlVyUxZPKkHMyStglh4jYlNghm0PUr/ktsfb+xskben
	 7+Wr1B5bKIdz5yhFg+yH+g5vWKS8RRz+9eWUMvW41MP4l0r1cbKE/uzMWVKExwJ21oi9z
	 NY0E2+5CZ1+3Nsi5CXTopbkhiwugL4LjhRvJDYt7q9S4fAaoR/djO/e6cxZnielso4Rpu
	 WXmWBhydwa9K37Ozg2/cAMrv6wAghb1lsGhnK4GmT3/Wv7XzQ3R+pCvsEWprV8/k12Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726396;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=wd3KONuk3xn/tCNMIVHj+R5KKgkb75o4oEs+AxI6KqI=;
	b=rb3J2gs1QwA4ju4cxKmCxtHolmVVtjohz1U7X8w+tMz0bdFFEJiKDUvfUnwU+l13jkyv
	 /2a+k/E0Vi+elOQyljb09pDKcJit9BTibVn52Y25wPrDJIut72uHod+PXsFWFschVwgRG
	 1O+BNwW6bjMY0DclFTK+LhkvDWLWbnDkZ8AsHnDqpVpTnRtKyGnPtdf0haJhpLIXpJDn0
	 3/CDWB9DUNKyV74lspPMZ+tfkGRhYZH6NOSAyYvcRtCIEIf5LMFdIdIqWvwF0JfOZcvDu
	 +R24upgr+29iyWe1yd3KKjBSmMzB1dAUthJHwL0pjubceTmEC4d8SVPyP65N5qVt4HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=IjfX2Tcn;
	arc=none smtp.remote-ip=212.77.101.9
Received: from mx3.wp.pl (mx3.wp.pl [212.77.101.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 277C1606A31D
	for <linux-modules@vger.kernel.org>; Tue,  8 Dec 2026 10:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 277C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=IjfX2Tcn
Received: (wp-smtpd smtp.wp.pl 26406 invoked from network); 8 Dec 2026 11:39:53 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1796726393; bh=wd3KONuk3xn/tCNMIVHj+R5KKgkb75o4oEs+AxI6KqI=;
          h=From:To:Cc:Subject;
          b=IjfX2TcnGQAW5BgLmxYeOgwekzzLb0VYTWLuNf/vgg3D5qjg6bv85d+v/NXw4CZO+
           SIOy7PdqCwA3crTLzkSQvPMF39twOt9KVOAEvzP3lrhX4QzplPuwu8OuabFBc0m9gm
           QIzkxc82fC3vrOr7Qe222bwTwaqiB/cDVSi/sFp/EysWHU9n7QDkeMV83+DA1JI2Ou
           SpiNGLbT11ARL1Wnp54jnmxTGHyw903iDLcZfZ7xbtmYuzaJ3PnSnELKH2AdaHxa0l
           lyJHdGdBOjdf/1VuA1SOh6QiqAhGJHJDi+zY4BRnAwwmjVtWx1d8F00ImGevLyOlNl
           fsQ0M9qZM2l4Q==
Received: from localhost (77-236-5-223.static.play.pl [77.236.5.223])
          (envelope-sender <stf_xl@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP
          for <david.laight.linux@gmail.com>; 8 Dec 2026 11:39:53 +0100
Date: Tue, 8 Dec 2026 11:39:53 +0100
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
Message-ID: <axfeeRxV9xTHdukH@wp.pl>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
 <20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
 <axbZLf14HnDcko0K@wp.pl>
 <20261207181941.3384cac2@pumpkin>
 <20261207133246.566a3ae9@gandalf.local.home>
 <axcMzCDtSkvU_6Oo@wp.pl>
 <20261207151259.6856a23e@gandalf.local.home>
 <axcevklltJ7smt4e@wp.pl>
 <20261207233121.3be2a7f0@pumpkin>
 <axfbqM9a1IV-qRjg@wp.pl>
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
In-Reply-To: <axfbqM9a1IV-qRjg@wp.pl>
X-WP-MailID: 6e348a0947c1e056eca9cb9d9466b7ca
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [YcOE]                               

On Tue, Dec 08, 2026 at 11:28:00AM +0100, Stanislaw Gruszka wrote:
> On Mon, Dec 07, 2026 at 11:31:21PM +0000, David Laight wrote:
> > On Mon, 7 Dec 2026 22:01:50 +0100
> > Stanislaw Gruszka <stf_xl@wp.pl> wrote:
> > 
> > > On Mon, Dec 07, 2026 at 03:13:09PM -0500, Steven Rostedt wrote:
> > > > On Mon, 7 Dec 2026 20:45:16 +0100
> > > > Stanislaw Gruszka <stf_xl@wp.pl> wrote:
> > > >   
> > > > > > Now, I forgot what's the issues to doing sorttable and removing weak
> > > > > > functions to module code at build time. That would remove the need for this
> > > > > > patch set.    
> > > > > 
> > > > > One possible reason is the build-time overhead. It has to be done for
> > > > > any build module (or some program has to be run to filter modules
> > > > > without weak symbols).  
> > > > 
> > > > That wasn't the reason I had. It needs to do the work at runtime too
> > > > (sorting the tables). The overhead of this is really small for build time.
> > > >   
> > > > > 
> > > > > What I'm proposing is essentially like:
> > > > > 
> > > > > #define __weak		__attribute__((__weak__)) notrace  
> > > > 
> > > > Yeah, but this then does make it impossible to not trace weak functions
> > > > that are not overridden. It may not be a big deal for you, but it removes
> > > > the tracing scope.  
> > > 
> > > Yes, that would make them impossible to trace. But we are talking about
> > > only ~30 functions. All but four of them either return a default value
> > > or have an empty body. It might also be possible to make those four
> > > functions non-weak by using CONFIG_HAVE_* options, but I haven't checked
> > > that.
> > 
> > Aren't those the functions that are overridden my a real function (with the
> > same name).
> > The ones that aren't overridden still get called and you might want to
> > trace them..
> 
> Well, yes, my concern is the cost of keeping those few functions
> traceable.
> 
> > I'm not sure whether you can use a weak symbol inside a loadable module
> > as a stub for one that may be in the kernel.
> > I'm pretty sure that works for userspace shared libraries.
> 
> FWICT a weak function defined in a module can only be overridden
> by a strong definition at module build time. So from the .ko file
> we already know whether the weak or strong definition is used.
> 
> What is causing the problem, and being root issue here, is that
> the linker leaves the weak function's code and its corresponding
> entry in symtab.
I mean - linker leaves the weak function's code and its 
__mcount_loc entry, but _remove_ entry in symtab.

Regards
Stanislaw
> > David 
> > 
> > 
> > > 
> > > > There's already work to remove notrace from inline, we  
> > > 
> > > FWICT there are tens of thousands of inline functions, so that is
> > > indeed a big deal. But weak functions in modules, IMHO, are not.
> > > 
> > > > don't need to add it to something else if there's a better method.  
> > > 
> > > I hope that method will be simple and fast (no code is the simplest
> > > and fastest code ;-)
> > > 
> > > Regards
> > > Stanislaw
> > > 
> > > > > [But have to deal with possibility that __weak can be used on data,
> > > > > so introduce __weak_func define and use it for module weaks functions]
> > > > > 
> > > > > This should eliminate the need for handling of weak functions in 
> > > > > modules, both at build time and at module load time.  
> > > > 
> > > > -- Steve  
> > 
