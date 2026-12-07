Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1F03606A31C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JuFUhAt3
Received: by kanga.kvack.org (Postfix)
	id AD3666B00EF; Mon,  7 Dec 2026 16:34:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AAA716B05B1; Mon,  7 Dec 2026 16:34:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9C1606B05B2; Mon,  7 Dec 2026 16:34:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6F6146B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:34:05 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id F06D4A88DF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:34:04 +0000 (UTC)
X-FDA: 85518490008.17.76ACE0D
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	by imf14.hostedemail.com (Postfix) with ESMTP id C8FE4100012
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:34:02 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.dk header.s=google header.b=JuFUhAt3;
	spf=pass (imf14.hostedemail.com: domain of axboe@kernel.dk designates 74.125.82.173 as permitted sender) smtp.mailfrom=axboe@kernel.dk;
	dmarc=pass (policy=none) header.from=kernel.dk
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796679243;
	b=klt/MRZLAQel2LMVNOnD5uUUEByp9tb5qW4q4tr9GP8HH4VyV2WDdt111x9T6WhrjvEVST
	ZNcg7xylrrG9hlm0vKWaIMw/2cRBg5sGsXM/9/HWZgklIYEm8+Yt6mzomS+Zq32/Lh6kf7
	/HwuG+L13KSjPj72L4Gwt5RsVROIGRA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796679243;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=FKLXIOgT+jM1lFKvc8j/TrKxKOMJVLp7JLYSJLUd2gQ=;
	b=8Ga4K034ST5hFAW9IqtwEJWnLHt2n39aAtpH/K8S+OHSocCdT/wdpYupMrssRFO/ZoEus0
	uJ9xj2I4xOi8w/l/zvPbwMFOHDXd0SE/iEZvD/hgkRhMVi7loDit95sl9dmmhXA20rTqLj
	8165+zjSrDNniSogmlE184xTTzHoJLw=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.dk header.s=google header.b=JuFUhAt3;
	spf=pass (imf14.hostedemail.com: domain of axboe@kernel.dk designates 74.125.82.173 as permitted sender) smtp.mailfrom=axboe@kernel.dk;
	dmarc=pass (policy=none) header.from=kernel.dk
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387504e1934so4141453eec.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 13:34:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679241; x=1797284041; darn=kvack.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FKLXIOgT+jM1lFKvc8j/TrKxKOMJVLp7JLYSJLUd2gQ=;
        b=JuFUhAt3G9PP61LwI6ke6Hdc6176b71/GDH5IfgO1j8+jRxv+tyJbtLHrx6EMb1X4N
         c83ncmait99XdKNGXOOCJeUqBuNR22w9v53Vq98NNu87P2N8L0xAiu5Am3oeAv2n3+4m
         jWAGNb+mIf3k8lMHbDf+Vd2xk1IZW5kO1mMsbag162BqyPVhNnwxUtFb+d2RJCTYpc1r
         VXxkCvuaurPnRPiFCmIt6k+Z4vXgQ7Dsc0JxKAGeSzpX0MQjrKGLU7sZmKa5Y+g/h0ci
         pKq7d6Nv9vvY3tZ/Sy/EaSD/Inp/n2LSIOABDinldqByPLjOHzPI2+n2CNhjILzj9Jer
         jgmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679241; x=1797284041;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FKLXIOgT+jM1lFKvc8j/TrKxKOMJVLp7JLYSJLUd2gQ=;
        b=WN2gaubG2qFgNSa2PtiyPp5YgjocK7ZX0xG77vmrrUoWwMiDbMfkvrXeb/+IrvA3L/
         bp3pX7poONrkfyliYfdtvdlKu2AGTGVDf6HIkQ4xxf6sRo13TyTz/dpt/dS9SiPAOtHK
         SuP9hPbScZgwGjS+93qxI186neCnQMQf55ZwzwKGeMf8N1msP/lHzqgn3lraVNCTV2XL
         MR81xQ+gEAAbmA/yc9bXW83c9PIrxzPvFDj97O9C+WKucKHta6tXk32YqTlaloOjZENX
         8K/ZXU/OnGyjWiLXTWACNOvh6ie+4LK7NtwJo5PqEMm1hJTRm8gjmZ1Iog7YOBxzOPhw
         BvsA==
