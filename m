Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345916;
	b=i/JBEeAD6K6jZdSm5x/xL06DfA+fr+qH+7yrbmfPUF3nXAx89CsapVNjHlRvrLxJptm+
	 vRk27s7ThMsW3MMTKT3JVzlgo023bV6Z9fCWQdU1GDcdLbUCC7M/cqr0mLBegUopftvTS
	 x2djrq6ezX6z/N10mOceYIsrt2nNuPZFwUcEbvtB7uEuKuC28OQKurjWPSGOA5eYyZQRD
	 PH5rV261Dk8WxVpAQ+fspWR4AQ9P/ec9lNQFbqllWgM2V34IVhnoBO5y6plaGUPLIaL5b
	 ImeYRHz8dX06TpTVW6jjxBamTRqwLdZbbyirbXr3pnvro6GBEljsgcCwN65OWOF+pKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345916;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a/2sXBz7hF8+ddam5MQZxkvicNSKbfzENx/jKeB9cyc=;
	b=HHQtoKLaCPHXiZGZBkTy3cNC+4QvjxMwQiSkWcS0KrjHyR+oJUrWQhEDuoHyCy7xe5Jk
	 9Uob/c2BDMWMabxkw0gsu8WMBhja2dt+Z/alCRwnCxgidjX7uNBQT9lmvwyRNi5UlYhyx
	 kPsQ15zsYcUIpwD6nEg8MGFocwOOGNefWecEtOBBRvONYEBTCG22MKH7Mp3iC2bLykO5L
	 C7262dfY3hZ4WMj8ZucNbL+B3LcUW7He2CsvNROsxdFZHgcoYbfGXVSCaty0XVMzCac+n
	 jj6t6voMz8MWMXlfrHQ3GbivS0FHAurLozpkwjn3jnsTqQBIlUfzbMxLRL1dgD9ct3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnPLi+hj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B492606A321;
	Tue, 15 Dec 2026 14:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnPLi+hj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5AE11F01564;
	Tue, 15 Dec 2026 14:45:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345916;
	bh=a/2sXBz7hF8+ddam5MQZxkvicNSKbfzENx/jKeB9cyc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MnPLi+hjCSryBmFM6Kn4umjVF+s8XiodzC4JnNdJaQn9FatnE8GbfhM0fworXHN2K
	 HJEf+dpmNmwK4ZwD1IK244nKr4aiSIAk8lX0hhG7vD1I2t7nkHltAER91Jn8wr5M/8
	 H4wzTtbn0EvM1AmrKBbhOPIrvroQUkc0nEfOn6joDCvKuVez4IQvsa6o1DcDnu+Z0I
	 6xVm+FSjbNGjHOJO2iP/84LJCnUgI1qqQyi7pXKgLJWJJh4NDUlA6CWLjf7kkewZRX
	 baGLpu9Td+3ofx9eSzWhRAfPjqwgTM3pVIupPoeC001fpCfGohFnrsLIdru1o36ifb
	 bixegNJSVo0jQ==
Message-ID: <sashiko-outbox-270863@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/7] kbuild: implement and use depcheck to check
 dependency timestamps
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TG9yZW56byBTdG9ha2VzIChBUk0p?= <ljs@kernel.org>, "Linus
 Torvalds" <torvalds@linux-foundation.org>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Nick Desaulniers" <ndesaulniers@google.com>, "Bill
 Wendling" <morbo@google.com>, "Justin Stitt" <justinstitt@google.com>, "Geert
 Uytterhoeven" <geert@linux-m68k.org>, "Luis Chamberlain" <mcgrof@kernel.org>, "Petr
 Pavlu" <petr.pavlu@suse.com>, "Daniel Gomez" <da.gomez@kernel.org>, "Sami
 Tolvanen" <samitolvanen@google.com>, "Aaron Tomlin" <atomlin@atomlin.com>, "Josh
 Poimboeuf" <jpoimboe@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Danilo
 Krummrich" <dakr@kernel.org>, "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir
 Duberstein" <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>, "Nicolas Schier" <n.schier@fritz.com>, "Kees
 Cook" <kees@kernel.org>, "Thomas Renninger" <trenn@suse.com>, "Shuah Khan" <shuah@kernel.org>, "John
 B. Wyatt IV" <jwyatt@redhat.com>, "John Kacur" <jkacur@redhat.com>
