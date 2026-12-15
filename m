Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302242;
	b=gP1XIURcK5ifLTQV4hULRk0q4c5eUKr2YBGKykOtGmksRKGykhDezREysKfueHFKuoZs
	 dNSs9S3FekF8qIjYyV0zi1+TSiLTOtLLTWv92hJtFcj0IQ1smpci3CgqDiNbIaruxF2eC
	 RtrKCrPziJ5K4nAKe0XctO5RvRKt7OCub7pfTHeaGhW8A1x8kLDb6AbDJlqi29Z1Pb/9w
	 h70zPb4zLnKNzLoVPtLNyEosKJr/kMtarAQRwWzB+X8n4Ao/wjSUiSkzANTO3Exuy7JVn
	 e1soO9jzn36skQqDXc0bnHmZ6SG1vNNRxBfmHgfwPLPv0XLasfnlnffDqLW1L7KKNzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aDZ3R7QRSsAvNJL1JUsc9k7fkBayARCy91RCfAErjY4=;
	b=p5AUiPsr8lfzxhcrkeJPxbKmpVYsdaHix2WkjTZ05b6ccl2S4Pr5G7+q4W+A2xITfuLs
	 tZCGi/p9bczzXh0yxJeRw0gruuNelMZB5+vVcL8pCa2n8KTQqJB6Io9wYF9hErxIt5aNO
	 LGCbCSzjjdSjoyjf82GTma1uIepehHUfPoHOMGSOPhI+oOC8gx5CMn1ytHr+qemAargXH
	 ztnrzpXdAQQ3r2F47mlGh76tpgkzZ/TmuTb/HOwQh7zXm/JXnwZ4BtlptH+iwuEncoPX3
	 NwHDSpE2eU9d6vRuGai8/KlPLcwxwy2lQAxtkew5QRPg8MO6vpNK7y4xm0+uJXqpCNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhieP4Iz;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A23606A339
	for <linux-modules@vger.kernel.org>; Tue, 15 Dec 2026 02:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25A23606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhieP4Iz
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e47347279so154640f8f.1
        for <linux-modules@vger.kernel.org>; Mon, 14 Dec 2026 18:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797302239; x=1797907039; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aDZ3R7QRSsAvNJL1JUsc9k7fkBayARCy91RCfAErjY4=;
        b=uhieP4Izpx6kEwupxB3/p5fXbnMi5zNOrZPNqP4z3B7q6CbRog4VaXaa0vdBVqCWoH
         ZpXSaUZOeXpe/jbiTg4l5utYEVkSIIB5rwFlg+3Yokyp44jx06PdUmbfla4p4Oe5xl3p
         vUKYMP+CQJNUKFc7ctBD76BxIqcwnMxKsEqIk6BLiHQBKaRTen54+U8A8Cz6bWz+ByOR
         z7nGqwToMg45iPLf5E4CSXROzBI0hm6VifmvuPzKiRr3sGfukT+DCqFYw1cGfBQDsvcV
         oS5zmc2fNUFwVhEeTbiTp4AlJT9u6GfzryKcfiGS57ZJ2jg+qmJK0HnNHZVLt5VEP+sv
         opvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302239; x=1797907039;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aDZ3R7QRSsAvNJL1JUsc9k7fkBayARCy91RCfAErjY4=;
        b=SLmyMDbZqYpsFoWIiabv2wTpOnX1rP8qHbsSm4qHqJ8OoNX62/1P75b/foxyuYvIuu
         tiCivvNRkIsc3ORhyIFUn3dRuM0wZoJb8Q2rCxsn5yFsHZD2TPMkpesncfZnkZUoQnV4
         vHcZqg+t6WzFkE4L62EUDNJ9yd0xogoEsexNDDvS5pRwXSLfpo6WHZLbjMl+IHMhH6Gg
         ji2fIFuN1Jp3HN+kG6YVtIsDbVfPAZpZoXfbLXeHiH4CZew06eXKg9myhZ9ddpnyCXjE
         0Sq4fdAFONWfDXlzarPjz1WpX7NEyllAlLdHwrIk9PoAN+HboorFceIkS963QV70xNQp
         SAAA==
X-Forwarded-Encrypted: i=1; AL+hErG5DTf49GsrsSTSyihYPXQa1ttPjlWtgPxvsJwraUw4w3GZ9Q8wN1TZ8s6x54RtAsXsNrxKFDWvpzTsszWG@vger.kernel.org
X-Gm-Message-State: APuU4Z8iHm/R7gNaWcbMsY2OEqnJtKj6IGH1FDO8C1OKFDBDrm3DSemt
	b6mTyjz8MU80dCLAftMgQyocnrmqIHm0F4yDbCGFkdcovowQymuiJyrN
