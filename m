Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C26A9606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1PVFg0k
Received: by kanga.kvack.org (Postfix)
	id AF5656B05B1; Tue,  8 Dec 2026 09:03:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ACD116B05B2; Tue,  8 Dec 2026 09:03:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9BCD76B05B3; Tue,  8 Dec 2026 09:03:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3C1796B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:03:08 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D08D21C4774
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:03:07 +0000 (UTC)
X-FDA: 85520982414.10.8E9403A
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	by imf25.hostedemail.com (Postfix) with ESMTP id 14830A0024
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:03:05 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=s1PVFg0k;
	spf=pass (imf25.hostedemail.com: domain of zirajs7@gmail.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=zirajs7@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796738586;
	b=1jZU9unkfEcEufy+wsd2+C/RV27qAPCkk3uvEgUFmyvNaoruHEZmODVuBQNdvwWOpTj7sA
	w6P9x6jIeD979agq72sjeHzmmsUBU9hB3Yz300nCODE/qnlWXmM4cI4anI5UR24Uy2jzt2
	FJH68cqY3refS2xUacWk74SAidHujgg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796738586;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=NkAA8UQpID4J1711As0l5QgYJlaX+0Ut/8yFku18hEA=;
	b=mQldO8X6YTaMTbrybnP9tZ8F0Ggliu+PZla48h8XGHtPOhyTvSMJGpuQmwAXX3tiDZo1/G
	Vw4Jo1le3TeHssPinZXiaPYzUa8gB7b1+9DgMg2w0c2qUiEJZpvzbzVX7vkMu/OslRZQQ6
	DhAg9eRaYywDXZIdrMpi7MdvKOUXPFw=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=s1PVFg0k;
	spf=pass (imf25.hostedemail.com: domain of zirajs7@gmail.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=zirajs7@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f1d18fbb98so29690245ad.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 06:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796738585; x=1797343385; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NkAA8UQpID4J1711As0l5QgYJlaX+0Ut/8yFku18hEA=;
        b=s1PVFg0k3ublQ9zUAyg/0axolPojHJVVoo0Pd8E/dyLTvaLZjkftLLMoITlFg0m2Db
         LRteCeE/5Kk+kaOcJYYYhpyaHVI1zoeAfLPNXjg+UTr2IqDL/K5HAFsjoTzBjkv+Kkq2
         GWqBiPd/41wcOxvX3v2ek9f3glL5BlsKXHMbZ+8hXdre/t+SR0AuogthVYA5b66GOklq
         0wFYn0zo4VuNh103j8JbYQJ9HjH0VaqVNd/O5eq/ySxelYGmXYBc4dKSVfyf5JCgD+68
         d4An1r4mY6XWqy19GbjbrnurBe0B8pcAww9EAlyh0UtLnuRDIY2JAYKJdcqyyCN01QVy
         ICIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738585; x=1797343385;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NkAA8UQpID4J1711As0l5QgYJlaX+0Ut/8yFku18hEA=;
        b=vOITWe4SQTsTYzGWcPu5obajIO3yzuez2WcYSCDxWlqRYzsXEK07OzHI+GJg/ASiK7
         Ua2N1YiDfr2wg1wocTyVxoU5T1KTbgn/h5/Y2kbaepEIWaEv23ROdniSSvu4CZJhtEu+
         zscklsXdyLlx7JzZ9CRTHnlO6vZOy6QkZb3PmdV0MqyFrpfyiJzsceR2cxtS455ELO0x
         BrCCAOKFfm20/M+l5eyo5D786hXIdzBQ6CR/QMh8cy3NuvzzQvsjDMcPKMBPVfZhnwtV
         ekBIy0A39fy3RS6nrT+A4hXrTrDtoIa4glPU9IZUFoUho1QZYOVCGPa3doQHgDZg7rb4
         bhEg==
X-Forwarded-Encrypted: i=1; AL+hErEKLGQAVaDm9l8RULkrzzu8cOw4EzqlY0ip6LA6aAY+PVx/MRl8Q46LIldS85nQo9JfaLdDvd/NFA==@kvack.org
X-Gm-Message-State: AB4q+uEhazHvyZHZsXS8eh/ADCGjVvzKsu72GvPlKXZroa4lEFzSzdlb
	+etYrk6Cu8M8B7pyrnKtOUtDEmndiF/bD/S/xSjc3+LPkGxdWetHTwGa
X-Gm-Gg: AZFdTZcOoCP8xcPiytiWRLW4H+/HeZJ0EdViFY5mdqksVMruGGES1/Nu2r54BWvxczL
	zcNPSF10b1ut6EU6kEZyYMF8+PE9PzMtULLB3jz9eaM3tHOxO6JOklbbN4vKYazcni8vqCSDsGy
	Je/Ne4ZWqQkSg482YFhbNCsUhCa7i5EakDB3elBZo9lpckqTKcuG+SO4EPsKUnubFBOaNnFX5vq
	FRgyT5F9glbRSMXeutmgFIyNIMOOigZDSsqiDYc/25TIhNMo7eqY/vt4cklg6d1o+lMZA359mDL
	M4L1IhGfo8qCffTzJck81f1e4R29l7gYLPfKyPoWfWYLjXU1sjFgwEMXwFj6oIpuhwYDox+BV4Y
	NLLhi+8Ak8RhUQNX5bD/POI/6gNsTCouvPZeFR4wfAoy9rOTkO6b8YWMPqnNqdBm7eccj5w/cjR
	gxvkDOmP+7gF/y1QfYSbuERE/kg2umiN7UGtHOJVZwwY8/mU2z0Ml4gFU2cpq+KeI3AMa7WJtaz
	bvg+mL09o70tDtYSnB7fZcCAdTfJEBjV/Q3pzLoFPXBYSojj/amZWX8F/opI5nOTCCvQENNqOnC
	iRyrsPoaypmvcMkkIbvptxxSYQg=
X-Received: by 2002:a17:903:11c9:b0:2ed:1b02:f6f2 with SMTP id d9443c01a7336-2f1b9eab88fmr145493175ad.6.1796738584390;
        Tue, 08 Dec 2026 06:03:04 -0800 (PST)
Received: from srsys-zirajs ([147.46.174.210])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9e40sm67794025ad.23.2026.12.08.06.03.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:03:03 -0800 (PST)
From: Junseo Lim <zirajs7@gmail.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mm/slub: cap the number of sheaves in each barn
Date: Tue,  8 Dec 2026 23:02:54 +0900
Message-ID: <20261208140254.6380-1-zirajs7@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: cs5pistcn1rby1msj5d68a7udzf9h3yq
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 14830A0024
X-Rspamd-Server: rspam01
X-HE-Tag: 1796738585-219307
X-HE-Meta: U2FsdGVkX1+E44L4AULHUdsZKLZJiOEfsFcrbFl8/z2ASEfwrLaQ23rq9kLiJk23AzFH7VgZUKluhwb1dkL+zdabJ5CO6V5yTI8lS5btDMptrmfdLcJW3KWHUP1WBqjCEJxVoR64V2qwMl7aqBpoMovzEP8CJ3BywBiF+qs9OUcAk+POoKwK8RZqs4gZDsER804uXHWJmSZ0hNs543GabgeTvyzdrfsJOhQxtdB2s1/E8GO4Do65Q1TejPTBaudix8C2pxigLEvlmsqMPFntHjIEKqCvfxh3+a4ipmojn8R/3V3AJPbz4C9ecCyZo9Lnmebo/SHcdMFYdWDRebwfqoKqPGpITaNMi6j2IcM7H9CcHIY3zjNg39+ZxI/Y0b96HH6FpPeDk1/1mGa3vlXCwaddqt4T713mEykt6tB8SVzZW9odqnrifTREbyHFKLZoLpUNJuxiYe1BFTmLugNr5FKR2rMrIZ4nvUwB8AVcN+23PfIDZ7zRLlnkOQ86b3OrhO23SX/rmef/TBRJfP7UQdg6M5k4RrTbFtq4QnURGI9OKGXqI3bWr/y5/W0oJOTDlcUwAncP3D34zhADpEwE3wY3lLQKOHQi3YyxHjenhfCVnY+PvRcjGLbtHwncwoLWR6YQopfUgjQChZB36RTHGInqShyBKkIAB1K1m8mtm0E+pmyT8C1W/BuZaV6CdR7XijLUl7ToCFL1R58l7MaGx+yP52yvegHglqpKg0kw+/kuBTkTtOGStK3RHlx6XjabRrVrk7vv4kLyGrpiZ+K9omLc3taqY1Vd7o886AmRHQWIOVFefKmg+vtEzAuiBp/RO9tVWZ/l+7+/aDoNh8CCS2tnoPccSgrxjX1A2LoyN3hYJ/ddCWfUY2AKPq2n2ukiS3PR5XXUHL2ZhdtffMhD4qhIdXBW+tzFLD6Vt13YaN7kFmzP6awnVP3Mftl/R/Wss4MD5NG3qWsWirz4TPf
 4fYKYPnZ
 B+RLf+wBYk7zA4c/M7YrjXWy8aeQoqb3WCCbTCbZ7KF1rXzLCfolXOdoty1X/MRizVqDuwyxYo+nWVK7c0DDo7mHTP5dmhrqR2v/bGsC4LYPQ1u3TjEUR+8ruabdXzb1g9R9c2Q9Rb+Q7V1TbIxxGAJOM7D07sa0bgzkhduJoCTHhHpdK0iRhaP7HgrLYFxsuu9joQKjad2XQCAYdFJRQD0+jj58Yl1lvwhclaTQ5yo6UktWeEv0NG/PVroBpdeuKLx295c0LO6rQVnDlFwnO9vPWrhSapd5s1tkq5lme4LA4rd7EzLONaSQ8oBwkqBLNlJoY6eT/pan2D3UVsV6htFHOU7W2LO5TY4shu6Z2ZKwNArbfd9LX9j4pLNbqi6mB4wc39AT/xYpzB4M+23+/t3ofc3XK9AwykeQc6Kj0yoNnZb+eGVZgFTHG6Ao4CB7i8+YyObK1LLJj74NZqR5ROTUA6Rr7Xy9ZuamPH3h8W7uCBLpZ4nmAVY/amJx4rEkid1ccO65GYF/Q2LPi8iTAKbCGRFN7ykqVfST1OaaVNw6JEySVLinmjVuXvpJmAZDbQ9Ka9Nr911iAaDyrI4ateujM06q2M8HSoYjQlbKM6tXwuJt7fQMeli+Ih6O+QHya5TBd
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During __pcs_replace_empty_main(), the per-CPU sheaf lock is released
while an empty sheaf is refilled. Other tasks can enter the same path
and obtain or allocate more sheaves before the first task returns. The
recovery paths then put those sheaves into the barn without enforcing an
overall limit. Although this recovery path is uncommon, a userspace
workload can trigger it repeatedly, causing the barn to grow well beyond
its intended limits.

Limit each barn to 20 sheaves, counting its full, empty, and partial
sheaves. When the barn is full, a newly returned full sheaf replaces an
empty one if available; otherwise it is flushed and freed.

Fixes: 2d517aa09bbc ("slab: add opt-in caching layer of percpu sheaves")
Signed-off-by: Junseo Lim <zirajs7@gmail.com>
---
Tested in slab/for-next-fixes (0983f88e2d6d734dc35cd9ba4f4c3b4082555024)

Before the patch, an adversarial userspace workload caused the total
number of sheaves in the barn to reach 60-90. With the patch applied,
the number of sheaves remained below 20 under the same workload.

I ran hackbench -T -g 16 -l 30000 on x86_64 defconfig-based kernels with
CONFIG_SLUB_STATS=y. After one warm-up run, I measured 15 runs per
kernel:

                         mean (s)   stddev (s)
  unpatched                6.2067       0.0242
  patched (capped 20)      6.1962       0.0140

I did not observe a slowdown in this workload.

I chose a total limit of 20 rather than 10. With a limit of 10, full
sheaves can occupy every slot, leaving no room to retain empty sheaves.
In the 10-sheaf experiment, this coincided with substantial allocation
and free churn. For example, the counter deltas for the merged 704-byte
cache (:0000704) over the measured runs were:

                         sheaf_alloc   sheaf_free
  unpatched                         0            0
  cap=10                    1,431,768    1,431,768
  cap=20 (this patch)               2            0

 mm/slub.c | 96 +++++++++++++++++++++++++++++++++++++++----------------
 1 file changed, 68 insertions(+), 28 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index 45e077c7526c..20cd32d5981c 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -448,6 +448,7 @@ void stat_add(const struct kmem_cache *s, enum stat_item si, int v)
 
 #define MAX_FULL_SHEAVES	10
 #define MAX_EMPTY_SHEAVES	10
+#define MAX_BARN_SHEAVES	(MAX_FULL_SHEAVES + MAX_EMPTY_SHEAVES)
 
 struct node_barn {
 	spinlock_t lock;
@@ -3198,8 +3199,8 @@ static struct slab_sheaf *barn_get_empty_sheaf(struct node_barn *barn,
 
 /*
  * The following two functions are used mainly in cases where we have to undo an
- * intended action due to a race or cpu migration. Thus they do not check the
- * empty or full sheaf limits for simplicity.
+ * intended action due to a race or cpu migration. The put helpers limit
+ * the total number of sheaves in the barn.
  */
 
 static void barn_put_empty_sheaf(struct node_barn *barn, struct slab_sheaf *sheaf)
@@ -3208,22 +3209,53 @@ static void barn_put_empty_sheaf(struct node_barn *barn, struct slab_sheaf *shea
 
 	spin_lock_irqsave(&barn->lock, flags);
 
-	list_add(&sheaf->barn_list, &barn->sheaves_empty);
-	barn->nr_empty++;
+	if (barn->nr_empty + barn->nr_full +
+	    !!barn->sheaf_partial < MAX_BARN_SHEAVES) {
+		list_add(&sheaf->barn_list, &barn->sheaves_empty);
+		barn->nr_empty++;
+		spin_unlock_irqrestore(&barn->lock, flags);
+		return;
+	}
 
 	spin_unlock_irqrestore(&barn->lock, flags);
+	free_empty_sheaf(sheaf->cache, sheaf);
 }
 
-static void barn_put_full_sheaf(struct node_barn *barn, struct slab_sheaf *sheaf)
+static bool barn_put_full_sheaf(struct node_barn *barn, struct slab_sheaf *sheaf)
 {
+	struct slab_sheaf *evicted = NULL;
 	unsigned long flags;
+	bool stored = false;
 
 	spin_lock_irqsave(&barn->lock, flags);
 
+	if (barn->nr_empty + barn->nr_full +
+	    !!barn->sheaf_partial >= MAX_BARN_SHEAVES) {
+		if (!barn->nr_empty)
+			goto out_unlock;
+
+		evicted = list_first_entry(&barn->sheaves_empty,
+					   struct slab_sheaf, barn_list);
+		list_del(&evicted->barn_list);
+		barn->nr_empty--;
+	}
+
 	list_add(&sheaf->barn_list, &barn->sheaves_full);
 	barn->nr_full++;
+	stored = true;
 
+out_unlock:
 	spin_unlock_irqrestore(&barn->lock, flags);
+
+	if (evicted)
+		free_empty_sheaf(evicted->cache, evicted);
+
+	if (!stored) {
+		sheaf_flush_unused(sheaf->cache, sheaf);
+		free_empty_sheaf(sheaf->cache, sheaf);
+	}
+
+	return stored;
 }
 
 static struct slab_sheaf *barn_get_full_or_empty_sheaf(struct node_barn *barn)
@@ -4828,17 +4860,17 @@ __pcs_replace_empty_main(struct kmem_cache *s, struct slub_percpu_sheaves *pcs,
 
 	/*
 	 * If we put any empty or full sheaf to the barn below, it's due to
-	 * racing or being migrated to a different cpu. Breaching the barn's
-	 * sheaf limits should be thus rare enough so just ignore them to
-	 * simplify the recovery.
+	 * racing or being migrated to a different cpu. The put helpers
+	 * discard excess sheaves to keep the barn within its total limit.
 	 */
 
 	if (pcs->main->size == 0) {
+		empty = pcs->main;
+		pcs->main = full;
 		if (!pcs->spare)
-			pcs->spare = pcs->main;
+			pcs->spare = empty;
 		else
-			barn_put_empty_sheaf(barn, pcs->main);
-		pcs->main = full;
+			barn_put_empty_sheaf(barn, empty);
 		return pcs;
 	}
 
@@ -4854,8 +4886,10 @@ __pcs_replace_empty_main(struct kmem_cache *s, struct slub_percpu_sheaves *pcs,
 	}
 
 barn_put:
-	barn_put_full_sheaf(barn, full);
-	stat(s, BARN_PUT);
+	if (barn_put_full_sheaf(barn, full))
+		stat(s, BARN_PUT);
+	else
+		stat(s, BARN_PUT_FAIL);
 
 	return pcs;
 }
@@ -5344,8 +5378,10 @@ void kmem_cache_return_sheaf(struct kmem_cache *s, gfp_t gfp,
 		return;
 	}
 
-	barn_put_full_sheaf(barn, sheaf);
-	stat(s, BARN_PUT);
+	if (barn_put_full_sheaf(barn, sheaf))
+		stat(s, BARN_PUT);
+	else
+		stat(s, BARN_PUT_FAIL);
 }
 
 /*
@@ -5953,14 +5989,14 @@ static void __slab_free(struct kmem_cache *s, struct slab *slab,
  * the empty sheaf, we need to handle some unlikely but possible cases.
  *
  * If we put any sheaf to barn here, it's because we were interrupted or have
- * been migrated to a different cpu, which should be rare enough so just ignore
- * the barn's limits to simplify the handling.
+ * been migrated to a different cpu. The put helpers discard excess sheaves
+ * to keep the barn within its total limit.
  *
  * An alternative scenario that gets us here is when we fail
  * barn_replace_full_sheaf(), because there's no empty sheaf available in the
- * barn, so we had to allocate it by alloc_empty_sheaf(). But because we saw the
- * limit on full sheaves was not exceeded, we assume it didn't change and just
- * put the full sheaf there.
+ * barn, so we had to allocate it by alloc_empty_sheaf(). If the barn is full
+ * when we return the displaced full sheaf, barn_put_full_sheaf() either
+ * replaces an empty sheaf or flushes and frees the full sheaf.
  */
 static void __pcs_install_empty_sheaf(struct kmem_cache *s,
 		struct slub_percpu_sheaves *pcs, struct slab_sheaf *empty,
@@ -5995,9 +6031,11 @@ static void __pcs_install_empty_sheaf(struct kmem_cache *s,
 	 * We probably failed barn_replace_full_sheaf() due to no empty sheaf
 	 * available there, but we allocated one, so finish the job.
 	 */
-	barn_put_full_sheaf(barn, pcs->main);
-	stat(s, BARN_PUT);
-	pcs->main = empty;
+	swap(pcs->main, empty);
+	if (barn_put_full_sheaf(barn, empty))
+		stat(s, BARN_PUT);
+	else
+		stat(s, BARN_PUT_FAIL);
 }
 
 /*
@@ -6191,14 +6229,16 @@ static void rcu_free_sheaf(struct rcu_head *head)
 		goto empty;
 
 	/*
-	 * Checking nr_full/nr_empty outside lock avoids contention in case the
-	 * barn is at the respective limit. Due to the race we might go over the
-	 * limit but that should be rare and harmless.
+	 * Checking nr_full outside the lock avoids contention when the full
+	 * list is at its limit. The put helper enforces the total limit
+	 * under the lock.
 	 */
 
 	if (data_race(barn->nr_full) < MAX_FULL_SHEAVES) {
-		stat(s, BARN_PUT);
-		barn_put_full_sheaf(barn, sheaf);
+		if (barn_put_full_sheaf(barn, sheaf))
+			stat(s, BARN_PUT);
+		else
+			stat(s, BARN_PUT_FAIL);
 		return;
 	}
 
-- 
2.56.1


