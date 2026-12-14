Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D04AB606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 22:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HXKSvGGD
Received: by kanga.kvack.org (Postfix)
	id 5AE296B05BA; Mon, 14 Dec 2026 17:56:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 538426B05BB; Mon, 14 Dec 2026 17:56:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 44EBD6B05BC; Mon, 14 Dec 2026 17:56:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A8F1B6B05BA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:56:45 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C3924C01FF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:56:44 +0000 (UTC)
X-FDA: 85544099928.12.6984971
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id E897B40014
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:56:42 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HXKSvGGD;
	spf=pass (imf17.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797289003;
	b=qY5oKjclqafupgvsLEPlrtVMnKK9xwSTLDntsjpTN5xvoPe9IMgmILJNPBQQtc2ED7qHsm
	VSLZSEPjDc2oL42jq8tynB1L/h5qejJG1wG8Odz6/OeThAu/JPZvu3qpA1fLqnwnjMbP7A
	H6npshyq+AYC2iaRVJTIsNL7ymHFQ2w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797289003;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UUb1B4dkwn7O+wtn0rIGsaTEVal6m7vAkH+x8dxTw7Q=;
	b=h4f1ZEmrnTODnuAw1K3vbYHpPQ0rlicfBcXTBzsl9sxZaDeukA0AcaR1Fe+1ZcikCXthDl
	Il8ThOLv1XXF1M/z9eyl0tcrrFQbAi0hQUWNc6l8ySlmwPsaXyY8bpE9iLCjSz2ahZ1IGj
	rSJwcv5TxPTluISGwPoS47XdVS/GDJU=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HXKSvGGD;
	spf=pass (imf17.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4869843BDD;
	Mon, 14 Dec 2026 22:56:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 419E31F01567;
	Mon, 14 Dec 2026 22:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797289002;
	bh=UUb1B4dkwn7O+wtn0rIGsaTEVal6m7vAkH+x8dxTw7Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=HXKSvGGDRjXAMP2/nN6YdwdNMzK9AvzffuWvNjIH+12d3MJDlJ7gWSyn3sJm5iu4y
	 OjAl4nYrS5vGCfXxoLcMwtBxhYhxouyNV/XgxXjTB4Qm1ruGM1slge4Szk8PvURy+f
	 7AimAeEiB0oq4mY57AWMGkRnVjP43xmLKgWR7wxAI0BUEo/wiiEld9CDxcyqVG8+Ee
	 w85BMuLqGD1liUzI7ivWExNKEz2P1dB8U4sBj6dcmF72+q5I9FRjLLAJkpCuLH17vw
	 J+9MLKRjNWYUBI74rGmhjbA/ZGuGif3MYqkhKkGE9Thv0suuxsDSnj2wAhgD1wFEyE
	 woX7UJNy57V5w==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 23:56:07 +0100
Subject: [PATCH 3/6] fs: free up FMODE_EXEC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-work-fmode-cleanups-v1-3-5ca8e0129dc6@kernel.org>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
In-Reply-To: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Christoph Hellwig <hch@lst.de>, Jan Kara <jack@suse.cz>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Amir Goldstein <amir73il@gmail.com>, Jeff Layton <jlayton@kernel.org>, 
 Chuck Lever <cel@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-mm@kvack.org, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=5663; i=brauner@kernel.org;
 h=from:subject:message-id; bh=wqlCmbsd5Yc5E61DcpkgFOcpeW/UJqkF0lsKHm0Y4K4=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIHQVfn+HCSB8JTeAIZCfYtrNbdLhm8Bp3GBQx
 jtwL/1N8RmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayB0FQAKCRCOsFbVPuyx
 LXOpD/4tm4KDgVZDaevCnO61ENUPUoq4kd4kJ3BIz5sFvLdKPJKJMiOjyouWo5tNGrSK5vKeBIB
 vXg/vpuRCj1mfH/uCAWzcp4jGB2GEFxgBiaRZXJqQZAzwvtLebjVkNfQ7ZnGNk0xfWhK+ziY/0x
 M5YUdyv6lYiAmyTtltqNJZWFb/ewQyakm/eEXlQtoFSIW8DGzCQTZk7EP4Du3VAYwkEo5ysJIUl
 f+BNbhwSmpxejLAi9OZEh4QLuc0GNErCr7sUYlv9PSR3418cwfZgM66T+Auhm1vuabgf6ZuLrdd
 bUQpciHwphO/iwBysB1j8A5pfBg5KmNqkIvYyxCYvVAMZYowLd/jPFmDCCjHS/uKsYxpZG/1udL
 vdEBLtoju7bzD/X1anyUcMlQATSGpll6lD1JNKg5G4OcICr+AjKBNYOeg8VdTEfmixFCV7SJ6hH
 9g8/beosY/lnTX9mHrlyBJ0TLdAYJWM+Zw7z8qSj/1cwVHvHNtPJ6snmJdqGmEecX4jcPoVr2xz
 Ep7hVpbRA0t7tosT2W/BH0XuQW7wDJzwk8vmzk/LmKob8oejwwDO1eBhodvbRu6g+LimPyYYHqp
 B6w44DY8dnKAcDF8S4Rvr+59kzbgOOR9kXDRINTovg2RnAYfapGfH+SoXqMmCh3knbvtdD5gWio
 zhtDxZd5lr/A2Tg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspam-User:
X-Rspamd-Queue-Id: E897B40014
X-Rspamd-Server: rspam03
X-Stat-Signature: y6fwnwxyp59pzwm1syuaauk4u3p41rir
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797289002-863667
X-HE-Meta: U2FsdGVkX18R3b6kvr/wlsXJlKDjVCIYYUieWpykMQR+fCWZxyTcWwMqEuhcwRNdtexLc4r6NpCfO9AgPexMPYnSwh0gFPeQ3NUgG/W8BwlJNgV4+Fb138lZadRxcrKsduZUvnkqvNXSeWP8q3BnAS70ozv15GHTpKag0Au93rnv8uck2PWogoi2CfICmSRRPJPMMilX/whCYMjtsqBHLHbe5XGwolz96byn0Jhz7oLxWkwOhUY8lIQOWSUY1oYnheB6KaKv95cYUzu+twDMCrYUVisnvBY4i2C5Xi2rw4xEX1c+fzPw+1mECDsb3HvbdKAxYLPsN/hiagAMHJXUo69n1ta6kjKpMxRyNKdxL0O+FvfvZ9vEFrRz7j77U0VfTCslHcJbbdnsRBg9Zk2yfOXoNN1bd1udt262UGrsfVGvULzCYmOwqpjsZo8K3w41ROzHX0EivfegWLa4vaK3nIUgHWdD5xR0SsEeUqorHmkzU0RHhRFJJWT78XSOdZWqW3tyHsCTgUpohhigIvl35zp78XQJiAhxNRhYfnCxgPSMnu4TDVJo2UySuPCkfLGHruuZ+Evih760Y0RCgWoJpJyhhEPskUNV77foQeqfzSj6uVJlb5CDM6OtOb2pnwjcv6nSDDp1t9DIpk3vN6Boi2DFriUBxMjBNVGVBKUGsW7iMSY4QqK2KvkMvLtEYAsEN5RZQeNZcVLyBXEZNzK+XJ7s1IYTcxxCMnJDOml/Z8iHXCqGCBydLebHcr8ETEmVj8X/lbQkvu7VIGUA9rhVoNt8TROFUw+2l6aca5EE2t/LZkBcp7/96Giss80k99RTaOTphr4BnJSogOj6WgeFtwQhobaE3IAX7jygl3cAGLqAlHB2RGiWd9LnuRex6/+k1uCpb/uxGsbQ4TE6/nWon4sFIsaPHr8BGFgdm3KYjPoAeV5ZNRJrq4UWt+8K/2tBrh+0PjK7ItmyrlTeh1i
 es0I5zro
 AslhEpg7lNt3m4RdphOmIK6hIFaARLa74iVWANYIXde64Nr60b4jPoJwlA4HQyUHaWSMK6cSG9Z7XpoTIDKlgEkljwOBB0vD25l7BmQixZwfeax3odRuFOnpwiuxAusr0VB1O2BDTmSKEOjtZkb5i2+FUqqBCLsXIZQjErLD8BCQnog3BYF+W9/QNfzbtdzvpHbsXLFig0L4pZ1PLxSELfryESjXYHRFW+oQoHST8EmCSTVkLN96BvqC0AS7EgMnyrnrey2mJQ7yZqJMKhiFqfdVjScIbFyW/mh6ItMmGXKq+iSu62wQW0wfU2KAAK+mD47p65yY72pCSPvzHlxRFm5jWidwibr+cb5f17iTwJ5t8dA+rNc19/ITROvaBTdidIjrVa1maceO//reZOgqzLBpegCpgD78IlXbqZb3Gy7PWdbcVCkc+JZQQXqXzNhCq0ps0RdhfrLRV5NMcKTrMt2rKMCPbQnAyvSynQzyhwpf7zkFLfarrj841mIi6WZxDzX3P0Oh6Ot8OfoKbda2aL7/k/zUB6VqJiFnA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FMODE_EXEC is never set in file->f_mode. OPEN_FMODE() only keeps the
access mode of the open flags so the bit never makes it from the open
flags into f_mode. execve() passes it as __FMODE_EXEC in the open flags
and that's where the LSMs, fsnotify and NFS test for it, in
file->f_flags.

Now that NFS doesn't use FMODE_EXEC anymore define __FMODE_EXEC as a
kernel internal open flag next to __O_REGULAR and free up FMODE_* bit 5.
__FMODE_EXEC keeps its value so nothing changes for the open flags and
fcntl_init() still makes sure that it doesn't alias an open flag.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/notify/fanotify/fanotify_user.c |  2 +-
 include/linux/fcntl.h              | 11 +++++++++++
 include/linux/fs.h                 |  7 +++----
 include/uapi/asm-generic/fcntl.h   |  4 ++--
 security/apparmor/lsm.c            |  2 +-
 security/tomoyo/tomoyo.c           |  2 +-
 6 files changed, 19 insertions(+), 9 deletions(-)

diff --git a/fs/notify/fanotify/fanotify_user.c b/fs/notify/fanotify/fanotify_user.c
index 63c9759fc3b0..29be75b8660b 100644
--- a/fs/notify/fanotify/fanotify_user.c
+++ b/fs/notify/fanotify/fanotify_user.c
@@ -200,7 +200,7 @@ static void fanotify_perm_watchdog_group_add(struct fsnotify_group *group)
  *
  * Internal and external open flags are stored together in field f_flags of
  * struct file. Only external open flags shall be allowed in event_f_flags.
- * Internal flags like FMODE_EXEC shall be excluded.
+ * Internal flags like __FMODE_EXEC shall be excluded.
  */
 #define	FANOTIFY_INIT_ALL_EVENT_F_BITS				( \
 		O_ACCMODE	| O_APPEND	| O_NONBLOCK	| \
diff --git a/include/linux/fcntl.h b/include/linux/fcntl.h
index 204e16bbe263..ff0c3e04e1b3 100644
--- a/include/linux/fcntl.h
+++ b/include/linux/fcntl.h
@@ -16,6 +16,17 @@
 /* List of all valid flags for openat2(2)'s how->flags argument. */
 #define VALID_OPENAT2_FLAGS	(VALID_OPEN_FLAGS | OPENAT2_REGULAR)
 
+/*
+ * Kernel-internal open flag for files opened for execution by execve() and
+ * execveat(), including interpreters and AT_EXECVE_CHECK. It propagates
+ * through op->open_flag into f->f_flags where LSMs and fsnotify test it. It
+ * is never set in f->f_mode.
+ *
+ * Bit 5 is not claimed by any O_* flag on any architecture. fcntl_init()
+ * enforces that it never aliases an open-flag bit.
+ */
+#define __FMODE_EXEC		(1 << 5)
+
 /*
  * Kernel-internal carrier for OPENAT2_REGULAR. The UAPI bit lives in the
  * upper 32 bits of open_how::flags so open()/openat() cannot encode it.
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 352fb2c31471..687c609b0086 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -115,8 +115,9 @@ typedef int (dio_iodone_t)(struct kiocb *iocb, loff_t offset,
 #define FMODE_PREAD		((__force fmode_t)(1 << 3))
 /* file can be accessed using pwrite */
 #define FMODE_PWRITE		((__force fmode_t)(1 << 4))
-/* File is opened for execution with sys_execve / sys_uselib */
-#define FMODE_EXEC		((__force fmode_t)(1 << 5))
+
+/* FMODE_* bit 5 */
+
 /* File writes are restricted (block device specific) */
 #define FMODE_WRITE_RESTRICTED	((__force fmode_t)(1 << 6))
 /* File supports atomic writes */
@@ -3689,8 +3690,6 @@ ssize_t simple_attr_write_signed(struct file *file, const char __user *buf,
 
 int __init list_bdev_fs_names(char *buf, size_t size);
 
-#define __FMODE_EXEC		((__force int) FMODE_EXEC)
-
 #define ACC_MODE(x) ("\004\002\006\006"[(x)&O_ACCMODE])
 #define OPEN_FMODE(flag) ((__force fmode_t)((flag + 1) & O_ACCMODE))
 
diff --git a/include/uapi/asm-generic/fcntl.h b/include/uapi/asm-generic/fcntl.h
index 883cfd7de2ef..b716764b2914 100644
--- a/include/uapi/asm-generic/fcntl.h
+++ b/include/uapi/asm-generic/fcntl.h
@@ -5,7 +5,7 @@
 #include <linux/types.h>
 
 /*
- * FMODE_EXEC is 0x20
+ * __FMODE_EXEC is 0x20
  * These cannot be used by userspace O_* until internal and external open
  * flags are split.
  * -Eric Paris
@@ -22,7 +22,7 @@
 /* (1 << 2) must not be used -- it collides with flags on alpha, sparc */
 /* (1 << 3) must not be used -- it collides with flags on alpha, mips, parisc, sparc */
 /* (1 << 4) must not be used -- it collides with flags on mips */
-/* (1 << 5) is free */
+/* (1 << 5) must not be used -- it is the kernel-internal __FMODE_EXEC */
 #ifndef O_CREAT
 #define O_CREAT		(1 << 6)	/* not fcntl */
 #endif
diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index c5f4abc4eab8..b9c526dcd9af 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -477,7 +477,7 @@ static int apparmor_file_open(struct file *file)
 	 * implicit read and executable mmap which are required to
 	 * actually execute the image.
 	 *
-	 * Illogically, FMODE_EXEC is in f_flags, not f_mode.
+	 * Illogically, __FMODE_EXEC is in f_flags, not f_mode.
 	 */
 	if (file->f_flags & __FMODE_EXEC) {
 		fctx->allow = MAY_EXEC | MAY_READ | AA_EXEC_MMAP;
diff --git a/security/tomoyo/tomoyo.c b/security/tomoyo/tomoyo.c
index c66e02ed8ee3..6453669bdd7e 100644
--- a/security/tomoyo/tomoyo.c
+++ b/security/tomoyo/tomoyo.c
@@ -328,7 +328,7 @@ static int tomoyo_file_fcntl(struct file *file, unsigned int cmd,
 static int tomoyo_file_open(struct file *f)
 {
 	/* Don't check read permission here if called from execve(). */
-	/* Illogically, FMODE_EXEC is in f_flags, not f_mode. */
+	/* Illogically, __FMODE_EXEC is in f_flags, not f_mode. */
 	if (f->f_flags & __FMODE_EXEC)
 		return 0;
 	return tomoyo_check_open_permission(tomoyo_domain(), &f->f_path,

-- 
2.53.0


