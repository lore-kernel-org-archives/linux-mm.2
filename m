Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA9EF606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 13:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VaosmsV8;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gOGyc7+/;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=B1tQ0aEd;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=DmB08WfY
Received: by kanga.kvack.org (Postfix)
	id 8900F6B05B4; Mon, 30 Nov 2026 08:06:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 81A056B05B7; Mon, 30 Nov 2026 08:06:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B8336B05B8; Mon, 30 Nov 2026 08:06:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 268746B05B5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:06:38 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AEF8D1409FF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:06:37 +0000 (UTC)
X-FDA: 85491809634.20.2D305B6
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf29.hostedemail.com (Postfix) with ESMTP id 6BD89120017
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:06:35 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=VaosmsV8;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="gOGyc7+/";
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=B1tQ0aEd;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=DmB08WfY;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf29.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.131 as permitted sender) smtp.mailfrom=pfalcato@suse.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796043995;
	b=kXDxsfj9mDjEghfZSFUL8iNnPIynohhXYA1mpDE9LdC7iPE/HxbYwmIXAgs8UK1xaQEucM
	AyqVT9kTcoiboQc5n1NNHTJ/pBEzR03q3NPlfzwM97/C7fbQwMjC0uLb6VkQeGh4LActyU
	YQ92PtwoeGEUt4k9t3Q+kesCWlu1eCU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796043995;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ce/+iTYJXBHhHgjYtJUQAjljFm59luaiZ/uK+zTXqZU=;
	b=lHaxtTTToxB8bW/d/lm88IgOiXuc50CNiu7i+0oQbWOChzEDx1Oa09l+ngxH+XjuCXJrJE
	yYOL/x2RpAm9uQVipTRWuALdNf13t3UpDRSTrWwVkqSxhW4mODrOHIBXLOAEaO0SeVTk74
	yvTQJHwbvQP3gOT9RDL9tzRJvvma8js=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=VaosmsV8;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="gOGyc7+/";
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=B1tQ0aEd;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=DmB08WfY;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf29.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.131 as permitted sender) smtp.mailfrom=pfalcato@suse.de
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 07C791F7EE;
	Mon, 30 Nov 2026 13:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796043994; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ce/+iTYJXBHhHgjYtJUQAjljFm59luaiZ/uK+zTXqZU=;
	b=VaosmsV89ZTxys6E2HUh/yu+AdF0wxUy0inDIJzTRxCUsXKLGUMCzerUzsQY1ro2zSbno8
	JPgMcWX24plcvoDlU6Ai8gzDbiGxEcmkerW+SAxvp0twwFEYxrr9116CManDKkP3qDT0dK
	Uzn5jErwJulsaymFiOX6HA46gpu08h0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796043994;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ce/+iTYJXBHhHgjYtJUQAjljFm59luaiZ/uK+zTXqZU=;
	b=gOGyc7+/H8OAnNMyxX1kGB97spdbDvOliwBH4uOB3QUALZaqLKJbSpWE69C8hG+TiunG3u
	exPQTRSXuZQq9iAA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796043993; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ce/+iTYJXBHhHgjYtJUQAjljFm59luaiZ/uK+zTXqZU=;
	b=B1tQ0aEd2XIHk01KS+FCYTG7rcjTytRTATLyvVVulehDs74qBodVFZKqGHhc96tWMlgmUy
	AhQDtJq/T0zP4lq0kCFbV2te7GVGTtUPH7+4TpjdelubUXGaMwOga/If0Qp3ilKqaBydg9
	3ixqS8YZ0aXkU4oBMz6akBqyboXP7e0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796043993;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ce/+iTYJXBHhHgjYtJUQAjljFm59luaiZ/uK+zTXqZU=;
	b=DmB08WfYYrENs5PEGJZEcVWfCG0ZAwADK2rzdee6DB9uuPhihgDNCfmH205/cTVCbCffgi
	nu2kQSQzFGkh28AQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7039513326;
	Mon, 30 Nov 2026 13:06:32 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id lXDhCNZ0DWvROgAAD6G6ig:T5
	(envelope-from <pfalcato@suse.de>); Mon, 30 Nov 2026 13:06:32 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: stable@vger.kernel.org
