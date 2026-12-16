Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 197D8606A320
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 22:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GEqE0IGG
Received: by kanga.kvack.org (Postfix)
	id A86366B05B9; Wed, 16 Dec 2026 17:48:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9EA766B05BA; Wed, 16 Dec 2026 17:48:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8B1896B05BB; Wed, 16 Dec 2026 17:48:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4197F6B05B9
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:48:46 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7D107A672A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:48:45 +0000 (UTC)
X-FDA: 85551337410.15.F8F18CD
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by imf24.hostedemail.com (Postfix) with ESMTP id 9EB8C180002
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:48:43 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=GEqE0IGG;
	spf=pass (imf24.hostedemail.com: domain of 3ShUjawgKCGERSDUDMRCFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--stevensd.bounces.google.com designates 209.85.160.71 as permitted sender) smtp.mailfrom=3ShUjawgKCGERSDUDMRCFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--stevensd.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797461323;
	b=VWpNjxhPb47Mz/mDwcvGic6CISgKxNZAnqqX4SHHIrYlJUIpupafcOw9TR9Qk8B1TRdSSb
	M85Ia1dIO2hz0ArALbmv5fTZtfZAcVoP0tobzKVOM403LzWS6WiWD0p3ThOjn8LXYwSFjd
	XiFzFbNlHACQHuBQjzi0NVPaCOBPsTI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797461323;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uUcuAM3KBkBjuZGzUG0W1sZtxJin/JNoaMZWzA6Ir3c=;
	b=vzTI/viMTFf25moGAeYKvo5CfzRk827unQr9PqWhWdrNfEsPHwVEk+77U8hn8gNJ6kCCF+
	zbqJPiIykPTgb1p52p1DCl8Xu3WAsFsOOxJopCM2bs2DB1Wt3E+yNQ0SiSwYJov7Nm/Bx9
	792CqAs3Pta6y++L251x0H1Tzlw4J6w=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=GEqE0IGG;
	spf=pass (imf24.hostedemail.com: domain of 3ShUjawgKCGERSDUDMRCFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--stevensd.bounces.google.com designates 209.85.160.71 as permitted sender) smtp.mailfrom=3ShUjawgKCGERSDUDMRCFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--stevensd.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4a72bcd6599so115854fac.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797461323; x=1798066123; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uUcuAM3KBkBjuZGzUG0W1sZtxJin/JNoaMZWzA6Ir3c=;
        b=GEqE0IGGhVRCb//v1BsgehhwJUidMayXU8WSRAH7URvt0QC6p/WigTD+8/+6oGHltj
         nM9ZLHmVRRUL5XcwqR+AVdvIyylrz+efy1dd514rw0ElLTCINa5TBl+r/585NorHKNKt
         DBBnXmPsaR2zSzn5eLajaNKCIJ9dhNmJMqbJJyfve+qLjfpkco9mj4A2P5f5c4gA22MG
         VWNGCEWxQF2fNfTsT24QnV18aGXcDopZrE/Esl6BjH85SR8xAIHg/sOE3P7jRFFFWqI+
         R4OSJ68XZuDTlUawAYVtO/tbR/qmHLiLQ1K2VuXms5BxXyUGtokK9vSVGTk2C8++iK3Q
         qLew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461323; x=1798066123;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uUcuAM3KBkBjuZGzUG0W1sZtxJin/JNoaMZWzA6Ir3c=;
        b=r/ezKKJ16qvfU1MHvDGXE+yuyfq5nmkn7njjISNu3Bi9g4J0MA2OHsjuuTOdLxx2sj
         spPD5QZljKUiGPpHNsoUDMVEZrcAdeFVY/6vpOFALlN9cDVGDDas39Sgggg3v4lG0dgK
         2HL6wPOUVqDnAUap/jKrjaQphyNq0iR57NlQKlNp5hrc0aFa+8zub9jfd6ZdOS57af4C
         UEsaGxyf3rbofvB2syBMYJK4xIuA+dqDK2g848dfj1Pat4LV61VH3XGOnhOwn2SAM34A
         p4gy2kD1XJtMuf9auTBmiyn2LZMoM3GzJC2A/Ckk2RDLQQHz5Qq6unsnBhH1/WuqgR+B
         wubw==
X-Forwarded-Encrypted: i=1; AL+hErErsGKjmdDewHFxwl9TPKzGciYjxJfawlz6LWQIkwWMu9a2pV27KMXFZ7qG8geVGBy55GwRQyJ0Sg==@kvack.org
X-Gm-Message-State: AB4q+uEUBkSOnh4tVAiFp1tfN0riasFU9G7kfz1oJ4uoo22S4+MWgf2R
	QSTNDfPvfKTliNSnQLoThgtMWZxG/EI6+xSBRkAzawlkvl2/mJcFMfUu3QMpZfHfvlXyZpX7v/K
	GRlmLg1vynSlu6w==
