Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099111;
	b=HKaZlgjVuu/dOeWFp6+e4Sd70ELXLPC/7K23epRG0gEF2QzSm7eJ9wSDL7j/001dcR6r
	 De7Dd6daF16QsjgK/QNU5NdvBf+SczpO02j3sICKP+yv54sUe1ZjYmeh4LIO1OzWa917c
	 VsATlrhi1JGlqclT2En0Kv9+hG2uddIu0oRxaMDc0DhQrfihVzenruuvkdMqSAUX33Zoa
	 8U6NILCM9Op9SMqlXdV++G8MxAmERWMq1pXKwmDzDPWDOZOU6Y7Lyzr7579Oiala3gS/I
	 0xGB5Ivsvxd2nZzNyueuZTRhobL6YCD968IkyZlxSlXVW3Dqgf7d3hvBEMbf3xskWpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pycId9wKiLDqStLy6OhieyNbJIqEf42KX0WsOWJ2x0s=;
	b=alYG+WqVE+d+lfhJ7/j/u2h+dyLY1017Y7bbzHftfysX0darKwXp6lM9o+YVDSWcfvB8
	 HrpUxYR61Bjqxkv6mnV5gkADbvVHQFZ0TgpTgoIec3RW8oGW4CbJ3/lSwgVBIQfvWFDfY
	 jy7EU5Gw0FUIiAaJZyYQGE6kYvvuVasQbRQd+cXUKqDSf/FMkgjjnj/xKVm+vowJU2rzK
	 Yy7msvhDxkgv7tYTT9R13c91lqTyZ/xDkyWvSmWIln7UyTDX1nzGVWa45C23C2F6xrKra
	 3U98+UDeu6BBptRRe/b93MjxOs1OpvsefCD+N5eMfSXAz91KGrUsM0t1ny62gJCuluA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NRKAW6Cm;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EEBE606A31A
	for <linux-modules@vger.kernel.org>; Sat, 12 Dec 2026 18:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EEBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NRKAW6Cm
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-702fd86d674so2590142eaf.2
        for <linux-modules@vger.kernel.org>; Sat, 12 Dec 2026 10:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099110; x=1797703910; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pycId9wKiLDqStLy6OhieyNbJIqEf42KX0WsOWJ2x0s=;
        b=NRKAW6CmwOuL84xvEN59VCYKpMvmqBa3imAAFW9t0W7RGXYvK1ndUX6o2HVjtwxsDi
         GnaN0zmKCV4JKvSQHsTSmgxDo6gduwMJtFRDeYgbmkHjrcMUe4JRZ05+ISemTa3rQ+ns
         JZOfsqG2Zo+6RUgFc7kFEbdWA6ZY6CuNvSwHh0ofxw2jwxsgNfXeQmdEMmle0mY+zSWb
         LM+kwo7Qz2j/pdLFri8rR7B1aYNnEKz0xPRDpK6B39cR4sF4lAv527BG7W0MUziaORuj
         EQC20FDgwS/J/3LKocktLrraaDk1qEd7JR96lM7hS8MolFS1WhllNg9/qlOVFvZ6Sxue
         E1Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099110; x=1797703910;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pycId9wKiLDqStLy6OhieyNbJIqEf42KX0WsOWJ2x0s=;
        b=IvMkAfG+KKjKisGFNW7UO014b6kPZjQebmwka8zAFmz0tVaznAlg8ctX7mcqQaC48w
         jo9ZGkQRFsWhjB7QhOxSpPC4XGQPDitosWReuf8RvKTBw627FYde22YTRA3H/sMCE8sz
         EGrJyYgt/7klYb8tH6lSJX4FOZGgfY8Iu/B1OxlPmEVi+wvYb1qWe1uiS5FNVb3/tvcR
         fIcHft6gPh4PobY2ynMJFfQprrbOJUUJQGgcSr8GmOm8SXxy2hgJvv/2oQP/zPc5dvaj
         PpHazp6ojEUafTRAocVlDRd0UBZ23h/rFTXWDAZLbm6C8VqAAvLTThr1MRwpYGECJkHS
         t/tw==
X-Forwarded-Encrypted: i=1; AL+hErE4vJixqZjejn4055y39HiTD789s5EO652DNxLKCtG8ADuucYywZup70N36o7Ay6Nirx3BzgUJcMEeEL68L@vger.kernel.org
X-Gm-Message-State: APuU4Z/NVSLhUvoFGT2LZupHu5O1TyFMgq22n6eDWWQ2dyBwwQPlHuus
	x+Q53K+TI9Gj3DEz6GPSN8ifFcOpXsgpDAEu1tSIaz2mA8FBSauNqO06
