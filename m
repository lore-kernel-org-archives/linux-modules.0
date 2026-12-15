Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302240;
	b=gT7QLprqVQrvkzlIuufNZS8Kgz655kOmErLgrgGLmjdm1K7R7FFAlpLno6P2KTFkEi/I
	 ghwGKbR7Dij3aX4G1HRzoIUAm44ADg3kzRG+uBOyysqUIVehha9//CJfvS1kHbes48XiO
	 KNotSDGJZAgH8EJPseG+YqwMKv/qRnlGgde9npu8MUCXBXgHflbo+ZWodBeNYk37Iah3Q
	 A3EsgZT0b12j04GHScaZnasGw9pwta/vxuOUO1K1N5T+KnVIQAOH7K0Bm+TKYu278FBUj
	 UrQr/LZFx3GosihCXUso6xnJqX9zYL9nuiK3mBzGykgg+s2b9yq0K7kkIVdjyuu9sew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=FUX2fCsJOl/3EB2399NnsNGaRfOIh3XdCXhBTI1VMCc=;
	b=C6t8DDHNepkXvEUEkE1rwo+ouiXaE2DI7z20mY/ynJcVOSpHoJl4TQdD88NvwKF9ve+X
	 fowkWPhuHlbtljf9oY2te6Jg7Yzxevr6BpBSm3PzAbCVV6sUIk8rC/zrlV4OYgwYWsAw3
	 2gaJl+TLTVw4tfLxvbSlIbEqRha70uhnRviTn7Vdmik5QyM5ZXAoRD0ZWgyaPWpgzXkIk
	 e95uhUGs89E8fY1KUZtGZmikDzYue073FJRXIDnTUb4IrIQrdTFoVZSuU0Elt7KWH1B2u
	 MZ7xmDrZqvfMtqaBef36IbkgoqdwK87Mgu4gr8U6elhdoVzKCg2puABvd/msfCVp7MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L05pnC5J;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5819D606A31F
	for <linux-modules@vger.kernel.org>; Tue, 15 Dec 2026 02:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5819D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L05pnC5J
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so2064425e9.3
        for <linux-modules@vger.kernel.org>; Mon, 14 Dec 2026 18:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797302238; x=1797907038; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FUX2fCsJOl/3EB2399NnsNGaRfOIh3XdCXhBTI1VMCc=;
        b=L05pnC5JJnOz91t6Y5jeBWnwvucNMLJHff7Rc4p+gD9qfHo/30xLwpWIR+DlOVBaQ5
         31CYtddmmsvTNLiXMSji4u2PmPQMefQTqRFLHaq//JAUEvevpc7/XScojmFn19ub2+VD
         0BHnYGd59/uN1dSyiBy2jTUgilGbnHwWTytRI8pLPDMrIZe8IE4tTckp54Wb8/ATvNNb
         IWF7ta/IodgkcgtOC4A6h9ZkZTyFxQUjEVRL0nnx5lnWpiG8lib+p5Fk1irzJHH3Ibtv
         Duvwm7Pt+AtdNAQrYyh26KJ5f6BPPdGpZyjKBosu0LyZcJLO83y4x3c0hEfHdPbu/UQ5
         aTOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302238; x=1797907038;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:sender:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FUX2fCsJOl/3EB2399NnsNGaRfOIh3XdCXhBTI1VMCc=;
        b=dFhWBr+Qch4l/fmJp930En2q21QkQP6k5G6oVQO4GP6DHEOZ15L4JI2uY24DdjhT9F
         ULACxaBdTmRRvY/KafHkhtxc0DLJlPuKD0Udv/jb7Zo6bI7K7r6aVRnW9PmlXyXphXuw
         RNDpGB1u0LyKMfjWt2nBUtDWcdDLuYs8iC2p4ld7kzJXuwYgIQprztOnpQNJ+HfmbRDq
         lxgl7oqoi3VansD9FknUleFx8jaFxSdA6q1OP4eWY0OyqCT5CBj0GS7wgF3d7KUXMM8d
         Qv2mqza+OCP4wltBwXq6bVSApRH/nRI94cuvAbXqwCSVJfiqttSmF+VQD4Fol25vyK/G
         9K8w==
