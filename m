Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DDD16606A681
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZKNqbw/
Received: by kanga.kvack.org (Postfix)
	id E23D46B0640; Wed, 16 Dec 2026 15:08:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD42F6B0641; Wed, 16 Dec 2026 15:08:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC27F6B0642; Wed, 16 Dec 2026 15:08:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 50ACD6B0640
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:08:17 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id DFE2240B70
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:08:11 +0000 (UTC)
X-FDA: 85550932782.11.059FE7E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 1EFA720015
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:08:09 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="NZKNqbw/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451690;
	b=xkrGb+O2VlUS0ZNSmH0Wa6x4z7VL+tNqviRXHcMdPpk4cHkcvx/I4PF2uzjZLfhIeQ2S+g
	ZDJQc418/hUyWwQ0jlTehxTfykhmC9PXAEGeWSpB/RcYS/gpmWnHV+MHqJuyI33aRCgQ/x
	zYkYg1E2FM0lkkgB2T9NYNL3fJwyxhs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451690;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OnJYHNpdLJXUCC2OnlZOiBZFLIf594/SJl8RmpzoDZ8=;
	b=xMmjswn64KKBEQYNC5Nl8/MzpT03gv/enIIzAnrHm22HiwbbNZyt0AOOhNQbfgWuwRZNrr
	gcZMZvJyR1PprBNB6CW9R5VhKS2pnFpyDDwl+waYLzDD9O1iVJnoT9uU9yMt6ZWfaBiv1b
	PkIPZkHUO9LcKGqF0fQmVmALRr8Tzfw=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="NZKNqbw/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BA8CB61D3D;
	Wed, 16 Dec 2026 20:08:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1230A1F00936;
	Wed, 16 Dec 2026 20:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451689;
	bh=OnJYHNpdLJXUCC2OnlZOiBZFLIf594/SJl8RmpzoDZ8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NZKNqbw/vfBPtIrJDn3xwazPQ10Fm3YiJ5+RYOTTIzNc7UBKC2QYAIiU1lUsRBrrN
	 j+7bYk0oChT6YajxEa6mTvDbfR2nYBA6xwal2SPlj+n3kB9RegDNK7zAwiOjs39d/2
	 lcs4h5XeIO6GbX7E9HTlALvyyKNLA6e/U/o0RZzkbKeivwD5BjP2yzqoKInJeFNsFR
	 iqHEokwYnbRFZQZ7cpmNdUb66FYnqCrjKteZ2A/m/L4TKlY1cVXznmPHbP8PeRD2dS
	 MG3Ge66hW7pPTdEJ22PHMvOizZy5D5EJsD6owW6zcbbhsvzXhcEy5ydYyHR5+Djb18
	 bRP4rq6thGm3g==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:19 +0100