Cc: Pedro Falcato <pfalcato@suse.de>,
	linux-mm@kvack.org,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Jason Gunthorpe <jgg@nvidia.com>
Subject: [PATCH 6.18.y 4/5] iommufd: fix cleanup when adding memfd folio pins fails
Date: Mon, 30 Nov 2026 13:06:27 +0000
Message-ID: <20261130130628.389952-5-pfalcato@suse.de>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261130130628.389952-1-pfalcato@suse.de>
References: <20261130130628.389952-1-pfalcato@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Level: 
X-Spam-Score: -15.80
X-Rspam-User:
X-Stat-Signature: 4opgjioa4c7u5if5msickxfzdg8osy5o
X-Rspamd-Queue-Id: 6BD89120017
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796043995-748194
X-HE-Meta: U2FsdGVkX1/la6Vt3EbysLPru8EbLnf6H3aS0QMgm8Tbbhu40dBWqXxOt37N/c/CvysuL3bTHT+pq8Pm2R8QX7gYQP/WYPYsc1YmQUxeUbfRA02oXZOFSvfldL0YDckTcdUuqyURtVJ07DZpwyHgiOzD92+IsYllOc5UV5dMziDuxeNzAyhkKkONxEW8P3bVWM9rCEtdW14MFmGvoVE40PdHUKs9kZsDatBm5KgKdKWJ3XSq90tDfTtjB4IJF9swj24z4P/NOYuGORxr3fSjZ+i9KOZeYmQKKkLDvBosxE9HWb58qYa7JO3iC82pbM3B+G75dnlF5ZHmGnlmhAlizriNFs8SkZHrqqjA/3YGnHUdFu7aSOiSoXv8NFn8cemTJFeTCZVGaZi5uoWxrS+ejWr05PAQE2zi6Dhjp/ZboL+4xvWpqlFSh7pz40XUhdgaHivHJdNh38SRVRz+pqtdZsSWvjDlBk7Sr3i0pH9AdQwdGiKfVsxRmYGmAk0w2EUBAnpN2JWfYVoz/utkzWiYskgYkR7qMH19UE5dnYOV3IV+casmOWTh9rHUzFGICVMyZhqWLEoc16k97blBkNfFfZCUCiT6EW4mEJqq0c58N+E9AROS8K3ZxeChvJ5w59J1aM9DMqqwySQZdsyGJuG+g+4KtQ/b/PJWxFa/Jv7o9dOiI5I/hSFTasxuX+FYdZ5yEEIu4UaRgwREvmj9Zah/Qa5XAfyJJ1zedl0i+B6Dv/ofGShT+T5FZbNMceHSdai6AgiSynQ30q8b/epJDjSs77SuBqPB0Di5d3El6widhVLzLjdu3qlm7LAp1QBX0Ci1tVV+++shzYRldUHFI9kxUFsFXk/EdPUFM1c2R6URVC2U430HQRIHC7ANgVZmDteqmdufPtue/fU6Mq1pFe7CTOsaB75eiUgG+DGUl+tGlh4Qg59hv7h3DXodRZRVofNz2UXNQHb0+KiBR7bF5Q0
 2mQue9M3
 ahN829cdUAIhFNc0XOuvU9UxR9xwEloS5ILdjnfXG6k3bHXsnsdX6+VVk3KLyKIFVWOcJWtFvBsHeddq7t/SlIrsURyQOfLBVU62BrweSVzSzFIqHFxopztrBrrNkyz04EQv70DiTNMkD5LyMEli4MGmTkEqmx0GK/E+TugmmMp6mZmBCwS74Ycv8K7a+lQxsv1GUF5rjzTy9Qce3oblkSauc+4qNIRgamAjM8eG4jiBlPDsx+3FOPqXaEWT4uI+q+RsAIBXisAoZjT0eVWBIxFjO8uq1vA2SjacbacfpIYGqe29Q3FJ0xMJve2lCfJIHV0W5XP/2x5zEAMwjM10l8EQfdUXr7SvJIN0+68RcS3sLplXLEyP5PIJtfnmQid7VnejYL+avVHFDuV4GWcvV7qzid6wZvPAd13Nszxvza+ynH53Uy+/JWD3k8YUF+7YKFh61LzBLt1fnZrlFV7r6b/IUf91SNxu0llPJgi/ZPTNL0/SEzrkSvHgLzh/JKJWIZrYEubgLmndXfcb1dGO0t768SXuLfXbv6rbi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

