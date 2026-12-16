Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B0BD606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 21:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Q+geYml+
Received: by kanga.kvack.org (Postfix)
	id BE0E36B05B1; Wed, 16 Dec 2026 16:21:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BB7956B05BC; Wed, 16 Dec 2026 16:21:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ACD256B05BD; Wed, 16 Dec 2026 16:21:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1A3516B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:21:48 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3624E140AB5
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:21:47 +0000 (UTC)
X-FDA: 85551118254.20.7F1F846
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf25.hostedemail.com (Postfix) with ESMTP id 83D48A000B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:21:45 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=Q+geYml+;
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf25.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797456105;
	b=wjmqtDu8fWqZEpo8TA+qZmadcfkH/JeHzUjXMOADGqNmftWbCEgZkNh31bRjaefY5onMVZ
	Z5J1AgPbSvR14m8kj77h6Fh91X7fxkcOrYTLw6Fwxj2Gi/0uGPnBtWftlnnEaebIkdWWzU
	W2NXniqbXT2NDmxWwXtvZOzZlPwH5g4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797456105;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8Yyyv8iw7Ok98GKXCG4s8CBWhndDc8iV1Tv/Hc4NOEc=;
	b=d40/ojGrNZf4VzHafBBeCM6J0A7zUvRlz+xXPO7A15g9GuL1/KAZZElcKmSnu19LQsumJd
	trz9sDH785C1Br/J0L270E69Kp3hIzpHFzlnuhAmACVGHL06QYfiZtcRbpoRh0/4cxEyEX
	CkNW3BGmYzHgl8eQve2Nx9PKpeAp59k=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=Q+geYml+;
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf25.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=8Yyyv8iw7Ok98GKXCG4s8CBWhndDc8iV1Tv/Hc4NOEc=; t=1797456105; x=2112816105; 
	b=Q+geYml+3rF8hwomx4EhLzBrGI1fuRtijeN7Jt/2r9VJVWeKWuUjdPVXXkM/EYgLFQFlZxedg3U
	UJ8VeNVxgubMAFtKug6ePZ6XpRTMssld49S4B9Ijr4xAmFz/mQs5Md5FNN+8uLxFI2um1+R6mu9bU
	8DINTgIPDoZRj438Lw5PrlyBLMahIcCVfmpkqJP09MJLvejuEudlbBHf8dvccTuPUu9IEoadKfsw5
	ZQxyQYJqO6AxkSO5Rou9FIqaTQuuLm6OBbLh+IqqRbYhSUcZEP90J9K5yb/W6yVOW3bCwZCq4cu0v
	pw3g0RenxFNDyJcA672vMKOaxP8BjeP3v+9Q==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xdwRS-000000071VG-3N7Q;
	Wed, 16 Dec 2026 22:21:42 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Wed, 16 Dec 2026 18:21:14 -0300
Subject: [PATCH v10 5/9] sched: Extend task command name with
 TASK_COMM_EXT_LEN
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-tonyk-long_name-v10-5-84c6c6e7172c@igalia.com>
References: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
In-Reply-To: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
To: Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>, 
 Shuah Khan <shuah@kernel.org>, willy@infradead.org, 
 mathieu.desnoyers@efficios.com, David Laight <david.laight.linux@gmail.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, akpm@linux-foundation.org, 
 Yafang Shao <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, 
 arnaldo.melo@gmail.com, Petr Mladek <pmladek@suse.com>
Cc: linux-kernel@vger.kernel.org, kernel-dev@igalia.com, linux-mm@kvack.org, 
 linux-api@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
