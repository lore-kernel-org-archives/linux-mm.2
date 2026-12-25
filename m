Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 134CF606A320
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 10:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sony.com header.i=@sony.com header.a=rsa-sha256 header.s=s1jp header.b=A+Zf/DTm
Received: by kanga.kvack.org (Postfix)
	id B6E586B00EF; Fri, 25 Dec 2026 05:36:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B20456B05B0; Fri, 25 Dec 2026 05:36:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A0EE56B05B2; Fri, 25 Dec 2026 05:36:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 46B466B00EF
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 05:36:03 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B92731A0D2F
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 10:36:02 +0000 (UTC)
X-FDA: 85582150164.03.8776B9A
Received: from jpms-ob02-os7.noc.sony.co.jp (jpms-ob02-os7.noc.sony.co.jp [211.125.139.72])
	by imf28.hostedemail.com (Postfix) with ESMTP id 2FF31C000B
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 10:35:59 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=sony.com header.s=s1jp header.b="A+Zf/DTm";
	spf=pass (imf28.hostedemail.com: domain of friendy.su@sony.com designates 211.125.139.72 as permitted sender) smtp.mailfrom=friendy.su@sony.com;
	dmarc=pass (policy=none) header.from=sony.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798194961;
	b=nwNz746AjQMtvx1RsVbuwXgc9MAhOlofecrrlOin0Dty1O7NjVxiw6RnsCAfievnZPXhRs
	0zkbmbu9a7IkWi9qNtPkjWft7mdWMiXHM0bXGBa/c8g7WQ91TQJSfUHn+p1uo9guqwkrjI
	xf5k0f2GLvlwS5VvVpKHQeaAbGCqIPA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798194961;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=HJWj5Q/xw9cKWKrjV38C5cprtYC8s4qnRW/maBft/Hk=;
	b=70eBGgP31gEglKdH1HnfIgci6QmuBY1phtlxA4RXxifpU266EzeJM3LQQgS05zrZMyDGLt
	1h95HL4kmR28M1QlNYAfOQQotKS1KHbIEDj5FWBSeU2YOi/eQszNc0h0Po4GXaM4j2el23
	BNmWoKv/zaz0EWpOJYUdqlCjrEEJCyk=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=sony.com header.s=s1jp header.b="A+Zf/DTm";
	spf=pass (imf28.hostedemail.com: domain of friendy.su@sony.com designates 211.125.139.72 as permitted sender) smtp.mailfrom=friendy.su@sony.com;
	dmarc=pass (policy=none) header.from=sony.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=sony.com; s=s1jp; t=1798194960; x=1829730960;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=HJWj5Q/xw9cKWKrjV38C5cprtYC8s4qnRW/maBft/Hk=;
  b=A+Zf/DTmD0iiYG4IfaOoMmXSfngmQE2X8kTTw5upvvMyKhNFXaroxwfV
   AGqgkQMnM+Nqjc9uxKjcoSB46/C5Wj6bHduU1kzIyB78xIoUbdM9OHN6c
   swDUg0BPH+atl1t8FkI0mepNbBW/OHiJA1ca1v8L0iisWQid90dEMuebX
   xVdOx9Jhds/xpYaqjw3IR0Um5itl+T6nEm5dJG8Pq2DetJW3uuPX1j+Rr
   a7laMM01HtzvbDHIgg24WcurJ/4t/pSfjdioLrh4Jsl3C/XGmgruZrm+/
   5WHRSPaGw6zgaIokWRlGluNVkLtCIJCO+brrZF/0Fi20oZwPoMZ+xvLWo
   Q==;
X-CSE-ConnectionGUID: e/DzARXhRwKzTDNFc8hv8g==
X-CSE-MsgGUID: LduXGTFyQRayduGQY4muCw==
Received: from unknown (HELO jpmta-ob02-os7.noc.sony.co.jp) ([IPv6:2001:cf8:acf:1104::7])
  by jpms-ob02-os7.noc.sony.co.jp with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 25 Dec 2026 19:35:57 +0900
