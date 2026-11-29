Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944231;
	b=2pt1qXTecZE48A70DfGY4B46MFVZAJLfmtxGk0w/kXhSZEJg0pf3eHQhY0mK+Uc1GUnX
	 9RaSxS2wwxcfBmf/uDIQIkr/ueQiZWiCtAjg9T8HRAxanASWeuNctdULYayjoRp3UQ26P
	 ACzxzlZPTqepBdpBjMUVC5qNm0MIuN9Y0HqJHu0kDHXtrSuA4admCyYDQkhId2oPALncT
	 8SuWnjkehqiB1vvpN1nwMwqsOTKJnQPh8cJ95hnHesMrf0urzz13hSlgcW+rqugVJ40TI
	 PnI+1F7vHVwZS3QE5GSkGkA9JVlzKIVHkUf2ojwbVMY4x2I7gy/AZczAP4XitHT9Rvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944231;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sSMrnY9HprYbu5KsnLLUMj3GAxommnmUtX5/7SDXUrY=;
	b=wmTgNbjt0+oI/vioSU+RfLZkfTnNFzAdA3eMkP6CzKV8mSsVDAcBz+dEX1WdTTL9h5yb
	 MwImf0TxhMkd4qLnMNeEeXAXFkSURDefMyk/9dyYq7SnAFviqJPKPd6omL5DbTnhDWidP
	 ANRSl0gU06buyf+kivCcB6TAw1Dg31r7hwq3lnZIfdVDt8VVpm6rEPhuF+NygZLXIs/p2
	 aYRAnZmfWpucPBdHXFLNmjuo6rMQp1YdCb22cqT8LZAmWeaFn6EYW/fsqpStmkz3JSoU3
	 h7xly9RhjbbPSemZS7rS3MU6Zl2OFqKxWuSHO2BD80nG2OHVrSI764RNpprGGULxtKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=rKnnd67N;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC10606A31C;
	Sun, 29 Nov 2026 09:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AC10606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=rKnnd67N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795944224; bh=sSMrnY9HprYbu5KsnLLUMj3GAxommnmUtX5/7SDXUrY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rKnnd67NrTp71HY1UXVvVxSCXTtYMkkIHxW4X/QjxmNPl/j2hL4n3V6h11iPPX4MU
	 5sr6bgEzEgJyNbXgqSTeU72FCOZ/nr1R+iUq4ejEAV9vqIutdoeAM4p8kDU1btblsn
	 Qd1HxTdtLgSSzBXfphLVniAkiKfvcwbznK9LR2uQ=
Received: from localhost.localdomain ([220.202.195.191])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 5DD3AE80; Sun, 29 Nov 2026 17:23:29 +0800
X-QQ-mid: xmsmtpt1795944209t4bke8nk9
Message-ID: <tencent_205B0E856C6E777084955931404FE5F85B06@qq.com>
X-QQ-XMAILINFO: NI6TJc3opC6FisRRw4xDOo0k01KR4jhI3DfEG9iEuYAcMQB6cpzK5UAXxtqGn9
	 FZ7DWg7ESahHXL/xC9lHRswQs/siiwNy/TvxWfmYXG1il9CzKM41lCIyuT0lwoR+w/kII0bnWf8c
	 q6Fj8xXFGuBVLGi50GiAF7DU/9ey4B1W/SPusNFpPUSN15qeW+rHsi0ZhXavgTQo2ZUHgUyEcJJZ
	 5BHo1dR/MBBg0amPlPnxwjRGvuY6F6AnOcCePjMYvHJngH5wbh98bvkr2o8ZKClp379p9+EJNfv2
	 UVqoGwb1Xj9tdggPQ/+SMpK23IdA7mDSO8T1B/pajvtAWuoReQhURp3ABw9sEEsHOmP97nNjTVZA
	 hPAMAvbzwSR7Xdy6AoUyuZi5/30bUq50OaxcW1s1U70mKccgZyy54MnmSP5mNb3hQBtEJDRq9sdf
	 1A0xlHjQQ4BfF33QUnwYLzsVCht4ddMEEDJaZVcCzmm4bfVNJV//pO7S2riVzREO09PspKhTO/bR
	 da/bp1B+aQdWmUGtnkbVEyhmovxoaqXIeHBnkmZzfoLk8bY5HtvfHKCl/DAshS36WEp2smsB9zFs
	 MdBRV+W+cfGyZlIICXOXloQ0T9PFcNYkPGanfxQj4AdRj+jJt0sVWvzsI3IkTZ0THRJceCrGRa3t
	 ED0VEinIGvZPusWouGc/IJAaNwKvetLSCfPF7vwvyw7vgxO/xSmkNrqsfVsD9aV9f9UatEy+pbmQ
	 aGS+dvia2OAqvJB+hWvFh3gTFnaM7e/SqepBlyPjez/aDb8ZtUx4STIEMAZCfD6+HPrtudd4cgsV
	 0z74w6kutO5bMvjJHTi3ZR+82FkunPlHQWEguTXDC0VNdOuoQN+qZTPgRuTUiTH+MJC0reUABInX
	 MrnrYkNhRvtIl3o/3t0eLvoYWvHow9WiWLr25nIak6rEzgKCqlqxzj9pMV8QZNnHwniHQZp+gG6p
	 Fe14rJ7QygGBCFgwokCo0fgsXfsCnuRivlxbqpzMiKXouGKy9a5H59JpPLNSiXAOwRJzeCWF9NPd
	 r9QSEozxkYtDxp9nW4v5RAbHy3EK1nOassTTkdo7SCDQsvLV9HUZ6Q+Dq+QR+XGIOPfGVxwA==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Chao Huang <958028483@qq.com>
To: bradley.morgan@linux.dev
Cc: atomlin@atomlin.com,
	da.gomez@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-modules@vger.kernel.org,
	mcgrof@kernel.org,
	petr.pavlu@suse.com,
	samitolvanen@google.com,
	Chao Huang <huangchao@kylinos.cn>
Subject: Re: [PATCH] module: report why forced module loading is rejected
Date: Sun, 29 Nov 2026 17:22:39 +0800
X-OQ-MSGID: <20261129092242.16192-1-958028483@qq.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <5F50ADBD-0DC8-4A40-9EA2-DD39FA51F7E8@linux.dev>
References: <5F50ADBD-0DC8-4A40-9EA2-DD39FA51F7E8@linux.dev>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Chao Huang <huangchao@kylinos.cn>

Thanks for the review and the Reviewed-by!

I agree the comment would be a bit redundant, so I’ll leave it out. The error message should make the reason clear.

Thanks!

