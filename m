Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16C5C606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 07:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eoNHqiIU
Received: by kanga.kvack.org (Postfix)
	id 18D006B0731; Thu, 10 Dec 2026 02:46:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 164ED6B0733; Thu, 10 Dec 2026 02:46:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 07A7B6B0734; Thu, 10 Dec 2026 02:46:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D79596B0731
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:46:24 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A998840652
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:46:23 +0000 (UTC)
X-FDA: 85527290646.06.7E44772
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	by imf13.hostedemail.com (Postfix) with ESMTP id 0C33120007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:46:21 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=eoNHqiIU;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of 3y1gaawkKCEY1iz2v0ip2owwotm.kwutqv25-uus3iks.wzo@flex--tarunsahu.bounces.google.com designates 209.85.221.72 as permitted sender) smtp.mailfrom=3y1gaawkKCEY1iz2v0ip2owwotm.kwutqv25-uus3iks.wzo@flex--tarunsahu.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796888782;
	b=dyB2M0eQLmjKNnN96gbk9NeU5Tse0p9BJ0JKQKJmKsMh9viTtHnWYS4jRA7DftnspS+8oq
	Kw4gNG8Vavd9Wgblt9VINOmTEeooScA6/4se1sh/atBDiabfGwH+M/yrosomWVJQE28l+y
	sYGNEaRo1HS47+smb7GoOQb3wEf2x30=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796888782;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=si8EjTbbD8BOfyoX7wYDXR3Utz9tJTxswO2nLb99260=;
	b=RqFyHxPxaTVIQ+mJHuhk1pvpYaV+Itg30nbMAjMQoNC54QJKpNT3B7nzqCGAxCf6NVKCVv
	6qKUvtZPH6TiFZc/az/CWT9a1B36sCB2wFFhaNrtVCxDwsVBuapw+myHjwVwLt7VONGuqP
	rQx3gg30xvVlU2A0nkRgKPVqLrYJplc=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=eoNHqiIU;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of 3y1gaawkKCEY1iz2v0ip2owwotm.kwutqv25-uus3iks.wzo@flex--tarunsahu.bounces.google.com designates 209.85.221.72 as permitted sender) smtp.mailfrom=3y1gaawkKCEY1iz2v0ip2owwotm.kwutqv25-uus3iks.wzo@flex--tarunsahu.bounces.google.com
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4deca7972c7so1468715f8f.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 23:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796888780; x=1797493580; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=si8EjTbbD8BOfyoX7wYDXR3Utz9tJTxswO2nLb99260=;
        b=eoNHqiIUhGmxQeoOdKQJWnEV93Gaziu/eQcmwf3axvbdt6L+wJDUXvcrYHHiAeKlka
         uJuvWisa/+RKWy7MGOf194z1VARymAJvx1wl48aZHiRUGpHwMXVsULGSAPuOcLzc2u/R
         hbITMzJukSEr4hMMbliV5GrD8hNhXEaZErPXxlKtrotsrhnrpzEzaCIu/EGiKi0DE5u5
         S20tB6bPSBkZCaXtNf5pyLWQB3dTbZmgeCshMHdXsAOh8eFHbWAnsoDCh+E6FRE7zpxs
         U0Fa5JkYiW2G8QFZBcJ+lkfQKLrtGl/2FLT46L//tmgWCuxukxB2U3bvOcAXNc+bA9Cg
         fHwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796888780; x=1797493580;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=si8EjTbbD8BOfyoX7wYDXR3Utz9tJTxswO2nLb99260=;
        b=Jg3VUv1vnI+OEmwkGxu0V5GyNyK9bMY8mADM12dgCdYImGpQXVqF+0tKRS1p6MPZBJ
         aEqCr8Wta+lDpu+2goo0lcdNtQjdtrHYIjfp1rVFIN+eFyG2spchKtiomYvMZXuryknO
         c/5xZzIIDA+w1u2IP1X/w2iusgvP+KyPvz2uctaXcHMiDyXAUjVe3OmQYvUC12A4xGL4
         gqexQ0+2+03L+CH/NfNC7bxZrorK7wc1B2NxYOFcoIaIcAsdz1eK4rP0hNUa1Ka3TSI5
         Gd2J+8zYCOZuaqVSOYu3Nv37EEsbBSy9n0slI+/FCYsJwjO5eZqpidZncG2XzE6FwXBU
         F5Dw==
