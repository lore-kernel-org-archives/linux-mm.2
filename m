Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F373E606A321
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 01:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=OgcjLutO
Received: by kanga.kvack.org (Postfix)
	id C87336B05BD; Sat,  5 Dec 2026 20:40:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C5E476B05BF; Sat,  5 Dec 2026 20:40:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B9BA56B05C0; Sat,  5 Dec 2026 20:40:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 83EAA6B05BD
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 20:40:04 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E15B712071D
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:40:03 +0000 (UTC)
X-FDA: 85511852286.15.8763E73
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf17.hostedemail.com (Postfix) with ESMTP id 4CD234000A
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:40:02 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=OgcjLutO;
	spf=pass (imf17.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796521202;
	b=FAP2aoDxyLbXIp8bJhHdRUSr2lb74cI+L9Uac+LmzlJmBEhUi/wIxkq3CYAxTIhJsi3IJv
	ZDq8y79jMR1fH+2PC3c+Fuf5aKnop0ZCBHOR2lXAqLb/ghObfEhtUuWk/6ujs6AFGiWRG6
	dP1c/jYAg8cTcvfQroKl9zyDYPOtDmo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796521202;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8nwZ7lgvZduCAXK0KXM/ldm2v+qB1bSfFB1rvOpKPFs=;
	b=YiniRFt+SxTuSE2q7xzAmafpKNY6PZfff5cwe+wN8RYkdobClWDcKDK+B6R0uL9azfk9Te
	NvIjLU7U+UBkUtXlS34jecQ0CWQd/AerYjauT4Usa2UXolILC5II6PSItlMlD0JMBGy7Kd
	lCS8PjebiJSC2hI+Jsl7+1qmechzbIA=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=OgcjLutO;
	spf=pass (imf17.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=8nwZ7lgvZduCAXK0KXM/ldm2v+qB1bSfFB1rvOpKPFs=; t=1796521202; x=2111881202; 
	b=OgcjLutOjwSB/Q+bmsPb4ESF03VKlPlvVSx42zzpCWH2WsWuSZoPiAlZkWh+GOjADVENOwNZNBz
	taDOcDJeofmpCRGVoWfYoRy7pLcqLECuTxaZXplhN5LSmL1WbHdnaslIuHCAEOosNJ/3O86Ufyv4+
	Sxn4mS9BsHaQRUfp1WwwpHLVQ8nZzoSNNhWib4NERd7e3yF5Grf40gqPrHStydf9Ptml/+QZXRGzU
	ZXorJEiuDejLc78wmrtUrmA0N1laGxvxujOhc/57aulwbBghtpt/5pmKFIRcEMDyXnL19b70hogY3
	R8WLreNLhjaBSoFumn5nDdg1xeg32tIQgmMA==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xa1EL-00000002awx-3p2e;
	Sun, 06 Dec 2026 02:39:58 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Sat, 05 Dec 2026 22:39:20 -0300
Subject: [PATCH v9 6/7] prctl: Add support for long user thread names
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261205-tonyk-long_name-v9-6-98244983d8b3@igalia.com>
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
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 4CD234000A
X-Stat-Signature: wxz8919oht1xyjjzhxg339jw8kfec5op
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796521202-525390
X-HE-Meta: U2FsdGVkX18IQ7wLLQhhx1ijVyjDdUgOr++VR1KRo5pQGBVZDsT/YceLl96KZQnmWHuIH932e5LIW9upg8TfaNfVk6UWQPE6Z3FgteG4hToK276lSmx4oQ1CNdHKY/UyHdwMFbM55qiIw46GRO0Gk5mtMSFUylaQrB6x9uEoJ7V86od+Oibc0MAnCuEAglaSueNZ4p89wNcwuenVg1hhP1dE465BrHaqDZ7jtLuHcoSZFpQqub/uDNIUEeKMb0HPfLGcgbdacN0nzAWaYSVYuSVeq25DQBfHFiqnG2zMQfgmizWFLmszOlCw7g0NUZ1y85V3Wswau94Woi0gEjLaLqM7rJ+GiYBV+z44UchMK4ZShz4F8QUBAPAUKNt3xW2nwEML8ZetH4pJpWtLzn/ZK/qDmnIGfW1emGX8DFWc4uXJcKdtxC/iNO57x6TWBAG2YOVZ47kTJ/6k8jqqIlt9U5uelwmBbzLpDPgkr7HjNib/MVB8YXe1Svp0zIJImy1uqlo1HK0od0WQWKN6eLhgEwR0SrHnckA7+eT1W7BDfC4J/LtBTjYKtC5WRziKeZnfJymMId95YrrwaPdf6vpYSas/FWEOwJS+dtWRpKx2lI01ualikMMrFIMQD9rO31L3aFhD2jB6dJZPTqalJ8XG+mCtwgOosot4NMoy07KZVwwY/xmoX8qVJHCVJG0tyT0Iv8vXKu7pjZR37T6ydxshhtn4lKvLFvuD2zYGxJHCSKorVzOAkIw6JWYBhov46svip09EUpRa5fHgKnBFWH9RfBxeKBad2VBEps0aEXiqT9OVhSvoEWCgGEm6lRM8rDUVdQudU4SvDh8FiOgXPjYnvy0IyovTMKsfuJfGJ5gbsPKhm1OlX3IaTf/GXkDdIGyRFIoGfYABI7ap5ZXDEG+kK0OVvlbc8Jski02EbSRgCZybLluY2+8QewJK+FCTgaGWVvahWThHvNTANxEkh05
 V71bROXF
 Fx8SP+h9e+RW19Nj8RVbMjZNWwqBJW5zZnYDjsYaAxiv3yTq4DpIZE+JxCh34KY5NHH4TK6tBHnFaxL/PzvnuPR7e4r6GSR/F2qV23NTQPi4BS0cXy34pIqzU4zovLdaQXfWb8B/j04MYe+0GvsLpH9sun+5Ragdci8rTl7hcIBp/iMPCZ1ryrxoBaDAD62Q1ilbSzqv/tjuAU/bDZdAAGfDsfEtAZ6F/DlQIM5m4CeEpIrqCXPnY+F5EBsjTB+YIQnZtsqmoci+p0dkf2jFeZJiJOjZ0eeFfSHSlALVBOYHSOsxy39p0c2LQRl64We/NGa1SlcrpZBrl4u+6L7crszxTDGeVxTCXEKmIOLAnFj3OlSLsl0Ra3xazcJRGewdRe4ZJLM8LseYsosEYVnH1z080kJX+M3VSs170JDhgu/vHfxdtys5B9PUCwRoYNMB+pkOEgIFZiIOB/9ZMMplqIsqQeUIIL0OxXtEy1/fD4YM8dFishIVL/Ju8U1UZ50V8U2HxUjkmexCvjCjrkoquneQMSQcFbGmOOAKfu5Pnwh/H5EJOFQ2tLLaBfg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for getting and setting long user thread names with
PR_{SET,GET}_EXT_NAME.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 include/linux/sched.h      |  2 +-
 include/uapi/linux/prctl.h |  5 +++++
 kernel/sys.c               | 19 ++++++++++++++++++-
 3 files changed, 24 insertions(+), 2 deletions(-)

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
index b6ec6f693719..b536c2fe382b 100644
--- a/include/uapi/linux/prctl.h
+++ b/include/uapi/linux/prctl.h
@@ -56,6 +56,11 @@
 #define PR_SET_NAME    15		/* Set process name */
 #define PR_GET_NAME    16		/* Get process name */
 
+#define PR_SET_EXT_NAME    17		/* Set extended process name */
+#define PR_GET_EXT_NAME    18		/* Get extended process name */
+
+#define TASK_COMM_EXT_LEN 64
+
 /* Get/set process endian */
 #define PR_GET_ENDIAN	19
 #define PR_SET_ENDIAN	20
diff --git a/kernel/sys.c b/kernel/sys.c
index 6a72c7e644e7..e8867a276752 100644
--- a/kernel/sys.c
+++ b/kernel/sys.c
@@ -2538,7 +2538,7 @@ SYSCALL_DEFINE5(prctl, int, option, unsigned long, arg2, unsigned long, arg3,
 		unsigned long, arg4, unsigned long, arg5)
 {
 	struct task_struct *me = current;
-	unsigned char comm[TASK_COMM_LEN];
+	unsigned char comm[TASK_COMM_EXT_LEN];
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


