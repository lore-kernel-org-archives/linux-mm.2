Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D519606A32C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 03:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qexqTWD3
Received: by kanga.kvack.org (Postfix)
	id 90D0B6B05B0; Sun, 29 Nov 2026 22:18:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8BD2C6B05B1; Sun, 29 Nov 2026 22:18:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D3366B05B2; Sun, 29 Nov 2026 22:18:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0A2B96B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 22:18:07 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6F1B01408C3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 03:18:06 +0000 (UTC)
X-FDA: 85490326572.28.82A6960
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	by imf31.hostedemail.com (Postfix) with ESMTP id 8C5A720005
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 03:18:04 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qexqTWD3;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf31.hostedemail.com: domain of pocj8ur4in@gmail.com designates 209.85.221.179 as permitted sender) smtp.mailfrom=pocj8ur4in@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796008684;
	b=QeAi1dApHPvr8QuPd8xSlUxpLVXXnIJQCKkayjICWS/ST2+dzD06Qf+iteRbmKaT21N0ig
	4oBeRfgTn28TLA9/ryC20NK7/J0uehs+oJt0+OJJIZawAHCGi6xxpSBueuWgNhGPIfmFl8
	vV88rpvBg45C+mAcHABBRADR0Ohhcgs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796008684;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=JjwFTiwm1U3FFrSkOHmV5xMx0aHrg2utuX2evKTJj2Y=;
	b=cu3DWUgSGZMhhPLvRDc+k8cDPSHYNz9MFhwNEsgD8U6ap6wcES8ra+9Au3WLSA1Pb08ZdO
	CxOFPQxogBYOiywcxX4DJlkTFJn1ri1ishS7+PjI32Z3pXxXtvIV7SFQz6UJIOOY23Ya+8
	TirWv+Qxlvr2uX1oO3PwqF3fpqsbxCo=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qexqTWD3;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf31.hostedemail.com: domain of pocj8ur4in@gmail.com designates 209.85.221.179 as permitted sender) smtp.mailfrom=pocj8ur4in@gmail.com
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5eac319a6c2so6819516e0c.0
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:18:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796008683; cv=none;
        d=google.com; s=arc-20260327;
        b=N4rqhUbPFEc0jFyDHliPgcE+f2Qqxemk+YONel1pwfOjeIrFIvdnSVbvzEjQeGOKdJ
         ql7L/qmCVXyGx3CAMOyoHWwu71Oiucc5L46660fj+Ezlo0TRc5k3v7SVZ9TTYBrAa2+W
         5aWbCrCqB6DtVhoCbO28XwuL4pJp4pKLYCqt+sti9mUm0FHgkWUJYtA9N6lukMQQcSTY
         Z3WFoKqFGWUDnwo3TaIp7o2t8igBb+wpBl23T+nJNczmmOjA60mCyQZX00745RmaQiky
         hUkuhpPSEfvrLlRl0yUzEHkNDBeDelcYmO4sWyVbClzLMccfN3XgB1q8UU7x6V/UrBw4
         D3eA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=JjwFTiwm1U3FFrSkOHmV5xMx0aHrg2utuX2evKTJj2Y=;
        fh=9dsDaEWyiqr9zpff6CF43YDbfKjD0w+4N66xl2tYnUE=;
        b=rYyF0ekzNQssupGAOu0XkFbPptyZpWhIuaQZ0boIFI3gSJdFxcOfymqkZ6tTlakubn
         DInUpkj4RUJ443ymkWdOX5Ikg81XyQ3zSgLDOl5zyR1PIxTLMHfO8aQ2+Ve1UYQ21StC
         SELmwHGAUzKTdH9wETc5nYsB929cNRDkv3XtgVHPYJ4JxIE4+pQr+Hq3mVpiCZspf54M
         axgw8GcBiSI2unQk60cS6Le7we6KQ/hm0oLcIK6Y1TsoHzAarzZI2ZzjCiHojQM3ygkx
         JJSu9zDxXHyUDjJllztyhc9MgajicePe7ZYGFuUr6qTzRR1Kr7CTg7v8LCn2GYY5Suin
         +N8A==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796008683; x=1796613483; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JjwFTiwm1U3FFrSkOHmV5xMx0aHrg2utuX2evKTJj2Y=;
        b=qexqTWD3lBLs7Nig18WRbb1KVeBPt+hyhJO5aUaKgyb6fRgB4MHnyXdOAfbcm3sKwK
         EWjJoVWLMHt1Xh+H70gcUNmaCXrE5zRqXnFX0u1TQ9sDuAM8O3khTUNi/QwhJb3vhsr2
         hQjvB2Drh98Igwql2//zGHcRvi+OFyb7+uPSyrF2RwquLekhy9bUv6grDVYxICSERx+F
         vOsSk8fARiKz7G2s9sSQvjXeZ9QFTe6x/lj5nVOIcjmUbVRrhZrvWHfBtVKP97UXnzV/
         XT0WqIgWBIvmcE3BHR48s9IkD/2HuKmjX4hEClvc1CtaCqaVodlBAwRfE/JiPSrOYChT
         cTjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796008683; x=1796613483;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JjwFTiwm1U3FFrSkOHmV5xMx0aHrg2utuX2evKTJj2Y=;
        b=0DnavCMfHOuRQtISGRhHk6JzO6Ulzv+iHnyW/COsETq/TS231bMxe/LHsqX1gIPpf5
         POFw5R4Q1lygTe3KTH6c25ZHazOzDn0LixqwGcQVdWgAMPJKWgECdy0JGHLJoJXWph5q
         RNfRaRs5DD75rII7RCbtC1n1mNAC/WOLc/UMxseQ5k6cbaezWhzb6ZB0S9m2lL05OHFA
         IseK1x7dOhbX63DF00GX/5M7iiwtz0+qY+JqjZDFtvnYd8WhmamhRYdsWePme9Vt/uz3
         ykXe10fDcSWm4A60KJjPB7hhkdCjjOYsIHgS+Bo0TTar9gJOlc/xQAVviMG/Gdndnc9v
         SB8Q==