X-Forwarded-Encrypted: i=1; AL+hErHhsSsUYtvqTZTnePbsfaQUV1jQQhL+2D6qwcBhOw1QqsIIrt2IBV4UdgJfKOhtRl2uWzSPvsGhlQ==@kvack.org
X-Gm-Message-State: AB4q+uGNS87kFoZd7Y40RcRTxs3FLUEm77BlWwu6bVmqsxwfT312oEN1
	AVXQa/zi0ncOJqrSH9M5NtbSNiPCqCeA0xdMFdfSS71RtX/azvSVOCaAj4yg5X83kTyttVQ7VWS
	VZ7YIQa4IkHxP9G1jtA==
X-Received: from wroh3.prod.google.com ([2002:adf:f183:0:b0:4a4:9532:3736])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4205:b0:4de:e73b:d356 with SMTP id ffacd0b85a97d-4e04b781e39mr8670573f8f.26.1796888779991;
 Wed, 09 Dec 2026 23:46:19 -0800 (PST)
Date: Thu, 10 Dec 2026 07:46:17 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210074617.442306-1-tarunsahu@google.com>
Subject: [PATCH] mm/memfd_luo: avoid invoking OOM killer when migrating folios
 out of CMA
From: Tarun Sahu <tarunsahu@google.com>
To: Pasha Tatashin <pasha.tatashin@soleen.com>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, Mike Rapoport <rppt@kernel.org>
Cc: kexec@lists.infradead.org, chris@chrisdown.name, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Tarun Sahu <tarunsahu@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: pp8bq6dcf9srcrg463tifujo3f5eks4c
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0C33120007
X-HE-Tag: 1796888781-539998
X-HE-Meta: U2FsdGVkX1/q7marMGdJTr6NiEm45oNrl2oLbxw7WQxC5gftZVNZIWN+Uc3f6ab4PB+B+2oYXG/+YwSV6O2kBzAU9iTAi5i67b9sWGbd1RM/B9fmk2iGs/O9l8zOMFGo7rvXWZJFlqO6POVr0bkMTi1opkS61uk6mpWv2WY2/zuPbcffk6FDaOIKAaEWvKgqcPsj+pd+uO2/9aY+0B7qJHakLpfYFYbtFs5yVuzedUEaD1L5rVCJvaas3q5Pnj0x7lBraVctvw3wbCekUMR1fUErsQlIhvXe/ixdEoOZKy4iSEKqyic/FlIOInrpNkGJS4AgQc0tv5m0wRLnsuW39/Sdaip/cc6D4f7nmz4/cahbmUc/KTZVy07Lft/1FoE8XqRrgXUhCmNvW0WRj3Z+jLSghw7USvnoPkAO+OdjR/dIywbKtimzHcVxDS/S1v3obsLee4Jda+ZfS7DZsmhZXC5PpCAAYTcqJ7hRzPXlTC20PU2X7rgIgiA7NBUczWv/2/oSMpzagLF/0A1xLuUlJGiPss8YNRys1DUKhA/rfomcFNsWbKZYqcU2eD4TbQ160Yv5MHbNmXrsolu+bsNkFoK9YQ/Ab2FhDoen/6sNkZkhMrV3tmVK3bqG/d9gkz3QkbR3JAiz6nhPXfTKwRqtRQkpytTlQtsH8Xz9SgM+PjpZenVbMOSODdz0r7U0feQhcHfcmLarWnD57rbhuRwauebyEit9cabmMOmWT71srTj9LceC7K9qyzNd071X37HArOt7kCMlJzPneijGy333Oxh97Hh6OlqPMTnToQ+UA2ZDTgwpP7qaNqVuaRu44YXmJcQi1Kbz5ZuwOQ2Kr8Qp8Inoko/ctfiONijdlo5UqudPmqTHp7ZY0ZuOtHWA8WB8l4iBHuXm+CRnuKULY2MP2ZtdskseE6Crhlhny9kaBRnXpe4dkpdWpJGJNdRnEjRolQQEkMdcRO2A8MMDaqZ
 kfgI6PVj
 tcY2lohtjAgcs1B4JTX2ifDf97dYPhxoxUbu1EG6fAgauxOMukOx+DLccvPUtxhtY9ziBOG9gYTvaqHRh39b9TzoNFE+CbW2Xr5544Wpe8YbVpn9i9LYKAlNjCerTIL6pRt5bqWRsxbHuqj8guKMXcciyR9xYX62IMdX78tJMPXNRwLA/zzJZCXmJSECLzZVe85akQDr3sGarDxAt6aDgZrCXIqyoHwH5l/5EyR1CTCiKyxCO6GqVA+lx2wa6t0Kzf3iHOHFFeSDvlKDaZfr+NwsDuUSo47rNUgL7YZCVP7y9MDS3j/MIvA0zbhGanfVDfUNjx4qH/eIws40z9BPNBKzW5q50OzbZM19RLNzIB0vcbtVJZZDSSt8R8Hzx1nUJBt7YnmL6JWFojN49qZNDZ1WggWiLC2UvrO623quToIqIpFM9wEsnifyglBRYZ1ZQZVAi//UK5Y6y2i+KjqUnCmT05uzLR5rYegi0I1ainzAjabEmoWW5VFEeT86MdsOuQU0ECn//NkVWgJtHofRmxppfnlMQGyNG43AQGsOeXLsQuNac76z69HYnyc+gkverTIYyy53uloMX5QNXufNcZsw8JPWVicvK1XQStJDYwW7BSrqru14RJJjRiiv1RevgH+KsByLHIP97LZHQlsL3tTtsdBvY9WmnRWsZlB5fjr3dXXe5+oyThBgwLBGRNevtAIWMx4C4Yi2UVqf9Nx3qq38fWZsUkyUKmzkYYwAhzNss3qNHkaV/MwxhWfs6m7bCD59Ghd6dQaQzmEDP5LEaGFt1x0EDSOatV/S5mKPFi1r80sn6fXmMbSXP3VYaD7FfXRmzUYnfv+lVqBa+xX5UyolIEA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