X-CSE-ConnectionGUID: BplcChTtS76quT9TQ/rNgA==
X-CSE-MsgGUID: lQ6f6AanQ9+4OjPMjBrniw==
X-IronPort-AV: E=Sophos;i="6.27,166,1786978800"; 
   d="scan'208";a="82288091"
Received: from unknown (HELO cscsh-5109200313..) ([43.82.111.223])
  by jpmta-ob02-os7.noc.sony.co.jp with ESMTP; 25 Dec 2026 19:35:55 +0900
From: Friendy Su <friendy.su@sony.com>
To: Alistair Popple <apopple@nvidia.com>,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-fsdevel@vger.kernel.org,
	nvdimm@lists.linux.dev,
	linux-mm@kvack.org,
	Friendy Su <friendy.su@sony.com>
Subject: [PATCH v1] mm/truncate: drop inodes cache for dax inodes
Date: Fri, 25 Dec 2026 18:32:47 +0800
Message-Id: <20261225103247.917402-1-friendy.su@sony.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: cwigibgttx1htwiq9di9mqimdawr1e65
X-Rspam-User:
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2FF31C000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1798194959-365145
X-HE-Meta: U2FsdGVkX19o15gB3D+GNKn/xc9FK/+YlpKXXm14qn97SWw82TK6jNoc4X57TwsMr4hjakcbcFw1ApqzuqMO0ouMVfduWGGbh/T1y1kngTXfzPKEF3Z6jN0MtIcT6otOlW7vHvHszKxyiYisujC1warvzm/e/1Qi0ZBd3U7mYPLjBpwJt3Hsv+dRvdAjlpvPWKVxhq470mDusKPHoJ70E9EmYwl2l3VO+qc/3f8QWcWjZrVH7sp5tABg2MSnwr2IkDC35BT5rj81N0ieN6bOdd214pLp+35JukN0nL2d8yPtYP/KD0VS0j7Jkev0Am0K/bSYHVjjQmAPU0Qj/Q81hBwXG9Eq+khExAIqQTVHfgoFijhuANdPd2IHYMZf18b837oAuFHIdiQp0xG5lzzFLU2BMEF9an4NueNeo+sqapyK1w1DW0MvW2H69jBH1e4PT8ko0i3NOfYwfeoHZ73y4znDZhzgtEfVW6ItPzmzWlmvYJNItVnewuqHiKZXm8ELC6ihQY6IKD1hETAsiOlsnDFRZAsaVMSCO79q0SmXvNnOYfl2DqpHkAPzFwcAb41k0v3+3BbYwxo4a0MRSqAGLJ4pDyriMgRWAwufmNFiwN9nLalDwEx02krzCTiq0CisvdL5wFvxxw7+E2ZDS/8Aw3K40bAg++Rmf/NWIVzf9SZpLoSHs1w0UEtyNMhc/gRHIFzDgm15fZqfRivTa/UgQ+1ESAgznV5n3MbKQS5u30vRXy+bWN9hbf8c0//0othCY6g09EWQWyB5xzPZpcu/E9GyB157Hv8Hy39G8KgCBHH/KDc6fjhJXqCTsRM8+7vJK/tTJFH0bQ20ABoh2UOjczapL6q9kuwZ0ZphHfmhUm+ulGDfW+zFGW9PpPgjMu7bmDCbaz5bHajzZAD/GPsAE4SQFO7ZKK5J27T3l0Qvntqv+LTe3XCSF4Evf46nyjTAhm/Li0wfi06zorXMMVd
 Bzij9mg1
 ehukD6Jcr+gVOzNZWewBZVxdkuUrmUD2VbRUY1q7G0sxCDYyB2slPPwnNdRCIQW6ajo4b9W5KSiAWevM62wDtE+GxuEmzZZFcGnzqSfZk3UHlOVqtUlVof2mPvvVsy283WWoALCkcnR9FQ6UuzociWjq+fmURY7yGuw9zIdB7RqFkRbux1iQq0wwt0Qn/pRJLkO99M+tqmCE4ujDeVLwfk5iEAlqYhOOwH6pUtEizArG+n+VavayGzkVy90IsJ9Ix6yKdMgr4gp6sOatych69RmOiSeYkKCeMG5Ne+xstHh5GdPzLX+wFoWg6FjWecVWpTwjQzoEhN1zKXNrWWk0B5YhP9O+HPA4HtLZptvsWBNE08fijlrC6WKKVF2DQf6bh74xtnSIc2NoRHzo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Though dax has no page cache to drop, dax inodes are still in slab