X-Received: from oaccg6-n2.prod.google.com ([2002:a05:687c:2286:20b0:4a6:98a5:8dea])
 (user=stevensd job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6870:3d8c:b0:48f:e0e5:a1f8 with SMTP id 586e51a60fabf-509284e4e95mr3577232fac.44.1797461322222;
 Wed, 16 Dec 2026 14:48:42 -0800 (PST)
Date: Wed, 16 Dec 2026 14:46:56 -0800
In-Reply-To: <20261216-fix-kswapd-v2-0-0e72f8810727@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216-fix-kswapd-v2-0-0e72f8810727@google.com>
X-Developer-Key: i=stevensd@google.com; a=ed25519; pk=a6x5WAonWPYzUFEOtRWCtq5iW7ebZCyVY1OVYcdJ9K8=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797461310; l=3207;
 i=stevensd@google.com; s=20261208; h=from:subject:message-id;
 bh=sz3R5crlsjibq5slPih1Rp7V5tOKOpytRqULG0ecvco=; b=t93HrwmwkEDWUO80qC6ndsarnLd+fbC9RPXDEvU+/hYq2DnccI4CaVMOP01z+wvV6y1pAAPGv
 wAW7y2QTxynBuS2Cbe8s8hUXQGoPxIW8x60ndQKlL7KE9AY/I7vcK2S
X-Mailer: b4 0.15.2
Message-ID: <20261216-fix-kswapd-v2-2-0e72f8810727@google.com>
Subject: [PATCH v2 2/4] mm/vmscan: make kswapd_try_clear_hopeless static
From: David Stevens <stevensd@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Michal Hocko <mhocko@kernel.org>, Harry Yoo <harry@kernel.org>, Gregory Price <gourry@gourry.net>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, David Stevens <stevensd@google.com>
Content-Type: text/plain; charset="utf-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 9EB8C180002
X-Rspam-User:
X-Stat-Signature: hhd957mqbss4pxgz4fxk4x3eum7mbmro
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797461323-935321
X-HE-Meta: U2FsdGVkX1+5xC13rT2vKdHym8klTTRq3jJe2VJ4VhP2rWBr8UT3GYc4NaVpQ23oFFQJCXDJ+8DNMs2e0AOAmsyoNW5cfvLGVrYQ+2ml+aYB01pGpgOAAOFPhP9DpX9m285oc/H2/7nLbj7uECQ7sPCgpMMXQ2UpMi9C8v0TemSIFXo7Csvtq45836LU0nTpjvIZ71wEy67Rf2Sg6uG/cXOGMjET39yD5AP3IPuudYlxlUkF0l11slihqqEK571Q0llkwexF+PJRNOS/vzFwb2Zff8DkxP1r5Xo3YqYRTFks6GNCM2Vrk+HScO6ujXIeRJLQcLBTeJxBuyM1i0yuOJ6IsjB31trGRzEUzAF4CD6UypIcZmXRwCqfB5tMFgI4A+KFtRuIWurN71JXy72BVip/Y3DiwoZ115JBUS1LYBZb4IOLjEB5GVFUAPtKlvzXKiqku0ufR8j/VrcCj5s9q+DTjCsKYbq+BRiDGtxdUua/DCm2GEGwW3100ryMxS3OqzhYrQtNGv8WED5QLd7klYf0BAeW7Tgey/GV+AEI9kT2iFRHHoet2ynpm76k5Yd5GsgpkngD025Zy9jcvWe8iXxG/AOr0nVEwBvKXqn/kx7L80OqZTMUvSGbTbWVuyvG9Hb7xZaS4rgQnYbZI8Lomi5zOaSic9KbGSXmhe1PnxF24jiNBfWm6ZsxQHEzIfwxfmZxrrOzfZzhbS8NpCyBv1X20sgtUGnmFOFXQ0UwgaSgZkHLcoGUoLxvsNX01EMYsz9KxgDVdP2r3fnhUIx1V7A/nHf3e4zm4lHV+P4eukVwMhUggNwaP/mzMFZ+axCqgJ6IR5eaiAr52ot2Acf6qI7yYpvetqdTBQTOYw19585qAoYhjmQeKxeAyGqfvNqCj6JecjPJI/+/OSMrwhy2eUN0RgskTCeRJZm2r1AwCquEmxiaLxOo2FOZkKB8sU3yOu5zmmMUDDpRwBved0V
 JIpp5ofX
 PeYKTpXrDW9phh13L+ktOwXguiuunK/97V2XGASx44gYI3L2uXbuJE1ZGZu8+qbzqNM8K6AVJCSRsz9NH4xl9Oa3O+NzWMUV53OuLFQ3t3MZaxSbIqj92TensbN6rLNbO6/wVzD0NdosE49vCrg+r8R5cEKCRRrsE1Wqv/EKwHsBHleCjb4yXsBXhkjIp4svu6FpnVXil3t0CN2q5cTRBn1KEz94LPquPiA/vMNNfE+IEDo9Q6NXdiy+UB5avOiwp5Br41+fES+HTs6+ERx9It+gvsdOHYbw4qRpJNg4yZNXwsZgipHyCO5AM/Xv9kq+ZNmkXzG0iPRVXMJvSKrnp0hlwbw5pp0dMiPov7AHt/q4psgmCeyt/QvuoV4zbcDXN6Ckvsgx3nkXsYAm446mWn+FJ6FvPdDjEO8HHStYmkwyxGrAS+LVQEv46o8PFcOkSlTXX1NW8XUrt7UViw2qP3YYW6dCEcYgzMqCcJlQIzAyXYO+BYKssHhb5WVCtXor6wra9dVi7nRvuBKWb9R33L07XfUwKpcdPq267g3uUVIG8GLihNMR31/VhIRJv2TEWNsbAEskzsoIU8nntsHfXMalWeOiKez/yI1lt8D4Jj7W20SlmQfI9CVeZl6jZmLfN3LNKxT4rj67JQyylXeCrARMMhSuk2oyp7K9CebpDmjPXU+V6FmowMReBNwjrVIxwChF09RamYlX+CHCWP/L0gjvM/Ox2XDsu3AfYL9Z8LLpy04Mx/Ixub8tB6KtZ7cdKjaMXC0dbP6RkNjSHkZRQe0CJSolHeUxFi1wEWFOzI60HODzSGzma77gkhN0WlVxrjk6NagKm2600mM9dYf7hmuGsNcen/rlggSMa
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kswapd_try_clear_hopeless() is only used inside vmscan.c (other
callers use kswapd_clear_hopeless() instead). Make
kswapd_try_clear_hopeless() a static function internal to vmscan.c. This
allows its order and highest_zoneidx arguments to be replaced with a
single scan_control argument.

Fixes: dc9fe9b7056a ("mm/vmscan: mitigate spurious kswapd_failures reset from direct reclaim")
Cc: <stable@vger.kernel.org>
Signed-off-by: David Stevens <stevensd@google.com>
---
 include/linux/mmzone.h |  2 --
 mm/vmscan.c            | 13 ++++++++-----
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index d65c75f46562..c53a0102d20e 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -1702,8 +1702,6 @@ enum kswapd_clear_hopeless_reason {
 
 void wakeup_kswapd(struct zone *zone, gfp_t gfp_mask, int order,
 		   enum zone_type highest_zoneidx);
-void kswapd_try_clear_hopeless(struct pglist_data *pgdat,
-			       unsigned int order, int highest_zoneidx);
 void kswapd_clear_hopeless(pg_data_t *pgdat, enum kswapd_clear_hopeless_reason reason);
 bool kswapd_test_hopeless(pg_data_t *pgdat);
 
diff --git a/mm/vmscan.c b/mm/vmscan.c
index bdd34e96cf6e..b3c2c9203793 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -394,6 +394,9 @@ void drop_slab(void)
 	} while ((freed >> shift++) > 1);
 }
 
