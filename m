Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC353606A336
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UKy5D9pB
Received: by kanga.kvack.org (Postfix)
	id C51BA6B05B7; Mon, 14 Dec 2026 05:41:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C035B6B05B8; Mon, 14 Dec 2026 05:41:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B42566B05B9; Mon, 14 Dec 2026 05:41:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 85C146B05B7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:41:30 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8E7E2A02F9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:41:27 +0000 (UTC)
X-FDA: 85542247014.30.1A522D4
Received: from mta1.migadu.com (out-168.mta1.migadu.com [95.215.58.168])
	by imf24.hostedemail.com (Postfix) with ESMTP id 92FF6180002
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:41:25 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=UKy5D9pB;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.168 as permitted sender) smtp.mailfrom=xu.xin@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797244885;
	b=oezAUSn3SjtJh5mEBKxA9QprYBaYYsMIOsY/t/0dNnOyjbdRSmaxHtcZswfhzx1lhid1Pl
	ty5sWrIzKm7AP8aJcj5XcQhBMi7SKlc9Bm8Qz2ruk+7FaugFuZWSoeq8YL0JWTXdIRvJy6
	SAfS7Zo8btjDcd4Nf3aweVStE39GC6o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797244885;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yGPd47BFJ+6B//cDueZTc7AifLI5EYcuPxE4SeU/rpA=;
	b=hmrfqHc98OmAznibhaXKvWc24O2tleHsaC7W0RvHztjsPBLsKAECV9zjvD/YAV2vZF2LbL
	0aQ2a2r8rtCpvHMmfIgIsNlxRMBIxaREkCtSTs2TFlrSl1oXOBfPhMTLU3dO+tLjqS+EF9
	0c/DbLBpUyyw/QAiZjzAcvW54UK8SOg=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=UKy5D9pB;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.168 as permitted sender) smtp.mailfrom=xu.xin@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=FpN150MY9NJFHa0DoX2Hz7hMA2yadFZ5f6S+4PDFWc8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797244882; v=1; x=1797849682;
 b=UKy5D9pB0zG4e8gkRD2uMEqoa3c3XCRaNLgyBIv7lcHCSShYGg8VbSIUeuu2dug0FBua4RcZ
 R1aiU3vjuPTFHjN+UTruoAyqulX0YHGjCHtCvO5Si8+vArcO5I/whJRaUxF9wJi1h1ss+FfkpYQ
 Wvupx4eOw6dbkbtzPTsnjGfw=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 2b6dbf84073041e8;
	Mon, 14 Dec 2026 10:41:22 +0000
X-Mizu-Trace-ID: 2b6dbf84073041e8
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: xu.xin@linux.dev
Cc: chengming.zhou@linux.dev,
	david@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH v3 2/6] mm/ksm: factor out ksm_scan_to_next_mm_slot() from scan_get_next_rmap_item()
