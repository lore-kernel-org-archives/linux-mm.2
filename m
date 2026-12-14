Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A808D606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 23:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gu4QJXDK
Received: by kanga.kvack.org (Postfix)
	id CBFED6B05B1; Mon, 14 Dec 2026 18:56:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C97976B05B4; Mon, 14 Dec 2026 18:56:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BAF366B05B6; Mon, 14 Dec 2026 18:56:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8FC736B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:56:44 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2D5E41A0265
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:56:44 +0000 (UTC)
X-FDA: 85544251128.09.131B39A
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	by imf14.hostedemail.com (Postfix) with ESMTP id 12295100010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:56:41 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.dk header.s=google header.b=gu4QJXDK;
	spf=pass (imf14.hostedemail.com: domain of axboe@kernel.dk designates 209.85.215.180 as permitted sender) smtp.mailfrom=axboe@kernel.dk;
	dmarc=pass (policy=none) header.from=kernel.dk
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797292602;
	b=MF38fpvx/4bA/Apf6mz+I8w/7pTNeKCOs4jLjtLZXdV29yOxNeF2BB9FtlOycxR2cqyz/J
	GqAWZWylaEtVNzFAXXTRvVKWQyQ/DECAhOktL7x11bu4K/yY/YTO+Epw7ei/LD0wOg8Z7Y
	0HDPzU0SiD+D/6O0VhahN0UApiEvfTs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797292602;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=MmFcMy/h0otG2xKbRGaD64TfUH9BmySykucL2oWzMGM=;
	b=ftB5+HtEQ5SLViO9ZCmGAAKe8UoXOZw98qGjbtGkHtLODyjSuxHzUbipLK97K8X9EJfGWv
	KH7X53vLx+eZiGWJfJnuxds3wjcf80nrh6iRnsMPhuOLHaJcoLkeMcST7C4DRo1YqHTmte
	8HsPqYQieDFpq3HgFjngUcgUsMT4dVQ=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.dk header.s=google header.b=gu4QJXDK;
	spf=pass (imf14.hostedemail.com: domain of axboe@kernel.dk designates 209.85.215.180 as permitted sender) smtp.mailfrom=axboe@kernel.dk;
	dmarc=pass (policy=none) header.from=kernel.dk
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so38977a12.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797292601; x=1797897401; darn=kvack.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MmFcMy/h0otG2xKbRGaD64TfUH9BmySykucL2oWzMGM=;
        b=gu4QJXDKRRFf/afE8NDMWri4n9s6GYah2uwgtJedu7L10OT5aaotQGqDjAY6rd3Sd8
         kSk85gPRQanZK8KP7K9zJFGE8gXmPUK0Igm/oW4KSVHxC6MzUDl0qHHYWraDs5UbsGdU
         opMSimrg0JOBv7wV9pC93UVAH8jLWqsD7NnVBTgHMiwu5sTGTo6iFsleTUdyfa5vf+D5
         AxjXi73Q/ciU0EPgr5qqtr36EgQ6ICowtmuAsSZOh/qfFVD1ki9tlKnjOyUzhJEs4eeN
         dvl4ADSAGH0OBynPKPlR92pUIfnJfxib9EIPm0ZCFYbeSbhChk4kZzBSutN+dbtKLtYA
         DssQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292601; x=1797897401;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MmFcMy/h0otG2xKbRGaD64TfUH9BmySykucL2oWzMGM=;
        b=Do6amk3I9oIjFxbRi31C45cNs+EgWwiMfqbOegOOROB0uMFg24YW4kvVenlz76gnyc
         cN4erTTDDwkwZ/ef5hr/HuhQMYTVwTAnsurj3nbt6xTUgBPSN+YZI4PFe4MRFFP6/yJL
         P04iSnOL8/QyZwrYVaImOh1puyYoRVF5ZWvYSTpAZJ10GIDlFU441sOBn49DVRmKaIiw
         KdwFCDwyRrOoSXISgIMXoPjnxW93e4CiGoXTYbn8A2lsERMi1vw05nCftvD27S2zEcEH
         Ctno6u03Y+9bQgdY86u6aygVFaW8rmAGrCN1IItyHH3q1G25EXXwBmOSp8ZHIToYdHAg
         /G0w==
X-Gm-Message-State: APuU4Z/IwYtnZ+BXEcs/eEqWTu7G+0YrKs76fKURFCXxmIaixWCIFFbA
	jmyr2a7SACtWnncxENGCunW/aHdOQIf90MQkERVJp9z0lW59dNBAv2zVtKf/pURwZE0=
