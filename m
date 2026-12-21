Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A962606A332
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 11:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yPCot4Yj
Received: by kanga.kvack.org (Postfix)
	id A23436B05B4; Mon, 21 Dec 2026 06:29:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D3A96B05B5; Mon, 21 Dec 2026 06:29:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C21F6B05B6; Mon, 21 Dec 2026 06:29:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 637526B05B4
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:29:00 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id AAB421613B7
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:28:59 +0000 (UTC)
X-FDA: 85567768398.16.C7F1F79
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	by imf01.hostedemail.com (Postfix) with ESMTP id EC11640008
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:28:57 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yPCot4Yj;
	spf=pass (imf01.hostedemail.com: domain of zirajs7@gmail.com designates 209.85.215.173 as permitted sender) smtp.mailfrom=zirajs7@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797852538;
	b=zeGtqZkQexlTbP2+RRxUANpubrc3Pldpip/8H7bHBFaAX4g9GFOS96mPT3CmNJFlFfyzLE
	zt/gsSd2zQqQGR7xCQsqNb+/2igPr/VTDhMesOkooeuzosQdBk8XW13t75nlzGdWj0Vvxf
	r+5SYE8ezF2N6CPSw2wpzYO851Ygh98=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797852538;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=5VSFpZoGmumsJxgmVnPsoT1c1hP9yr9f9BuqJTtYjgU=;
	b=jtXaUtmt718Y64E7wiA+8SPXBGr4C5VWQiKHkiqnlNXnG+SLcLGVk/u/LL1JjNUqvobt1+
	bQyfTExUE6MjjCIxSk3bIGo+sqCwq0t6i98sAX2wuCFs4Fr8PEQAwTcJ/Y4HRldm+ajvs5
	/o7mowTR4miaFRMKOPrmnFWDK4/r8OM=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yPCot4Yj;
	spf=pass (imf01.hostedemail.com: domain of zirajs7@gmail.com designates 209.85.215.173 as permitted sender) smtp.mailfrom=zirajs7@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so1600779a12.1
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 03:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797852537; x=1798457337; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5VSFpZoGmumsJxgmVnPsoT1c1hP9yr9f9BuqJTtYjgU=;
        b=yPCot4YjybYZ2Z+YW3qrlgSMhI8DPIQwWO7/mnHQdp2nN5rG8+866VSC9XDx2S0X8V
         NK9tzfbxW9rVYjura5+68B4KI3f1+aZKpPRm4PocluAnEV04iqDJ8GvgXR0S1Vf//tDM
         7WXLTcaWNswaTQ5nPYfzNoniLR+ZsuWdsNY78mitzTKHEkprydlUutG1mlr/v/bSiHL+
         VotmNUMUhIS5DxuSUOPvrlIR9HXBZ3c1CLlRJMH7T/IL195cOVbCyiUSBiM2ya0y1Lki
         1Ux+0SrgMGLD9b6lNUGoFVo4P4p7aBhtahdy2U1Q9RxIJC8T9+76XDDZwmmTXwARoirM
         fF7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852537; x=1798457337;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5VSFpZoGmumsJxgmVnPsoT1c1hP9yr9f9BuqJTtYjgU=;
        b=Q+fosCZn9hxm0IxDLYV2aAiU5ILfVw2V6lnw7U8vH2qplj+a7HthAbmivnJKe2/V/7
         EvhZO7ShicqbWE6PKXWAELp7HipHLWiriP/F9ijkmYUl8OCmeVKGUJwGi/Zwp7uoQjc1
         zBJBZwrYQ9o13KZdH9rfJz4KoP58lLW6ifIuMP3smYImUC6Ik7alS25ODuaCiQzCYTEX
         pD5FridXOt8HOd1kAEaHMSJ1SYLCovK3chrm8ij8dsJmMIXV1+Sh6XLH0f74zbJKBJ6L
         c9oJBlS81n5U80hLl42s8j1cyNFowKszN4uwTWfhr3fVda5BN/UJ11GJMOSCQdh3qL8b
         aU0g==