X-Gm-Gg: AZFdTZeruwi1Fm0AQ3Q2aOab9Qh2AarUZ/ZVyTQXG2Kv/Z5VWBpRs2R4vZVukQAEkYm
	fpLcxWpeO+M8PLBmKruX4MwAIugIwd9DOhmastPmB9YLiWJxGSAYQ/d3BP/FlNssz+PT0HYHByG
	AGHaPDYSjRq6FQ2FjSYUpYmbf11cK0/6IjZGur8w7ZLbi1V2h0+pzS0syVGuhcn5Az5vTqoa3n0
	HTiNKYtI+13A4q6RWvJlVfykHKkpBT3h8cmxRIsw4CoLCqWUMQAipzTk6U2DgudjKrg9vlFuO90
	OesTX81QbbZqYoKziydmwULwqEjg4w4AXX3jd/HsHOO2mrYBV3PEVDicLqU7B4IgYmspV/rppoP
	IlJUat67G1HAiI2+sRBmgTqiof4ictrC4Ta8ykgfFts3XQaU1MrakAIp5RUzJNpb1KrJVIzuNrB
	jtzz03Ak8wY1eafFamG9cKOkk0OKB5kMlmPKViYUChHkdIp/lb+lNGcWmedFHPE5wC7CCL5WEv7
	Tw3gPhPlG05iAxuULDKwTYpm6uqBc37nSaAk9fRrYgaVujIqWm/4f2tR6qf3zs4l4Xi/OXYHVJg
	orcfrLTnYgVZ+xAaZznJLumm4fV6BZxvxfNfBEPSLnEVbyTacJ2s6wehv0nq6AccKbUWlGL9ZuC
	NwtqqdLKkILcLnvWF
X-Received: by 2002:a05:600c:1d23:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bc368cc6a6mr139273285e9.29.1797302239474;
        Mon, 14 Dec 2026 18:37:19 -0800 (PST)
Received: from [127.0.0.2] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm17394385e9.1.2026.12.14.18.37.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:37:19 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
Date: Tue, 15 Dec 2026 02:37:13 +0000
Subject: [PATCH v2 2/3] scripts: use the high hash bits to select host hash
 table buckets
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
Message-Id: <20261215-b4-hashtable-fix-v2-2-36e49820a90e@gmail.com>
References: <20261215-b4-hashtable-fix-v2-0-36e49820a90e@gmail.com>
In-Reply-To: <20261215-b4-hashtable-fix-v2-0-36e49820a90e@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>, 
 Sami Tolvanen <samitolvanen@google.com>, 
 Julian Braha <julianbraha@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-modules@vger.kernel.org, linux-kbuild@vger.kernel.org, 
 torvalds@linux-foundation.org, ljs@kernel.org, david.laight.linux@gmail.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4976; i=julianbraha@gmail.com;
 h=from:subject:message-id; bh=3ZoBptsI8sYcqyfmhKFp+QoTt4JorV+5x3pAqdRvn6Q=;
 b=owGbwMvMwCV2ZGrzIdbiQgXG02pJDNkKy++cfiHAbn9JtDFsskZuCJ/t+pm1n7/HrBFTW/FjR
 0r2B4UfHaUsDGJcDLJiiiy/Vlmm/n7tIS5Y4+sMM4eVCWQIAxenAEzkXCHD/+qEgy4GcilbE5J/
 9Re/2inhOWln8qo5z7k50n81ZnOZsTEyXD+QuMwihMmx4TMfgybPnFf3H95UfT21/taWlWV+AjG
 1HAA=
X-Developer-Key: i=julianbraha@gmail.com; a=openpgp;
 fpr=DEF5E89D3A6C6B7C39450AA90664101D2FC252D1

As Linus noted when reporting the 'make oldconfig' performance issue,
when the kernel's internal hash table implementation was copied over for
Kconfig to use, it also passed '(key) % HASH_SIZE(table)' to hash_head()
causing it to use the low hash bits to select the bucket.

To keep the hash table interface simplified (since all of the host hash
tables have constant sizes), let's keep track of the size within the
implementation. To do this efficiently, we make the hash table a union and
track the hash table size in the array length of its 'hash_bits' field.

Add HASHTABLE_DEFINE_EXTERN() so Kconfig can define its two tables
with the same types as their extern declarations.

With this change, the longest bucket chain is shortened from an average of
631 entries to 35, and the number of occupied buckets also increases from
an average of 6,316 to 16,382 out of 16,384. Benchmarks used across 100
runs of 'make oldconfig' on x86-64.

Reported-by: Linus Torvalds <torvalds@linux-foundation.org>
Closes: https://lore.kernel.org/all/CAHk-=wi_GuySe0L-uCAM2+nScCLYGBp5BLi6UUPR1gALmNM_3w@mail.gmail.com/
Suggested-by: Linus Torvalds <torvalds@linux-foundation.org>
Acked-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 scripts/include/hashtable.h | 29 +++++++++++++++++------------
 scripts/kconfig/expr.c      |  2 +-
 scripts/kconfig/symbol.c    |  2 +-
 3 files changed, 19 insertions(+), 14 deletions(-)

