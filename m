Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35B07606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUZWY9A7
Received: by kanga.kvack.org (Postfix)
	id D2F296B05BD; Wed,  9 Dec 2026 14:45:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CB8726B05BE; Wed,  9 Dec 2026 14:45:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B59176B05C1; Wed,  9 Dec 2026 14:45:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 92F726B05BD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:45:17 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1FA0312050B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:45:16 +0000 (UTC)
X-FDA: 85525473432.13.9A46DBF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 2ED084000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:45:14 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AUZWY9A7;
	spf=pass (imf07.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796845514;
	b=VLuduXBbhtH14nEr0XNpoiac38ZJbRwY/+Ow6Xo3y+JpAa7I6+bc6rcTMSWUmA1S2MHsjb
	/s/rl6OmrtOSz+oavrWoPNK6d21yxPV6TuNxWbbhLOe4vdRs2sddJWj9hfZWfwin9qdzcz
	m32eOJ2GcCsS5xNYnqjRDZyuDmqeX8M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796845514;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=NJllhW9pbKEQx9gA172/xA3ZDMipwNMh2n5hxvK3YvE=;
	b=GluPkF8Znaq8XSlIyGxV2IqO6bNk6B6NQyRGPkaddKx13xQNtZ1s36l32oEhopFKBfGFtk
	1RafzIm66/mBYBlOiA3kfRUQ6frGcUtVxu9kZBKfpYKOAYHHGSgNi0onpFLQSAhk62GYbO
	VvP3fOgcORrs/zY/82daALDAHuQVEV8=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AUZWY9A7;
	spf=pass (imf07.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7F06144E20;
	Wed,  9 Dec 2026 19:45:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33DE21F00A10;
	Wed,  9 Dec 2026 19:45:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845513;
	bh=NJllhW9pbKEQx9gA172/xA3ZDMipwNMh2n5hxvK3YvE=;
	h=Date:From:To:Cc:Subject;
	b=AUZWY9A7pTA7XUY+jRQnUF7hi3fo1kxdPUYoJ5Al9afcsXcDfa0lNq6EHxs//gcdO
	 2Ol0DGBG6Ap81iwXm1Gi4/4I0F9VnorAPg0J9+bgRdnsc29WW511O0TdY8cQJddX/1
	 JzJcsDyTyxmZsqWX8HLSYCVg3+My/qHQh+Jy5B1inhHIi+pyUvoA9kcE6O2xK3SOkH
	 gbL2sMuUyD6yicRnszZOQEU8AFhMgUbD1JG0hUPX0U6OVBBL2Sln9Po8rUomhZdC8l
	 u7zFnJTkdQby4TBZby7x1Sw/u5lGYxffrLMxI+T6yCNgHhjCOGCkjihPEht+hnR1qK
	 WuyLCfIe6dZDA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id BFBFE780043;
	Wed,  9 Dec 2026 14:45:12 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 09 Dec 2026 14:45:12 -0500
X-ME-Sender: <xms:yK8ZawUFoPTm1IfOT7DesYyVjFi4TAD8v8pEI6CrttrakWKyCuij2Q>
    <xme:yK8Za_Z0z75IkTnkEoIFQU3vqDMyvUeDZHyxXgxbimruiNTU2jTvLXaxGDI7CZmUD
    GJUsZpRLIGZQneWYjAWnMKuge_55l1BbzjU_2IVXLpiRvFzjA6yl1g6>
X-ME-Proxy-Cause: dmFkZTFH/bTvFIlpLEQNKSEzLmbPqKlioMnJneohfw1vX3h4d63OYkuS5BJYE8vNPC/Eb+
    hcQTDK/T5m/uQ7776edRJ/507phCtmHEeNxJBLkVsUTCiiAYKoV0VQ/ydxdVLQUks/9zYc
    y/W5TP73IvhoSW1tVnCSw9qNgNuY9ndfHAYJOW841ggWX/H9GN2OrUrshOjeX9k+RU2To8
    cIg2kQAx2vdqYYz+DDLgWDzDiA3z4RpbFYw+xIIJytAqBFLxdJzvoEIZuFGsnmnv29w/tG
    HRkpUh9IJqFUNs3rVyG/akuhKuSOabMqgW0K17Z0N2oCMVzIgTJKF0bnFMlpJ80sLNdKtJ
    JizZZSZIfmeA9WrAzdGAwog2+kiCWtK2Ki6A2Qk7V15VXFIg5imb0Wqzz/e78uYBtpSQ4Q
    uf90NsyhfD1A0ND6nXHN+LRI0Fs7X03RowAehL1iEI1q1yvHkjsJM30QHnnPlMaIOPTS4o
    NN4T/7bK9ZBfti0rGqcqBgjDJKpR0e0RbHwMh0PinsFGIyYhccwotGfhoEtaw37OYn7Ggq
    5ilzmTB4sdolaNmdlfhiUCJNrG5z6QMFEVPrC9JaSVuJzxE70o1agnAUwQrfPADnReV799
    oRXLlzqoPTOK+OJgUhV6nJQYeXRlJ7hBcIq3PUrskX8s+/HPSDmp19WYGxQg
X-ME-Proxy: <xmx:yK8Za701i_CLKly5G4zP-TXtIpI0tdwRshkolbz_UcY9AKruIJa_Hg>
    <xmx:yK8Za9KwPh5N2j6EpRx_JjO_Bv5MuLhj-4dSuQuyNb3Nowd6b8uwWA>
    <xmx:yK8Za2jNQ61yOvcwhFjIEWnXIm6desab7teYRKIIeCzAnfbMsjS22Q>
    <xmx:yK8Za9BcTBXCSwtfS1tiZoEA5F7n3kV3GAQJHe0M5Wxo86XJKyKbNg>
    <xmx:yK8Za47NZjDvZLgvRBiuAhY0I55JG11emvA18pNZjmz12A8JpGvI8rOj>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 67666F60088; Wed,  9 Dec 2026 14:45:12 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A4xjOfWCrvER
Date: Wed, 09 Dec 2026 14:44:52 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Vlastimil Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>
Cc: hao.li@linux.dev, cl@gentwo.org, rientjes@google.com,
 roman.gushchin@linux.dev, david@kernel.org, akpm@linux-foundation.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
Message-Id: <20261209050705.18210-1-mason@kernel.org>
Subject: [PATCH slab/for-next] mm/slab: fix a hang in sheaf refills for __GFP_NOFAIL
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 2ED084000E
X-Rspamd-Server: rspam03
X-Stat-Signature: atqmz1d7nr7m3femqrjeu9jq7cpcpnfz
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796845514-291213
X-HE-Meta: U2FsdGVkX1+MxTI0QtQrEs/2bYj5S5TXLhB/jEnVd9ZIFzS4eBtJ/4Q9XpPgrS+SG8Nva51FTe96jBAF8ne/3ApEqGlb7+kyQYsONEXEV9pOdwcxtgcu6ZgYXKJ4A6ouCiIJAxhKKdJ0qmuIHuV5WLpmysooeI1vxZ+RnwwUZS3pMThfwGsOXMe1rw0T+08Klalr8frUpz7bA5N9AoJ4WwyoTpH5Sexta1YbjO9I3Asj6Q4YLzrORyVmnj4vfJCR5Ef3SDMr44gCzlil31vWDafzd/B+zOVUMNe7UPD0j7OnSp0J8y3OzG4Xx7uzi0GrjWbQVEYH9R4LNuosJZN6QTx1im0LbprAT5J7KYOLJ9mKF4yZjjo3++N8ky4Dxho+w1OxcqkVMQJD3aDXveFoo4+RLPnpltpkSg+ZIJFT9j6TVfNLu72BF6H/Y5ckEjenewUXimesibODbKPPknnXFNzZkqcFejbu/HIcwugWLD/2G/FkOtYeaJI7XKX4K1AFxFIcwxE4Gw3WnOue52A/hs6fTVsMibDvNRbAkbcTxU3OL1aSdh50v6u87yoKCYQinc/PJNgu24W5Ar5blPk30QgJg5XMXlDQywOGqoLSFjqgV8L2ObNuZ9/jPIt2XF0P5DHzBsI1YN+4X9FZRMVSxXzDb1vq9NtrpXH3LLlA+uo2vAg+cdjdmJqbXQ4zFF/hsLlW4bNevBznDvltvLF1qZox7uxc1v5JhZmbV60UqpJuDj9vO5bYcyqngsB5CaUF9XLoZdcGDH5TnbK+bczKL82exA+G+pogtm+E+pfeI8UPuutnNW4W0zu2EoAtMC+DHl9F70YSx2tcupxncYCqM5VPTUNcYt4EkIQeLVrMOwGdOqgcQFm0x+QnzWrwZepOe7VOCC/S55LRtPjKGeChhUn5KdMmh2uGLmOstNnCioRW1v4aTjn72vzpZl1pAWEK7pqmmIGs3k7KljiEbXu
 0Wv7qc0d
 RXU/75DhLzhiHfA/uIn9pKzlFUJb/qrq0Lr8Yf11L0HVXqthPz/B5QC7uFS03PyrWGW//cJ6hOSGf01z4MQAIUCV5tbwAgGOtTTJQ3bMzpAwxt19J3SMPXYPejI+3Dc/ESb6ZhQw4eLraWSbTZHuxGnCgYtiKiwmlFb/u8xF/R3gNk/ZLrTwGcigMW4y0h5AyQnKXG7aKHUOyvdOLV2UdVA2HM21hlGEMhiT0gMZhgZRwu9xa5VJYqVK9bspMqOnGV/c/eEIcb8cMOAcbWwwhKnI/b+0+CjE31apf9HWNrYNFY+AWp7RwY9wYJAkXJbjRuxwASUi4HOnPfxafrQtQeGPSRD+Gj/uT/Wez8YVT/BPo891qw/vjNjvJ4vDMO44aw4ucAzZzNhwt0GWutrnJiUCkOSU89X35AkOyLl1+Wl1zpzPOR1CztJWc9HHS17Y3d1s6llEUBbBCYhFN0oupNTX11AHtC3+13NCFMm0DkGGhw9lW24uU0RQh0U4nqR3ONvZiooUaXAbk3yIMnfxi5LHLgw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If memory runs out, a slab allocation with __GFP_NOFAIL hangs until
another task frees memory, instead of using the reserves.

A sheaf refill drops __GFP_NOFAIL, so that it can fail if memory is
short. Then the fallback can use the reserves. But the page allocator
keeps retrying small allocations even without __GFP_NOFAIL. So the
refill doesn't fail, and the fallback isn't reached.

alloc_empty_sheaf() also drops __GFP_NOFAIL, so it can hang as well.
For an OOM victim, it can even fail, because the page allocator stops
retrying. But kmem_cache_prefill_sheaf() has no fallback, and returns
NULL despite __GFP_NOFAIL. The error path of mmap() doesn't expect
that, and frees VMAs that are still in the maple tree.

The fix used here is to let the refill fail early with __GFP_NORETRY,
and to keep __GFP_NOFAIL where there is no fallback.

Fixes: 7226265425e7 ("mm/slab: drop __GFP_NOFAIL when refilling sheaves")
Fixes: 73eccf8075ca ("mm/slab: handle __GFP_NOFAIL better with prefilled sheaves")
Fixes: 4c0a17e28340 ("slab: prevent recursive kmalloc() in alloc_empty_sheaf()")
Signed-off-by: Chris Mason <mason@kernel.org>
---
This is an AI generated fix, on top of slab/for-next.

 mm/slub.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index c0068a7e47398..e68057b6a9d8a 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -2911,7 +2911,8 @@ static inline struct slab_sheaf *alloc_empty_sheaf(struct kmem_cache *s,
 	if (alloc_flags & SLAB_ALLOC_NO_RECURSE)
 		return NULL;
 
-	gfp &= ~OBJCGS_CLEAR_MASK;
+	/* Keep __GFP_NOFAIL: kmem_cache_prefill_sheaf() has no fallback */
+	gfp &= ~OBJCGS_CLEAR_MASK | __GFP_NOFAIL;
 
 	return __alloc_empty_sheaf(s, gfp, alloc_flags, s->sheaf_capacity);
 }
@@ -4849,7 +4850,12 @@ __pcs_replace_empty_main(struct kmem_cache *s, struct slub_percpu_sheaves *pcs,
 	/*
 	 * We don't want refills to rely on __GFP_NOFAIL or memalloc reserves to
 	 * succeed, nor to warn on failure. Leave that to the fallback.
+	 *
+	 * Dropping __GFP_NOFAIL isn't enough to get there: without
+	 * __GFP_NORETRY, the page allocator keeps retrying small allocations.
 	 */
+	if (gfp & __GFP_NOFAIL)
+		gfp |= __GFP_NORETRY;
 	gfp &= ~__GFP_NOFAIL;
 	gfp |= __GFP_NOMEMALLOC | __GFP_NOWARN;
 
@@ -5247,7 +5253,7 @@ static int __prefill_sheaf_pfmemalloc(struct kmem_cache *s,
 	if (gfp_pfmemalloc_allowed(gfp) || gfp & __GFP_NOFAIL) {
 		memalloc_allowed = true;
 		gfp_nomemalloc &= ~__GFP_NOFAIL;
-		gfp_nomemalloc |= __GFP_NOWARN;
+		gfp_nomemalloc |= __GFP_NORETRY | __GFP_NOWARN;
 	}
 
 	ret = refill_sheaf(s, sheaf, gfp_nomemalloc);

base-commit: 57b34986b6968a1c8b76361e83f4586dbe586b18

