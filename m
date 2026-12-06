Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 72995606A337
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 01:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=JQEolg5R
Received: by kanga.kvack.org (Postfix)
	id 66C0B6B05BE; Sat,  5 Dec 2026 20:39:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F51F6B05BF; Sat,  5 Dec 2026 20:39:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 532AE6B05C0; Sat,  5 Dec 2026 20:39:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2A49C6B05BE
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 20:39:59 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 723041203C9
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:39:58 +0000 (UTC)
X-FDA: 85511852076.04.B940760
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf30.hostedemail.com (Postfix) with ESMTP id A9EC38000F
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:39:56 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=JQEolg5R;
	spf=pass (imf30.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796521197;
	b=uYbuCOom4MO3Xkam0JxSn95argTQEGF7x5yXGUNft7cayIIYzQWQelin2m9p94pRoUoVBa
	cSs9dGswES9ojBV++sta+frMevU89kG84S/HcX1V0mLFXrS89ASsWjeV9DBV+9nnSs3pFk
	GR8ssyM9w+Mrn6Qluv28Wcb5yPbgZ7s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796521197;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=B3icCTZTpPdmOIao0O1IhjznyUA8xZ55GeX+Ot6QgfE=;
	b=qlWjM0P33RFI9ZTuWclzwJb2I2DlZRzYF/nei1oBZeNWyONngutSI6PWhC6fQsQk/2dX0V
	JxlI6A8j4P+OjI9LrD7jMpwbivvdeLGujxlXaGlzlEYHQgSOaw/NUCBHGNhvOFuinJPcmN
	ggNB4rSAeuQrTYzcnxssoFmboPEdVsE=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=JQEolg5R;
	spf=pass (imf30.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=B3icCTZTpPdmOIao0O1IhjznyUA8xZ55GeX+Ot6QgfE=; t=1796521196; x=2111881196; 
	b=JQEolg5RAdlyEX27wTXYEh6Dlz0KsaZ46Nt9bZ12+kLbgHRuovd2ar+b389XGMCz0Sx9PpYUbFl
	h8sUd5h2VD2DP1tqiGNzxoI6PCe1FfGrXe7D7ViAssaFhTSfFAiUwJscSKuyskQRF//UhHDngtNOn
	XnVTAjVq7aRH3b2Ybvw7Xv6kwwctKna2pLqN5K88HzlR9+zXthSyuP3Ypz/oL2wmiYum+KI7VcWuk
	dTF1GKCOKfLvFkwEwELpOyzEkEczddsf1/n85Ewd7OiRWvm4Ibt+/Bsex8ujDnA4W2wK69wmiEbTx
	qE5u92D6G3Zf3gLAxZRnvA6bqRbSkvIm151g==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xa1EG-00000002awx-35EX;
	Sun, 06 Dec 2026 02:39:52 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Sat, 05 Dec 2026 22:39:19 -0300
Subject: [PATCH v9 5/7] sched: Extend task command name with
 TASK_COMM_EXT_LEN
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261205-tonyk-long_name-v9-5-98244983d8b3@igalia.com>
References: <20261205-tonyk-long_name-v9-0-98244983d8b3@igalia.com>
In-Reply-To: <20261205-tonyk-long_name-v9-0-98244983d8b3@igalia.com>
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
X-Stat-Signature: 86ua78j697k9xam5rondhzq8jt1q44rm
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A9EC38000F
X-Rspamd-Server: rspam01
X-HE-Tag: 1796521196-444458
X-HE-Meta: U2FsdGVkX1/3FzzVm7qRuNqyOghMag+opD5oIvKoasi95IYpbtAh0533watw6nBFbirI6dVsTeL2AfwTtKwRu6TnlTRwyw9b938ncfzVNM0l8ha6h4iVATkUFy2BZ/fG3fa7xgkCp1a/AsKmnZ+9ovxqMbMZNVpXlOCVGNQ9H4RZggDqgDok/Etk5I20WbnZm7assm4ge5pIucSwHk6lNbjHE5UMxc8qUjgqESot7+kMR+qDC5cAW6wYhUZM76IGmzaC2hQwcEAypRDkaSSC/H6Mv89lGG4YF+6GBuviVTr83GJdwwXnvVIRi3S0DV32wspkWjO4+BqYvH3MLL29nasTuHid0l4HPPeq0zEq3R/wwalso2K7pqULz5SlPMzb8Hku7NByTmzpo6pa5HEdOTDnRNHXLo6U+cNsOVaW+fMtBxy4fTFeoIHwsA8RxEbSxERE2iRMR7Zv974f3aKrERn/j+1suDHx30eT5fuqF1jiG9r5E++xCUlVl2+RB/XDBA1ON6wFTijBuSRLCsmTwktVquzjaDIgkyhRK6py2OrRCbUlfnxOcfgBmcpcghR6KkNcoOEvsKZiHiduA/sqIs0FefvMjdCSUSdcKqBBDOkcuPdDJ7pRadlZItjqeNzXtiQBuRfB7XNqpGRDIVV0plAzWE31ya+0xZreCbyS5T1W68SF6yiqJLK4GpVN9OMTZaodro6cFTFxlzjDdbsUpGBPuerCpTtabzycN3HpNeY+Q6cBK363bZC4adfTb20wbekiQC+gyDs/38L+SKf445pfTlzkLUcr+iwPTTcBFaLrdhQxYj5LD0jIglNrvJhZsKZDI1X/KsNkkkBiaoVJ8IqXdiP47Hs3P21bEk21iZgOskJGc9fa3w1gDUeV54YYzOpjShbSsaapL1N+hYrmo0hZvnZRl3Y+OsOEm7PsmfJG0JrpNR7qt6cGsCwEOYvC1HadQo/eeHV82xTVbv1
 tykg1q5E
 /wT/1sqaUSDEm3Fb12XMZukG+4DWB/ef5bOUxH2eQK5J+pdesm8cTjkUyrLIpAKOmu00v0CRBW+eWKNdSQ9MzG9l0EDpixaeTc208buVVlPx7kfz8kKI/H4TZ/WYhL1jdV5SJU2X8YYEla5TVOWMpbplm/cvsNT0NmEtGBVivzniCJmHcfHzmuM7dL5Xq6nxU3AlbU3scVW0jEkxYMxqvoFMddmc82sfYHkFX8V1geKNJVyGGLfVcWGk0OR65RTtgy/5/soCZzhdeD3cgZpGuu0XBunxjbBe8e7vYLMzi73MxiYlfCRC4o/y37TKdOKnH7/GDZ/3nn6vYCOMjmMqf68FWxNLxYmTMBnBrfQFrd7HXBiCgc/pUirHjSYtZji6PxFoSh/ZTTD8E5EYcjlZGQFhY5OiSDlWqFb1LQ+PLvTwkqxAJZ0loJTOwD37u9l14hEG2OtSHu7WBjlhILjOc+MbpVeo3bhuCnrnNvSUHuj1fXiyXv/LhewWPNyIO593LrOs/ixfK0SQ9KOg69z2wHkhKl0rAmI8INdet9NXI5CjX5YwDQOdLYX5al3yrlN3Nnse9y6sTz6+ac+Q+tJKO3icua8AED9+1AFs8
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
 fs/proc/array.c       |  2 +-
 include/linux/sched.h |  5 +++--
 kernel/sys.c          | 10 +++++-----
 3 files changed, 9 insertions(+), 8 deletions(-)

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

-- 
2.56.1


