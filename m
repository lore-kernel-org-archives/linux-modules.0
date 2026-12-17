Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477904;
	b=YpK0goEDtkxPITv5e1+4IIiv9nBABjEkhGkWOUpQqexGB0fy7BjJ3E2RQr+GG1RcesPV
	 a6Q0yG+eM0uussLtzcBR97RUmobAa6hi+D25JHwPctqOcSC2+ZeWLPG0QoBvYI0sEIy0r
	 lTvVX3lF4P1oR2DRytFRHnS0ZIUVJZoXjW11fjhJdECSwfpf+gpTzMPjMI7GXG8y/EnuD
	 G87QOyaj0GtCKaT8REBfT2SQ2L3QV03MGi0zvBm0dQY19PH8/RZmAV2Ce13KvIYfC/Lo6
	 B5657yOd2M70jgmAo+XtXC+VwztPViPj3UyTa44Ohi2dadY3HaOhydSqR4ymaA0yrdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477904;
	h=DMARC-Filter:DKIM-Signature:X-QQ-XMRINFO:X-QQ-XMAILINFO:From:To:Cc:
	 Subject:Mime-Version:Content-Type:Content-Transfer-Encoding:Date:
	 X-Priority:Message-ID:X-QQ-MIME:X-Mailer:X-QQ-Mailer:References:
	 In-Reply-To:X-QQ-mid;
	bh=RcP6GhOX66Kqyh4za1P+yZfAHKYuuHZ+Q5JgQJZUHiw=;
	b=vMhkec2RFmcKuJ9VvWj8w2ye8GR2QdYnMYmchkcVMSRDrtRun6ZiFI3baIeGyKjIXNC8
	 5HaoyiLl6IpkRp9DXc6ABlN6zj4LDK6vTwqJ7N8ic9uGx9oQcL8pMLnhpqFGp3VdRk+LA
	 bAlj+YE4X/h/dc3qSwC6YeZVXI2fdZy6Y82cQ/n1nGIThNqU221Rq1fO2krLEJ0oZnxP1
	 fhpyQ0FDpECVt0MjsY0HwIl0f89lUz7rUF9zKIQT531iZgXda6zeqhnvRs2kMunivichD
	 BDNtAhmp+xb6N+SRciV3gTuhyr1qVj1dVVX0VNTqXSF2DVK4cGmLk6GcT+Kdbk6/dRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Imc2ckvT;
	arc=none smtp.remote-ip=203.205.221.233
Received: from out203-205-221-233.mail.qq.com (out203-205-221-233.mail.qq.com [203.205.221.233])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF42D606A320;
	Thu, 17 Dec 2026 03:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF42D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Imc2ckvT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797477890; bh=RcP6GhOX66Kqyh4za1P+yZfAHKYuuHZ+Q5JgQJZUHiw=;
	h=From:To:Cc:Subject:Date:References:In-Reply-To;
	b=Imc2ckvTcV68fqs9iVYvRCLN4Qn/zUeGyRDlwUlvTX6Wb8nkS2h0o9Lt3ior6gwy6
	 d1rfmr1fmVN4MHuzzNvjicWN3NBdkch/eo1iR2p3mzMqbyBqv34E7Hv+XKAPmoLN2v
	 ZLm0TT4VTMXDgJ1FPsFYWtuVqi8zE3S7rU4VbFTc=
