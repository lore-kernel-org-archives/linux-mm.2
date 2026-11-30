Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CBF57606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 13:06:59 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 753036B05B5; Mon, 30 Nov 2026 08:06:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 705D76B05B4; Mon, 30 Nov 2026 08:06:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 580B56B05B7; Mon, 30 Nov 2026 08:06:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 08B786B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:06:37 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 860231A099B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:06:37 +0000 (UTC)
X-FDA: 85491809634.27.5B75B4D
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	by imf11.hostedemail.com (Postfix) with ESMTP id 633D540013
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:06:35 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf11.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.130 as permitted sender) smtp.mailfrom=pfalcato@suse.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796043995;
	b=8L4NmFjIiyoWwhv6SP7pl8Bwonog81nI+EM+6p4iX3e8o+TB7By743liF8qEzwZ4BoUaQ8
	owEgdtpfH1bUBMTxmJtruGIabVes/SX2zGnFhEiOasH5VuJu9nmWTjYg7OqC47TIBLvIaV
	Ccz5gQa3J9dRyCOBjh/VMKpxra0Gu7M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796043995;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=p4I8YmF/ZwlmSUi2V55kwjKEhfNCuHWxnHzeV71TEnM=;
	b=w58V86BI9MNX6pUAz+wKFS0X1lQHkkf2ot90nPoD5D/Cz84gLBW5jf3Fphzw+fjFpV6gtb
	0QQuVIeZf2KlNBi2vOsnnjLu+AuihyAb7gANmxrJyfnikeHfSyYnRKy0Gz/BIbHH/TMwp2
	h9Wt7B7TfKof413JUYUKVK7CfV0fBdo=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf11.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.130 as permitted sender) smtp.mailfrom=pfalcato@suse.de
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 7D97D21F67;
	Mon, 30 Nov 2026 13:06:33 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 03A1113485;
	Mon, 30 Nov 2026 13:06:32 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id lXDhCNZ0DWvROgAAD6G6ig:T6
	(envelope-from <pfalcato@suse.de>); Mon, 30 Nov 2026 13:06:32 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: stable@vger.kernel.org
Cc: Pedro Falcato <pfalcato@suse.de>,
	linux-mm@kvack.org,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: [PATCH 6.18.y 5/5] mm/gup: limit pagecache folio refcount when grabbing references
Date: Mon, 30 Nov 2026 13:06:28 +0000
Message-ID: <20261130130628.389952-6-pfalcato@suse.de>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261130130628.389952-1-pfalcato@suse.de>
References: <20261130130628.389952-1-pfalcato@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Pre-Result: action=no action;
	module=replies;
	Message is reply to one we originated
X-Rspamd-Pre-Result: action=no action;
	module=replies;
	Message is reply to one we originated
X-Rspamd-Action: no action
X-Spam-Level: 
X-Spam-Score: -4.00
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 633D540013
X-Rspam-User:
X-Stat-Signature: gchobu6wj66484kjtg5niknunr9x3fce
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796043995-315404
X-HE-Meta: U2FsdGVkX1+1/76krM/wY3xKtYlz30AhAUOC34MmG2nvPVNxmiEaw/pwtazAHHl2wFW0R+H+HHPhM7IWRgZcXuawA9EH4ASd3zCO/jcwQTYVB6Ji1Bb9iBA7Rqrftnvafnq8juz4oFUh3MYDmkSqXc90IWso8ikSr58/ybbnVYgiLGj8hmd5U6aC4WIeN8IUuGu0zqClpZEKzQj8Vppvwsi8NbrvQ1T+E65ZMt9vQ8FwUC0a1CN2OXIjzsDSjeLuEEx1EH4luzMYn0NOTootHCGbAfksvqRmSdMMXIq2YZ+COuLEat/1sMbg9ginTbMmr+H4fppxRhtzBOgvr7pmRJ3ZPtOtfkILqcOHm31x2yjZf0KV7NyOCT1hHhV1WknYlRfywJbTYVKij2U6U/oYvyY4CBQOlWcR/tmIRyx4xjEHM1beDrDEjOQAblsRsVohRLZ4/3UUBlg8rHlJpeJIdk1UDIftipSuYchyKLoFKSAHNdScIX0W+rFA5SyL4GkbkM/mrU5cA7GLaUTafOHXHgdA+vhxDhyGmYnjIL9hIBlBxZBn6BxKBFPsBhJVHY7+srESKoXq7BN7d2mLnRKlqnxQpfo8w2yW0e8kOU8ePKVZb7bxUfhw1PaoJH8DAyeIVo/WCvET5HGUHR7KRPEYYHxBvkn2PsPqNi01YercCvHXK+5LtlzS1DGoZ84dxuBbK2iqDZPFTHj50VojIpc3jhQO0r0xpcSp2n1or6KO7R3i/Aq07XAnYc5lHuGe9vK9mqOq1q+YQiphMByub5vASKG5gUUM3/pvNNb60PCtJh4JNly+M5ruP5ez6dJkuJf2/jZTd6oMlpsPtlpcg2b31Qas5E3/TUXMcozB1GOKsDfSoIPk14KPa1oa6ysUqraQCl566en9iwZgHepQEyo0dKuLeeuRsaYw+oJFH1VCa4uzvRTsBYmbdmO103DYKvjTGEE+GNPAJ4/DAyAa3n+
 mdg4BqWN
 rsi9DyRtSxfYK4+mQzoM8367x1ZIybOVwj700/EAKq5w+34fRLNUnlbdepzxfx71uBcYYjO1+H/rIAsom8YfVfD3D1a6GVrRHkwxGyAvqG0/BliAbB7roWLo9+cr/czAgZf+d/pZCrSjXbP14fHaeJlvhqdR9uKrp6ISKS4yufCFqGVEabGpG/+R0Wv2B0feXVW1llfewdBp2yNEadRBKPUNJO/pgBlwAoCkd7btwvfeD5pbt8WUh2vky1ks8c5Mht3BRjQZ4LOg+PbnVg5n3tVMwNg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

