Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796171520;
	b=eMXloJWA59LRszJtlXB/QNSy4C9jFKziJgHb8NwwyE7dbeAebTUo8F9g9YuxGjtNqdQp
	 B22CvMYHgVpdDv9CQf05e7fkJvIeI7BY7C4ccIlsidO8jsUMEeWOvAWumGBPu2xDtg2iZ
	 9lZDwAZ950sDSBa0wSgvvxHEny4Tlm6k/tt0EEQSsWWm5nLw+pXorceaH0iS+QqPmUqJs
	 SwMTJxO/b88ai6vF2dRmJzqCAOniqC5sT1kYBmvFlPik+jRI8w1OLil0PhpTkPpNeripm
	 U24hAi85g736QWk8iqvM9dHxp7b7Rn8VTP09MkPXCnXnhb8dOjj/3LUYxV+FumGjAdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=04RTsxgjiD5XpWjMdMVzSKEo6opvp9lZoSVfWu6jnmQ=;
	b=CfihTyuA9482jhMkhPH+NgPN5eiLkrKa3jzGGSk2R/wWcMlvwQeLSMNepxEKvE+PLNag
	 2spN/Xe0WcWzmdor8i/O+oWE7nvnBkb3JpTOwjjSNTKJHcBwdgVWzaL1fZ+NQtcjvP1Ou
	 lEWeLBv+P7kyiHYihIPBrZbkEMZg7Q5ZiQYvVjPOIdSKUVyydV1iNtcKAX+5Qh/n4Vhjx
	 LjvQWlENxXvrSA5INdNjeqqy4mV6JPXoO7u1TJiJ1TyeO/KEnKyorj3TshCVFdGhEPXQd
	 WtGipkr0bHYJ5b2NxgBeoZ1gA0O+ftPI1Ax8/w3w/reQwJBp94NH9mlJM+xElBPI4eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X0Xx7vno;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094B2606A323
	for <linux-modules@vger.kernel.org>; Wed,  2 Dec 2026 00:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 094B2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X0Xx7vno
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c4cac7a7d3cso1870681966b.3
        for <linux-modules@vger.kernel.org>; Tue, 01 Dec 2026 16:31:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796171518; cv=none;
        d=google.com; s=arc-20260327;
        b=nivv4nH5NOeKSl8WRR86Uji5AGurleI602igN/E9zGM43EYwBEKoLsqnikEAcs4iAC
         yHzyKjxa0s4bByP9LHobCyTOjjSx1SxOCglgVv7vGzCODTBx3rDPgprHOFRO52pXJCLr
         F9kHe7zgr7e09/6s/IOT7WFrej2mh0/ccjaFoQJDq9ir0ZhEn3nEJMdn4cPxsxBWFhcX
         kx0T0KAPxajDN2sPbdg8upEN9qakOIKprii/9oq1VnpsBhT5E11kIvz8dUQf68nGHNa1
         2RKRudC0wfOP9/SbX03WaNnZlJZERyneQ3aJ6eVReecckTVMqvGCsnTZklp8hKWtQpG3
         pI2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=04RTsxgjiD5XpWjMdMVzSKEo6opvp9lZoSVfWu6jnmQ=;
        fh=RwrkiwX2oYUvGO3EjmnxFKztObMGqyQQYTKPfUE+lSA=;
        b=j8/q9yP3i8RqTtKZPy4R2zt7ePVLGR9DAN6jUzChYk/8uQEPOCXa01CvBJzK1yxabv
         PEeTk9Q+hdTPfCLBi4HXaHukFmJ8tAOxTeEP4GptZqodaBkQq4BZPPdEjzVViVz8TuDY
         EE+Uw0EocqVRUaINl0klVQ2dBkHIVy3CzZxzY6I6uOnOmhpwE7Ee2WgXNYJET1S+Qozb
         DVdy8Tl8ezSfP5IMv9fOA3Malm/ntnmeq8R5Cs1jHMtCFKaz4W+D2tF0PFuj+BNzYZ/y
         /sThevfFj43/6+BSPQfK+Y8jJWqbltcO7+rMm7ZZRnyLRbNXDgUAEhr+/VQD1BqwTsSo
         JRcw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796171518; x=1796776318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=04RTsxgjiD5XpWjMdMVzSKEo6opvp9lZoSVfWu6jnmQ=;
        b=X0Xx7vnoDJkcOHB/MEzs7rNRv74lyYYtzwmePs4xVIHV8zbjcXEkxviQCI2fKkhlkD
         V3F9DNG75Zoe3m3DeL/cp/VfNMpuwoiuYXk6lngA7pfJCiFDYGFh16/aeB4RKEW2ZpD8
         kITHZBQHqwfMOiAAflTbrdAKSLAWpQaTYeGFRyrn53kz9FFC/DsgZcOQAsM9pF3POhF+
         6tcktALqeC/MsyyaF6IJhwIuZoRBgI9fcIFRy39Tepqa4V6kBD8Ja72dvYk3wKfz08o/
         wV0vUvj5tAaTwCCXSTSfaSyfmvkbs8ACLGMCf+FDHQG2j1Y3WZCbnDZb/a4t0LrQgMjh
         2Tag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796171518; x=1796776318;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=04RTsxgjiD5XpWjMdMVzSKEo6opvp9lZoSVfWu6jnmQ=;
        b=S4ePAQzqRdfWX9j9QzCPLkTeejQrnvUiX9HghGvSmaq9R3U/8TL0+mjy6KayUyeZum
         BNK98NLd2iyespkVELmfAxcKZ+nkV5YUxg9ykR541ocG65QtGZ1CCpBfCA9mTDk5rg0j
         vhSp0/Baa7n3wGt9ekxQ7vTrym+UGREyMSTsHpbVOQt6p5FGzCPLCWr+K1EsnycCb6Qh
         Nh8G3/oySEAbT5yuZ6k63P4ht8qNlIX0/HbhLoJCTmtRBelRKS8+YGjMk/+NFK3OPPIy
         WaMI2BetG7W5DgmKzUTwVdVVeo2YROACDTKOAUUhVknTHLP29w8cp4eHqqRc8hPZmNi4
         S98Q==
