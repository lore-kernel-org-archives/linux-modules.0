Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416119;
	b=zxFfm3Sc0EViz5UHplu98MyBhdC20/qBm0Dm5e7PUnx7JtM0r8y+PN6urlmoWn0ZcHET
	 ZPhI3f/R+FpHJkxbFna9i1QjerODGTycdUtvs2YvymRSQAABwN6lvtPiDwnUY4D/7wLH6
	 Tmdlgsuvsg9Cndijn1hxT/V/VRgxzKxfu+sXaiX+blIMFO+Lz1eTHvp54eO6XR8VefHsR
	 a7x9aJqneqSp8Yod7qLS8upkhLHoIEr09si/KYPBv6gTjABSt0d7CVuuf1d3BNwFxAJKT
	 fPElMY26Dtg7Ifc7cz7/8LqTnhEoxMVgF2KwHm6GPJrzmF0oVK/W4Aod+NiGugq6NuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416119;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Xbx0lkyEH1jdcxoxNWiUBHwzx5Nfc6UsYeAtIegNYWU=;
	b=z8tfJuT5G/Ou+ysMAW+uCIcHAyakVl//1bDmHGgJAsfBjc8oPCZ1VrFaltj9l5vjOfQ0
	 DVVGmAhOBHSJj5L/qdD3CgH8R8e9GSsD7JTXSCd8I0qVo/UydDlMZUjsmsTIwPDwQwNxK
	 /iOUGBJ/UspVP3vp/njPTJgqJdg9cLIn6XjKQwyeGyPc7RjgWeuo8axBgMJDwmcl3AduX
	 gcdDcJsILVQSRZ9E6YeaXK2sBPwOlJ+av69FvCVHPcKg69G+ZBxTQKlYfz9JqUfawv4IW
	 BaW8kT3Jg6Ai4BPQe3RiVQx6zoovYe59Q8MIDgAxxDTJ9YQbCiVIWcsGHmDiOkbgoPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQCLCeho;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7436C606A32F;
	Fri,  4 Dec 2026 20:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQCLCeho
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 329011F00936;
	Fri,  4 Dec 2026 20:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796416119;
	bh=Xbx0lkyEH1jdcxoxNWiUBHwzx5Nfc6UsYeAtIegNYWU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mQCLCehooexuRmxSlg1SMbRwkBEWJqUc0VoSvlQWyUfJ8rgedEMvmNhOsKVK0FgYR
	 McDlmRVNfd9CX4UdVvb6RkvmTfoFhAsZeH2H7q4mLPsZPqFd9CGTTVQfMRnCxmdmlA
	 GGYrabszBJ2mg9fbqihLXqqjZ88CObvMcIHikQvlNqB5nSMO+8jRA9BB0pazZrBPKa
	 4kKFtIurwbeF12gK7ZUz0RErhLmqUctS3DR38SAPZsZ0kDvtRAZNshY0wQ4g70X5EU
	 Zs6lQ29D6sLFi/y5adTVUyAff6t/Um07+jVtM6BpOSo3KxNRCGOWvf/DO0bmfDl43V
	 19kyRJuN/IbNA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Fri, 04 Dec 2026 20:27:37 +0000
Subject: [PATCH v7 6/7] rust: make exports.o depend on the headers
 generated for it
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
Message-Id: <20261204-build-speedup-v7-6-19a89034d8d1@kernel.org>
References: <20261204-build-speedup-v7-0-19a89034d8d1@kernel.org>
In-Reply-To: <20261204-build-speedup-v7-0-19a89034d8d1@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>, 
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Geert Uytterhoeven <geert@linux-m68k.org>, 
 Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
 Aaron Tomlin <atomlin@atomlin.com>, Josh Poimboeuf <jpoimboe@kernel.org>, 
 Peter Zijlstra <peterz@infradead.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Nicolas Schier <n.schier@fritz.com>, Kees Cook <kees@kernel.org>
Cc: ljs@kernel.org, linux-kbuild@vger.kernel.org, 
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
 linux-m68k@lists.linux-m68k.org, linux-modules@vger.kernel.org, 
 rust-for-linux@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1360; i=ljs@kernel.org;
 h=from:subject:message-id; bh=19Xc0y+KWUOL2pPe/Y3BojjXrN9DHW/cJgclSTiky2k=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLKFlWytr2jP0ln79U3TsdOhEVKbZjp6n7MVU46UUF70s
 W9haWtTRykLgxgXg6yYIsvzL+L7g0TC5nVe8HeDmcPKBDKEgYtTACZSGcbIcKQvesLVTVz7mS1F
 18wIsXLizvd9M/fviUIvqSz1RI0ZKxj+md+q71rSaCgXaB8wce6K6mN/X6jKSi9WKObVklM7ZXG
 THQA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

rust/exports.c includes the exports_*_generated.h listing the symbols of
the core, bindings, kernel and helpers objects, but this is not expressed
in its Makefile.

This worked previously because the headers are always-y targets, and make
prepare built all of the rust crates first, which is an implicit
dependency.

Fix this as it is a dependency of the subsequent commit.

Reviewed-by: Nicolas Schier <n.schier@fritz.com>
Reviewed-by: Gary Guo <gary@garyguo.net>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 rust/Makefile | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/rust/Makefile b/rust/Makefile
index 0ac9ab28cc2b..cee016cd8d32 100644
--- a/rust/Makefile
+++ b/rust/Makefile
@@ -728,6 +728,11 @@ endef
 $(obj)/helpers/helpers.o: $(src)/helpers/helpers.c $(recordmcount_source) FORCE
 	+$(call if_changed_rule,rust_cc_library)
 
+# The exported symbol lists are generated from the crates' objects.
+$(obj)/exports.o: $(obj)/exports_core_generated.h \
+    $(obj)/exports_bindings_generated.h $(obj)/exports_kernel_generated.h \
+    $(if $(CONFIG_RUST_INLINE_HELPERS),,$(obj)/exports_helpers_generated.h)
+
 # Disable symbol versioning for exports.o to avoid conflicts with the actual
 # symbol versions generated from Rust objects.
 $(obj)/exports.o: private skip_gendwarfksyms = 1

-- 
2.56.1

