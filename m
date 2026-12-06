Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582824;
	b=zfO02EgqugHKQP1SqTQVWMJrp7SM6pWPgYuGEPBBoKciOiXck2pm7wOuygZKSUTFNJgC
	 2S66V1oahy8eEblk/va0Xbl8GOqMg2yi3JgHd+V6xDmq6aQY7s7p9aJI8D5g1LtnM7336
	 tfDjr/Nz6GpZ6x/P7eV7zAudr/NIXj/urIZSMFIJNJkejIWQnM1I9qJ97rX9EvWwvhxIl
	 /iPAgElvUF76v957RORAj36qw6KZ1aLW9Ee99md/IodVzLQw/LyY3D6+A+omfi0uTrbly
	 gIea2YM1/rmvql16TPrFzK7FFDh1kQEuxQiOMfoR+o6nQlRsUd+2uq2G2o3OkzwD9sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582824;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=xF11l5QxEH/UiMM7sVgD0mF4lM/Zf4UNDwYO0eWYFY4=;
	b=DFdGkpJIGKz1WAmC8MVuoEujPve0FAXDFO4NAGxHjtllDfRXNX6F/5jhIt1pawq0nUuS
	 3EPOPDqYf+eCIHR4QXcoLSyZ1EBWXgQDYvC4KbcxxvCMLNPjlxRufU69FBOhBbGjeb4wX
	 y4r1Gl9zRybz1ujT3ZXV4EYfuX0RVWSoUYea0PH3MhcTGOxE8d4MSOXIZ+ZO7dLamv2UM
	 isG43Q2niqGJ1rZyTcQYIjvEOWLtEHgVg1X2H38cInWgczulbQpZKUqd2GnNkmpkSfmjU
	 qBoZ6zndmy+KlEzArTiB0Bv5kJLFzERCEkRpLjhauSuSesZ+cw4B3+HRcx1FpxJil9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=C0dcLjKb;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81130606A322;
	Sun,  6 Dec 2026 18:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81130606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=C0dcLjKb
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id A54B9138011A;
	Sun,  6 Dec 2026 13:46:59 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Sun, 06 Dec 2026 13:47:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796582819; x=
	1796586419; bh=xF11l5QxEH/UiMM7sVgD0mF4lM/Zf4UNDwYO0eWYFY4=; b=C
	0dcLjKbH2ZJlZUD4Jk3BZjBK/mveJ8FVah5yN2GCSe1MRy3UvCdjCiRWTOqvlGZ7
	ZMj3Qm57ry5fcUA0QwscFe/yfmjYh1wAgUeUMj5+HrmBxO8C43EtI/KoPII/afJn
	x6YrnoJfzJk1TPDHwgbn4lbIzXDaZTHtssB+tSsI8xwn/3vAUdJEjAijyPHXOMW2
	wlQlLw9LbZTHpOK+Ebrt0+Vs1dh4/t/dOaAv16bp84tNsJhdWdIeaEa/I8MCtnpA
	At6jluyvHRw+WqC8MM/XznxWAWy3CJIjzsLKB9WkbZwYgYJ8Ds+R7E4+Jgk9LhVo
	8aKTHWzmiIC04S8QCKUxg==
X-ME-Sender: <xms:ma0Va6XEpcOzC2EA24x8HYxsexaYZJpVzpZr5o1K9OkrGJFRucLxoQ>
    <xme:ma0VaxbM63XDGnVY3k5Dgc7XcY6Tp1WDGsEwiFLl2l20W3y_KUfOTaajSHcysomxY
    2E41IY-LeamP8_Q2C8KcBnrY0uKoawg8x5JklQPlvq3ToY04pi4lTU>
