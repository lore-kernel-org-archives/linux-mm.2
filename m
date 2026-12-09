Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 516E0606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=t7V7TQUY
Received: by kanga.kvack.org (Postfix)
	id 787106B05D1; Wed,  9 Dec 2026 13:35:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 737726B05D2; Wed,  9 Dec 2026 13:35:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 626F46B05D3; Wed,  9 Dec 2026 13:35:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3B1986B05D1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:35:13 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C6EDBA7F72
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:35:12 +0000 (UTC)
X-FDA: 85525296864.13.582CD66
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	by imf17.hostedemail.com (Postfix) with ESMTP id 96C5440017
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:35:10 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.dk header.s=google header.b=t7V7TQUY;
	spf=pass (imf17.hostedemail.com: domain of axboe@kernel.dk designates 209.85.160.48 as permitted sender) smtp.mailfrom=axboe@kernel.dk;
	dmarc=pass (policy=none) header.from=kernel.dk
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796841311;
	b=nsRM7SwTj+VR0HqXqmYQ5z7U4QC5MSao52doQuz5qqzcv+c9Kv4y666kCe/rRVLP+ed5hR
	BOG4pXgLxxngJAEM4F5p6GuXwPP/St5J2AhYRutA7HbGuwe4NbHIMkEDl0ccmQinoke6Fv
	0fY8HbTPHoCpXkNdZ2lyprGfXlKZA6A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796841311;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=RAHblY9EAroBjZkIlVUi1wONLdnpkcnN4Gi2igtpXLw=;
	b=QI7WWotQN6L2CuBn6SafDrbRDCrpiB+rn3qtbq7s9qcQaDn4HQg5bFgPZk9Ol/Vg3QLqld
	yM+fjLWOYIFdx5tVnd8fuYn+GU0SFGAM5l6rt1ofPaXc4LZV1zWLTUIy4n4dj7KgoX3BV7
	NHkjINJeD3c+TUJXgsZp5y4uA7AuJtE=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.dk header.s=google header.b=t7V7TQUY;
	spf=pass (imf17.hostedemail.com: domain of axboe@kernel.dk designates 209.85.160.48 as permitted sender) smtp.mailfrom=axboe@kernel.dk;
	dmarc=pass (policy=none) header.from=kernel.dk
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4a77761ff8aso820729fac.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 10:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841309; x=1797446109; darn=kvack.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RAHblY9EAroBjZkIlVUi1wONLdnpkcnN4Gi2igtpXLw=;
        b=t7V7TQUYJwjwQH2fuFla/OOqke5zASsdNSbSXxcy6q6QQFZYJJBntyEr1sRRCwg3bs
         Za68Tyi/HEvDvV9SATROBCYQYgf9yGAY157DOQSTARI05KFWbEwV/Vq0IBzVcYQYX8qF
         lKKENPaltTd+ybBpgLqji6VWHSLRafrwhUwHfryoJ7ZP7vrHSVa//0+BkwCMB8eawhio
         L1nhAD/hQ8OGWX49LmHRPk9Z3/3ioVsTaeCGlbuUhhyrMkeJHJrV8qdbMKBwzSzvUNTr
         lbEd2etUT1xb+frQuGWzP/NS2mbldmrSqnWk63mOOYwHyeA0xOH5O9NzrXSRifn9n/H3
         kjWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841309; x=1797446109;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RAHblY9EAroBjZkIlVUi1wONLdnpkcnN4Gi2igtpXLw=;
        b=GEmFHBAZXF0qBY6WT75jbWjyjA3YOqeJmDHMf4XV1gkvak66FqvMlHkaFLutksiyyD
         blOvQEZMjH9S2qp0Blbk0AcY6JXC+VmrlPl7ZBqAJG0CaKURBVloAwcvg/u+/JjXhJAz
         9+NCxV7RVYIAWSCoCiBLE/pE1uTpm3SVYgiVeLlJzrPBsz64LizP646gSO2COZnDSjZ5
         xulot3LMeyABst0v51pDKnOwaZYL+tZocX04bdW5T0zux1/oVjYZd0xasL2j75yOENGd
         PPJs3HdzTJSdHAuDYyxCQQqMcAz7NrF4ThR1KNdQ2pJlNad4VEqo/Uih9l28gz0watL4
         DoeA==
