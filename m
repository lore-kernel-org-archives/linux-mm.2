Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3F55606A336
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 18:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3l1EPvP
Received: by kanga.kvack.org (Postfix)
	id D772E6B00EF; Tue,  8 Dec 2026 13:12:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D28116B05B0; Tue,  8 Dec 2026 13:12:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C16876B05B2; Tue,  8 Dec 2026 13:12:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9E1866B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:12:20 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 320E212019F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:12:20 +0000 (UTC)
X-FDA: 85521610440.15.994B634
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 7604EA0012
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:12:18 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=k3l1EPvP;
	spf=pass (imf25.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796753538;
	b=Z6X0j7es9t/oivGfz3+NN8dL90yHDiWCaf09gck0H62y0q5+xD7eTyFuvsGxVZJk3Faly9
	g110quX5R4UZJS9F0AJNfwXUiYz4dJ5JEngQ67ab/eadX6vuDPvHNWZnWfpyI5+zk+ERyP
	jBbyB+RvDB2WhMvHTLqVDdeDnzuYvdw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796753538;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=OJMQt+oA8L2THGnCU4xz9+Sz0ckXXjyn8hcWczBSPfA=;
	b=z4YbPyN95ZI+uGkqIlaewz7c732cIMXnly/aO+kb0cXYVhVPEb4gsfSJ1u4jgX8qVM0Ro3
	GYWV20jXaSdTUxMVwdAttd+H6GzMfB6GcqAco2EneYE6m+NBaM3BDgtf077/RJQA+PrAzn
	Sv6zuuopNjzY7PMchPiBiFnEUE5O1EU=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=k3l1EPvP;
	spf=pass (imf25.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AE27F609E8;
	Tue,  8 Dec 2026 18:12:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 842961F0092B;
	Tue,  8 Dec 2026 18:12:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753537;
	bh=OJMQt+oA8L2THGnCU4xz9+Sz0ckXXjyn8hcWczBSPfA=;
	h=From:Subject:Date:To:Cc;
	b=k3l1EPvPIXgbDx88Qc/30PrdWlHDKIhKr+zts/VAKH2C6QChtTzSn5Y0ec7g0FIWd
	 wLupnnPQQ5KoQdtjag1De3p5bXFmvK2lWRa9VG0c4BBckm8BYoFgtd3bHluWC+5wOd
	 0jQxZ4tUrr89Ma+WJM6fB6u0RYrJuEP2sHkVfdt/sCvcQFby82AccGP8eF9dLRTlFQ
	 zUPQLaObc+PylWTCkkHHnnfrSKikq6aJfkia0ak/seOnjBg+zFYupGfTjRrH6S8ao8
	 KiLTy53DzPysOAL/H2GsST08kHXhKzUyXLgIbLRkdVFHMsO9ITlPPh/4+z8QgscOyV
	 ZIjlDoYwogOvA==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Subject: [PATCH 0/4] page allocator sashiko fixes
Date: Tue, 08 Dec 2026 19:12:00 +0100
Message-Id: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHFIGGsC/yXMUQrCMBCE4auUfXahTbERryIiazJtV0tTsipC6
 d2N+vgx/LOSISuMjtVKGS81TXNBs6sojDIPYI3F5GrXNa4+8CIDLjJNKbCJjXpP3OsbxtJ6eN+
 1sd9HKvmS8RtKfTr/bc/rDeHx/aNt+wDGnStdfAAAAA==
X-Change-ID: 20261208-page_alloc-sashiko-fixes-a37e7763df5d
To: Alexander Lobakin <alobakin@pm.me>, 
 Mel Gorman <mgorman@techsingularity.net>, 
 "David Hildenbrand (Red Hat)" <david@kernel.org>, 
 David Rientjes <rientjes@google.com>, Gregory Price <gourry@gourry.net>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Usama Arif <usamaarif642@gmail.com>
Cc: "Harry Yoo (Meta)" <harry@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Stat-Signature: ggar5ofsuwek89ia3wgs67wn1dce1qwg
X-Rspam-User:
X-Rspamd-Queue-Id: 7604EA0012
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796753538-407303
X-HE-Meta: U2FsdGVkX1/3lcVz8/a7PZHfbOVgvMJ0DuCy9JcDG5/R4yb/S0GSXAz/AZ8GQOkJR82etciWi20UmFBaSpnwM3+azyvvjNmgEOE1c1ylUc1nDWbnHo92DReEdPLgIYO8gM/9E9BSExRInW+2syr65gOHJnOUhzAG7qfR9Bx+1kX8mt1R73M6OkR7VCFqgVG9ckMICUsWvfp+vXfqGc8pGSUW+EGYjdgOOGH4dd32yv7HuvaruMA93tUWa1ypsg1xbxLoNsfn+kuRJkd1PPKUUv/YzEsUw3jCKvZ90o03g2xsoSEsLzFpi+D8g23R0PF/jB36O/wjaUUYqwQ2HG8En8w75jD+L5ovJN/QBckRifKO0u9Wp0ORmFjzuYmO1pqy19SHeot0NAVX4VoDyDQXjkMqa/YxrF7mVbCw5eZhvDUMuG1oEtuL7Q63cT55jFvex0fodU7d9TOZGCms1r+vbmoNc7kgA3hGLNR8WWLl2tB733XMzj2j/12m82HrJz38GoCaEvGw71JLcr1JHBp4Ttf+626GwPbdDEJ6xpDuQej1RzB19nZ7CBxJCQVPPjN2t3Ecd3UHa5IZ0l35pgRG8kZxpMniBhwTg0tOpndHNVfE3iTxZLhe1IIctxA02s4AZt3JRgwJJMmwZN9HW7mRCK87/EFqYG1klXLjENYs2tYez7IKWSkbrck3tK0IJBYk0jZH4Y7FBya26tsXRk0X4bwLPXwyH5ejz5x0O6wenq9gilbfWPTR8qaCaYPjum4i37/btDcn5FmJzpHhIAElTl0rMhbjp3UZVw7pfGluiHCq+/+UoIOroFbgGvfNKU3x+K7zrRkd8OUthybwTfNqxVp73nZ97t/Obln7HotQwURYUSXTblPNEyPiqdCEivnf5hKQEi0xL3aCl2a7YBweAl6ztcRt/ug25TNvfkIU9tEaKtjBlAhRKVbp3zNk5SrKwngT3NJnH7lpQYC2J14
 RQShG5TO
 QexijcrK+7GKAEy8WwOB/GopvtHo2KzdCXgsRlGHPMpmEy4o0vkxyaPNhNxXi8WwwZkHIQ3ZgzCmG1DnKceqt9Kj7ooue0Nrt6Y+luH5GM5w1AEQcNtgdiJJjDhv4b9cAmVirneASKLwgErSMJGTutHrBEgM5Y+Litr0CEGPCJeBZpWzMGDyIvC6purJzyw4gVGjzbE6cosLUhDHAcMJt0lJYFDiNwUpaTWuzgrv8C7wYmzGTTmF3cYre+kMoX2Y/a4WLG5GCFv3LIDF5S8svOPOUUsjfQhmgqJQR2s82BNlYm421U6zCyXcvGWWt6mrLNx8OWVxsJiTOmhix1jAU8cRpFiB7ec3/jfnok+lXjPZ4d12s8NWvqiDUaMe5/scziDAjcm3igfnu6Rn8ugZmRA1KsIfog3AvQ5HkOJLARC7Ld8ouJC9APuK6o/4B7qvTgPOITVoGE9JWL33O/UNkJt90Zg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This fixes a bunch of sashiko-flagged bugs. The first one is actually
not a real bug, but worth doing anyway.

The last is a RFC because hugetlb (and longerm pins) isn't my expertise.
The changelog mostly paraphrases claude output and while it looks
plausible to me, I can be missing some basic knowledge like "yeah we
don't pin gigantic hugetlbfs folios anyway because xyz".

I'm including it in the series because it relies on the previous fix.

Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
Vlastimil Babka (SUSE) (4):
      mm, page_alloc: use ac.highest_zoneidx in bulk alloc watermark check
      mm, page_alloc: honour defrag_mode in the bulk allocation
      mm, page_alloc: honour PF_MEMALLOC_PIN in alloc_contig_frozen_pages()
      [RFC] mm, hugetlb: prevent allocating hugetlb_cma folio when pinning

 mm/hugetlb.c    |  9 ++++++---
 mm/page_alloc.c | 11 ++++++-----
 2 files changed, 12 insertions(+), 8 deletions(-)
---
base-commit: 3806131a4d9532557d7c57c8e5368967f07bbf22
change-id: 20261208-page_alloc-sashiko-fixes-a37e7763df5d


