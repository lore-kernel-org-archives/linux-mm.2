Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7C22606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KWfFmwqx
Received: by kanga.kvack.org (Postfix)
	id B559E6B05BA; Mon, 14 Dec 2026 20:52:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B06AA6B05BD; Mon, 14 Dec 2026 20:52:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9F47C6B05BF; Mon, 14 Dec 2026 20:52:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 731A06B05BA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:52:52 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8157EC0224
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:52:50 +0000 (UTC)
X-FDA: 85544543700.16.8C905D9
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by imf02.hostedemail.com (Postfix) with ESMTP id BB6DE80011
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:52:48 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=KWfFmwqx;
	spf=pass (imf02.hostedemail.com: domain of 3b50gawYKCIwCuyx8Aw44w1u.s421y3AD-220Bqs0.47w@flex--weihsu.bounces.google.com designates 74.125.82.72 as permitted sender) smtp.mailfrom=3b50gawYKCIwCuyx8Aw44w1u.s421y3AD-220Bqs0.47w@flex--weihsu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797299568;
	b=b15N8ve73LiME06bEvoZp/AxWaQcj0bQSpv8N7GqWUZTVC14O+3jqux3wpee//Lk/VuL9u
	JfhOeLKtwD2cb/A4zmAthY+EabrEz3YaUOnBMj9o3R9dIeifJ4mH7Wu8Sh/NFRjygeIzqr
	Asght6CC2F0ehuuKje1zwIHZbJvy8uA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797299568;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=M/6Wt407NtFoF3oFQrk4wTOQxHydOXwaQT8wFWiKXug=;
	b=3k43utapZ0slDgPl7p6yMs36yAa6mE5UXKvpW3J4RDpX785Hjp1/QbcEj5LNQZhLBgYY4i
	1SX309/BHbF0us0XGEZNExizyImniA+U9I4YsLbuwPUOAV/g65iQJp35kALZNtxWsJjnCe
	p8vBcxyCC5k52Iua1mzUpSkR82DJgCM=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=KWfFmwqx;
	spf=pass (imf02.hostedemail.com: domain of 3b50gawYKCIwCuyx8Aw44w1u.s421y3AD-220Bqs0.47w@flex--weihsu.bounces.google.com designates 74.125.82.72 as permitted sender) smtp.mailfrom=3b50gawYKCIwCuyx8Aw44w1u.s421y3AD-220Bqs0.47w@flex--weihsu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1383723dfddso350574c88.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797299567; x=1797904367; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M/6Wt407NtFoF3oFQrk4wTOQxHydOXwaQT8wFWiKXug=;
        b=KWfFmwqxOXZmuJI82s/BEkMadhqIM81MbYpnLbiB7H7pswb3tuP8Xgt6L/oUq4sIYP
         q199IvVOEEoPlN66h6oI3APfmXy74+pJD3ZYhjAg0E3u0yGGHknnj4JaYosBLp1CMbQu
         NsPDbLhiQjxnUkjj/nTfdFMLx5vtvCl/i/yRM0TqQF+/SHXs9ZgRDZmtQaf6a78/4h+5
         kk5LqqW2/RE6lmos4PCMdFqTsaOfJLN/IQeKI5he0DKt9cx5EN3ZHi7D9GWfvmYXVuCH
         K/64+v8JxvNDyQRJmzBJi6/LiZGfFqxnibD5+4YP8ZLWHc5y4K93lIuW9vuxvVw5JUAC
         lLbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797299567; x=1797904367;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/6Wt407NtFoF3oFQrk4wTOQxHydOXwaQT8wFWiKXug=;
        b=qio4qY4Rr13NN6J2CQSGMqHTjQLNt7ypQquI3ptrwz8KLQWVkaD9DJ38Ink5mge3kk
         8rf+rgd28yc9TGD6ng8AMswo8GdP4C7ydWz4clB+5E2PO+HHh4DadOVw1CkEpB4rNt8a
         XexDLSY2W9NG5FHS/curYHzSRhuRxMS9ymO0jGpFiihEHrwVRSGivDfn2W8ph8mJECsw
         9pChiw8MN+kj2yK9t/Mdi3KtOy5bnWOMWUBu0iAlYKtU9ZFTipRHO9PUeZxCxCVku1ez
         G058hsXTKMyJzoVPKBbcWpXcgH6NM3HF+pwoPatEN+CWO61rtsox5gIqZHcjIztq/xQV
         SFSg==
