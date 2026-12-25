Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65F50606A31F
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 10:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sony.com header.i=@sony.com header.a=rsa-sha256 header.s=s1jp header.b=MlcSweuO
Received: by kanga.kvack.org (Postfix)
	id 49B136B05B4; Fri, 25 Dec 2026 05:40:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 471846B05B5; Fri, 25 Dec 2026 05:40:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3AF676B05B6; Fri, 25 Dec 2026 05:40:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 13D946B05B4
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 05:40:13 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6118040CCE
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 10:40:12 +0000 (UTC)
X-FDA: 85582160664.26.5F353CF
Received: from jpms-ob02-os7.noc.sony.co.jp (jpms-ob02-os7.noc.sony.co.jp [211.125.139.72])
	by imf09.hostedemail.com (Postfix) with ESMTP id A493014000C
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 10:40:09 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=sony.com header.s=s1jp header.b=MlcSweuO;
	dmarc=pass (policy=none) header.from=sony.com;
	spf=pass (imf09.hostedemail.com: domain of friendy.su@sony.com designates 211.125.139.72 as permitted sender) smtp.mailfrom=friendy.su@sony.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798195210;
	b=SIMjTeZebrztDax9BNwU/DAN6EAJuwewgKSNlVNPMmieVUptBJNkdrXkzYnenrri8hAdBi
	1X0beZOYW5hU0Y1jzK+Khgv8PWdGAW8cRN1rzrOBh0VxNMdpdn3iwz/HQBHFkJKOhLJjm2
	mzp/umIWP+sZ/m9ZSbioJjL7Zzj3sTs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798195210;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=HJWj5Q/xw9cKWKrjV38C5cprtYC8s4qnRW/maBft/Hk=;
	b=YrG2m0F3mio1EmKr6B2+pTXbTwIpQFYJcGJVYWu57ENQKsjk8e6w1ufsWAEmSQ7HkLTig6
	Y2TaQvmorqYk4inewVizgpdBrzceu5wdW2f7DIMEFYs5hW3aiMnW6q/lmz7HwahG2EpiK3
	1DAzwE8U8X6GecgbCUDRpclsXy3v5PQ=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=sony.com header.s=s1jp header.b=MlcSweuO;
	dmarc=pass (policy=none) header.from=sony.com;
	spf=pass (imf09.hostedemail.com: domain of friendy.su@sony.com designates 211.125.139.72 as permitted sender) smtp.mailfrom=friendy.su@sony.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=sony.com; s=s1jp; t=1798195210; x=1829731210;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=HJWj5Q/xw9cKWKrjV38C5cprtYC8s4qnRW/maBft/Hk=;
  b=MlcSweuOWJKUZhY6lAgIMj1V9R/McFP1PHHKIwfmXDJSmsmOOety3PPn
   RvBw/lhBIHEnGzbmiZcHxjWp1zFAmLn0g8rUqXU4P/QRwRTcuRzF8B5um
   WkoUBBO2jmo5H7WnIZCXufeZQQXr2FK8u71IssdVds0p4P+8idwNpbk13
   7PZagcSmSVZZznPF4JXDvP1hQJdO1QX/n2wACzPbNzoWHximOXRedhM7j
   5qoKSpbk8HVDMwx1QC9c4n+lihFN2wV7kJx/9eFhXWxb2cAmprtNtEKtN
   zRd2RY8p3oxbra682hfbSaIdJxt1XiBLgsVyGn6MYOPAQsg+DvFcswAf4
   Q==;
X-CSE-ConnectionGUID: 7tWg9VhVTr+RNgMupR5d+w==
X-CSE-MsgGUID: Ur9HLDFfRlGaywR3vgv/AA==
Received: from unknown (HELO jpmta-ob02-os7.noc.sony.co.jp) ([IPv6:2001:cf8:acf:1104::7])
  by jpms-ob02-os7.noc.sony.co.jp with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 25 Dec 2026 19:40:08 +0900
X-CSE-ConnectionGUID: eOjKKXIhQUSPC/ot8bgukg==
X-CSE-MsgGUID: O5TWCETWTvmlGEl+WYlwUw==
X-IronPort-AV: E=Sophos;i="6.27,166,1786978800"; 
   d="scan'208";a="82289230"
