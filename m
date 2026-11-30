Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035291;
	b=FW9pBS2PXM/svomPvscLsKrLjU2LqRSVRksByTlwL4eEO3PatXNaclaf9+zsTr9UNxI5
	 Lai9XiXDGmQw0+b5Gmrxd4t/X8wnmbIVa5BD3fRqd0wLJbiPwOqmvmKZknwpxJKDZPC5r
	 JXjXrTt7lYtTZPinXiTQE/PAUIv0b7vSu4uFQNv/0FM0HEgBdtIye6gZ3fiHbYtK9nURk
	 rg6KYv/RUY5SJgMebIct+zf/BZYnH5iMESqQg6MeOFBRrVqp2M/yFXbneVAC3I6RovNAA
	 je1pkE8TtT6M9gjEm2dGbx92rvlaARz7Xpx2pN5SgKFMcVgsZ0zuxhbw0Jzie0iF7Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=32e4KiZjzcHNjMMHwk0qVcXc+69xojGx/+V3+/tLxPE=;
	b=Pyt209f8Sy4OtezW/35pyVDDsGPTWFJIGkyooWlurDSF3VCDqal/HUfFkQEqCYso/8tV
	 ZUGac5GDz6+cFWSFpb0Bkw6U5WtORwi/6+LeOx08batKRi+g2KSHhn7c5j8Gn50S9H224
	 ValtYMMj4qjyStMAV8KuTcUriH7UkxHFMEgPFRB+JUG2XvVKCNd0iQQs2F1lvm4HmroCJ
	 G5d3MvBJmJtG3VYt9yKmyFSsChO823z5LaloNeg/oI3FR0VgnhhBYZcnYb8YUb9xf/Ops
	 1jw1KWCiBSS81VtSAy7CpEYIUjuZt0/1j2s8BrVv4Mogcq3wkArXssK9KlHo+JqNdXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="IwZ9cT/I";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E26606A320
	for <linux-modules@vger.kernel.org>; Mon, 30 Nov 2026 10:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68E26606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IwZ9cT/I
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so5579058f8f.0
        for <linux-modules@vger.kernel.org>; Mon, 30 Nov 2026 02:41:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796035289; x=1796640089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=32e4KiZjzcHNjMMHwk0qVcXc+69xojGx/+V3+/tLxPE=;
        b=IwZ9cT/ImuNb8wOY3OVAgSSX5yS4oDye9Rx2cWfaipsFBKZO3774DkzDSSFZ2RSsyy
         1G6a4+gpmToz6BZ3F6mYdsrEDdNh9/nJcUzbbKY1xbvRA+/ClwRaBgrl6u1mrcVoOypP
         RfWwEmv3knvIeXN9k89uUUJubtULeF9uEggnDZKOZKULMtofgaO0oc1PGg9EYVWmvBkN
         YzWqXFC+senSTzFLGZIVLfGfQRSLsWZ5TKMTyzGF2YfrlnBYeyYynYlgaSh+xnDbTNpZ
         gLDOh9plMLanLy6v4RSASh2pF63BPi92YsO/yeygvHJO4VCm95+J4/68XfH/aD9KHlcy
         AKHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035289; x=1796640089;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=32e4KiZjzcHNjMMHwk0qVcXc+69xojGx/+V3+/tLxPE=;
        b=U2si5qcuXOqJSPpXv+4tpN1MXLB4OhQPz0HCOeSLD7MMfjvp5CwU76XBbaQPA7BP92
         wI6sONcAKGc8jHhBTBZ53v02WSIYUheavSArPWDfhOzLeboUVejsGsfYh/SDO40NMF6M
         4OkEbxqRo4pxC5E5ckQj8Azx+MNvnaVHN2KECwqiRGeFSMO0GWR8BJ+7reyF+1HclhBI
         sqpjp1dJEgCvrTSWdovFvb2svhfmfU/m7Ek+vrwMRu6DoW8hG9tWl0SATXOEA4vfnTzn
         DI2hqEynTvpsBv7ZiZ1kmiYbYiz5u3sFtZl2D9TwydNK3WiVdWSX/6KT32Rgiwnw0P0b
         Ek4g==
X-Forwarded-Encrypted: i=1; AL+hErFP0Fc5Ehtq/9E+lwUYF1XsPMOa9N9Gd+eU36thDyJQCwYImK9EnNdW6SBqrpx1X/vwawkA2puRYvqTR7RA@vger.kernel.org
X-Gm-Message-State: APuU4Z9vafo3xtjzJ9WdwAPYaRKO7xVA/rfdiBsfhwFH95xSRt9Hpq+C
	MOB+xI0FxSBzuap2TykHFCVf1VxvoDcZcXmG7zrTVyV9it7lUAAKAgr5eTydA4ViPyU=
