Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CEC60606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 22:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tmre6bP0
Received: by kanga.kvack.org (Postfix)
	id A58EB6B00EF; Wed,  2 Dec 2026 17:19:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A08856B05B1; Wed,  2 Dec 2026 17:19:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 91E786B05B2; Wed,  2 Dec 2026 17:19:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0B9EC6B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:19:46 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7981F404DD
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:19:46 +0000 (UTC)
X-FDA: 85500461172.02.4DD4403
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	by imf10.hostedemail.com (Postfix) with ESMTP id AEECBC0017
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:19:44 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Tmre6bP0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796249984;
	b=n76I2RbG0nobVSMAjf96uRE7dFrud4TF4wUCva4cLKvqbGd6FgijHSbiqVdgf4dhCUF8C/
	tXJY7WBAq8KLqKj938PXFlp1gVcpiETeChZsfUDikuCqG+DY991wgdsDTwUfugHopMDKj2
	Fo0cUKNnwU10yNxm8TO46CslrP5VVIo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796249984;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=aUPaj5uL3UNO9F3JQ1Mp2ACdMQmXsdvU+b5ueHhsrlw=;
	b=IVIPIdzCFEIKBseq8iDld13I9O5QOIaXLKDh04UraSDOwIcskLj+w4VlLpZbnVlNg1bOI3
	IHwZFq/FvUJzpG3WZlODz/xF8JoF/q2lsj5z+0d8P2CGS1e3bxaDVsyNmZKmCYysWw0pTb
	olgPKbxolhEIIyfub464kgE9zqzChCA=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Tmre6bP0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so12204402f8f.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 14:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796249983; x=1796854783; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aUPaj5uL3UNO9F3JQ1Mp2ACdMQmXsdvU+b5ueHhsrlw=;
        b=Tmre6bP0iHwY/EZjp0niPL2uWCIa63aIs7DPoTY1tAY7vDI8ulymka0YAT4lsePxhC
         ENwzPIXVjv2A0rJoSzrZqKurg7Vhk96xWEG554r/juvpUo7hRi/zqjQ3qunqFQrfJ7cB
         uIdUdh87RU4Eo58cUwq0Nxz1IpcYAAqjAzwy7dL/dpOTb2Y9NySUUB4cxIgiuwO4R47M
         gNIyIkcDR4MUPJ641AR/ZeoirBRwVVWYl1Kx/OrzNu5MDj2TRnqxjsSvzlibXCBrQFTM
         Btsu15Oi1RqzkOGGh2ywO0mFtE12J3oepvvxtcIK3t7BF3UzjnYyFpy7RigWLixkp+BB
         WnzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796249983; x=1796854783;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUPaj5uL3UNO9F3JQ1Mp2ACdMQmXsdvU+b5ueHhsrlw=;
        b=Ciyu87qrOrUKiQGdb5ey81ihW751pwRks2stHC1CCaWerqQjDrDlUaNDXBfSleYhy9
         C2hZGLfuy6CzIcmdUZwMonlyBgNQS+63fj/51Puic2b3FKGSXYhE38krNRV1hKqGF7xi
         dMuEgL5IF9V+m5bYQWS4w5IMIl0iL9BblvIJWngPgYwzm+LWCl/KyiUnT9diREIBOcbv
         90VHHEfQ899VdwdjNhM8Gl9VaXydOxFJOYugEGct1bXLmoGLZEcWXrXfji8yINJm8z4o
         nv0syEpT1u71o+op2DMAdlzdH4Q34t8RYo/wv3kisYmF/SFTQIbKLZ/F1XF0oja6RQtR
         pU2w==
X-Forwarded-Encrypted: i=1; AL+hErGoDQVBcKmcXG3sCbtRVSBZSB9W6uU0dX9ug9T6c+Zlv/xQ84UBW1iMuPYKfrG0vWSz99tBi2xoYw==@kvack.org
X-Gm-Message-State: APuU4Z+g+Fdcf4DUEhAI/t8KvwsCKn/2hl5n452yuMuB/cyJGS801HKP
	TVszMTZ5Ve2ODnrHK9QbercEmi9fq9xhXrBB99brLdNZfe5kmng4Ak2D
