Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3F14606A6B6
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:07:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V78zfWl1
Received: by kanga.kvack.org (Postfix)
	id DD3A36B063A; Wed, 16 Dec 2026 15:07:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DAAF56B063B; Wed, 16 Dec 2026 15:07:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC13D6B063C; Wed, 16 Dec 2026 15:07:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AB0B36B063A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:07:27 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 416201C40F8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:07:27 +0000 (UTC)
X-FDA: 85550930934.30.2CD359A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 6C9F4180016
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:07:25 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V78zfWl1;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451645;
	b=loXNysx6v8Z+7zEI4gT1prZF3G9lgcipNuMitoJ3C64POHBm8dDnLhvqC2IBmPa6Le+35S
	PRzeOdNV+Ngx3/zM4wP2rN+0v8nCoghT5mWnGs69jxqaxl7HTLG2jTpLWKHF75BK5nyd5x
	dDtC2S4WB0F4rdjgzaWrEuAI3wBT9L4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451645;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6RJrg+Dwsa18md8lyanCsQiN8NYjzvS79Bmb5vndJEs=;
	b=sI57rFV5wx/2Ofq4CPZxvOGziETeECnAqY2asJ+lTgJdEb/JtBVSej0s5wpFVBnmlKg47q
	ZIAhlMTxQqli+DjXAdBt//TKO+ZqF/3oua2bQvoVJj5uAmPn7vfQp9HZ5OwBGHGmp5trpO
	HHyiLcOBOfMrcIAewCu+ASVRqyxtslA=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V78zfWl1;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B097840A07;
	Wed, 16 Dec 2026 20:07:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9604F1F00936;
	Wed, 16 Dec 2026 20:07:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451644;
	bh=6RJrg+Dwsa18md8lyanCsQiN8NYjzvS79Bmb5vndJEs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=V78zfWl1pmagAXBXCXpq7mhzkMKqXICKAnTm4zNjKfQBtq3QSUcpvanqaBXL1PHMF
	 d/hp1NcySU66g6ySIJKiFT6LMRhtoq+I6u2mGuOXcqIK93TBap+t1POaAqspbtA4MQ
	 h1YcaskQ3rz1q4juNqaB6wtNjZpdaLExKRO1B0SQl9PHN+jGxJCgwbPnIQgAxhcVex
	 +QI0pj7PDogEdEEycsfrxezo5ejSXHuqION54lNI//4N2GpryvXf3hCK1FZs+RfHiW
	 cwDXAj6lbJoS+sk6N+KAJZD8ExAd1zYj4i+WHpIs0x0APCm9RkUqwRqN5NC5TGHN/r
	 YF26S9UHd04Wg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:16 +0100
Subject: [PATCH 16/28] mm/huge_memory: read i_size after unmap in file
 splits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-16-294d43c772ab@kernel.org>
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3393; i=david@kernel.org;
 h=from:subject:message-id; bh=lMLoWxb3mgq7r1ih9SqgOqYR0Zc49mcdOddB6kye6tM=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jUwcU+cdH5yjsrzLV2Tv4Yzd0kp7forv/ao2e+i8
 z62qnpSHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEykhIvhv5dDceziXTxnGYR2
 TxI9/Hbm8WMRxn5HahauUNJ88CFVrI2R4erFs0s+/HbglT9zK9LiyOudH9VS/nM5X2f/NKsoYlu
 LOjsA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6C9F4180016
X-Rspam-User:
X-Stat-Signature: ipzexmjbtgn5hpt5foqiebyoj59oqfn5
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797451645-974932
X-HE-Meta: U2FsdGVkX19QqtD/c7cqCYFBP6MBXVtDAdD8eCLJ5FWUfORcULQT4Yv3tXzZr/VIRPmcoajB3k+tKVuJ0lsBYfTHOKrDoi7oCSUP7uq4cQn4B0HL2ZO5aqFUGVuFFlyHZQGL0xsJKgM1sYqTfKeEzc8bWb/xQ8duYkv5MMNJWjPG/oZ7CxGclOU4OgRt6dFpTDacOTX887ZxYmtf0OWKhLe222wmVwEcA7dhofOpUtF9W7Qggx2F3qCPqE/M464o9sJyjCPGyUw3VHDKBn7JMZPyV4r9Ui2HBJO6pZEJf4TuOjjdcsO7iJqmDbcske2ASzNc1aFxOsDQW4UcV8pnpYre/9twpZm7ndsxhKnX2WbDPGXftqTvWHwmBSSdlt2WHudWEsdDE355hMhI0eYJRF/mCoRfPozeVgh9vWpBkHFAeNqNf88Gmd3cso6PxqCd6QMFpvnbyShcjgwC2drvI/axOVAImSmKzFaTyVjoexFL3GEfoI+kVIJrwtMcDDqprHJyXnThDSvOeyTQfB60mXtv/NKJESj4FlR9cNCNRPiTp35LEg+8XUu5QFGAsDenlnPOXm6o0v/ndkX+AF4DqNhXkp/tN/OBQVOqSTgoVf8J+LAl8Qqfs9MfSqb6GoAGFawcSNjB6oqlo9PWaQM85PDO43MrZn2TwUzMgxhu50DB6uifeXGSVjVLVELpeMHbOXazzboYXQNw/qFUSj6+DM92M7ipLWu5gAH8GCySt9NdkkIQOOrUilrOgkWXx7Kes254NPQ/evNVXi8b5d7gD5XtKf4HXpFVPpUZPpRz/3qc8bw5v6HjW/VGm09fQA1ahg0ajFpYv6wPnIc/ctHUovrlm+5SWCaPqZTZHsVrZW3c7CO6H/JoMcDqbqEQQWC4ZHi6cjxB7ASuQ3g7ILa4MBzxydI9O1T8GZr4bzv1AJsoGav4o7RQShRghILq6zm4uL35z0TZbq7LjexhWHo
 iiewVeoe
 DNuJjbP/cgInbDVW0PHatpxE1f7+7Q0EtbXmTZjDFZP/Jfwzi17NAHi9gMVi3dGpE74qv5JnjK5iXosZ3xXj1FAm3QPFIo/+OA2wdBrkZ8TxbLBkP/FtY5gnC4H+XcIneSsAxTPIQ+3Di16lX2wZLx5N7bT9vZqonyNHxkmsVAZdz5/Huvtg7oQ6cri8Kw/qb0yN3uzJgpZMsKcUmIuHn5mEFHM7xzcQjwD7LzF7sgorAzU+2/BYfrBEYfvf0CBec4jn0mFIG/+pdbCQAxrOQvddjJGptXJ2iqENxWIpGpYIl1cFeZ01ibgGXXM2FCN6XPZDUu2Zi7v6gyktAJ8tGdGjalUEZpU9af3mr+eHyJSakIEwyf1Bdrp5heQq4h4JnN1pEa6wbXD7R9sFeyhPp482HIePm+7HZAoZHb+J1zQlG+fxlsmdVQWKgILJkTEaofeheB2fdQfPkSpubconl2C4PnKSvU/uclm9rN501IAGX4QtnSoeTBMRxFWKHMhC5E8xi1qYKDVen+IoAX2/prhu2HSkpRV4RpSgJqrwv66vpUelyvEFFfwVAo+z8R69WwB8R6VnDUV0GcXyxfJvHnQolug==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

