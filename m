Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 308CD606A320
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 15:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lpm8zrpg
Received: by kanga.kvack.org (Postfix)
	id 112046B05B2; Wed, 16 Dec 2026 10:05:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0E9846B05B3; Wed, 16 Dec 2026 10:05:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F40626B05B4; Wed, 16 Dec 2026 10:05:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CF5A46B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:05:08 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1916A1A0A15
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:05:08 +0000 (UTC)
X-FDA: 85550169096.24.BEEE970
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 692054001E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:05:06 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Lpm8zrpg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797433506;
	b=WM9I5+4BwmF8h9ih75QdrrP4GnKg7Tyv7MIHZE3Ln+IzrnN+eoLptsuNI+c8Y9xvAp4C5z
	mZQkISDWc/Dz4f4mx+YEngw44aiOV0dYCOLSftg1LoR9S++n/MlP9+ybTPJrydsVgrLcF/
	/wmCQu623nmpgQxha/MvbHSV9OQuioo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797433506;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Bbujr8iHM/BxTNUfZ+v2O52cLrnocLZqigEb1F23tDw=;
	b=nwPdy/L9reEAXbNngfxKHuYztt47hS/OlV9Nq1ju1LhWAiNut5Vt1JTDojgWeHFkSADd+c
	IVw+6Ool0PhsYEk9V7zGKR1vE2O9Osa3/Zq+dEvNJ3J7eAWqKfmomOzbgrvcUoSrl6loKP
	QiyAqGMcr0N8kRK/Hp1PWZRKXJcmH24=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Lpm8zrpg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8D2C141759;
	Wed, 16 Dec 2026 15:05:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A1251F01562;
	Wed, 16 Dec 2026 15:05:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433505;
	bh=Bbujr8iHM/BxTNUfZ+v2O52cLrnocLZqigEb1F23tDw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lpm8zrpgBV10bzCnXKme8V6qjBEfi8zJYfgLNtVXGXHGUaBh61/QRb9JOfAFDYkQl
	 DTuotLzE9U24o+X7zeIfHdTmnwUkTRHX9YgbVBipozHjow3DqRYB2LgT6ZU09Gq/+H
	 wzTypC3QBrKS0wt2O10myKF3fS30dFsZzz577+GiiDG88/Ht40qD2MJpnxYlRgWfdp
	 bSR7CQxJHwSVLXo5mNTiCs8gn127TPK7tgxwUqw5wIZd4UKfs0hI9rklsqpZ+iMjPK
	 YqjQK120wRi8W4z+GKQjOPDGkncNEG4EE/I9xMYFVPisd9jqNCXJ8cfiCWcigUcew0
	 um+g8WtdrMH2g==
