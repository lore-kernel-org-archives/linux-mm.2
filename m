Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58FB8606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 18:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aAuaGLF0
Received: by kanga.kvack.org (Postfix)
	id 2FAF56B05B4; Sat, 28 Nov 2026 13:43:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 285D06B05B5; Sat, 28 Nov 2026 13:43:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 173766B05B6; Sat, 28 Nov 2026 13:43:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8E7FD6B05B4
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 13:43:22 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0933F140330
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:43:22 +0000 (UTC)
X-FDA: 85485400644.18.5B3BB6D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 81DF8C0009
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:43:20 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aAuaGLF0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795891400;
	b=AWu2pvaiSmx4P497N6XMllVVqfEzI7VJSONbw+TDPip5oDoD53W3vooPhvEhIk28aFUtE3
	xae+Le7ugaiRbH6ufk09ZoDqTPvEOLEx3HL86efSlGLDBjab/074238frM4IlkDNzVsp8T
	RHLonCae1eNdQZ9mFrqG6AGuzG65lk8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795891400;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=s1VNNE+MSsSM73sLX08PD2FQxgs2sn317vmT34gD7fg=;
	b=WTA1DNMl4X/i060tfBrVXsiT4nVJFW5U9A4P2AIbJsYVcNeR72z4yBCmzlcZVI6JE1dmMr
	DPzXPUgjrAUuIxyKUkMomEe2coUOw7Evt6OnrDCKucO/iWTYyNGmPV1CFOt7/4skXZDBmn
	oUBgQcYjarJcjKYHRm/zVzGNGtwXqNg=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aAuaGLF0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AFB1A60CEA;
	Sat, 28 Nov 2026 18:43:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07D881F00893;
	Sat, 28 Nov 2026 18:43:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795891399;
	bh=s1VNNE+MSsSM73sLX08PD2FQxgs2sn317vmT34gD7fg=;
	h=From:To:Cc:Subject:Date;
	b=aAuaGLF0A20VL9GHNvN2+rrY5v5WwgFOf6nnhBVofXfoDPPNTQyKT66LLhJVGqRRi
	 ZlbdsxNc1ZbplWYnGOttbw/bbXKOUFlDzBurAysykNAdgsGGaG4gA7G9z2+XHDgSSw
	 9AeeW6OMcAHDVSv/Ww5rG/tahDqOH0Go6W07WLGr3PQqjsfoBGBsZzaAeBQE+6C+w8
	 V4sAXDOiPg6Ds4BZWNJP5UZ1nbOu/a+OAhNuZ+NAedF1uVr+vpXKc+8iAA2bHHvtKa
	 8R4pklvqWMmv+3CPC4Kmg2+rvcswE4EDfyDfcJ2qrRe8+yd2B6Mq0C9MfK6fhwSTw8
	 u+Re7QpIRIyJw==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Lin Ruifeng <linruifeng4@huawei.com>