X-Gm-Message-State: AB4q+uED8OhiSGBSlVTNhDg3fkF84oMvfEvAjiKnxF6QpRTP8GkdEKgV
	Vf7mI2pfXjrpFPw2Zf/DOgAG+zwDgmGakwLlSxiwWqnKNMZXbfJcadg8SDZhLwDLpPw=
X-Gm-Gg: AZFdTZdTm2DTwVnMylgOt6ZBw2xm/GfHREK6L6JeICr1bleRkRB6CaSfs9SnOm9XoqQ
	E4I6QGohl3nADkRVGb2h5P16al+Hfhtu655D9PtkcYeGVQzXhhrP8Ja2Bx7xxSpM5btmT1D1rg4
	y5SCc83NdffN8zKcHaTSwUzSk90hMyr7PY5L4pl7fSzCUm6bvMfsUSyjhAkcucN/qi8adrAzp7V
	dRBQriX+4N38C6Gph0O/o5IoSf2Rn3oinq+Myf597k5dFm7JQbKLeHQmuLfhe+BCn+hWb2h9hoA
	NselWLgHNfRvx1Lg7krKxqLY4s1ff5rhJmT5z212+iBYnuliLa8y+N7pOlbwnlLWa0InzvPQhOA
	k45wyBZAV2ERGlT34vl8Gwxls9deQDCsGJkgg7G7kPZ+l4a24MbG3CFztomkEmEcBJPq3mxbeE0
	gfS9X7A0A5epYDAZ2wglGaICpaZ3dY+BIg/Hkfxz2p5e6Ybc63heGQCiBoMxAdi8FI8AP8AahNj
	vsz9SkJ3/AiuJOCE/X08bKSpAzdHExJtmnk+u+njAzBnpGU6O8JGG9HSZUwQivDPLwGdDPx3Btl
	a7io1oEzvOOc5w69KaGuioKokaOgHKqn8F+XH5V0ADGVkfMaGAICfKRS2tKvUBoWOK4j+jHbYKB
	bsjxhuJmqn50bL5/BhLQH8AAT0PePViIakuqcJlWv6F91fKM=
X-Received: by 2002:a05:6808:1496:b0:551:a229:c8a2 with SMTP id 5614622812f47-57f93f43dcbmr3252841b6e.64.1796841309649;
        Wed, 09 Dec 2026 10:35:09 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f960542desm2302792b6e.9.2026.12.09.10.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:09 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Wed, 09 Dec 2026 11:35:08 -0700
Subject: [PATCH v2] printk: Convert /dev/kmsg read to read_iter
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-nowait-printk-v2-1-8b1c2ed4c4c5@kernel.dk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CMBBFr0JmbU07CwquvIdhUegoY01L2ooaw
 t2luHb5kvffXyBRZEpwqhaINHPi4DfAQwXDaPyNBNuNASXWCqUWPrwMZzFF9tkJ7FHW2ui2Vhq
 2zRTpyu+9d+l+nJ79nYZcIsUYOeUQP/vhrIr3rz0rocSgjGzQ6N62zdlR9PQ4Wgfduq5fPZwUB
 7wAAAA=