Let's add __folio_ref_count_over_limit() checks in fast and slow GUP
before acquiring additional references or pins.

Keep it simple and use the check for all folio types.

Also propagate try_grab_folio() errors when grabbing additional
references in __get_user_pages() and in memfd_pin_folios(), so hitting
the limit returns -ENOMEM instead of -EFAULT and -EINVAL, respectively.

Keep the existing invalid-refcount warnings.

Fixes: 800d8c63b2e9 ("shmem: add huge pages support")
Fixes: 99cb0dbd47a1 ("mm,thp: add read-only THP support for (non-shmem) FS")
Fixes: 793917d997df ("mm/readahead: Add large folio readahead")
Cc: stable@vger.kernel.org
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Pedro Falcato <pfalcato@suse.de>
Link: https://patch.msgid.link/20261112-refcount_overflow_stable-v4-5-ad3deef0bd23@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
(cherry picked from commit 2d9bcd380585abc436f055fbb618b34f98882004)
Signed-off-by: Pedro Falcato <pfalcato@suse.de>
---
 include/linux/mm.h | 11 +++++------
 mm/gup.c           | 32 +++++++++++++++++++++-----------
 2 files changed, 26 insertions(+), 17 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index e089fd3875f8..d69c8e942eab 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -1490,6 +1490,9 @@ bool folio_ref_count_over_limit_slowpath(const struct folio *folio,
  * to pagecache folios (!hugetlb), either before acquiring references or
  * afterwards with rollback if the operation is refused.
  *
+ * Also required when pinning folios without a dedicated pincount that use
+ * GUP_PIN_COUNTING_BIAS.
+ *
  * Checking other folios does no harm.
  *
  * This check is an approximation; we leave some headroom such that concurrent
@@ -2119,12 +2122,8 @@ static inline bool folio_maybe_dma_pinned(struct folio *folio)
 		return atomic_read(&folio->_pincount) > 0;
 
 	/*
-	 * folio_ref_count() is signed. If that refcount overflows, then
-	 * folio_ref_count() returns a negative value, and callers will avoid
-	 * further incrementing the refcount.
-	 *
-	 * Here, for that overflow case, use the sign bit to count a little
-	 * bit higher via unsigned math, and thus still get an accurate result.
+	 * Use unsigned math so even an unexpected negative refcount is
+	 * treated as possibly pinned.
 	 */
 	return ((unsigned int)folio_ref_count(folio)) >=
 		GUP_PIN_COUNTING_BIAS;
diff --git a/mm/gup.c b/mm/gup.c
index f74fe4b17d01..72fc72115f3e 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -74,10 +74,14 @@ static inline void sanity_check_pinned_pages(struct page **pages,
 static inline struct folio *try_get_folio(struct page *page, int refs)
 {
 	struct folio *folio;
+	int ref_count;
 
 retry:
 	folio = page_folio(page);
-	if (WARN_ON_ONCE(folio_ref_count(folio) < 0))
+	ref_count = folio_ref_count(folio);
+	if (WARN_ON_ONCE(ref_count < 0))
+		return NULL;
+	if (unlikely(__folio_ref_count_over_limit(folio, ref_count)))
 		return NULL;
 	if (unlikely(!folio_ref_try_add(folio, refs)))
 		return NULL;
@@ -140,7 +144,13 @@ static void gup_put_folio(struct folio *folio, int refs, unsigned int flags)
 int __must_check try_grab_folio(struct folio *folio, int refs,
 				unsigned int flags)
 {
-	if (WARN_ON_ONCE(folio_ref_count(folio) <= 0))
+	const int ref_count = folio_ref_count(folio);
+
+	if (WARN_ON_ONCE(ref_count <= 0))
+		return -ENOMEM;
+
+	if ((flags & (FOLL_GET | FOLL_PIN)) &&
+	    unlikely(__folio_ref_count_over_limit(folio, ref_count)))
 		return -ENOMEM;
 
 	if (unlikely(!(flags & FOLL_PCI_P2PDMA) && folio_is_pci_p2pdma(folio)))
@@ -1482,17 +1492,17 @@ static long __get_user_pages(struct mm_struct *mm,
 				struct folio *folio = page_folio(page);
 
 				/*
-				 * Since we already hold refcount on the
-				 * large folio, this should never fail.
+				 * Grabbing more references can fail once we
+				 * hit folio refcount limits.
 				 */
-				if (try_grab_folio(folio, page_increm - 1,
-						   gup_flags)) {
+				ret = try_grab_folio(folio, page_increm - 1,
+						     gup_flags);
+				if (ret) {
 					/*
-					 * Release the 1st page ref if the
-					 * folio is problematic, fail hard.
+					 * Release the folio reference we
+					 * already took.
 					 */
 					gup_put_folio(folio, 1, gup_flags);
-					ret = -EFAULT;
 					goto out;
 				}
 			}
@@ -3541,10 +3551,10 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 					break;
 				}
 
-				if (try_grab_folio(folio, 1, FOLL_PIN)) {
+				ret = try_grab_folio(folio, 1, FOLL_PIN);
+				if (ret) {
 					folio_unlock(folio);
 					folio_batch_release(&fbatch);
-					ret = -EINVAL;
 					goto err;
 				}
 
-- 
2.56.0


