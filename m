Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679762;
	b=iL1fU3mF70//7nup57NHqSD+8oVgkkQzZUkgTuoov/BZxeyBHiD+LcFSQRtmr6IGjEOH
	 GUZfh4SuP/TbVuab0jMc66gKULzHb814/a9kOMxfk8Vn/aTm3+2Sx8FOOCENuzNTQaW4f
	 Iw4hDyrvLg+9WzR2DtCTh6h0aOfJ8eIpqCojwJfuA3Y5LcZaPC3oyTexTeXC7y/lhrYEp
	 jEPgTewb47lUmzL3rao7XxoLRy1IHb072L7YUPDRulkAz3MKO1Ibze0uWZhqSjHX67sD+
	 oXIh2gD6fC9w3d0u6ZPPWmxIyXiklz6c6j/iKcOeauMu548gkMIduhDHa3jEnVUz2EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679762;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=urU9n3wwXosHc8Di9fTlXgXl7WRIMqaPZTxoXF0uh24=;
	b=bKyi+bUPuSKDCEHI26lNVCHpRL0LyiyV4d3JoXXD9uixpZBlbemH8gX3MTI6nKVV92JJ
	 exTfw0OksEsj0YNxwg9uJTmg4O8zHDd76GMqqE2nxqfyK/EnsZPryR0b/1JekyslpxoaW
	 sTvFxoqRfDmz2WJfGUUPmagcZMl+/R187APrk3VvP1T4SDEDshp6Bb3CgrZHwz4XNytbj
	 ODPkUCt7VAqh78Jh6vaJS7l05ic6xr0S4vxnoIxLNaB++DCRZt22xp+epP0togicWIm3h
	 5TBMKkvRgKxaqXNgSnczwOTWIRB94O78LQglm5dslfsvDIhRwzadqam7/kwYZw+e7xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=grZk5S1w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9808E606A688
	for <linux-modules@vger.kernel.org>; Mon,  7 Dec 2026 21:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=grZk5S1w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD08C1F00A1C;
	Mon,  7 Dec 2026 21:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679762;
	bh=urU9n3wwXosHc8Di9fTlXgXl7WRIMqaPZTxoXF0uh24=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=grZk5S1wg3pYxcs4J62/cc/nR7UgFEjUU3EKDGb08xicBvlP8VhEgBYHFBA2SGraT
	 7FsbHJXFS/ezeXUGKSKN2qCJr/uvtvrlNKxcNT811ufu2aofUyHbsL6f2sUc5xXj16
	 Bl3yII3ZvQDyRr6cF9EErqw+ZU5FwYDczQzdLlX8fvaOaXCCv1kowrldMBXrgEzKAl
	 SS6PxdBlM2YwHMCZteqe9GNyiWrzP/EozoRUioas3PrVxPFOu5zjoodOHiO3AjiOIQ
	 97E1seyHrw80uGw7kMLTgH1WYEyIdieMFkVTPoW8fc2y6pMoux52r5SHgs/zEqC79Q
	 sAl/1b7LSrflQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 51901780043;
	Mon,  7 Dec 2026 16:42:41 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:42:41 -0500
X-ME-Sender: <xms:USgXayqK8hwRHbx5xUWU2H3cKXMdaRcCR1yP11ychFszxAJJu_rXGg>
    <xme:USgXa7djreHWUT8fSfFUwDGCtuAUJYYtysbT2yp4tedlHi5J8bRYUvwOxzV64XfiH
    ooiVc-DsUV2CtoDzfWzI-FW6xh3PK3Bjp7y1eiMo-zR88MbuycZM6s>