X-Change-ID: 20261207-nowait-printk-2b2067a79617
To: Petr Mladek <pmladek@suse.com>, John Ogness <john.ogness@linutronix.de>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Sergey Senozhatsky <senozhatsky@chromium.org>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>
X-Mailer: b4 0.15.2
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 96C5440017
X-Rspam-User:
X-Stat-Signature: f63p6hhtbm61jbh5hzjuo79ornc4cci4
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796841310-955951
X-HE-Meta: U2FsdGVkX1/v/NkVgS9oqqseLzfSiIkWbgBvBKX4V+Yhv4I+FInyX9CH58UuhyD7Ex1CM4mqZmfzwZWhlHfkUg1fjVUD3UKS+yChBhuItxIMAK0v3JJa3zq9QrE2PCzmZYasTj7XrA3YWYMrQCJhGeeqY63/8RLGiw4lsx6o99sqbymKvYAPOYJvs6Vq4u1grvNqfn/ylTc2YxEG206wGiQ4eMaVlOFVdTNSzJy7FJUh4JVpGPSqRNpjp02DBLjxM59g4AppROht1A94iXWglJyB5ZXOxZGhBbOEJJ2knPkPTlh9sKPHxZIFHdBeC8orzKcyRWEhryKCJ0lq6ZGaHD8TCv3WCcqymOL/BAmsf/aBYebx5jUZZo2hu4DLQSM0QgspuDmZlRfVRHDqwby8iNIw+NtKw3PYBFq7hrOoZcBwrLc3JTiVd17nFK+rAA12Rcz78Wwt89F7MLRwiR9r679u6QW9P4YlUV5ivwoX3j3tuUSGlYw2q+dFtqravltff/rq0Kz7yqSlUjaSHOMmr65KylMaNK1JpJhEpNsOr4u1POHZSCcfOm6Hf9edQd19mZGnpXLrdi508GpTT7UkwQf6ZJZrsuQ1gA0n9d9qQ5nIXXwer+YodvzA1HqE9vFUuYVflnn9xqsD8nb8/bUwvnGQanAfZuZiZFcPXJwsGRfKf43wtti/q4tFzIlbpG3p2z2tbVirJuF2yDqscr+7S52XsH0cmYmaCyg/TuGIZK2a70HzYoqALEKXVYpn0djuBE2iM4RJKtxrz3rB014pYSapg/UeZcO8KwYF8y/LolqQuCjLPibBv7QydIWwM0Z819k8iYwK/8jJdgYBFC/ugY1/ZXEOiSpiP5kE4mZkd5eiO7WKOlS2lHsfE8caWM8PcNEf2ejvomJw4qDJE6sUyVlfQYP7faYGld0ijcqKMW4wBuCu+QDJRDvFUa/MF2yGe/R3gidgYLoPxpKeoyL
 prIZAh9H
 o5E15BIVhEthKAan3ulR/NEyiB+7BU/vvUmYRDv7wl3FyfamM0OvcT54cVUnPiES2FQ0FeeWw5xxPuyvg5H1zqg1LgBa2jabfgMUhEWCMb89AjSu+gpwlsC+DXYakr/bjJFAty3vQohFmy5h3R1W+1CYWKPh4ob0KRFALbhTjGR235Uq49txwliFYNT8ChWLZWhCaB1lD91Fgzwu+8EVdTfllhgO1gquUtLBYqmkZcfpChByefkqa82pCVLndQLskFnS0E4S9wU/GswsXbVLv0lvG0hqC5xl2it2vsuZ33BxsOdyhw4fLngplM5UbV0pyemRN7CXcmTyDLVST6pci8o1fV/vPSHDFEyxH3PdoWK+KX82VJFd3+91f+3PMKZ7x/lhDCpL9/ma91yk/8LRZem/nXgaaB1VLBhBhpRrMRR5xnPV6ydtiUrNP6DcaOXRDIYs1ldJHZpYlftDO1nYGpZZ8UYvW9ppw4f8x1DS/Eybivkvv/plMg4HvKn2+k7cgG9sbZq65/TS90751+63nzqpQ5C/bxY8qvSxWYQgYMPun5wIXqhbg+oDDDAXmgQGBcp+QIv46TxlF1bGkilhvgb5M0VptXZkwD6z5g+LANi7pkhVNjpMak8T2TJHQKZpI62f5HiJtewW9yN6brkUJphkfZUp1ZRWl23SlOSJBsWb5JMsErg5S+j+2lNFc64y+xW2rno0XifaRyOozZj5RFazUhDBkBi87ginhmEh1WgXS6fqABLj5r91oc8mwrLFz2/GEqqqv4g9gmd8/6MhR2pJr/iQwdoRBqI4ZqfkQC4AgoMY+237E0mCJgz8+uAd6GI63hV7v67Qm4ase80CHYD32jVEMTz53yni47YyjsJPpoLsq9BwNypbtP7JMufoSeMbE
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

