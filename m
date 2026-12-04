Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E3AD606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uk4FVoj1
Received: by kanga.kvack.org (Postfix)
	id 988EA6B05E0; Fri,  4 Dec 2026 07:59:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 95FF56B05E1; Fri,  4 Dec 2026 07:59:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 875AC6B05E2; Fri,  4 Dec 2026 07:59:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 638C96B05E0
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:59:35 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id F2A77C03D5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:59:34 +0000 (UTC)
X-FDA: 85506307068.23.EA5F121
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 227632000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:59:32 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Uk4FVoj1;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796389173;
	b=xszrwMfHP9zbJ23MrXzP5hDuCbwFN+2owdQNF96CJAvpFkNkTVZk3mIqQlYh5rQZppyoaO
	zjBePrBZyOtnLkveh6EDVaRPweB8ErDL1q+jIml8zPJFFy5I7WBkJa633QY5oRN0+K5b1V
	hcrkrHYiS1QDlrNEeh1Jh4D1XCN2kyU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796389173;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fUTFvM/cgClcyS9vZr3s3oKInowWtxQf5dzlwbRAkRg=;
	b=bjv6nFALRpuuXRrE9JutwcUZr61hNkuU2F+Of4Jv6nMkg9M4SJsHYWpeq82/3O7dySFDmM
	yV2HdVYStgQiPMpoaI/DEJdFhtEZDYJe/x9xRdO7TJWVuu6K6LKa8Z6qx8T0fHpQUf+MWH
	BOEEVUqjQUR35fjrhD6uzGx1Kmk1vSQ=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Uk4FVoj1;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 511BB41A7B;
	Fri,  4 Dec 2026 12:59:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DD221F0093A;
	Fri,  4 Dec 2026 12:59:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389171;
	bh=fUTFvM/cgClcyS9vZr3s3oKInowWtxQf5dzlwbRAkRg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Uk4FVoj1ee7v+vBSweprYkXulIDJoKWULVvUGFNg0330WJNhvaz48Ju9PvrdkNnCm
	 3ZSdTQQAbDPbXHepAH23RJANepiJQArSZKDZQRTCLgiANbgddDtbkqzqNDWAjaO1cT
	 2JjMsmKuuCkerg1zygGOywY44I2ezSwZ3ej6niAhnohtkFUAYK1fmy+v+TWwvxZqId
	 dy73X+uGVu2PyN6rxI+NI86OT8dRm9ki/pB9cc8KA2KybgIkk3eHQL+yLfLgOB085Z
	 /8WgxReQdFTwFYWMf+nbKvhI+vZFr5gEmRgBlVuwdCk+ZURkpc5dJI31ohRGRJYFbO
	 DKVrsWM8rZA0A==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:21 +0100
