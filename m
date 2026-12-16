Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459827;
	b=dv3bqV1uYqUt/AlLrfTQdMYkFHCgTs3FRPRs6XLTaKj112St8yl7jDgnUWocmIZvY161
	 zNrYr8l83OON+jugOfm4v9p/yTiDWk5X7g8e7CLGU4dQZk4my3s/chKmzbXDrV8oCH9nZ
	 dAadkmlghRCgP2L65x6nYdRfcDM/dR9CkjoQ8b1BxVC3De07gox8ecQ0hN0b4CVvUT20Y
	 F+QG2yKfi1ZuduzcY62DYAHJAnV6knL0w51YFOO/ivZ0iVbXqY82E5YUwiCQBScLysWxS
	 y37UtPraU0horgcBIsVeveOcG/RgEbdUeHJ8xU7xgir0bVMeu4Tk0EFIJEmUewk4ZwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459827;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=LseI79J0SAEHjjsXy6RtTuZM03KUdLaAWH9pd8ZHfqE=;
	b=kOkjqZdBQmDR8VpgWE9bbJRuM4DbiskrGUiVSGSLxe868LzFfCfeAnlWuAkyFFtCKE7S
	 1SeaN+ozrZAltwbOzICPKPBLLSutbrMM0IcIdDfAbRksLpfQfjgEEWjJn10BYahn1Wizo
	 ncgzHz+MdsmPcDZsUeEhWWfH5zA2JVdY3tQV7unhE/KXc6oXwQ11p1xWQTVeWB3GzhRA9
	 4Maj8z8kyE5qoKxlvYUFBQw8Y/jiKSt2YA9vkBZgO8On33/8bATDUPJixbFmywKB3+e6Z
	 nPlrqVrT3ny1znCwY8mAUAAJMGxlhTmxclPzUlSecpfTF4LCEDpMcgB5/qkbJxybD0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VZYBsrLr;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DCC1606A33B
	for <linux-modules@vger.kernel.org>; Wed, 16 Dec 2026 22:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DCC1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VZYBsrLr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797459826;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LseI79J0SAEHjjsXy6RtTuZM03KUdLaAWH9pd8ZHfqE=;
	b=VZYBsrLr27JXe7QPQiVaxHiylJpcMAESXHbWxR9EtAF1oczjlsb6AQShNf/Gxsl6qKjsXq
	mFTG4z+8I6sncNhiz6EH5+JdGJmRZ9r2PjI/kMvNSW5hOlz4K/gtUqleiwTIomgkGEmuRm
	wAeJsF39DMLwZ/qqLglXOhUp3vBLhUk=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-250-NQJf1wGlM4qUCbHxsOBL4w-1; Wed,
 16 Dec 2026 22:23:40 +0000
X-MC-Unique: NQJf1wGlM4qUCbHxsOBL4w-1
X-Mimecast-MFC-AGG-ID: NQJf1wGlM4qUCbHxsOBL4w_1797459818
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 6656619560A7;
	Wed, 16 Dec 2026 22:23:38 +0000 (UTC)
Received: from acaringi-thinkpadx1carbongen12.rmtbr.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 63FD8180047A;
	Wed, 16 Dec 2026 22:23:34 +0000 (UTC)
From: Augusto Caringi <acaringi@redhat.com>
To: stf_xl@wp.pl
Cc: linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mcgrof@kernel.org,
	petr.pavlu@suse.com,
	da.gomez@kernel.org,
	samitolvanen@google.com,
	atomlin@atomlin.com,
	hdegoede@redhat.com,
	jforbes@redhat.com
Subject: Re: [PATCH v4 0/3] module/kallsyms: sort function symbols
Date: Wed, 16 Dec 2026 19:23:32 -0300
Message-ID: <20261216222332.4074592-1-acaringi@redhat.com>
In-Reply-To: <20261211071623.20407-1-stf_xl@wp.pl>
References: <20261211071623.20407-1-stf_xl@wp.pl>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

Hi Stanislaw,

We recently investigated a user report[1] of amdgpu taking ~7 seconds to
load on Fedora 45, which led us independently to the same root cause your
series addresses.

Profiling with perf during `modprobe amdgpu` showed find_kallsyms_symbol()
being called repeatedly from the ftrace_module_enable() ->
test_for_valid_rec() path. amdgpu has ~19,000 ftrace records and a
76,467-entry symbol table, resulting in roughly 1.47 billion linear scan
iterations just during module enable.

We tested a proof-of-concept binary search fix and got the following results:

  - Ryzen 5 5500U VM: 3.1s -> 1.2s (~2.6x)
  - AMD bobcat (slow cores, tested by Hans de Goede): 42s -> 3.5s (~12x)

This confirms your series is addressing a real and significant bottleneck.

One observation: patch 2/3 notes up to 4% load time overhead for small
modules in warm-cache tests. You may want to consider skipping index
construction for modules below a symbol count threshold, since the linear
scan is already fast for small tables and the index building cost is not
recovered. We used 2000 symbols as a threshold in our prototype.

[1] https://bugzilla.redhat.com/show_bug.cgi?id=2597673

