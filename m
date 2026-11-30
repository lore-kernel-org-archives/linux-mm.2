Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31D3D606A327
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 01:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n1KtD967
Received: by kanga.kvack.org (Postfix)
	id 32B286B05B3; Sun, 29 Nov 2026 20:24:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2DB0D6B05B4; Sun, 29 Nov 2026 20:24:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1A3AD6B05B5; Sun, 29 Nov 2026 20:24:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 93D456B05B3
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:24:02 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id F2E8414081A
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:24:01 +0000 (UTC)
X-FDA: 85490039082.27.1B26EA3
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by imf06.hostedemail.com (Postfix) with ESMTP id 2FEC6180009
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:24:00 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=n1KtD967;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf06.hostedemail.com: domain of 3LtAMawsKCGERNTQ9UO9MC9FNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--souravpanda.bounces.google.com designates 209.85.215.198 as permitted sender) smtp.mailfrom=3LtAMawsKCGERNTQ9UO9MC9FNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--souravpanda.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796001840;
	b=smuA5UwtAQ0f5vpxn6X8FiILpl7dMFK0Rgpg9BlGGr3tSxVSaJgFtgmORYgyvol9SMRS7T
	sq/I87LPhhHUgq9wgQ0HAj1VG1z8Mq3yWI/zGnQoYVROb+npdZNJtKsH3OQ6mfubKj4bf+
	3b0chW0/IobtEzWSBwsmpoXXSOt36uA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796001840;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hbglymmccX8FLzPcK+y2BXFnYZmtUB5/w1+tn4vJJSc=;
	b=iLk8vFqxrQjr5Qf4gf8XUmnY8S/xyr3FyEsl9Rv8s5jMgFf2f/ADfbv41ZnneRNWByS5JG
	cm5NyvVrgoH14UsGgKwYj3H5HB9fQWDXfzVQ0kd8OhQoOVywtcFMfEbBt3inliZDeIbZeU
	mjXkt8tA0w0mIvVe2iQquiPtLcan9z0=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=n1KtD967;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf06.hostedemail.com: domain of 3LtAMawsKCGERNTQ9UO9MC9FNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--souravpanda.bounces.google.com designates 209.85.215.198 as permitted sender) smtp.mailfrom=3LtAMawsKCGERNTQ9UO9MC9FNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--souravpanda.bounces.google.com
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so7877047a12.0
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 17:23:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796001839; x=1796606639; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hbglymmccX8FLzPcK+y2BXFnYZmtUB5/w1+tn4vJJSc=;
        b=n1KtD967krEUT6jL7z7NdGUJ8g3ePt1IYj4bvpF8QYQN0rL7FTnhalnYKU0zAdL8Us
         TYL7FaHrpFY1tXKBrItcoSlIYnd8cceot3Cq9J/8cBlaKFxEUaisLXMRUIKgfcD2Y5xI
         qO5iJ1FJLXvRAGSc2uYpGzWxmQcpf7x6SkjkRpWiW/k4ti9byL2RPPwsdjf/8ctHaiTE
         L38Gpq5/bDHi544Jnicu00ug1O/59pYiuKc798iSVDuHxYlNIhymm5rO9iTv9w4Jq+Q+
         DxaA/9svGkcUwdpEt4cnYT9o8UTPXXuFbMZ5vgKIwOPV4RgeNbnw5dMqXF+3dXpj6EqG
         Il8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001839; x=1796606639;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hbglymmccX8FLzPcK+y2BXFnYZmtUB5/w1+tn4vJJSc=;
        b=FfhY89Z9hVPgi6wFcAvpOg4zwueweAXycUc/rqZNusLPLzD4xDTHmKqvxonDM6Tdl1
         zP7P2wlXxDLANZdXvPEh2LHFGW27Lu0WT2Ev7p/qLE+KtAwhUFJX4Qg+YKzJ5ioa9WTp
         STiVtdbBXIH36FKyfh0OGzSGu1dbe99KrewQWc1R26JkqF50yg9ZctBW26478aun05z7
         vFQ9LO5eARxpr2aJ7qEzfkxVwEXuLdwCP7ZEGKMP0Zymobxk3Zhs/k6r1OGGMD0PdeM6
         YtpXc+PWaRETRWtRucTH6XS6kk5YxGGPs9VLd4bqIlecV9MyjqoLR2rjLheuqz3dT7tW
         zAiA==
