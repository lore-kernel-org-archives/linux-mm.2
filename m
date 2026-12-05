Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C7C8606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 16:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c9Vszoq8
Received: by kanga.kvack.org (Postfix)
	id A5E8A6B05B6; Sat,  5 Dec 2026 11:53:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A0FF16B05B7; Sat,  5 Dec 2026 11:53:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9257F6B05B8; Sat,  5 Dec 2026 11:53:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6803C6B05B6
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 11:53:27 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 64EEEA06BC
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 16:53:25 +0000 (UTC)
X-FDA: 85510525170.15.1BA5DB9
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf09.hostedemail.com (Postfix) with ESMTP id A708B140002
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 16:53:23 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=c9Vszoq8;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796489603;
	b=GNVuIVeHoClc0wxQfIhpE788bQ+Ne3HqSvZTUQeoPrPntP2bOYsC67LM8pXR8z6jbljG4y
	i9ivkclffAe1iZAc63i0ESJGWkqGggc+/qm6bdoSDZ6IGU8Eub/p3umnWkLfQAgnvvk8RA
	ipJqi2V/hZB50166pA/1v8le9WWAnnU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796489603;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=WK/+S57UGSSAHl8oYBoKh5Xi/Xl9LqBA5BL0+LEHP80=;
	b=Ds1vwg7MHROyPiONHxT0clydw9jnxDys9fk7g8/uh5//Iu5eoqwxGjQZwa3j2T9sASd2vN
	UNn+R8YmUm6GBxSlDe1Eqx4b8n1r/QfS3ZNlzDfUHIarDruRwdn7poN/n7ZALsMqpWn4M3
	EjQlt2aOE2mJo+xlq9jVI2rS7JBF52Y=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=c9Vszoq8;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so18728325e9.3
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 08:53:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796489602; x=1797094402; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WK/+S57UGSSAHl8oYBoKh5Xi/Xl9LqBA5BL0+LEHP80=;
        b=c9Vszoq8mVaxGBGM/KsqunrAqwXuSOa4ceqct8s8m5WyV+kWmgMlb9OH17RQ6UKiNj
         g6vzBDRyThXxtWv/TMjf/zegD0rp+xTWsq0cYD0MJBNDR4NBmxU6fzTmu90kpgvTVqwL
         KcFjB3myszT1VpJfo+z5ihVW0O7vTEvUfv7nufgDthOMsSUwxJATPso4VVYxhjZxOAvU
         HYxYyl8I0g8w1X+ipLgGo4PgIlaThySQVmFe6/WwoE8L/BYRIkjwSZiJC5jF6jBcQ2o6
         RMHpibzrvb204qeJ5dShMZQO4TipjIQrhb/68UWS86oWdsGLplOCdPEKfVLu5dERIvPt
         IU0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489602; x=1797094402;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WK/+S57UGSSAHl8oYBoKh5Xi/Xl9LqBA5BL0+LEHP80=;
        b=dPmADQ0i4TNNzTP5Al814U1/SKWNGpGnzMEkuRqhyWJ+bWmiaOsDz8WurGP4DDo3ZC
         Az3R2NAToEO6n2g/PYQL3pcHCxRewmEsNo9veAYDldoGmgdo11bgSlb6y93WBEc5iXD6
         BffQoXKYheeqLdWJqA3Kk1PCmXnoeCfqs9EMV0JMXbu000t3tENwJMyShxchLVAIRq12
         B3ZvP0OkpRkF6hTyrmSdFgU2tsn+cu3lHZ4V127bZdYCUFMkEIF5VN4Lu+Ks6gEvMxBm
         DtQtzoetya2iK6GvONarQEjtHmt0qwZ4pB9NvU8nqSnaUeKGCMbJtl8kSw1HVSRAI0Xy
         SE/Q==
X-Forwarded-Encrypted: i=1; AL+hErG6ihaS5vdpRp6GekB0h2GxtyTbF2GhSWsINor7GHwqobnloj8fmWRJgD6IB8mr6yNOGOY/S4jt6Q==@kvack.org
X-Gm-Message-State: APuU4Z/bgzrDc6TWYtXYuDZQoyBmphxR4PLk+YSA3EPIEI8VwCYdDn3X
	LbUcIZAfu2isczWnPxnbR9C2uvd0KfX3cXK/HoCgfVe9y/3ks16yt5PR
