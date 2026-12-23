Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798054689;
	b=p1gFotjNJXpA1DT+waUGmZdyADdj0AxVgVlZNOGiDvUV8Hovo+NqpsjExAPSgGCIp1VP
	 ZehAV/qiwU4QluBymYgXZvR82/Q2rVu2AlvFGpwWgKouawPbzCA+zutOSGseo52pX6teJ
	 kfXMQ4DetMD/7uultINGgNUe0hT9pfWnADzn0MzZ0R3QcH6VZwhL2a7huoCepkNl2anMi
	 w8bC0gUnNet73GZbOx9jLKMz8OUC/2+2QRhyNDgpDCFyvlZlhvWm5naijoToZg6aaUSRQ
	 21O/6OMpEH4Vq3uH3YkSUj+h2XM4msSQBbHhr8kfYC8h7KHm55o8Dlvg/wqJeLbBV2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054689;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=drI6beadLxcJ6ECssvoU3DMWH30xidSxu7X68mPZ2vY=;
	b=COpGDzJ1NzLvMz1I5tauIy6keitju0rZLG1qvG8ULQZ8oPnrka16cbvHyVOadDqOrcdj
	 aJ3U/nBMqeMb9TwR8mN4d7UzMiB4Y5G8REexigsHrPJpdAv/eET7cwYcrAso42Vd4oDMJ
	 q1VOPftDcSwXzyLzdq+qnb/7wjb3dmczGggFC/x+1WnMzw7/Db/gCpTqY/s+5A4WUinwa
	 czM7bwE5/ml+XKiJjCazNyhX9zobiWVItTbo2/HMkv24N6L+yhN5TuUnXnL/bxv15AVid
	 w8c1tlHQFbZJHh7SR2DzU3oQcIWveSXwdSEZO6wIm/l0dDepqmVHJMzB2o1ObGHl2tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4f6dSQD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B23E1606A31A;
	Wed, 23 Dec 2026 19:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4f6dSQD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F57A1F000DC;
	Wed, 23 Dec 2026 19:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798054689;
	bh=drI6beadLxcJ6ECssvoU3DMWH30xidSxu7X68mPZ2vY=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=c4f6dSQDgNNJpHGU4ouWM39GFpC7wI+XROE2w+d4lY5WLfpBr2QX/IWS9oH1nZnlt
	 buqeLmlYCAkDgrJrFlYB64I0d3mMQkkFXfkkN49d5rcQcPBaHrAoG5fVoRqp8lJL8Y
	 TQS+/OHb8ZCq2zuranQXcJkllH7GEzzGTPQTN8UqsLlCsMnnRda5BPP97fD/WujPaG
	 +goGYAtsscGf4sHYKOYIpYlkMQz8Zftej8z/VrlnjMQo5g7Osome+WIAmKjQ+NCEUX
	 EIRDmVnwHiiWtMDGyl39sgraIZv4jga7vWVbK0RsC4WZqV/5LK5ge4dx1KxJ6Fp9jq
	 U5d+j0mdMAl3w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FDCD3808236;
	Wed, 23 Dec 2026 19:38:09 +0000 (UTC)
Subject: Re: [GIT PULL] Modules changes for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <96b57d36-67d9-464c-af2a-e3cbd191b11a@suse.com>
References: <96b57d36-67d9-464c-af2a-e3cbd191b11a@suse.com>
X-PR-Tracked-List-Id: <linux-modules.vger.kernel.org>
X-PR-Tracked-Message-Id: <96b57d36-67d9-464c-af2a-e3cbd191b11a@suse.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/modules/linux.git/ tags/modules-7.5-rc1
X-PR-Tracked-Commit-Id: d23daa5be1191f38eb780cb88e7119164817828e
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 84690050fd08d3925db593260fb5fd8e954295d4
Message-Id: <179805468815.1912100.10191599425198340007.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 19:38:08 +0000
To: Petr Pavlu <petr.pavlu@suse.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org, Alejandro Colomar <alx@kernel.org>, Markus Rankl <markus.rankl@mesutronic.de>, Paul Menzel <pmenzel@molgen.mpg.de>, Tian Xuechen <202300460064@mail.sdu.edu.cn>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 15:58:22 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/modules/linux.git/ tags/modules-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/84690050fd08d3925db593260fb5fd8e954295d4

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