X-Gm-Gg: AZFdTZefpdF6ySFyU9V+dLATtfosJt6OenchMfaDhcOYJ0Z+onYmk3O02/1TPxZbpi3
	hOhLZIf+fM6mt7iKmE8rFXqjIyw4feT61HVbZe/44zi41fdgABdTZ5VCT/9Stx9QSuMgBBaMm2e
	9l+Gxl/SIm1DExh18DmG71HafDWT2n8DuwV/l5j9eCuPYkgcfTJDpOQOvvczg1hKbJIDzqU73vm
	cN/X7CKzn2Q5UNxgaKHf+tfHsONV70cmW95ziDsKq3T3iGC7w98wWuZK3h97173GMn9P1ps8Veb
	ovIuw5a0/eHYiceQHBjva1KzB5Ff0UTa9FsTAqKrBoki9HvkiC3tVDvnIMB5DqYL4QXVV7pVFTV
	Oo0klEMHfN7woUtWrnUtSqDCN9WMbtqYzU6Eq4X9r7DiJMjazxeFGjOO5/J6cjSBbfkXUYBSoh6
	6CMLb0mTlq8K50XcAAMnNc5g8W7sTBRV7tLFsV2oDBmfInVqNxe1mu6KdOPK5GQ0FmQU044yC/Y
	CGR6KY2HURPMNgArQw/HVVLcyPvYGwaXGARes4al/LkzKRdDoFl8Rm1iApCVZvy04I6lFvGNilH
	F2P3+bQOANgNFqAxNFx/zFvQobrgIqsdTsb4yqoRXVxLPiAYfiBSeUWW9ZPFZDHUQWRIDjc90BX
	WQJKnpxnvYPw=
X-Received: by 2002:a05:6000:2c13:b0:4a6:4687:233e with SMTP id ffacd0b85a97d-4abaa9773b6mr65764929f8f.7.1796035288684;
        Mon, 30 Nov 2026 02:41:28 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b3415763f7sm36427625f8f.9.2026.11.30.02.41.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 02:41:28 -0800 (PST)
Message-ID: <5893bd60-a943-4360-83ae-2281fe9c21f4@suse.com>
Date: Mon, 30 Nov 2026 11:41:27 +0100
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] module/decompress: fix kunmap_local() address in gzip
 path
To: markus.rankl@mesutronic.de
Cc: Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 "Fabio M. De Francesco" <fabio.m.de.francesco@linux.intel.com>,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261129-module-decompress-fix-v1-1-c05da174f5fe@mesutronic.de>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261129-module-decompress-fix-v1-1-c05da174f5fe@mesutronic.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 7:26 PM, Markus Rankl via B4 Relay wrote:
> From: Markus Rankl <markus.rankl@mesutronic.de>
> 
> zlib_inflate() advances s.next_out past the bytes it has written, and
> module_gzip_decompress() then passes that pointer to kunmap_local().
> kunmap_local() rounds the address down to its page, so this works while
> the page is only partly filled. All pages of a module except the last
> one are filled completely, though, and s.next_out then points to the
> start of the following page.
> 
> For a highmem page that address is the neighbouring kmap_local fixmap
> slot. kunmap_local_indexed() warns about the mismatch, clears the wrong
> PTE and leaves the page mapped, and a later kmap_local_page() on that
> slot hits the BUG_ON() in __kmap_local_pfn_prot(). Lowmem pages are not
> affected because kunmap_local() does nothing for them.
> 
> Seen on a 32-bit ARM board (AM437x, 1 GiB RAM, CONFIG_HIGHMEM) loading
> gzip-compressed modules with CONFIG_MODULE_DECOMPRESS:
> 
>   WARNING: CPU: 0 PID: 224 at mm/highmem.c:623 kunmap_local_indexed+0x17c/0x184
>   Call trace:
>    kunmap_local_indexed from module_decompress+0x1ac/0x2d0
>    module_decompress from init_module_from_file+0xc8/0xe4
>    init_module_from_file from sys_finit_module+0x13c/0x304
>    sys_finit_module from ret_fast_syscall+0x0/0x54
>   ...
>   kernel BUG at mm/highmem.c:565!
>   PC is at __kmap_local_pfn_prot+0x164/0x168
> 
> Unmap the address returned by kmap_local_page(), as the xz and zstd
> paths do.
> 
> Fixes: 554694ba120b ("module: Replace kmap() with kmap_local_page()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Markus Rankl <markus.rankl@mesutronic.de>

Looks ok to me. I've queued the patch on modules-next.

-- 
Thanks,
Petr
