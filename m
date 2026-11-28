Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89668606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 18:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGO6KIlI
Received: by kanga.kvack.org (Postfix)
	id 7C8036B05B2; Sat, 28 Nov 2026 13:51:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 778646B05B3; Sat, 28 Nov 2026 13:51:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 68F3B6B05B4; Sat, 28 Nov 2026 13:51:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id ECA356B05B2
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 13:51:52 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 663531A0603
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:51:52 +0000 (UTC)
X-FDA: 85485422064.07.9653820
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id D94311C0009
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:51:50 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TGO6KIlI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795891911;
	b=iEvxgyzoW91lAErastwd/NfNA2mrv/7XnfTX1cyy8smLnuH4wMOmvvU3xt/f51iwTUPAev
	CgMtIk8UxSONiD3fFsuR9YJw514FqJDfqMvYT+0H3RQDT9ktVPvaBZPNRHHl5kq9ivmuk3
	5loYVH/CPv+QnexqzsFHh8+oSQS2iJM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795891911;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=NJK4FZjTkQR0Vf248sG0688C05VsjMNRBdJJA/ZZflI=;
	b=qx7FCRZFffdDbrx/Gs9BKdC/UwY/cQXPqIepDtDhkYUqOUVpn4gbwkVUc+O1+I983nnAG6
	LOKA+SNJTKoNPAbsQyIq2sEXyamgyCHV51MX1/Ns81GiGG/LhE5TAoEzzPg0v95oeYn9m1
	Tpr6OQ07OkTXscAd+GRwmYdvWtqGfA8=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TGO6KIlI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6FCB561380;
	Sat, 28 Nov 2026 18:51:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA2351F00898;
	Sat, 28 Nov 2026 18:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795891909;
	bh=NJK4FZjTkQR0Vf248sG0688C05VsjMNRBdJJA/ZZflI=;
	h=From:To:Cc:Subject:Date;
	b=TGO6KIlIMnyxYA7IQpVa0VLeyKn6SkcA75Bm0xfDiFyf89ShIJkaLTjp7PE6FUVH1
	 N/Mahy8lWTL8QndR3jfy5suR3vnPw8H72UTXkT19kqTRnWaqPLUowNILaclcOVkrYg
	 sIpjAav5UcNvPT6gb09Czr4/xOcf32PpLIYemebf+RHt3sudTDqL/G1dulxWBYKR2d
	 eyD41H4l0/krfHsbOGUVqOtLZ09zQ2FFlaPxdGzN6KQZ00EfINZb/E4DroERJ/YHs+
	 t0jfy6JVavnsbTcrqMz7G+007N8mW1A4cONqHlAmgJL5HSSiwUgQPrC4/D6KrdRXr4
	 6SzPwzyH0O0Yg==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH mm-hotfixes-unstable v2] mm/damon/core: do not update stat for core filter rejecting region
