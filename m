Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8972A606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lNiaOrHM
Received: by kanga.kvack.org (Postfix)
	id 0EAFC6B05D6; Mon, 21 Dec 2026 22:18:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C3E56B05D8; Mon, 21 Dec 2026 22:18:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F1A496B05D9; Mon, 21 Dec 2026 22:18:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id BF20B6B05D6
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:18:06 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5932212019B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:01 +0000 (UTC)
X-FDA: 85570159962.06.DF0F8AD
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf27.hostedemail.com (Postfix) with ESMTP id DD5EF40002
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:59 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=lNiaOrHM;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf27.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909480;
	b=K4okI5k3YmEHJbL2M7ME+6M39KQ4DQldtdFoBcXZzDltz69DAct7PtHhjd+VmiQY+LhOlW
	DSZ37GiY3wJyE1I1yji+PsG2adazZKi6Z02VCzHetWUaRsSsDrLtaAo1HNfsEi1u7KN8vN
	/oNrZXaNKT9SvoywMR4txb4Fiu6CYjc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909480;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GkyGiZIIAlaECV83M800qsAeUkm//rokfd4yAA3qnYU=;
	b=OqyXB/axYjWXVhCUgMFxoHCVsqd6HQXlchLQZdZKQ5Hxby3sCcNLAAy0I2L9+OxOv6as1a
	g93miYfWL7oI2UpyTwUMU1UccFaCPh1eE67qc7kyR+6eYjJF3LH552jh0u1bd3EjguIga+
	fN8fSKYvpOcMZUTTlTy5RBz/uZGP8Ug=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=lNiaOrHM;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf27.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=GkyGiZIIAlaECV83M800qsAeUkm//rokfd4yAA3qnYU=; b=lNiaOrHMMLg+l07rOGd9DHqC+K
	UENTd80QSN1J2POJuaYCCc8zI4ALaaaBccL+ytkG1MhWSMBG73sgVwJ9yo+7MYASlaFojZC4Eb0FY
	1cslJLl4MYlAlYVjETV7wfrO2PGpgwy0zxoH0kHme1bmJZyJJ0OK62qYeNKwqkAGqrRGPJve7jDK4
	3XaNbiZtBDsChxgM6flP41v3sKFgTclUx3ZD3QPUXYlBMJVCxCkVdQg5qMeWhoXIcEl2qfGGJUQ1Y
	inAx/kBUdTYdny7oeCC/venoEtJTHrlLvrCaAE070XP+hEZBhVLLdmPuF+9fVn8+G3tx5EbCmRSTM
	fiUfEQcQ==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNy-00000009Yes-3ZVc;
	Tue, 22 Dec 2026 03:17:59 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Sidhartha Kumar <sidhartha.kumar@oracle.com>