X-Forwarded-Encrypted: i=1; AL+hErFgXW9ycXER7zKY+KUqPlf3wMz8s/Vxsyk14MyvnpnZRP4fMd9bREmFRPdPToIuZMGCQpREcZcOIw==@kvack.org
X-Gm-Message-State: APuU4Z95pYJJuSZMTH9MXzfEHLJ0ugPTRkIwJwhqPTtcHJFw2wTvPpO4
	F2/hJnRAPrD8qNunWb+X9IAJyl3WArGioFS4nVNHCpL4GMhwavb8V0rHyuRcMPIqbE1GuQRowSM
	cj634ww==
X-Received: from dlbsn7.prod.google.com ([2002:a05:7022:b907:b0:1b5:2d3d:de79])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:e43:10b0:1b7:732f:f18
 with SMTP id a92af1059eb24-1b7732f117emr3611111c88.11.1797299567057; Mon, 14
 Dec 2026 17:52:47 -0800 (PST)
Date: Tue, 15 Dec 2026 01:52:44 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215015244.962018-1-weihsu@google.com>
Subject: [PATCH] mm/mglru: set PG_referenced when restoring refs in lru_gen_refault()
From: Wei-chung Hsu <weihsu@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>
Cc: Yu Zhao <yuzhao@google.com>, Kairui Song <kasong@tencent.com>, 
	Barry Song <baohua@kernel.org>, David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Lorenzo Stoakes <ljs@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Kensuke Miyagi <kemiyagi@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, weihsu@google.com
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: 7uqnztnx66ao658ife45i13wcbgnxd5q
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: BB6DE80011
X-Rspamd-Server: rspam01
X-HE-Tag: 1797299568-641565
X-HE-Meta: U2FsdGVkX1/0QiqoT2jLtQUIcTx4MN0ODgd3vKKuKPuK5Uq8zKMINij7KyAbNWzYhJT6Ha3LZkh+qZK2WXvBM0g1zCISr25Kun8Kuh0TE/IOQY26lt8YIem5ssHFLwXle0Y+CAvWXgGBcs47aGc6SaqEqb/5hQumFYvxBx4LgQDstGuJQBQWsyWbvhLiJnFxdtai/0LTzIv/M6x1GGo1IFkwByDrao69iIdQixT44rtoQ/NDhWZhTJctCJ5qZ9DGJlanLjrf1qqHRoqLxrviLPnll3VfWxv19cf0SL4gc+vP26WtyGspwRKoV8M6jYnG2XmeQBon1HBQHbwqmh6bhI8KRP0zZiC6W98isbpJo4COGAA/uiWrPyMIpmPjmaCcOHaqNKULbaRJjinBalj4ALXSeFrystuewHcmoobiLmqeV6YiBG0b1PZDtw/oMl6vZ77hYaEE5LbAnyFhsqlLNHA6uuZZ6+dp2TQbiohTqeIhzuID2jIrfk9fRpLxUVltgzGdng0QFuog9X3MpXKLz2ytUbqGAs86PKXmCsbgASCLVDTuN1+lqrmk66o4C0IrcZO1UH7MZwYrJ074ntiCE0ovFqPETFWSeVT3NWFyXvMKpDc8MBcJksWR1WkxvuYKHJjOHcjrxdUp1rNvcEkYl1zC1EeQbxQv1qed1ddWNWEIb6ajRJppjk+vtIU5cKyf5pdLTfG85T0uGvlVUmqY3LN+8MXomEIYM3iJWrvwg0gm3RUO1oo3ldS7v7C0SlCas/dyJF2mB3el5s+Jpjo5qOVViHx6x/0yPwzvPS+Xy/ptLilbFWlDwK3t1lvtGv2mk/L95Nmfq6K8JIfXBKsZRJpl5xV6OM136x/K6jBljtWfbCS3vgQwuwaJVZI6lJD16yrY6ynnkpnMPEY7Sd8INcOhbmCc9qESpuaRzpFQcsBh2oNciRiLrDW0fnll6/I64sDzddi72ISqS4s66Vr
 0O9gfW2x
 axmj00ldtaB5kRO1nbzPutATCfwbCFDUtTtqWbOZ7gHPdNEQoHMFVyRzT2KdJgwec1Z8i3TlkBQ7Pz3/MYMhwhZbbVGae3hrvy9+djCLcckK8hw0fvkRqQJwwng8ZKnZw17uiHo8zxUEn5s0aVGq7dP5CO0MVvLbl2XqIbvQ/gqLZmPJmzMAb8zlRtKxtCOjRKjt5UDj0YYKw0Y/4LoNHqm+JKJ0lFx+HZ1muoJdevQ1yCMJlfWAp0LaC4xONv9ogN77a7bcU1qyT15KBSdLtj6UoANTYxxwT3mcPuPZUBxsW7ih2SC4/uLXP4t0D2nZI8P0gKKmQYh31QgfqWZFKltIJ0wO2uO2GFrDkGfyTcPjgghDE6lu/7Sb9HNrT25xcnP4UJ9OzJnJPvAFuTVw5E9RNs+MNnAX+B3XehiEzU76lEpMrtH+WPYb+KgYJVKPgJ4/baVyQ9DrTe5140JntTMKLqVcjGrJp63ktvEl41nj7qLL0lCM563V8PaulIX3vkHWbZXE2UvJKMqLM4mon0X5Gmcg/s7GoooMTIDJiJc4XHBWSmjbem3RTtE9AnVA+VWmNmAG0lj+PDtX4GYL9z2dZrAd56W+2rkPoBSUeOjvoQgnOWuHGkiPJwfX0Gdl8SoYC8MrOsHLi8Gbro8D2v1I5lDlzedFj0/sQZ8V9ZFkjGd4AMu9+DygOwbOLs16n9USEZGj5iN7T09DI3XS3jk3/QKr0ObI6ML7Dtc8SnMJrPlB1Zhs+NJWnsh/e3ly76Z/jHobT4IPwY1fiu+2qCk77JmZLBgnSVm/RIBW/POn1XtxoPytjhIYS6mk0PY3Qu2TO9upSQNLFdW8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 4d5d14a01e2c ("mm/mglru: rework workingset protection") defines
