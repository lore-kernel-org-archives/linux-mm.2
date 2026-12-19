Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07E96606A332
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 14:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YGPmt0nE
Received: by kanga.kvack.org (Postfix)
	id 76AE86B00EF; Sat, 19 Dec 2026 09:26:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 742BC6B05B0; Sat, 19 Dec 2026 09:26:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 659356B05B1; Sat, 19 Dec 2026 09:26:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 324656B00EF
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 09:26:28 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 52666A0CF0
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 14:26:28 +0000 (UTC)
X-FDA: 85560958056.20.8C504EC
Received: from mta0.migadu.com (out-49.mta0.migadu.com [91.218.175.49])
	by imf21.hostedemail.com (Postfix) with ESMTP id 2D5F61C0014
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 14:26:25 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YGPmt0nE;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf21.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.49 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797690386;
	b=eb4VdfQzMvDFoHTVi6+m2rwsLREa/IbrUPdExl5oask8KTRKuefMrwRB27iXS+S2Doo2Mr
	U3yX/qG5Gs0yZcfA7bD4V4aNy0qpQgbTnBiCgtydhAcve4N2ytorsvQHQRaL1sleGBr/z7
	EY8iHAXXyEy3IspEbjRmdG+pYb/fxzM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797690386;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Vb7xdp7gwY9Zx7qdBxQFOD5AyeM89d5ChHoyI3hHcug=;
	b=4OXdiZnH9/MWwnTJqBabhoznu+dpJ408qWiXP4ywqZEj9zKerNkSS+2NiwVwPw4M3NCipK
	M2X4F2B4bz7s4nBPRyer2VjQxxw075P7dm3po8UOLJdB6V4vcJUubQhhmd+ZO7YpQKzfEY
	CQkIFKT6zbb3d3qCRbyPVQA+HmL1rOw=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YGPmt0nE;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf21.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.49 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Vb7xdp7gwY9Zx7qdBxQFOD5AyeM89d5ChHoyI3hHcug=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797690384; v=1; x=1798295184;
 b=YGPmt0nElQexdQaw91tMRbi+QKCbumQPItPtFTceapfBBPzwrv8xqJa0bmvzrd/HutmzOlTf
 ru79MfvI0VQuvPXferJ6mNAsD48xACyqH6YvZEEM9GmCnx9JfbDEpj+tYMc6t7YEo/jydV7iQ9M
 z8aIoMbsSnhDuM5hHr7iuqO4=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id f207ec7ecb364f19;
	Sat, 19 Dec 2026 14:26:24 +0000
X-Mizu-Trace-ID: f207ec7ecb364f19
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: david@kernel.org
Cc: ziy@nvidia.com,
	matthew.brost@intel.com,
	joshua.hahnjy@gmail.com,
	byungchul@sk.com,
	gourry@gourry.net,
	ying.huang@linux.alibaba.com,
	apopple@nvidia.com,
	akpm@linux-foundation.org,
	balbirs@nvidia.com,
	yang.yang29@zte.com.cn,
	xu.xin@linux.dev,
	ran.xiaokai@zte.com.cn,
	osalvador@suse.de,
	djbw@kernel.org,
	ryabinin.a.a@gmail.com,
	rppt@kernel.org,
	peterx@redhat.com,
	surenb@google.com,
	chengming.zhou@linux.dev,
	hughd@google.com,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	ssengar@linux.microsoft.com,
	wei.liu@kernel.org,
	namjain@linux.microsoft.com,
	mhklinux@outlook.com,
	romank@linux.microsoft.com,
	airlied@redhat.com,
	kraxel@redhat.com,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	anshuman.khandual@arm.com,
	vbabka@kernel.org,
	mhocko@suse.com,
	axboe@kernel.dk,
	dhowells@redhat.com,
	willy@infradead.org,
	jack@suse.cz,
	muchun.song@linux.dev,
	dave.jiang@intel.com,
	steven.price@arm.com,
	rakie.kim@sk.com,
	mgorman@suse.de,
	rientjes@google.com,
	aneesh.kumar@kernel.org,
	shikemeng@huaweicloud.com,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	vivek.kasireddy@intel.com,
	ljs@kernel.org,
	richard.weiyang@gmail.com,
	linux-fsdevel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	mason@kernel.org
