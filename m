Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547915;
	b=PrQocA9KHQJhJGoI0t3hDxDRdwMTU80puvlkHmiv8+MlRF5J11QIV0kTnEya/qfLf9YE
	 +73qcUgSwtFVhv3bvJtEZwfjFeLfeo/Enczf5zi+ZwxxuJMrNLnxbpIcU/6fyBfkMqdi+
	 qQ1bo2x4v5N9+RiUQgFBzqVjEFMWTyFoLj0L6JKCADfRrs77wWqBO7n4kzFXfpAVIyiA2
	 EnVTJz+zGb9a0UrxwH7w5aqJRAx5HeqHt3lNx337DM7Ct8+ZbT7gTKMAz+UH5xKiYOGOR
	 IEDtbk84oetgYA1rCgKfP3C3s+8WA88Ziy5zJrT5DL5GwVksBVxgW+Uu4V9DMBtdMMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bG8lYBAq22hNsK3RaIHJzfxpqnXU5em+KG/1FXTrI40=;
	b=Kmmr5bOVqaPDji7ME7GPhymcwHtu3Eo1rVSBc8j6eett8Tw8u1eVkVZGdyCRX2MWT/wc
	 DMbEzKSpcykHKsEBxts904Wy3sVEYWtR9Ba84ICUdrsY2lM5kq+jrTwkUYkhtRTywD5bW
	 oC+IRU/oj8m6Hur3breBNm2fofLjQZoAoM+OGffO37TE9j7YRzklGHgyLt7UpOsysKoSV
	 t0rgM5TpMVH01YtvsY+UfFdT8SM6A0G1BCRazogLKqN6C5vbJhTzpINkMemMuZ2OfWfoF
	 +bRpZ+6LlBs0/bfyfu8D2AZzoJcNZkjqaaO5t9nHnyjcMfH/iS6zQqlJ0as292+onCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=aTpjBPss;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32CD9606A330
	for <linux-modules@vger.kernel.org>; Tue, 29 Dec 2026 12:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32CD9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=aTpjBPss
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso51441825e9.0
        for <linux-modules@vger.kernel.org>; Tue, 29 Dec 2026 04:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798547913; x=1799152713; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bG8lYBAq22hNsK3RaIHJzfxpqnXU5em+KG/1FXTrI40=;
        b=aTpjBPssSEDrfWIdjUKcXejMEpyIDJk4mPDE9gDQaI8diOYbj/TGV139bpe3QH6k3K
         0y3f1GCnh7HTpEUmQyRMZ1o+1r8ew77DoY7Fnq/+q5wQmFDroI4XyMRaUA2MfCd7OcqH
         iSv2YA+9St6WUM4d3I6k2imAispY9+uOMMh5q/weqUPH+VVYyA+XzKeo7WCrYXX2Z2Qn
         eSKdE/SlNdNtEZmEL2mA7LyWw6BhKmfzfNBf6yzdFBErikPWsAJTld4EgW9cunOjgApV
         OEHltHKDS/jVF9DTm3dQe0to97nJ6goQADOBwZKq4rHfqxps8wSznsbBfFj28nDhtfMe
         6M5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798547913; x=1799152713;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bG8lYBAq22hNsK3RaIHJzfxpqnXU5em+KG/1FXTrI40=;
        b=jfbk62UljzpUgJtspB6LZrEoruRJwGDS+ogPhgX/QSZLnzt4pYfw4nno+Aq4mNmBUX
         ZRRFxVp8DOobovyInaIUzQe7MCKGhY//+raUdfJu28FUN+ZvHn6hFpw9WAPAWkqer6wv
         GBajz328wwypTxZ8L9MuyaNF2hS6g/2hJtCBlzFA3LTMWNHgc9grQmBjBfu7taE7C0JZ
         6k2BEwA8TqNllJXglTG4T6yb5j9HnQr2VdYyQ8DEztbppsXlRJID2wiCLB6EAvsrDHuZ
         6/cEjZ8ONGPSngMigeT/Ltn6RqLK2+96Zo8wKzFshXpagANk1AFA6U9hVPCDg+jdSDG3
         5b1w==
