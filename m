Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03222606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkeJYone
Received: by kanga.kvack.org (Postfix)
	id 9AA5B6B05B2; Sun, 29 Nov 2026 13:56:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 90D856B05B7; Sun, 29 Nov 2026 13:56:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 84AC06B05B8; Sun, 29 Nov 2026 13:56:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6734A6B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:56:42 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 039F41A07E1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:56:41 +0000 (UTC)
X-FDA: 85489063044.09.6431755
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 7B951180006
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:56:40 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hkeJYone;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795978600;
	b=TGmycMuX4froxC5fkomX9hZpaUudMVS1DHxTh0fN1+921imX60uxAs9TdNnWC2q6vDzeoe
	yHkamlwlPGgyXU1KpfgeWnFHF8DBOqF8eQ7VDtUyXzLiD1QPkxuSUo/MOEPFFZ6gBRilS2
	6v7EwuJCdXz+tSDepmAOrSank8nqrdo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795978600;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=AVwq8XeWO+iAUi07pxcvWjjYioa6pwLmt/4/Me3yi0w=;
	b=t0gJcTaBVXpj/VoAZwHHCLT6XmyfjqTohPecSeyj6qpF5CqmaqAWDlHS/LUJqSoN2k/U99
	UAYIIPmhuvoFZKB73OjLhPLG4ovr8T15jXMlE62CFPHDSMGoc4VNNppw50sibwkbS85G8G
	+vV83+2wOEr5U90mf99zUWtf15P/jrk=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hkeJYone;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E919A61819;
	Sun, 29 Nov 2026 18:56:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 791761F00896;
	Sun, 29 Nov 2026 18:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978599;
	bh=AVwq8XeWO+iAUi07pxcvWjjYioa6pwLmt/4/Me3yi0w=;
	h=From:To:Cc:Subject:Date;
	b=hkeJYoneXF4t9L6nakrJYRU15GrWq6GA8T3DtF+WjEbGsjiQx+3Q+pAq10+Jrj0yW
	 pveAml+Daqt0AdGKctzRMplxH98CewsG1/JjM9TAOfV6t+rJs5s00KpBejDRRvREY9
	 NuEX3Ncy8qksSVoAxjWNHiFtQtfChhltyCnm1BnYe5SvqfLomZ95DChbhbl+mc7qzb
	 8kf9tRi7tuxspeRYO7gy3Wz4Gel7Y0jrioXR2f5v8JuTi2c+L3gsO8QPj91nLgTr6E
	 G2PyFVjSpFbDhIPvMDCT1hsCMwdxQrD+uHV73b/CFdWfIWFjgcGos6b8AGtDRq+ZW0
	 vOu2Xk5lsVisQ==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH mm-hotfixes-unstable] mm/damon/core: do not update stat for core filter rejecting region
