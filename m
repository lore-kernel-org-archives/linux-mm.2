Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2939606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 09:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePX65mc8
Received: by kanga.kvack.org (Postfix)
	id CE1D56B00EF; Sat, 12 Dec 2026 04:19:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C93596B05B1; Sat, 12 Dec 2026 04:19:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BA9926B05B2; Sat, 12 Dec 2026 04:19:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 995BE6B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 04:19:43 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 88964C0C05
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 09:19:42 +0000 (UTC)
X-FDA: 85534783404.23.B7A6C09
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 0A82E8000F
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 09:19:40 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ePX65mc8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797067181;
	b=yxBeB695tsZ+akffm6IsAlBv5+e7FnXWDYQLYxwJSsO2m75FCS40quFCkXdqgEy+z4QaE5
	7HN10yEXOoXXViIFXtOgG9ospCvIEejMKPasZLKophYYgCNC3iXuCtNDHngeSn+NflAtfI
	f0IavPCyAZaaMQmPcrQa7SeW0LxJ/Jc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797067181;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=lX5kBasp274FCmf/+t55YPWrDHP7/lr/GQW118sa+SY=;
	b=TZ4innLct84XU/IvRUIblWWi9KlFQaS58z3CIvfRQjj6S9FYuJoqfIaxHZfEOG3T/9gNIp
	tYtNCuPLcsL7c85Rd2c1tVZrOThLn8IsaKRCwlx1zduvrj98BFth7jPsCNmVypGdYZN8/w
	MASVS3s2bINKCFa0vOYysf1o0Ql7ZiY=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ePX65mc8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3C09E4463C;
	Sat, 12 Dec 2026 09:19:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE8A11F00936;
	Sat, 12 Dec 2026 09:19:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067180;
	bh=lX5kBasp274FCmf/+t55YPWrDHP7/lr/GQW118sa+SY=;
	h=From:To:Cc:Subject:Date;
	b=ePX65mc8AQyrkEI14RPE6QUz00ikw6IjiB5OMFH5Bh6vAPVNaiLGF7vTfFynTUXTO
	 Sg2kA819z9CsulVYTXEZtH/p2GlXR68dBSLYvsP8al97QRSLlHnFHnynO5JBvWYr8L
	 zBxaqkdJNA7BsytdEX82wiUMGWCeWNOhyXG+jJNmNRbbiUq2PFEYd3UD5f8uwheXXk
	 3+M6YtCV6OZaJjLHZAwvS8tajLZSRnLhsbTO2uEk0ExJYQTHoax1GuKUEDrsaMq+qS
	 sgl27dM3xzDErB/QUDW2KTbhAe4PbDLFPEzd42N3+mdTinuk2A+OEl9BL1Of5CLPWn
	 a70Chr/FqKKFg==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: akpm@linux-foundation.org,
	kasong@tencent.com,
	david@kernel.org
Cc: hannes@cmpxchg.org,
	mhocko@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	axelrasmussen@google.com,
	yuanchu@google.com,
	weixugc@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	yuzhao@google.com,
	kaleshsingh@google.com,
	mason@kernel.org,
	stable@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Barry Song <baohua@kernel.org>
