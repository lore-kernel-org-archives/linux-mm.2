Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F23D606A33C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pi6f1bSq
Received: by kanga.kvack.org (Postfix)
	id 848FF6B05E2; Thu,  3 Dec 2026 06:45:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7F91F6B05E3; Thu,  3 Dec 2026 06:45:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 70F516B05E4; Thu,  3 Dec 2026 06:45:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 108CC6B05E2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:45:06 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0A2D980336
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:45:05 +0000 (UTC)
X-FDA: 85502490570.20.0F10F99
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 4A134140002
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:45:03 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Pi6f1bSq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298303;
	b=PTe7VhITrKmjCpy339q82QT73QZLSpaVHNW7MO+7th6p51r4GmHwNsLe6AFpOjoH6RL4h4
	HpI0oUm1XLKvvz02JPN6vN5M9LRYydRmCk6bud3RqcLYt0j0dpxGmpobcrvssy1ASVdea0
	7G8qwYnFTOnohZ8j6v7iudYSAcLy6Fs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298303;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e2DwnaCz+epFXMv2TNx00GH3acRZ3P7h9U4/JLd74EI=;
	b=POI7M4Id1IKgLCPRYcGfXQMhZcsvLMq0NaKJo19wqZF++9sqHOgSaa0pVuxNBPVBN7/Npt
	UetpCjSfWaDTQka+gUYQeFfz8c7pnxcvMrKnEPtuVTMt4uGUbTYqSrrEvIuc/2rYKq6n5V
	DjKh9i9BLa2z100rXDWpbv9bMCRfafc=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Pi6f1bSq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D308B60258;
	Thu,  3 Dec 2026 11:45:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7FB31F000C1;
	Thu,  3 Dec 2026 11:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298302;
	bh=e2DwnaCz+epFXMv2TNx00GH3acRZ3P7h9U4/JLd74EI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Pi6f1bSqpW+0i5eCn73WLc3kDBvwW3iAcS5MCU4x1fURZVdUb5hJENglWHbqLP4V2
	 xuGZhbwAj5enrCiMbvZ6aGDoI2lEi/4xzchZ0+rMsx0wiFFAZ8sM+UhdQWXTO7rU+Z
	 bbGsKqR2GV148b4E2zpRPr5k19gD7EbRGwdQXqCfmO9mb3ElIqLNVQ2qc5177qfr35
	 3K4b7tzRPpfpjII0YoDHr2ezKxonXGvrgXDa1LzLKi2HTlGa6tkTMZT1omQBjaa/wW
	 V93T95pHGfP1TunZHKLkJrebnzYVbTlM+0dq9NI1f7VzTH4rHMyMMPM8LK1Upg9LK9
	 6vUISNcwJfuzw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:52 +0100
Subject: [PATCH v2 29/35] mm/hugetlb: don't share page tables of a VMA
 during mprotect()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-29-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
To: Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>, 
 Jinmeng Zhou <jinmengzhou22@gmail.com>, 
 Mina Almasry <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>, 
 Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Andy Whitcroft <apw@canonical.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>, 
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>, 
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>, 
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>, 
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
 Christian Brauner <brauner@kernel.org>, 
 "Steven Rostedt (Google)" <rostedt@goodmis.org>, 
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>, 
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>, 
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>, 
 stable@vger.kernel.org, "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3165; i=david@kernel.org;
 h=from:subject:message-id; bh=e5RjHj2Uorf72WxvFP7lL1xp2BkZ4zA41gIgZKaktqc=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ2rLJlj0Hrl23/7ffs3JClMl3Q/Gvnz5boeXi/qEZ
 /3HDt761lHKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBEAtMYGXbEOO08tb5QzDAy
 p2CT12zzkpthAnrX5L7o3Xy139FUTJfhf4hRzDrrz6lPs+KvX5Bw1zw4YVVa/GXJygUMSYtSlr4
 1YAIA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 4A134140002
