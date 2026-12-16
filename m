Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AD40A606AC7A
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kG+SqHLg
Received: by kanga.kvack.org (Postfix)
	id A28326B0631; Wed, 16 Dec 2026 15:06:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A004A6B0633; Wed, 16 Dec 2026 15:06:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8EE0E6B0634; Wed, 16 Dec 2026 15:06:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6522F6B0631
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:06:27 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E2CDC120AFC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:06:26 +0000 (UTC)
X-FDA: 85550928372.20.110358B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 2794D140013
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:06:25 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kG+SqHLg;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451585;
	b=cQdxCnveYOYUrmKE0XDMrqTrWdDKw6WJgwhywPtwTY4bS2uDaJ2MEWa6bqUqgieZRwXEnL
	W/uc5sMEwZDAA/0eks81BZchC0cJYyuUVU+oUrcJTScrkvjq5/VNGDppahVCLA+LFCECS5
	sK4W9hAqOTquu0Mri0gbgmKTfZ6aonI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451585;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zYH2e84hgSqTkM8HxXkBAMMyMagDnMpEhoSg6gzeCK0=;
	b=UmPW7OhOqVPzmyfMUhelwvu55mW3DDwsuYA/EUuA5qvofhMjFCa6FirkVvGZPQUby7ZIpo
	DmoaRGlFm61rKrDTgkGhurY9OEM3ujKdvSQkj3EvCJ0jl82NThU5HJ6Hl9g0XzkDmIuwDu
	HUKRsAsgiuXAH91h6PviCKPdMI6NvV8=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kG+SqHLg;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BEB6762994;
	Wed, 16 Dec 2026 20:06:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6FC71F01562;
	Wed, 16 Dec 2026 20:06:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451584;
	bh=zYH2e84hgSqTkM8HxXkBAMMyMagDnMpEhoSg6gzeCK0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kG+SqHLgG8CRDI4KMjD3IiaWTaUlAi/iaXRQ3iVqbZQkHW1UNZYpSNiLzNo50D2+Q
	 AMlEzDdUCbd2NR1HQ9hJbMEPWqH7gysETynrFFba+I5TDJ8RdWVp5pfHi1golH6bNc
	 Hi8fN9yggkFT61tTOs0J6FqAqyHhOElL3/o1YiJVH3TR4QLK4M65HxQdAzwaqLAad4
	 EfdUIbWc+vnqqg2Sm/4LdCe1BYw/T9oGRHJvjS8n56A3vvxdyDx+bPVjTgIIja/nRW
	 OaZopNhEVe2ObulBmjXhiUgV/AnWekCCiwgxcNr/9nO1valBYklSQKGio6oH+wdlBE
	 aFxKfAzXAKnsw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:12 +0100
Subject: [PATCH 12/28] mm/gup: fail memfd_pin_folios() if folios overlap
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-12-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1834; i=david@kernel.org;
 h=from:subject:message-id; bh=GUDXMx7u41F2W2/0jzv4guRMc7UirGlJSqnm5y4XJDA=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jXI1j8xzIqqFTqzfs/6GwLXP7eImnHnXpmU0xGuU
 1LBmKLUUcrCIMbBICumyBIUfN/g5ct1tdVufMwwc1iZQIYwcHEKwET43Bn+aWXudW15vYap4tXi
 +ef/ub0zrzfpPXFxg2P/xO4rxaG2IYwM69zvTxGfMFtkidjVD435n/sVL6k+1lt+647Zlu1q0YL
 8jAA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: 1fixp1d9ammrhqu5k4bammnrrzjhguqd
