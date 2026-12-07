Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667588;
	b=e5rrWHxjIxyTEj4eD4kVT1p+NLhiiC5UhFgiLuLgSo937yXmZR4s4qOI/fztXEcsg59e
	 q1Y1YXoC/rUh4a6Fv8J7eBVDkg/9ascve6FS1Y+mBtOjU3lLVopFGF2DDDQ/rJnJ5dlGM
	 bNPsEQz2OsPsCfvaAd3/gEPH4CFggutrS70wFAq43ehJnLA2UuDrB7Pm7XvLlzVgjY/g2
	 FmZD6Ic6YXksbqcmsny1+QvKVEVlQ2ny6xi9lAkiB6VkaLzPJAZbH28NUMVogbgEjMt/Z
	 Sl+JiNgYOP6GIU8XdnjKkmnWO6eGzbiR/l/RajoQ58CJbI4ZvMTLk/Lsuw8BtEEkAPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Y+GrAA9PG5q/aSsomZRWiKqehrRCurcsdmvhCEc321g=;
	b=H8d579YiP3bBAufB+TEax3wTJd74n/qPPX//OfAyam30PcFQ6CCQoS9ku/Qm0BNXn1so
	 pKx3P0bwJDgn3aO4eRfvXg/jkhSrimcMlRFUpGqJ6rSN85GRFM5XJecIh9I74MT6wl9vn
	 ZQOc+9TH70JQUOWDUTmHxnP1G2gHvQg2ps6hg0uDDAj05evJUWXyiRj3zWa31MmO7ZkxG
	 5ocN2g3mLrZAuIhiiwA+BAMX/v4a8UsjwHBCjPFV7jOpffykE9WHQhS3cNbeqlqdOTYBW
	 Yh3w5fzrLRmwKUCapABMI/vVdbBdtlOs58/PEXGmwQYLZIxIYd0l6gUrMSZOIMBSJqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cYHcJ1pH;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BCF606A699
	for <linux-modules@vger.kernel.org>; Mon,  7 Dec 2026 18:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7BCF606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cYHcJ1pH
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-93f20b304c0so366567785a.3
        for <linux-modules@vger.kernel.org>; Mon, 07 Dec 2026 10:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667587; x=1797272387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y+GrAA9PG5q/aSsomZRWiKqehrRCurcsdmvhCEc321g=;
        b=cYHcJ1pHq+qZk9JzVbKcwGi8bkQIbDmK84HkBF6EXsu+/2dI2Ee1BNR/yHCeJu8m0F
         0KPirfIjL+M7v8h4rIBrQtVFtzqR58EPOlCmIRp1SOGQqh6Cqt7/IYoumV/rqYVm0Tnj
         S6/n9BzdFQVbj3fNqmKrn3HRqEkoGGSn+D7NyYJPBRjmldnP/oPVf2G+T0rmo9JcWFrz
         wqIPcuGuA23yWG6LPAnzytz3ycVSFhDke0Tih6mcpKA+Utyeu7q5ys38hzekWLA6B2Tj
         TP49NgcedxBl3lWhvlE6iIizMkulZSVpaqSo6CQBcvHlBuijDktrHtySpYeD5m915yDk
         aoDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667587; x=1797272387;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y+GrAA9PG5q/aSsomZRWiKqehrRCurcsdmvhCEc321g=;
        b=zeVfT3PYYRBP6HyPxUuH1MgDoxpDa3ndw6mvwU3yhAYYijjrzZ5zJD8FILblrpQ8lt
         13jFB/j0S4pYoYBwXYCW4MnjRYxRYOV4Wt1XkLrkhpxE2w/ViPa2mV0bwZp7bC8lvvEW
         60tDUrALTqBroO1XToyDpqxVnjCuXvOcKq+fXiODY7EDp2tBmD7AaqJzNkLOkJVEBk49
         Nnl5Jl5x+LPrRWJCmUzoTg0JcgRaiYUgPBA/Y2S9gmBjlg648dEB/731djkKSGhoUJlF
         JawkhGdwBaAwtDRD9j6Zhx80G8XGqOegCyh5/L/4uMrsOTG5cfG0aWdXSCP7hfhmdIbn
         u9wQ==
