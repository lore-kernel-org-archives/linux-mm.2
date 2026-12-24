Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96A31606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 08:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iC/FOttC
Received: by kanga.kvack.org (Postfix)
	id 64E056B00EF; Thu, 24 Dec 2026 03:20:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5FE5E6B05B0; Thu, 24 Dec 2026 03:20:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 516BF6B05B2; Thu, 24 Dec 2026 03:20:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CBC8A6B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 03:20:52 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2A52F40A59
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:20:52 +0000 (UTC)
X-FDA: 85578180744.10.8AD3465
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	by imf25.hostedemail.com (Postfix) with ESMTP id 1EFA2A0004
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:20:48 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b="iC/FOttC";
	spf=pass (imf25.hostedemail.com: domain of evers_chen@163.com designates 220.197.31.2 as permitted sender) smtp.mailfrom=evers_chen@163.com;
	dmarc=pass (policy=none) header.from=163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798100450;
	b=pSUmIcGFXf/9SCwDgs5O2BhYkriKdmYvHA23aIZiSaF4LhyiZt5gB5/++gj+CmMPxGWKeV
	9KTKpkp3BHoeqAxMF2zPT7aKwanL5MLPDXHWcD5spKx56eRgPI8PJ/qIiKC54CzHERqGeF
	hUc36zsZS5yXA41lEuudeGyuvS8a+OU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798100450;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=kms0dAu9cEi69meVReOrnJy+stKcduCHl26hQZHL1XA=;
	b=KsLAFZJgFj+iH1z4qHaBG36i/uIDw+mD8afkdgoStLOQBQ97ktY9m5tM9XEQHw5/NKVBgy
	so+nZDaq7W8/QRMqY8aL4taL2gaKJBnAoCnui7H3gUt0k9Nv8grjMqopiT1M9uEHRJGGcw
	qVNwvR52fYNAZS9nX4gevBw81zD+4Oc=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b="iC/FOttC";
	spf=pass (imf25.hostedemail.com: domain of evers_chen@163.com designates 220.197.31.2 as permitted sender) smtp.mailfrom=evers_chen@163.com;
	dmarc=pass (policy=none) header.from=163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=km
	s0dAu9cEi69meVReOrnJy+stKcduCHl26hQZHL1XA=; b=iC/FOttCLy+/Melm8M
	sRvTTZHxgOtlvnTSUofcoaCqm/YoUuGq/3smNIFPf8ArPPcrDWxkyz+3tGFT7lwS
	jTgA/jWb0Cw/1cL13RAnvv3PtR7XLOZ/sNw2K7RsN9O6KrLGAg0cFOerCCfFujNQ
	zXb3HODth0wAB3IShm95ns35A=
