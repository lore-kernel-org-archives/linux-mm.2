Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB672606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 21:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=OdOfhUnZ
Received: by kanga.kvack.org (Postfix)
	id 9E40B6B05BC; Wed, 16 Dec 2026 16:21:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9944E6B05BF; Wed, 16 Dec 2026 16:21:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 883146B05C0; Wed, 16 Dec 2026 16:21:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3D1D46B05BC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:21:52 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A8EE5A85B5
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:21:51 +0000 (UTC)
X-FDA: 85551118422.24.62E7BB3
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf27.hostedemail.com (Postfix) with ESMTP id 15DD340007
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:21:49 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=OdOfhUnZ;
	spf=pass (imf27.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797456110;
	b=yQbjBiWecIXVDlGlBX2vs71az61lgpyfysSJkwNFAdb+jL0lvug9RgBeXCnFzlO15zM+Gb
	snIPdRzVJrbAe8UkEvWyhr4wIPnxmIaWstHzep8HhVVtfXtKyGeNZRVsEUwW0empCrSuCk
	wGTYC5VZXubUN3vdiY3WJ7tTvVfKemA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797456110;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y2S0YXbGl02MEjTGh1pVwqgwmnfjJbZtuySq99mIcbI=;
	b=d1mFk85/6wiJ5MIjfWZM3qyjx6hJhyZPuuveXBR4zoAcEt7P6C1yIzYqkijZqTGrQBmf4L
	s80yvLf1JTSas7jzkeS5Q32OW7Tx4LfjxJq8GjhkFOiI3H6Xc1wSMiF5iVdt8yamkqz43w
	5LltrkwI8yJwpqYdEgNADGzPgdr8YRk=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=OdOfhUnZ;
	spf=pass (imf27.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=y2S0YXbGl02MEjTGh1pVwqgwmnfjJbZtuySq99mIcbI=; t=1797456109; x=2112816109; 
	b=OdOfhUnZKxNLAcnE+xk/+WOBn5vyldnnkHB6z7fcE+usNN+3qMfccBQOcr+vFKXy5TcShqfdD8i
	/zlTxvjA0+DUa0skWUuGLx9NBBTBbKUfwWRMt/nu0ibWXCGFK3GXGIDKm4d5AKH+olxbkNmnAvjRk
	5Uizpsy9umJf1SHUiIYC8Rd+P74wv4le+Rs+EBt5nzhUiQJcBGwE7TWbNdtMy2zIllQLALU/0TlwA
	MZJUY1WCWvWTchQCcTNIa9oSzMvLq2++0wEfJlD0dwJsDVA+8H+W3tJASUBDhYhud1GMkT/z/NpuJ
	PtjX2fSOndfQphnUav/j3Jn6WyW+4KpXTFjw==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xdwRX-000000071VG-23Ws;
	Wed, 16 Dec 2026 22:21:47 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Wed, 16 Dec 2026 18:21:15 -0300
Subject: [PATCH v10 6/9] prctl: Add support for long user thread names
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-tonyk-long_name-v10-6-84c6c6e7172c@igalia.com>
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
X-Stat-Signature: gn6bt48eup5wqq4mf86tft7rtm8fzgk7
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 15DD340007
X-Rspamd-Server: rspam01
X-HE-Tag: 1797456109-327241
X-HE-Meta: U2FsdGVkX18nKx/QOM6LI7b0bXAEPsfrWtlQHiknlIsSF0rJ3HGq0mhMZgY9rVcZwgK91IRm6jz9vLvnerLKkTSkVLP5Be1miUUrvDwv4Am9YATVGTpUstv4VDohLcBiGFoLpdJZMWG5NgZQCEIZ7pzYrXijby16W6R5KIL/4wDcc5rsJXynjUnoj9LGGBnTW0Aod3SIwyJYYDoVRJC+r73H56KafqWsFBeNCk3A7ZR+HtjwvcuAhJE4snf3GVD5l+gptALvFVaBBznNmga29yZwLXruUR8LvOk422Jr556az59CCk33bCBK4lPEN47hFfOSJY2QnFSeHaZUrS568Ucp2ICUo24JSZ5d+guWCk5ilRgDrxC9teiOhNt9+PLfwNJLywDmbkQGhuF3TayQzS4mGaU8qb4NMGfjXLlkA2KFxfhH8drjErI+ZetunN+HIxgxQ0bQua2RgFofgwX73jxug1lxfMi8FezMjRjVflX2S8H8VetIZHUF7Mi2FKuZehytOoiQ3W58JRQRxuNWERLRIXT6X4F2wmJ2Z6fCtAnyIXuedXTMs1ibnlX0xUYb7wOchv0h1UwSZf0zQhDhK3SNQ5sm4vX/0Gq88YoqKzWBhVxuQxApgAsWn8fhGV1WSq4/SJaKWpPGJip9ixBFIt51dhyrQ9nnWRvQdxzK1FsqojF+1GDXVaS0h8jbW5FJDEFsKE4ehEDmFMzJ02RrDirH/UzX68vnpaRdQh2C8JjPs97ZR3ysznxdBXv83Yzm3VxhCMNUTRnIp3ZwR+lyUgpOELkWDRfNhy8TC1cEFejex1nOgmOYRWFd1HTQww/mI3f5QNuztg/MZocFlaG3QaSgT+Lw0RCrA8QcaEs01NDEgIj6cerZRgpnMmnaM1U34Ez2Ny23j9ORb8Mhoilt1h9BIy2p9mZesKEDvihp/otAHkHlqJFSkWUTaBweQ1hHzxETOrlVXgrFSnsge+S
 kRHog4D6
 C6ZgL3YOlXqTxBPpwxlk8RUQHv00R53oljvteJxjUbwuRUO8Bfd+V32RE3fS6/N/ZOS+a429jjtrFgM3vStZQAD7LB3FUSjQ2piyxPBWb+o6i6491prEFQhHYhyMgtcMa7vZZvpm8YqhBj6xVn12jtRLxJ9TeYe1wyf2s/qf6wIfxlk37TDCdubFhsKCGKsAWh8Eve/W529KmZ8V6EvIXAofQ/nzb/rzbDap7SkH8PXx+eOout2IUr5We4ZvAkO3w6c2d8nX84JmcH4C455qzMsBNYJ8OxWn0Gv7B9zTJ53YyObbdxv0BfB4yFyiHHLOkTKjdyXCt9eRG800KgCIbiB2WccsxysBk57akC9J/cElsKdnwQDNVFsVF8JkihfO5Zf9Y16XzhUrLE9BmHGYbrKvJ94b9pO6JNTyZimUB+Y/495iVBgmaesUo+OlhoWDBY5psg8GKB34ufWeihzOQ1c50FMOptz3VkoTaOPD8UqbDEquStyEdeYj7ijJrNFVyT43Vy2gir3JS1XawAhL8xMRAk0kr8g9epezOg4zShkSrgf/021rjXwGLhg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for getting and setting long user thread names with
PR_{SET,GET}_EXT_NAME.

PR_SET_EXT_NAME can be used to set command name to a string up to 64 bytes.
PR_GET_EXT_NAME returns the name of the command name up to 64 bytes.

All args should be zero, otherwise the kernel will return -EINVAL. They can
be reporpused in the future to expand the interface. Invalid memory
pointers return -EFAULT.

Relax the BUILD_BUG_ON() assert for the new supported length: it should
have at least TASK_COMM_LEN bytes.

Initialize sys_prctl()'s comm as 0, so builds without
CONFIG_INIT_STACK_ALL_ZERO do not leak any stack memory with
PR_GET_EXT_NAME.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 include/linux/sched.h      |  2 +-
 include/uapi/linux/prctl.h |  4 ++++
 kernel/sys.c               | 19 ++++++++++++++++++-
 3 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 02cc6f0691e0..25a61f0302a3 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -2041,7 +2041,7 @@ extern void kick_process(struct task_struct *tsk);
 
 extern void __set_task_comm(struct task_struct *tsk, const char *from, bool exec);
 #define set_task_comm(tsk, from) ({			\
-	BUILD_BUG_ON(sizeof(from) != TASK_COMM_LEN);	\
+	BUILD_BUG_ON(sizeof(from) < TASK_COMM_LEN);	\
 	__set_task_comm(tsk, from, false);		\
 })
 