X-Gm-Gg: AZFdTZeXx9scDABM0nQ7SHmYVrqekBP7o3LibptQIG2xb7e8MV7+qB0ggaQpLFE6F/X
	ZrLTpn6G8roTFHbYHWl1qrhD1d8pmDYxBprZgP23wja4pUSXOFN4Dm8VdpzIXhMTERt+T+AmHWd
	hsYZZ+wqSKE0+I33HWOjGB1kcn1VgQEtVM5FxIRals0VR3YSdBJTrmY7EDzsj7wfdTySDg65pAj
	bBzHuH6dliaSgHwlx4kD4JGQ9Zec7JkzWk7bid10igCMF884NrSdm5242tnwquwNesDEgAv01Cc
	rENNCZwT8NY/2QGsuoKTQWUErHGnf65MCtSNyI8l7CgjZAQ/9vwb9zgGegTqlbWe986ZJ7hKQnu
	/R1X0Cr0NQ4rH+SF8RZubQpEARfbI1GCfmDkJfv9JrCKPzIjSi9IKNdIZ/MUwYdZOSa1UZDq1e1
	q11wjxt7uK7Zy0DZFwR58xcylLXh8tTRL4b9Y01hENUEJgvyB6Y0KixQgSp3J/5MIzK2ZBKEWRq
	GH9t057PgRb7NLZuU1qvaJngURnaOkSpbTaoRBze+vjQNPyRsDn2qUEj5cawO4aA38h1GoISqwt
	5kLeLSCIreXSWTTcLEZNllCql+YfPYan+t3+hHE+xV+MIW9Bx7GwxYuPNV4x3xTN8OQ=
X-Received: by 2002:a05:6000:288d:b0:490:a3e7:8af3 with SMTP id ffacd0b85a97d-4abb73b516amr92065160f8f.35.1796249983014;
        Wed, 02 Dec 2026 14:19:43 -0800 (PST)
Received: from nobara ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ce93f4c487sm1901453f8f.50.2026.12.02.14.19.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:19:42 -0800 (PST)
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
To: Hugh Dickins <hughd@google.com>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-mm@kvack.org,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: [PATCH v2] mm/shmem: don't allocate the replacement folio with the folio locked
Date: Wed,  2 Dec 2026 23:19:18 +0100
Message-ID: <20261202221938.32846-1-azpijr@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: juidcjnws91crnbiu55w1d1hrsfdegi8
X-Rspamd-Queue-Id: AEECBC0017
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796249984-494661
X-HE-Meta: U2FsdGVkX1+3pLdzfMzq7xVT6hC0dX3w1T8ydx7wU+LVTC/BBn5KHCXJ8azjpu3XtLEz+u9YkdsuVY6gM1GpdWxy8tS6JkQY5znmGGc+AAhc0Dk/krF67cH8Y4pwdQWHHKSOSm9fYTyQF3afOGig4BmHny8FHoJtLlKkX5OTqVL7GXqwPpT5+H/a4MbxpDFjiddZvAgYNyA6j+mC4TJ08FrK7dBYNDx87zO84cmCkvIXWoyq5MnfwlntBgv5LfHO2UWZEQKlthbePHXbn92NaE655BYvHkjxBEcK9x8xobNgVKervAA6zXKZx42Dlfzx6s0Y+ev+X5L5hRmygZaXii+Gt4mvlfXJG5RxIgn0ig0pN0Xq4pW8mqfMpv5BoGUNiZvs78srT6ZL7UC0fMg+euXccpMlSQcHIeTWV8J/sCcnOW4S7sSZ70W58QbqADtKA15+rZiwI7N/Z6PandhoHPPjPlDyu+5JTfIywJcafTrTuP/wf8rBbOwLDm3AviwICEetYX/+GuGPpCiNc+n+wpXfs2eUSwFF+zmWxSwJP2jeST5bMyryoN8WnLBm8UMH3KNXt7XjHAQE/PpNqa2xAWBSRqC1L15QEQiKiY6DikDBp0gXo7JjOlICcGjABn11w+geD2vzrIL9RMdTkjz6qnfYxkW5jZoqyokQLQzhY6Mv+9IHOimnf7QlLBy8HwXqst0NzFAvzcY3pt12u35WKaPSJyV02CLJWFrWFdUsHnVd0N42692GLMsaq3xClmafE5wciVpAUbsPbkOx1db1usvJtcMxJQQFHqupNYTcAv44uRKx5Byqy2PTSmwaLwXQNE3vwg8jYC3LNAPyounIwdwXhLlkVN1DYieC9DGYVNbO3QtJbmQTH8QOTinJdJsDcuSd8NFYT9+Pmnr6xWKIHJb3qyQz4tF3cAYJsldR9CfgJO4e7oecmAoWV2g2HwM5lSs8TpH9URE+ZYNlB15
 AHeVD8t9
 satjNN7KmMK1NDDmyvNLezTN6Bp1rDErq+t19GGQteMM94pYVpHLZ0jkCFJ8Wbgfb9vda4HcuwMHHQC26o3j6gYdjfvnLLItMPMx+SOe4j4FbK/jqU9rcM8LuSbILo2pOAq2gP0Von6RO4VAscMs2x1kF+4uxldiVanCvI0kYTkVaLM7Nhha9yVS4CyrDZ3+SXxaXu0coy+u7ldTIR27kz8HPXvw7SQrzGsreSX7vsN4TcUN4abXDKij53OEh1y3ubtm/DdboSjkmPdRtg3ziV9uSURd4V7yBJz8ahdUBI2EHDEZuJenr9ueZLKs9DUa1ilpbhWjke7sHO02Vt6xJm1JglV6kX+noFHAJoBjmcGqb0xvyA8o7T8EBOsyYWhqtiuSaNEBQWMSCqR0AyHnYnbGWseSDGJ37ljqqgGEs/3Ig40jGgoafbf+/qh4YM9uy8LZVD3B4Jd/duYQliS1VDJ2m0niSTJHjdpY7x2HcjNiY4NqfNL+lPH0ijb1woi6x4utnIbKJB8H2LG8jBU9rwIwLqA3vAdX6sD9e9PlPpY482TAeItmQKDsn2oQvvWi+bjqJbKDG7O59P11cqxEzr9SGpBvFqukCFxPjJJkBpDQej+WWRBFCdv24CHV7i7sGyYNxLTTUAmdSqNnpzD/BZrALug==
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