Subject: [PATCH 30/45] maple_tree: fix error handling and range restore in mas_preallocate()
Date: Mon, 21 Dec 2026 22:16:22 -0500
Message-ID: <20261222031645.121343-31-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: hmgwygio9p6fc6mqenjduwiiwe6p6kyx
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: DD5EF40002
X-HE-Tag: 1797909479-4199
X-HE-Meta: U2FsdGVkX1+TDvAahvEHfjdBivvR1Pa3rZzHnUzJ4zSGPhoq/ZsQR8exAduoAsiXobM7boI1CBb/XE/+YpXzuf4PNLzY/Vj+p1hlI6Oq4GUiARSPvjOiiarfav6wCfOA0lUVyaUUtCdYvRapcwGRF+lcc7b7lueXdTJBmDNvOvz1Sn5UcaBSMHRhvtSD91GDoQvhzVrFIS4OdUicXlm6jnINDa2Vr57u5SWYNZbrVtUHexewgE86ScsYNRpG6kH3dliiOF6/JHhvresLtmCJzyekRN2jX2jj8qQQBRoQtyCjshth7kZfx/3wP2OmEjHTi+GkmYhjAnEvjAM7q2LvFua3WBq1AH9lrGV120Kph+YKfKwg6sCHvHvExH+kn1GPY/iUksfuakZA0vQt6x+11SlgIYcyGxa0hykejFPLXD8jkTh8cQTZ06mNjGWbLPESKbGeJC0iUrEwSHmI0/Gryjue7SdfhRohCsaJ0UsEqfQDsAub58mAmvjTZuFfERAZhFwTDK3CVM5AfS9QH2vjhxQaJqvFKHUawJvXkr51F7FL9/glea2oQe4KDmmkwho+lJMFdnsfQdeb9xAgI5vjHdKB+3CFw7sHJkWopJxhZecage8nTrHZbqE7YYTF2DstQEKbiajm3A2XFK5YV13T7GKBysRfxPdNma/SbDHq9TSt8DmklS8b9GCSwRXV6RcaOE7Fedz3SNKSLJfv8IHDh5fEtgWnDBG1h0+Dz9Tz2ueOyUxCwbbZUTSqGoLoXFAq0T+cZLoGxcRFPXe01mR11F+i8s0s/9jRNabYbHKibVMpzz2LbaRCkhNHPvo2eHgLpVsK6JjPIBkv/nlVke5WQT/ZxY9yinow8MFv/MKhx2hSQNUJzbp1trPDYTZ8ZTKZkhZNBujim4Uvy6fpVqo7WnFd8v9O1buAwcSJ4L4ApnbLelHHPS5p8q8o4RrtVEP2fStnByWcrL2L+w2iLCA
 S8Lpvb+n
 CgbobPiDQXvF13vrhjE6MYPLH+Rb+6YQNa2IIl8btN2azsme3k94f7g9gOFXEYIhUzbPZF6uaFWG9wqIoN23FL49zE0CCLv0n1WsZPVIvLDxuwfGVu21ODU+JS9xvBLI0UGMF4zneWOVcy1U1Hvk3k+3NaV+CvdT+N7Ovmk4AU/bs8AHyHyydtRVqP5/XzNAs7wvySMu5KPC4kYAyyTuahSU/zhDsT6KJNEL8gtNK/Tp5rGpWU3yax4wlf7VNdo9BEPm3OPE5Qj+ZlLsZxHzQY9HIRodBPHYXHnjG27XhYybykFoJVkJ0cjRhBm4kfl2+dGXYHFMyRKvTIWgXGsPJN/jXPMo2K4CBhftjDRnaRK1kMrCMRpSVpkE3bkrvwf3Ro122r7T0S6zT+Nd/vOkLK0hOwtcL5/wakwVDJeRrxXVYJn4Vs2yWDZfNJ+HpqnGRNO176ydr/SQYYw3vmEyCW8VF58Btue1KZvGeuEPJEpCm2FeakuOfZcIPzdxI9asVN3ijKPpdWrlO/wyV5A0hGtSS+y+i9CphS4n3Rfr+EV2o2QONSg00m0BG4xEscjdbW+7g
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Return early from mas_wr_prealloc_setup() on ma_error instead of letting
later paths dereference the error pointer, and restore mas->index/mas->last
when mas_preallocate() fails with -ENOMEM after mas_wr_extend_null().

Fixes: 5d659bbb52a2 ("maple_tree: introduce mas_wr_store_type()")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 44 +++++++++++++++++++++++++++-----------------
 1 file changed, 27 insertions(+), 17 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index e20a6d2b53bfe..2796e41a3b899 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -3628,17 +3628,10 @@ static inline void mas_wr_prealloc_setup(struct ma_wr_state *wr_mas)
 		if (mas_is_start(mas))
 			goto set_content;
 
-		if (unlikely(mas_is_paused(mas)))
-			goto reset;
+		if (unlikely(mas_is_err(mas)))
+			return;
 