X-Gm-Gg: AZFdTZd1MJ11Z6RPQu2cTZ8OtjtlB6VKqPcxUqKuDF41iWioN4VEFsF254QvOcdniUr
	t4283ImKP+CTsl0N70cBLHiv1//Hen2kii4C02Cuz9w3ABz1PqlIpI0UNmPTAKkvv1ZTn2/c9/i
	ueaCGq62EHJFihavy3J/kR6GDZvoE0fl4zixCF3q/xl8Ydut7hC9WFr6lH29Oubsc/8OIL4wuDd
	9j6QT3pIfv6hafmrpxDqK2PwXwBoYC8Kt55wY0aHBiWjJzB0vXr64woh7T4VSNaY0trKm31h9FD
	jTeQRuytkOi364sEmRukHTCOvjaQK42pEofFbAMjxjZ3FaGg/mvedgLJNsvsGOG3JgrV7Vt5AzM
	xH7nqCY5Xdc9uHAO5AUdjHl04xFhnIcu6rIZXWe8HuIeHJ0cFLfUxXpgCivLNLx6QDsRWcry7sQ
	7FYLBRszNfAfG7QoFh+KugOISWz4xO2IHMX2gQoiv4llbo+Xib6dOfAb37AJ9mlAh3Up950sGtb
	9zRBSKPZKcZQ+q3bWuNmk7S3eXBSp6WFkJFx/YBWpAF3iC3CcCqev64YtPWu54pSO8hcg8Z1vIU
	CRX+/+eSCyLddJmFvZKiRW7XZlowm6AbzzfdSnwQO2GfE8WyA6vhTK9hXj73H1mNUvoQlExVzsw
	+rkuxrx1HcmThBLsL38l+blahhazQrc8JvFXtG97G9oteR2jm
X-Received: by 2002:a05:6a20:c919:b0:3e2:7225:d14b with SMTP id adf61e73a8af0-423429f6beemr7171828637.72.1797292600548;
        Mon, 14 Dec 2026 15:56:40 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c5fa00ebsm149200a12.27.2026.12.14.15.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:56:40 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 14 Dec 2026 16:56:40 -0700
Subject: [PATCH v3] printk: Convert /dev/kmsg read to read_iter
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-nowait-printk-v3-1-e9662221de8a@kernel.dk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBQFf4V0bQ29IgVX/odx0cdVKqaQtlYN4
 d9tcUNMXE5yZs5EPDqDnhyKiTiMxpvBJthtCqI6Ya9IjU5MoISaQcmpHZ7CBDo6Y0NPQUJZc8H
 bmnGSnNHhxbyW3un8Zf+QN1QhR/KiMz4M7r0cRpZ3/9qRUUYVE2UDgkvdNscencX7VvcktyOs7
 fbXhmQ3kilAXalK7df2PM8f8V/3C/oAAAA=
