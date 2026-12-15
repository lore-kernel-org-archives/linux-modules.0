Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344726;
	b=EEV1/B5p/XVnzHdVxCsTJ9niINBXh8cMmaFMq49I07xUIM/j+HkfbGkKsmN9CPp363hk
	 PJX1InaPTbOJuIZKbB88saecT8381rv4ZZWUpkR+lvOVP0XcONbxK0JDxa6Qdz8puduTw
	 hz5z/rYxvD52/0feoXTjcK96vT7rH1Bk4fn0aXlDcjT+1Ogedq7qfEgd+O7FkSwnBuWom
	 YvR8EPqivEPB474vcNrq5DFUOuwSUsLQvYpo3t4KFhq0uBzQHrV6v1PKSy31pAoat8mHg
	 8/HYrIO1OXOGgkm0BPdZsNP/QOAxG7cd4F21nAalxXyXP+gPno07Ifozhnbs/MF6leA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mTRbeW6mgerv4AKRvBWmVxp0RZtlX7EEfQGFTMQA7iY=;
	b=hK3QcH4H7qg+iRZ7dfdQ51fPl/6sIhR6+5d8DhfFwZT9tWDI7fU58aeinz4tggGl9HZb
	 mevLm/8k01skgRqbOQVEUCl3CqMiXQdQwGs8VGgpj/vL8PrzRwjgtsrHhPIg7QB8T9jNM
	 VV6Bdxc9w7bHaI2LMfAugCPaWgUl5EMNQ6bvIdZ2X8xQYjcDYzMav5tC+CylXdmzeJJgh
	 svQ49xM9JW3eBp2oYNTnVYejQL48OiAyAHwmUmdDvw5FR9k5MxV7QdrMs0/sjt36C6Pdl
	 /iJsvuQ80ZxJFXYfMU7LwdNnzzFgbPieGcYV6hl0Ik8DvPaj1k7ppOjAX+RPzCFO+tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ZoCNBYqx;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E7F606A31F
	for <linux-modules@vger.kernel.org>; Tue, 15 Dec 2026 14:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97E7F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ZoCNBYqx
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48e09aa5264so564539f8f.2
        for <linux-modules@vger.kernel.org>; Tue, 15 Dec 2026 06:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797344724; x=1797949524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mTRbeW6mgerv4AKRvBWmVxp0RZtlX7EEfQGFTMQA7iY=;
        b=ZoCNBYqxWMPpl1X03h4hsy4yYQVp0lCJj02EnSRvtgybBvPm2OMTM5JjMyRwCHcY3c
         m8CeGdSyhpA1WTDWmNtOQI7r45+kt5gqMnCLceqeyTdGI+WjLJPZjvbMN+mQhfI5TsZd
         S0dKWLywq/i65O+eyjoMMKiM13nwzOOdIyHzqWnhKZekn5iZuhSaLoWti2PSP9Nx3L+3
         mmO2g+cMTlEN64ELV2/JOcquf6TqJMQ95aja/Nw6k/nzulK27diQhRCfwVxPZq68gyEk
         BMzYQNn5llHZ0vvuJA7IF9OePxJL0B+YvHfMRuFtnfS6ZEi9rlkwui17Z/CIMztwNM4f
         c+dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344724; x=1797949524;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mTRbeW6mgerv4AKRvBWmVxp0RZtlX7EEfQGFTMQA7iY=;
        b=kpqA4D+l9eTgkGXWgYayXiOieJbDq86jKvWm+QeifUNYQFdK12ySAeE6jenI72dx33
         l5L+iDXQMVFuHQArxu62B8pg2ffVi58Mz2tSB3ReavaQLrgAWj4gubBaglUJnRp8/1G6
         dIvvR9QII6oO9zeYmuxXS/IlEhMK+Sq4Bzhn8HMEQ+hP9z4B77vk8uJR//FsHnipqBl0
         F+Ib4epJ0oHdJcNyoOaNDS72VKpt2QN3//ugtH0zJUGnX55gPIEaiJZ6PiKCVbbQlCBc
         LZnAdERfj3lEeMGj7gj7e/fJQgafArPjnGJ99YjQJQR89HgdXCDVpHqzowUnZo2ryK1d
         ee6w==
X-Forwarded-Encrypted: i=1; AL+hErFSl/b4lWXXOqnB9mvmTHrqhPdwxu9Xzt7n2MOW6bAzeT1u6/pG3y7RboWDRnSssYXB6v8FHKEmHJoCPF80@vger.kernel.org
X-Gm-Message-State: AB4q+uGDZXEQpvOulzuiPxCpwnbwE1GaTOBARxJtfZR6luI3gs/lSyUu
	nZbghzOf4+UwJN7RGfBRTAIDd47rbpci3j0Q6VFbGrhsbze+mJsC4MYw3lZmQOkLseQ=
