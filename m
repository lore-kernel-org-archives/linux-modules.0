Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744758;
	b=PYAGClJYZl+2RF/wgrG6jq92ZIFaEKZmlOa7YdyUG52o5yEI0C/vLMa6vG7Ncp78Ksru
	 ouTwvQ+ta9BpjAB97TJSqibfEPLQcWnxY36Zo5VtBN/dkAVXKwBe+dI2dwWjRZV6FibJO
	 uE7nuDtR36llVSvotVYxVFZkcQcAYH5i5kwI81k8o2xPD/3wR0ZOn/lNepee0rD2/XCb+
	 273uOHyFJQAuRGrJknflRMhRkIR3by2TZwLcQ0wb55qEfW9mR8qRG0LEf2ueGTIhWhhQw
	 4bxJtEBlnmK93BHnwRsD5QYokecg2M4dI2tSpvgnqXURr+OXUb4XV9fPhUd2JLSseKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pClrXMUByZPmJjAtAC80cr9w6iLyMax7y9UoIdIZXOI=;
	b=I7BKckqwfJukIu5od7RFX+Kxf/EqXd17VGC33A5MHm7WZ5pwCDNNiVRq5bEO5mqK7Ium
	 NHOTEzvd4NkqF4RaBuKv2Rdexlq+QVSiL6SD2DMgTSfZaJCAi9wBa2K1X6esRlWLpr298
	 Yh5Jn5c0Wt5fA8NEThDxIs59j/iVjoN2Y9gprmp7WfRA5RrQCv7Zf6thrgHQAHMifw8CN
	 pEUAhuZgPB1MpeJB0qg3aixz15KLbT7MYy4HewmTqshMK/qMNx6N75+nrXrgDI8u21DWP
	 6dDbcgUDX+9gqULn9ojtbVP9KwalzX69B0oHSvXZLrkwfrne6flbnABCKbDBlkAi5YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MSn33OeO;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B64A606A31D
	for <linux-modules@vger.kernel.org>; Tue,  8 Dec 2026 15:45:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B64A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MSn33OeO
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so30990875e9.3
        for <linux-modules@vger.kernel.org>; Tue, 08 Dec 2026 07:45:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796744756; x=1797349556; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pClrXMUByZPmJjAtAC80cr9w6iLyMax7y9UoIdIZXOI=;
        b=MSn33OeOoJUYGlRa6dmHM0fH2GvPKX7O+sqQbH8isP+Qp82WcMXtybCYNw3riMgizf
         /9Oi4qN/7wA6QZUVnhKa7y4O337m0YFmggihUMb1Lj/S/b8661/9YxpIMKpWnEdXC3tr
         s1EraKIuJos4L9ibc5YXLYl61rfJFBLOIOrhohYy3s/MwtnwCscv2OSwAneqS85T5n+t
         vQkKxsl+fFV2MxFNOpUA3Y1F88d4deaKKhiFB6zedtEHH5K3cR/EJfRKzyHpHdAgVWCs
         Wti//UHYg02E+K2CrEMMrKkZC7Jaw6gOFrHCLl2KpQfISAAt8PLAwtQLe/Amo7lDq7Sw
         dDkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744756; x=1797349556;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pClrXMUByZPmJjAtAC80cr9w6iLyMax7y9UoIdIZXOI=;
        b=eKAoIja/v5v9+2k9/97jTHy9QfaiWQkNJROIV/LNGOAJ8n1RMdNqsa1VMP8ELOUllQ
         pX/ZTjJWoPzXVUturGYpLUbLJeYe6mKysVAfTr3oRR8zCmYA4x1hkVq0e1UaPCfQ4REX
         8L0VvylGE5e/4yFznqQEmgkkIaO7vSm00COvyIBGHDdYI74IhvC46UtBifn4hrnFqi6I
         KI79LjLgE4cHgx3fuDL0pTdNwSP95l9MThQ9mVjbhz02rfs0PRe5Ho6JOxE1QyTpXagf
         Ml3KS5+bU9OYRs6BI5mgdwcg0dkyv/hqiKOZ5xuhiNr8Ih9IiVEXY0CXA+GHGLWBfjKF
         7zTg==
X-Forwarded-Encrypted: i=1; AL+hErH51yuLJY4C6o5J8//P39ACltIOVQ4VFJJ9al5sZcupPCLWXRQVCRjPblbEtUFaAo3z/I/QjKxBB9B1zinv@vger.kernel.org
X-Gm-Message-State: APuU4Z/3BPD0yAyZfPwxkAro3vU6M4S8v7IfsJXmOrIskxCQbkX/ZUk9
	c7kgeDt2wqs+0IbO5Q3hG3wyh4+s7Abyg1BFm/F7GcZpFAj0FuzvNe/gwIvpwaFzdlI=