X-Gm-Gg: AZFdTZfnXIQAfueHKGfZXNIPt7yrCPOl/xi5ZcjqItw+2sNHl7eMd/z87qX28tWpxZd
	y3LBsjcOjUKZjyi/+9nI1PuB7EXs+B2fNh6cx5qmvtcZaQd+bxX2G/1aT5Kgm09N2X1L8TNC0qY
	8zIVvKHRrQkZJYZl29N4ii1qCr2/3mVGriVFxY+biq5refrfz8aDRy8h0u2Kn7Z3ZgpGuc8zEdu
	BIaxvi7kNvo15JrMjff5A+biEXCE1c6iBKcLduL6GWcZWUHyNK0mg83ek26wSh2XqhXAhw4LA6e
	pYMBLU2/OI9dsHkzx7r6itYxBjn3UZfdfNO9JsAYp6tJYqyrz2eDCfHlxz43rBtNHUpm+M88Lqm
	t4VHu/W2sfuASAkkdzyNZFo5mf0KbkHhnOe3JDRKDyfi9VAGz/NUYIuHJA/irYM5E8uDvrXWAdL
	B+50cngZwFK0vgiqBp7uxyFi8KOl3l8P38ctqlt7YmoWSNs3qxllrgkEY45TEAWdyvA9pcGEMus
	K/Yo8lRkp0wBQfaXzJX8GlmTBN7SDimZrKxSP4eAI6cJp/VEf0Ln2uAR3zmFUbOkIUBgY6DYbN0
	QrG9CI62UTQLaoreB0SgYyd5vfnd3KWWTUyJbHOANLE3Mg==
X-Received: by 2002:a05:600c:a16:b0:4aa:2339:a375 with SMTP id 5b1f17b1804b1-4bbeb879e24mr109744125e9.13.1796489601977;
        Sat, 05 Dec 2026 08:53:21 -0800 (PST)
Received: from nobara ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm149807015e9.8.2026.12.05.08.53.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 08:53:21 -0800 (PST)
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
To: Hugh Dickins <hughd@google.com>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-mm@kvack.org,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: [PATCH v3] mm/shmem: don't allocate the replacement folio with the folio locked
Date: Sat,  5 Dec 2026 17:53:15 +0100
Message-ID: <20261205165318.114891-1-azpijr@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ypffp7b9xx7t4ciha3b5cd4pprb1md9c
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A708B140002
X-HE-Tag: 1796489603-887732
X-HE-Meta: U2FsdGVkX1+7+st04G9UDoPJLTtUROkCxMrITnl9sfEVFPD0KLpGjk0EXobfvnQ7oaJfTX9Mo+jVaU2TyfIQ3UrVTzkcyEZqaDYt0NBW68/ULMhb4oNbPoZH2wcw7O9KioYU4qFJAF1AF8kGAd7rh51HJoiYxKLN1qyqOItnnWlxd5hyweUteWxM5ESs8GUpt3s3xw+KEoOCGIk+YBvbSiUwAu5DLYw8IuJ1ixcs0ru3WWHX0Mg33GMj8k+bFDng+cXatvEFfwoRXEGwNUSxKCVMGHN9xdWe/mRYlbakURueO832b0OkVcPhyYp9ZQKxcKSGVtWRtbB+gqbM7AOEOKmjGvR6QhtpbZAFwexvsTDnklrY94twShFG/SyuG14I0etKA1Ya5teLTlqqfnRc6VZOnSTqfbORD6+kb/1eqSOkbyan9i10aTRmrIHKfLHOHc0GkKW3U/X59C1bex2eAC4iDcqRm8A+CJhT6xyqcA8GUYj9KMxb9ajuTugXRXBYJ+CHtlEYiNNzwW88kUXBc7elux6xGhuiZ7sTH6J2NWGKxYyOsV5WoleB+ZOwYZZ14wfwHqGzdlvANvr00Rqmpk7X3HcshmaGX1OgjtvMsOWvnRzLxIKf4nTWJYpUS4Bko/xS1FRZfvxBmk6vanNWQR937AjorPSmf3n38jJvR4ucLqDWN1pVNTc9v6KsCCKXjuaJPRAtljIVhiX6wyZozOn1ldgAPj1Z5c0T/Ny/KFtC7xs7pn0C6ovqwemUjNtfTh047axUOs667xZ3sGpgU4deioDBKRxPnOUi3ocMf8lASeY0QmpcPuA/pgOnX5FcNubR6v2tfmLT/flVmrU71TwPCFp0aJ/BttxCgCWYk9lg6OHFR6MJl0ORK8L6xEVfe9uN0Sd/f7Cesard9YGJYlgaBIRNIbkv3cSoRJZq/IYGfCVEj1Jcr7iQyIGHK56jdsTBqM4Ws4JOYiuoZgW
 K85ZbCLz
 cL9pbH74XrbivcRFuGv6rAsJ1d9IxCtI/mB85cK+E1ODiTOYgl72S0P5A7UNM3xmXp9s0xms2VFnTUZmQWXrTP+STWGtK9tfIh+pxYFXtKU3Zgs+EdvnvGmq0Ppk2XpPY16rHcrExXEW02Ej2aqZ0d0bBdk9W91YsuPeT+M3dUJPFJ7dez6yr/n1eABU8CYIlldVpOUNyQLxF1ZlStxQ4jtzUulzWYGwGm/d4Ig85NK80P769TG0u+ziZwZaUJ4YGzy0XsuYML5hNvWdr1tRDli2nwP4bmRko2KmVAdo2RBPP45rFS3joRhm/rcCbwpC1E/wKYk54hHN1J9K/wEO/namjBpoA/znk70puCQrlEme+yGNNPxJzWdb85nu4DM1TkdltlKlzPwLZKZzilEJXNk4m2w95AKtmunzxKZLChCTniVYrKruBcrH9TgxW4m/epvtJ0nvMa3y5pjooaNkcEc2DmE9a2KCigICq6N2Qgsk5SAEfxdsaEUQZvC5kZu8/M5g7V2rxQwJewXyhA2ljatJzEjDy9TaZhzTp8UL24nTa8zmbqep6hpaaTpjgTYFgj0PkHGd5dootZJ2ZKWQZwyUxVp2v9zPZFe/8tqG+pf4lsaXXTK3nBlF410/RecWiAHw+TdP21YCvBUA4LXtj9uyqYw==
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