X-Gm-Message-State: APuU4Z8N4IMrgJzrmh8KZT2BU38aU/mjLJOCTdBI4Ri4+9Q5uXaeWgcL
	B6sA++GHjXWNC732fQY3cWTomBWRyJI1LDvZztXwz3P+U39qczZjjWB4pgxGDHRwHArBrACdF0f
	d4QFwF9c=
X-Gm-Gg: AZFdTZfcCBU6wrMQq4ODC51mkaFL7mRovfKRec9G3SYvMAMlEA7K0Wk5SYJM5KzuRx6
	jbU4+Tvg3PEi4HM1l3hUtHNVht94iJWD2uXmJKTLig2oyml8IUoWiqfdqGw+Cjl85m6C5ErrcgZ
	BG709Mhj8P6egANWsvFaNmyQtHqRrENUlXoLkziUxoBvMcJUP13AvixMwe46VrGQKgvJXU1Lih9
	0GGDo69ATFtRo+irDsoFWJ648dtAiVtHv4fPPYKHOD0DvomZ2cS9w1QCDp7NwQNzZ37JN4GeMVa
	fS2FKZOPcyp+jNtXGJbvLjteUgSu3v1URk86IoP+h1QvqlJzMVaNKI0CB7mxM2reQgGLlPKiU4e
	KfGNzJNR3w9kAdSBo3yGGz7OIrx9uVfrzfFwiQxhcUopAQ8mOTQj8XriqjY8jOzSUhOW8Umf5ZW
	SbwlyXmXIKinLRf4KqRYT8Ha91Csme39mtfxQpuPVBCLSFnOqGDmb8V1/TWLhtnNpPkpT1vMtBW
	qxGjzcOluUyywd9LIuQ3Hcs/BK5KKaErdVjbSN1wwSXuBGZjANHKSUkkNyHey/qDgTVgN5UaPw5
	Rpe80C3YoSJAlkV73q3I3DupLpw7wTWg6g44D4feHVgGKh6LoLtkoO8/Ps7aJPfKdpETAodLmWZ
	uZjnDXL6xS9U5whvzic6GQqrszb+pnjET1waKr4AOmlAPXCuR
X-Received: by 2002:a05:7300:8811:b0:386:a70b:75dc with SMTP id 5a478bee46e88-3875212b893mr12958788eec.11.1796679241006;
        Mon, 07 Dec 2026 13:34:01 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm49474938eec.3.2026.12.07.13.34.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:34:00 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:34:00 -0700
Subject: [PATCH] printk: Convert /dev/kmsg read to read_iter
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-nowait-printk-v1-1-c1a082a7bd98@kernel.dk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrDVpZ9GGq4hFMRiSkrZ+EnF3x
 fJbvHdBIM8UoMwu8LRz4MUlqDyDdrRuIMFdMqBErVAa4ZbDchSrZxdngQ1KbawptDKQmtVTz+f
 3q+rfYWsmauM7gft+APq3liFxAAAA