X-Gm-Gg: AZFdTZch+wUaBC0AJ49iZfuO26dXuyXCA9mpGxQaD9zGh3HKzzC/75s9kpoS/teYmDA
	+k9s0h0unKYZN3XCW4GcyaZw8yL+UhwJkFvLyCxbMZnirftGaq4jjqnoAslHaUmlFX7YrfCzroW
	krEPk9Gz+t/stnZbzOehY+pRq3Nrad82MR4OALZlbqF2rIqfeV6Hwum5L+IjDSkjYvlnw+kyxSf
	klAlLOtWfubzeoiTgeV7mNg6nEHJqocLXFxBAFAFtKdkXorUyKIpEkvO0ynBFfJ3uktNRH1KhPS
	oEu77A18c9otkOlBVADk6XuIw2ib1MkcO+/HjNrNfTU8W/D7ErBM4AhzS+Z6tcB+Iy31PcGso+i
	/U8V0V3i/LewjLcYPzfoXjMEIhjqMyPWuZFUlfjVqPrvMamiTaKGsipcMykWgqy9MblHJwql3CO
	jbihbN9NyjlEeBD/Z7YV7O6/mC6MdvGUWkWvvjjpTkTFr9ZM2iehLffubcFuPZnnHYO7DG2ANFO
	ov/BpybldKxwVHy62vRpCZGikgcspsMM9SqiEmbYXD8XG/Z0UMWXqPOKGuJIST2+fQr5rZJ1sQ4
	0SUjuTshx3vxh8W5q2FAAeHgR20qbSSEbTB6mMry/F02iIhBQiWAI+ZjFqa39H4X2k8yRMo0nbd
	t6y2boB4Hd+D2+ZRTHaJczDPkmwisD43OTGYt2fo4
X-Received: by 2002:a05:6820:3109:b0:71a:df61:2f5 with SMTP id 006d021491bc7-71c62390711mr1610218eaf.20.1797099109781;
        Sat, 12 Dec 2026 10:11:49 -0800 (PST)
Received: from starship.unifi.local (107-216-42-6.lightspeed.austtx.sbcglobal.net. [107.216.42.6])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5b79c428sm808862fac.12.2026.12.12.10.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:11:49 -0800 (PST)
From: Lawrence Lin <deduce@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Lawrence Lin <deduce@gmail.com>,
	David Laight <david.laight.linux@gmail.com>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Stanislaw Gruszka <stf_xl@wp.pl>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Aaron Tomlin <atomlin@atomlin.com>,
	=?UTF-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Yaxiong Tian <tianyaxiong@kylinos.cn>,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Mitch Hen Chez <mitch9654@gmail.com>,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] ftrace: Drop weak function locations of modules when loading them
Date: Sat, 12 Dec 2026 12:11:38 -0600
Message-ID: <20261212181138.596259-1-deduce@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261212091029.71b89c3f@robin>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com> <20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com> <axbZLf14HnDcko0K@wp.pl> <20261207181941.3384cac2@pumpkin> <20261207133246.566a3ae9@gandalf.local.home> <20261210170918.983659-1-deduce@gmail.com> <20261211093604.7a207671@pumpkin> <20261211170315.3a0fc351@gandalf.local.home> <20261212090645.7087d6d2@pumpkin> <20261212091029.71b89c3f@robin>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, 12 Dec 2026 09:10:29 -0500, Steven Rostedt wrote:
> Do we do that? That is, do we strip out symbols for functions that do
> get called?

Not by default, but it can be asked for. INSTALL_MOD_STRIP=1 runs
"strip --strip-debug", which keeps them. Any other value is passed to
strip as its options, and --strip-unneeded removes the symbols of the
static functions: kvm.ko goes from 3878 function symbols in .text to
1720. I don't know how many people install modules that way.

I loaded kvm.ko stripped like that and read its call sites from
/proc/kcore again. Of its 1507 sites in .text, 18 are the weak ones,
629 are in functions that lost their symbol, 860 in functions that
kept it:

              weak (18)          stripped (629)     kept (860)
  for-next    nop                nop                nop
  v3          call __fentry__    call __fentry__    nop
  build time  call __fentry__    nop                nop

Records listed in available_filter_functions for the module:

  for-next    1507, of which 647 as __ftrace_invalid_address___
  v3           860
  build time  1489, of which 629 as __ftrace_invalid_address___

So what David describes happens with v3: it cannot tell the 629 from
the 18, drops them all, and those functions then run with the call
left in. With the weak ones removed at build time the 629 keep their
record and get their nop, and only the 18 that are never run keep the
call.

The build-time prototype still has the problem from my earlier mail
with those 629: it took out the check in ftrace_module_enable(), so
they are not disabled, and reading available_filter_functions hits the
WARN_ON_ONCE() in t_show() when it finds no name for them. That part
would need the check kept in some form for records without a symbol.

x86_64 only, as before.

Lawrence