-		if (unlikely(mas_is_none(mas)))
-			goto reset;
-
-		if (unlikely(mas_is_overflow(mas)))
-			goto reset;
-
-		if (unlikely(mas_is_underflow(mas)))
-			goto reset;
+		goto reset;
 	}
 
 	/*
@@ -3794,14 +3787,21 @@ static inline enum store_type mas_wr_store_type(struct ma_wr_state *wr_mas)
 static inline void mas_wr_preallocate(struct ma_wr_state *wr_mas, void *entry)
 {
 	struct ma_state *mas = wr_mas->mas;
+	unsigned long index = mas->index;
+	unsigned long last = mas->last;
 
 	mas_wr_prealloc_setup(wr_mas);
+	if (unlikely(mas_is_err(mas)))
+		return;
+
 	mas->store_type = mas_wr_store_type(wr_mas);
 	mas_prealloc_calc(wr_mas, entry);
 	if (!mas->node_request)
 		return;
 
 	mas_alloc_nodes(mas, GFP_NOWAIT);
+	if (unlikely(mas_is_err(mas)) && !entry)
+		__mas_set_range(mas, index, last);
 }
 
 /**
@@ -5005,6 +5005,8 @@ static inline void mte_destroy_walk(struct maple_enode *enode,
  */
 void *mas_store(struct ma_state *mas, void *entry)
 {
+	unsigned long index = mas->index;
+	unsigned long last = mas->last;
 	MA_WR_STATE(wr_mas, mas, entry);
 
 	mas_may_init_lock_check(mas);
@@ -5028,6 +5030,9 @@ void *mas_store(struct ma_state *mas, void *entry)
 	 * overwrite multiple entries within a self-balancing B-Tree.
 	 */
 	mas_wr_prealloc_setup(&wr_mas);
+	if (unlikely(mas_is_err(mas)))
+		return NULL;
+
 	mas->store_type = mas_wr_store_type(&wr_mas);
 	if (mas->mas_flags & MA_STATE_PREALLOC) {
 		mas_wr_store_entry(&wr_mas);
@@ -5040,8 +5045,11 @@ void *mas_store(struct ma_state *mas, void *entry)
 		goto store;
 
 	mas_alloc_nodes(mas, GFP_NOWAIT);
-	if (mas_is_err(mas))
+	if (mas_is_err(mas)) {
+		if (!entry)
+			__mas_set_range(mas, index, last);
 		return NULL;
+	}
 
 store:
 	mas_wr_store_entry(&wr_mas);
@@ -5061,19 +5069,14 @@ EXPORT_SYMBOL_GPL(mas_store);
  */
 int mas_store_gfp(struct ma_state *mas, void *entry, gfp_t gfp)
 {
-	unsigned long index = mas->index;
-	unsigned long last = mas->last;
 	MA_WR_STATE(wr_mas, mas, entry);
 	int ret = 0;
 
 	mas_may_init_lock_check(mas);
 retry:
 	mas_wr_preallocate(&wr_mas, entry);
-	if (unlikely(mas_nomem(mas, gfp))) {
-		if (!entry)
-			__mas_set_range(mas, index, last);
+	if (unlikely(mas_nomem(mas, gfp)))
 		goto retry;
-	}
 
 	if (mas_is_err(mas)) {
 		ret = xa_err(mas->node);
@@ -5128,10 +5131,15 @@ EXPORT_SYMBOL_GPL(mas_store_prealloc);
  */
 int mas_preallocate(struct ma_state *mas, void *entry, gfp_t gfp)
 {
+	unsigned long index = mas->index;
+	unsigned long last = mas->last;
 	MA_WR_STATE(wr_mas, mas, entry);
 
 	mas_may_init_lock_check(mas);
 	mas_wr_prealloc_setup(&wr_mas);
+	if (unlikely(mas_is_err(mas)))
+		return xa_err(mas->node);
+
 	mas->store_type = mas_wr_store_type(&wr_mas);
 	mas_prealloc_calc(&wr_mas, entry);
 	if (!mas->node_request)
@@ -5145,6 +5153,8 @@ int mas_preallocate(struct ma_state *mas, void *entry, gfp_t gfp)
 		mas->node_request = 0;
 		mas_destroy(mas);
 		mas_reset(mas);
+		if (!entry)
+			__mas_set_range(mas, index, last);
 		return ret;
 	}
 
-- 
2.47.3