X-Forwarded-Encrypted: i=1; AL+hErGRCgo5rDyWQznlqTImfs2HMoAE2BtxSEGo8mdY85Gfgelj+tgfuRE3cPRiaO93mBzyXMpEyt4KPg==@kvack.org
X-Gm-Message-State: APuU4Z9WmL4yLyk5wYDwzDqOzz2NnzobOjRlSWncqshMkbxiOt+3J5VJ
	o2qFS6wdPH3hsfIIAr7BjLplYGG7VTkA6lCjnn1QDhj2DGEJED3xquCL24AjnnbtktidrCHFeAz
	fB2eqbVAg4uQ/1zMgeG06vr3pC66BxWw=
X-Gm-Gg: AZFdTZc64swAztMtLvIMqNozV5Qk3Cc/jfA8wd8qJjDMwQVswQC01znlJnNgWPYI97r
	7WvkaA6bZl8KtW6+MsZRERVXjnJrIPXt9eZzXAduAQkYOu0ZsW+bSWRc4R0Z25Qz6BmUOlvgbWL
	6o2vPustzqjd2jmmH08GLlPQe/WIjMY8UfK3HDHgfn9AYna0qRmBY5SrxwyEGuaAurQKIZ+F+hx
	AL/4Hr1ey5CQhGuOxfLBm+bOvphwuVmBmaxRRX7iXXneqn9Z2bhs5bRHWxhGrg/oe6EFELCFyp+
	VJ4uD93Abg3i25vwWBjaVLz9b5BNwwiJopSZ62VIokvhIzVCNl4HKH48buD2q8EMH5+YXiZK1xP
	OMdgzd5efLDcWzJRbkFfFibAsQrA952UAI75qLd6F57kwxDaJejG2og==
X-Received: by 2002:a05:6122:4687:b0:5d0:1207:b693 with SMTP id
 71dfb90a1353d-5ee8adf6ba3mr21336186e0c.1.1796008683596; Sun, 29 Nov 2026
 19:18:03 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 03:18:03 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: pocj8ur4in@gmail.com