Subject: [PATCH] mm/damon/core: let kdamond freezable
Date: Sat, 28 Nov 2026 10:43:10 -0800
Message-ID: <20261128184311.161492-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 81DF8C0009
X-Rspam-User:
X-Stat-Signature: h3ushxgxoh8t4qn6p8hk9kqn7n53y7m1
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795891400-330770
X-HE-Meta: U2FsdGVkX1/YEddzHwkiN5vOZ2lIkPNticgIlgjVJzULX2+12CosoOydkDV1Mg2A7wST/QVCR+oLtPyAUjW5oANQZs8Ka3pIwlt6fmuGqU5ZEvA3NS6Cxvpyti5FGhXkaHoUKNUKRqTMHHLDGE5uEOp7r4JdDNj8f/rL5b1LnK2X6VFaqOtIhSSMlCF6EIA8cGMCnnZxygd9085qSofSLPoZjfhTiI5y23yy4gN4ecMmZpbEtPXXqXIOmOaoVJY84UBd/fsag14sMrag5Fix4p8pfOxmQCAoltjETikNlYoSthbGFDF7rnLS4KQ3UoWkDL1ck3zP3+LKFFgX1/rOn1fg2zyPgnuX/EoqBavP++XUj7tB1pptJ/Cq+3EsxWUdflCfluuSTi3cE3azxv+Cc9lZ6Fz2obHMlMB4JqGaYFtkInl8rAdz7KiuOqWFFHouGIGHXopGI0YuWiFH3dksNlnpP7x1JBm3l0qDTUzHBY3VYbcoi43KJUu45CuEX8nx2HPYPWPXrAnJ3EB5cngbHasGLsBnOKbD4cxS2Bl1gCkvT2Mf8LEDn+fuJTbJY1i7XvVfM3nBiecnYg9ZqrZODMQEkzHDqGEYgXt5zAT/GenEq0Xjl94vX3zyGp9xdWKSQqoIlYMAz5QGmXUZ/pgyryqFX7sFxj5O9fmxA48TN9/WKtCJ2rQKlHFHejJqdThmqhids3cSWkWys+0aewhIqQrqIDdxpoaLuaDxXmEehEBWMMiFX65DatJB6u3n4a3wTMePhXzSY3Ew7U2K8L++kx67N+kbK8X1kkIsveFr72csgRP+Ya3TPYPHX2QAaXjOFBOxyOuPT+STjmVoG7ZPpCbp4ArzZGIlADDkr+BXHppCgLl/9XhGg55VC1+rZaZDGym3PO7FzJ36Am3nMxPYjJbZSEfc2v9klJsxVByFR3oANTpJxMDagnWyJTYoNrR6pqwcpv+aM8kyU+JEGaV
 hTKqVCDY
 zbH3lJOAcxCmt4bHRgAvtK0HD0thQ+HlVC8wLg0P3UYcoVT2moxzgigRmLNZxxaA1LtBpcrcSf/NcRv22Pco2Ls4XhiqYJNZuYwTqHMTLi1wygKciqK2D8jrwsLWxKacydGvSaz6V6JqL4NqOdy+fgvASW6pSu3ZC0rHOYcBH4DQ2Rt/GCcylwZ7uUXZCiq1SvAWwUZcB+TwMaLdItA+5xeDZ76LSmAEL5mA4HTXO2fxCUSBZe593gQuMNkYye62GEdyR1M9fwo8r7kks9Y58klSAftM+hGXCeEQ1TrQEf3ryti+FQvhtKc5RNLT81pYllJF+Ofn8GzuBpnxqH6vUoK9KufbKNkXGJjl78qh0sD42RLqQqjPm6EfTHpPezOw+XWz4b2EZsrOwp8yfKDBwCKbKmIhbUi3y8tJ1QXsarjl8mffstXuUDgVIGkZ4IsFH7YKpiwFcV5M4r0+HqcoEAVNmoSpB9u1qSNkX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMON's worker threads, kdamonds, are not freezable.  If DAMOS is set,
it could migrate or reclaim pages while the hibernation image is being
copied.  It could corrupt the resulting image.  As a result the system
could run with the corrupted memory after resuming from hibernation.

Users could work around by stopping or pausing the kdamond before the
hibernation imaging is started.  But it is easy to forget.  Just make it
freezable.

The user impact is quite bad.  Nonetheless, the problem is only found by
the theory.  No real issue from such memory corruption is found and
reported so far.

This change was originally suggested [1] by Lin Ruifeng.

[1] https://lore.kernel.org/20260408080652.1745410-1-linruifeng4@huawei.com

Fixes: af122dd8f3c0 ("mm/damon/dbgfs: support DAMON-based Operation Schemes")
Cc: <stable@vger.kernel.org> # 5.16.x
Suggested-by: Lin Ruifeng <linruifeng4@huawei.com>
Signed-off-by: SJ Park <sj@kernel.org>
---
Changes from RFC
- RFC: https://lore.kernel.org/20261127220255.99924-1-sj@kernel.org
- Rebase to the latest mm-new.
- Drop RFC tag.

 mm/damon/core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 0e6b361f97ea..f421965d1f58 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -7,6 +7,7 @@
 
 #include <linux/damon.h>
 #include <linux/delay.h>
+#include <linux/freezer.h>
 #include <linux/kthread.h>
 #include <linux/memcontrol.h>
 #include <linux/mm.h>
@@ -3845,7 +3846,7 @@ static bool kdamond_need_stop(struct damon_ctx *ctx)
 {
 	struct damon_target *t;
 
-	if (kthread_should_stop())
+	if (kthread_freezable_should_stop(NULL))
 		return true;
 
 	if (!ctx->ops.target_valid)
@@ -4056,6 +4057,7 @@ static int kdamond_fn(void *data)
 
 	sz_limit = damon_apply_min_nr_regions(ctx);
 
+	set_freezable();
 	while (!kdamond_need_stop(ctx)) {
 		/*
 		 * ctx->attrs and ctx->next_{aggregation,ops_update}_sis could

base-commit: ba13b07abc534725a32302825071f2c6bd26b033
-- 
2.47.3