X-Forwarded-Encrypted: i=1; AL+hErHLPF+XPbIrErRXpU5rDWWroo2QAVMCrqTKKcdoAqL70K+GJ7TjQVkQV0fyp4gHSpBhW+nPG6xZbElFPTZ8@vger.kernel.org
X-Gm-Message-State: APuU4Z+Fns/A1Y2GhXKWrzt9VgS5WA7BJj/GgHhbdd73lVPMYglen7sq
	XWl9oE+B4WxfK93e/vsbmM3Gqr3wDDReZjX2EtT8LV/tQiPyoZtZFYWn3nzkotDMkUwFt1/o/tH
	G1WIL5z7zqquvXgfvFb7ydsBHyj2p8rP0ulg7WHXv
X-Gm-Gg: AZFdTZfQqiwk5U4ie6tS+NbgFHyzx+5kjtXaRJ0DiXAYzpIl7LhlJjO6TBH/Wn3AYXy
	b5Dv10cGwJSKypTnb/0V3nk4bADlg+VZts+Je2yohTnPm+jFwK7bJiVf+ILOHRkPo3zB+417jiZ
	2OXcPJ2nMu1nGcvP2RyNdrU4Acy996NB57SmkwDERjIfizLM10Z4uMih5T8cLDveLlMij+CCTjq
	O35L/5yOQMcL9t9nNwhQZoKXVWzCvgP5sDnnaIqhKeyI9PLitoXCGUEaO3sx7S2qDViah9XUzYl
	/Vwxg4Yqt0JXzNKEHTBg48Uq4KxtxDmEin2aV1zN63RezvV+t95ThLTFyLPlKl68+h9GxrH/Db7
	D7dg99vQ5HSeG5WySlAupDLJvWcVSLAFO6Bnz1Nqbirsx6Ux3PMaykFlpb+b74LTSGlS+1+s=
X-Received: by 2002:a17:906:dc91:b0:c40:231:6ea1 with SMTP id
 a640c23a62f3a-c513ac48cd7mr2968169966b.43.1796171517998; Tue, 01 Dec 2026
 16:31:57 -0800 (PST)
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
 <20261202001344.2721429-20-wusamuel@google.com> <sashiko-outbox-244500@kernel.org>
In-Reply-To: <sashiko-outbox-244500@kernel.org>
From: Samuel Wu <wusamuel@google.com>
Date: Tue, 1 Dec 2026 16:31:45 -0800
X-Gm-Features: Aa3M54q6o1KFyBGdor4DpMeglHk1Z9MMrpjSjx8aJxsAQfQnnje9Vrt0MZLCqO4
Message-ID: <CAG2Kctro7fSAdtHwp23iEZ4EyVJMcmyj38g=iP2vgxgBwKobKg@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 08/10] selftests/proc: Add KALLSYMS_QUERY_*
 ioctl tests
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org, linux-modules@vger.kernel.org, 
	Petr Pavlu <petr.pavlu@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 4:25=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> [Severity: Low]
> Could this test use kselftest_harness.h (FIXTURE() / TEST_F() with
> ASSERT_*() and EXPECT_*()) or report results through the kselftest.h
> wrappers (ksft_print_header(), ksft_set_plan(), ksft_test_result_*(),
> and ksft_finished()) instead of running sequential raw assert() checks
> in main() and exiting with a bare return 0?  As written, passing runs
> emit no KTAP header, test plan, or result lines, and failures abort with
> SIGABRT instead of reporting a kselftest failure.

Intentionally used assert() and return 0 to match the existing tests
in tools/testing/selftests/proc/. But not a strong preference, I can
update if others have different thoughts.