X-Forwarded-Encrypted: i=1; AL+hErHBKVHYLipaQSdSBFEEnQ3dj/9Ldl2oM6iqKxh3W6wYZEsdvORw+l9+7FAySHM4SIThPjwmhR3d9tcxmc2/@vger.kernel.org
X-Gm-Message-State: APuU4Z9eQZmniAv9NrBxChIh5g+oYY/vVUZXS2zZw9YjMz0D3NxS1g57
	rrvm5KPLRHGpwPVfI+SqRPRqt16cmPWl4ya3dsALa53X8gdoTTBBAAbF
X-Gm-Gg: AZFdTZdqRFsXuqeLVuG/knEePvzuF4jHaLKpwEWvdijZ1dDQ5ot8coKfHvQYl97NF4x
	Xq8igXE3ksIv2Flw6UMd7YtGLKoHNvKKtCC6tMKwx4qm4cz+Ix1sgA3TSfNRz+iv9o9HkHSGJlG
	Ln+DzGmBO3BDWxOVUXsawZVMme9YTGm2bgUbB8gwF7UmwgQRaUjO45p+K6f0wtNuyhFtCcc3wBF
	mvgZbvyznjuduMEbCrXPt4gswWkRXjkmAM+vFGWGIMffMtHptOtetfVideGYhMravOKzl20iuTd
	xRwU8AEg+YrG2XGyV0rdixk7Ud3lbs2FYJgx0Qz10nsZ+ikgOwleM4cScIYPPQxOz2QK48pcLxF
	UbxKmkIllOYkmTB+OqB2U3rlePHjGG3pIBn4RyCF2ObV/VRinBmONIhh7/MooFR0oNu8JXcJLkf
	Jb2Te0tbFe+YB1m/SjX2DwIKfNMJuOHl0kHIVSi3odoxKzCXFNHZSlt6HkpDkMHyyQRpbgpZChC
	hJX15pSXJFvDIlBKsnv9SiOsQwlHo+utS5rBubyQjP1/f8k/JaNBj4DTZPzU8rwdaRyMUfzOhi2
	4RvicbJvpaANfVThznSdIs1D/50LnBhg8NXeM7wl2qFetsDQ1OsvduhveG8ot/qc
X-Received: by 2002:a05:620a:29d4:b0:93e:c12c:9dd0 with SMTP id af79cd13be357-94a82f12a0emr1764247885a.80.1796667586586;
        Mon, 07 Dec 2026 10:19:46 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47d6f9sm982820185a.10.2026.12.07.10.19.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:19:46 -0800 (PST)
Date: Mon, 7 Dec 2026 18:19:41 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: deduce@gmail.com, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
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
Message-ID: <20261207181941.3384cac2@pumpkin>
In-Reply-To: <axbZLf14HnDcko0K@wp.pl>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
	<20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
	<axbZLf14HnDcko0K@wp.pl>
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

On Mon, 7 Dec 2026 17:05:01 +0100
Stanislaw Gruszka <stf_xl@wp.pl> wrote:

> Hi,
> 
> On Sun, Dec 06, 2026 at 10:19:15PM -0600, Lawrence Lin via B4 Relay wrote:
> > From: Lawrence Lin <deduce@gmail.com>
> > 
> > Since commit b39181f7c690 ("ftrace: Add FTRACE_MCOUNT_MAX_OFFSET to avoid
> > adding weak function"), ftrace_module_enable() checked every ftrace record
> > of a module being loaded with test_for_valid_rec(), scanning the whole
> > module symbol table per record under ftrace_lock. Commit 976c208caaf2
> > ("ftrace: Speed up module enable by binary searching module symbols") made
> > that check binary search a sorted copy of the module's symbol addresses
> > instead.
> > 
> > Commit ef378c3b8233 ("scripts/sorttable: Zero out weak functions in
> > mcount_loc table") fixed vmlinux at build time, noting that the real
> > solution is to not add a weak function into the ftrace table in the first
> > place. Modules are not covered by it, and still keep such records: a weak
> > function in virt/kvm that arch/x86 overrides inside the same kvm.ko keeps
> > its mcount location, has no symbol, and stays in the table disabled as an
> > __ftrace_invalid_address___ entry. In an x86_64 distribution build of
> > v7.2.5, kvm.ko has 18 of them; none of the other 6483 modules has any.
> >
> > Do the same for modules when they are loaded. In ftrace_process_locs(),
> > after the locations are sorted, find for each symbol of the module, by
> > binary search, the locations at most FTRACE_MCOUNT_MAX_OFFSET after it,
> > and zero the locations no symbol marked. ftrace_process_locs() already
> > skips zeroed locations, so no record is created for them, and
> > ftrace_module_enable() no longer has to check records or build a sorted
> > symbol array; drop ftrace_mod_syms and the enable-time check. This costs
> > one bit per location, about 2 KB for amdgpu, and O(symbols * log(records))
> > time once at load.  
> 
> Are there good reasons to have this code at all? Wouldn't it be simpler to
> mark weak functions in modules as notrace, as proposed here
> https://lore.kernel.org/linux-trace-kernel/awFSpF86nx3t1g07@wp.pl/
> ?
> 
> The one reason I can see is that those function will be traceable if not
> overridden by strong symbol. But is is this really worth the additional 
> complexity and module load overhead just for 18 kvm symbols and maybe 10 
> more from other modules ?

With so few weak symbols to worry about, why worry about the optimisation
at all?
IIUC all the ftrace requests are first looked up in the symbol table,
that lookup won't return a weak symbol so the corresponding ftrace
entry is never referenced - or have I missed something 'blindingly obvious'?

I've also been thinking about the table for the kernel itself.

AFAICT scripts/recordmcount.pl locates all the relocations to [_]mcount,
build a list of the addresses, and adds it back into the .o file.
The kernel link merges all those sections together.
For arm/arm64/riscv/s390/x86 the table is sorted at build time (by sorttable)
otherwise it is sorted during kernel startup.
Kernel startup also patches out all of the 'call mcount' calls.
At run time any ftrace request first looks the symbol up in 'kallsyms' and
then does a second lookup in the 'mcount' table to see if it is possible
to insert the trace hook (loosely re-instating the 'call mcount').

Why not add a bit to the kallsyms table to indicate that the function has
a patchable 'call mcount' and remove the _mcount_loc[] array from the loaded
kernel image.
It ought to be possible to do this in scripts/kallsyms.c.
Still run recordmount.pl, but make the output section not have 'ALLOC' set
so that it isn't loaded (is that possible??)
I suspect it also ought to be possible to make the table have relative
addresses (like the ones kallsyms generates) that ought to make it easier
to parse at build time, especially for relocatable kernels.

You do need more than one bit, on x86 there might be an ENDBRA and I think
ppc might have 4 or 8 bytes between the label an the location to be patched.
(I'm not sure what arm64 looks like, it has an offset of -8 for something.)
But that is a few bits that could be added to the symbol name entry
(I'd probably put them and the symbol type (currently compressed with the
name) into a separate byte - cost maybe 4 bits per symbol.)
On my x86 kernel mcount_loc[] (8 bytes per mcount call) is pretty nearly
exactly 3 bytes for each symbol on kallsyms.

Does ftrace allocate another larger structure for every traceable symbol?
Or just the ones that have been actively traced?

David

> 
> Regards
> Stanislaw