X-QQ-XMRINFO: OW8WShJdN8S2Y5iKw6Z8myepVl+s6/kk+g==
X-QQ-XMAILINFO: NnBlO8MsmACrqhPFHKzh1ERDMfpZUPF0r3UBJAugc5YrmiF2eHZf1/rEx3yeTU
	 ZMaSnQurVKyrtIdq4z/6UcQuTlJ9GNHI9RGibOzd52D8YKBIPQTpK/ztbgH1OcLKWYcr/vVAAqQjF
	 z8rNu9jbmOChzXEM3UVJFDyOUL8jnKq/7rm2LudarEuY+arlt4ynO6tBezBwkFXfpFk6JpulqQHF7
	 Oc+8MLiXoXfavbulSXf5RJzPayr33KSou/8JNQ7qMXlTYZA7SqILnvGbhcrElesavh3jvNHUaGnN4
	 Ai3KZDRwTiIWvIxb1risFU/3KRsAToy1hmulYviGtX3mFrx8g07GE/5Aba/NV1FaXVOTVicfVVrrB
	 sk4Vqr2vO4b1pO1PCDlJDjnVYRSZr04Pwn9aCB5hpFbQn1x/OhIEAIPa0wNuMzKwNSOxstwGnbP/B
	 Khp1DdcKG9HoR0O+zC2bawXUrQJ8g1Cu83hA4msTivm3BJa059x42De9D8d0mDCTpmqxWrg/7c7w3
	 +sBdRajA4Nt5Hn7FR6eVQ4KYFhMcyzf7b5oJifhjE+qhVDNvmoRwPXP8Hoe6b1Sji8i+FBiLdy7F0
	 xQ4CtYrCIdKCVZdDVGvbdMAHAExm6pLpg8UUbfxtlfhwlS/ltbUGxqcXhR6SFsUzdQP4Fht+BxshF
	 5GfJqZ4coNTdj2XF4iwfj4ZUFwcRAg19dXU1Zv2E//kTr0wcRFGZZkYThy8yMKpVU04m519zZ3vgA
	 bZUtRK3eNhjDhqSEOCg74SXrDlu2qpun5nf6nynnpjB5r1DpqmCpWxp9djIsV95pX5Jgl6Cpc/XJV
	 bvKtVTJzG0kTYcV6MORqtvqbxyJ99KLPbB1Sz9KY8tN9dBNsCZpeb9Nhf/tBv6lqs+mLHSkxEz6/N
	 9pRhDo8hWpf87gERNGJxIxx2fMsDFHmeLu0EMOglLic9yRveIVyPWn6AwcMUzCOPFGKbdplvfqx1M
	 tGNgZ5DHYuDVvj+e9IGRMuSGnC7vhMXIDHHnN7Iqopn/LNAy9MS9752vBzKq3ATfTuVYVPMyQJuml
	 r/Elakswxyj3CslwXqo49fKXePuz1X+ry+lf/2XHPaM8NA+zVbbGiPFf91H7l0gGs1l1SnbmbE4hq
	 lTx9tYUu6IF9AgMLuIv4bp8RgD+bzWiGljoRLs+lnJYnJQQ2HIv7SPtx2T4w07VCTh0=
From: "=?utf-8?B?Q2hhbyBIdWFuZw==?=" <958028483@qq.com>
To: "=?utf-8?B?UGV0ciBQYXZsdQ==?=" <petr.pavlu@suse.com>, "=?utf-8?B?ZGEuZ29tZXo=?=" <da.gomez@kernel.org>, "=?utf-8?B?SmluY2hhbyBXYW5n?=" <wangjinchao600@gmail.com>
Cc: "=?utf-8?B?bWNncm9m?=" <mcgrof@kernel.org>, "=?utf-8?B?c2FtaXRvbHZhbmVu?=" <samitolvanen@google.com>, "=?utf-8?B?YXRvbWxpbg==?=" <atomlin@atomlin.com>, "=?utf-8?B?YnJhZGxleS5tb3JnYW4=?=" <bradley.morgan@linux.dev>, "=?utf-8?B?bGludXgtbW9kdWxlcw==?=" <linux-modules@vger.kernel.org>, "=?utf-8?B?bGludXgta2VybmVs?=" <linux-kernel@vger.kernel.org>, "=?utf-8?B?aHVhbmdjaGFv?=" <huangchao@kylinos.cn>
Subject: Re: [PATCH v3 2/2] module: report why forced module loading is rejected
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
Date: Thu, 17 Dec 2026 11:24:48 +0800
X-Priority: 3
Message-ID: <tencent_82C4284872418219AC708B757B42C6CFDA09@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
References: <sashiko-outbox-260323@kernel.org>
 <20261210130854.848816-1-958028483@qq.com>
 <tencent_01B44153E8E79606175985160FF7608C2F0A@qq.com>
	<1f37dba1-c120-4ace-b092-731c4c4fb35f@suse.com>
