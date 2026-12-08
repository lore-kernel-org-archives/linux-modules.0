Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765400;
	b=SUd1geKvvf+/oSj75NRyy/woMxeYDewpY/7suX26vGTpvW4r2oJUyBTYJ3TU90O8r+Iq
	 C5ZTPC4j1BQNGtEBGcgSmMZyP+l4ERgGeIHxIm5WuWVoOTkOCZs/b3OUvlrpywzyLSzWH
	 tL7o7HLCT53ydBfz5irTefqOrA0LRqnqM9kC2luqNnhryyUl3ENs+84zKQOKNfyr02u1M
	 M8M4BI6N08wCVDpgLrdtgqsUDWdi/+15yR0yYHFEpVPzmn+bOkjiPT+wyV4vZ4iore617
	 bzutjKKYDJHi2UyX7lG2+SfEHuEOLTzfNJvQgD2hJUPeSRt+uRFem1N17ADXQJdLOmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765400;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=+FmOdBV3Lw3krUeayIyfs2abbqCLO80iFtAv1YG+J98=;
	b=vkhKXtBAJd5PGYrsgkvRiy6PAvWxaIBdQFmLJKMYu+VEVrfWcRVUM2C3JhPIMKbvu6Fl
	 3un3s2aF89eD6eRYQi5WszfvtGvqtcEc/dAsTIEqdKhyS8aS7Ql4mnI7v1YUJTrIHJHrC
	 AlVJl7q/6WzVtc3LBL0M66dfldTtgpqlxQ/gpVtQLmw7Of0bOxSXyoMjUengxTSVnvKxK
	 TeVZGm8h/tH0tDxiKbGGzyZHMEAfRm4A4iAli0IXNOMjph6VbBG4Ok9/lP3YWwvDJO6To
	 OMYEPXuhvpucnC97ZrCPsCzbnZ2wMbYY44/Cv58Pg5fYlYA3WcH06BypcRpHgbUW8Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJEYdzgn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737ED606A33B;
	Tue,  8 Dec 2026 21:30:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJEYdzgn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89E9E1F00A07;
	Tue,  8 Dec 2026 21:29:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765400;
	bh=+FmOdBV3Lw3krUeayIyfs2abbqCLO80iFtAv1YG+J98=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=GJEYdzgnRQ0178VA0yicYYPtfNpg9jyHCbXlPo1AhhZ34icVwOXIGlQhcRuATK2Yk
	 L+ZizHFES5hfN0/vSZXEtUj6JHEz7VmPlktKNZ7cufedWPHoHXmUPj5t6e2xQU13CD
	 Air/icvwM73W6rlBGSKtFtWGEwjopMrEZ8zyyeEJ3gvUwCoi0HCxnRNFsuhdtv7vtW
	 FestDC5sLQRMp/UxU6+NVK7TuRSUjG3EKIqe19dCcY12kJWyBAa97bIe201uF5fgMm
	 PHowsnJv2X5gDg7QG65tMrpglrWQOPwMha6WKr/iPSsPVrK15m9ne5XPSW0sgrVAMm
	 mCDEX7YS3b1/w==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 1AC70780043;
	Tue,  8 Dec 2026 16:29:59 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 16:29:59 -0500
X-ME-Sender: <xms:1nYYa3J2aeTw6n2OBU78HhxJt7TDEQG1c3W5RDCgZPBoU2019zQdRg>
    <xme:1nYYa1-u-Ok3pA5oHAKFCHMBd-EWqfr842o3oAJLW6Uv_qTq1tlDPdHaeuOhx_IIh
    HNnH9gOPxC7xpsIThrAE2Jz4XlVJV3niM9uEp5OlRPp-hksbZAmyQ>
