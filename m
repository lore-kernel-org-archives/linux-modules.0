Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796522141;
	b=rU5YPs8amHNvgtwmHlYaDG6USIvrmdDp+WSZl0Qg6LE5kzT1V1/WQEmrGD+x1qL5VttE
	 ek6k+hwuvaTXMiITZucs4NQvx6VQY5f+E1TB/A8brC2JZZfmZrMvKzofhj3ODFJh/4ahe
	 V9PzzQkK3591VQoLm/9PGImSv1e98iJRAQdrPrwmXXMTI+DwA20ByCEi9VhNl/4w0ywcx
	 lUQEi1UXJieXZ2JwUAspPuZZhkKYoY+Xn5yfZ4CTlvnwUvXsosGvSs1Th0IjuNMgtHfCx
	 K6YVvSIxefja429s3yURJwh1QdaUkdH0egOjUqv0ItKFb0G0raFJNyHqpuJvYW2qNbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796522141;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=DCMuERCcbmk7y+mWCWqUd7AjUGv5yDqrBViFcSfYKlU=;
	b=2u/iopEUSxm3oWtvKxbp3f04JAGP9PMDYC7fFYnjd0U2v9ObGhVUP4Mo+GMG8AwwaAPm
	 8EMa1Z2nOUZx6C7g/lzbq9Zowc7RvsdkHuxqZCaRLi2hVoISWonOu4z9tLTjv4p4hjHLx
	 rRQz8moVQ5THBwvfsu/W6t3pEXQ3tmn2vviuSSc3fh06qcTc5fhZEeoJC+vwfg2j/V2/o
	 ZEAZXODZ6HntfSTVNPgLaEjmErnDxoTbvea2lGiISFTrJkY1lIHUq0cb8PaK8oCc0nb+s
	 4w4+hUQ6NGkBD3rS4V/J4qdMiFCqrqgH1Y89Dp4EousXtXb5WGLsmlXf7wuca5nPkUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Qb9fi8LS;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E815F606A31F;
	Sun,  6 Dec 2026 01:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E815F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Qb9fi8LS
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fdb52a98;
	Sun, 6 Dec 2026 09:55:34 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: mcgrof@kernel.org,
	petr.pavlu@suse.com,
	da.gomez@kernel.org,
	samitolvanen@google.com
Cc: atomlin@atomlin.com,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] test_kmod: Stop worker threads outside thread_mutex
Date: Sun,  6 Dec 2026 09:55:33 +0800
Message-Id: <20261206015533.3417145-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa249104c6f03a2kunm2531b5de992ee
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTUlPVkpDGkMfSh5DTx5OGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=Qb9fi8LSgSrE7KaLOBBVe5msg9wAyVT4vwhyYoQjCyb19Kd397KDepqvq0K9cQ3BEdjhWPcFImovSDA3f5eWIIZtqhKK8SOgGqIxedn5OFh+s5w8ZtAv8tC6WmNVC+BE2r3Hykn3d0Yewu4BIh/8nxk2Gz2i7NJA58+qOu0Rd2g=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=DCMuERCcbmk7y+mWCWqUd7AjUGv5yDqrBViFcSfYKlU=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

test_dev_kmod_stop_tests() holds thread_mutex while kthread_stop()
waits for a worker to exit. The worker needs that same mutex to
clear its task slot and record completion, so cleanup can deadlock.

Take a reference to the task under thread_mutex, release the mutex
while stopping the task, then clear the slot under the mutex. This
also clears the slot when the worker is stopped before its thread
function runs.

Release the filesystem module reference in the worker that acquires
it and retain only the lookup result in the slot. Reusing a slot
then leaves the stop path with no filesystem reference to release.

Fixes: d9c6a72d6fa2 ("kmod: add test driver to stress test the module loader")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 lib/test_kmod.c | 81 +++++++++++++++----------------------------------
 1 file changed, 25 insertions(+), 56 deletions(-)

diff --git a/lib/test_kmod.c b/lib/test_kmod.c
index f0dd09286..7c39a10c5 100644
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
@@ -59,9 +60,6 @@ static int num_test_devs;
  * enum kmod_test_case - linker table test case
  * @TEST_KMOD_DRIVER: stress tests request_module()
  * @TEST_KMOD_FS_TYPE: stress tests get_fs_type()
