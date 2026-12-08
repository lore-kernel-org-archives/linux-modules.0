Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765833;
	b=1muhE8WpZdOdRYJEGBupf5td/jJZDMPAI2RGxxXLLoiIHxMdE63V2pT8wEu86UoBD1CW
	 LadtUkkjW/8DFoUfywE5mLZZsepZDXTZfQTDMdauqDIr0/WfeiJqe5yQLBcNG7I4bIolH
	 8WSsoAW9Hun9YN/uSGfylCw3vDzruo1fX+wFFJJ+XzfUHk7S5/zXuoVKI3+fpgNUkh5zD
	 ke8NIdu1jr5K+jtDFpm7RtnD/SBst/HbO0YYckQh23yHjMevaPUzPkGJt8HhLAGv1BeUG
	 413bgB0CBYpyAW7ta6i+1FTdR6KaINO4JSK32C5IDlU97ID17eYEXKjLyTcLg0pj5yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
	b=NGDQ7MshjfUGsAnzULxaLkbHEfSnuewqjnLMF17dKFd9ZY8Oc0R1on83vtyF02zozn8G
	 3KNTgeCe8pSimy/iq1cgkKl5+79SjRCw8rZJR06rwYxdgvLsCbXaBa5yJ/iW+qDemdSvc
	 UK/ds8n57a4rK71oP4UXEItGRcvCjZ3dYFRQaoMH8pLGoVooDHOMhIF2LiPuwQ7wWPREb
	 DXD5vbc4eXNPu5jzgp8CaHtHvexWMuPkL85fJak7ZGCqTgz221QOEbua3mzfIiI5+ExUw
	 JnIr7XUfEgkMJcZfXpP86lnGCnsN4xHYxQ6JZi6+32f+DCzPbPJ4D7MMDdbpboKg/xA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="IyPLt/Xk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13EBB606A333
	for <linux-modules@vger.kernel.org>; Tue,  8 Dec 2026 21:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13EBB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=IyPLt/Xk
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso2044045ad.0
        for <linux-modules@vger.kernel.org>; Tue, 08 Dec 2026 13:37:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796765832; cv=none;
        d=google.com; s=arc-20260327;
        b=Pn+3nwu+1Xx1Scbfw4JLd3w0lPEkTEBnWaqwvAtOU9C/4qlq0z+x+lbBYD0YR8CmMc
         tL6msLl/GnkWOe6IYa7M67ejkwCzF1gyBihe9u+WBiP1f4yZBU5a4z0cIdlBwJcI0F/J
         +xz/vhFLlJj37T1RjsiCvGWbONf53KWzw0IWwzfpj+aXcNb38AmvGfCVliivyj7H3xXo
         POhou2MFNX5Jg7efijWHaimicjcyFfVYktmU3fGd7dq1IMpG9Gb6rqWIRGj3DzSNBNZW
         OmwFHuEgUPDpk14lrDr2faLSKzhDDZRnn3Q97WSfhQpuJErbUhGLEEJ++gc36lAJwxVr
         qS2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        fh=+1keTaLwlpNJWS6EIyzCWaUGIJAXFksLKMG1ecFAPFE=;
        b=PUsvJp/gSwQ27w6vbpZtHT6zObYi2Yg/dZrgwEBP7+MHcyzqtQ5jLDcSDUTpHJX/tv
         RgZ8KUVK7USv5pcogbsL9qrZTFv7SQ1uo05ZI/oB0DH/TD8bN1RvAuh2Jx4OUX0xzVSA
         b8Sy5MN8HBaeVZWaCe6OwCIPJMZ0N985jPtnbd1BlAVs3igLIHOJ4xFacK7TK1zu76qi
         w8/fOvnd6ASqrJhHvpZ+cRkspO2+2lAKFgTZPiDE/pE9MIuvyplq2e1LIgeF2U12UtTZ
         kCTpgXmK36btNc+fp08LwLq9WhNMNt+cse3yoETxlwSxXRpbF8mZXQXzM4byNAM7/XKF
         jt4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796765832; x=1797370632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        b=IyPLt/XkbFncc3z5CqaiXhMaoLvcXYfSaeJ+5FwLNgP1bHOMA/hSndNmNax9RYzl/t
         IvTf1x37vV5tnpfTuCHKzY7AilyS+4ymUp4pTiLmGFFOWNIzNGX8ENnio6p9f6OInsKi
         jdHGc5OJ6ShJe1+vQhB5DdQ9hiLtuKc6Ui7KEKcPMh8k4slVeNrzvobKkPr0ix9B9Y/y
         mUlyMXnnAmoe6qFrxon7a5Av4j1bCBIbNZw+5DTMbIdrDtvFeWyM3WVsxwWRJ7b2TgAX
         YvtEqkcyxhLPZtklb/TzFkYR4KJ9FZjxHk7OFFCj15dj0LsR5RARK8oOiO2OudynQADO
         BtJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765832; x=1797370632;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        b=hdQgr/X3YmjOvelbNjCHC3KcBWpV4yfTLYRlIy32HkUWkLvOOHksNQSh+6w6MIZEdB
         IdEhNT52m68ApEiAxluqEEThvOSPqJJgZerU4cWMsUMU01V69qSVXLHW9XigjNL76BLf
         c5nFi9M9L6LOP//yJGrH4FyoC+PzEoUNKpcZqdwIoN3t6gUni13viFSKI2vN4GW1EikE
         AaJhUYggzr/gs4Z2+nWykzEq22+32jMDCLx94WBay75HsJlOjwycPfEHOGrLywSGtp2d
         usIpqPNj4+oAaQD4le/40LoE8kwYLYeVSFgYWbqVP96NJccxYAaeMl11tmeWxN0Rgaqy
         6HQA==