Date: Sat, 28 Nov 2026 10:51:39 -0800
Message-ID: <20261128185140.163079-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: D94311C0009
X-Stat-Signature: ykst1i5oawjjmkfgukhkos59x4j1rn9j
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795891910-97373
X-HE-Meta: U2FsdGVkX1/ayjVcDR/MLV8KKM95YG0BR2/XLbTiKWbZc3zvd53S6FkwU+PoN68EqEYDFt7nhZmOkp9HscM2oauFUMCptVZRqA7sE6QV1Jkqyahyn/aeB0JJcztcF0NqssmuBnGhfMuMVpatQJbWVvhNloGi3PV0zzahSA2zJg26RTfqBTpxMnUt7H7gDFM1K4alAvMw76w57AIioLQqUPrF/de3IckVXcNKC3hap7GMMagLYtZLZa0YC3wFLYWI1HmmT/sNE1YYqGaybH28G/6OilFYKspDyGkd/CMd/zqSMlS9iOZT5oFbgP231srs0jr5GrJCSQCup74uUOHA2F5QTVSyooA+NZJjkyNhPaoK5pn8Jt4GdcsPp1mkmIC2S85Q6/3xaVkwj9Wm6+duyu4MleNe4sJdYMGOfl/4QrGFi6hhnXuDFTuZFkG0rMU7qL9YzfaphNn+pSfO74gNdDvFLitnDU1bpgtqT/K730eOCAoURHlP3lhTHCeuPwtQWlAKBLt3crgs+Bkhu/kYKKIVT+bu8OADi9vnnwJ8i1F0epdicB3MvGWyHGCLLTIcj0CHf2V+0wAgezDoE/PuyGDw0ohPLrUKEjhoLOmCqmV3WWjezdZOokNiiXMrdzowaTL6XYSkUTxJFRSbs34FIQoIycYe9mCdIQdJCkthAioIwdhpr2zDYKnWTURGM3VkMk5EFBEIxA4O0NxdO6Noxx4HZufIC/uHFL8IK76jCowguAeVt2nQGbnjqnlzZ100+IDO8b5qfe1fPJn2d0DKGnWrV9VOZ7kgZK+rFYKkp9l9VkPznkh62akvb42RNg6U8E3jqCyYmc5ZnriEx0uivirV92wTbGk+w2Q+5i5gacYd8F6VQ+31z/umYS7Qe7UXlRmm1DIrMIqBKCeb4KGE1N3X6Z7C7CCNYjECcfwuEYTf121TlUFxa2ucRT7MZgv0LELWlPVV/w4PyYvQgJU
 8RFbO01S
 8xzqgqBJv8erAu18aYNqiiuZhazjOjVeGoCNcOktVMTLKk9bneZwuiyHzuRSKd1sWWrBjlCTjAjU0ht16uXDtu7ZBHkrtNYl8+Q98gQtMKTpYDsGvJmHITAwF3MBDrfxLHsc2AjJ6CjhvP3EgtJXLi9wHdOVmi13Rkm3AIk9YXV7MG3RbnMFJbLXBEuSehnTnccYHoxE/GGhrc72EVIT23aw1CcpY3X3ntMjtTotJtWro41HbG602IcGKOgiFkIafiqWrXqamx7kqPKCwH0YA2iY4D6DA1loTbcfNY9YjFRiEHZLP+nMcsU2aeetmzxWzLQpYvJURZjIRrvLlct7hBJdOd4YxSUDIEa0MO3IqP3tiDcGlCCc19G8UXksuQ6uB1wF4U7ugawz6sFpHp8po+qSYaPZIiObV4FjvefPaimyAq5pvWNowHi0vuNM/LQtndJsnxtmzDP96TIylvjqinGrokJB+z4A45zaCH55nU1bLzETbRHdLfHU8ZjXaCQAPuTre
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

damos_apply_scheme() update stats for regions that were unable to apply
the scheme due to the quota.  Those are counted as tried and failed.  It
doesn't update stats for regions that were rejected by DAMOS core
filters.  Those are counted as not tried at all.

However, the DAMOS quota-driven failure is handled before DAMOS core
filters.  Regions that would be rejected by the core filter can, hence,
be accounted as tried and failed.  As a result, users could show
confusing stat changes.

Fix by handling core filters before quotas.

The user impact is not critical.  No crash or leak happens.  Only the
DAMOS stat could occasionally move in an unexpected way.

Fixes: ab9bda001b68 ("mm/damon/core: introduce address range type damos filter")
Cc: <stable@vger.kernel.org> # 6.6.x
Closes: https://sashiko.dev/#/bug/linux-9c51890e-a25c-4534-afab-ef33f22a9557
Signed-off-by: SJ Park <sj@kernel.org>
---
Changes from RFC
- RFC: https://lore.kernel.org/20261127203938.94339-1-sj@kernel.org
- Update 'sz' in damos_apply_scheme() after the core filter handling.
- Rebase to latest mm-hotfixes-unstable.

 mm/damon/core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 0e6b361f97ea..38444a9f0500 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2785,6 +2785,9 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 	}
 
 	if (c->ops.apply_scheme) {
+		if (damos_core_filter_out(c, t, r, s))
+			return;
+		sz = damon_sz_region(r);
 		if (damos_quota_is_set(quota) &&
 				quota->charged_sz + sz > quota->esz) {
 			sz = ALIGN_DOWN(quota->esz - quota->charged_sz,
@@ -2794,8 +2797,6 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 			if (damon_split_region_at(t, r, sz))
 				goto update_stat;
 		}
-		if (damos_core_filter_out(c, t, r, s))
-			return;
 		sz = damon_sz_region(r);
 		ktime_get_coarse_ts64(&begin);
 		trace_damos_before_apply(cidx, sidx, tidx, r, nr_accesses,

base-commit: ba13b07abc534725a32302825071f2c6bd26b033
-- 
2.47.3