X-Change-ID: 20261207-nowait-printk-2b2067a79617
To: Petr Mladek <pmladek@suse.com>, John Ogness <john.ogness@linutronix.de>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Sergey Senozhatsky <senozhatsky@chromium.org>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>
X-Mailer: b4 0.15.2
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 12295100010
X-Stat-Signature: eofqabsw9baowbio8m83w6xtwezor9pu
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797292601-839447
X-HE-Meta: U2FsdGVkX1+yeVNIC4446GliNx60PghXXkhfBes6h22uw/2TwM7unkJeBTb3p0EtRCyXVvLA+UAKwp7Qh5jGH4hAf4WvGUBVwFgaCzB1cdexYFapSzT8pDmG4wdxxKSWQzvYZcmbB2374kBLS9DUbZO0h56nWkUvr99Wxy4lXwRQChC4B0l8LKqkMMWkQgbI1WqRD9XQxgc/pDXyG6qcCSLGuzioe+bCyy6IXY05tNhddZWnuVXma6Ii/F6JgJBTEAD75r/1SJsCMCbOu2QMNAO+4NLyRrP07dFSjLeOQl3ZZ2YkzjRb6vWOSZ1xLqruG3vz0RZc1HNQNlmDht9pjFNPQJXCQte5vaGBYXcxgqYSJzDoU/ANOcj2rujNRE062uL5X9O3ZhY5HBdxeLrySZcujQV9vD6weCKOCegKmvz5Tf369HbHer3drxliRGUk2CKmfVzbDVX90Z67cWmIo1Ttw216fcXQqKlKd06SLYpgzi7wsZAoRodW5600fU2/MD9z4LxE8ZtthIHQklbxMqbsE/n3qXQ+TPvxbzWe/tZa4hpESzaD2o/n3opszjUCOIEZ9Gt9YFpBZxWSIPwiu877Zg44R+JalxcMaWYETygkfzwVttZH1ecXV6tiDMCqnfuhj619M/d4CLZuYXeEQGsrfB1nPjRRNcUGFh6Ihi+0jVzgiHaTUwJ+t8jhFiIV6Npb/mzCrCu4fqU/f01LE9WnPOY9Cyk7DUNp4qlJeb/AxJCLCZpph4ypPWbxH38auhfLvX2dekg7cGta4W9o//IlMnvaARYd6pyoRKV0XrVfUHRC1qWf6URLhyxlUHsXe7zQwzCCvtzk6aIbV4wRMYmA8irPv1Ss3yxMGolyTi1S1md7+yg414aaPlUS/4DSHNzttFjfN/4BPd0hLE4anJKpwFDILykMgAA1PCK87TyA2DPy4IbQh2HHXWVtpfuZy99VTE66fnWX6sIcbxh
 iDYzrAE/
 9iiN/jTxk57oE5SGuctoBwsGb18O9Umdy4K5NfkWZs850y3d+zOhOMPuemT3dsxPZkcMmyL7/nX7qicRT+9DztBZuHl48M2+zJO6MMe3jjrOQzEw2wRgyPk2mOwTGLcsLVGFwTa87+V1Yl9bBqS6mKzMV3zBK9YpIdtuj7WX6gnTLfQ4ylt58WNw2dPStO7cJy5Q+QkOPHyM9H/Q5gMYhCyugPkv7PlvYtbNeP16bNqKdCJMHzl9um69EnyrVs1ZLBoh7BUaOY2luCkdIbfuIfyVg2Jjk4iK5zm0ZYedxj9W6PciB7Mq+ktctMlZF2oIJUZvlHRmKIau8r1EtlKGr4UDJrSQfglS2TFwoHqx8F2Rpcwlv7LvCcZ/cgcQATStJDhd+I5a+9GU6u/s5KLNeuIJBaOULLuyxtvqOay4XBMmSqIMoYCdwtytgZVYB7fk+07HszqQxOYqV1D8rLnKUSCCeO0HaDoe1xHK7vqsqrCjJddMtEo+xHEByYcs95J0j8ncWpRmU165fNJdPjB4PXVGKMWWlnWce+zowz2v5NIv/asoOQHtjKgN95d4rz2YX8rQS34xNgm27zd3TiH+FJTfx8TkOkVA80DMSBWhkXF5ZMusZqO0CGUs+diJvypdOSJ1gpwEZu9v4hqDcRhII8lwHSEj02mBRnPBlzI+JRghDPdWdMG5Rk/ZlzTpZqT7B6Ak/+WPtBW1HH4SqA7rHMy28Q5VldrZKmAGadJiDM3edscBj+oEmPyKH4LHTF0YtXs7eYK6vX4e2wMtVb7YTKMKcUr7AWq6T2cFo9B65GeRkKoF6sPYTJqexyvRk6Ip0eoUDDnU98jS8FKyc4kpTRr7SUpExUmtGTfC1XKDBjO5uObv7bdQSoJKBxV6IR4XiOfHF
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
so a nonblocking read of the same file waits behind it. Drop the lock
before waiting and retake it once there's a record, like syslog_print()
does. The lock is then only held while a record is formatted and copied.

The record is copied to userspace with the lock held, and that copy can
fault. Do the copy with page faults disabled, and if it comes up short,
drop the lock, fault the buffer in and start over. A read that fails
with -EFAULT no longer consumes the record.

With that, the lock is never held while waiting for a record or over a
page fault, and an IOCB_NOWAIT read takes it like any other read rather
than failing with -EAGAIN if it's contended. poll doesn't know about
the lock, so a read that fails on it would have nothing to wake it up
again.

Set FMODE_NOWAIT for /dev/kmsg in the mem device table, like /dev/random.

Cc: Petr Mladek <pmladek@suse.com>
Cc: John Ogness <john.ogness@linutronix.de>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
Changes in v3:
- Take user->lock for IOCB_NOWAIT too, rather than trylock it and wake
  log_wait on unlock. The lock is no longer held while waiting for a
  record, and the copy of one is now done with page faults disabled,
  so it's not held over a fault either (Sashiko)