X-ME-Proxy-Cause: dmFkZTGF1CQAIpSbv3ZXJ/iM8zWTV+TzLXu5xqtm1vnM9gy85766zPFMP9C/BZqsOD+S0Q
    vcvLtPfXd/R5V01tVPLo/CAkNYPrWZlzyo3+eStvvEfTrch8H+kPrIC5zCgRH2OBoOz+QB
    vv+BH1LskJh/qh9jz0kGWEO0E9LaZQBLKMFYuksjjqRz/vdvrcDcyOff93DiFOHpD00VDK
    17fR173/mpRbm40ywOzpU87aY8ChV/Cu1AUTv/uYHnWMbB6lDU/I6k5DD9/7mEZOik9GSh
    byoWKhjk+G/QxfKiQKGYT87EFFyYGQpMaIZJIkjuFRjq6xyV7809t81Wq0HQ5D8j+kHeIP
    zooyymMhkm+7UhDtcUUqHdJFIzxeAFyRGIzu8tnIn4VXr98SK6OHhKs9RvsBVexyv5FE6H
    cRSgwI0XyWXvhdmpO+1xYlpmh1PMWGuZv4z4PCufhj8xPxYfFT9Xz4M0o9NYvtIn+q4HHe
    qEgu/8MLqbyAT+CYKc1brRv+p7uvgVyclWXQajaqFICF+XZeLPI/1lyEFySG9yn5hFI8YM
    JkES6gy97O0e7mkVnfi4GJB0/iKu11ViD6vEopSqCpP6dRLfT1tT+Zy6QazdjPJs1ZPJ5e
    DN7RRLD9Q4Zi6s86LjFqqJ/4uwt3mdLRNkC7jO9W4k3mwT3lHbauKp6yzK7Q
X-ME-Proxy: <xmx:USgXa9yod3eM7m48dHbNhh5e5vNmGTK95Q1HD9dcm2dggt0US3u6CQ>
    <xmx:USgXa4ufwdFymzG5OsrzIZCxzsMlqH5ciPzSjK4spvq9688s-HsXJQ>
    <xmx:USgXa2D23DIagqVzPEssufhzRje3Z8lL-ZkeNeUdmQFAbaeFpj6ZJQ>
    <xmx:USgXa8pVkeZOjTkIywh7D3B4gbzRtv3WF54sSWyML4_3miN_maY0pA>
    <xmx:USgXa1ZPdyk7nD_lDWF3pYip0lJhSpRDAI1tW1EWEqKf6pSO87kgk8IR>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 2265EF60088; Mon,  7 Dec 2026 16:42:41 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AaFrYcZdFvaR
Date: Mon, 07 Dec 2026 16:42:20 -0500
From: "Chris Mason" <mason@kernel.org>
To: rostedt@goodmis.org, mhiramat@kernel.org, petr.pavlu@suse.com,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, mcgrof@kernel.org, da.gomez@kernel.org,
 samitolvanen@google.com, atomlin@atomlin.com, jolsa@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261207201254.15208-2-mason@kernel.org>
In-Reply-To: <20261207201254.15208-1-mason@kernel.org>
References: <20261207201254.15208-1-mason@kernel.org>
Subject: [PATCH v2 1/4] module: Remove BUG_ON() from strong_try_module_get()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

symbol_get() causes a use-after-free if it races with a failed load of
the symbol's module, and oopses if it races with an unload.

find_symbol() skips modules in MODULE_STATE_UNFORMED, but free_module()
can set that state right afterwards. strong_try_module_get() then hits
its BUG_ON().

If free_module() sets that state right after the BUG_ON() check,
try_module_get() only fails if refcnt is 0. After a failed load, refcnt
is still 1, so symbol_get() succeeds:

    symbol lookup                 module load
    =============                 ===========
                                  mod->init() fails
                                  mod->state = MODULE_STATE_GOING
    symbol_get()
      find_symbol()
      strong_try_module_get()
                                  free_module()
                                    mod->state = MODULE_STATE_UNFORMED
        try_module_get()
    use the symbol
      /* use after free */

The fix used here is to accept only modules in MODULE_STATE_LIVE.

Fixes: 944a1fa01266 ("module: don't unlink the module until we've removed all exposure.")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/module/main.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/module/main.c b/kernel/module/main.c
index 34e0204ea37c1..56eb3683349e2 100644
--- a/kernel/module/main.c
+++ b/kernel/module/main.c
@@ -183,9 +183,11 @@ EXPORT_SYMBOL(unregister_module_notifier);
  */
 static inline int strong_try_module_get(struct module *mod)
 {
-	BUG_ON(mod && mod->state == MODULE_STATE_UNFORMED);
 	if (mod && mod->state == MODULE_STATE_COMING)
 		return -EBUSY;
+	/* try_module_get() accepts MODULE_STATE_UNFORMED */
+	if (mod && mod->state != MODULE_STATE_LIVE)
+		return -ENOENT;
 	if (try_module_get(mod))
 		return 0;
 	else