If the allocation fails, shmem_replace_folio() still returns -ENOMEM
after the swap entry checks.

Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://lore.kernel.org/c45c8b8c-0ccc-4e0e-898f-039f84fe1e56@kernel.org
Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
---
Changes in v2:
- return -ENOMEM from shmem_replace_folio(), after the swap entry checks
  (Baolin)

v1: https://lore.kernel.org/20261201221305.93395-1-azpijr@gmail.com

Tested on x86_64 in QEMU.

 mm/shmem.c | 37 +++++++++++++++++++++++--------------
 1 file changed, 23 insertions(+), 14 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index e06dadd2be2c..80e96ac11aac 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2369,30 +2369,33 @@ static bool shmem_should_replace_folio(struct folio *folio, gfp_t gfp)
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
+	return shmem_alloc_folio(gfp, folio_order(old), info, index);
+}
+
+static int shmem_replace_folio(struct folio **foliop, struct folio *new)
+{
+	struct swap_cluster_info *ci;
+	struct folio *old = *foliop;
+	swp_entry_t entry = old->swap;
+	int nr_pages = folio_nr_pages(old);
+
 	if (!new)
 		return -ENOMEM;
 
@@ -2426,7 +2429,7 @@ static int shmem_replace_folio(struct folio **foliop, gfp_t gfp,
 	 * cache.
 	 */
 	folio_put_refs(old, nr_pages + 1);
-	return error;
+	return 0;
 }
 
 static void shmem_set_folio_swapin_error(struct inode *inode, pgoff_t index,
@@ -2545,7 +2548,7 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 	swp_entry_t swap;
 	softleaf_t index_entry;
 	struct swap_info_struct *si;
-	struct folio *folio = NULL;
+	struct folio *folio = NULL, *new = NULL;
 	int error, nr_pages, order;
 	pgoff_t offset;
 
@@ -2636,6 +2639,9 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 		index = round_down(index, nr_pages);
 	}
 
+	if (shmem_should_replace_folio(folio, gfp))
+		new = shmem_alloc_replacement(folio, gfp, info, index, vma);
+
 	/*
 	 * We have to do this with the folio locked to prevent races.
 	 * The shmem_confirm_swap below only checks if the first swap
@@ -2665,7 +2671,8 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 	arch_swap_restore(folio_swap(swap, folio), folio);
 
 	if (shmem_should_replace_folio(folio, gfp)) {
-		error = shmem_replace_folio(&folio, gfp, info, index, vma);
+		error = shmem_replace_folio(&folio, new);
+		new = NULL;
 		if (error)
 			goto failed;
 	}
@@ -2707,6 +2714,8 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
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