X-Forwarded-Encrypted: i=1; AL+hErEsL0cYrHZYMHp5t7nnjiPgcWGlVY1c7rF33+I+avTT9gwNf1+QT74FwRr37/4O95IkUThfo4ayyw==@kvack.org
X-Gm-Message-State: AB4q+uGt2+AiPi2PA7rxIGGTA1kzb+OMUCQxjod40x79oWZJpRW3EUlG
	Iso7lff3Tgb3ZsQAMb+I33YH9B5GAjAALCuwTaxXpimbpYyQH9Z3rP0h
X-Gm-Gg: AZFdTZfLcm0LawOyEigWyTJxdqpTgQ/gG2maBPwqLUHOJ2C5SRm9QzoAQxPgFN/RvTp
	9litxe/xTwQDwbeeVhmYZf2pf3qSFWfH+Og3gjvNmhevtTItpjrWHU0GGLNh1e1YByD4go3E94T
	PfrF2WzklmfyNp4Nzz76NsT6jV+1UtD8Xg5PPhzJG9WC8IZrNFwkp4Bh7jAD+nIrvgYTtkKttXb
	1Tp64RRgUQslAHUn/QuESvDP7KbF5IsOuRu3K/0uC5QJYBOBKeaSbuyZG76necV5NltPXxL2ayg
	xG1Zgg1syZIj/egAHi3r3umqOlW965CcsoYA7hl3/WUH87KLDgQEpU8Cc8QmWSx9w9/2iv7Ycg+
	OgE6EhQWHpKPbih5t14jAJ2nr2wmC0AxS324V6xGdG7QT4uWSBvCvdUSgR8bQoO3wmoeo4xw67S
	MIfwtgXLD2uQMv4sa7xtDJagip/Djf03Qy7R906WBj0sXPLg5gql3qa6CZaNz/L0T4CVJfHgJlI
	fCC63b+9oTaEKb3+fSRYj/hTaKdt6jwuGWQs4ZEfcd4pIDB3+nEDqCL/dac0K+wVnz0LCqC3I7g
	pvIKzGyceoTWkNTxHAf4bt2k3HCqM/KYbCU/Tf28YWyV0eIL2pZdXnbq4GvUdpas4tskV2ads6X
	xxiY2eg==
X-Received: by 2002:a05:6a20:244c:b0:42f:d44d:dd21 with SMTP id adf61e73a8af0-42fd44ddf9dmr1063049637.28.1797852536400;
        Mon, 21 Dec 2026 03:28:56 -0800 (PST)