memfd_luo_migrate_folio() migrates existing folios out of ZONE_MOVABLE
and MIGRATE_CMA (including KHO bootmem) before preservation using
GFP_USER | __GFP_NOWARN.

Because neither __GFP_RETRY_MAYFAIL nor __GFP_NORETRY is set, an order-0
migration target allocation (including order-0 folios produced after
splitting a large folio) can enter __alloc_pages_may_oom() and invoke
the global OOM killer when non-CMA ZONE_NORMAL has no reclaimable pages
left.

Preservation is a recoverable control-plane operation. If non-CMA memory
cannot be freed through direct reclaim and compaction, failing
preservation with -ENOMEM allows userspace to handle the failure
gracefully instead of killing unrelated tasks.

Add __GFP_RETRY_MAYFAIL to mtc.gfp_mask so the allocator still attempts
full direct reclaim, compaction, and retries, but skips the OOM killer
and returns -ENOMEM to the caller.

Fixes: db8da4fd667e ("mm/memfd_luo: don't use memfd_pin_folios()")
Signed-off-by: Tarun Sahu <tarunsahu@google.com>
---
 mm/memfd_luo.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
index b8b995f65e8c..91aa938299b8 100644
--- a/mm/memfd_luo.c
+++ b/mm/memfd_luo.c
@@ -138,8 +138,12 @@ static int memfd_luo_migrate_folio(struct folio *folio)
 {
 	struct migration_target_control mtc = {
 		.nid = NUMA_NO_NODE,
-		/* Not movable, so the target is neither in ZONE_MOVABLE nor CMA. */
-		.gfp_mask = GFP_USER | __GFP_NOWARN,
+		/*
+		 * Not movable, so the target is neither in ZONE_MOVABLE nor
+		 * CMA. Exhaust reclaim and compaction, but fail with -ENOMEM
+		 * instead of invoking the OOM killer.
+		 */
+		.gfp_mask = GFP_USER | __GFP_NOWARN | __GFP_RETRY_MAYFAIL,
 		.reason = MR_LONGTERM_PIN,
 	};
 	LIST_HEAD(source);
-- 
2.56.1.915.g69d5ec7298-goog