An IOCB_NOWAIT read can't sleep on the lock at all, so use a trylock
for that. devkmsg_poll() doesn't know about the lock, hence a failed
trylock marks the lock as contended and the holder wakes log_wait when
it unlocks. That way -EAGAIN is always followed by a wakeup if there
are records left to read.

Set FMODE_NOWAIT for /dev/kmsg in the mem device table, like /dev/random.

Cc: Petr Mladek <pmladek@suse.com>
Cc: John Ogness <john.ogness@linutronix.de>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
Changes in v2:
- Don't hold user->lock while a blocking reader waits for a record
- Only trylock for IOCB_NOWAIT, and have the lock holder wake log_wait if
  a trylock failed, so -EAGAIN isn't left without a wakeup (Sashiko)
- Link to v1: https://patch.msgid.link/20261207-nowait-printk-v1-1-c1a082a7bd98@kernel.dk
---
 kernel/printk/printk.c | 56 +++++++++++++++++++++++++++++++++++---------------
 mm/char-mem.c          |  2 +-
 2 files changed, 41 insertions(+), 17 deletions(-)

diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 5dbcf8a9909b..8b0e373e8bf6 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -720,6 +720,7 @@ struct devkmsg_user {
 	atomic64_t seq;
 	struct ratelimit_state rs;
 	struct mutex lock;
+	atomic_t contended;
 	struct printk_buffers pbufs;
 };
 
@@ -798,9 +799,17 @@ static ssize_t devkmsg_write(struct kiocb *iocb, struct iov_iter *from)
 	return ret;
 }
 
-static ssize_t devkmsg_read(struct file *file, char __user *buf,
-			    size_t count, loff_t *ppos)
+static void devkmsg_unlock(struct devkmsg_user *user)
 {
+	mutex_unlock(&user->lock);
+	/* an IOCB_NOWAIT read failed on the lock, have it retry */
+	if (atomic_xchg(&user->contended, 0))
+		wake_up_interruptible(&log_wait);
+}
+
+static ssize_t devkmsg_read(struct kiocb *iocb, struct iov_iter *to)
+{
+	struct file *file = iocb->ki_filp;
 	struct devkmsg_user *user = file->private_data;
 	char *outbuf = &user->pbufs.outbuf[0];
 	struct printk_message pmsg = {
@@ -808,15 +817,28 @@ static ssize_t devkmsg_read(struct file *file, char __user *buf,
 	};
 	ssize_t ret;
 
-	ret = mutex_lock_interruptible(&user->lock);
-	if (ret)
-		return ret;
+again:
+	if (iocb->ki_flags & IOCB_NOWAIT) {
+		if (!mutex_trylock(&user->lock)) {
+			/*
+			 * Tell the lock holder to wake log_wait when it's
+			 * done, as poll doesn't know about the lock. Recheck,
+			 * the holder may have unlocked before seeing this.
+			 */
+			atomic_xchg(&user->contended, 1);
+			if (!mutex_trylock(&user->lock))
+				return -EAGAIN;
+		}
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
+		devkmsg_unlock(user);
+		if (file->f_flags & O_NONBLOCK || iocb->ki_flags & IOCB_NOWAIT)
+			return -EAGAIN;
 
 		/*
 		 * Guarantee this task is visible on the waitqueue before
@@ -829,10 +851,11 @@ static ssize_t devkmsg_read(struct file *file, char __user *buf,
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
@@ -844,18 +867,18 @@ static ssize_t devkmsg_read(struct file *file, char __user *buf,
 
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
 	ret = pmsg.outbuf_len;
 out:
-	mutex_unlock(&user->lock);
+	devkmsg_unlock(user);
 	return ret;
 }
 
@@ -941,6 +964,7 @@ static int devkmsg_open(struct inode *inode, struct file *file)
 	ratelimit_set_flags(&user->rs, RATELIMIT_MSG_ON_RELEASE);
 
 	mutex_init(&user->lock);
+	atomic_set(&user->contended, 0);
 
 	atomic64_set(&user->seq, prb_first_valid_seq(prb));
 
@@ -961,7 +985,7 @@ static int devkmsg_release(struct inode *inode, struct file *file)
 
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