When splitting a large file folio, __folio_freeze_split_file() drops the
new folios beyond EOF from the page cache. As i_size_read() cannot nest
inside the i_pages lock on 32-bit, it reads i_size early, before
unmapping the folio, relying on the folio lock to serialize against
truncation.

However, i_size can grow without the folio lock, and shmem maps large
folios across EOF. Consequently, a task can grow a shmem file through
ftruncate() and store beyond the old EOF through an existing mapping, or
through a GUP pin, while we are splitting the folio. We then drop the
written pages based on the stale i_size, losing data.

Let's fix it by reading i_size only after unmapping the folio and making
sure that nobody else holds a reference, so nobody can write to the folio
anymore. For that, we now freeze the folio before taking the i_pages lock,
like we already do for anon folios.

This has low urgency, as it is hard to trigger in practice. But do CC
stable as we can lose data.

Fixes: 006d3ff27e88 ("mm/huge_memory: fix lockdep complaint on 32-bit i_size_read()")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: simplify comments and description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/huge_memory.c | 38 +++++++++++++++++++++++---------------
 1 file changed, 23 insertions(+), 15 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 49660d86b7df2..cd79003e8e7b8 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -4340,33 +4340,41 @@ static int __folio_freeze_split_file(struct folio *folio,
 	/* Currently device private folios can only back anonymous memory. */
 	VM_WARN_ON_ONCE_FOLIO(folio_is_device_private(folio), folio);
 
+	ret = unmap_folio(folio);
+	if (ret)
+		goto fail_mmap_unlock;
+
+	/*
+	 * Page cache lookups spin on a frozen folio, so we must not get
+	 * preempted while the folio is frozen. Disable IRQs, which the
+	 * i_pages lock below keeps disabled until we unfreeze the folio.
+	 */
+	local_irq_disable();
+
+	if (!folio_ref_freeze(folio, old_nr_pages + 1)) {
+		local_irq_enable();
+		ret = -EAGAIN;
+		goto fail_mmap_unlock;
+	}
+
 	/*
-	 * The loop below may need to trim off pages beyond
-	 * EOF: but on 32-bit, i_size_read() takes an irq-unsafe
-	 * seqlock, which cannot be nested inside the page tree lock.
-	 * So note end now: i_size itself may be changed at any moment,
-	 * but folio lock is good enough to serialize the trimming.
+	 * Read i_size only once nobody can write to the folio anymore, as
+	 * i_size can grow without the folio lock (e.g., shmem). On 32-bit,
+	 * i_size_read() cannot nest inside the i_pages lock, so read it
+	 * before taking the i_pages lock.
 	 */
 	end = DIV_ROUND_UP(i_size_read(mapping->host), PAGE_SIZE);
 	if (shmem_mapping(mapping))
 		end = shmem_fallocend(mapping->host, end);
 
-	ret = unmap_folio(folio);
-	if (ret)
-		goto fail_mmap_unlock;
-
-	xas_lock_irq(&xas);
+	xas_lock(&xas);
 
 	/*
 	 * Check if the folio is present in page cache.
 	 * We assume all tail are present too, if folio is there.
 	 */
 	if (xas_load(&xas) != folio) {
-		ret = -EAGAIN;
-		goto fail;
-	}
-
-	if (!folio_ref_freeze(folio, old_nr_pages + 1)) {
+		folio_ref_unfreeze(folio, old_nr_pages + 1);
 		ret = -EAGAIN;
 		goto fail;
 	}

-- 
2.56.1