X-Mailer: b4 0.15.2
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 6fcgnab4ftnqds9cend5rdcirg7f9597
X-Rspamd-Queue-Id: 83D48A000B
X-HE-Tag: 1797456105-286041
X-HE-Meta: U2FsdGVkX1+c22saQhMWcEQIS2F3g/2e5oLw85TC8MgWk0AucsX8y3bESxrDblhPIF5zkM9vi2mqN3PS7kWeL/7szpVb+WpD5YypXZ8Rs1TF5UzPhB8/NInIJ1PAv68/5/OoLjvLFZDzSh8CgN2wM/O3Jx4nRMSCM1dTz1JdjEGPL/SCzkZskVo6n5Rjhl4rarZJLCQFT+I/tZRHogd2iclfmsUSyNyAdVsl6byTF6srod8yRgKdvGtdI3DLpR2cfQMLkucQKSveXhspSDL8rpdspG7kT7sWJ/FFzbQHWduV0XboYJHzSn3GDcVaIQ4rzU6QhBLG8ZpCMTcpXz4mHqDDJS8PL7WYaI+qb7kU6kCyaf5BSO70ZzpRmJihnd33ve9R8Fao3aOhULu/tdW+Wy02MQBrVYXPVzdNRTUiR2mj1+3B9LcEqPTCkcd68b0voKmE+yU/PapyW2pTCRk0jG+AEnBMaY94WhRTKxg9LV4Z7JmwldIY2jWB9XSpcpDViX8o5aTQF56f7qOhZna0UhxD1G//D1VwMSDrEMwRFNyx0ci2glFobY7L/+i+J3QL0y4h8FfnfvoD0sFCntL7iQXXxWfty+5EmS9p1jgn6OeLEcx2n62O1ohqSdDpqP9gwjJevHPOJGUGkHZ6CjQUDMpfMFKWMqAt8s4cpWCxgwJ6TAi9ybp4FZvjW3zN/oh5DCQKsz1CUHCF+FQgaK0XBN/NkZ8nvZPMnYe3J9WWTkg2VifRbrspiMuMU/XcLcJiWzN3vZS0V91/S0vpNqaLI4T4wuPGFfrfpiKkkS1M3G7v63rF/MhmrTg4Ah1Qn788Pibsdy55q0/QNz/CXUj5Hncz0o7wMt4uIhVL1lKL+w1qz0q6pcxJKJDZramWOeDbS9ZZj6N2Q9v2VQrw/N3YRlJbld/Wqr7RxeFUWw/zsEKSKUAZrNxCu78gbEoSGx83Z2MQREjkOnUp985iGY1
 PyWtH4Kc
 BW5zVMJc/nTcrKVpoGK+ZHOWXevFrIv3zkhyVvwv/mEbOgoXseuTdyMcL2X/rjM4xZUYE6T6UYMUUIvetDsw14JNb2dZq6rVpUshRvmnjqm93mw4XXoRKjbi50TTxRBQbgytnh7Tyd7PeQPL47wL0g4qTkZM/lbRsGLIIJ70B4A44f7a1HcMdUSbOxE9pxKUzjehzHWF0DN3ZWSWi4GAzWHfsBmI1E7NDE1kTSLes4iIz5O+cigIS37cngAPVt1zY55K+5+qiYESZdAg/qMV3Ayav/tyVY/XQxiIAbksW0jfLz6eVZlyuD+fXs+eWN2CywHM5P2VV8sGHCkMMjNz9lkjnFS5RD/nI2hGw7fo4+lNAx0aCbXpeVW44ShXHhyqyxbHl6GENQobkXiKFU3LUMjMRIyMjC1Yd3635pJDRnzMvIuUAEG5WUZ6bM/ZN01iICL6G/rM9zpt/HeD8y+HRST0QDLItTqTTro2iDrjuNDs/gEtd3hYOVBdmvjeEBXX7bA9Mm7rX7eY8rwAgPAwRO0v0J1wiDxaku12iNd+qfoKZVene0zBGkZ6rW4U/ZJG6qTJHYUgjl8ldbqdp0o81h9Memvj30RcDoKKP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Command name has been restrict to only 16 bytes, which is too limiting,
specially when debugging and tracing complex software with thousands of
threads and the need to differentiate them.