In-Reply-To: <1f37dba1-c120-4ace-b092-731c4c4fb35f@suse.com>
X-QQ-mid: xmsezb41-0t1797477888t8ev2w0xw

T24gV2VkLCBEZWMgMTYsIDIwMjYgYXQgNDoxMiBQTSArMDEwMCwgUGV0ciBQYXZsdSB3cm90
ZToKPiBBIGZpeCBmb3IgdGhpcyBpc3N1ZSB3YXMgcG9zdGVkIHNvbWUgdGltZSBhZ28gYnkg
SmluY2hhbyBbMV0gYnV0IERhbmllbAo+IGhhZCBjb25jZXJucyBhYm91dCBob3cgdGhlIGVy
cm9yIHdhcyByZXBvcnRlZCBhbmQgdGhlIHNlcmllcyB3YXMgbmV2ZXIKPiBwaWNrZWQgdXAu
IEkgdGhpbmsgYWRkaW5nIHRoaXMgZXJyb3Igc3RpbGwgbWFrZXMgc2Vuc2UgYW5kIHdlIHNo
b3VsZAo+IG1lcmdlIHRoZSBlYXJsaWVyIHNlcmllcywgd2hpY2ggYWxzbyBpbmNsdWRlZCBh
ZGRpdGlvbmFsIGltcHJvdmVtZW50cy4KPgo+IFsxXSBodHRwczovL2xvcmUua2VybmVsLm9y
Zy9saW51eC1tb2R1bGVzLzIwMjUwODI5MDg0OTI3LjE1NjY3Ni0xLXdhbmdqaW5jaGFvNjAw
QGdtYWlsLmNvbS8KClRoYW5rIHlvdSBmb3IgcmV2aWV3aW5nIHBhdGNoIDEgYW5kIGZvciBw
b2ludGluZyBtZSB0byBKaW5jaGFvJ3Mgc2VyaWVzLgoKSSByZXZpZXdlZCB0aGUgZWFybGll
ciBzZXJpZXMuIEl0cyBkaWFnbm9zdGljIHBhdGNoIHJlYWRzIG1vZC0+bmFtZSBiZWZvcmUK
dGhlIG1vZHVsZSdzIHN0cnVjdCBsYXlvdXQgaGFzIGJlZW4gdmFsaWRhdGVkLiBQYXRjaCAx
IGluIG15IHNlcmllcyBwYXNzZXMKbG9hZF9pbmZvIHNvIHRoZSBoZWxwZXIgY2FuIHVzZSBp
bmZvLT5uYW1lIHNhZmVseS4KCkhvdyB3b3VsZCB5b3UgcHJlZmVyIG1lIHRvIGhhbmRsZSB0
aGUgcGF0Y2hlcz8gU2hvdWxkIEkgYWRhcHQgdGhlIGVhcmxpZXIKc2VyaWVzIGFuZCBpbmNs
dWRlIGl0cyBvdGhlciBjaGFuZ2VzLCBvciBjb250aW51ZSB3aXRoIHRoaXMgZm9jdXNlZCBz
ZXJpZXMKYW5kIGl0cyBsb2FkX2luZm8gcHJlcmVxdWlzaXRlPyBJIHdvdWxkIGFsc28gYXBw
cmVjaWF0ZSB5b3VyIGFuZCBEYW5pZWwncwpndWlkYW5jZSBvbiB3aGV0aGVyIHRoaXMgZGlh
Z25vc3RpYyBzaG91bGQgYmUgbG9nZ2VkIGluIHRoZSBrZXJuZWwgYW5kLCBpZgpzbywgYXQg
d2hhdCBsZXZlbC4KClRoYW5rcywKQ2hhbwo=