Subject: Re: [PATCH 06/28] mm/zone_device: clear stale page flags on reuse
Date: Sat, 19 Dec 2026 22:26:17 +0800
Message-ID: <20261219142618.46426-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261216-fixes_core_4-v1-6-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-6-294d43c772ab@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 2D5F61C0014
X-Stat-Signature: ooyja47nogpbbifb589webbsjixq4abk
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797690385-552983
X-HE-Meta: U2FsdGVkX18jAxoPSmTm6llMqirBwwafZg9rgQJMQKowlQPqnSkn8Rp3OWchyxybfAzhuRcJJVcVJ0/YhAzouNObeuukRG/P943jogeoB5eP3x7w1kaDU92yPdTiNqNzsnKH8k3D1T2LEepSl9bU+yZ6XgDKeoajFAywrzWiYRfCZGUlqtzjcHYwEuIuKthkHAb5nqawmmu+xNZXZRi/KBARHzYk/LKUrUyy+jcp5BKD1jBmyMXKtlKysoRcSpuCmoR8fFgQifmpVXXDZXWicOSBgqnCR6FwDco1bZj5yxYOKCAvVA5cx40KF+UgrByGb753nW3zCQcW1FyLRatK/KT7a6DpmIF9inT8YxRSR/1IFtENDBR4wqwgsydzcr1rEQZAOWakyRIdge5JSJ543lG2KHvofTShmXSAa5pcpv+r31YPehMlMtX/8Iaod63tebAETbjCs8ilrYE19y3IyFMXcXmpS6G7bCstLeJMI37/kmjg9x0tgaxoJ1XMcIWgBSsBTOHrMr78WWZQH7gVaQEsilIJt/+8rdaMUMyjl8qysh9A2qi7y2IpG5/SZw1OkuNhWZ9Ksq3e0lsrbYGZKBOs44fFTXAw2EWQE0ucq2NianfgaTcC4qkB2VRG5PUn2ffLfaCgwNSQ09/nBx02oKVnR4fRcVkkQTxpWf20RpHBTlO8K5P9gzhsVzjn4W55Um4PpzV4s6wsxXP4yIDeGLnTotZQd8Xns9XpxCVuf99GvUrOCgaVUYRqO6YJSa0TCnK958IjAX6oQsiUVuYD0mLzEkVAVdrov9Du9y2zXox6Z0DUiM3i5uCeJRguSRQIdid10ROpmM9tcF7EahO4Cvax/64aJ95fQTC+p1cDLvR2aIU19F2j08L8ujbfh6FeFKGk5aMoW/g4x9ESzsxVr2JnX9UHvVzWK/6ErtuhNiS8O3d1Qqhxb/FIUcgUsuex5fPUtQ9aS82C0jYJllA
 Gdwg2bUw
 AMVo3W8/2YfARTEGbCAqLCAzGayuIVMEJ+1Lqfu/m93mv11cGKTkFjz2zliB5sh2Pxdn9hm6RagUCRE4r22Oy8JkO2ZkMW2ODWlKD+eGvWO1anJs1rLjxO8hDhDD2RPx3H2skqmnSfoexGCWngV6zcFnFwvhNyGHeE8QjYH8wH9BDzylQDLulbddCisTdEjT0mAvAN4zz5ddOkBuPGTbyAFb4F/ok+4hQKp3sliXD/I4JGgvvsgDZxS9QuzOPQVbKkpzwV4x5vMgno4sOWmJ9Hs4UK2TWnzpjxHWN/phLPzMAV0AN26e7eWW1/fwYSVDjgolN7lIvpvodzvdZGP+hAWrqDCKStxYPSc+fQeweJbMMmNem0TBR+rCYOSkgEzYUqOYNlNDviCekCMMXnGUZEoUNADtECL+lhqZHMfdKFhqyXuOIQFaf5K37eYfAq81uAu3G94ivomtX5G6B+kl9Ou9E2b13FKx4aZ8TZV59j4nwUnZvPB682jNQYDa7ifzwiG0a9/95VFcY1UUYt3eR6uuaEAE+HaZNhbOvsLpyVKDlY58DbJBxu7dW9D5gZCkD+q9lLprjhUZtraRjZUlOepB4dDIE/mNtzYTuM87mutdhzqtNxoJ1fTg2XdV5UsKh1Ago
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, Dec 16, 2026 at 09:03:06PM +0100, David Hildenbrand (Arm) wrote:
>From: Chris Mason <mason@kernel.org>
>
>The page allocator clears the page flags when freeing a page.
>For ZONE_DEVICE folios, however, zone_device_page_init() only clears the
>lowest flag bits when a driver reuses a page.
>
>Consequently, some flags can survive. Even though ZONE_DEVICE folios
>don't participate in LRU, we can still inherit some flags, for example,
>during migration.
>
>For example, migration only ever sets PG_swapbacked on the destination
>folio. So if a device folio that was previously an ordinary anonymous folio
>(PG_swapbacked) is reused for a MAP_DROPPABLE folio, the folio becomes
>swapbacked when migrating it back, and reclaim swaps it out instead
>of dropping it.
>
>While setting some of these flags on ZONE_DEVICE folios is nonsensical
>and should be cleaned up, let's fix it by just clearing the same flags as
>the page allocator when reusing a page. Note that we have to keep
>PG_reserved set.
>
>Reproduced with test_hmm by migrating an anonymous page to device
>memory and unmapping it, followed by migrating a MAP_DROPPABLE page to
>device memory and back: according to /proc/kpageflags, the MAP_DROPPABLE
>page is swapbacked afterwards.
>
>This has low urgency, as it only affects device memory. No need to CC
>stable.
>
>Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
>Signed-off-by: Chris Mason <mason@kernel.org>
>[ david: simplify description ]
>Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>---

Reviewed-by: Lance Yang <lance.yang@linux.dev>

