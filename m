Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170521;
	b=OUezlFeJCRUcWufGT+EGjwEiNyRD5r/3lj8LC5WV7oO1qsFAQo19uNm1L9idLCYQQ0Gb
	 q8PiiXDgyL1KNaWT+Bpo4vAcDO4vMUhgFLdBL+AvJuM5YMo6hfrKynIfeXCMp90ZRCzwX
	 Qblh7fVsKesLwaRz2VB1uXr0eULKmXtAVGORWpiPVMG/jZE5XnX2H74/Uxs+CxL6/L5zM
	 ucAEykJLv0t2OCf5MF5Fa6LlNUH/Vn7ZHqSQvv87L8pBAXt4apRaIUILaBarUzRSFsNVe
	 OgwOPpqh88RQnVZFVV0FEC6OOqFzCR7Va23lnNYxn4amvoouGTNvD04oPq82hnJHtdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=9XDMtap+PBf5umOm+eVMSkLyfEGfGddJidGGFzaqWB4=;
	b=2iZNwZFXmKARBWPo0zmt4AvG2th6FNJA8wBvt72D7TNdYBplkyyk5vpu8FXHSCam+tPX
	 SrCfTTEf1lEPHKQYON5PDncfCRuxY7RRNPzpYbxyBCG/ji33DWzFDQHwSh83FWIoBsqdo
	 5+3P2YPZVRz6EJ/QNSzOnfernPkMbivH7QHM2uX9w5nLuu1hL4lDGdliY5OTiEtT/qyuT
	 h7JMZ/vtIGSmKQGwhKNw7fg7TKLmiA2SM+KprAQAzKwNMH9DxLJSNEHiJJVmmvDJcgEuf
	 6mlTk5jQTCGQsn7GE/nm+PoKlERrfqhEJmTYLlHmOriiZJVAiJr/V00M8sldiW/5n9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TiS643o0;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A10606A323
	for <linux-modules@vger.kernel.org>; Wed,  2 Dec 2026 00:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7A10606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TiS643o0
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-375bac6bd21so11760427eec.0
        for <linux-modules@vger.kernel.org>; Tue, 01 Dec 2026 16:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170520; x=1796775320; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9XDMtap+PBf5umOm+eVMSkLyfEGfGddJidGGFzaqWB4=;
        b=TiS643o0viupSzlpv2a/WDFWg9JeTox2viSWaCLwvuynWPiiGDW19A3VajU0I0FUCG
         hrREgQqYwUEK7SpewI2XiUTLSWbn9HpWdmctCnxstm3eLjC+9UjV6Ixzp6TrFZWUPJWW
         GCxgk8m2/5+gW7DgR4ADRAycyS61RXUbUQ4n4fbs0aHH9ReQ1PvFD08+t/3EcS16S+Sc
         88mJWTneXz5OvYZGNspx72GUumX6En8NBcUdf23TQH2MPM0TjPIEidN9ob10NK/bVjr8
         9sODO/oZ5K1IWJD6NESvos49gJcJqAR9HSaTdC8Vt0efyNp2fpbqHJk2olyoF2yM01jJ
         zxlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170520; x=1796775320;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9XDMtap+PBf5umOm+eVMSkLyfEGfGddJidGGFzaqWB4=;
        b=eD91+EXI5/KpdlsXXI5N7lt8Klc/2ZXwt0mDzFBP14rzFWHRMxTxssc/X+ulsqQGvL
         Pn9BYFa4zoB7chEHfrUMNOEmgfAK1z9K81vLmEnSsJVNplg065cCmOwQFceSumaLpK4h
         iuXZT2wxwxgvDBwXNOLEryebGRPF6X2AN2Fa813sTao2i7BTxOLOYLGWPt8EwZAueeb2
         0s63HKIqtRBUFbhin6xXJRH6vu4r+e8JX1GhDAHjIL10cpuXsO/Nn9Uuv7tKWYcFnPJN
         b+qyztUJhD5G56+8QQeSABd/bEQkRHhCC68+t5TqRwrtWOtTwL/TLLwsGoIxZeah+UwO
         5bAw==
X-Forwarded-Encrypted: i=1; AL+hErHBVmb+GZuEqAUzo+XxNovyMGypRdvVuuz4UGhC2nhjf23Vfc5/YBRlJ0M7NL/0M0D7nGAXeQNc7s+1mACd@vger.kernel.org
X-Gm-Message-State: APuU4Z9adLlgdzBtKDlnXMAsxomRZqiuxRxYzgmpge0MMLdkGkfke9qh
	dv96kcjvVNMMxwjfPsJw3Xk2/9cns5TQ+Ng7SRZAZ3s3Ott2I0CFl1Sp5+oxykmcz2G5tlZ/GY5
	3KdJuE9MlmBKdWA==
X-Received: from dlar3.prod.google.com ([2002:a05:701b:21c3:b0:1b5:5c81:f3f7])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:4181:b0:14a:a6dc:9cbf with SMTP id a92af1059eb24-1b5568abf0bmr51221293c88.4.1796170519327;
 Tue, 01 Dec 2026 16:15:19 -0800 (PST)
Date: Tue,  1 Dec 2026 16:13:42 -0800
In-Reply-To: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001344.2721429-13-wusamuel@google.com>
Subject: [PATCH bpf-next v4 01/10] Documentation: ioctl-number: Add
 PROCFS_IOCTL_MAGIC range 0x10-0x11
From: Samuel Wu <wusamuel@google.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>
Cc: david.laight.linux@gmail.com, akpm@linux-foundation.org, pmladek@suse.com, 
	Samuel Wu <wusamuel@google.com>, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

PAGEMAP_SCAN (0x10) and PROCMAP_QUERY (0x11) use PROCFS_IOCTL_MAGIC.
ext4 uses the same numbers on other files, so mark the row as a
conflict.

Suggested-by: Randy Dunlap <rdunlap@infradead.org>
Reviewed-by: Randy Dunlap <rdunlap@infradead.org>
Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 Documentation/userspace-api/ioctl/ioctl-number.rst | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documentation/userspace-api/ioctl/ioctl-number.rst
index dbe462040999..fbc3537fc9ee 100644
--- a/Documentation/userspace-api/ioctl/ioctl-number.rst
+++ b/Documentation/userspace-api/ioctl/ioctl-number.rst
@@ -248,6 +248,7 @@ Code  Seq#    Include File                                             Comments
 'f'   00-0F  fs/ext4/ext4.h                                            conflict!
 'f'   00-0F  linux/fs.h                                                conflict!
 'f'   00-0F  fs/ocfs2/ocfs2_fs.h                                       conflict!
+'f'   10-11  linux/fs.h                                                conflict! procfs ioctls (PROCFS_IOCTL_MAGIC)
 'f'   13-27  linux/fscrypt.h
 'f'   81-8F  linux/fsverity.h
 'g'   00-0F  linux/usb/gadgetfs.h
-- 
2.56.1.911.g883d8bcb20-goog