X-Change-ID: 20261207-nowait-printk-2b2067a79617
To: Petr Mladek <pmladek@suse.com>, John Ogness <john.ogness@linutronix.de>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Sergey Senozhatsky <senozhatsky@chromium.org>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>
X-Mailer: b4 0.15.2
X-Stat-Signature: 5q5aug768zfa74cobgcyac7r48j3ko6w
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C8FE4100012
X-Rspamd-Server: rspam01
X-HE-Tag: 1796679242-173371
X-HE-Meta: U2FsdGVkX18UAFyHHrK0yVE7Bu4+fXzRsmgB5sFNU8VplX25CUY0FZM13iz/4UqKeRwJZMmEOSMnC+RlyQT4+gMB3eUaBKU6JWZXInw6LgNH8+1trzYZJkEHDN3FYK9Bu9KtqMPa9zpu2GzPerI7U6a/cYh+HklQUjbYNTrC8TJgvFYOW/fa7oeca+NGjLiSBsPxvwvst9kYxc3k3faVoReXcv1F88EdUeP2j5Y99/IIR8Ka34VNZnkV/0145UaQwHE9S3MNUakp62ugcATLNehFQHdqhpqBdXmsMOngKctIxS/DUlNpWhzDtQ8wPdNtbrTznU4jIZb/Jc9qZpkDgQr38R8hnARB+nujOIO1SXfXn/aNda2+dhYBuzWTLAwo+oppWRlGVLdknDhv2Gq3bc2l6LzkEba7gCfv5QhjkmAtA2pUXeIgMO7cEdEo1Sz+daNmWfen3hMiwS8P71p46VmaFtYU7jpXpIm1QfJJESC2b9Ql4Yv60nzMUdHx0zucTvJisHkTXDTxmYUFiCy74rchFXAqIwMuQAmeKHhcpUrlIH03RWQMyVg6iCdWRu/PbRUTgupxiVszdPIoZJsOpiNUDc+R+nGlvXs6FhNn0rJGMmqmr6hq7d1aSJhSKBw4mUOJ0Z4mfnFVn/B+TCOFc8zQ4UlZVqFtmqbbh6fxolt0SLB0L21XWwlGAK+2Trx46I+ksEkrtLGB+hX9H3VkwhgMeH6HoFUt8PEEbM4Znh+a3QW5MFlz2zE/hTkqYJYyj9TnLLXTA3sv4LlVmA+O1Y2eS/6BNTbPWwEqD3fJrxiMq9VvoTCL1CCPIIlrWY5dzfPQY+hpfqdNfmWZgXTuEjc263M0MRHLlVsMzU9wLwV94ohDq9Yfd5JW04Tt6w4dhK1ahPWEm22WY5u+I3RKk1sSGFSfKHgAsyLjPXGuJ4w2uWs4ON8R0Z8uP2lIkfRGf8LMta7jeG2Q1Tz9Agb
 aA30kcg/
 a3fJnG6vc268eAXc3mGR0AF2bBwm2GHJQg+qLle96tN7FuRPxNU3r+7TijAqZEQdnhafgcWQe4uVCKAu4PEK/OBU1B0EGZPcmoUFepB6cOoGOdyuNoLOHZURjxFlQkNJ5YMTEAvt9EojgWIhL1AV2LkoHJbpq495a7diYDMIMsbmZNRCxGFIxwIh59+/14rUkzj8JYzOg2xHEjTGengJBXpu+RiG67Xf83UPiSeC7IypOYWgYdQyIH9Eepf+eTZm11wCUI4R61Zby0ELhbOaUWqJNocukB8k9vKw2cMRXLqdSZbbuwTVRQAf5l42BVqAUJsIFhyuKtq0BuYRSS0ewfD7lMlPlLhypVhMnxSKNHaBg2V/rWBjLY411IOkZd6EtTsu6POZTOc2sjes+1Cax9mSZQXWrYT0iRQqsD2Zc+cCTHjxhfuz0vWyWjuL8A4xYLE/TcdnfVqPrflW9Jfa7AQV+nV58snVMeiJWbv9wQEDkJLoEFk23Me6Js2D3jdYBcPvfe+H6R2ZizWfsabdyrMRveq/djEmJlksP2sBE7DtQ1kAfVh658TK53zwqnvQScHWnnAfrX9OCXtZvG1ywxqvkbxEaWeLep5B+zmjWpT8e8ZGrVrds4E8EfDgpDeB2P3OMZcsh8eyl6JJwgOtMDETZ5rpLsAjvWeetNXDVVkSYi4LSBY2zXh5e2j6NPS1l4oIc5kP3r+VUdD86Adeh8+Wng2KKER7YOLecvvyCBCWubLG4JolTKW3JrNlRY9fFJ4CL0GA/RdJmFDrO0ASWJ25wbgTsp9k34pvjtIgBLZYybMw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