Date: Mon, 14 Dec 2026 18:41:16 +0800
Message-Id: <20261214104116.403528-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214103817.402352-1-xu.xin@linux.dev>
References: <20261214103817.402352-1-xu.xin@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 92FF6180002
X-Stat-Signature: mn5ajt44qsds57f9anbeb8w1e5poet44
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797244885-29866
X-HE-Meta: U2FsdGVkX18sCd2HS8zk1+VYHsheQcem/EatpC6BQIfKhA+HTVzDYWq2hDsQJrFrHzFRexcwOFos9GVHvwB1nPbAxRTnNIaYw2DNbw2bW6kA+2Sgr8x2Crv67wzIVawwf9xHGx2q6hwKgOqg7xIB9c9MYFLNJyT4I0sQyW89kM1FT7tbe9Cbn6zW/1Y4wqVjyUxUQ8XUtUOPK1jypaB4bfglaC1eJ7nMXEQwFumIaG8hxJFoStca9afRB+/gSXAKVO+jFPf5VOlyt49cvppxTVQ9SHJ+H1Oss5T0md1qnlNIx/pDz0+jZtITUuc8M1ch3r6IB5gKME3xhP1JoU8eMa94fRtft8VPVoQJpW34N5xBtxjursBMY2C9jkZau++3c8+unwBciWIJArLbkoD0qrVubtBHjSQHJAKCEjcgnQXTgS8y3n8PgYhs3JG73sFTlEXbnvs2jCPp0CAsmulvTErnEOOe7ufcYGqAbk7+JJ/EMQBhywbxHvbxRVXXrFLy5Tl8Aw0PQvRLeL+pxGUrMiPpe9/yTwlTm4qU1cbdICBBkyMyDz7fPQc+2vsD/TZQIlsVQBtX1gI6YxJOVEYSoZnqtnSDY4Rlyji2PZQv26OLpOR3qlvEKTMK4n+/iZDyajzzKoF9OiR2vWUyyKBoP/vHfB512Hg72GoWCct9HuEM+50bQT7h/1TcPht67309q/BjYcnLf1xxVeOdUXbdl0aP0+4wgIrjTD0mIY6awlehvAVtn1ZZeBXDslRbsRvzg6Am0vzfjQuGo34mY+AAbKC+Y1s4Q8L0bAns3FL4q2FWQJmz3uOaCKDnwbin+MibQNOsL8Sg1WpHKSLzoLi6EnIUToPwLHt2Y3Q7Q2QSuoAUBt1R3XJoJqA2ZwSXs/VNYa3ulp9Kscxn/Te+BBZ4/JmAza4QMm9aa5UT9r/BZ/Acem8vExQcZ+BBcVrGZyXFvRumEjsLCoVIPZMRqBg
 0mEO4Oys
 UyAY6IJWbSaVupEFdaN/Snln/HUNFkbQjm3iOvaDnevSzmch7SewRvN2VieedUE2nu1myV+IC5rII+5mMFkxpW0kZPLdmRaX0D9BbDaAlKpz32wqGsEKUbrx5MJ4IR1zCbIT8QzqYxbJasIqp3EV5Nd+4MonIUZnC6jXXxr9G5Rn+mXGgwklDgTZi8sTSqt0b/2C/Wn1f9ZtUbrDNgeTtWIXx8OtX8ME1KXSQ+ZX9BK8ht+s9d8TNKJGAkV6TqXnHTJpdPhQS3OxmbocE8OO9X+nqWhNA11eY5lEPGkRrwqC6+cXIcUVIPjw2PA2StwCwAkQj+VMFXlTjUILrGN3sF3MlbXtdaRVcpK/yzQFbGHkrKGnkjJADjQ1qJWnm783tIRqHjnHroUH7TSAraAWT+TPKStw+4ora4uNJq7rTULOjl9JGUsvdYZ5qVBLDZVoYBq/uxe1eW6VZQuQXHrkCS3uk7hcjzizhsQFcrldr6fxZ07Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Xu Xin (vivo)" <xu.xin@linux.dev>

Extract the logic for advancing ksm_scan.mm_slot to the next mm in the
list and cleaning up mm_slots without mergeable VMAs into a dedicated
helper ksm_scan_to_next_mm_slot().

No functional change intended.

Signed-off-by: Xu Xin (vivo) <xu.xin@linux.dev>
---
 mm/ksm.c | 93 ++++++++++++++++++++++++++++++++------------------------
 1 file changed, 54 insertions(+), 39 deletions(-)

diff --git a/mm/ksm.c b/mm/ksm.c
index 9bc15dd98475..4f35a69d65fd 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -2767,6 +2767,59 @@ static struct page *ksm_scan_vma_next_page(struct vm_area_struct *vma,
 	return NULL;
 }
 