folio_add_pins() can fail after memfd_pin_folios() succeeded pinning a
folio. Upcoming folio refcount limit checks will make this easier to
trigger.

Let's fix three problems in the error handling:

1. pfn_reader_release_pins() uses the allocated array size instead of the
   number of folios returned by memfd_pin_folios(). With large folios,
   cleanup can unpin uninitialized entries. Remember the number of returned
   folios and use that during cleanup.

2. pin_memfd_pages() returns on failure without releasing the pins acquired
   by the current call. Release the per-page pins for folios already
   expanded into the page array, and the single pins for the remaining
   folios.

3. pfn_reader_next() returns on failure before updating batch_end_index,
   even if the batch already contains successfully expanded folios. Update
   it before propagating the error so cleanup releases those pins as well.

Fixes: 92687c793644 ("iommufd: pfn_reader for file mappings")
Cc: stable@vger.kernel.org
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
Link: https://patch.msgid.link/20261112-refcount_overflow_stable-v4-4-ad3deef0bd23@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
(cherry picked from commit b8ba6cc9943222676d46ac77d3d3de2685a55bf8)
Signed-off-by: Pedro Falcato <pfalcato@suse.de>
---
 drivers/iommu/iommufd/pages.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/iommufd/pages.c b/drivers/iommu/iommufd/pages.c
index c3433b845561..e639e0690e8f 100644
--- a/drivers/iommu/iommufd/pages.c
+++ b/drivers/iommu/iommufd/pages.c
@@ -758,6 +758,7 @@ struct pfn_reader_user {
 	struct file *file;
 	struct folio **ufolios;
 	size_t ufolios_len;
+	unsigned long ufolios_count;
 	unsigned long ufolios_offset;
 	struct folio **ufolios_next;
 };
@@ -777,6 +778,7 @@ static void pfn_reader_user_init(struct pfn_reader_user *user,
 	user->file = (pages->type == IOPT_ADDRESS_FILE) ? pages->file : NULL;
 	user->ufolios = NULL;
 	user->ufolios_len = 0;
+	user->ufolios_count = 0;
 	user->ufolios_next = NULL;
 	user->ufolios_offset = 0;
 }
@@ -820,6 +822,7 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
 
 	offset >>= PAGE_SHIFT;
 	user->ufolios_next = user->ufolios;
+	user->ufolios_count = nfolios;
 	user->ufolios_offset = offset;
 
 	for (i = 0; i < nfolios; i++) {
@@ -836,8 +839,12 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
 			} else {
 				int rc = folio_add_pins(folio, npin - 1);
 
-				if (rc)
+				if (rc) {
+					unpin_user_pages(user->upages,
+							 upages - user->upages);
+					unpin_folios(user->ufolios + i, nfolios - i);
 					return rc;
+				}
 
 				while (npin--)
 					*upages++ = folio_page(folio, offset++);
@@ -1180,14 +1187,14 @@ static int pfn_reader_next(struct pfn_reader *pfns)
 			return -EINVAL;
 
 		rc = pfn_reader_fill_span(pfns);
+		pfns->batch_end_index = pfns->batch_start_index +
+					pfns->batch.total_pfns;
 		if (rc)
 			return rc;
 
 		if (WARN_ON(!pfns->batch.total_pfns))
 			return -EINVAL;
 
-		pfns->batch_end_index =
-			pfns->batch_start_index + pfns->batch.total_pfns;
 		if (pfns->batch_end_index == pfns->span.last_used + 1)
 			interval_tree_double_span_iter_next(&pfns->span);
 
@@ -1242,7 +1249,7 @@ static void pfn_reader_release_pins(struct pfn_reader *pfns)
 		if (!user->file) {
 			unpin_user_pages(user->upages + start_index, npages);
 		} else {
-			long n = user->ufolios_len / sizeof(*user->ufolios);
+			const unsigned long n = user->ufolios_count;
 
 			unpin_folios(user->ufolios_next,
 				     user->ufolios + n - user->ufolios_next);
-- 
2.56.0