Received: from 5219-2604 (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3P5u61SxrR6_MNg--.33789S2;
	Thu, 24 Dec 2026 16:20:20 +0800 (CST)
From: Xionggui Chen <evers_chen@163.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>
Cc: Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	evers_chen@163.com,
	Xionggui Chen <chenxionggui@lanxincomputing.com>
Subject: [PATCH] mm/slub: Clear stale sheaf pointers to avoid kmemleak false negatives
Date: Thu, 24 Dec 2026 16:20:07 +0800
Message-ID: <20261224082007.8829-1-evers_chen@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgD3P5u61SxrR6_MNg--.33789S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXw13Gr1UJFW5tFyrAw4DXFb_yoWrCF43pr
	WIgw15trWrZF47Kw4rAa4kCF4fKr929r18uFyagr18ZryY9r1v9F1rtF98ZF98Jr93A3Zx
	trsYqFW3WFyDAr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEZjjJUUUUU=
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC7ASMlmss1cR04wAA3z
X-Rspam-User:
X-Rspamd-Queue-Id: 1EFA2A0004
X-Rspamd-Server: rspam03
X-Stat-Signature: ecc3jokkb7mkwycyxbk7tu3c9dg656gn
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798100448-513065
X-HE-Meta: U2FsdGVkX1/n+veIOCwCHQkdbtkkgrjnX0KCyJBmwdumiUbz1EvhOxOJiWj71ftqQvuOp4xK9N4/aIMs7g6aK/JyHnqX+etbohZ4fdHKafx9OE+m68jz/9TXAOmrftmDry8yGO5nfKpyBuaNbj4fM/LW1NWy/Sh4hHoSHyqn99oHWW07pxATEwOKiXTkR/YSJ8qPcPuqXtSgKKTCaLJTsBRHzhAnBjgEuBcy9dCVqb0PwAG7ECHLztGKpnYuoet0hW9szvFhUzlaagapTeOUNxV0xaOcZY3sBHWVo5t8tKNgss3eoD4nvg1rPnlYALWVTYoS6ehR9AbHJumDe+fsfrRGsYlOr7/XQnqBM1w6Jlbt1Ftl1kcirLRIUXBFuxPv4iXa6ctYUNzpPHlDrAFy5rGqzIqQ9kuhKf2jf/Uxo1FMLfjQWrl9cX6+/c5eVgiSm+qOyNA2fSONzl5O4waPIrmdkyaAbot3+mtee6WyOArg7BnKJBdEjKErcBn6ogx0cCOW1VkCz2970oOX7eSu8CEEN4dRX3veAHUPipH9aaZtCyHQOKG47kIDxVeZqnjHZoX0rka/9M6ugqdNFMJityLZzPNnOGdcU9rgIzl6zEwkUZ1tgAutzXuLNZNazYZyAFf6/Yvf827IRyiD+MARmTef8ZPrMgiRPwGgSo8+wj7mWC8OsARBnNbIb7FcQBnU2cNlsC6XRnoYHlZ9E4f6jXp0F02ASOQMn3TCf2G4++UixlCc3jMMiNvZdiEahBY7eRCLyOxQl8Vw7DPzPGSSGUs2BaM+SjCRUvX/8/C82uKvSQJ3TxhXEKP4esnoIZJIU7TBrPu127lZ3fhijxcxu+BLy3qYh9UTZIeE6hCokB0CceInkSjWbDfA6gkKQcqcLZcClh5VoQvppr6F4GRtQuBpDNeCay0qIbR0lw+tELU7KelCQ3Dei1t0zypDsl5CHZg8+EUlZXQ9FZqI9wA
 HPyYOWED
 0O+8xkItBTtwC8xe+OCznxGbPTqMOKW1ks61Xt/nxW4k4o/BfbaVi3eLaQmvLsr1N7E+C1vVG533xDgdtfstFNNoMlrqtTACDr4wGH1PFCrhS9026qQ6TH3THhwu6hBx+0vSTbdfwN0C261X+GynS2pRkYjKd5l9kSr+8t7UTUNbJtrk3viKG14yQ84wlHbcBHFO0kUfqojAZTdfSrvYuyq3gWauHZ5MFn9bilkE1j0Gd5lZBsEpnNguk6/sCvCUI2dy4dtqOA1IJA4bRJ7ve6F+s15jvWFwAK9Cp0VKlDoO9BqOzHU6iOwMpttf3HPDBj+4wL23IwWyPAM3z+P/cztLV3kTVCumuX4ucN00Ws3N/CrEjF9DqsCmqnK0cnWV+mm+ZYDl+UYMOTA+nSyU3NpbwZ7oIK3c7UI1u2ULIVSZTjgktOdS5Nn4vq3l6eYh/W+iZN5lVyaDIsjbB/7PwxkjU9UoXseKaBcxkmqxonBzcmLAxdKUpBcG+74iGTwupILnytTLspwlSqqk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xionggui Chen <chenxionggui@lanxincomputing.com>

SLUB sheaves store cached object pointers in an array allocated
according to the sheaf capacity. When objects are removed from a
sheaf, its size is reduced without clearing the unused entries.

Kmemleak scans the allocated memory rather than the logical size
of the sheaf. Stale pointers in unused entries can therefore
keep otherwise unreachable objects marked as reachable, causing
false negatives.

Clear unused entries when objects are allocated, flushed or
transferred between sheaves. Also clear stale entries left by
RCU sheaf preparation and failed bulk allocations.

Use kmemleak_erase() for individual pointers and condition bulk
clearing on CONFIG_DEBUG_KMEMLEAK so that kernels built without
kmemleak support incur no additional pointer clearing overhead.

On a 32-CPU RISC-V system running Linux 7.4-rc1 with sheaves
enabled and SLUB sanity checks disabled, all 50 SLAB objects
from the kmemleak test module were reported after module unload.
The 42 objects retained by the module were not reported before
unload and were all reported after their references were removed.

Fixes: 2d517aa09bbc ("slab: add opt-in caching layer of percpu sheaves")
Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
---
 mm/slub.c | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index 45e077c7526c..89bbda1126d6 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -2962,6 +2962,9 @@ static unsigned int __sheaf_flush_main_batch(struct kmem_cache *s)
 
 	sheaf->size -= batch;
 	memcpy(objects, sheaf->objects + sheaf->size, batch * sizeof(void *));
+	if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK))
+		memset(sheaf->objects + sheaf->size, 0,
+		       batch * sizeof(void *));
 
 	remaining = sheaf->size;
 
