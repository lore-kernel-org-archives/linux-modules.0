Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677315;
	b=3jfuCMYRDvUqt3DijPgZKhluXEnxjjq1Ba1zuHMiKZPTdlvt9gJeJdBL3NKTUJ2ormRz
	 pbOLvzHymPF4bMIbaLYTErCMuB4gTYBDMECUlzRAPpKV5yX506Ztef2SR9RDcFjQOKpbb
	 zFm5zgZRNZPRfG3lAvkizoC1lFMGwhUL1b0BJJIuO+6D1Ft5P2ZLEnJU2lMpTmMCbi42j
	 59V4UsSxolni6miIzjF7kHrI/okfGHxt8gCoTp/DSQ+OhDIbIwsiXFc279MYqpICT7/LL
	 WnG5xYgrOUhDTdlEtEyb5DljtprGwpSsf5DNaHV/1MW53ZgqYuozznvAiBr0AKLalCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677315;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=2Cpx4QKz0ZaMMfmDXegh6a6S/Vh1sJ3ve+AP2G3VblI=;
	b=atOREVvTr2zKEJZZZ7oFJi0cd1TRCXClFY9JOZnertHj56vivD+dPmvrXNNVjELq3nUZ
	 6NIMx3JWr2j/cgLJTrcXN6nfLu7XDM+8fF6tEKbfqVQzHpOXnESzZykJBxw5/exootzCN
	 GQ1EMZ6QNQ8rDcp6w39RPvkM6xe+hCxR7XC68xLM7LIXD0wAyYqV41k8Rc8YfO6NzhutA
	 G38JxlJZkwmdf1XxLF4MLBLWZHEDUHl3l01fAtIHEFs6s/jCHdgqfSAfYy1hFJ5vU5KPm
	 G2dbDIZvX7oqN3Wc1MaADJ+jWPuwZCdK1SjA1hHsZOm6lntli/cUHC3zshpyG/SSRYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=oxFayCeD;
	arc=none smtp.remote-ip=212.77.101.9
Received: from mx3.wp.pl (mx3.wp.pl [212.77.101.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A94D606A31C
	for <linux-modules@vger.kernel.org>; Mon,  7 Dec 2026 21:01:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A94D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=oxFayCeD
Received: (wp-smtpd smtp.wp.pl 42291 invoked from network); 7 Dec 2026 22:01:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1796677310; bh=2Cpx4QKz0ZaMMfmDXegh6a6S/Vh1sJ3ve+AP2G3VblI=;
          h=From:To:Cc:Subject;
          b=oxFayCeDoYDMim9UBH7pftJiZXm9bVPzTBiIX1RVRtyOsfYawiuw+UwumSo5BtdOq
           k1ze5I8XSPhqYJRG+RY5U7tvePFd1MuJ2HLkrhi0sRymOywF5jydaXSzDSvqj8vcX1
           RYu85laHVEzovIlb+OGlgh1qW1q+PIknNcGk+CACa0Ra8srJBuByWC41V/++ecs/bB
           5ZP196lIu5x1KMWS86Y73dbf6SDjBixv9P/fcM8/kDOLoFbNLeFtXHHsiSe1FrU6M0
           WdO2GZNwUbvXt/inGEmCRWYFAAzUAY83dXf/RhVYewXOjK1IgzCzgQQ5ta3GtHaFfP
           ggAx48/0TXgNQ==
Received: from localhost (77-236-5-223.static.play.pl [77.236.5.223])
          (envelope-sender <stf_xl@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP
          for <rostedt@goodmis.org>; 7 Dec 2026 22:01:50 +0100
Date: Mon, 7 Dec 2026 22:01:50 +0100
From: Stanislaw Gruszka <stf_xl@wp.pl>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: David Laight <david.laight.linux@gmail.com>, deduce@gmail.com,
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
Message-ID: <axcevklltJ7smt4e@wp.pl>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
 <20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
 <axbZLf14HnDcko0K@wp.pl>
 <20261207181941.3384cac2@pumpkin>
 <20261207133246.566a3ae9@gandalf.local.home>
 <axcMzCDtSkvU_6Oo@wp.pl>
 <20261207151259.6856a23e@gandalf.local.home>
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
In-Reply-To: <20261207151259.6856a23e@gandalf.local.home>
X-WP-MailID: d9bb757d8a8c3446c902cb8c710cf1da
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [gQN0]                               

On Mon, Dec 07, 2026 at 03:13:09PM -0500, Steven Rostedt wrote:
> On Mon, 7 Dec 2026 20:45:16 +0100
> Stanislaw Gruszka <stf_xl@wp.pl> wrote:
> 
> > > Now, I forgot what's the issues to doing sorttable and removing weak
> > > functions to module code at build time. That would remove the need for this
> > > patch set.  
> > 
> > One possible reason is the build-time overhead. It has to be done for
> > any build module (or some program has to be run to filter modules
> > without weak symbols).
> 
> That wasn't the reason I had. It needs to do the work at runtime too
> (sorting the tables). The overhead of this is really small for build time.
> 
> > 
> > What I'm proposing is essentially like:
> > 
> > #define __weak		__attribute__((__weak__)) notrace
> 
> Yeah, but this then does make it impossible to not trace weak functions
> that are not overridden. It may not be a big deal for you, but it removes
> the tracing scope.

Yes, that would make them impossible to trace. But we are talking about
only ~30 functions. All but four of them either return a default value
or have an empty body. It might also be possible to make those four
functions non-weak by using CONFIG_HAVE_* options, but I haven't checked
that.

> There's already work to remove notrace from inline, we

FWICT there are tens of thousands of inline functions, so that is
indeed a big deal. But weak functions in modules, IMHO, are not.

> don't need to add it to something else if there's a better method.

I hope that method will be simple and fast (no code is the simplest
and fastest code ;-)

Regards
Stanislaw

> > [But have to deal with possibility that __weak can be used on data,
> > so introduce __weak_func define and use it for module weaks functions]
> > 
> > This should eliminate the need for handling of weak functions in 
> > modules, both at build time and at module load time.
> 
> -- Steve