- *
- * If you add a  test case, please be sure to review if you need to set
- * @need_mod_put for your tests case.
  */
 enum kmod_test_case {
 	/* private: */
@@ -90,23 +88,17 @@ struct kmod_test_device;
  *
  * @ret_sync: return value if request_module() is used, sync request for
  * 	@TEST_KMOD_DRIVER
- * @fs_sync: return value of get_fs_type() for @TEST_KMOD_FS_TYPE
+ * @fs_found: whether get_fs_type() succeeded for @TEST_KMOD_FS_TYPE
  * @task_sync: kthread's task_struct or %NULL if not running
  * @thread_idx: thread ID
  * @test_dev: test device test is being performed under
- * @need_mod_put: Some tests (get_fs_type() is one) requires putting the module
- *	(module_put(fs_sync->owner)) when done, otherwise you will not be able
- *	to unload the respective modules and re-test. We use this to keep
- *	accounting of when we need this and to help out in case we need to
- *	error out and deal with module_put() on error.
  */
 struct kmod_test_device_info {
 	int ret_sync;
-	struct file_system_type *fs_sync;
+	bool fs_found;
 	struct task_struct *task_sync;
 	unsigned int thread_idx;
 	struct kmod_test_device *test_dev;
-	bool need_mod_put;
 };
 
 /**
@@ -191,41 +183,22 @@ static void kmod_test_done_check(struct kmod_test_device *test_dev,
 	}
 }
 
-static void test_kmod_put_module(struct kmod_test_device_info *info)
-{
-	struct kmod_test_device *test_dev = info->test_dev;
-	struct test_config *config = &test_dev->config;
-
-	if (!info->need_mod_put)
-		return;
-
-	switch (config->test_case) {
-	case TEST_KMOD_DRIVER:
-		break;
-	case TEST_KMOD_FS_TYPE:
-		if (info->fs_sync && info->fs_sync->owner)
-			module_put(info->fs_sync->owner);
-		break;
-	default:
-		BUG();
-	}
-
-	info->need_mod_put = true;
-}
-
 static int run_request(void *data)
 {
 	struct kmod_test_device_info *info = data;
 	struct kmod_test_device *test_dev = info->test_dev;
 	struct test_config *config = &test_dev->config;
+	struct file_system_type *fs;
 
 	switch (config->test_case) {
 	case TEST_KMOD_DRIVER:
 		info->ret_sync = request_module("%s", config->test_driver);
 		break;
 	case TEST_KMOD_FS_TYPE:
-		info->fs_sync = get_fs_type(config->test_fs);
-		info->need_mod_put = true;
+		fs = get_fs_type(config->test_fs);
+		info->fs_found = !!fs;
+		if (fs)
+			module_put(fs->owner);
 		break;
 	default:
 		/* __trigger_config_run() already checked for test sanity */
@@ -235,8 +208,6 @@ static int run_request(void *data)
 
 	dev_dbg(test_dev->dev, "Ran thread %u\n", info->thread_idx);
 
-	test_kmod_put_module(info);
-
 	mutex_lock(&test_dev->thread_mutex);
 	info->task_sync = NULL;
 	kmod_test_done_check(test_dev, info->thread_idx);
@@ -265,10 +236,10 @@ static int tally_work_test(struct kmod_test_device_info *info)
 		break;
 	case TEST_KMOD_FS_TYPE:
 		/* For now we make this simple */
-		if (!info->fs_sync)
+		if (!info->fs_found)
 			err_ret = -EINVAL;
 		dev_info(test_dev->dev, "Sync thread %u fs: %s\n",
-			 info->thread_idx, info->fs_sync ? config->test_fs :
+			 info->thread_idx, info->fs_found ? config->test_fs :
 			 "NULL");
 		break;
 	default:
@@ -346,33 +317,31 @@ static int try_one_request(struct kmod_test_device *test_dev, unsigned int idx)
 	return fail_ret;
 }
 
+/* Both callers hold trigger_mutex and config_mutex. */
 static void test_dev_kmod_stop_tests(struct kmod_test_device *test_dev)
 {
 	struct test_config *config = &test_dev->config;
-	struct kmod_test_device_info *info;
 	unsigned int i;
 
 	dev_info(test_dev->dev, "Ending request_module() tests\n");
 
 	mutex_lock(&test_dev->thread_mutex);
 
-	for (i=0; i < config->num_threads; i++) {
-		info = &test_dev->info[i];
-		if (info->task_sync && !IS_ERR(info->task_sync)) {
-			dev_info(test_dev->dev,
-				 "Stopping still-running thread %i\n", i);
-			kthread_stop(info->task_sync);
-		}
+	for (i = 0; i < config->num_threads; i++) {
+		struct task_struct *task = test_dev->info[i].task_sync;
 
-		/*
-		 * info->task_sync is well protected, it can only be
-		 * NULL or a pointer to a struct. If its NULL we either
-		 * never ran, or we did and we completed the work. Completed
-		 * tasks *always* put the module for us. This is a sanity
-		 * check -- just in case.
-		 */
-		if (info->task_sync && info->need_mod_put)
-			test_kmod_put_module(info);
+		if (!task)
+			continue;
+
+		get_task_struct(task);
+		mutex_unlock(&test_dev->thread_mutex);
+
+		dev_info(test_dev->dev, "Stopping still-running thread %u\n", i);
+		kthread_stop_put(task);
+
+		mutex_lock(&test_dev->thread_mutex);
+		/* The thread may have stopped before run_request(). */
+		test_dev->info[i].task_sync = NULL;
 	}
 
 	mutex_unlock(&test_dev->thread_mutex);

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.53.0