Cc: linux-kbuild@vger.kernel.org, linux-m68k@lists.linux-m68k.org, linux-modules@vger.kernel.org
In-Reply-To: <20261214-build-speedup-v8-2-166975741d62@kernel.org>
References: <20261214-build-speedup-v8-0-166975741d62@kernel.org>
 <20261214-build-speedup-v8-2-166975741d62@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 14:45:14 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] kbuild: depcheck-skip ignores make -W / --what-if flags
- [Low] kbuild: depcheck accepts empty or partial .cmd files mid-write
- [Low] kbuild: dt_binding_schemas races with scripts_basic rebuilding
  depcheck
- [Low] kbuild: depcheck runs and writes .depcheck.mk even when nothing
  is stripped
- [Low] kbuild: depcheck leaks temporary .depcheck.mk file on OOM exit
- [Low] kbuild: depcheck main() prints stale errno via perror() after
  ferror(out)
--

commit 1e7b7fda9e613d11e7a791b9741863690e7446bc
Author: Lorenzo Stoakes (ARM) <ljs@kernel.org>

kbuild: implement and use depcheck to check dependency timestamps

This commit adds scripts/basic/depcheck to check .cmd dependency timestamps
in C and write a .depcheck.mk fragment with dependency lists omitted for
up-to-date targets.  scripts/Makefile.build includes that fragment instead
of the full .cmd files when depcheck succeeds.

> diff --git a/scripts/Makefile.build b/scripts/Makefile.build
> index bbe9555c47a8b..696b86d764a25 100644
> --- a/scripts/Makefile.build
> +++ b/scripts/Makefile.build
> @@ -613,7 +613,27 @@ $(obj)/: $(if $(KBUILD_BUILTIN), $(targets-for-built=
in)) \
> =20
>  existing-targets :=3D $(wildcard $(sort $(targets)))
> =20
> --include $(foreach f,$(existing-targets),$(dir $(f)).$(notdir $(f)).cmd)
> +cmd-files :=3D $(wildcard $(foreach f,$(existing-targets),$(dir $(f)).$(=
notdir $(f)).cmd))
> +
> +# depcheck checks timestamps first and outputs only saved command lines =
of
> +# up-to-date targets, falling back to .cmd files if it fails. A directory
> +# whose targets all lie elsewhere may not exist in the output tree.
> +depcheck :=3D $(wildcard $(objtree)/scripts/basic/depcheck)

[Severity: Low]
Can dt_binding_schemas race with scripts_basic rebuilding depcheck?

During parallel make -j dtbs_check or make -j dt_binding_check,
dt_binding_schemas runs scripts/Makefile.build (with empty MAKECMDGOALS) in
parallel with scripts_dtc -> scripts_basic, without declaring scripts_basic
as a prerequisite:

Job 1 (scripts_dtc)                 Job 2 (dt_binding_schemas)
scripts_basic
  rebuild scripts/basic/depcheck
                                    scripts/Makefile.build
                                      $(wildcard .../depcheck) -> exists
                                      $(shell .../depcheck ...) <-- ETXTBSY

On an incremental build where depcheck is being relinked, this can fail
with ETXTBSY or ENOENT during exec or link.  Adding scripts_basic as a
prerequisite of dt_binding_schemas in Makefile would serialize them.

> +
> +# A single target such as foo.s may depend on a header depcheck cannot s=
ee
> +# being remade, a dry run (-n, -q) must not write files and -L compares =
the
> +# timestamps of symlinks themselves, so leave all of those to make.
> +make-flags :=3D $(firstword -$(MAKEFLAGS))
> +depcheck-skip :=3D $(MAKECMDGOALS) $(foreach f, n q L, $(findstring $f,$=
(make-flags)))
> +ifeq ($(strip $(depcheck-skip)),)

[Severity: Medium]
Does depcheck-skip miss GNU Make's -W (--what-if, --new-file, --assume-new)
option?

Because -W takes a filename argument, Make places it after the first word
of MAKEFLAGS rather than folding it into the leading short-option cluster.
During make -W include/linux/mm.h, depcheck-skip is empty, so depcheck runs
and checks on-disk timestamps via stat(), sees the unchanged mtime, and
strips the dependency list in write_without_deps().  Make then never sees
the -W header as a prerequisite and silently skips rebuilding dependent
targets.