Subject: [PATCH 19/28] mm/shmem: don't splice zeros for a hole filled by a
 racing write
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-19-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
To: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2565; i=david@kernel.org;
 h=from:subject:message-id; bh=ERIA2uyjSjLE0/HOTBXYPi/L4c0TJVmYWSm8QcNKhQ4=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jUuFS184y/2QoEjcWff5S1d7I0iBlbfekJb26YIL
 AzdeTKwo5SFQYyDQVZMkSUo+L7By5fraqvd+Jhh5rAygQxh4OIUgIksUGFkOLhjceBZ+Q+yf8PY
 Ghcend40rzk7z+aV8gQJ2xUZB/beO87wv+Ksat+xiRZL+A5fm3pm3TYb51uLN8zr8F929HhcU4G
 BBz8A
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 6c816obkjrtoueddkfuqki93xjkqdm9e
X-Rspamd-Queue-Id: 1EFA720015
X-HE-Tag: 1797451689-401630
X-HE-Meta: U2FsdGVkX19ya5q2JxJViy1T0R1QgQHGU7F8u8KU0Yxqxq/BQIw4xZYyNZ+VWGQWKDL+TXC96pyNo+64xn74U0I16UfKDRB3K5RAigvHNVOZ8s+lt3gcl+CdxmIZpI7ua5nX6z4T91rVjAXPxRbK27RDC/wvJcFfHkmpCxb8hYhKSLORYnhfWHds/AEuUi396QrGOJ7tmFal0PkL0YY4zmO3QAinbzxQXu3NfySM3aTw3f6G1s2anQ2tuoPdLjbkPGANvDW94qdx1aNwZzWG0pmiZ/qThS18LuSUdom4eeZuh08JgGwoeeJiSghk/EfbKcxwnZPVxWF5Um3RIIxE7OItKS8XbJ8lVFue09IlKuJNJk/60TkR4Ue4wjWQoDkJm1MTZFUdtcvf1PXZ4JDGGj4zBhHg4ujcqkGqj/Aj6KXoQWX4W/mPzfJ2P6XWftfWo1FrrR6/HHl0sBQxAhX7tdWY7BnL8qdJiTc017X2gH2f57eSBQAzhDS+CFDcof9q80l4bArbrtQRhA8tQc/j5zjjIkpYkDBs1JoMVKDMEIV3h6VA/t7I6BUHlvpXn8/igWwxjSxefPMkTT1bYoZE4cgesDDVROp0YQOg+KF4RQSdjx0oMmigfPKM4hdxoMOV2oWr8OttO+w6I30TbW6OgQECPH1kIaX0dPoHlZhpbGWJHY7DzZ1vEL26pboFd7Hb6qpiADbLxzyUOZnYIu6LS1oZc6PH7OecSqLjghIpu0ZmfpvuzdFEoxBNnkWNBaoRUMTNT6nkhcAqajHJoPVw+jTBlBtG45koho9qPGg7GsbRczWf94vbWFK068a6CcoCpymJgbT5wDb7Q6f/mOk5iGJ0+NIaUioaJnGyoEaapGT9Qo1JY6NgjxbGXCPn8VsQi6CqBemqdh1NF26d4oFm36iVJBfTMCrgCT8Sx7BOeBP7g6IR408c+aNbqPWjBoQzo0T4Xp5KX1AosBJ4SAg
 pBQMObLM
 Hoginw9ToE34A6RtkJ8EH/CgOZxl4MmShZIhVWJ3D7lg9OQHFdF9lMFb8wLlVH7OfGUXI1uyjSnyrOg+BR8sVu1lyMqssICR48Zt8QzItK4X8eax3SyQ31onE3EX4KhEQ3ucKwiLwbmd+O3PQpVerCo3321u+iOlF557q2mq+OGy/J8C+wVcbE/6YHlc4KAjBISikO8CgE8La2dmTiyuExCYqZ9jv+O2nnS4poOqySl+LgcL25nvI71LNQD45K7FX231DQ4ozxdGcOVc2jAqVUGuPZqEwclVNoWK10utCs329GhJhzTfTM6M1MaopNqYgAttseYX4Uj6iPoNjwaI5vRhIevQINzJa+raxzFEoq3LKVEZ3gneie7bvUTwqJ772vLi5Hwe6minnBsnx2e6twf0M8rUe/NJBPuuUVVPoee5dcYSWVt/DV9ni0cQ5vQwyXmjLC2A3/ukEBCqYAGN0iiVfRjNIy/e84f8y6u9wk82Mc8r9yrZ3Jrb7n362kjYCNVeJoz+n+hZi/5h7ZdyslroaUCyNtZiy4bM7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When shmem_file_splice_read() finds a hole, it splices the zero page up
to i_size. It runs without i_rwsem; therefore, it re-reads i_size after
looking up the folio. If the file was truncated concurrently, it will
not return zeros beyond EOF.

However, a concurrent write can fill the hole and grow the file after
the folio lookup. Consequently, we splice zeros up to the new i_size,
within the hole's page, instead of the data that was just written,
although these bytes were never zero: they were either beyond EOF or
contained the new data.

For example, if a file was grown using ftruncate(), a reader racing
with a write that crosses the old end of the file can end up with zeros
instead of the written data.

Let's fix it by limiting the zeros for a hole to the i_size we read
before the lookup.

This has low urgency, as it requires racing with a write that both
fills a hole and grows the file. No need to CC stable.

Fixes: bd194b187115 ("shmem: Implement splice-read")
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/shmem.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 44311de947be5..be722b480f7ed 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -3728,6 +3728,18 @@ shmem_write_end(const struct kiocb *iocb, struct address_space *mapping,
 	return copied;
 }
 
+static loff_t shmem_reread_isize(struct inode *inode, struct folio *folio,
+		loff_t isize)
+{
+	if (folio)
+		return i_size_read(inode);
+	/*
+	 * Without a folio, a write might have filled the hole and grown the
+	 * file since the lookup: don't return zeros beyond the old i_size.
+	 */
+	return min(isize, i_size_read(inode));
+}
+
 static ssize_t shmem_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 {
 	struct file *file = iocb->ki_filp;
@@ -3931,7 +3943,8 @@ static ssize_t shmem_file_splice_read(struct file *in, loff_t *ppos,
 		pgoff_t index;
 		size_t size;
 
-		if (*ppos >= i_size_read(inode))
+		isize = i_size_read(inode);
+		if (*ppos >= isize)
 			break;
 
 		index = *ppos >> PAGE_SHIFT;
@@ -3963,7 +3976,7 @@ static ssize_t shmem_file_splice_read(struct file *in, loff_t *ppos,
 		 * part of the page is not copied back to userspace (unless
 		 * another truncate extends the file - this is desired though).
 		 */
-		isize = i_size_read(inode);
+		isize = shmem_reread_isize(inode, folio, isize);
 		if (unlikely(*ppos >= isize))
 			break;
 		/*

-- 
2.56.1