Received: from unknown (HELO cscsh-5109200313..) ([43.82.111.223])
  by jpmta-ob02-os7.noc.sony.co.jp with ESMTP; 25 Dec 2026 19:40:06 +0900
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
	Daniel.Palmer@sony.com,
	Yuezhang.Mo@sony.com,
	Friendy Su <friendy.su@sony.com>
Subject: [PATCH v1] mm/truncate: drop inodes cache for dax inodes
Date: Fri, 25 Dec 2026 18:37:21 +0800
Message-Id: <20261225103721.917743-1-friendy.su@sony.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: A493014000C
X-Stat-Signature: cwigibgttx1htwiq9di9mqimdawr1e65
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798195209-237948
X-HE-Meta: U2FsdGVkX19l3e5rPo4fSG07Sbjwla2B/BJ3cZ5y9vIPoKLDDri0ryWfAzOwsAZS1EbnpIr+VPrhGn05e/gBg8sSrKpP1JqrK+vjCB2AcpUtmtBa8/R/T+rtgHoi7W/CC727LmpUXHHCgIYg/mWjqjeiWH7vo89Ti79SvI6qAyBulNxoYXrSSRvu9QLByEG3jcNdqWBAAW/bUp5nZKTdhpfdN8XDObl1sMw9h5RZ2/X3CHT6ppCYWhvKts5HeIoKXee5PRq0J0b1OePrawJLAhz2I6tWu3YZ4+B03mrhgsvOkc7z37s9dUqZFx+lVNgrg7VkC4EuTHX5oFc43CEwF+vwnCCC9/x17wlQfnun51ElvxPKYw4KpPdiAxaFt1tnlkagqPt7Faugr8Z1Cmo5ZfS16AzoT+bI9Eqy5/4KNgNV02pOJmZOd9bEHqBE/B9f9fYnKEzEspyYmtcxq6rMsOBiHo2DIDIlbCxT9qXB4cbvwfIpZsIGkEZwmacHAPGJfwJSSXCav0N+/MtuyYW1/LjlRhotB5NI0+Pxev2SgTsXHh97cZhGig8Vy2yanke5rL3muTTOHayIG4Q1TGKpxrRTv0wuqV3pF/hdP5Xsy+pQH11H0Z67ej9gpCda2UlGEU+VSYdBTWNXfl9dE1lb+66j9svK2dR7NHvDBp4gx6Psxv1zbRl0KRvP7jEYhUbLNnCXJ4GKtM4otpWhS7rUEyfLTi+Ha0RjAH1X3rbErZBH2XlBmT+V16dGtpYUhDGt7eS3eLgepN4EEnqaDZdtLtTaiWoEIJdzbdUoyJcoahMmw36NYQs24+FvqUOUsM7CU0skJSIe/LbeeEV102xBdntP1CZoNRKGv8GBMf/BHBIe9soAi6gdxA8qU5HGiECi3WRXEJXYWuuRFG0GKe66Vn6F+IlwxaH1TB+LvRhyx887+PqAF02SMHyikf2tSk3pqKpw23JlkxuUaE0Jn3w
 qbk7UPtC
 hIhMyR5oWGOt831FdcTXBNFULHP2GJKWLk+WpgBN/u8yWk4eYwXO18HjJaHCLm1KsFQnsuaTaO41yjRZY3fMaOgV+hyXsvMaeTAPAwfXwC9KkPlS/84UyCB1DSD18SOqiLRSG14mbMhuTZTOeJ5ABXIlDg3JE4u0gYavtCcLtdbeUCBkrLCNJwg/c+Erv6Gc5JauWM3ENK6xHxIe8es+hXPKHr749wOz7Pp0gqOa9Pj8Xh3Ak2rzHNgHNUE2G6kOh2Y4cXKCMz1tFO9JpMdqeSlUHWL2xSfQMkUnRLMNJ3i7ZLdfjozKRlIZXnrM5ycw40GM4ezDGpROyoM6g2twgEfgdpB/EzIiDNsl7LmWPthFa/GBPe3jD1ZJrkL3eA/zs9BDqzzOODGdYLlM=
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