X-Gm-Gg: AZFdTZdz0SDY+6XDM5oCrSqT8VZx2iyqW2DNSBHxsm8Xs/pj4jQ3SnjgxW7di37SJPz
	7Ru9RYIU0IIs+X3dfHgYqZe7w88BJ5lsd9nXmRZZfBhDN9zb2PvcSJltn+btv2cEnMZi7RDKaIk
	cbO5Oo1lBqmmt90BVRGBO5J6hb1SW4ovDLCK/UIbLdpXnxuuZZ6frHvXLHsiEsOTaKkd71lf6XD
	sieG6DxIgxF2DnW7mz37NHLDTxUtMoRj5qrIy2Pnr450/e1g0XsGWYIuTn8mjTTMQ2rIc0qL0+a
	kyhJ+JK3GsKV9xa/1gzKMsS1a1AZLZluanYqsJu7POEi+IT9NNw6Q0uOifBclWj4QkC+TRljhXk
	VGwQDtSWZqM17CP3IRerXr2N69/ED7V6AHHmYiwTXoapK5q96bMwWaP0hh+XOiBf9z3JX07usPL
	2IPapCUZNEPhLwDwBbIIWcOFP8h5JqqXg5BJKzmpt5uDWjLUgvLFX27U/xAdgk/ILRyJwffZlo0
	i0U3kbajoVr0b4CkOqoXFYIr6xV4JG8dJsO963XaMW6o06DD1+Djy1gE9K6R+Hj18hj9glIQvtt
	q37OoJ1HXDe/0UqDlxsZyTfLkQAc9qPVW3NBfxjY9xEtVdJdTcow7pzMdymlma4C
X-Received: by 2002:a05:600c:8b67:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bbeb8dc36emr256779345e9.16.1796744756504;
        Tue, 08 Dec 2026 07:45:56 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a155csm52170875e9.0.2026.12.08.07.45.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 07:45:54 -0800 (PST)
Message-ID: <48dcc9e2-74a7-46a8-8701-6233d251c0ea@suse.com>
Date: Tue, 8 Dec 2026 16:45:54 +0100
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
Subject: Re: [PATCH v2 2/2] ftrace: Drop weak function locations of modules
 when loading them
To: deduce@gmail.com
Cc: Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 Stanislaw Gruszka <stf_xl@wp.pl>, David Laight
 <david.laight.linux@gmail.com>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?=
 <kwilczynski@kernel.org>, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
References: <20261004-ftrace-mod-bsearch-v2-0-c1de73e72e73@gmail.com>
 <20261004-ftrace-mod-bsearch-v2-2-c1de73e72e73@gmail.com>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261004-ftrace-mod-bsearch-v2-2-c1de73e72e73@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 10/4/26 9:51 PM, Lawrence Lin via B4 Relay wrote:
> From: Lawrence Lin <deduce@gmail.com>
> 
> Since commit b39181f7c690 ("ftrace: Add FTRACE_MCOUNT_MAX_OFFSET to avoid
> adding weak function"), ftrace_module_enable() calls test_for_valid_rec()
> for every ftrace record of a module being loaded. For a module address,
> kallsyms_lookup() scans the whole symbol table of the module, so loading a
> module costs O(records * symbols), all of it under ftrace_lock. amdgpu.ko
> has 16821 records and about 67000 symbols, and commit 4099b98203d6
> ("ftrace: Fix softlockup in ftrace_module_enable") already had to add a
> cond_resched() to this loop because of it.
> 
> Commit ef378c3b8233 ("scripts/sorttable: Zero out weak functions in
> mcount_loc table") fixed vmlinux at build time, noting that the real
> solution is to not add a weak function into the ftrace table in the first
> place. Modules are not covered by it, and still have such locations: a
> weak function in virt/kvm that arch/x86 overrides inside the same kvm.ko
> keeps its mcount location but has no symbol. In an x86_64 distribution
> build of v7.2.5, kvm.ko has 18 of them; none of the other 6483 modules has
> any.
> 
> Do the same for modules when they are loaded. In ftrace_process_locs(),
> after the locations are sorted, find for each symbol of the module, by
> binary search, the locations at most FTRACE_MCOUNT_MAX_OFFSET after it,
> and zero the locations no symbol marked. ftrace_process_locs() already
> skips zeroed locations, so no record is created for them, and
> ftrace_module_enable() no longer has to test every record. This costs one
> bit per location, about 2 KB for amdgpu, and O(symbols * log(records))
> time.

Ideally, I think that build-time logic similar to that implemented in
ef378c3b8233 should be applied to modules as well. In modules,
__mcount_loc entries for unused weak functions could similarly be reset
by setting them to 0 and canceling the corresponding relocations by
changing them to R_NONE. This approach would have the advantage of
performing the processing only once at build time and using the same
logic for vmlinux and modules. Unfortunately, it looks like this would
require some non-trivial reshuffling of the tools that post-process
vmlinux and modules, namely sorttable.c and tracepoint-update.c, and I'm
not sure how well it would turn out.

-- 
Cheers,
Petr