+/*
+ * Advance ksm_scan.mm_slot to the next mm in the list, and clean up the
+ * current mm_slot if no VM_MERGEABLE areas were found.
+ *
+ * Called with mmap_read_lock(mm) held, and returns with it released.
+ */
+static void ksm_scan_to_next_mm_slot(struct ksm_mm_slot *mm_slot,
+				struct mm_struct *mm, bool should_remove_mm)
+{
+	struct mm_slot *slot;
+
+	spin_lock(&ksm_mmlist_lock);
+	slot = list_entry(mm_slot->slot.mm_node.next, struct mm_slot, mm_node);
+	ksm_scan.mm_slot = mm_slot_entry(slot, struct ksm_mm_slot, slot);
+	if (should_remove_mm) {
+		/*
+		 * We've completed a full scan of all vmas, holding mmap_lock
+		 * throughout, and found no VM_MERGEABLE: so do the same as
+		 * __ksm_exit does to remove this mm from all our lists now.
+		 * This applies either when cleaning up after __ksm_exit
+		 * (but beware: we can reach here even before __ksm_exit),
+		 * or when all VM_MERGEABLE areas have been unmapped (and
+		 * mmap_lock then protects against race with MADV_MERGEABLE).
+		 */
+		mm_slot_remove(&mm_slot->slot);
+		spin_unlock(&ksm_mmlist_lock);
+
+		mm_slot_free(mm_slot_cache, mm_slot);
+		/*
+		 * Only clear MMF_VM_MERGEABLE. MMF_VM_MERGE_ANY is the
+		 * per-process setting inherited across exec, so it must
+		 * stay set until userspace disables it with
+		 * prctl(PR_SET_MEMORY_MERGE, 0). A later mergeable VMA
+		 * re-registers the mm through ksm_vma_flags().
+		 */
+		mm_flags_clear(MMF_VM_MERGEABLE, mm);
+		mmap_read_unlock(mm);
+		mmdrop(mm);
+	} else {
+		mmap_read_unlock(mm);
+		/*
+		 * mmap_read_unlock(mm) first because after
+		 * spin_unlock(&ksm_mmlist_lock) run, the "mm" may
+		 * already have been freed under us by __ksm_exit()
+		 * because the "mm_slot" is still hashed and
+		 * ksm_scan.mm_slot doesn't point to it anymore.
+		 */
+		spin_unlock(&ksm_mmlist_lock);
+	}
+}
+
+
+
 static struct ksm_rmap_item *scan_get_next_rmap_item(struct page **page)
 {
 	struct mm_struct *mm;
@@ -2874,45 +2927,7 @@ static struct ksm_rmap_item *scan_get_next_rmap_item(struct page **page)
 	 */
 	remove_trailing_rmap_items(ksm_scan.rmap_list);
 
-	spin_lock(&ksm_mmlist_lock);
-	slot = list_entry(mm_slot->slot.mm_node.next,
-			  struct mm_slot, mm_node);
-	ksm_scan.mm_slot = mm_slot_entry(slot, struct ksm_mm_slot, slot);
-	if (ksm_scan.address == 0) {
-		/*
-		 * We've completed a full scan of all vmas, holding mmap_lock
-		 * throughout, and found no VM_MERGEABLE: so do the same as
-		 * __ksm_exit does to remove this mm from all our lists now.
-		 * This applies either when cleaning up after __ksm_exit
-		 * (but beware: we can reach here even before __ksm_exit),
-		 * or when all VM_MERGEABLE areas have been unmapped (and
-		 * mmap_lock then protects against race with MADV_MERGEABLE).
-		 */
-		mm_slot_remove(&mm_slot->slot);
-		spin_unlock(&ksm_mmlist_lock);
-
-		mm_slot_free(mm_slot_cache, mm_slot);
-		/*
-		 * Only clear MMF_VM_MERGEABLE. MMF_VM_MERGE_ANY is the
-		 * per-process setting inherited across exec, so it must
-		 * stay set until userspace disables it with
-		 * prctl(PR_SET_MEMORY_MERGE, 0). A later mergeable VMA
-		 * re-registers the mm through ksm_vma_flags().
-		 */
-		mm_flags_clear(MMF_VM_MERGEABLE, mm);
-		mmap_read_unlock(mm);
-		mmdrop(mm);
-	} else {
-		mmap_read_unlock(mm);
-		/*
-		 * mmap_read_unlock(mm) first because after
-		 * spin_unlock(&ksm_mmlist_lock) run, the "mm" may
-		 * already have been freed under us by __ksm_exit()
-		 * because the "mm_slot" is still hashed and
-		 * ksm_scan.mm_slot doesn't point to it anymore.
-		 */
-		spin_unlock(&ksm_mmlist_lock);
-	}
+	ksm_scan_to_next_mm_slot(mm_slot, mm, ksm_scan.address == 0);
 
 	/* Repeat until we've completed scanning the whole list */
 	mm_slot = ksm_scan.mm_slot;
-- 
2.34.1