/dev/kmsg reads go through ->read, which can't be told about
IOCB_NOWAIT, so io_uring has to hand every read of a blocking /dev/kmsg
fd to io-wq. Convert it to read_iter and treat IOCB_NOWAIT like
O_NONBLOCK. The write side is already iter based.

A blocking reader holds user->lock while it waits for the next record,
so a nonblocking read of the same file waits behind it. Use a trylock
and return -EAGAIN if it's taken, for O_NONBLOCK reads as well.

Set FMODE_NOWAIT for /dev/kmsg in the mem device table, like /dev/random.

Cc: Petr Mladek <pmladek@suse.com>
Cc: John Ogness <john.ogness@linutronix.de>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 kernel/printk/printk.c | 26 +++++++++++++++++---------
 mm/char-mem.c          |  2 +-
 2 files changed, 18 insertions(+), 10 deletions(-)

diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 5dbcf8a9909b..280273d45a78 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -798,22 +798,30 @@ static ssize_t devkmsg_write(struct kiocb *iocb, struct iov_iter *from)
 	return ret;
 }
 
-static ssize_t devkmsg_read(struct file *file, char __user *buf,
-			    size_t count, loff_t *ppos)
+static ssize_t devkmsg_read(struct kiocb *iocb, struct iov_iter *to)
 {
+	struct file *file = iocb->ki_filp;
 	struct devkmsg_user *user = file->private_data;
 	char *outbuf = &user->pbufs.outbuf[0];
 	struct printk_message pmsg = {
 		.pbufs = &user->pbufs,
 	};
+	bool nonblock = file->f_flags & O_NONBLOCK ||
+			iocb->ki_flags & IOCB_NOWAIT;
 	ssize_t ret;
 
-	ret = mutex_lock_interruptible(&user->lock);
-	if (ret)
-		return ret;
+	/* a blocking reader holds the lock while waiting for a record */
+	if (nonblock) {
+		if (!mutex_trylock(&user->lock))
+			return -EAGAIN;
+	} else {
+		ret = mutex_lock_interruptible(&user->lock);
+		if (ret)
+			return ret;
+	}
 
 	if (!printk_get_next_message(&pmsg, atomic64_read(&user->seq), true, false)) {
-		if (file->f_flags & O_NONBLOCK) {
+		if (nonblock) {
 			ret = -EAGAIN;
 			goto out;
 		}
@@ -844,12 +852,12 @@ static ssize_t devkmsg_read(struct file *file, char __user *buf,
 
 	atomic64_set(&user->seq, pmsg.seq + 1);
 
-	if (pmsg.outbuf_len > count) {
+	if (pmsg.outbuf_len > iov_iter_count(to)) {
 		ret = -EINVAL;
 		goto out;
 	}
 
-	if (copy_to_user(buf, outbuf, pmsg.outbuf_len)) {
+	if (copy_to_iter(outbuf, pmsg.outbuf_len, to) != pmsg.outbuf_len) {
 		ret = -EFAULT;
 		goto out;
 	}
@@ -961,7 +969,7 @@ static int devkmsg_release(struct inode *inode, struct file *file)
 
 const struct file_operations kmsg_fops = {
 	.open = devkmsg_open,
-	.read = devkmsg_read,
+	.read_iter = devkmsg_read,
 	.write_iter = devkmsg_write,
 	.llseek = devkmsg_llseek,
 	.poll = devkmsg_poll,
diff --git a/mm/char-mem.c b/mm/char-mem.c
index 53ce0034a4c1..f761470939e5 100644
--- a/mm/char-mem.c
+++ b/mm/char-mem.c
@@ -701,7 +701,7 @@ static const struct memdev {
 	[8] = { "random", &random_fops, FMODE_NOWAIT, 0666 },
 	[9] = { "urandom", &urandom_fops, FMODE_NOWAIT, 0666 },
 #ifdef CONFIG_PRINTK
-	[11] = { "kmsg", &kmsg_fops, 0, 0644 },
+	[11] = { "kmsg", &kmsg_fops, FMODE_NOWAIT, 0644 },
 #endif
 };
 

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-printk-2b2067a79617

Best regards,
--  
Jens Axboe