X-ME-Proxy-Cause: dmFkZTE3fc9FeaBcZDDTTlaT9azre001/OaCAyFXrP3310EOQcCkt2XdLBdqwK/uob9LTj
    cM6MDMBOJjs+tVdIQeL2MDrS1fwuyzP0kSj1+arOq/QSUM+r5t01rvabtxysQKuRiIekR6
    ZclA8mwowMtOBnNjMoswxxVYrr23PBq4ZmGml0KQim9W6whvn8bLqmIWHh2T30ra0ZtHRH
    ckmkBSZX83H1jigTVMPsVgXFC7E/GGvkJ/XLN3iZdubZSNUHl7JLIKf6cfPK/uzNHTNMYe
    +2CybKuMfz5hbKpOFw6tnuoim2bKTAltad4ZLnTvKgUBX58Vf0cLWumdc3xTamys0GYhM0
    WJpvHLfoVbYuIhmFSKGRkpRCQDPa7/qwkZKqXyKw0vB37+YJ6MzKVXvB3/qY6j8CsxbBDc
    IY1bh20OvIgXl//9yTrQ/OgpuYu0XjxH8GAPK7Ptjs+zQpZGC9XrkY8La/A7QclMqIZNiK
    zt2v1/RCga8LLr3GhGZKkDhahI6taxTHmx3ND0ozy0zZlzk7ZXn9mdMmRu0h6yT+bYfKWn
    W3yHibDltP6zBg6q8auSR2wxAEAvNny+1xIhcrqkHzwBsbBw23Po03PqSB3nNtzAYEaWju
    m9Nw6hKQCCqqmvs1tamGFYc+qhK6sAil4sMN16AtPkMm9D604SpjreQxb//Q
X-ME-Proxy: <xmx:nq0Va0g0aw5KVzqPpkav-wRduyOF0yIc_ZXkX-g906kidN1MKKl_sg>
    <xmx:nq0Vaz1YHrvZ9QMBocfYRuWW0tI8kL-NpnkM5cI035W8hKiQTSJDiA>
    <xmx:nq0Va1D2-woqwNGWOk56ZVRtuZeHNgRow8OcU0ukDKBv0T7nq6Iabg>
    <xmx:nq0Va4GLVZarrz8gpZili-s8t9L2EJAvPYBmetEkq77OETMDBHmpMg>
    <xmx:o60VawM0Mbk3UVkei3gl_BmFSehHkXfprBWpqt1h6BTqYTHRAXauMsqD>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 15158F8009E; Sun,  6 Dec 2026 13:46:49 -0500 (EST)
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
X-ThreadId: AeKIDG5f-1vF
Date: Sun, 06 Dec 2026 19:46:28 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev, linux-m68k@lists.linux-m68k.org,
 linux-modules@vger.kernel.org, rust-for-linux@vger.kernel.org,
 "Linus Torvalds" <torvalds@linux-foundation.org>,
 "Nathan Chancellor" <nathan@kernel.org>, "Nicolas Schier" <nsc@kernel.org>,
 "Nick Desaulniers" <ndesaulniers@google.com>,
 "Bill Wendling" <morbo@google.com>, "Justin Stitt" <justinstitt@google.com>,
 "Luis Chamberlain" <mcgrof@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Daniel Gomez" <da.gomez@kernel.org>,
 "Sami Tolvanen" <samitolvanen@google.com>,
 "Aaron Tomlin" <atomlin@atomlin.com>, "Josh Poimboeuf" <jpoimboe@kernel.org>,
 "Peter Zijlstra" <peterz@infradead.org>, "Miguel Ojeda" <ojeda@kernel.org>,
 "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 "Benno Lossin" <lossin@kernel.org>,
 "Andreas Hindborg" <a.hindborg@kernel.org>,
 "Alice Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>,
 "Danilo Krummrich" <dakr@kernel.org>,
 "Daniel Almeida" <daniel.almeida@collabora.com>,
 "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>,
 =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 "Nicolas Schier" <n.schier@fritz.com>, "Kees Cook" <kees@kernel.org>
Message-Id: <73b0ca54-4c85-4c16-99aa-36131d8c880e@app.fastmail.com>
In-Reply-To: <20261204-build-speedup-v7-4-19a89034d8d1@kernel.org>
References: <20261204-build-speedup-v7-0-19a89034d8d1@kernel.org>
 <20261204-build-speedup-v7-4-19a89034d8d1@kernel.org>