X-ME-Proxy-Cause: dmFkZTFEylaQ8g0XRlM9zDFMjKewDB576g7scnXouO4jgwsW/uFBMJYqNiQszrrnVEgYeP
    rJcnI0+nRdUtGlkehfHkcW1nFrF7OSWIu/ASSBYSBIRsC/mERt3SiJQEpVceDHd7r23CrE
    QgFfRpwx8ETXV+s2mqHeVZW8ESVockA/pfl8W9mGeMcrKy/uVynLNBGb9tp2MzHRARqlb3
    n4hlLTo5eBcQUOfjuOz16SNxrEtEHL5WE9vny/osT3NpcojLXVeBXZdBjhS0syGXbdB4/y
    UIxRHJpRLKlfwi7arPGYfB32lx+kaiHNSFvZB9DOw0oFZOodrlLIo5lDZwHllGdUlGRGDo
    xkKTkmSgpI6SZRiZP3i34+5ibmv4ZSXfh2pgd22uLvwPMzTsrGlTzu+dzsf3eq9Fv1l976
    lV2+YyQ3cVccmsM7vUNV4EL2XlDGAtMzqD5i5Ecf8dtlckRxPQzFtZx8rYN3hmWtud81l4
    6QOXYSsp9wWcu4yQjOQQdsInLD8P03yslqH9tqnd70YtDI+nYPXFAwm3EyKF83E2WPKgy+
    D8qE9NOreH9ho4EwxI3tUPjUMndG8bUKHQa6eI/++yImktZ4rRJhcE2bLDVjPn99wzrKrU
    ak4iZn73ajD6Gd/5vy2RW27JcRthkV2xkZfLVbH/GSUAzCd/GL4YycQlgL9w
X-ME-Proxy: <xmx:13YYa6R0qY__YXM2uRwRtk2J2nZpYzX6X3BDpRwNpv9BcLdgCuzgaQ>
    <xmx:13YYa7MTayjYsLXFpWceeSPnMISpdTV74OYBfXBRdhGPoipUyXTrvQ>
    <xmx:13YYa2hbPxxgXfYSXddjLsLLc_BsCELXBxvKiebIIXjTT9nHVKaQOQ>
    <xmx:13YYazKKm783wwmiNF8uMefEPS1-YcmtfEU4QYRBdnayDA_2SPS4ag>
    <xmx:13YYa54PxT2ccMt1iIFGRiTcaCBF7N5IPJgjizlLhdlP0qCvfJmXzWNx>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id CABA0F60088; Tue,  8 Dec 2026 16:29:58 -0500 (EST)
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
X-ThreadId: AQTuYwOhV_MN
Date: Tue, 08 Dec 2026 16:29:38 -0500
From: "Chris Mason" <mason@kernel.org>
To: rostedt@goodmis.org, mhiramat@kernel.org, petr.pavlu@suse.com,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, mcgrof@kernel.org, da.gomez@kernel.org,
 samitolvanen@google.com, atomlin@atomlin.com, jolsa@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261208005001.15208-5-mason@kernel.org>
In-Reply-To: <20261208005001.15208-1-mason@kernel.org>
References: <20261208005001.15208-1-mason@kernel.org>
Subject: [PATCH v3 4/4] bpf: Use strong_try_module_get()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

This is a cleanup. Raw tracepoint links and kprobe_multi links open-code
strong_try_module_get(), so call it instead.

Creating a kprobe_multi link on a module that is being unloaded now
fails with ENOENT instead of EINVAL.

Suggested-by: Petr Pavlu <petr.pavlu@suse.com>
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/trace/bpf_trace.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index dbe68a0805db9..edf4006b55e86 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -65,9 +65,7 @@ static struct bpf_raw_event_map *bpf_get_raw_tracepoint_module(const char *name)
 		for (i = 0; i < btm->module->num_bpf_raw_events; ++i) {
 			btp = &btm->module->bpf_raw_events[i];
 			if (!strcmp(btp->tp->name, name)) {
-				/* A failed load frees the module despite references */
-				if (btm->module->state == MODULE_STATE_LIVE &&
-				    try_module_get(btm->module))
+				if (!strong_try_module_get(btm->module))
 					ret = btp;
 				goto out;
 			}
@@ -2780,11 +2778,7 @@ static int get_modules_for_addrs(struct module ***mods, unsigned long *addrs, u3
 				skip_add = true;
 				break; /* scoped_guard */
 			}
-			/* A failed load frees the module despite references */
-			if (module_is_coming(mod))
-				err = -EBUSY;
-			else if (mod->state != MODULE_STATE_LIVE || !try_module_get(mod))
-				err = -EINVAL;
+			err = strong_try_module_get(mod);
 		}
 		if (skip_add)
 			continue;