LRU_REFS_MASK as valid only when PG_referenced is set: folio_lru_refs()
returns 0 whenever PG_referenced is clear, and lru_gen_inc_refs() clears
LRU_REFS_MASK and sets PG_referenced (resetting refs to 1) whenever
folio_lru_refs() is 0.

However, the non-workingset branch of lru_gen_refault() restores
(refs - 1) into LRU_REFS_MASK without setting BIT(PG_referenced):

	set_mask_bits(&folio->flags.f, LRU_REFS_MASK,
		      (refs - 1UL) << LRU_REFS_PGOFF);

As a result, for any recently evicted non-workingset folio that refaults:

1. folio_lru_refs() reads 0 instead of the restored refs count.
2. The next folio_mark_accessed() (either from a subsequent read() or
   from folio_add_lru() on a page fault after commit 6cbdd9726fb5
   ("mm/mglru: use folio_mark_accessed to replace folio_set_active"))
   invokes lru_gen_inc_refs(), which sees folio_lru_refs() == 0 and
   wipes the restored LRU_REFS_MASK back to 0.
3. lru_gen_folio_seq() places refaulted non-workingset file folios into
   the oldest generation instead of the second oldest generation because
   PG_referenced is not set.

Set BIT(PG_referenced) alongside the restored LRU_REFS_MASK bits via
LRU_REFS_FLAGS so folio_lru_refs() returns the restored refs count and
subsequent accesses advance it properly.

Fixes: 4d5d14a01e2c ("mm/mglru: rework workingset protection")
Cc: stable@vger.kernel.org
Suggested-by: Kensuke Miyagi <kemiyagi@google.com>
Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
Notes:
- Based on mm-hotfixes-unstable / v7.4-rc7 (also applies cleanly to
  linux-7.3.y and linux-6.18.y).
- Uses set_mask_bits(&folio->flags.f, LRU_REFS_FLAGS, ...) rather than
  folio_set_lru_refs() so the fix backports cleanly to 6.18.y and 7.3.y
  stable trees, which predate folio_set_lru_refs().
- Kairui Song's MGLRU-FG series in mm-unstable replaces this block with
  folio_set_lru_refs() for the next cycle; this minimal fix is intended
  for v7.4 and stable kernels (6.18.y / 7.3.y).

 mm/workingset.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/workingset.c b/mm/workingset.c
index 1504f91..d07acac 100644
--- a/mm/workingset.c
+++ b/mm/workingset.c
@@ -329,7 +329,8 @@ static void lru_gen_refault(struct folio *folio, void *shadow)
 		folio_set_workingset(folio);
 		mod_lruvec_state(lruvec, WORKINGSET_RESTORE_BASE + type, delta);
 	} else
-		set_mask_bits(&folio->flags.f, LRU_REFS_MASK, (refs - 1UL) << LRU_REFS_PGOFF);
+		set_mask_bits(&folio->flags.f, LRU_REFS_FLAGS,
+			      BIT(PG_referenced) | ((refs - 1UL) << LRU_REFS_PGOFF));
 unlock:
 	rcu_read_unlock();
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