From: SJ Park <sj@kernel.org>
To: stable@vger.kernel.org
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 6.18.y] mm/damon/core: do not update stat for core filter rejecting region
Date: Wed, 16 Dec 2026 07:04:56 -0800
Message-ID: <20261216150457.96628-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <2026121610-untoasted-duh-f658@gregkh>
References: <2026121610-untoasted-duh-f658@gregkh>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 43n3kd5sf9nxedqzmw1gjpszfp6fjppc
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 692054001E
X-HE-Tag: 1797433506-58307
X-HE-Meta: U2FsdGVkX19Irn5dWL2jt0WRgYGujNsdGN23RSANmxZ9qjB9pJSADRep/vZ0kzMExLEpsldbkzP2JJbqmmripcugFG23RWXWAl5fvEg9+HroLn4yQbxkuxKmB9b9CKh5Cg6yEWnYrJ1SXIQ3rKj4BYeIVZTyrCoQTJrvza1VUGh996GstvhAzad5MM4dls52I5P+dVQVBcd8GELoGlX2OiNHge0J0biAB2p+YI8Z+vMP1wnMKJqd4aMghzMHzqnlp0LuqYhuEH+Z7SWYYkGf7USXdhXmH02BRtfqiJAb+LAwdOchoHLJcYNRm6P4fhXR7X8vRunLsdJdZ/ex4Mv+tBLaaUAc+1FBlURcY0Ukcf6oJdBZvcc3iXhfAEU/AVxXrt29xATy4GOW+K9aixliWD/POOrNPsyG8pijI8AH5OyWyZvyZh5uBAJIEYKp6H6o/F6CoNXlEMMHz1RUqrsoNlm69Om52ldXoX+PF6QObSk1rUDc820IXmixJmVnhTkWQFQDnzMJMF7SGgwv+XPre2L069Un59Q5RfHma3cfTnvFNmxczxkXVD3NjUouMBcL5vQhgZZOGMpaPXBC8JBIP5cDklYqqpcdHI3LGjW3tvYliHwL7EVn0V9UjWxUUxD79yMd0MIgSmE031fAosP4UUzDBy4HtChCd+o4XXpCcsSzbQoEjHo4BrXVEspLikwDLYP8Ng4AQlETPd0hyR2LHRY+VoR4FkWBHJQYpBz//QznpPhxVie6cs5WfLuNxU7xjGJXSwHOQ3qIyrs3X+Z/YCuqEEi+etNcirpaN0n9n1mMJiFHZRzeFu7onPNB/mMuSVxvL6Lq12orquc0kQwspxIL20YO5gwe/kgtDyXwwIdhQ7rfQL01qVLWdtgc4hjN6tv70RtZYZB5axoH98i4mPeKu8wuYyPL1raJM4+AvK8bUaD5PEmhwiSXxQiJ+wyMdgYDloOwQwEDdAkJBNT
 IaFM5DgG
 /cQjpjJAxN4WY+vIMm6Y0QzFqWB5SDEbxlcGlqRu3qr/0zZYlgmkLSpdFh8mBCEVTij93sZNwwfl9NWQHAdEI/0kyZmsUeuT6STJL5zBRT3TOKC2+my3i29uwpyKcd35LIRHQrli+tXH7OLwPx4iNu24PTsxeCoBz1zWDnwrDtMzbD4ZCRupFGIaUNu26AQrsNRz+rXPtpKrHCtX1AAH0ghAcUxbqrWEejsctvE/5B/hkGZPoTkHBL0x3pnu7DFYRK9YooIHl77cp4ZvShRbDvsawoJSjwN4KnSjB1L8GrQ0bIA1O/d9KlwRaXwwrRMZrQfCK5cXWq48ba8t6twBImIIPzOLT14xLslPfghirCDLoasZ8IgO+IhNCwCCPPjOs8pY8vGXxtbQ6hpEP5uYuTg67QQoWPD1DgS8Lnf8V5hgdPaCJ6qx5sBUZiJ6q1rta+udiE2ukXSCGJqieQObZM51jsBhgCHCuF3UB0HHIxeK3jjr/hzcVHgBR3l0S/gPkPDAMWSqTrsIKIRR7E5+BgGbSKm2eFbs69HPjr/cDdYhecDvpr286AMRHk3xrgP3B6SOKSGvRcOFb1eFXH4RPPIxw1xzI9qIK1z3LL9XLxHFWovOeiWQkCp9au1qFNvAxnyO+AZZqGflKBEiHsYXovXvR8A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

damos_apply_scheme() update stats for regions that were unable to apply
the scheme due to the quota.  Those are counted as tried and failed.  It
doesn't update stats for regions that were rejected by DAMOS core filters.
Those are counted as not tried at all.

However, the DAMOS quota-driven failure is handled before DAMOS core
filters.  Regions that would be rejected by the core filter can, hence, be
accounted as tried and failed.  As a result, users could show confusing
stat changes.

Fix by handling core filters before quotas.

The user impact is not critical.  No crash or leak happens.  Only the
DAMOS stat could occasionally move in an unexpected way.

Link: https://patch.msgid.link/20261129185631.89391-1-sj@kernel.org
Fixes: ab9bda001b68 ("mm/damon/core: introduce address range type damos filter")
Closes: https://sashiko.dev/#/bug/linux-9c51890e-a25c-4534-afab-ef33f22a9557
(cherry picked from commit 3bf51e1c8407258d5560bd0be4d480f26697a6d9)
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: SJ Park <sj@kernel.org>
Cc: <stable@vger.kernel.org> # 6.6.x
---
 mm/damon/core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 369a58ad9c27d..a929ea7111f69 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2015,6 +2015,9 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 	}
 
 	if (c->ops.apply_scheme) {
+		if (damos_filter_out(c, t, r, s))
+			return;
+		sz = damon_sz_region(r);
 		if (quota->esz && quota->charged_sz + sz > quota->esz) {
 			sz = ALIGN_DOWN(quota->esz - quota->charged_sz,
 					c->min_sz_region);
@@ -2023,8 +2026,6 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 			if (damon_split_region_at(t, r, sz))
 				goto update_stat;
 		}
-		if (damos_filter_out(c, t, r, s))
-			return;
 		sz = damon_sz_region(r);
 		ktime_get_coarse_ts64(&begin);
 		trace_damos_before_apply(cidx, sidx, tidx, r,

base-commit: 0f1c9c6d203c875ebbdcaef9b14ee154a6f9bdf0
-- 
2.47.3