> +ifneq ($(and $(depcheck),$(cmd-files),$(wildcard $(obj))),)
> +ifeq ($(shell $(depcheck) $(obj)/.depcheck.mk $(cmd-files)),ok)
> +cmd-files :=3D $(obj)/.depcheck.mk
> +endif
> +endif

[Severity: Low]
Should depcheck be avoided when no dependency blocks can be stripped?

cmd-files includes if_changed-only targets such as built-in.a and
modules.order that never contain deps_ blocks, so container and
empty-object directories still spawn depcheck and rewrite .depcheck.mk on
every no-op build.  When a common header changes and every target in a
directory is stale (CMD_WHOLE), depcheck also copies all .cmd files
verbatim into .depcheck.mk for no reduction in Make parsing.  Filtering
if_changed-only .cmd files here and skipping output creation in depcheck
when no file is CMD_NO_DEPS would avoid the extra spawns and disk writes.

[ ... ]

> diff --git a/scripts/basic/depcheck.c b/scripts/basic/depcheck.c
> new file mode 100644
> index 0000000000000..0e66c4a870fd7
> --- /dev/null
> +++ b/scripts/basic/depcheck.c
> @@ -0,0 +1,542 @@

[ ... ]

> +static enum cmd_fate check_cmd(const char *cmd_path, const char *buf,
> +			       size_t len, size_t *deps_off, size_t *tail_off)
> +{
> +	char target[PATH_MAX];
> +	struct stat st;
> +	const char *list, *list_end;
> +
> +	/* A partial last line means the file is still being written. */
> +	if (len && buf[len - 1] !=3D '\n')
> +		return CMD_MALFORMED;
> +	if (!find_deps(buf, len, deps_off))
> +		return CMD_WHOLE;

[ ... ]

> +	buf =3D xmalloc(st.st_size + 1);
> +	while (nr_read < (size_t)st.st_size) {
> +		const size_t chunk =3D fread(buf + nr_read, 1, st.st_size - nr_read, f=
ile);
> +
> +		if (!chunk)
> +			break;
> +		nr_read +=3D chunk;
> +	}

[Severity: Low]
Can check_cmd() and read_file() accept a .cmd file that is still being
written?

Kbuild rewrites .cmd files in place via shell redirection, truncating the
file to 0 bytes before fixdep flushes its output.  When len is 0,
check_cmd() skips the trailing-newline check, find_deps() returns false,
and check_cmd() returns CMD_WHOLE instead of CMD_MALFORMED, emitting an
empty entry into .depcheck.mk and printing "ok" rather than falling back to
Make.  The same happens if savedcmd_ has been flushed with a newline before
deps_ is written.

read_file() also stops at the initial fstat() size without rejecting short
reads (nr_read < (size_t)st.st_size) after truncation or checking whether
the file grew past st.st_size, silently dropping trailing lines.  This can
be hit in a parallel make -j with CONFIG_HEADERS_INSTALL=3Dy, where prepare
runs scripts (reading scripts/.unifdef.cmd) concurrently with headers ->
scripts_unifdef (rewriting it).

[ ... ]

> +	fd =3D mkstemp(tmp_path);
> +	if (fd < 0) {
> +		perror(argv[1]);
> +		return 1;
> +	}

[Severity: Low]
Can tmp_path be leaked on disk if a later allocation fails?

After mkstemp() creates .depcheck.mk.XXXXXX, add_target(), lookup_dep(),
and read_file() call xmalloc() and xcalloc(), which call exit(1) on OOM
without returning to main() to unlink tmp_path.  Registering an atexit()
cleanup handler for tmp_path would keep temporary-file cleanup consistent.

[ ... ]

> +	/* Write errors are latched in the stream, so one check at the end cove=
rs them all. */
> +	if (ferror(out) || fclose(out) || rename(tmp_path, argv[1])) {
> +		perror(argv[1]);
> +		unlink(tmp_path);
> +		return 1;
> +	}

[Severity: Low]
Can perror(argv[1]) print a stale errno when ferror(out) is true?

process() does not check for write errors, so after an earlier fwrite()
fails (for example with ENOSPC), the loop keeps running and lookup_dep()
calls stat() on unset optional wildcard config files, overwriting errno
with ENOENT.  Because ferror(out) does not set errno and short-circuits
before fclose(out), perror(argv[1]) then reports "No such file or
directory" instead of the write error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-build-spee=
dup-v8-0-166975741d62@kernel.org?part=3D2
