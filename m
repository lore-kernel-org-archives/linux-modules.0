Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922341;
	b=Dt6I87zydDPvQ6ygV0vyJrmreTrlXCvMXf4m86VRQbnuFMKgvEg0FDGxzMBEE82BbWTK
	 v5nj3WLii2L4gf5f+kjD66HSaFQCY49BlDCAnBhm2hdc0Dist3JpZe3OtlUadpkRSTY5X
	 osiuANb+Jjpe+Rszyi1fSzXK9GwDEyIiWL7Juk9Hzz+j/aQoikuaC+tDa4zPFos6DROHy
	 k/4RcYi5WluDBtISLrNGlfAX4h8iTGfE7YiBDXgt7iNP+2HNKGgTOSFcmfcAEB0j2n4VW
	 cO2FTLfzyVXtcD/xhdPu+coPcGiFCFwjwuzjWRF8esQG8XmiwG2ueDGKG7Wbnvuk6eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922341;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=nf0Q3E4C/XXBvpB0P+gR6Tdi4gZU/dn57f5sL0L5Qkg=;
	b=EdVO4mKy18U9Qsg8++ojGuxCTv+HGwF9AvmV/H4QWTEb+kOq/O29cehwUQP6ntvZ3Jtl
	 dvLk0kR3OR2w6iG5ZwSgMt1HXU+pxcx6J52WPJ+xP51SdOl4ck6y1D03sSEvBR5cJGeZh
	 /zx5h6j6wMq43nfAr28G+MnQThC4A48TiN7XUVNIuYEs6h8SABhARrFa9bBxldAPu7xe9
	 Scu0BA3OmkWazCt+L35ZqMhTDewIDQj9vIUQPU1N+XySbyedhJYC1mkbYuHzFjGXfyKXB
	 +9KX+raz6GNY+iCFZgbi7mMwblU500bKySNS5MYKF122NQi1ESqzT9hofMrvmzM9HCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=QMhPLys2;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30B96606A31A;
	Tue, 22 Dec 2026 06:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30B96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=QMhPLys2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=nf0Q3E4C/XXBvpB0P+gR6
	Tdi4gZU/dn57f5sL0L5Qkg=; b=QMhPLys2Of6Uq4iSPTpZYSQMsIWYoXs+ipBmW
	tMzNR5j11iWuY8UEaAlji2ubS54TPj2OczjYPW/63taqO2ckNhDYsE7gPFpEENz7
	YgUSInoYRNkvFYPp490WX7v4qFFoJNRQH1g5If0//ki5etcZsjisqbJg9SVzmwQ2
	sEXnns=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgCn3xocHiprjGmMAA--.48805S2;
	Tue, 22 Dec 2026 14:52:12 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wBHTV0PHiprhIwdAQ--.15699S3;
	Tue, 22 Dec 2026 14:52:08 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Andrew Morton <akpm@linux-foundation.org>,
 Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>,
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>
Cc: Aaron Tomlin <atomlin@atomlin.com>, linux-kernel@vger.kernel.org,
 linux-modules@vger.kernel.org
Subject:
 [PATCH v2] lib/test_kmod: avoid calling kthread_stop() under thread_mutex
Date: Tue, 22 Dec 2026 14:51:56 +0800
Message-ID: <179792231620.288180.6804066420542818467@whu.edu.cn>
In-Reply-To: <179786275472.243262.15567369516526165570@whu.edu.cn>
References: <179786275472.243262.15567369516526165570@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgCn3xocHiprjGmMAA--.48805S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxXry7Zr48ZF1fJw4fZr1UJrb_yoW5WFWxpa
	9FyFWUtrW5Ar1IgF1UZa409F18Kwn2ga1UGr9rKa4Skw1Ut3yFqryDtFyjvrsYkFWvqF1x
	Zw4rWFs3C390qFJanT9S1TB71UUUUjDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBSb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_JF0_Jw1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8Jr0_Cr1UMIIF0xvEx4A2js
	IEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUf0edUUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgUJCGspRzUftAAAsd

test_dev_kmod_stop_tests() acquires test_dev->thread_mutex and calls
kthread_stop(info->task_sync) while still holding it.  However, the
worker thread run_request() acquires test_dev->thread_mutex before
clearing info->task_sync and returning.  If test_dev_kmod_stop_tests()
enters kthread_stop() while run_request() is waiting on thread_mutex
(or before run_request() reaches it), both contexts deadlock.

Take a reference on task_sync with get_task_struct() while holding
thread_mutex, drop thread_mutex across kthread_stop_put(), and then
re-acquire thread_mutex before clearing info->task_sync.  Holding the
task_struct reference prevents use-after-free if run_request() exits
before kthread_stop_put() completes, while both callers of
test_dev_kmod_stop_tests() already hold trigger_mutex and config_mutex
so test_dev->info and config->num_threads cannot change.

Fixes: d9c6a72d6fa2 ("kmod: add test driver to stress test the module loader")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Changes in v2:
- Use kthread_stop_put(task) instead of calling kthread_stop(task)
  followed by put_task_struct(task).

 lib/test_kmod.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/lib/test_kmod.c b/lib/test_kmod.c
index f0dd092860ea..d881a95f61a9 100644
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
@@ -350,18 +351,23 @@ static void test_dev_kmod_stop_tests(struct kmod_test_device *test_dev)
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
+			kthread_stop_put(task);
+			mutex_lock(&test_dev->thread_mutex);
 		}
 
 		/*
@@ -373,6 +379,7 @@ static void test_dev_kmod_stop_tests(struct kmod_test_device *test_dev)
 		 */
 		if (info->task_sync && info->need_mod_put)
 			test_kmod_put_module(info);
+		info->task_sync = NULL;
 	}
 
 	mutex_unlock(&test_dev->thread_mutex);

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