memory. Current mapping_try_invalidate() does not invalidate mapping
entries in address space, which results in dax inodes will never be
dropped. In the test below, erofs_inode count is still 3 even positively
drop cache.

mount -o dax,device=/dev/pmem0 /dev/pmem2 /mnt/test

 # ./slabinfo -DA | grep erofs
 erofs_inode                  2       1297       1295   0   0     0 1    0    0
 # xfs_io -r -c "mmap -r 0 4096" /mnt/test/file
 # ./slabinfo -DA | grep erofs
 erofs_inode                  3       1298       1295   0   0     0 1    0    0
 # echo 3 > /proc/sys/vm/drop_caches
 # ./slabinfo -DA | grep erofs
 erofs_inode                  3       1298       1295   0   0     0 1    0    0

with huge amount inodes are remain in slab, observed OOM was triggered.

This patch invalidates dax mapping entries in address space, then dax
inodes can be evicted from slab.

Signed-off-by: Friendy Su <friendy.su@sony.com>
---
 fs/dax.c            | 11 +++++++++++
 include/linux/dax.h |  1 +
 mm/truncate.c       | 21 +++++++++++++++++++++
 3 files changed, 33 insertions(+)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7ef3ef..b1748f6c3576 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -2273,3 +2273,14 @@ int dax_remap_file_range_prep(struct file *file_in, loff_t pos_in,
 					       next);
 }
 EXPORT_SYMBOL_GPL(dax_remap_file_range_prep);
+
+bool dax_check_entry_invalidatable(void *entry)
+{
+	struct folio *folio = dax_to_folio(entry);
+
+	if (folio_ref_count(folio) > 0)
+		return false;
+
+	return true;
+}
+EXPORT_SYMBOL_GPL(dax_check_entry_invalidatable);
diff --git a/include/linux/dax.h b/include/linux/dax.h
index 2e0797e4d408..4907397d8b24 100644
--- a/include/linux/dax.h
+++ b/include/linux/dax.h
@@ -260,6 +260,7 @@ vm_fault_t dax_finish_sync_fault(struct vm_fault *vmf,
 int dax_delete_mapping_entry(struct address_space *mapping, pgoff_t index);
 void dax_delete_mapping_range(struct address_space *mapping,
 				loff_t start, loff_t end);
+bool dax_check_entry_invalidatable(void *entry);
 int dax_invalidate_mapping_entry_sync(struct address_space *mapping,
 				      pgoff_t index);
 int __must_check dax_break_layout(struct inode *inode, loff_t start,
diff --git a/mm/truncate.c b/mm/truncate.c
index d79ab40dfcd0..e0a6f3032192 100644
--- a/mm/truncate.c
+++ b/mm/truncate.c
@@ -599,6 +599,27 @@ unsigned long mapping_try_invalidate(struct address_space *mapping,
 			if (xa_is_value(folio)) {
 				xa_has_values = true;
 				count++;
+
+				if (dax_mapping(mapping)) {
+
+					if (!dax_check_entry_invalidatable(folio))
+						continue;
+					/*
+					 * dax_invalidate_mapping_entry_sync() invalidates
+					 * entry if entry is 'clean'.
+					 * 'clean' means neithor PAGECACHE_TAG_DIRTY nor
+					 * PAGECACHE_TAG_TOWRITE is set.
+					 * Do not call dax_delete_mapping_entry() since it
+					 * invalidates entry unconditionally.
+					 */
+					if (dax_invalidate_mapping_entry_sync(mapping, indices[i])) {
+						spin_lock(&mapping->host->i_lock);
+						if (mapping_shrinkable(mapping))
+							inode_lru_list_add(mapping->host);
+						spin_unlock(&mapping->host->i_lock);
+					}
+				}
+
 				continue;
 			}
 
-- 
2.34.1