X-Forwarded-Encrypted: i=1; AL+hErEiwmAlUW3Z6KuZq10l4S0dfkJQk2jSWEJLW4xvKTXvMy/II+MjUGmckAeJXFgb9Zu2BFqzBfchMw3Ffhio@vger.kernel.org
X-Gm-Message-State: AB4q+uHeyL7BF9FKA8mXz50wIOU4x5Zh7HwZF+FiBG1IlpqPH20Qy+k9
	u+wACB2KgTI+9jYIyE4vScgQ9OkMGmEHPOH4HYPAHOX3ZWnfgq2i8bcdMnsP9pZid3Q=
X-Gm-Gg: AZFdTZcFWSIYuLfmMUDA8pn6Mv2bdWuAuCtaO/9ioHoevW1nwTpjgzn3qqdUnxZPbvt
	2p/TrSkjPbke0+BTkZyxLdt0cGor8QPCfdEtg609VbhpI3Phe86YSOQfEbXsvx3lO/7P19ISMTR
	4q4kvGCXKeXuopUd1hMEaL5eWkgFmwBWRdcf0LEcinBziTMz8mJ76/gNcZR/vGBlmiwKYKA3/dI
	JHv+4l/6hIYVSCjSb/C8teDR+3Tw779pE7VByWeJ+KkJr2xkU7rF0Hl+9+wAE4exhSLyRx/ZHW2
	kYxwDXhaDHRyYpZeOnk2MHp7ANL3fC6ayFg3QN0ueNREtBCQJoQ+/E1jcP2rrWcW2j6A15NNSj8
	5Xd0DKl1/sG+qJhHYnk5SSh4zh+/p/NrJPZiBZaZiy/K98L/b6SAkgj2gEeSWlfrqHnKGY4LEgJ
	Uzhq6VhBNlPCGh1KtIyJEXsHeoWCcezNcOQ7RZv4kCfiU52vLhSV/ky7y8qa4G/2YlPv6tGcyaG
	bOI3FhM1bWLqUZK1m1snTTYXWEJrkCgYae6c2RAWeuYP90X95HiDzy6oA9rQ2pgM3lkyVXK09bf
	4XA7A5XDwt00JjdJkdEI69iek+E3erGxVhdKlAba3zbUdpugN8XXAQ0DOg==
X-Received: by 2002:a05:600c:4e90:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bdcf8b5cbemr374589605e9.16.1798547913477;
        Tue, 29 Dec 2026 04:38:33 -0800 (PST)
Received: from localhost.localdomain ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm796920085e9.6.2026.12.29.04.38.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:38:33 -0800 (PST)
From: Petr Pavlu <petr.pavlu@suse.com>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Aaron Tomlin <atomlin@atomlin.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] params: Fix a module_kobject leak when lookup_or_create_module_kobject() fails
Date: Tue, 29 Dec 2026 13:37:18 +0100
Message-ID: <20261229123803.622158-1-petr.pavlu@suse.com>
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

If lookup_or_create_module_kobject() fails to create a standalone
module_kobject for a built-in module, it calls kobject_put() to release the
allocated object, which eventually invokes module_kobj_release(). However,
module_kobj_release() assumes that the object is embedded in a module
struct. It only signals the module loader waiting in mod_kobject_put() that
the module can now be freed. For a standalone module_kobject, the function
does nothing and the object is leaked.

Fix this by freeing the module_kobject in module_kobj_release() when it is
a standalone object belonging to a built-in module.

Fixes: 74c5b597e9c2 ("modules: better error messages when modules fail to load due to a sysfs problem.")
Signed-off-by: Petr Pavlu <petr.pavlu@suse.com>
---
 kernel/params.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/kernel/params.c b/kernel/params.c
index 8b25133fed24..49d825278252 100644
--- a/kernel/params.c
+++ b/kernel/params.c
@@ -932,8 +932,15 @@ static void module_kobj_release(struct kobject *kobj)
 {
 	struct module_kobject *mk = to_module_kobject(kobj);
 
+	/*
+	 * Loadable modules embed the module_kobject in struct module, so signal
+	 * mod_kobject_put() that the module can now be freed. Built-in modules
+	 * allocate it separately, so free it directly.
+	 */
 	if (mk->kobj_completion)
 		complete(mk->kobj_completion);
+	else
+		kfree(mk);
 }
 
 const struct kobj_type module_ktype = {

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.1