@@ -3021,6 +3024,9 @@ static void sheaf_flush_unused(struct kmem_cache *s, struct slab_sheaf *sheaf)
 
 	__kmem_cache_free_bulk(s, sheaf->size, &sheaf->objects[0]);
 
+	if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK))
+		memset(sheaf->objects, 0, sheaf->size * sizeof(void *));
+
 	sheaf->size = 0;
 }
 
@@ -3040,6 +3046,7 @@ static bool __rcu_free_sheaf_prepare(struct kmem_cache *s,
 
 		if (unlikely(!slab_free_hook(s, p[i], init, true))) {
 			p[i] = p[--sheaf->size];
+			kmemleak_erase(&p[sheaf->size]);
 			continue;
 		}
 
@@ -4905,6 +4912,7 @@ void *alloc_from_pcs(struct kmem_cache *s, gfp_t gfp, unsigned int alloc_flags,
 	}
 
 	pcs->main->size--;
+	kmemleak_erase(&pcs->main->objects[pcs->main->size]);
 
 	local_unlock(&s->cpu_sheaves->lock);
 
@@ -4976,6 +4984,9 @@ unsigned int alloc_from_pcs_bulk(struct kmem_cache *s, size_t size, void **p)
 
 	main->size -= batch;
 	memcpy(p, main->objects + main->size, batch * sizeof(void *));
+	if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK))
+		memset(main->objects + main->size, 0,
+		       batch * sizeof(void *));
 
 	local_unlock(&s->cpu_sheaves->lock);
 
@@ -5158,6 +5169,9 @@ static bool refill_sheaf_from_barn(struct kmem_cache *s,
 		memcpy(&sheaf->objects[sheaf->size], &src->objects[src->size],
 		       to_move * sizeof(void *));
 		sheaf->size += to_move;
+		if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK))
+			memset(&src->objects[src->size], 0,
+			       to_move * sizeof(void *));
 
 		if (src->size) {
 			barn->sheaf_partial = src;
@@ -5382,8 +5396,13 @@ int kmem_cache_refill_sheaf(struct kmem_cache *s, gfp_t gfp,
 			return __prefill_sheaf_pfmemalloc(s, sheaf, gfp);
 
 		if (!__kmem_cache_alloc_bulk(s, gfp, sheaf->capacity - sheaf->size,
-					     &sheaf->objects[sheaf->size]))
+					     &sheaf->objects[sheaf->size])) {
+			if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK))
+				memset(&sheaf->objects[sheaf->size], 0,
+				       (sheaf->capacity - sheaf->size) *
+				       sizeof(void *));
 			return -ENOMEM;
+		}
 		sheaf->size = sheaf->capacity;
 
 		return 0;
@@ -5430,8 +5449,10 @@ kmem_cache_alloc_from_sheaf_noprof(struct kmem_cache *s, gfp_t gfp,
 
 	ret = kfence_alloc(s, s->object_size, gfp);
 
-	if (likely(!ret))
+	if (likely(!ret)) {
 		ret = sheaf->objects[--sheaf->size];
+		kmemleak_erase(&sheaf->objects[sheaf->size]);
+	}
 
 	/* add __GFP_NOFAIL to force successful memcg charging */
 	slab_post_alloc_hook(s, gfp | __GFP_NOFAIL, 1, &ret, &ac);
-- 
2.53.0