X-Forwarded-Encrypted: i=1; AL+hErH8gWadxg2lmqvaaGui0mxky7L4CjJhrmJHLeLGhBtclq+curp5N9Fo9FQZkBYgTlJvVoxa2fuQCwn5fE3s@vger.kernel.org
X-Gm-Message-State: APuU4Z/BiB9Uk48JetTvgZP1f2+ykhei6e2uKF/iHZREqZSIugjTOWL5
	xlHNWZChXOzNR4EEOEgD2hVdCV6iiPvIjc+G8AvDvn6MF1Zpp2o+XGGu
X-Gm-Gg: AZFdTZdX6tN6KBlkJUCiKgs4Ju2PlFAay1Fvt7pfDUXsKMefgUBaYX4t3JAd+QQYn6z
	Sh8KM6mGycPzekTrKrLJ5hqWQuUknlqH1FFYY3sg/4sBOGML+enJD3lMcVEQOXvJE5eb8gRqnkO
	9Jb0smerrP9l+MtCdAO2xMsBOryks4MzS27dZU64P4VZzl1Q6wqPUFJ4P+jdpmZB26mwEQjSHjs
	+IrJezhszyJFa2Qcd1yrazc942RNZF+Zlqq/3uaYNpdEhkLxsfO8/4TMjK0hve1EJzMfiNMqOCi
	H9JE6SyHxVJvq2h9XKI0QckV/INDFLNDukvt6MnZzWg79UGOBZwxW97xdH1muKYomK4LeikBpCv
	6anYFfTfThqID/kUiOlit3Wx5C8XaiT+V+M80gltB9sbKpwv+i4myRRmgghzXtM3IG9OEwLyjmA
	vQk+s1Qul5YWWnpvI9mH++pz0UdyTHNDUUJGMRU13PhpDx+H11c7De/bgHySjkUahHusVA6eJdh
	HPGRbK+D1+AVNXjHot24RkgVwzYdQtK6A3V0tUm/6dU7/BZIy59oE4fjKUFBeMjKlvcvTQdEd2s
	xV8ET2RZ6AAYq61AWb/XpSbguqIClSxgj7kKD0by70lVFsap95GrDyeO4WX+MGKrFLblH94ZhJ6
	tAECn4nKCptmetnop
X-Received: by 2002:a05:600c:6298:b0:4bc:1e19:74d2 with SMTP id 5b1f17b1804b1-4bc368d8cd1mr145856885e9.35.1797302237514;
        Mon, 14 Dec 2026 18:37:17 -0800 (PST)
Received: from [127.0.0.2] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm17394385e9.1.2026.12.14.18.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:37:17 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
Subject: [PATCH v2 0/3] kconfig: fix slow 'make oldconfig' by reverting
 host header simplifications
Date: Tue, 15 Dec 2026 02:37:11 +0000
Message-Id: <20261215-b4-hashtable-fix-v2-0-36e49820a90e@gmail.com>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2MQQ7CIBBFr9LM2kkKoQa9inExA6NgDDZATZOmd
 xfU5Xv5/21QJEcpcB42yPKOJb5SA30YwAVKd8HoG4Me9VFpNSEbDFRCJX4K3uKKI5+stTQZMR7
 abc7S9Dd5uf64LPwQV3unL5iKIGdKLnSVZK347yucqbogHvb9A6aW1SScAAAA