+static void kswapd_try_clear_hopeless(struct pglist_data *pgdat,
+				      struct scan_control *sc);
+
 #define CHECK_RECLAIMER_OFFSET(type)					\
 	do {								\
 		BUILD_BUG_ON(PGSTEAL_##type - PGSTEAL_KSWAPD !=		\
@@ -5824,7 +5827,7 @@ static void lru_gen_shrink_node(struct pglist_data *pgdat, struct scan_control *
 			   sc->nr_scanned - scanned, sc->nr_reclaimed - reclaimed);
 done:
 	if (sc->nr_reclaimed > reclaimed)
-		kswapd_try_clear_hopeless(pgdat, sc->order, sc->reclaim_idx);
+		kswapd_try_clear_hopeless(pgdat, sc);
 }
 
 /******************************************************************************
@@ -6924,7 +6927,7 @@ static void shrink_node(pg_data_t *pgdat, struct scan_control *sc)
 	 * successful direct reclaim run will revive a dormant kswapd.
 	 */
 	if (reclaimable)
-		kswapd_try_clear_hopeless(pgdat, sc->order, sc->reclaim_idx);
+		kswapd_try_clear_hopeless(pgdat, sc);
 	else if (sc->cache_trim_mode)
 		sc->cache_trim_mode_failed = 1;
 }
@@ -8146,13 +8149,13 @@ void kswapd_clear_hopeless(pg_data_t *pgdat, enum kswapd_clear_hopeless_reason r
  * throttling) can keep resetting kswapd_failures even when the node
  * cannot be balanced, causing kswapd to run endlessly.
  */
-void kswapd_try_clear_hopeless(struct pglist_data *pgdat,
-			       unsigned int order, int highest_zoneidx)
+static void kswapd_try_clear_hopeless(struct pglist_data *pgdat,
+				      struct scan_control *sc)
 {
 	if (likely(!atomic_read(&pgdat->kswapd_failures)))
 		return;
 
-	if (pgdat_balanced(pgdat, order, highest_zoneidx))
+	if (pgdat_balanced(pgdat, sc->order, sc->reclaim_idx))
 		kswapd_clear_hopeless(pgdat, current_is_kswapd() ?
 			KSWAPD_CLEAR_HOPELESS_KSWAPD : KSWAPD_CLEAR_HOPELESS_DIRECT);
 }

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


