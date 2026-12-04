Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5687E606A330
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHOg+s+S
Received: by kanga.kvack.org (Postfix)
	id 5A85A6B05B7; Fri,  4 Dec 2026 07:52:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 55A0D6B05BE; Fri,  4 Dec 2026 07:52:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 448246B05BF; Fri,  4 Dec 2026 07:52:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 27CE36B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:52:01 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B957CA7CEE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:52:00 +0000 (UTC)
X-FDA: 85506288000.24.29980C9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id D97B110000D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:51:58 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EHOg+s+S;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796388719;
	b=Z+6V/s9HfldTm23nj/phLd/nGFTJwV3BFC/0vZzYzocC5Re1FlVLnyDhzNK1wWx35zBD7l
	ScCDJHSUJnqRDrMWlm0aUpzVQWH3wOCqRS8AX5OBFQNtYDAlYyZE9gvsOzp4wIdbBeBbBD
	4qDvC/EtD9fx7zesNlSMUD/pTYJtAOs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796388719;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/LpENz2u0IGfD+Xa4gc1jh79/tfWr0z+MjMKzEipS0I=;
	b=XU7VVPSPJbVmZ0SyEYtMMGykmr17ZY5xRfWFP4Rr4NH6O+2Sa+iAADiHIkD8Ez0e9J6Rm8
	+W0kY5npBFS9tCk3wlp2b3N+s9rOqumBnsgActjgJYiIac5y7rwrzQyGjlVTOa0oV1eljr
	t/i3RhP+3CwUrXZXrbLkQnp1SdbkyrQ=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EHOg+s+S;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 304A7460AF;
	Fri,  4 Dec 2026 12:51:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 258351F00936;
	Fri,  4 Dec 2026 12:51:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388718;
	bh=/LpENz2u0IGfD+Xa4gc1jh79/tfWr0z+MjMKzEipS0I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EHOg+s+SBKt0az+kEOBGnz6criESfPP4VfaG+Y6ONmYRww+DHKsnAzrP5ucNsYEko
	 FxuyQJsGaCOAYnKith8L4ZV7pXranHwWmzrhyYl7INnCf21M74KnHfm6zgDZ6UJ3UY
	 FFKxhmQGuiVXKKOE4ayBuMnwVHXY8QsCKkuFzPI1JspmQtXjtCzGDf9dcolzEwzjSr
	 YqDBvfwV3sIBFZB5o3qqTqGyoSguOlpQV9+CQBWjVc3RST1xIpem34HdYFut2hlfaV
	 akVWd0vWlEE0MmBVygF+fLDLO8fQIOdSinGZkp8onJGWuax9fyFKvA3BYhDyi2aOmv
	 GcldM3V1TFvuA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:49:56 +0100
Subject: [PATCH v2 05/31] mm/shmem: don't pin inodes with eviction held off
 in the huge shrinker
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-5-9aad65727632@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2584; i=david@kernel.org;
 h=from:subject:message-id; bh=BF3pPdmWUq0Ey9diP9swapiAGqwABMPgOAY2IOLuczc=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv3TN1q1c26sx7+lbyxOPT8Vajc5+r05T2P79ooVs
 wr3y7w411HKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBEAkMYGXpS+NoZZuYrqPf+
 1XiinmX0xvVcs8ohBz+Rcplm8c6GekaGZblfStNeV5ysk7XzftH+es/BH8fE7nN4T8qZfL2X3Ua
 JBwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D97B110000D