X-Forwarded-Encrypted: i=1; AL+hErFTxk2dHvUDNUpn4r+ojwFfQR4WjschWTqUEXyupMUd1150Ed83vWIdtYSLu9x8+pCr6Xx3BKNTaQbmwGbl@vger.kernel.org
X-Gm-Message-State: AB4q+uFfDcfzPqg02Prz09QJUZIIaUewSbec0tcziyEh3Y5XC+64gAUm
	WaOJgXL0CbGVXgDkRtC+0NpncpdtIa28YDrwDHJLUujFs+Gt5WYbYnToBai1JkaT0pluYSTu0vv
	9/q3BHGgzQmYJ03GxAtThqH8lMdmKPlIj6c5c5C9/
X-Gm-Gg: AZFdTZffuslbqDKNzcTSCB8j7qwvcJIVkFQrME863b93tgFs1MUh5jjQcwGUsBLwFSW
	B3fv1C2tbzBWVZcmo4iSEW+5IeG9dWVmDEKj5RIU9pfcqJVtEJ8A/5Waaoa9lclArp5qJLFmrIr
	GDHuA+fn7GzyL0NAtoWJMoEWtkGlze5aC34yGjoLU4bMz19Wcxd3DQCyuyybpE//onT7TjU8Zck
	eglZ7LHwFfP1E479QlcUZ/rnVIq5T8xV6x8u58RQBgtXoVmwYUIZDey+s5CodQcrWqA4MtgcOkq
	j90y6zz4wZLOMezzyX14bt3/9FTLfggULaTPgDRtpoXZYUfD7HrNm4+yAVsjhqyYzso6vyE8uzj
	kpxEqv+DXWCcTMpBAHw0Rbq8zX0OhC6Qh9GvHNNMME/jLOfs1dS445GP+FxOQetII/e3e
X-Received: by 2002:a17:902:f291:b0:2f3:ff8d:10fa with SMTP id
 d9443c01a7336-2f42c58b877mr3098845ad.36.1796765832386; Tue, 08 Dec 2026
 13:37:12 -0800 (PST)
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com> <20261207145329.405000-9-roberto.sassu@huaweicloud.com>
In-Reply-To: <20261207145329.405000-9-roberto.sassu@huaweicloud.com>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 8 Dec 2026 16:37:00 -0500
X-Gm-Features: Aa3M54oQWLI2kT0fA5VcihjQJeV0x059coQjZHZFc4LAXIQBXjbZ8lO2rGtbJwo
Message-ID: <CAHC9VhQYLnBMFKHxnc29sOuMXbujCHX=v4UXx3nF0nB9iiT3Yw@mail.gmail.com>
Subject: Re: [PATCH v7 11/20] digest_cache: Populate the digest cache from a
 digest list