Date: Sun, 29 Nov 2026 10:56:29 -0800
Message-ID: <20261129185631.89391-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Stat-Signature: b1zg6tq398jfydc1gkrun1rjbsmet4p9
X-Rspamd-Queue-Id: 7B951180006
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795978600-566236
X-HE-Meta: U2FsdGVkX1+Yc3fIrlY3xbjRRxMMslRkkqFr3h5tRzCwfZ0vYYLcNDpYNnFnRdkGfVXfCsRzS++qOjplWgx1Qmvmv0F9BFt7pFh6GXeL+FWqVWoyE0vDPlPUptC6vabfd6HZ+td6tF21UNVMhWYrGNeQlONVBJsuEfY/42TbXfb5pPrLDig7fTxG7gUPomzAb6dJ3vToYmzlX7KGR9uMqbQYCU1C26PX+J67V3JLev7L2nD7jWLEiQU6W++sdRJDbHOmtfM3K6vYi07RK3xErb+pNesLtHLEdWB5twsjp2MF/KisPTDRhRy+l6McLjDzklrKYh+q0sUUS22XFM2M4vel2uCtNfUbqE5zcL4IJG/NQ03YJYxIEG8Rm+KJHbYKenxukpjAsomezEutdv574/4fsecssFv21ha+A6GA5pcFoi0UtJKPaLalRZVQytwR7if/kUpovjKJnAhc/O5c1mj4JnESeuyYGavVQV12D/+RhD8vqrT8Ez/OlZOu/jFyiWP6oTT7TjossZkWy9lGWzGLRxpxUM33fi9gFNYPsKB8FUxleV+eckf9cZCsp6lch4whzfseNXL3N7puk3xMHKQbohkkQeHkJyHojp+wzzEZfsOMVlSLZgPbtDGkOXUg1bMhibF5k70fKCsZcH0a23c27ngo8GRPTHe1yn82H85wRD9qrCEgMxSbNmUSnVMhSRErDkXzpTBdpdEzE5KEW/G1oSatoFNNS35+x9VocSM4D0K20ahtJ1gmHb77fYpfTwgyrvArVXFOceD/7Eqwrys82V11sOh2jOq02kwxrMyoggRA+r6ds2KywUdDyWgezl9cZnqTJJx49/Fu3T5MvTETSd6ESymhCzSIwRw6dRKMfjWc16aBLieHwvi84QFBb1cGNOxQmLYoU+8HPPLFUdsnqNImHcjdQm3rXifKn13JZ+7uRKkbl8VA0NH1H/nuU58HNMl6+G4prw86G5+
 9Jr8ooyi
 yUOn5r2csJXRlalu9nEg7xd/nOI4K5gXMo64f5CPRDXU9aB3m1sZ4bUBXN3sLdr0iji0r7xIIs1CgmkgEOP/5IYoA5mCZxTBBbAgy+F81BV2CgytfyEW6owwgGSQi75YDeH9kTKP+Ifm+jpFvBwS2aJvj8o4TbFfgkPH/2fyTgPx6OQBojRiQ/jIlVmQeyjK8LVglExRGvKEzRRuyfO6yIxZh4el5mjAls5NYv5M93lBdGLfin991tgIydhXktPPPDW56RbUNMPoGmHfaWWL4cw0IU5UWdP11yu6q4V+Q5HkyqAbPO7wHSG0n4SJZYVvKdQz9EVcg2uDH7QRuRUZgN8j3pidBCph6vgvsib0OvNHWW+4lMMZ4dUwkKZRZBcijELXUy4cuS8MaPylJl/gi1QVFAgpPZQ+8wkErsb5vdG9eOS2D4ngTyvuFrdJkvQVbqGkQ6wkpMbdlALEslgwEz7+Ino+C8eVVbcE/Hlt+wPbqsHQt5WOvQQx0AziBbZZxeYtF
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
Changes from RFC v2
- RFC v2: https://lore.kernel.org/20261128185140.163079-1-sj@kernel.org
- Rebase to the latest mm-new.
- Drop RFC tag.
Changes from RFC
- RFC: https://lore.kernel.org/20261127203938.94339-1-sj@kernel.org
- Update 'sz' in damos_apply_scheme() after the core filter handling.
- Rebase to latest mm-hotfixes-unstable.

 mm/damon/core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 653b25ddea74..a1ac9cd65c33 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2790,6 +2790,9 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 	}
 
 	if (c->ops.apply_scheme) {
+		if (damos_core_filter_out(c, t, r, s))
+			return;
+		sz = damon_sz_region(r);
 		if (damos_quota_is_set(quota) &&
 				quota->charged_sz + sz > quota->esz) {
 			sz = ALIGN_DOWN(quota->esz - quota->charged_sz,
@@ -2799,8 +2802,6 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 			if (damon_split_region_at(t, r, sz))
 				goto update_stat;
 		}
-		if (damos_core_filter_out(c, t, r, s))
-			return;
 		sz = damon_sz_region(r);
 		ktime_get_coarse_ts64(&begin);
 		trace_damos_before_apply(cidx, sidx, tidx, r, nr_accesses,

base-commit: 4d66b270dd7eeb692c7d31078b54d37274ad8a0f
-- 
2.47.3