X-Gm-Gg: AZFdTZc25flPaCRUEVx3Sjd2kJQwUzuw/CjXLPasWI6ETdUKFbhyVUQbBCHoJt54jYJ
	s3eStx/CI1wFdPS1N9FDRfm3fhd5lT/m61G7Xi2Sq5meS6jNmvJ0rVql9B/+LxftPjbP3m0UHuE
	BPPnmzJy1ZvvK49XGLwg9ZTIpKPtcV0B2q2ob7a11DVohOoFTzCod+4MCxO/VSRzLIkkHhJoQuI
	8GSBhkR8+PdbLRwkDkTCZJaRs+gETy73N/iw8xP8l801qubuAgpAmr2Y891GnIFYpxxxxEhW3us
	n10pJNZw50CJczbqd4ozpZVlRABKNSba9ZwQM/qLhXo6FwtHDnTCtTLe/hy2VxvFZrPVH3BwRKq
	8Mu4zcmKfWfRhrNadeF/3F7cll3f45coOJY5pcFm4M1hr/z7Fd50EARDqUrlu7lw+pV2Fb9gGOS
	1KFTkhdYDm1JileSF8qGYheHH0mistM9uKw1aeozOseHx4v+4yewSfQm28j2LAW6e45npgPyBpl
	EXMzcLEqVvhTWsWbMbUDE2nMOJ3ttcoDFbYQWnsG5ZevzbMJragZjLyJVT/FuYY1zmmohPULHpN
	jcmF6lT4CyR72zSfYKwG22pvwMbfylUIftebeRQ5TAoJGgOxKq6IQ3vSGw==
X-Received: by 2002:a05:6000:40cd:b0:4df:5f43:cdec with SMTP id ffacd0b85a97d-4e5590ce6camr16553687f8f.55.1797344723890;
        Tue, 15 Dec 2026 06:25:23 -0800 (PST)
Received: from localhost.localdomain ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f2952fcsm3831971f8f.49.2026.12.15.06.25.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:25:23 -0800 (PST)
From: Petr Pavlu <petr.pavlu@suse.com>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Aaron Tomlin <atomlin@atomlin.com>,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] selftests: kmod: Remove the kmod binary and version checks
Date: Tue, 15 Dec 2026 15:24:46 +0100
Message-ID: <20261215142518.11252-1-petr.pavlu@suse.com>
X-Mailer: git-send-email 2.56.1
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

The kmod selftest checks that the kmod utility is present and that its
version is 20 or higher. The version is parsed using
"kmod --version | awk '{print $3}'". However, "kmod --version" prints two
lines: the kmod version and a list of compiled-in features. Because awk
prints the third field of every line, the result also includes a spurious
feature if more than two are reported. The version comparison then fails
with:

  ./kmod.sh: line 119: [[: 34.4
  +ZLIB: arithmetic syntax error: invalid arithmetic operator (error token is ".4
  +ZLIB")

The version parsing could be easily fixed, but kmod 20 was released back in
2015, so the check is no longer very useful. Checking for the kmod binary
itself is then unnecessary as well because the test only invokes modprobe.
Therefore, remove both checks.

Signed-off-by: Petr Pavlu <petr.pavlu@suse.com>
---
 tools/testing/selftests/kmod/kmod.sh | 19 -------------------
 1 file changed, 19 deletions(-)

diff --git a/tools/testing/selftests/kmod/kmod.sh b/tools/testing/selftests/kmod/kmod.sh
index 7189715d7960..77b6b1ce14a2 100755
--- a/tools/testing/selftests/kmod/kmod.sh
+++ b/tools/testing/selftests/kmod/kmod.sh
@@ -104,25 +104,6 @@ test_reqs()
 		exit $ksft_skip
 	fi
 
-	if ! which kmod 2> /dev/null > /dev/null; then
-		echo "$0: You need kmod installed" >&2
-		exit $ksft_skip
-	fi
-
-	# kmod 19 has a bad bug where it returns 0 when modprobe
-	# gets called *even* if the module was not loaded due to
-	# some bad heuristics. For details see:
-	#
-	# A work around is possible in-kernel but its rather
-	# complex.
-	KMOD_VERSION=$(kmod --version | awk '{print $3}')
-	if [[ $KMOD_VERSION  -le 19 ]]; then
-		echo "$0: You need at least kmod 20" >&2
-		echo "kmod <= 19 is buggy, for details see:" >&2
-		echo "https://git.kernel.org/cgit/utils/kernel/kmod/kmod.git/commit/libkmod/libkmod-module.c?id=fd44a98ae2eb5eb32161088954ab21e58e19dfc4" >&2
-		exit $ksft_skip
-	fi
-
 	uid=$(id -u)
 	if [ $uid -ne 0 ]; then
 		echo $msg must be run as root >&2

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1