X-Forwarded-Encrypted: i=1; AL+hErHJBFQ63G9HAKgLVJEjcxFu/DYLTzWlKasmTdXEHXdgpM1i+Rxo0zkJvt1yBKblLzDae37HhW1ZQg==@kvack.org
X-Gm-Message-State: APuU4Z+ID8k25ByX0fhHDFI3QTp1R+szjJfXiBK9iSnbCi9rahZV7N+R
	QyzBIYdAmenmwHHe66DqRbHpbCxP+5zNbEECYN2ZD0h0zYTblTSSrMc+tL5JEkdCh1Ppby0j/0k
	7jV6G26x/QIp0A+TQ5YGfMpyFVg==
X-Received: from pgbm24-n1.prod.google.com ([2002:a05:6a02:6198:10b0:cd8:bbd8:6e89])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6300:8095:b0:3dd:a196:69e4 with SMTP id adf61e73a8af0-4014d14d2d3mr30286540637.63.1796001838843;
 Sun, 29 Nov 2026 17:23:58 -0800 (PST)
Date: Mon, 30 Nov 2026 01:23:52 +0000
In-Reply-To: <20261130012354.1894611-1-souravpanda@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130012354.1894611-4-souravpanda@google.com>
Subject: [RFC PATCH 3/5] vfs: allow fallocate() on character devices
 implementing ->fallocate()
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: 2FEC6180009
X-Stat-Signature: oyjwjniq8tfoa3tud5ft57phhz5yopa4
X-Rspam-User:
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1796001840-983441
X-HE-Meta: U2FsdGVkX18LoigrLvCA8fLbaLNNvTqPPqL25MeMVD2kCJwy+50gVi1jIYlxtIvNtD6dNmkPNij/4JVNDYQcPS5+4/dEYTr0D3wdB+f1Z5mEo12Yw06mjTOmc2OgJzU9rzlaB/3N28OWH0NCOPI4jqpP1Jdgx8eetlSaL1Hbnby+9IT0keMYlxD63lBMSYIqQztMutQG5RvdAy12+BlT5VV7Q0gXq6tGs1TA+fqb5GRxB2g9I0yMo+n1nuutZAt12PAndCe20i7HAwWJUd7l0opKlDHOLJBcHnupjeuUgIx7tfj07UUOySKxmuA4Bc1Ei4JgQEcuIIc4w+e2BC+P6nGV+d/x/LE+MG6OG3bjpiAlpCHatfEi2OC9hajf1HSNIrOm9tilpnhH1yL+m0sZzRYEHkilhVVw/hfGDvb0sGEZoTXmEIYfciyzqymzbOzP7j4aRtvoFijnimKyW7f29v2cntK1mzclmsjFy2B5U86xO2JUFpnbsKb9pGFelLpZf+d6JklQ2RLs0UIIhV/SxLd4tVGvPeFQdXNTDk8Ewz7RWw06SAQ3+WkczxSvp6tTxfZcAhePx6iXe1iEcKdjTqkzUSRJ8DhDNkV5TtBjSpfianUvmqCQhvXOnFGm2BTOdPpYez5NAUG+lUrnxdWRK/6eJZMUS9es2iBTRFhfartRxQUTHPkB5kR7hGWcndxqgGtZiatoizu10lEzZ3dRKUIhfs2Mw9RnkUj2YAHejIME/wEYwJiLM1eTdZdnOHMRISq3P31j5+xFsQicPmPXbL/dMcKh2X6GEbW3DSaFbnXSgBebOYw1Zp+gVNHo/psWbIWXRQdaXyQ0k59eIpp+0eip0KzWJSxzOaDCOwiRBfZZ79+JxJfOM6rB7hUDB0lMn9UYo/CrRMlV2tTvIawRdySikulKsjai5DKYjHmCzDwyohZlsDP4Nx67xs93mHOu/IrT1GQWIzh0qvn88HQ
 /r0pzrPD
 Hm1++p+63PEOnsDvnuBCiJLQK2DiOH22LiCQCXwtsYi01+4ot3kBGfGOHS3VxHQaDy/xKer6ux7LWrZge+1pH1B3Q9ZN5IW5ysbvxk/G5pkLrzxnERwY0VTz28Lz4O8dV/RWY+wRYyzZ1s1K1kTbhcScc4eP8XMTUW8p7bj5+R3hOXLefhJE1fbqigUfk15vtfzNWiYsCf2Kw3FboH71t21ywl7xV6JTUpS7Kvl0TCI98dWBIZCsQiKmGrc1OSbMNxmfegoqFdSNqIOsnGjqw2RHA5+hRCpUTPHQVNovLbMkjDfXEnQL3Khb+U44wtl4PiAvnV+Pkwp82b0gM3EhfEMdKmJpQd1N9PoavcEq6cw4/imgxBcI7IXr+SmCi92AsV/Xp1lQ7Ew6S905nnZhiuDYallcGrSAtM44dlktSTC6CpYktlBtHAx1q0dh8meUJAP+xvS5OU9MADFRzKrAYofmwgO6m6qy3c65qWE/iWDkFT+JX7sWB9xRoQVqtAnGDtnXnFLoiVicmgdvASMpd0QmSJowokyxVlB6gIR21C4F13i7/Y2J31/zw+YFnAPQVSwuoaj1/h+ZH6+nxYC/lcdBpQIIBZ/rUVH3tMjq2/7smpdQRrsN7XRFvmpPU+CaktoK3fxyJAHfutKYHcDK/tS8yRoJX6TCq7N+X3TsEtiYaadewPMUabRsIu73YpTexkCOkqQEgy+5TsKobop72cgwkHBkO5TD+Ia65gO3fnHqtAN5FCPON1SLHD00HFnI9SMKq82/RjIJLXCKV6KCxSApnFOZ/drQ96IJ7IJNiMubW+qAzuCWr42ezWrpbL7mh5IGMDbQkvEOmtqM6OdoOyQaiqpA32xMSlg19toRnHuy5itVOjbl9pl73kgQG/ChUZNju
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vfs_fallocate() returns -ENODEV for anything that is not a regular file
or a block device, before it looks at f_op->fallocate.  Let a character
device through when its driver implements ->fallocate().  All other
character devices keep returning -ENODEV, and since no character device
in the tree implements ->fallocate() today, nothing changes for existing
drivers.

The first user is device-dax, in a later patch, where punching a hole
releases device memory.  An ioctl could do that too, but
madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
through ->fallocate() lets an allocator release part of a device-dax
mapping with the madvise() call it already uses for shmem.

The permission and sanity checks in vfs_fallocate() are unchanged and
still run before the driver is called.

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 fs/open.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/open.c b/fs/open.c
index bb484b07390ac..0f31caf9e7597 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -321,7 +321,13 @@ int vfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 	if (S_ISDIR(inode->i_mode))
 		return -EISDIR;
 
-	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
+	/*
+	 * Character devices that implement ->fallocate() (device-dax uses it
+	 * for discard, see drivers/dax/device.c) are allowed through; all other
+	 * character devices keep -ENODEV.
+	 */
+	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
+	    !(S_ISCHR(inode->i_mode) && file->f_op->fallocate))
 		return -ENODEV;
 
 	/* Check for wraparound */
-- 
2.56.1.839.g22a8290db9-goog


