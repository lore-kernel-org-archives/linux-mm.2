Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E46B2606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 22:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lNsmZwZ6
Received: by kanga.kvack.org (Postfix)
	id E45BE6B05DE; Tue,  1 Dec 2026 17:13:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF66D6B0631; Tue,  1 Dec 2026 17:13:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE7666B0634; Tue,  1 Dec 2026 17:13:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 662DD6B05DE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:13:15 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5FE8314012E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 22:13:13 +0000 (UTC)
X-FDA: 85496815866.10.711BDB3
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	by imf26.hostedemail.com (Postfix) with ESMTP id A67A9140003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 22:13:11 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lNsmZwZ6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796163191;
	b=Pwlunol3wzZl0Q2jNyXufhheEIjdPJzz6hvnulfZxILx8v/z4oBWlgQ/TxXqFmBZHdTKXK
	qkhcZx80LO+I/NoqsTSFA7N3zdZGU1H5M9zu0yrtw1kHdqYrqMptB04HXt4JaZyEtcxoTH
	YeaZnOhvKvKXMb73cPEqbeYiSmGRjK4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796163191;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=uugjDSD1zhgi+8bXXRCRGZk7aebiXY3HvMVIb1MI7dw=;
	b=gxERvhz1oliDIzlujo73XZ8klF22qsqSZln18Ip4MYzNdAgDIFnzaVv3AKEhlZ3tFYJxJF
	GF9YyCQldosFXuId3c9XOI7jFVo+R5BzroVnhTr44r6Utq00eB+ywdspl5IOTp6s0yCrza
	drtl7Sk+n80NJTk2JMlFIq8BTnpe8Y8=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lNsmZwZ6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso113957605e9.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 14:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796163190; x=1796767990; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uugjDSD1zhgi+8bXXRCRGZk7aebiXY3HvMVIb1MI7dw=;
        b=lNsmZwZ6H4HBMJsIBn3Ckd+lkr5RTP410aPQVV2WpJAPC2Ya9L4aN8wiCl1gtXitOK
         qIULtYrcF6RpEiW+rMe7AQrb2uP+WvTXaGAbKllE2OTljiJCxR2a3kSpAX4or5Os2h0O
         8htCqKbTU/xrJfTB53Cick7u/CGGwVKLJs4jGMoiuPkfOvHKbk0NVZZGRrE//h27O9L3
         8zfVqG2Ta2vynqRLLPuljuLWYMpl/hgl9PRiu+EL3Vxs1sLz3pp9Csf0uH7JHiYrqliX
         0UAIjaSdC8XiEj+ySqJvDWdEnXY6gVQub0H+wBjX/wnOSZ0grPUBl+js60rfBd0zgMq3
         m0iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163190; x=1796767990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uugjDSD1zhgi+8bXXRCRGZk7aebiXY3HvMVIb1MI7dw=;
        b=GUswundMuH9n20l6OLkvYRaewOzQ8NoY22YMlrKHQTexiHYbiuvUAGXN+9ZpVEcuIb
         gK9pGj2uh1SD+bh1dlP32pZ5XsBWCyp7LPkoKlVRVuxE8XEx21czKAQdhQN8L9aQLX4D
         +a6y1fklHz4h0DXTW00GIT2TOYUuW6rGmmaK6kCpu2mFp9NF2lLc1kvW/QSIgO+BsiLa
         fjGkW7Pwn9kJbC1OMgNhUjDTm6P/n/ankqC4Vk6EzYhLBbEXjWtXMW9tIsoOUK5Y0xVy
         N8Wuca7ZlLpgC4B8ZWcUhV6zQvEjwqclEJmKGBvDleDHu3vMBySFtPkO+CcpFlcB9EMc
         G+TQ==
X-Forwarded-Encrypted: i=1; AL+hErEX3VYvg3HHJl5ghp65lFaHqpDtJrXb3yTqOuTmn/UxELrkWbhRXwc4mSpHbmr12gZpfZU8FtiqlA==@kvack.org
X-Gm-Message-State: APuU4Z9cSV/3oCHAZ9njLmY/N2ikAa3qfw07LoSxcxKwAEyS+DfHldan
	yjhSHm5w+85SzVbr4zk5HerTwpS/zfFAIM2SjkfiJ18U3jKUbcbGDozJ