Subject: [PATCH] mm/mglru: reset the Bloom filter under mm_list->lock to avoid a memory leak
Date: Sat, 12 Dec 2026 17:19:33 +0800
Message-Id: <20261212091933.58467-1-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: h9w5sxn1495eqsampgcxbpgnefcdyawm
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0A82E8000F
X-HE-Tag: 1797067180-474783
X-HE-Meta: U2FsdGVkX19unRK8jGk8TBV2iH3csTMob1EWd/3H3LyZb2XiOh/C2Y1aRS/4p6ZYEC0BVsCufzmXWehBaa6gXq6yzPfF4Cx+SrWovDyqXGVWlMvRj24TKwI1HMXGf2oHeJl5v+TyycSkKgoxKqUKQWUL5IucqqVpqCezfz5sptX+I6GkggkyS7HOA6Vt3srLDrUfKlf9L+51xnQKpeQlijsKF6JvfqVk+AQFaPuYEG7qLC1ahBeeCs6Y3qRkuGxvDPTzJ9AAPNzwUOqvXA/N7+pem3JyNDQs13eDxiUmk9jfHaekBtuWJMkA2MjAeWDsiQ1C+AalgXXpvZ5TuwNKxVVttBhvxPAiPIX8jwGdHmmY8fiw/qSPl9TKi7kRFjmnwbQEkpV6jQ72rLoYxi/svTjz87xlbOgEg8psTY1P4CTfCxu/UsDV7PlpaoOOBkqwtll/g27Kl2XD/c17CEgVgrqSJLXPKbwtpHgxQfGlBG3nc9LE6qSmOEWtDb7f/daX/+Jx0clLCZByflYoNdIVmpAU++Pgns7xBYRg0heshH8jxhf2fe9bFKI2ICIsLmTyC1k8kgol2V1S/2tgEdFWH3lHyjLhLkPgprhC6wnxoUQc0YkIgogbpePjSNgo3iwE4GwiQYmg88cFVc9FQgB1mi3sLIz5ZdZ+8/afQEv2hE7TAjmsccVv0iR1x09rQLGxg9H0cLQhvdn2nXCTmmYO8e6eCfNoq6GZqOftS2SGhYY3R6VHkPFeNYAyGLuJ/fJn0RaR2lwelvKCF8HrYF/FuSMszGq1ax4pROMzEWbXL6x9KMBzMTAy8RqCWjvp8m15VjqhIBRqrDFN9t8ju+/aeIIhpJ393m+Cc6+l5ss4GUdYnC/FUQAS3nGSfagkYyP0kT3jjNbV61y4LwhIrRR31wFuKopPTzKfZ3SLsIu5QJmPEaKRMC/6507j4FvYRTppfTpIrwkS/InEbyjAXZg
 qRQ2Skr4
 Ipc8KyK+qidZb4dx2fvgZJ/9nn/rEQEfPx9aGVpStkr8LrhYj6gj5SqYAvX1tY3jvmWhkVuUsbZF8QclubvI7OarTKdicHjRKZ7HiHjt505hudOlH8470nYkfIQgnZSP+xtBlcP612h85HwADo2lYzyhmHuTMbdX8ZIe7MD1R9my66qbEBwFSio0dKgsGjBSnn88f1LnUOusSQcV63aDQgackw0yeec4cVAOpSz2DXZ7jKzohNteckBGPCJTrEBIaqzdLdp3suRCY0HtbX9df/vRaKW9ADhCiXF1Bk5SBB5C3AWc1OuDcBtKHbdF9e02ifHmIsALtuvaKImDIQ681wGS5NeaeQhWZI2Q7PYQczkN6TWq7N/Ui4iwbBLpBa4dYtpbue0LvoZsyXD1MaNNxre4dxEa5i68vqVqkiw4pzASlWc97MYvLEGCFRHMU94b5GWyeL5+giFyrtamy8KD7FImxpMkYkVVFd3ULoEq+UrIAp4qA3PbGTBKvW7CM5ob+sE6g
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

reset_bloom_filter() leaks a Bloom filter if two page table walkers race
to allocate it for the same lruvec.

iterate_mm_list() picks the first walker of an iteration under
mm_list->lock, but that walker calls reset_bloom_filter() after dropping
the lock. lru_gen_del_mm() can move mm_state->head back to &mm_list->fifo
in between, which makes the next walker the first one too:

    walker 1                          walker 2
    ========                          ========
    iterate_mm_list()
      spin_lock(&mm_list->lock)
      first = true
      spin_unlock(&mm_list->lock)
      reset_bloom_filter()
        filters[gen] == NULL
                                      iterate_mm_list()
                                        first = true
                                        reset_bloom_filter()
                                          filters[gen] == NULL
                                          filters[gen] = bitmap_zalloc()
        filters[gen] = bitmap_zalloc()

Nothing points to walker 2's filter after that, so it is never freed.

The fix used here is to call reset_bloom_filter() before dropping
mm_list->lock.

Fixes: 7f63cf2d9b9b ("mm: Multi-gen LRU: remove wait_event_killable()")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[Barry: Clarify the patch title to highlight the memory leak]
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
---
 The patch was originally proposed by Chris and passed on to
 Kairui and Barry by David.

 mm/vmscan.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 5f95176f7969..73ec56bdc4eb 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3428,11 +3428,11 @@ static bool iterate_mm_list(struct lru_gen_mm_walk *walk, struct mm_struct **ite
 	if (*iter || last)
 		reset_mm_stats(walk, last);
 
-	spin_unlock(&mm_list->lock);
-
 	if (mm && first)
 		reset_bloom_filter(mm_state, walk->seq + 1);
 
+	spin_unlock(&mm_list->lock);
+
 	if (*iter)
 		mmdrop(*iter);
 
-- 
2.39.3 (Apple Git-146)


