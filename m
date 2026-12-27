Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798335004;
	b=ozFlCt+R4v3ArEfTOXZWIt1Wnc8cBHs+JKMI3VSnRUHLGhFezhM9lczAXCtwPWT9aIcd
	 nvnx+dsSl8RDZLolL+4HJ1cr9+EvUNzU4b+B/KxHNiUR++YUB86J7FbsznJtkDyI+V58B
	 +vmoZG+oiSXD1AvKIRxLhX5ljFH9dQpF2S3KEy8hAL3jmlX0lk/AyRA4Bn6p1NyOIU5tr
	 fl+9cl59beqFzGirht0hTnRMe7r5J5LE/gk3slOPvj5gfUh7BZrqNIRxSe5X5Ecz0voN5
	 MZEMaLLYRBo8H96cUrMuELF4r/mGc0x/phugFKquUIYZsy0i7Vp9RNtXI7v6rjAUxkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798335004;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QY3YmJB29T9iDMw507UFhBoINYo3UtX9hOmUeIjpr+A=;
	b=FoObFAi4HXHZQTmRhFHWqiMFj7jhe0L9skyEcd9CiO/rhSxIN+mQhuO2IM5BUplTMEIZ
	 A0ThO14e64iQ7BieACAlDO+FvvpTc8yRIl3On95mSGE0mRPNIVzk/Kzg1HJAcoXi4z8bk
	 0oFnLTE4eE8bMkLEayL6d9BCZV+qZyvIzgDnvs07gXzRUOUgriaBcOBc//y7SD2UNmW8L
	 lQgmK1NQcXCt+30bfTqatW8KTLimwhCp2yrJir/V4hVZCSn1ccoW5uWP2OdsOQj6x/2yQ
	 36JEKFvxO567a4njj84f6V/a68FaBLOc9HIXWG4iM4LZJUtrsJODkfvUS3sjO3Ld75A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgNQPFUu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEBD1606A31A;
	Sun, 27 Dec 2026 01:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgNQPFUu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FCB11F000D9;
	Sun, 27 Dec 2026 01:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798335004;
	bh=QY3YmJB29T9iDMw507UFhBoINYo3UtX9hOmUeIjpr+A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XgNQPFUujPU2kkuiRe3+fkJtw5E5c2117vCg6L0skaM+45yCesCK+2AP59s7k2GKd
	 0eIUwbQKzS8ULLz5rmM2upUXebrG0ihyi7AlD2+WDflksPul9Y+kHh6ESEW2gUuV7N
	 VcngV+IhprEe/2Anasg7+WwmBedCcy9rswMVicB9pg2uEYsG29pWDUYpJlhisy+VKO
	 6Awcued1orSGNNJpKsrNfaPqxcbLq8Zd5zoZS5+GAOqKNxE3REAehmO+1RW/ANxkpQ
	 hiQr8kN24T91MFrNaOaeW6YWjVpL2kIAkEehP1iJNv7RsYUHMAYnRhChngOUe0Uv90
	 T0S1PnjUaLkvQ==
From: Sasha Levin <sashal@kernel.org>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>
Cc: Aaron Tomlin <atomlin@atomlin.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Rusty Russell <rusty@rustcorp.com.au>,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] module: do not BUG on an address lookup that races with the end of init
Date: Sat, 26 Dec 2026 20:30:01 -0500
Message-ID: <20261227013002.3255897-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227010903.3143006-1-sashal@kernel.org>
References: <20261227010903.3143006-1-sashal@kernel.org>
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

On Sat, Dec 26, 2026 at 08:09:03PM -0500, Sasha Levin wrote:
> The BUG has not been seen without a kprobe that holds the lookup.

Just after sending this I saw that the BUG also triggers without a kprobe, on
an unpatched kernel with KCSAN enabled, when one CPU loads and unloads a module
while another calls sprint_symbol() on its init address.

-- 
Thanks,
Sasha