X-Rspam-User:
X-Rspamd-Queue-Id: 2794D140013
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797451585-408843
X-HE-Meta: U2FsdGVkX18y480/9MFBHTF0I6B2pt57G2qRBPlQ6/0cFPm4DBW44wvvKqQ//uHpBPeoSOXwTn9JjOE1ex7Mif5Z84+RTybo9437JwzeJarl+UMlZR19peWHBFcvmww+2hHuyiqJdeBittOnmztxYedbj8SK+LSSfYGy+GPFVHapucsinjHyhxv/IGPgvp6RHP7D9IgQoOgTb8Zwxp06IZ/dui0Yn555/+/q50IZ8Rms4M0GJpXteKZ/+qWJ7MXwYr2A+kmMkCAegOPZmxeX3caRqdm0bWxgWM6t4slJEj4ueFX2oLQfk2NXEaBIpys1/nVWFSo90O6FePFj/VJVxrxwzgad5fq09fYGi7dbhXkRR1PHmvHayAeKZ14xh4BvUIBij1CyPbk8FcRZP/BTz6YalKrw1SSLGC0MoYFos80UDrGRZjU9q56SfYxTDVAvr7DQIPFY3CoAI6kCqZjM113KGEeAD2BoJcHtR1FPxBn9JrY1MUw8BOzuNBf9kJJzyH2ery6fWGg2jepbEgO/0avGIPt3KOfk4vKgc20uGtKdLZue/Ywe57J4SrSV9dOjwb0kzO49iiaa2GpIVbA/RiKZ6L2HhS0GZxNEK8C5O9nLo5V4Znfevm48JTkOHRfvk8tX5eoGhOlGi5gPwa+f9GCMaBMsjaUsbpSW9fzgTA4DyOBa5/We6A2fqQ3apZT8V62bFz3w0lrpLUlLbZrLOZT90/Ew1oE+XyvFPVIq+P5KuqV0IzVLd0if5eoqNnXVO9BbRtUP1izFY5BJ3uc5Lvdyj/kdt6978w+pX5mPb2QkqA8zWgr0G3Hqm/wo149GFaMPNJW72/EUxMbjWQddh2QqqmbswzTJDaBXZNAYWcxndk3uPFwLnWzJUcgsYkXPs3FB+lLiZ7aBtucqIUle5hueRKLR5w5Bu/8PilTks2uh+dbEWNjie8dVLCESSCgs7lQBghdJeUb59xueRbz
 SwKZKXVI
 SI9nuDNIK52ZS/s1//gApK7ntNDmaAVaJYCFIe+egmNqQyy9I26SvwuRX035oP6nvjdG8Tu6W++KAq47VBdN8jFkZAK7OrFsXqvKDEAZ/EIZ/+tFTtXmCN9oxKUpY3RQsEVAgRNbUGL/ntjydC4zqiJIfiVyOWOlnRW1jen5aXLKTTKBC0zOh+/fi9/HX6qD9fdrzjbYvmZS43JKhU4E4Mc8X978ZHC1S5MB7/CQIeHtiInkaDa08n4WfWPrleCk/6OKBwLq2f7dtePk3JJW/v5Spf+y+0sS9d33kNhfGhjnRpv6DYjjEDtCWxH43OamLkfYIrqW0yF/lWPoudh2gkq/EKM4xFJolvjzMOZg+HaI5NYh3RW86sdz4IB8jS8avw/BcLwYpebTCXJYEtyrmcLpTWTlCgdAz4qjve/utab+IqKyKRss3mBiSvXh9FJs5wHP9h/HvgWq/vhEve5IZ11CLgwtKG/01A1cvY84sXeZr8t/a6PJOyIT4EzRFhtG+lqQLkYjfgVSPkSM2PhAtzvxcDW9jJEF1lmcnjZhI3okxXIa1nu+uDeqC18elb8Uuu8Ow3CRyPQBtr3ISraoa/D7yUA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

memfd_pin_folios() returns contiguous folios: each folio starts where
the previous one ended. Existing callers (udmabuf and iommufd) require
that we neither return holes nor overlaps.

However, a racing truncation (e.g., hole punching) can remove folios we
already pinned from the page cache, and a large folio can fill these
holes. If we then also pin that large folio, we return overlapping
folios.

Consequently, udmabuf maps the wrong pages, and iommufd leaks pins.

Let's fix it by failing with -EBUSY if a folio does not start where the
previous one ended. Users that truncate the range while pinning it would
already run into this bug today, and there is no reasonable use case.

The alternative would be restarting, but that can just keep us
restarting an unbounded number of times ... all to handle something that
isn't relevant in practice.

This has medium urgency, as iommufd users can leak unaccounted pins.
It requires shmem large folios for memfds, though.

Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
Reported-by: Chris Mason <mason@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/gup.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/mm/gup.c b/mm/gup.c
index b3a914ff041f0..c7fa85a4e71df 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -3692,6 +3692,14 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 					break;
 				}
 
+				/* Never return overlapping folios. */
+				if (unlikely(nr_folios && folio->index != retry_idx)) {
+					folio_unlock(folio);
+					folio_batch_release(&fbatch);
+					ret = -EBUSY;
+					goto err;
+				}
+
 				ret = try_grab_folio(folio, 1, FOLL_PIN);
 				if (ret) {
 					folio_unlock(folio);

-- 
2.56.1