Received: from localhost.localdomain ([147.46.174.210])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d08f7c0sm5597348a12.1.2026.12.21.03.28.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:28:55 -0800 (PST)
From: Junseo Lim <zirajs7@gmail.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] mm/slub: cap the number of sheaves in each barn
Date: Mon, 21 Dec 2026 20:28:46 +0900
Message-ID: <20261221112846.17064-1-zirajs7@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: EC11640008
X-Rspamd-Server: rspam03
X-Stat-Signature: k41dsfinuocmziok4rfj8d4x1yzhfiwn
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797852537-742243
X-HE-Meta: U2FsdGVkX19Uq3PUTlfw5InGziUEtdnWooAqIr8tGCNigHzkor+mDFLK36zUeZFbJt82TWJALyWZA0UcIgahP9KlW7rz1u71A9XbXSiWWlpCh88HxPmMcVUwleXhm/tlFPk4BhRuINGi+iJq483A9MssRc4lhTnao81pGoGBKZX27zHMLeVrCgKHs8r6Al39RD5HkH/uJg5HBKfECmnRvcr1MI6WQI3j8BNC/27Z7s1jF9G43CrrS2I997oYw/CF8H2BoBuu2Yd5EP8fn004p2dYOJ+dCs7BaVUSyqIZ5+YWst2g3IEDSGefKY1RmImUXErS/M72voMijm9paELCAtu7JryVr1itg+tVTF0ugRsHHx6CtNwpaR8ELUB19kqz6YgXbA1Fip3xfK07HzZrsdEaiVmIv8NAJTKP1Bwpl7CAPz/lmNJbbXyNd4sOzeJQASFP09AXPYBLJmrWvO4qOmpWGvsJ6XeTvt5daV9/1MwPIRL3VEb5setOyu07fPTY7NyL9DVjjDgFuc94rzopKq+HbFgFA2FV+W6FeqZpjwCxTNXmBgGkDEvxrVVCHZrtZmqMqm8ZehxEbRhfk6a/JwhJseNTv9FU3iElbm47klzj3qnwX8w/7cfKsGBKFfHNlk9fInXtPKc6hxhCjZ4a29jFuKXBuic2AMhBl8xKYRiZXbD7q9EpwLa01rW09Gdz8zHBhDkqGG+T2cHlIqCbEvXeKdgepjdaoUIfhPWTCkD8dxBkMChfksMfGzexaKIwU6Hi822GK/l2qBjhGMSs/ZIyo5DYBuSZsG0NHuyH7aum3NgNfkWVo9hlXJgSXOtvl+UbK1bNJehdN93utYDuqkc/FjEPquP+j05ErNxY9zaUYiInEhfij3irH6/O9Yr+Y49VTxMbmrJnnoyLfpZlye/zIp4MWQrnNVXXpdYI8WgXhq8zpL37//nCpdSvoWBv3b4K1uslZmB+26Uo6to
 ctel7s1J
 QEPmucWAgwc/gWL53W7U0nf+Bm11NtJ4rjACPez8aR5CcmDuK3Aqm+83PiwrS12j178nVttMSmj10xiLHFPBQ/z5qt88eH5NpA3oWvnxi4vaR9NLeuSHDb7Xhl3VNwvqjQWd49nUQCV1Ac+STdNOr8iMpY6gER9DAnYlpvNraIiWTe+Q7txMUh5jUT+f4HtC1pf2fSeAD7zces1xxmGRJIxmal1C+GOz+dRNw65nNeyK6u+4blwwIb/0IeLD4LFu4p2SAQ4aIV1WfxXn/25D5rv3mi2x5bO4pwZg0fR1Nm05+9L7Rpnt0n0s4Z1oretRkDAmfzSDGKd8A5aywAq9i+qlJHnM7CsVZBtAjHoQHbz3uDk1J9Jc2N1DPgY7EKxMDIDUc6Hq8395yjY6X4TTjcUq8A2JhNCjPUfkW43dW3AUXFdKmIjOFTk/ud6XsoJauMHVX47NE/LoGujRFy5wmJhDsUrxQp7ZG0eA9qtL7c0IBJ+Z5F0HBRjGOu+nDOdT/hejabNM25DDhjaxq/TM1vqj5fUBOYr0VTISkk7u7tuodCSBx75Js26MbQH7zZu0NTdUV6bKJY9CeITUhh4XnABIQC5qEzKOuHboicMOyp+lFfQNiAV+ZrVgdr8j45feKaIXDM5+YWdDFVhfaFaPYF4P7Kg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During __pcs_replace_empty_main(), the per-CPU sheaf lock is released
while an empty sheaf is refilled. Other tasks can enter the same path
and obtain or allocate more sheaves before the first task returns.
The recovery paths then put those sheaves into the barn without
enforcing an overall limit. Although this recovery path is uncommon,
a userspace workload can trigger it repeatedly, causing the barn
to grow well beyond its intended limits.

Enforce a hard limit of 20 sheaves per barn, counting its full, empty,
and partial sheaves. Once the limit is reached, free the returned sheaf
instead, flushing its objects first if it is full.

Fixes: 2d517aa09bbc ("slab: add opt-in caching layer of percpu sheaves")
Signed-off-by: Junseo Lim <zirajs7@gmail.com>
---
changelog
v1 -> v2:
- Drop the eviction of an empty sheaf in barn_put_full_sheaf() (Harry Yoo)

v1: https://lore.kernel.org/linux-mm/20261208140254.6380-1-zirajs7@gmail.com/