Date: Mon, 30 Nov 2026 03:18:03 +0000
X-Gm-Features: Aa3M54olAdi_EajcBuEKv13zl1eoVdfYXblQMKI4AA6l71oc0iglybsAHUGmG10
Message-ID: <CAGDrb2WMTPt2Aj30TtUPyWn_VtUaaTmpmphERgdWLY-9zY80NA@mail.gmail.com>
Subject: [PATCH v4] mm/secretmem: Keep locked memory accounting until inode eviction
To: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>
Cc: "Baek Kyu, Kim" <pocj8ur4in@gmail.com>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Stat-Signature: 559m3m36muy9hbhd1frwweq5csmwzr3y
X-Rspamd-Queue-Id: 8C5A720005
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796008684-73408
X-HE-Meta: U2FsdGVkX1/S0IN8+ziSS8lcMcHttr+fYPDZFS/Tfn+IKRcemldldH5qZH1cVBhb2qtMyWxtf7ka54feR43DgCzJQG7PF+lXKESslDWx2eya0fzyQTvv0jeVrtCFYv7iQE69cMB9/j2b2ERLnkLhSJ9mpM3xGT9G8IY+Gz5OfQ++3+JBywSBcEjma8parcpnBw+cRcaOP6ohec9dxDbkOadphPdmobbH3pftbcg4rBDo5K4JUuZBfnLAYBprTZ7eWLf8RYbuArtpNVFrAnKtk4vtkF7bS/UjT6VeqjJzuCkryQ6pzNWXHSpvjjt1ENdW0Xr2OdIqHhb5nG0GIe7onOW3tpeHISYgIrRKu1x0jF+rheN7CHOnvyknQjFoMQcg1ijB8h2OZoQ3QdD8vs4Kfi53PBsoEraizksYeU5GDZ7v6A8qiRNUWvLTbaij8yIUK0eKNBkoBUnWyYzphxDCzFUPg4mU52T5zq3c9H+zxShRcNqHfKaaSDoq6CpbxPXK5Xuyp4QJTio5SItCgwezi/uvsn5jY0YKjYKc64fhXQss+3gv1CYFnSQ0qJ1mrZhEn5wxE1DHJoo/T75C09abg86LS0ZtNW9SusTA6UUQro6bMbzdjL0X6Zjxd+nxyPRLGpiKhZsTxsvzu1GmqSKqGY9G8oZT71gWa8N9daqskJ8e15bUFMWGm+rLVvt295IeXCzClmqvbPQUlypQ814t+0zMoP0AFyNsKJX127CG3XB9k55VXz6LomSK4f1VX3Vm05uOjRIbBHZEH/9IefH8PlYEbbRsbnEUTil+bvYmxbaMhn8MddWZYZhe2k4epF2suxDVKNbAECh7pfpISa8jx5ebP6c+H+2l+ERApeat8CbjYd8PlEMXtfQ6dfAzIL6ztqX80ZfKgVE+cgVAe0GQcf35lFLhliup8TBN2DFpDmEAGOH9Uz3tJUQ8MV2Ll56m+B1uE1gBwOmZiD00Ein
 kP/okU00
 ggvq0k+ig9NZQ6IHvobzOzKcz0hj5uKGhVWKK9v/E+X0Q4lcq9AtyJq6c0s0W/f74pMm3DXsXRn5or7s9gqqZOh5IdX8FtE8AXPqEqWo/+wFTFgCfxg31WbIu0uT7tF5CZ/58C7s/kmTs9tJZ5VUr3bQGjzN52ZmCxmzmOw/I9S2awVToDbi7hxyn/wNa8oZP7XkfAejo2fSlaj8Vb1whG1CmuJREYinrbTv2vfAWMi7MuOPcj4i0x+sWjut8GcTT2HqBblI82ilHKqN2d+TtCTCI5gFTDtSVD9IH4ArMgb/sAAOpPICDvI3Ts3mTb/Y2/TRuAacDPmM4lcWDJMf0UMXagMM7hVBuOtZORAFDUUh4ZCp6Te5OADwm0rlbmqaXAAViW6A4vGyfEOHzueSfENYc9fwe9q4suG1BxZzLuYcHq/HUI1VOuL/eb6tmKv7aJ3w4WoAtkG8qkiXwQrI/ilEFZFNLPYpxJtqDKNaaWIiDO6SJ00JSQFNV8cm+S+pfy6Wf0/cL/PMBlx4POMDCiARiniZ9+Yt9QO/BR+drDSbWoRGDV+ifu3r+T2ugcU6Q7pjPOra92LRXOxYFBDpclzlyZLZdlmWjqdRlX0wpQf33tjFV5iAST1yo6xRf8gcStBiXZh4PX4Lnbs7gJnCxgnBPEGyDEKtU6yrKs7/O3ud/43xYRcIblLoAozmUNqcR1ASj2xBHKnIVxOg/FWnhkDpIWmmL2k509Bh3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A secretmem inode can outlive its original file. An O_PATH descriptor
opened through /proc/self/fd keeps the inode and its unevictable folios
alive after the mapping and original descriptor are closed. The file
release path nevertheless drops the locked-memory charge, allowing the
same user to reuse RLIMIT_MEMLOCK while those folios remain allocated.

Move private-state and locked-memory accounting cleanup to inode eviction,
after truncating the page cache. Keep secretmem_users active over the same
lifetime so the hibernation guard covers retained secret pages.