Subject: [PATCH v2 30/31] mm/migrate_device: don't collect KSM folios
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-30-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
In-Reply-To: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
To: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2832; i=david@kernel.org;
 h=from:subject:message-id; bh=CvwW4G9xrZ2EqloLfBbEJ6aFTPNt7Qz32/wO0eFCyec=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtjO+a8tIT7pydc3/GWF5sae/WVzz+1acHs0yX+r9j
 3kGErf4OkpZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZhIRggjQ2uKW/qyfeb1W/lf
 Wv9gaRX+Vf/v/ckNLO9Zdd/qzlrP7M7I8GJ+UPLKr65ujAx31rnLXjz131u26liYw9OnvHNvbl9
 xhh8A
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: jfoigk4jbigsqfoftfa7ijuxzo46y868
X-Rspam-User:
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 227632000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1796389172-45031
X-HE-Meta: U2FsdGVkX1/LbGNGz5BP12XedojFfvGOU40n9idvfuFK1ZFssYK/XvH0KOhvBiXLALU3LpaFey4ojuBZZrFw4Ja8d0MRo+yWvoWZi5FgAOvPG4edLvZqgKQFeLRKJ6BJHV0z/VY5hIXF4yfIQD5H3HqzWAA6pwQlQs1OKGLICw7oys346yaEUXXhIDRzj/WwzdmXnmg/Y8chsYGNpy+mtzCb+gBQprnVh5epjd9YyfXlgNAe/u5l9Pa/M6bcyRbp5sinFIRND36Plzi1LSnk5dfT5tAL9azNVkoIPJul6jrqmxXyQnbkShfS5HKkqew0s6p/TJHlZW3WKtpEko0bsZBauNSgr7zCRKfH/lmfH6kxlkuONtMMNPn+NXzw1TjuAQxeKjr1sX/qNCgpQpZ9lPHuU3XhDDaIOE74zA/Y2U2ATVP6doKyrflhjdQcTJwhmMq0wLY5aWGZC6ht/GD0az/cLMurNGz+jqHCHgL+aGzJje7hQUJTMti7e4XguKU16czwZVfiZ9l/yiA2uw//nWJNjv5RuoC5aJDvn54F623ZreDFizt1zJxwdpugz8m1rPSWh2OPULtVKtptNQt+BXzzDuhHn2OjhP5Mecpnj+woE/quv4WbQlbeLX8tjgDeKkQ1YivX+GC8ZTDcDU+NrRfrkBqqlm4jKFx8jmcBsAblEAba418Kxl53onlFnhmgU9l1xWkEQv+9G+f/q6KWCBYJf/8rkcx7z+V1dM0yTTL16br52J/6LEBsj9CoXLZ5G40Z2tRmBq3/ItDzi//CsixbRLAFQzlXpuFDTy0+RpYJj/RvbnzPxBLwA+aTg8W3KGN2UEJZZ5fqKamjRWFdUAPVruRQ6fv7CbK4nsnBfnNfdHZX5BQM8nRt+95M6Z6pG3XOhPabOm8Dw/MOi1fndSbzC1XxtCohvuV8eB3AZodp0qZH1oG4pXSZl2yawwJwJEnu++BcYiPmRqi1sfQ
 Ho/aE4Oe
 DPo1RCETpFCJ5FvvX4n+HYcsa+lXIntWbK5udkhFDB+iMgXv+Fxq2xSpEINbZUCGJ5cp3MVjAx7jSdY0ojDYM2zqbn+QMtPiydcu0bYsoy1JI6ymitwezXAt/J7cwhMa1ut4hKx5ftOze145ItfvQgx91KuINqicq3cQVKggyrNADlJkKK4vpIA5UzCufevHdrqVzoKtmUwTEMzlw42D+2OwFB+YewakQMjTIclZlkH4z0U5mO1VPEeCYY1PsA5a7SZgJIlLAwrgwE5/UyGtjtEGweOG0cG6ybhTdvYbS6N7Gmd/vNF1YaXvF3Drz/Gw+qzYpp3cr+UsdOd1WS1o8RtfAeuuOz+bLeiCPNqz4EQLLiICAEJ4qBYSsWg5xgoDlOElACnB6SL3VSUzM1rodmVQnyp8Qk0d8GO+YSVdHKaQhpUhEzRTwlqppCLq9B8kJ5x/O4xEiH2z/unt37x0i7SOzR+FJO3yLKwNwf74ZGeCe4LyLEFd532Erj0eJ5G9m4hHcAteAdx6dc0zBqzXPthTP1rPA/9dCfNig5TmXyX3cBV9taNJoYPKyyok/0UjM4t+kJC+zX7m9GEKNBrV/fNuPkKlUl97mCL9+lO2mFO0G1vwBrd4RQaTG5xjgKizilAPIoFkL4E5cN2zC7IIS6EBMNavGIRvs12uE/C2e6VSRkOw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

KSM can add page table mappings to a KSM folio without holding the folio
lock, and only makes them visible to rmap walks afterwards, when adding
the rmap_item to the stable node in stable_tree_append().

migrate_vma_collect_pmd() finds such a fresh mapping through its page
table walk, locks the folio and replaces the PTE by a migration entry.

But when restoring the migration entries, remove_migration_ptes() relies
on an rmap walk, and rmap_walk_ksm() might not yet find that PTE:

    ksmd                            migrate_vma_setup()
    ====                            ===================
    try_to_merge_with_ksm_page()
      replace_page()
        PTE maps kfolio
                                    migrate_vma_collect_pmd()
                                      folio_trylock(kfolio)
                                      PTE = migration entry
                                    migrate_device_unmap()
                                      remove_migration_ptes()
                                        rmap_walk_ksm() misses it
                                      folio_unlock(kfolio)
    folio_lock(kfolio)
    stable_tree_append()

Consequently, we can leave a stale migration entry behind. If migration
succeeded, the migration entry will refer to the freed source folio, and
waiting on that migration entry will trigger a use-after-free.

Let's fix it by not collecting KSM folios in migrate_vma_collect_pmd().

This has medium urgency, as it can result in a use-after-free, but might
be hard to trigger in practice.

Fixes: 8c3328f1f36a ("mm/migrate: migrate_vma() unmap page from vma while collecting pages")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: clarify comment; simplify and clarify description ]
Acked-by: Balbir Singh <balbirs@nvidia.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Alistair Popple <apopple@nvidia.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate_device.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index 964549222ed7c..40deb7722e8ac 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -411,6 +411,18 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
 			bool anon_exclusive;
 			pte_t swp_pte;
 
+			/*
+			 * rmap_walk_ksm() may not find this PTE to restore
+			 * the migration entry later.
+			 */
+			if (folio_test_ksm(folio)) {
+				if (fault_folio != folio)
+					folio_unlock(folio);
+				folio_put(folio);
+				mpfn = 0;
+				goto next;
+			}
+
 			if (pte_present(pte))
 				flush_cache_page(vma, addr, pte_pfn(pte));
 			anon_exclusive = folio_test_anon(folio) &&

-- 
2.56.1