X-Rspam-User:
X-Stat-Signature: dc7i6rmg3u1iuacn4sdp86j9sk9goy6f
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796298303-431179
X-HE-Meta: U2FsdGVkX1+hpzjWjLKhMAbl67bzi0TydaDS2uF2VwCuEPTYPWtjBnai4BLv+MivYphrMhkHPVQSmd68IjY+mcYvcGUkDER5Ae2GiwJX5vTYow1byZ7Y7RrbHG6Y27wL9AxKE1LxB7OrUnPNSw06uLRZjlwn9yP8HSdQnTzSDfuxm2FY9G9y2n+GTthMUSdhYNg6zUNtxqhMGGA2GJtiNcnbz+r5FQaAylQ2uhcsstw/buwC64PdtvVa2uPc1RnMIdXtlsXbPD7NLvXVYr86l5AbKgPUSBHcAb27+dhuMasA9OZpRzo08VepB9Qej2l4lqlwmfR9DkP5XVz+BYdHPC1SYsLM5Yn3OkLGJPOMs/oYPjovoV8bjk8du9ZhOQj4bJ/5/hNNB9t+iE+1pB1n+HUg5dSUUy9NCY5P5opkogTm5BQca3WssmWRKMMsaxbFaD/Bgw6sYGu5XR/yjcqlb6nJhoPsY+gzcDjX9oPhDWakMt0OzKl3m3RvPQgbDX5sjhl0q0xuGD3e6+OHI/xI3zRb7CJFGgRKF0cZ5F+rElzpnWoSH7tNMf2BDCU7CVc3AzizqLKoA/9lMrkJniBClfxDj6yeZUHmN+42NxC+6Ha/cJrZiJrgAW4w6MrHTzcDPFW8SqZdaTvA7W4ZVs8uAkrzZzOD5aPbgkbuRqURUrHvAsDkcDhKAD8/Nt8Zh+sBEJioSkBbCjwIely8UaCRUqpMveFRJqzpSbMBEs52r5oZo+Fh4hoTI9gRjbE1JcRX/dlV0qxX2Qk0QPAJchCBkmNz3jrQzosBDzY/SrFhMEiyupjA78zQA7XxU+RT9T3zjmZ0SdPShwSBqKLQU9NvXs4FNPGoSWZTVD+q+ac9ZA/zoVR3EF9C58nNHBj6AtYK2CVifz+OB/ncKUglANjVxrjALl/VPwqFq0FrR51wis1VB3eIhAMmiCq8BXZdDEz6XmLboHqhOPaCj/xifgt
 uG88tQ2Y
 LtpwPCdsaDh8CL3VF/j46FViA95PvCNbNbQiaBonE9oG5cKqNLK2wnhv3wtCU/TMLvmCl4YZgkk6sT3k+sPzES6oIDt2DjfXHniF1urvntbQTz5Rx+40ZneCwqjrKMvqvm9KWJLXeg5k3BjNbt+5eVSwmqU8LugjJc7iX7Rf60S+J90KvzZ1T/m1T8PAWRCOOqTVxNWNr8HIGJlfXqBl5QnaW5T3sUfKr9MT6WNcJkh4ZlBgz0jJ9iRpekIgP5d4w+sBPoWIFXkoppuBvoFDPlKTPktCCUeu6u2eUyLnQqPCBMrFM0xjCgfpyBI0Dz5sPxlRDH7XkCYe/wWoAFLUJyW7r9YqXgOJZZ5ctXHHxbJgHhiaI78kycINp4VkQB0LKxi+aI1JLyidEh5D/IGpds9yZOgf8Wp/DzDUWkZscirM0Pitq6omgnIYE7haodq5GrwtnCaWaiteG7aaINBs5sr5w3Q0JJkeNJE8zcJLnvfAGW6Q1xJRImyC10gEA78/E95u99xU/zEeJc0P6/9ieRSaxYTAwJ1wL8UlR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When mprotect() of a shared hugetlb mapping races with a hugetlb fault
in another process that can share the same PMD table, we can end up with
page table entries that don't match the VMA flags, such as writable ones
in a PROT_READ mapping or PROT_NONE ones in accessible VMAs.

huge_pmd_share() takes i_mmap_rwsem and shares a PMD table if the flags
of the two VMAs match, so while that lock is held the entries in a
table have to match the flags of its VMA.

However, mprotect_fixup() stores the new flags without i_mmap_rwsem, and
only hugetlb_change_protection() takes it. A fault in between shares a
table that still has the old entries, and the walk then unshares the
table instead of changing them:

    process A                        process C
    VMA is RW, entries are RW        VMA is R, PUD is empty
    =========================        ======================
    mprotect_fixup()
      VMA flags = R
                                     huge_pmd_share()
                                       i_mmap_lock_read()
                                       flags match, take A's table
                                       i_mmap_unlock_read()
      hugetlb_change_protection()
        i_mmap_lock_write()
        huge_pmd_unshare()
          clear A's PUD, return 1
        skip the entries
                                     VMA is R, entries are RW

mprotect() changes both the flags and the entries while holding the
mmap lock in write mode.

Let's fix it by only sharing the page tables of another VMA if we can
try-read-lock the mmap lock of its mm. If the trylock fails, we simply
try the next VMA, or allocate our own page table.

A trylock is fine, as we hold i_mmap_rwsem, which is usually taken under
the mmap lock.

This has medium urgency, as it can result in endless page fault loops if
mprotect() races with PMD table sharing and we end up with PROT_NONE
entries in accessible VMAs. If the kernel accesses such memory, for
example in copy_to_user(), the loop happens in the kernel and the task
cannot be killed.

Fixes: 39dde65c9940 ("[PATCH] shared page table for hugetlb page")
Cc: <stable@vger.kernel.org>
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index a23d36e7b8e93..e529994ee9f73 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -7303,15 +7303,23 @@ pte_t *huge_pmd_share(struct mm_struct *mm, struct vm_area_struct *vma,
 		if (svma == vma)
 			continue;
 
+		/*
+		 * Stabilize the svma flags, as mprotect() changes flags
+		 * before adjusting page tables.
+		 */
+		if (!mmap_read_trylock(svma->vm_mm))
+			continue;
+
 		saddr = page_table_shareable(svma, vma, addr, idx);
 		if (saddr) {
 			spte = hugetlb_walk(svma, saddr,
 					    vma_mmu_pagesize(svma));
-			if (spte) {
+			if (spte)
 				ptdesc_pmd_pts_inc(virt_to_ptdesc(spte));
-				break;
-			}
 		}
+		mmap_read_unlock(svma->vm_mm);
+		if (spte)
+			break;
 	}
 
 	if (!spte)

-- 
2.56.1