If the allocation fails, shmem_swapin_folio() still returns -ENOMEM
after the swap entry checks.

Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://lore.kernel.org/c45c8b8c-0ccc-4e0e-898f-039f84fe1e56@kernel.org
Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
---
Changes in v3:
- call shmem_should_replace_folio() only once (David)
- return -ENOMEM from the caller, shmem_replace_folio() is now void
  (David, Baolin)

Changes in v2:
- return -ENOMEM from shmem_replace_folio(), after the swap entry checks
  (Baolin)

v2: https://lore.kernel.org/20261202221938.32846-1-azpijr@gmail.com
v1: https://lore.kernel.org/20261201221305.93395-1-azpijr@gmail.com

Tested on x86_64 in QEMU.

 mm/shmem.c | 46 ++++++++++++++++++++++++++++------------------
 1 file changed, 28 insertions(+), 18 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 2e0ca70da2bf..6285da732705 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2370,32 +2370,32 @@ static bool shmem_should_replace_folio(struct folio *folio, gfp_t gfp)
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
@@ -2427,7 +2427,6 @@ static int shmem_replace_folio(struct folio **foliop, gfp_t gfp,
 	 * cache.
 	 */
 	folio_put_refs(old, nr_pages + 1);
-	return error;
 }
 
 static void shmem_set_folio_swapin_error(struct inode *inode, pgoff_t index,
@@ -2546,9 +2545,10 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 	swp_entry_t swap;
 	softleaf_t index_entry;
 	struct swap_info_struct *si;
-	struct folio *folio = NULL;
+	struct folio *folio = NULL, *new = NULL;
 	int error, nr_pages, order;
 	pgoff_t offset;
+	bool replace;
 
 	VM_BUG_ON(!*foliop || !xa_is_value(*foliop));
 	index_entry = radix_to_swp_entry(*foliop);
@@ -2637,6 +2637,10 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 		index = round_down(index, nr_pages);
 	}
 
+	replace = shmem_should_replace_folio(folio, gfp);
+	if (replace)
+		new = shmem_alloc_replacement(folio, gfp, info, index, vma);
+
 	/*
 	 * We have to do this with the folio locked to prevent races.
 	 * The shmem_confirm_swap below only checks if the first swap
@@ -2665,10 +2669,14 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 	 */
 	arch_swap_restore(folio_swap(swap, folio), folio);
 
-	if (shmem_should_replace_folio(folio, gfp)) {
-		error = shmem_replace_folio(&folio, gfp, info, index, vma);
-		if (error)
+	if (replace) {
+		if (!new) {
+			error = -ENOMEM;
 			goto failed;
+		}
+
+		shmem_replace_folio(&folio, new);
+		new = NULL;
 	}
 
 	error = shmem_add_to_page_cache(folio, mapping, index,
@@ -2708,6 +2716,8 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 	if (folio)
 		folio_unlock(folio);
 failed_nolock:
+	if (new)
+		folio_put(new);
 	if (folio)
 		folio_put(folio);
 	put_swap_device(si);
-- 
2.56.1