Initialize private state after creating the secure inode. The filesystem
root and an inode evicted before state attachment have no private state,
so skip private cleanup in those cases. Once state is attached, iput()
handles file-creation failures and releases the user reference on eviction.

Fixes: 97d34aa65c29 ("mm/secretmem: properly account locked pages")
Signed-off-by: Baek Kyu, Kim <pocj8ur4in@gmail.com>
---
Changes in v4:
  - Restore private-state allocation after secure inode creation.
  - Explain why inode eviction can encounter a NULL private state.

Link to v3: https://lore-kernel.gnuweeb.org/linux-mm/179586776810.146060.16432032400935006500.c113-v3@gmail.com/

On arm64 QEMU/KVM, an 8 KiB RLIMIT_MEMLOCK allowed the original kernel
to fault a third 4 KiB secretmem page while O_PATH retained two pages.
This patch rejected that fault until the last O_PATH reference closed.
Injected security-init, state-allocation, and file-allocation failures
returned the expected errors and released attached state at inode eviction.
The hibernation guard remained active while O_PATH retained the inode.
W=1 used KCFLAGS=-Wno-error for unrelated GCC 16 warnings; secretmem.c
had none. KASAN, lockdep, a full hibernation cycle, and long-running
concurrency were not tested.

 mm/secretmem.c | 30 +++++++++++++++++-------------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/mm/secretmem.c b/mm/secretmem.c
index b3f79ad56..706ef6e1b 100644
--- a/mm/secretmem.c
+++ b/mm/secretmem.c
@@ -189,14 +189,7 @@ static void secretmem_destroy_inode_priv(struct
inode *inode)
 	free_uid(state->user);
 	kfree(state);
 	inode->i_private = NULL;
-}
-
-static int secretmem_release(struct inode *inode, struct file *file)
-{
 	atomic_dec(&secretmem_users);
-	secretmem_destroy_inode_priv(inode);
-
-	return 0;
 }

 static int secretmem_mmap_prepare(struct vm_area_desc *desc)
@@ -216,7 +209,6 @@ bool vma_is_secretmem(struct vm_area_struct *vma)
 }

 static const struct file_operations secretmem_fops = {
-	.release	= secretmem_release,
 	.mmap_prepare	= secretmem_mmap_prepare,
 };

@@ -274,6 +266,7 @@ static int secretmem_init_inode_priv(struct inode *inode)

 	state->user = get_uid(current_user());
 	inode->i_private = state;
+	atomic_inc(&secretmem_users);
 	return 0;
 }

@@ -296,7 +289,7 @@ static struct file *secretmem_file_create(unsigned
long flags)
 				 O_RDWR | O_LARGEFILE, &secretmem_fops);
 	if (IS_ERR(file)) {
 		err = PTR_ERR(file);
-		goto err_free_priv;
+		goto err_free_inode;
 	}

 	mapping_set_gfp_mask(inode->i_mapping, GFP_USER);
@@ -309,11 +302,7 @@ static struct file
*secretmem_file_create(unsigned long flags)
 	inode->i_mode |= S_IFREG;
 	inode->i_size = 0;

-	atomic_inc(&secretmem_users);
-
 	return file;
-err_free_priv:
-	secretmem_destroy_inode_priv(inode);
 err_free_inode:
 	iput(inode);
 	return ERR_PTR(err);
@@ -335,6 +324,20 @@ SYSCALL_DEFINE1(memfd_secret, unsigned int, flags)
 	return FD_ADD(flags & O_CLOEXEC, secretmem_file_create(flags));
 }

+static void secretmem_evict_inode(struct inode *inode)
+{
+	truncate_inode_pages_final(&inode->i_data);
+	clear_inode(inode);
+	/* The root has no state; failed setup can call iput() before attachment. */
+	if (inode->i_private)
+		secretmem_destroy_inode_priv(inode);
+}
+
+static const struct super_operations secretmem_super_ops = {
+	.statfs		= simple_statfs,
+	.evict_inode	= secretmem_evict_inode,
+};
+
 static int secretmem_init_fs_context(struct fs_context *fc)
 {
 	struct pseudo_fs_context *ctx;
@@ -342,6 +345,7 @@ static int secretmem_init_fs_context(struct fs_context *fc)
 	ctx = init_pseudo(fc, SECRETMEM_MAGIC);
 	if (!ctx)
 		return -ENOMEM;
+	ctx->ops = &secretmem_super_ops;

 	return 0;
 }
-- 
2.55.0