Subject: Re: [PATCH v7 4/7] modpost: emit module descriptors as assembly
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 4, 2026, at 21:27, Lorenzo Stoakes (ARM) wrote:
> modpost generates a descriptor for every module in the form of a
> <module>.mod.c file with .modinfo strings, the __this_module descriptor,
> exported symbol tables and (with CONFIG_MODVERSIONS set), the CRC of
> imported symbols.
>
> These files are compiled like any other kernel C file with all of the
> -include preamble, as well as including linux/module.h, header dependencies
> generated by fixdep of a few hundred headers, an objtool run and if LTO is
> being performed, a link is performed to generate native code.
>
> On an x86-64 allmodconfig build 11,189 *.mod.c files are built, each
> taking ~0.24s of CPU time to compile, and module finalisation as a whole
> 6,300 CPU seconds, or 64 seconds of wall time when run over 128 threads.
>
> It also generates ~1.3 GiB of *.mod.o.cmd files that every subsequent build
> has to read back.
>
> Avoid all this by emitting the descriptors as assembly instead.
>
> The layout required (size and alignment of struct module, struct
> modversion_info, the module's name offsets, init, and exit fields and
> whether the architecture uses PREL32 ksymtab references) can all be derived
> from scripts/mod/module-offsets.h.
>
> The fields of __this_module are emitted in offset order rather than
> declaration order, as CONFIG_RANDSTRUCT shuffles struct module so the name,
> init and exit fields can land anywhere.
>
> An assembly file avoids all of the issues previously mentioned so this
> conversion results in a very significant performance win on kernel build.
>
> As a consequence of this change, since module-offsets.c includes
> linux/module.h, scripts/mod is now built after the generated headers in
> prepare0, rather than before.
>
> Also update .gitignore and make clean to handle .mod.S files, but keep
> .mod.c files there to ensure that users do not end up with untracked
> changes/dirty trees after the change takes effect.
>
> The sections were confirmed to be byte-for-byte identical to the C version
> produced - each of .modinfo, .gnu.linkonce.this_module, __ksymtab*,
> __ksymtab_strings, __kcrctab*, __kflagstab*, __versions,
> __version_ext_crcs, __version_ext_names and their relocations - for all
> 8,135 modules of a clang allmodconfig build with CONFIG_COMPILE_TEST off
> and CONFIG_MODVERSIONS, CONFIG_EXTENDED_MODVERSIONS and
> CONFIG_MODULE_SRCVERSION_ALL on, and for a sample built with gcc.
>
> What differs is what the compiler added around them: the __UNIQUE_ID_*
> locals, the KASAN constructor for the .mod.c globals, and on x86 a
> .note.gnu.property that the linker already drops from any module containing
> an assembly file and the loader never reads.
>
> None of these have any impact on the build, however.
>
> The assembly carries no debug information, so in order to keep describing
> __this_module in each module's debug information, define it weakly in
> module-common.c too, in a section which the module link discards.
>
> Nothing initialises struct module::arch from C any more, so
> MODULE_ARCH_INIT is removed from include/linux/module.h and from m68k, the
> only architecture that defined it.
>
> x86_64 kernels built with gcc and clang, with CONFIG_MODVERSIONS,
> CONFIG_EXTENDED_MODVERSIONS and CONFIG_MODULE_SRCVERSION_ALL, were booted,
> every module and an external one loaded and unloaded, and the srcversions
> checked against modinfo, i386 and arm64 defconfigs (gcc and clang) and a
> ThinLTO build were also built as part of testing.
>
> An x86_64 CONFIG_RANDSTRUCT_FULL build with clang, which places the name
> field after init and exit, was checked the same way and produces the same
> .gnu.linkonce.this_module sections and relocations as the C version.
>
> On the x86_64 allmodconfig with clang 22, "make modules" with every
> *.mod.o and *.ko deleted goes from 64.5s (6,306 CPU-s) to 28.5s (518
> CPU-s).
>
> A consequence of this change is that the make jobs are now so small that
> make cannot dispatch them quick enough, however the next commit in the
> series addresses this issue.
>
> This impacts clean and no-op builds with a large number of modules most
> noticeably.
>
> Whole build, 128-thread Threadripper 9980X, best of N runs:
>
>                                          before   after     delta
>                                          -------------------------------
>   x86 allmodconfig, no-op make, gcc        12.7s     2.3s    -10.4s (-82%)
>   x86 allmodconfig, no-op make, clang      13.9s     2.8s    -11.2s (-80%)
>   x86 allmodconfig, clean, gcc            342.6s   306.6s    -36.0s (-11%)
>   x86 allmodconfig, clean, clang          340.1s   290.2s    -49.8s (-15%)
>
> Reviewed-by: Nathan Chancellor <nathan@kernel.org>
> Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

>  arch/m68k/include/asm/module.h |   6 -

Acked-by: Geert Uytterhoeven <geert@linux-m68k.org> # m68k

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
