Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259295;
	b=0uU2LNSBhm9VZyPzNejLnsjHO7ffb9MANyFcEVBYDAPBZD6Ewp09kvlicryzCV+jRve2
	 PveoUGppkpJcowztqCIOoYa+vYOUHyHfeQROGRqiGW8I0KctIFUBqWS3nGbSNjY2rkdrX
	 Hfvw8y94Zizcpu8CkXf4EJ9XWfawRptA/5yAyTmDOv8DkEt1/Q8I0tddqzT7ldPDuGyhh
	 Ka6nkTDJfynVw3pAK1cJSR3Vn0VqKHm6d8oA4DRYL1vzI3JKNLyG4wp1yBRoHk7iTxVtx
	 02ZtYrlstSnbhgdNToSMuEJQv7Kk1b3UXJtDoeFGcEqtcluGh33akle2RBZJ0XJs76g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259295;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6yS98rTcwq9441lycVKhtBx2fbzel4YsV/psYF6Sz+w=;
	b=lSgd0agpUD1fTzs13qwc60IaalPpAzI08S87aS7xKyqapQiRQS3l+wBwv4jZ9wFAQ6p8
	 cvWt/iCgjV7QuP1gltNKxMro3/Zk72Yr+O5/9LRhFvnibx2UeQlZEPRnmMek+Tuly+I8l
	 DMV3hNkJWM+YwSJ1OkqFs0Ki2NphTBNlPwIJxRAxqQZqUy2MsYP9tb/arcAcnSVUJftWh
	 a6tiRLlftS3Gn2a4juMs5n2/A3QquTrDqkVb8wW3hiZQFRhN81OSahQUK2GBGJuI1HDRR
	 yfitxwjhu9m4f5TyLe7uhiXD/hTN8cEO9v5qqjMJux+jTgnixRIUqyydB5IQDJg58gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTLaDpAF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 944F9606A31D;
	Mon, 14 Dec 2026 14:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTLaDpAF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22D661F0156C;
	Mon, 14 Dec 2026 14:41:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259295;
	bh=6yS98rTcwq9441lycVKhtBx2fbzel4YsV/psYF6Sz+w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BTLaDpAF0Tl16OexVp8CeAnXJmnMs1rBxgaPKiVTKdw14hYSPfBpXEwzhRHhEHz8X
	 +HBZORUwJwl8uuLb6ckZTNFsWNzUtqo7tqcjN06q2JAUldg4zx34iv/OENlHHn4l44
	 FCk0KFUiQaZ9+zGZroHujsBfJve27jAq/+tZJ/g2YdZbbZyYg4DP4Y844PL0FJ+aqo
	 mxPt8nn/aSgSuebpR1ebSx5zQzickKA0kIqn89dPn9+oB0iLq1fv6NnqxPKpxsMZN6
	 0JxrsVEjp1yIDdS9gMh4zFJon+aRuFF/VkrB+2JxwOIy7p39XdoLcHibP2Z441GzyR
	 +WQH53TYK2O1w==
Date: Mon, 14 Dec 2026 14:41:25 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, linux-m68k@lists.linux-m68k.org, linux-modules@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, Linus Torvalds <torvalds@linux-foundation.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, 
	Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, 
	Nicolas Schier <n.schier@fritz.com>, Kees Cook <kees@kernel.org>
Subject: Re: [PATCH v7 4/7] modpost: emit module descriptors as assembly
Message-ID: <ayAACkK4wo5Pjaki@gremlin>
References: <20261204-build-speedup-v7-0-19a89034d8d1@kernel.org>
 <20261204-build-speedup-v7-4-19a89034d8d1@kernel.org>
 <73b0ca54-4c85-4c16-99aa-36131d8c880e@app.fastmail.com>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <73b0ca54-4c85-4c16-99aa-36131d8c880e@app.fastmail.com>

On Sun, Dec 06, 2026 at 07:46:28PM +0100, Geert Uytterhoeven wrote:
> Acked-by: Geert Uytterhoeven <geert@linux-m68k.org> # m68k

Thanks :)

--
Cheers, Lorenzo