- Note that the last part goes beyond what I said in my reply to the v2
  review, which was to just take the lock. A reader could still hold
  it over a page fault for the copy, hence that's handled too
- Link to v2: https://patch.msgid.link/20261209-nowait-printk-v2-1-8b1c2ed4c4c5@kernel.dk

Changes in v2:
- Don't hold user->lock while a blocking reader waits for a record
- Only trylock for IOCB_NOWAIT, and have the lock holder wake log_wait if
  a trylock failed, so -EAGAIN isn't left without a wakeup (Sashiko)
- Link to v1: https://patch.msgid.link/20261207-nowait-printk-v1-1-c1a082a7bd98@kernel.dk
---
 kernel/printk/printk.c | 59 ++++++++++++++++++++++++++++++++++----------------
 mm/char-mem.c          |  2 +-
 2 files changed, 41 insertions(+), 20 deletions(-)

diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 5dbcf8a9909b..9bf06197d27f 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -798,25 +798,36 @@ static ssize_t devkmsg_write(struct kiocb *iocb, struct iov_iter *from)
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
+	size_t copied;
 	ssize_t ret;
 
-	ret = mutex_lock_interruptible(&user->lock);
-	if (ret)
-		return ret;
+again:
+	/*
+	 * IOCB_NOWAIT takes the lock as well. Nobody holds it while waiting
+	 * for a record, or over a page fault for the copy of one. Not
+	 * interruptibly, as pending task_work isn't a reason to fail a
+	 * nonblocking read.
+	 */
+	if (iocb->ki_flags & IOCB_NOWAIT) {
+		mutex_lock(&user->lock);
+	} else {
+		ret = mutex_lock_interruptible(&user->lock);
+		if (ret)
+			return ret;
+	}
 
 	if (!printk_get_next_message(&pmsg, atomic64_read(&user->seq), true, false)) {
-		if (file->f_flags & O_NONBLOCK) {
-			ret = -EAGAIN;
-			goto out;
-		}
+		mutex_unlock(&user->lock);
+		if (file->f_flags & O_NONBLOCK || iocb->ki_flags & IOCB_NOWAIT)
+			return -EAGAIN;
 
 		/*
 		 * Guarantee this task is visible on the waitqueue before
@@ -829,10 +840,11 @@ static ssize_t devkmsg_read(struct file *file, char __user *buf,
 		 * This pairs with __wake_up_klogd:A.
 		 */
 		ret = wait_event_interruptible(log_wait,
-				printk_get_next_message(&pmsg, atomic64_read(&user->seq), true,
-							false)); /* LMM(devkmsg_read:A) */
+				prb_read_valid(prb, atomic64_read(&user->seq),
+					       NULL)); /* LMM(devkmsg_read:A) */
 		if (ret)
-			goto out;
+			return ret;
+		goto again;
 	}
 
 	if (pmsg.dropped) {
@@ -842,17 +854,26 @@ static ssize_t devkmsg_read(struct file *file, char __user *buf,
 		goto out;
 	}
 
-	atomic64_set(&user->seq, pmsg.seq + 1);
-
-	if (pmsg.outbuf_len > count) {
+	if (pmsg.outbuf_len > iov_iter_count(to)) {
+		atomic64_set(&user->seq, pmsg.seq + 1);
 		ret = -EINVAL;
 		goto out;
 	}
 
-	if (copy_to_user(buf, outbuf, pmsg.outbuf_len)) {
-		ret = -EFAULT;
-		goto out;
+	/* the lock is never held over a page fault */
+	pagefault_disable();
+	copied = copy_to_iter(outbuf, pmsg.outbuf_len, to);
+	pagefault_enable();
+	if (copied != pmsg.outbuf_len) {
+		iov_iter_revert(to, copied);
+		mutex_unlock(&user->lock);
+		/* fault the buffer in without the lock, and start over */
+		if (fault_in_iov_iter_writeable(to, pmsg.outbuf_len))
+			return -EFAULT;
+		goto again;
 	}
+
+	atomic64_set(&user->seq, pmsg.seq + 1);
 	ret = pmsg.outbuf_len;
 out:
 	mutex_unlock(&user->lock);
@@ -961,7 +982,7 @@ static int devkmsg_release(struct inode *inode, struct file *file)
 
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