diff --git a/scripts/include/hashtable.h b/scripts/include/hashtable.h
index c529caa83775..78d63eb96fc4 100644
--- a/scripts/include/hashtable.h
+++ b/scripts/include/hashtable.h
@@ -5,15 +5,23 @@
 #include "array_size.h"
 #include "list.h"
 
-#define HASH_SIZE(name) (ARRAY_SIZE(name))
+#define HASHTABLE_DECLARE(name, bits)			\
+	union {						\
+		struct hlist_head hlist[1 << (bits)];	\
+		char hash_bits[bits];			\
+	} name
 
-#define HASHTABLE_DECLARE(name, bits)		struct hlist_head name[1 << (bits)]
+#define HASHTABLE_DEFINE(name, bits) \
+	HASHTABLE_DECLARE(name, bits) = { { [0 ... ((1 << (bits)) - 1)] = HLIST_HEAD_INIT } }
 
-#define HASHTABLE_DEFINE(name, bits)						\
-	HASHTABLE_DECLARE(name, bits) =						\
-			{ [0 ... ((1 << (bits)) - 1)] = HLIST_HEAD_INIT }
+/* Define a table already declared extern with HASHTABLE_DECLARE() */
+#define HASHTABLE_DEFINE_EXTERN(name) \
+	typeof(name) name = { { [0 ... HASH_SIZE(name) - 1] = HLIST_HEAD_INIT } }
 
-#define hash_head(table, key)		(&(table)[(key) % HASH_SIZE(table)])
+#define HASH_BITS(name) (sizeof((name).hash_bits))
+#define HASH_SIZE(name) ARRAY_SIZE((name).hlist)
+
+#define hash_head(table, key)	(&(table).hlist[(unsigned)(key) >> (32-HASH_BITS(table))])
 
 static inline void __hash_init(struct hlist_head *ht, unsigned int sz)
 {
@@ -26,11 +34,8 @@ static inline void __hash_init(struct hlist_head *ht, unsigned int sz)
 /**
  * hash_init - initialize a hash table
  * @table: hashtable to be initialized
- *
- * This has to be a macro since HASH_SIZE() will not work on pointers since
- * it calculates the size during preprocessing.
  */
-#define hash_init(table) __hash_init(table, HASH_SIZE(table))
+#define hash_init(table) __hash_init((table).hlist, HASH_SIZE(table))
 
 /**
  * hash_add - add an object to a hashtable
@@ -58,7 +63,7 @@ static inline void hash_del(struct hlist_node *node)
  */
 #define hash_for_each(table, obj, member)				\
 	for (int _bkt = 0; _bkt < HASH_SIZE(table); _bkt++)		\
-		hlist_for_each_entry(obj, &table[_bkt], member)
+		hlist_for_each_entry(obj, &(table).hlist[_bkt], member)
 
 /**
  * hash_for_each_safe - iterate over a hashtable safe against removal of
@@ -70,7 +75,7 @@ static inline void hash_del(struct hlist_node *node)
  */
 #define hash_for_each_safe(table, obj, tmp, member)			\
 	for (int _bkt = 0; _bkt < HASH_SIZE(table); _bkt++)		\
-		hlist_for_each_entry_safe(obj, tmp, &table[_bkt], member)
+		hlist_for_each_entry_safe(obj, tmp, &(table).hlist[_bkt], member)
 
 /**
  * hash_for_each_possible - iterate over all possible objects hashing to the
diff --git a/scripts/kconfig/expr.c b/scripts/kconfig/expr.c
index 27278830de98..26b0a64b5cb5 100644
--- a/scripts/kconfig/expr.c
+++ b/scripts/kconfig/expr.c
@@ -16,7 +16,7 @@
 
 #define DEBUG_EXPR	0
 
-HASHTABLE_DEFINE(expr_hashtable, EXPR_HASH_BITS);
+HASHTABLE_DEFINE_EXTERN(expr_hashtable);
 
 static struct expr *expr_eliminate_yn(struct expr *e);
 
diff --git a/scripts/kconfig/symbol.c b/scripts/kconfig/symbol.c
index 87b88b6feeaa..c20cd000c273 100644
--- a/scripts/kconfig/symbol.c
+++ b/scripts/kconfig/symbol.c
@@ -971,7 +971,7 @@ bool sym_is_choice_value(const struct symbol *sym)
 	return !list_empty(&sym->choice_link);
 }
 
-HASHTABLE_DEFINE(sym_hashtable, SYMBOL_HASH_BITS);
+HASHTABLE_DEFINE_EXTERN(sym_hashtable);
 
 struct symbol *sym_lookup(const char *name, int flags)
 {

-- 
2.56.1