X-Gm-Gg: AZFdTZegBBoP4s6vTe03/mZABrxh6B/H+OTYdo7Rnh9VGCwo+fnhTPi8zANHCrHWTxk
	FZkZIP7ZYQjFSnfAmIXFFOVMf8ZYdET0zF6y9zP3WYMIEMKl2T1gjr48kFIVEIKuWdeLRPXRhJ2
	/NMMT0yflh7VuEgGG7QEOqpqkcMKwfMfsSJoosw5hkZU0vdbLeZCYz00z2FMQ3FsSxNFr8Y1IMg
	vLdtqZimLz2tBhPiFqTY34ObwwngFWemM2DB7JJaUFDgZqiWr2a73RkA9sURmz/R97e6YvhKPTu
	H0eqO3RJuymv3YB2obZz6n4YQEj+eI3nrxmG+DNH4V3mEONrRhgi9IX1XAffGUKjvgBiQ4vk4xq
	eaObICWIl8XFolmnjq9pxxf29O0rOh3IPriXUBC/7EICy0WC3VDSCeKfmCCAGF0/JdN1aAEiEhx
	oIC7AyJhb/uI+8D0zO6O4Ct7zgODSV4HCaQSIIfoOTi3rr9rtIup+NyPhrROfFwKYNdKZXHN3cF
	Lq3ULpYYUlkQBxGnRBwd9lt/0XUppb5Hy7WMBQEuUETtMg9nfg0ZaCR4Wffujg3+ePD8kgWEVH2
	PLJ5xl8Z4jPnvj3aywVQT73k8tGDX5sFnEfW/S62akm6gw==
X-Received: by 2002:a05:600d:6512:10b0:4bb:685e:cc41 with SMTP id 5b1f17b1804b1-4bba3e35821mr328744165e9.8.1796163189936;
        Tue, 01 Dec 2026 14:13:09 -0800 (PST)
Received: from nobara ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906640a2sm640481495e9.0.2026.12.01.14.13.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:13:09 -0800 (PST)
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
To: Hugh Dickins <hughd@google.com>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-mm@kvack.org,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: [PATCH] mm/shmem: don't allocate the replacement folio with the folio locked
Date: Tue,  1 Dec 2026 23:13:00 +0100
Message-ID: <20261201221305.93395-1-azpijr@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: A67A9140003
X-Stat-Signature: 37oc44es53y6wrnkwasq7honj9xqf5d3
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796163191-947422
X-HE-Meta: U2FsdGVkX1+kR0ftoCQSjZqcfiWp1KHpY6czc6x177UE+33xaSF4JlwuTYnqv/6GqCGrqvdQAUZEfuC1FoK2jPe8ZfhmapbOW94cVc2X18hHbWe9BeYbW35O8Gpwzy7Nmhr8J4rXZMD3Uy6CCXk0al39h1mF11OMpnqahMm1DfkjaT8jrsIZYoXmUqly+48Dokja86DKW3mSTtjYYNkRGKyhksKOrTg2j5Xsz/3/RMHlkPvBEw+Q/D8/xthJb/XSeEOufvMojzAx/sS4JgyrdtTRjYAX36uNKHGnXmj0SH69hhcI/Ok24gwJ1zAKigTnjUCQceg2hvBGfnHtRi3CIsfG8bhtTSU1BtLg6zSel7qf4+lgNFdyN3VY7k3uoTNlnKQkunInFSfqKfhaC7WzJSL1MOzF47R97xF7rpNFLnkmuQDIsz+cZ3w+iOorboKLBDNY2FzHW1/+o83DtMkBeANjTbnSpWuCCR9pQgpR5rPG3DxzPCsznQsispb5q9STGDrT3XBwO4HRI0aLU0PDU3JAru+ZR8GsXqetnEMd2cS/A49TZfu+Ja4lBZ/uYiBWSVr1Y/3PtpE7Rq8R/2olJ17yPeyx6e6hsoutuKI6vqc4df+mSVoZziL0xLHGNE/w5DfehHOIpyTcQ/M0Gx2V/TGPTCoeXqY+NsznynxgBLB0kA2yRUshkOqM46+e38HD4UdWShLukMsKMqNyCKdAk5GTNMxUsRAEDUPsh313XVd4okbscKP1b1pfCxUPld/ytXDY9Gb5XNb3IhuALqfHJ7nm52GoLt8o8bxW+Yr0etod+K4/+aAFor8tT+rTgxkJI8kyPuI7Fvi9wAiuSckt4V7ksK4ES+6Ol8Bky7qB2msc8kzm5Ip35aPQgbSYrqbxSbjl3BBPDig6EqMTObbqI8azT7YcUeWV5ZKLwWCDH7Lu0yDUSyI/aroU5FKrJjxnSbOl5o1w1HCP+djid0h
 35TztiWJ
 rVAysAcStsiwJcBQWDwKCsuzSBe1whTevrYAVIyGPyFd025CRPjBzG0AUrd5dqpa6JNLiVSIfojr5Lds6BSgtFr+AS4kFPdAf3H9TbmGNkwHi37Ys0J9dY+0TVrX46Q73z/SF1iVeDtb/9cf6AqfkKxfpdlMvjpCgshS+FgcLIcRhscuM34DSxHz38Bt61Dj0yBaQdBKg/s/R2cSU7kIte8GOTXb0e9EEPTc1Bebx1kg9Tma+F9ZNQsGqC79y4QUBfyX+rZ9+0A5aGN61SmTqyTqsDolCzEUyWm22mgiW9m1BW37kZ85pSfAzVkc6pbA7juPMPZLzceEkVYv9kozWvMskrejrn+Ua+HL33hJn0d9j6pv2lvMz3IOyQWx8tFQdupXy9v3uyQoQHZx3iFeQgWng59IELPqNt0CK5Bg7T6yIm7EBUxmjefWQikLvyOu9n/trMChMafYrrM3TFftA9K/QtORkRNEuZ54ZeL6VGfOuAcqZaTisbU3tS9/onT71ZAU2A9rooOmJNAiGj3sNOGVo9gXpqS6D9GOQVV8GSigMOfr4mqT7eODq9wNIaXjv7174tsFczhl119di+iIhfTfgElhcmeIHV+YVpucwBM6m8iRv5a55I+rJeJboP/5/Rvpkpz0J18/Yhw1WSHofyAufuQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