To: Roberto Sassu <roberto.sassu@huaweicloud.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, mcgrof@kernel.org, 
	petr.pavlu@suse.com, da.gomez@kernel.org, samitolvanen@google.com, 
	atomlin@atomlin.com, akpm@linux-foundation.org, wufan@kernel.org, 
	jmorris@namei.org, serge@hallyn.com, stephen.smalley.work@gmail.com, 
	omosnacek@gmail.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, 
	selinux@vger.kernel.org, linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, 
	zohar@linux.ibm.com, dmitry.kasatkin@gmail.com, eric.snowberg@oracle.com, 
	linux-integrity@vger.kernel.org, pbrobinson@gmail.com, zbyszek@in.waw.pl, 
	hch@lst.de, mjg59@srcf.ucam.org, pmatilai@redhat.com, jannh@google.com, 
	dhowells@redhat.com, jikos@kernel.org, mkoutny@suse.com, petr.vorel@gmail.com, 
	lennart@poettering.net, kgold@linux.ibm.com, linux@weissschuh.net, 
	Roberto Sassu <roberto.sassu@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:01=E2=80=AFAM Roberto Sassu
<roberto.sassu@huaweicloud.com> wrote:
> From: Roberto Sassu <roberto.sassu@huawei.com>
>
> Introduce digest_cache_populate() to populate the digest cache from a
> digest list. Call it from digest_cache_init() if the inode is a regular
> file.
>
> It opens the file, adds a file/digest_cache pair to the digest_cache_file=
s
> xarray, so that digest_cache_from_file() can retrieve the digest cache fr=
om
> the file, and schedules a work to read the content (with new file type
> READING_DIGEST_LIST, so that it can be mapped to a new hook in IMA; for n=
ow
> handle it in SELinux and IPE). Scheduling a work solves the problem of
> kernel_read_file() returning -EINTR.
>
> Once the work is done, this function removes the file/digest cache pair
> from the xarray, calls digest_cache_strip_modsig() to strip a module-styl=
e
> appended signature, if present, and finally calls
> digest_cache_parse_digest_list() to parse the data.
>
> digest_cache_strip_modsig() does not verify the signature, it just preven=
ts
> parsing from failing due to the unexpected data. Data verification alread=
y
> occurred during the kernel_read_file() call.
>
> The -ENOMEM, -ETXTBSY, -EBUSY, -EAGAIN, -EINTR and -ENOKEY errors are
> considered transient and cause the INVALID_CLEAR flag to be set in the
> digest cache, so that dig_owner is replaced at the next
> digest_cache_create() call. The remaining errors are considered permanent
> and cause INVALID_KEEP to be set, so that dig_owner is kept in the inode
> mark and the population is not retried.
>
> Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
> ---
>  fs/digest_cache/Makefile         |   2 +-
>  fs/digest_cache/internal.h       |  26 ++++++
>  fs/digest_cache/main.c           |  37 +++++++++
>  fs/digest_cache/modsig.c         |  67 ++++++++++++++++
>  fs/digest_cache/populate.c       | 131 +++++++++++++++++++++++++++++++
>  include/linux/kernel_read_file.h |   1 +
>  security/ipe/hooks.c             |   4 +
>  security/selinux/hooks.c         |   4 +-
>  8 files changed, 269 insertions(+), 3 deletions(-)
>  create mode 100644 fs/digest_cache/modsig.c
>  create mode 100644 fs/digest_cache/populate.c

...

> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 3f4a6ddee322..f294a47586e9 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -4528,7 +4528,7 @@ static int selinux_kernel_read_file(struct file *fi=
le,
>  {
>         int rc =3D 0;
>
> -       BUILD_BUG_ON_MSG(READING_MAX_ID > 8,
> +       BUILD_BUG_ON_MSG(READING_MAX_ID > 9,
>                          "New kernel_read_file_id introduced; update SELi=
nux!");
>
>         switch (id) {
> @@ -4565,7 +4565,7 @@ static int selinux_kernel_load_data(enum kernel_loa=
d_data_id id, bool contents)
>  {
>         int rc =3D 0;
>
> -       BUILD_BUG_ON_MSG(LOADING_MAX_ID > 8,
> +       BUILD_BUG_ON_MSG(LOADING_MAX_ID > 9,
>                          "New kernel_load_data_id introduced; update SELi=
nux!");
>
>         switch (id) {

Instead of just bumping the BUILD_BUG_ON_MSG() test, we should add a
READING_DIGEST_LIST case to both selinux_kernel_read_file() and
selinux_kernel_load_data().  In both cases the code would be just
three lines, looking something like this:

  case READING_DIGEST_LIST:
    rc =3D selinux_kernel_load_file_file(file, SYSTEM__DIGEST_LIST);
    break;

... you would also need to add the "digest_list" permission to the
system object class, but that's a one-liner in
security/selinux/include/classmap.h:

  { "system",
    { "ipc_info", ..., "digest_list", NULL } },

--=20
paul-moore.com