Just as it was done with kthreads in commit 6b59808bfe48 ("workqueue:
Show the latest workqueue name in /proc/PID/{comm,stat,status}"), support
long names for userspace threads as well.

To avoid buffer overflows, cap all existing userspace APIs to
TASK_COMM_LEN, and leave the full extended name for a new interface.

Callers of set_task_comm() are responsible of having a valid string in
their argument buffers. A caller of set_task_comm() that passes a string
shorter than TASK_COMM_EXT_LEN without a null terminator will cause a
out-of-bounds read in set_task_comm().

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
Changes from v5:
 - Fix blktrace buffer size
 - Fix i915 buffer size
---
 fs/proc/array.c          |  2 +-
 include/linux/sched.h    |  5 +++--
 kernel/sys.c             | 10 +++++-----
 lib/tests/string_kunit.c |  2 +-
 4 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/fs/proc/array.c b/fs/proc/array.c
index 8ebb7cf1a7b0..0d70b21c803c 100644
--- a/fs/proc/array.c
+++ b/fs/proc/array.c
@@ -110,7 +110,7 @@ void proc_task_name(struct seq_file *m, struct task_struct *p, bool escape)
 	else if (p->flags & PF_KTHREAD)
 		get_kthread_comm(tcomm, sizeof(tcomm), p);
 	else
-		strscpy_pad(tcomm, p->comm);
+		strscpy_pad(tcomm, p->comm, TASK_COMM_LEN);
 
 	if (escape)
 		seq_escape_str(m, tcomm, ESCAPE_SPACE | ESCAPE_SPECIAL, "\n\\");
diff --git a/include/linux/sched.h b/include/linux/sched.h
index ecdcf501b28a..02cc6f0691e0 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -323,6 +323,7 @@ struct user_event_mm;
  */
 enum {
 	TASK_COMM_LEN = 16,
+	TASK_COMM_EXT_LEN = 64,
 };
 
 extern void sched_tick(void);
@@ -1194,7 +1195,7 @@ struct task_struct {
 	 * - set it with set_task_comm() to ensure it is always
 	 *   NUL-terminated and zero-padded
 	 */
-	char				comm[TASK_COMM_LEN];
+	char				comm[TASK_COMM_EXT_LEN];
 
 	struct nameidata		*nameidata;
 
@@ -2050,7 +2051,7 @@ extern void __set_task_comm(struct task_struct *tsk, const char *from, bool exec
 static __always_inline void copy_task_comm(char *dst, struct task_struct *tsk, size_t len)
 {
 	const char *_src = tsk->comm;
-	size_t _len = min(len, TASK_COMM_LEN);
+	size_t _len = min(len, TASK_COMM_EXT_LEN);
 
 	if (!_len)
 		return;
diff --git a/kernel/sys.c b/kernel/sys.c
index 31eef656dbd6..6a72c7e644e7 100644
--- a/kernel/sys.c
+++ b/kernel/sys.c
@@ -2538,7 +2538,7 @@ SYSCALL_DEFINE5(prctl, int, option, unsigned long, arg2, unsigned long, arg3,
 		unsigned long, arg4, unsigned long, arg5)
 {
 	struct task_struct *me = current;
-	unsigned char comm[sizeof(me->comm)];
+	unsigned char comm[TASK_COMM_LEN];
 	long error;
 
 	error = security_task_prctl(option, arg2, arg3, arg4, arg5);
@@ -2604,16 +2604,16 @@ SYSCALL_DEFINE5(prctl, int, option, unsigned long, arg2, unsigned long, arg3,
 			error = -EINVAL;
 		break;
 	case PR_SET_NAME:
-		comm[sizeof(me->comm) - 1] = 0;
+		comm[TASK_COMM_LEN - 1] = 0;
 		if (strncpy_from_user(comm, (char __user *)arg2,
-				      sizeof(me->comm) - 1) < 0)
+				      TASK_COMM_LEN - 1) < 0)
 			return -EFAULT;
 		set_task_comm(me, comm);
 		proc_comm_connector(me);
 		break;
 	case PR_GET_NAME:
-		strscpy_pad(comm, me->comm);
-		if (copy_to_user((char __user *)arg2, comm, sizeof(comm)))
+		strscpy_pad(comm, me->comm, TASK_COMM_LEN);
+		if (copy_to_user((char __user *)arg2, comm, TASK_COMM_LEN))
 			return -EFAULT;
 		break;
 	case PR_GET_ENDIAN:
diff --git a/lib/tests/string_kunit.c b/lib/tests/string_kunit.c
index caa407b36073..5aa224a47e4f 100644
--- a/lib/tests/string_kunit.c
+++ b/lib/tests/string_kunit.c
@@ -883,7 +883,7 @@ static void string_bench_strrchr(struct kunit *test)
 
 #define TASK_NAME "task_name"
 #define TASK_NAME_LEN 9
-#define TASK_MAX_LEN TASK_COMM_LEN
+#define TASK_MAX_LEN TASK_COMM_EXT_LEN
 #define SMALLER_LEN (TASK_NAME_LEN - 3)
 #define BIGGER_LEN (TASK_MAX_LEN + 3)
 

-- 
2.56.1