X-Change-ID: 20261215-b4-hashtable-fix-0b9888a54e4d
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>, 
 Sami Tolvanen <samitolvanen@google.com>, 
 Julian Braha <julianbraha@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-modules@vger.kernel.org, linux-kbuild@vger.kernel.org, 
 torvalds@linux-foundation.org, ljs@kernel.org, david.laight.linux@gmail.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3154; i=julianbraha@gmail.com;
 h=from:subject:message-id; bh=gS6ukpb3NoZ7n2puP/nS67Sx7CreJA4CdMAGoRVB4zo=;
 b=owGbwMvMwCV2ZGrzIdbiQgXG02pJDNkKy+/4ef8J9N2k8iF3Ujrbg9ArP9Zn/ueKvVfpNX2Dk
 e8n0WcZHaUsDGJcDLJiiiy/Vlmm/n7tIS5Y4+sMM4eVCWQIAxenAExkSw0jw2OfDzu+lMrxuH0/
 cf+QU07i7VuB/St4Wk73fOSTPbXgfg8jw6kL/q6maw8eMjThPv/tV9Yr/pS2tn3LpF7tm1S3dfr
 8pawA
X-Developer-Key: i=julianbraha@gmail.com; a=openpgp;
 fpr=DEF5E89D3A6C6B7C39450AA90664101D2FC252D1

As Linus noted when reporting the 'make oldconfig' performance issue [1],
when the kernel's internal hash table implementation was copied over for
Kconfig to use, it also improperly simplified these headers.

By passing '(key) % HASH_SIZE(table)' to hash_head(), this caused a poor
hash table distribution due to using the clear lower bits with power-2
hash table size, leading to a slowdown in Kconfig's expr_lookup() which
makes heavy use of this.

To speed up the host hash table implementation, use the high hash bits to
select the hash table bucket, and replace kconfig's usage of XOR (where
operands may be equal) with addition. While at it, revert the
simplification of HASHTABLE_DECLARE() and HASHTABLE_DEFINE() to take
"sizes" instead of the number of bits.

As for hash table distribution, this series results in the longest bucket
chain shortening from an average of 631 entries to 24, and the number of
occupied buckets increasing from an average of 6,316 to 16,382 out of
16,384. Benchmarks used across 100 runs of 'make oldconfig' on x86-64.

Patch 1 is a refactor, and patches 2-3 address the performance issue
directly:

Patch 1/3 reverts the removal of the bit count parameter from
HASHTABLE_DECLARE() and HASHTABLE_DEFINE() in scripts/include/hashtable.h.

Patch 2/3 makes the primary improvement, adjusting hash_head() to use the
high bits for bucket selection as it does in the kernel proper.

Patch 3/3 provides a marginal improvement, replacing XOR with addition in
expr_lookup() and reducing collisions when the expression operands are
equivalent.

Link: https://lore.kernel.org/all/CAHk-=wi_GuySe0L-uCAM2+nScCLYGBp5BLi6UUPR1gALmNM_3w@mail.gmail.com/ [1]
---
Changes since v1:
- remove unnecessary hash table simplifications like hash_32 taking bits
- add hash table distribution numbers
- rebase on next-20261211, resolve conflict with Sasha's lineinfo series
- add Linus' acked-by
- Link to v1: https://lore.kernel.org/all/20261127000015.3662267-1-julianbraha@gmail.com/

---
Julian Braha (3):
      scripts: add bit count parameter back to the host hash table functions
      scripts: use the high hash bits to select host hash table buckets
      kconfig: replace XOR with addition for expr_lookup() key generation

 scripts/gen_lineinfo.c                |  2 +-
 scripts/gendwarfksyms/die.c           |  2 +-
 scripts/gendwarfksyms/gendwarfksyms.h |  2 +-
 scripts/gendwarfksyms/kabi.c          |  2 +-
 scripts/gendwarfksyms/symbols.c       |  4 ++--
 scripts/gendwarfksyms/types.c         |  2 +-
 scripts/genksyms/genksyms.c           |  2 +-
 scripts/include/hashtable.h           | 29 +++++++++++++++++------------
 scripts/kconfig/expr.c                |  4 ++--
 scripts/kconfig/internal.h            |  8 ++++----
 scripts/kconfig/symbol.c              |  2 +-
 scripts/kconfig/util.c                |  2 +-
 scripts/mod/modpost.c                 |  2 +-
 13 files changed, 34 insertions(+), 29 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261215-b4-hashtable-fix-0b9888a54e4d

Best regards,
--  
Julian Braha