diff --git a/include/uapi/linux/prctl.h b/include/uapi/linux/prctl.h
index b6ec6f693719..7fe4afd30926 100644
--- a/include/uapi/linux/prctl.h
+++ b/include/uapi/linux/prctl.h
@@ -56,6 +56,10 @@
 #define PR_SET_NAME    15		/* Set process name */
 #define PR_GET_NAME    16		/* Get process name */
 
+#define PR_SET_EXT_NAME    17		/* Set extended process name */
+#define PR_GET_EXT_NAME    18		/* Get extended process name */
+# define PR_TASK_COMM_EXT_LEN 64 	/* Must match include/linux/sched.h */
+
 /* Get/set process endian */
 #define PR_GET_ENDIAN	19
 #define PR_SET_ENDIAN	20
diff --git a/kernel/sys.c b/kernel/sys.c
index 6a72c7e644e7..019e64841fc5 100644
--- a/kernel/sys.c
+++ b/kernel/sys.c
@@ -2538,7 +2538,7 @@ SYSCALL_DEFINE5(prctl, int, option, unsigned long, arg2, unsigned long, arg3,
 		unsigned long, arg4, unsigned long, arg5)
 {
 	struct task_struct *me = current;
-	unsigned char comm[TASK_COMM_LEN];
+	unsigned char comm[TASK_COMM_EXT_LEN] = {0};
 	long error;
 
 	error = security_task_prctl(option, arg2, arg3, arg4, arg5);
@@ -2616,6 +2616,23 @@ SYSCALL_DEFINE5(prctl, int, option, unsigned long, arg2, unsigned long, arg3,
 		if (copy_to_user((char __user *)arg2, comm, TASK_COMM_LEN))
 			return -EFAULT;
 		break;
+	case PR_SET_EXT_NAME:
+		if (arg3 | arg4 | arg5)
+			return -EINVAL;
+		comm[TASK_COMM_EXT_LEN - 1] = 0;
+		if (strncpy_from_user(comm, (char __user *)arg2,
+				      TASK_COMM_EXT_LEN - 1) < 0)
+			return -EFAULT;
+		set_task_comm(me, comm);
+		proc_comm_connector(me);
+		break;
+	case PR_GET_EXT_NAME:
+		if (arg3 | arg4 | arg5)
+			return -EINVAL;
+		strscpy_pad(comm, me->comm, TASK_COMM_EXT_LEN);
+		if (copy_to_user((char __user *)arg2, comm, TASK_COMM_EXT_LEN))
+			return -EFAULT;
+		break;
 	case PR_GET_ENDIAN:
 		error = GET_ENDIAN(me, arg2);
 		break;

-- 
2.56.1