X-Rspam-User:
X-Stat-Signature: is7wfow8g3fmui5bfxck83fr59b9ag9t
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796388718-856486
X-HE-Meta: U2FsdGVkX1//ROMfsujt2P3quM6L1Le9HTrnS0kOM+WSIwGXfhakgOqZl7G5SO2pIqN30RTdDVK5sCJhzkjSc99DIEByE00/JYuhSeR8axx7QAvYK2AaaC5nH8vjvcH1LKwS67nX2d7k+RnnA8WE9lJeRXv2mqR3D+H2ik/gWzPnU8r8LTmZbCcaLf025o9f57FvN1B+BFQ/AiZzYpWA9zgowru9SZqmPW5BIt5jCaFngqzyFAVoifai+etw0gsLqmuzbxkwEhxMQPUqpFTp3H5skYJItmfVcwxqkq2ThgfadRSUk8BedmA4OkPBZ/fnNgzglD8zG1Gz0rJpkSN3DlQyDGJrLUGtUfSK8dF/PMfN/kAYdCzTeBNF0C2WmWh1BnmuLr5MYaeHyUNk/zRgXQjaV9s+V/SvplXMmXmTDgktosgYCB0bqe7q9w7yuPF7s6ib6+W4RZXR/Vyul7VGfdRkEDx8tFhugaQaCwXHFPM4GJjCcpPVLLUMQalfrp+9WDP0MuodIkYMV1iIwFW8c6PcAc/jU3ZU/FT35ycpUp+h+eW13iXh0FnB1NA3mYsGlCM9nj7vJ9thPCF+Yiaz4xCciO+un6Y4MBXIuARauerZA8M7+PaqDBurOt96jR8k3PTZWYNRNDWUutkBXXNIVFSaFEVIygSXSGqnOQLpRvGYJOSo2DOOtnOJ+pe8tqiD0z88+bhhq17w9yi73JTqbvUtShqqJD7AoXehRQDaMJT7bT528YqHj/UWND6Y7At4xfJiLyDbt8DoT6lj9BdNtYCvUvYS3ttGD8vyoNZ821gvP0hd3xHuv425OPzLKtJ2LZAQzmyCrCv1Kikx/rIGmGooPStPLOaGWiFX1DBBiyvgNrANy8mhJ1DcI97OVJdOWZQK+DzelxWO3ESUn8p+8ygyBFBIarwauK6Cwp9EOCrd2/hsy80EXHA1V5H76zIyZIhr+WbXeRPxOUCCH/a
 qKQ4wiHi
 esSDqCXAjWIZtn4Ps97Tj3qtINVrk54h/xVa6YkEFoyCC5Oe48FM44f4sEj7BpS9bXzl9S4h3zVopdDO1oLNh8ExNL9vtMjhIXZ5FS18miLQ3h71jXY2wvkk2NYK4lq4a7HGgQeGRxMQBKRorZuJ86RqLfqNmTsiWrhp5mvUmzf3adaEvmhUT9gKceWGHQRG/u5Zr6xrwS0uUg/5y2aeRb5Cm6mPpIXqReCUSloBlTIjWOZ7j+Zoeqtg6AUA4gorWXl1jyw0oNX8SBJQMf7E4fUMLQM4zhZIIqlawmHBEHBU1l/ThQuU1YfMFE8C6v+b1MaX6rS4hc8uIXpv3uh2TTm57rYLgk3slqCJFazs2Ac9fTY54/fwUC5qjBUL5+TGqn9O409BrfLQWGeju2ZWsEgpk7NkEypFENwreZSuqmi7yMx1mFwtGEHZmXI0SNhR4PsW4bcT6wE4ZF22q/jPBZlGctCEARILXdkGDZDrAD9ichRIu0X9OhX1P7YkS3qIv9zPWfL8V0qDIgupSyHUfvv/WEEOK9Z6FgYST5cNEMdugjKCPtXgq1AUZzlNk7xpV4eDL1dwXkz9ZrpeUMX9rRUVTgoQpmJaUIigrBgkNcRjpPRMjGerRbSFNQQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

shmem_unuse() disallows eviction of an inode while swapping in its
pages, and shmem_evict_inode() waits until eviction is allowed again.

However, swapping in folios will end up allocating memory with __GFP_FS,
possibly triggering direct reclaim, where the superblock shrinkers can
drop the last reference to that very inode.

For example, shmem_unused_huge_shrink() takes and drops an inode reference
to split large folios beyond i_size:

    swapoff                             another task
    =======                             ============
    shmem_unuse()
      shmem_disallow_eviction()
      shmem_swapin_folio()
        direct reclaim
          shmem_unused_huge_shrink()
            igrab()
                                        unlink(), close()
            iput()
              shmem_evict_inode()
                waits for eviction to be allowed

Consequently, swapoff can deadlock against itself.

Let's fix it by not pinning inodes whose eviction is disallowed in
shmem_unused_huge_shrink(), effectively skipping them in this reclaim pass.
Within shmem, shmem_unused_huge_shrink() is the only place where reclaim
takes and drops a temporary reference to a shmem inode.

We could also avoid the deadlock by swapping in under NOFS scope in
shmem_unuse().  However, allocating a lot of folios under NOFS does not
sound like the right approach.

This has low urgency, as the race is hard to hit and swapoff is
privileged.

Fixes: af53d3e9e040 ("mm: swapoff: shmem_unuse() stop eviction without igrab()")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/shmem.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/mm/shmem.c b/mm/shmem.c
index 58b337efe7b02..798581db29853 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -884,6 +884,16 @@ static enum lru_status shmem_unused_huge_isolate(struct list_head *item,
 	if (!spin_trylock(&info->lock))
 		return LRU_SKIP;
 
+	/*
+	 * Do not grab temporary inode references if eviction is disallowed, as
+	 * we might later put the last remaining one and deadlock (e.g.,
+	 * swapoff).
+	 */
+	if (atomic_read(&info->stop_eviction)) {
+		spin_unlock(&info->lock);
+		return LRU_SKIP;
+	}
+
 	/* pin the inode */
 	inode = igrab(&info->vfs_inode);
 	/* inode is about to be evicted */

-- 
2.56.1