shmem_swapin_folio() allocates the replacement for a swapcache folio in
the wrong zone while holding the folio lock, usually with __GFP_FS.

The zone check doesn't need the lock, so allocate the replacement before
locking the folio. The folio can't be split in the meantime, since we
hold a reference to it.

Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://lore.kernel.org/c45c8b8c-0ccc-4e0e-898f-039f84fe1e56@kernel.org
Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
---
Tested on x86_64 in QEMU.

 mm/shmem.c | 46 +++++++++++++++++++++++++++-------------------
 1 file changed, 27 insertions(+), 19 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index e06dadd2be2c..3ffd54e4bfb4 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2369,32 +2369,32 @@ static bool shmem_should_replace_folio(struct folio *folio, gfp_t gfp)
 	return folio_zonenum(folio) > gfp_zone(gfp);
 }
 
-static int shmem_replace_folio(struct folio **foliop, gfp_t gfp,
-				struct shmem_inode_info *info, pgoff_t index,
-				struct vm_area_struct *vma)
+static struct folio *shmem_alloc_replacement(struct folio *old, gfp_t gfp,
+		struct shmem_inode_info *info, pgoff_t index,
+		struct vm_area_struct *vma)
 {
-	struct swap_cluster_info *ci;
-	struct folio *new, *old = *foliop;
-	swp_entry_t entry = old->swap;
-	int nr_pages = folio_nr_pages(old);
-	int error = 0;
-
 	/*
 	 * We have arrived here because our zones are constrained, so don't
 	 * limit chance of success by further cpuset and node constraints.
 	 */
 	gfp &= ~GFP_CONSTRAINT_MASK;
 #ifdef CONFIG_TRANSPARENT_HUGEPAGE
-	if (nr_pages > 1) {
+	if (folio_test_large(old)) {
 		gfp_t huge_gfp = vma_thp_gfp_mask(vma);
 
 		gfp = thp_shmem_limit_gfp_mask(huge_gfp, gfp);
 	}
 #endif
 
-	new = shmem_alloc_folio(gfp, folio_order(old), info, index);
-	if (!new)
-		return -ENOMEM;
+	return shmem_alloc_folio(gfp, folio_order(old), info, index);
+}
+
+static void shmem_replace_folio(struct folio **foliop, struct folio *new)
+{
+	struct swap_cluster_info *ci;
+	struct folio *old = *foliop;
+	swp_entry_t entry = old->swap;
+	int nr_pages = folio_nr_pages(old);
 
 	folio_ref_add(new, nr_pages);
 	folio_copy(new, old);
@@ -2426,7 +2426,6 @@ static int shmem_replace_folio(struct folio **foliop, gfp_t gfp,
 	 * cache.
 	 */
 	folio_put_refs(old, nr_pages + 1);
-	return error;
 }
 
 static void shmem_set_folio_swapin_error(struct inode *inode, pgoff_t index,
@@ -2545,7 +2544,7 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 	swp_entry_t swap;
 	softleaf_t index_entry;
 	struct swap_info_struct *si;
-	struct folio *folio = NULL;
+	struct folio *folio = NULL, *new = NULL;
 	int error, nr_pages, order;
 	pgoff_t offset;
 
@@ -2636,6 +2635,14 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 		index = round_down(index, nr_pages);
 	}
 
+	if (shmem_should_replace_folio(folio, gfp)) {
+		new = shmem_alloc_replacement(folio, gfp, info, index, vma);
+		if (!new) {
+			error = -ENOMEM;
+			goto failed_nolock;
+		}
+	}
+
 	/*
 	 * We have to do this with the folio locked to prevent races.
 	 * The shmem_confirm_swap below only checks if the first swap
@@ -2664,10 +2671,9 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 	 */
 	arch_swap_restore(folio_swap(swap, folio), folio);
 
-	if (shmem_should_replace_folio(folio, gfp)) {
-		error = shmem_replace_folio(&folio, gfp, info, index, vma);
-		if (error)
-			goto failed;
+	if (new) {
+		shmem_replace_folio(&folio, new);
+		new = NULL;
 	}
 
 	error = shmem_add_to_page_cache(folio, mapping, index,
@@ -2707,6 +2713,8 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 	if (folio)
 		folio_unlock(folio);
 failed_nolock:
+	if (new)
+		folio_put(new);
 	if (folio)
 		folio_put(folio);
 	put_swap_device(si);

base-commit: 996888d33a3e7fb548a0d85e85b4a5cfed0c8ec9
-- 
2.56.1


