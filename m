Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7784606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fcgU2FTN
Received: by kanga.kvack.org (Postfix)
	id 14F076B05E3; Sun, 29 Nov 2026 05:16:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D9DD6B05E4; Sun, 29 Nov 2026 05:16:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F098B6B05E5; Sun, 29 Nov 2026 05:16:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C85786B05E3
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:16:44 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 43B0EA82F5
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:16:41 +0000 (UTC)
X-FDA: 85487752602.13.10B120B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 6B35680005
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:16:39 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fcgU2FTN;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947399;
	b=sZ0LQZdIXddAFXTLag5bv8Rhgvtblf78YxGeD3q03qevsv2CNUeRk7QsGqkuMbjrL0L5rV
	Mtolq3UaRYg93m5/LgZMxz2Y7SFnk1E5MDiNaXI1XLBfVIOKAKTmsQW9FkwoKIHyjRaD8z
	Klsjjl3/VlF3a38MzkS17f0ljQqbk6I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947399;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zlGpAs4urz2HHLNzM2+ms1IEwdLG7JDtS9OiHTkWYI8=;
	b=UgJyxgvMaLU4WURHOthmr2KWzcofiOvKBRVV8h477Yp3ys/QA6Y/2xq3jvAyNmPMyGkL7L
	S8MltnoyHvmIvkpKFtu73MXJXnWjvd2FSKES/6FVTck09ko6C9dcJHLq08z6eUSsdNEsDN
	/Dslth0JHV4oPTcssaHQ1MIfHvUllLg=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fcgU2FTN;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C44574196F;
	Sun, 29 Nov 2026 10:16:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EBE11F00898;
	Sun, 29 Nov 2026 10:16:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947398;
	bh=zlGpAs4urz2HHLNzM2+ms1IEwdLG7JDtS9OiHTkWYI8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fcgU2FTNXXyLJ9KlW8+koEAhK4WZE1l8KXt6Kfy0oFYR3tWnd/a2QG1widbk4TZtr
	 /I6u6iRVq5ksojfAcCyKL1yEdfzCwAsalSIyGylzYPQnGOkMPuVI9SDh1mUCv7dCc6
	 FH7sOsDaLH61KOFBpYhyCghPvGSD/zf2cUnYDMgXWKIGOHrTC7F9nbN7ub8UnlvuNE
	 xxgLE7cvbJLb0vmLanxrJd3KnYlISo80gmHw8IO6vSS1+bMhl62m1wR2SombefiOCa
	 Z/4cf4V0oTq1Oua3qMLYX/88vBgV3kEQcdsgroQeU7InpiPoMVqHz57E4zcbACjTBX
	 giG/S67Bu+i7A==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:07:02 +0100
Subject: [PATCH 31/32] mm/migrate_device: don't collect KSM folios
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-31-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2628; i=david@kernel.org;
 h=from:subject:message-id; bh=BLfe9onF3oAU+UID3FNzbdsyK/SCyd41Rqu2586iBlc=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+rZCr0/einO/Or0TKl99Z6qD/5/3WalHlh8qrmky
 /+CnsOMjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACbSKs7w3+vErLOsUp6fzvpe
 4Zv6qudhsvG+Ste/a6Xcp2xKOmfIt5DhF/MbD551t+Y/c59UmfD+fKB/18vL+2Yp8h+99Nm+YYe
 oJxsA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 6B35680005
X-Stat-Signature: hiakwe4zokdqgx6ntqia7kmxncq1ptht
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795947399-144041
X-HE-Meta: U2FsdGVkX18fC4Y+vCoZuJr+yLr/6mbfPYFXtQb5sHqzX5RzHRGICMKdDJbiwjV5OwMqWRQ1Rru+30YMY6zgg1AOWTWvaqmGioELaR8tfhHYAu4d4P4WDXPTkZMdaGvvjvpT6zq3pH8zXjrB6Abpdgix5H3LEAJ0pvRHZER2WmwdnJteL+/RUqymFTlJzlxksIjBkFUwAOVQNSlg+rpaCBnzTo5oUTM2wJlDK6GY+Juxxovs1LqmC3+EUs8GkCIoL/9fUQ3tMhvmcXX+laE3y/QJi77fvDnSamJow+t3Qth/gZutcmGZv3s96GfRpmXKXuEoqTWmnJs8WJWYCAsOQ8JhqD6xDl/Saanp8pBs2Jo8HaRylnqEMlfonG2RHOCPiCkwxlxI+tnacP5mIi4yn/Brpleo0oQBs0oUHsO+S7PRYrtqjtaawxDDsgPinARQE9qGafQINbmnmnstCCVaeKZWb8bbs4o8lLj4wZGBiKcoa68N5AW4pNFsrRHWTq1LUyRkocGHBpSc7n9DRfTm+0KJNeBzq7pKrc8221lGq037LFJZdG9FCXnhL5+pBnWixuEWMlca1RhSJ0AnVXGPqxMZ4+hO4/jY+0pwyIrxBGOhCb4ZI/2kJruk2NJisaE+ntVxc6UmWI+3wcSxh+4IKMV6458pEpq/cvqizYH4KlsYgtYpppBo1pztTVEqfk1rfhhtCWfSNfGJtOoXQ+6ubHJc8cJdF6Uby84ALwEKpuTi0NSzCufdaCFmZlDpPqxBRiVB/zoQkZzeoIESo5gcyelQvHW0j93Yt3t/AemTvbBzsDMPJnMUOe/XNmvaazZG2+GUJEPR6ptH6cCQvNIp4gInguNwEsS1lf0jFmHsuEU3aS6YHvHxUApBbNBDv+HgkZp503gpStyHXVRU0NZW2HSryeWGoYKYhuUOKs9nnLKvpUYN/zrTscF53sDM1E9ec4Dl0RPK9XXxjeukFQ/
 9ZpsI/Jy
 CjIuS7SeBBZZDEd6bT810mLS4hAySmidIpnfTCskfF0wAV8S+3cGC9osDzChtA9D1MMjBlqtZF2cSP0CZR35WQuSMECldU8MD7WyjrILmyHtM3nL6grXxfN+SkUVYQXdcdy3nfv0PsBcw2rr6Jt0wx3wY2q3BKgyQQkPmDnIxn6sAj+WFwC822on3Z4W2U6CsYzW6DgjUJQ1myuhwzHrTcu285YBnIUO45+aK5yzfW7E1t67zyAqd9r5M78kqXcHY639AkGSFly0Z6ITmimsr0SJK925Mk7OyEDy2eHnnCMJdOnhXTMMt0r7ZB46Rrr92kJ9KF38R3mi5cTsbGz6Ku/oyqurnbCnYvOCY6Z33fhfTUBOJ026YOE+BGBZSny/IBy61EcQEtfaFCvgR2UvtDPCqqH+rSJbvKL/tdf3ad68DO+RXbm8MDfpdOaDdU3sB0n/vv4OEwHKK9ASa+OqM43ix3nx/OwvKO4tY+rPN79sZgetd6iAdA1vNPh60BnoXd1GvqD4xg0J4pg5vp/4CXQPxDv3iJbNUShId7KXbjvBy0sE2J9YKiZu1PaOzegFPoDlqxDMbLQPHI0ZxNS69kGiH9g==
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
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate_device.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index c6473f2e5388b..f98ea2291d532 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -418,6 +418,18 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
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


