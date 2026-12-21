Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862764;
	b=LI99xrA9I6UoRgJ+0Ja33HHfM9HRjJDHeaTlgHMnBt+GUUpsrmT08KOKYcPag8HMV1aG
	 jTTjEIczZcBpROjrGTVOgvx3MS6c9Ao5BoRJO7d/OQZcbLWeyZhYTqXhmITIG+f3ZZiE8
	 ACncPBTyqC9HUjRBi/DSlnimzss9wjpE2bGsxCT9yiAPxPIyQfwNlY6BwQCtct6ZItxJN
	 NBd+aws4KpbUEl95Fww1c1EXSk3CySvhrR/sQaSN1UGa/he3nz5khqTgtIG2Ittg+qdRd
	 16Wl5uBgaAolvAdpP2rIZD0fZWxB5qnuGYI+aH841GFpoGvUT2AKiAlODWNW1zo3bmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862764;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=CxiG5G3/KYcUpFxU1eeGRwwNEhg3yoFGPVPbMiWghJI=;
	b=JLkVK6LH0Xlvi/jOqaccpakqLyjof4Q9KKuHe5w21HhoOEZTL0uSjVXhvcwcee6yRLUD
	 kXuSRX5e9ryEPzov42aA4K57iXMTjRi6oJ90gAtz221ZtWZVNvnF/HxhXJdKzh0PzomWU
	 pY8m369OZLJx558ZNcd4ccsKexFLMBP1sa3XF7G5Fdgzlga7tjkgp14Wij9lmBCV3mOwG
	 j2So//LamyWDbR8BdcHdr3d+3ybm1SvtE7x3hLDF9tFBKW0xEHNHNvxuZlHmIZpAL2cUP
	 byE/C8QfeuNr8FReJQ+HUd775nIDlpowU4tSCvkMklfrq7JvP9VItKW9ggYX7VFj+Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b="XZ/K3TYp";
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15E97606A31A;
	Mon, 21 Dec 2026 14:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15E97606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=XZ/K3TYp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=CxiG5G3/KYcUpFxU1eeGRwwNEhg3yoFGPVPbMiWghJI=;
	b=XZ/K3TYpn7huoat4cte+INVg5NTDKvzYPc8qJfp5Y1BKuMIG8T2GFBTETg0s//
	VkAVKpt+gYyLkmf1wZNN8a9TlgNLnY9QmKdyLPy/BimPk1cgq01ylT1t9oisiqgL
	Hp8+ypsJbxfNNJ2uCquobYBfDl5HPS/wGpfrdyNpwRO5c=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgBHfxpmNSlrflqLAA--.47743S2;
	Mon, 21 Dec 2026 22:19:18 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wDHz1tiNSlrf8ExAQ--.46972S2;
	Mon, 21 Dec 2026 22:19:15 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Andrew Morton <akpm@linux-foundation.org>,
 Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>,
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>
Cc: Aaron Tomlin <atomlin@atomlin.com>, linux-kernel@vger.kernel.org,
 linux-modules@vger.kernel.org
Subject:
 [PATCH] lib/test_kmod: avoid calling kthread_stop() under thread_mutex
Date: Mon, 21 Dec 2026 22:19:14 +0800
Message-ID: <179786275472.243262.15567369516526165570@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgBHfxpmNSlrflqLAA--.47743S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxXry7Zr48ZF1fJw4fZr1UJrb_yoW5CFWkpa
	9Fyay5tr45Jw1I9r1UZa409F18Kwn2ga1UGr9rKa4fCw1Ut3yFvryDtFyjvrsYkFWvqF17
	Zw4rWFs3Gws0qFJanT9S1TB71UUUUjDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBab7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_JF0_Jw1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWxJVW8Jr1lIxAIcVC2z280aV
	CY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07jJxhJUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgYICGsn9bQ9jgAAs6

test_dev_kmod_stop_tests() acquires test_dev->thread_mutex and calls
kthread_stop(info->task_sync) while still holding it.  However, the
worker thread run_request() acquires test_dev->thread_mutex before
clearing info->task_sync and returning.  If test_dev_kmod_stop_tests()
enters kthread_stop() while run_request() is waiting on thread_mutex
(or before run_request() reaches it), both contexts deadlock.

Take a reference on task_sync with get_task_struct() while holding
thread_mutex, drop thread_mutex across kthread_stop() and
put_task_struct(), and then re-acquire thread_mutex before clearing
info->task_sync.  Holding the task_struct reference prevents
use-after-free if run_request() exits before kthread_stop() completes,
while both callers of test_dev_kmod_stop_tests() already hold
trigger_mutex and config_mutex so test_dev->info and config->num_threads
cannot change.

Fixes: d9c6a72d6fa2 ("kmod: add test driver to stress test the module loader")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 lib/test_kmod.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/lib/test_kmod.c b/lib/test_kmod.c
index f0dd092860ea..99c6f9fa8110 100644
--- a/lib/test_kmod.c
+++ b/lib/test_kmod.c
@@ -20,6 +20,7 @@
 #include <linux/printk.h>
 #include <linux/kthread.h>
 #include <linux/sched.h>
+#include <linux/sched/task.h>
 #include <linux/fs.h>
 #include <linux/miscdevice.h>
 #include <linux/vmalloc.h>
@@ -350,18 +351,24 @@ static void test_dev_kmod_stop_tests(struct kmod_test_device *test_dev)
 {
 	struct test_config *config = &test_dev->config;
 	struct kmod_test_device_info *info;
+	struct task_struct *task;
 	unsigned int i;
 
 	dev_info(test_dev->dev, "Ending request_module() tests\n");
 
 	mutex_lock(&test_dev->thread_mutex);
 
-	for (i=0; i < config->num_threads; i++) {
+	for (i = 0; i < config->num_threads; i++) {
 		info = &test_dev->info[i];
-		if (info->task_sync && !IS_ERR(info->task_sync)) {
+		task = info->task_sync;
+		if (task && !IS_ERR(task)) {
+			get_task_struct(task);
+			mutex_unlock(&test_dev->thread_mutex);
 			dev_info(test_dev->dev,
 				 "Stopping still-running thread %i\n", i);
-			kthread_stop(info->task_sync);
+			kthread_stop(task);
+			put_task_struct(task);
+			mutex_lock(&test_dev->thread_mutex);
 		}
 
 		/*
@@ -373,6 +380,7 @@ static void test_dev_kmod_stop_tests(struct kmod_test_device *test_dev)
 		 */
 		if (info->task_sync && info->need_mod_put)
 			test_kmod_put_module(info);
+		info->task_sync = NULL;
 	}
 
 	mutex_unlock(&test_dev->thread_mutex);

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