I tried limiting each list to 2*MAX_{FULL,EMPTY}_SHEAVES in
barn_put_{full,empty}_sheaf() respectively, but this still allowed some
overshooting in the adversarial workload. In 20 runs, all of them got up
to a total of 40, and two even exceeded that bound, by 7 and 20. So
while this limits the overshooting to some extent, there are still
interleavings like the one Hao pointed out, where
barn_replace_empty_sheaf() turns a full sheaf into an empty one without
checking the limit.

To ensure the hard limit, checking the total of full, empty and partial
sheaves under barn->lock is reliable, and it has little overhead from
what I've tested. In the regular alloc/free paths, the total stays
within 10 unless there is a race, since a new sheaf is only added when
the barn has no empty sheaf and nr_full is below its limit. So a cap of
20 still leaves some room for rare races. It is also the most that
rcu_free_sheaf() would normally leave in the barn (10 full and 10
empty).

With this patch, the total stayed at or below 20 in 20 runs of the same
workload.

hackbench -T -g 16 -l 30000, 15 runs after one warm-up run:

                         mean (s)   stddev (s)
  unpatched                6.2067       0.0242
  patched                  6.1984       0.0363

One thing I left as is: at the cap, a sheaf can be flushed and freed with
cpu_sheaves->lock held, as Sashiko pointed out. It only happens at the
cap and keeps the callers simple, but I can defer it if you prefer.

If there is a better benchmark for this, please let me know.

 mm/slub.c | 78 ++++++++++++++++++++++++++++++++++++-------------------
 1 file changed, 51 insertions(+), 27 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index 45e077c7526c..3e9561906c21 100644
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
@@ -3208,22 +3209,38 @@ static void barn_put_empty_sheaf(struct node_barn *barn, struct slab_sheaf *shea
 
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
 	unsigned long flags;
 
 	spin_lock_irqsave(&barn->lock, flags);
 
-	list_add(&sheaf->barn_list, &barn->sheaves_full);
-	barn->nr_full++;
+	if (barn->nr_empty + barn->nr_full +
+	    !!barn->sheaf_partial < MAX_BARN_SHEAVES) {
+		list_add(&sheaf->barn_list, &barn->sheaves_full);
+		barn->nr_full++;
+		spin_unlock_irqrestore(&barn->lock, flags);
+		return true;
+	}
 
 	spin_unlock_irqrestore(&barn->lock, flags);
+
+	sheaf_flush_unused(sheaf->cache, sheaf);
+	free_empty_sheaf(sheaf->cache, sheaf);
+
+	return false;
 }
 
 static struct slab_sheaf *barn_get_full_or_empty_sheaf(struct node_barn *barn)
@@ -4828,9 +4845,8 @@ __pcs_replace_empty_main(struct kmem_cache *s, struct slub_percpu_sheaves *pcs,
 
 	/*
 	 * If we put any empty or full sheaf to the barn below, it's due to
-	 * racing or being migrated to a different cpu. Breaching the barn's
-	 * sheaf limits should be thus rare enough so just ignore them to
-	 * simplify the recovery.
+	 * racing or being migrated to a different cpu. The put helpers
+	 * discard excess sheaves to keep the barn within its total limit.
 	 */
 
 	if (pcs->main->size == 0) {
@@ -4854,8 +4870,10 @@ __pcs_replace_empty_main(struct kmem_cache *s, struct slub_percpu_sheaves *pcs,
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
@@ -5344,8 +5362,10 @@ void kmem_cache_return_sheaf(struct kmem_cache *s, gfp_t gfp,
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
@@ -5953,14 +5973,14 @@ static void __slab_free(struct kmem_cache *s, struct slab *slab,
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
+ * when we return the displaced full sheaf, barn_put_full_sheaf() flushes and
+ * frees it.
  */
 static void __pcs_install_empty_sheaf(struct kmem_cache *s,
 		struct slub_percpu_sheaves *pcs, struct slab_sheaf *empty,
@@ -5995,9 +6015,11 @@ static void __pcs_install_empty_sheaf(struct kmem_cache *s,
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
@@ -6191,14 +6213,16 @@ static void rcu_free_sheaf(struct rcu_head *head)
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


