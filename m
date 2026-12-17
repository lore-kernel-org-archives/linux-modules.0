Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495872;
	b=eDHMbbJ4kU3ItGx9STsxyWdbwCTaPPhMMXbOcKEf0mdJlHFWmdLcux4iZlsqMTYO9Keu
	 8cdV08vP0QJVNI7u0dDd4nGLiRovqj/OkC0FwCFjF4hG9TOzAg4K+Vh63lUPXTWEDiWg/
	 y2tQ+iQYQ5R/EpU5lCOfUxRyT//crOjA/tpnwf3EPn4syHVNJDfiaA2b9h56z3FOfzz+4
	 /xJLlPO99UUARIJJtKrCcosIlzWtBAfg4dT7CoT2HGkP6M/3f+g5YGQh46gz4Gg4q8Yfy
	 AXxpExm/KSVQIp9D8Th/1//x5bJm0TtaJvJ2U8ILVA4MKuounz1zMOi27Ox1VXrXKdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495872;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=3HFgZnJe+3MXyi7wEieOdDcl3b7mLWqZHjBu6zhKICs=;
	b=RWLwkzdr2ZeXdCh+JRdubD4yJLRNSeXekbhBeA27/xYoqrNNRU4P56GALn5jlSTA6JJc
	 wwgjq4CNRPjhtFW0CnhJTja/E3BEemEDeXipSMTAMToui3BQOhfS0QHZDcacQzxICabjq
	 BK5n0uJN41jiJWxFRfOhK0iGG6Q6fX1pj2yyp7kLAU64KQFyGwzM0+7u8YAx0gq3fnAK+
	 EO/dJaso9wmB1sBXBIfl0bmr0KuRuuDdWRJtpzP6hJm6TEPOHsovsBM8c6PPw4WRSvd8K
	 GyDKg4GiRSE6gjFfI7MquKzkqITgUt0Q0WzBFmCfibd3K2MT15ZD3kGWcf8rSu2t8qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=C5xY3lV7;
	arc=none smtp.remote-ip=212.77.101.12
Received: from mx4.wp.pl (mx4.wp.pl [212.77.101.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F46F606A31D
	for <linux-modules@vger.kernel.org>; Thu, 17 Dec 2026 08:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F46F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=C5xY3lV7
Received: (wp-smtpd smtp.wp.pl 15691 invoked from network); 17 Dec 2026 09:24:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1797495862; bh=3HFgZnJe+3MXyi7wEieOdDcl3b7mLWqZHjBu6zhKICs=;
          h=From:To:Cc:Subject;
          b=C5xY3lV7RVW9vzrhderzAPfXBx/9Sj3kS6LDFYrT5hYhIOicAs9pLI4hCAnnaJjse
           EvzW3COIs9cP08o6ENZ8lPMfiZ6giOIIPUi77L/JHVkAlCt3/7EaiMENacoQ6UH88p
           f9r79iZ0m/TCZXZlxQaVIr4EKeYq96+X/Qh2EImjGh4GwvrAfLMz+jux1PBwJ5jtLV
           y32V1Dq0giYms+ieqrlyHqcXBW12661PWdKhTeHr/qV/Dvf6c0/4FH+sVqnir3aIGM
           SMjvOiFyHOk29upW6HhBYTrckn3g9VWyUYKG5ADOe7E8F1+NAXPEptLE3UXI2YFGu2
           5Zf+6DZkw008w==
Received: from localhost (77-236-5-223.static.play.pl [77.236.5.223])
          (envelope-sender <stf_xl@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP; 17 Dec 2026 09:24:22 +0100
Date: Thu, 17 Dec 2026 09:24:21 +0100
From: Stanislaw Gruszka <stf_xl@wp.pl>
To: Augusto Caringi <acaringi@redhat.com>
Cc: linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org,
	mcgrof@kernel.org, petr.pavlu@suse.com, da.gomez@kernel.org,
	samitolvanen@google.com, atomlin@atomlin.com, hdegoede@redhat.com,
	jforbes@redhat.com
Subject: Re: [PATCH v4 0/3] module/kallsyms: sort function symbols
Message-ID: <ayOcNZPP5R7odhIA@wp.pl>
References: <20261211071623.20407-1-stf_xl@wp.pl>
 <20261216222332.4074592-1-acaringi@redhat.com>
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
In-Reply-To: <20261216222332.4074592-1-acaringi@redhat.com>
X-WP-MailID: 1101e8197c4cc675ce2ce4c95baa56ca
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [kWNk]                               

Hi Augusto,

On Wed, Dec 16, 2026 at 07:23:32PM -0300, Augusto Caringi wrote:
> Hi Stanislaw,
> 
> We recently investigated a user report[1] of amdgpu taking ~7 seconds to
> load on Fedora 45, which led us independently to the same root cause your
> series addresses.
> 
> Profiling with perf during `modprobe amdgpu` showed find_kallsyms_symbol()
> being called repeatedly from the ftrace_module_enable() ->
> test_for_valid_rec() path. amdgpu has ~19,000 ftrace records and a
> 76,467-entry symbol table, resulting in roughly 1.47 billion linear scan
> iterations just during module enable.
> 
> We tested a proof-of-concept binary search fix and got the following results:
> 
>   - Ryzen 5 5500U VM: 3.1s -> 1.2s (~2.6x)
>   - AMD bobcat (slow cores, tested by Hans de Goede): 42s -> 3.5s (~12x)
> 
> This confirms your series is addressing a real and significant bottleneck.

I'm afraid this series does not address the amdgpu load time issue,
as it does not index the initial kallsyms table, but only copied
core_kallsyms.

The amdgpu issue was addressed by:
https://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git/commit/kernel/trace/ftrace.c?h=for-next&id=976c208caaf22187bb19c0efbccc73da86961584

There is also an ongoing discussion about improving the handling of
test_for_valid_rec():

https://lore.kernel.org/linux-modules/20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com/T/#raee2a6a521a394b2e15db39917c4b341e3f8dbfc
https://lore.kernel.org/linux-modules/20261216103549.2be70931@gandalf.local.home/T/#r4058fbe9aa615275a01f703fce9605e18b55fec9
> One observation: patch 2/3 notes up to 4% load time overhead for small
> modules in warm-cache tests. You may want to consider skipping index
> construction for modules below a symbol count threshold, since the linear
> scan is already fast for small tables and the index building cost is not
> recovered. We used 2000 symbols as a threshold in our prototype.

I'm not sure how much we should care about warm-cache module load
times, since mostly modules are loaded only once, with cold caches.
However, skipping index construction for small modules may still
make sense, as it would avoid the sorting overhead and save
some memory.

I'll look into this and post next patch if the results are promising.

Regards
Stanislaw

> 
> [1] https://bugzilla.redhat.com/show_bug.cgi?id=2597673
> 
