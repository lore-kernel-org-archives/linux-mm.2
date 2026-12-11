Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F634606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NRoSfT61
Received: by kanga.kvack.org (Postfix)
	id 59F756B05BC; Thu, 10 Dec 2026 22:09:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5770A6B05BD; Thu, 10 Dec 2026 22:09:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B3AE6B05BE; Thu, 10 Dec 2026 22:09:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0EED06B05BC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:09:56 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D47C516013D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:09:53 +0000 (UTC)
X-FDA: 85530222666.27.99AD3DE
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	by imf02.hostedemail.com (Postfix) with ESMTP id F24D88000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:09:50 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=NRoSfT61;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf02.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.5 as permitted sender) smtp.mailfrom=liujinlong176@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796958592;
	b=wPKvpWM93G819I3JD+w31XjuKuYGzJaZOtoZVY1pgYebCm+yiverGRRlS3hDj4yuSMqrqE
	nkk5xCvh7DKqwZKJFATSzfjsqJ5PpW47cedguOIoVF39+lK88qOu80Gaz95oUDFSrKM28b
	/7fC3o/tulWZwUSXx85U9eHkC+4UgqI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796958592;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PHTWyM3CYuVmu/ZtlX8Ryn0/f0MNHKIhAwtHVrsyDUo=;
	b=TDki0n94E158onEyhMOeZkncIxePr/ryleW+LxGcUhAWpL1OiZ6hMYOAZS35SHmRXmpyAj
	kSVAW2CiRsiwHXcsj/+d4jvqw9R7pnu2UiM6rrWJyX6t9rL5KRiGYql3Sa1t/u37IdFQ4M
	1UchdotJeK4ycGZtpSaPTiwF4mSSnyI=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=NRoSfT61;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf02.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.5 as permitted sender) smtp.mailfrom=liujinlong176@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=PH
	TWyM3CYuVmu/ZtlX8Ryn0/f0MNHKIhAwtHVrsyDUo=; b=NRoSfT617MgNpiFYbb
	O+1nbetTalAaj7lCnCvkdXDLRPOxehnbvFMsF0vgICAdUDItAvGypQdxb63/Sipp
	vPXDuHnQ2J8Ic0V6dCjVZNUB/b1kcoTlWO46rbTiEdD3GjLkANlXMlXdaWDIGu5w
	w6RRYJxa6asNvvnnX/UoMNuzc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD339ddaRtr4znhOw--.27094S7;
	Fri, 11 Dec 2026 11:09:42 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v3 5/5] mm/damon/core: fix 32-bit overflow in probe_hits weighted average
Date: Fri, 11 Dec 2026 11:09:14 +0800
Message-Id: <20261211030914.2026084-6-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211030914.2026084-1-liujinlong176@163.com>
References: <20261211030914.2026084-1-liujinlong176@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD339ddaRtr4znhOw--.27094S7
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFyxCr18JF18CFW5tF13Jwb_yoW8JFyDpF
	n3tFy5tF43KFy7Za48Aa45Xr1rtr43Kr13ZFZ3tw17J3Z8Xw1YgFyxCayYkr1kJF92va4a
	vr97WFyDGF92vFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jsWrXUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC6BYZLGsbaXb9zQAA3U
X-Stat-Signature: 813ehrjcuywq84kw76jqjk15bdsdokee
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: F24D88000C
X-HE-Tag: 1796958590-885340
X-HE-Meta: U2FsdGVkX1/S/DJxgojECtlmPyNxLRLbkUlIK56Ku9FIgpnh6MeP9DT5NBaT9t/y5NEYMlSiAOazWPbFCdBtx6IENo44CTndJ0fIdsdFXVkNvNAkj2YK+S3oweVNCbkhgQmFG8DijqBCZrI4U05tiIS/+4C+wuL2JUd0jf3Z3RFzaKcHU9hZwu+DlJV1AEqFtGWg/Xg++1GfFM3KvBaYcGd185TgGJ15xU+xu4SMNziQjziXm7mfA9+WKb0jp4Iy2R15LHmcQiAEwl6BLytklo3vtCXWgRWpJy5eEUCzPk6A8xW+H6dAnbQJC+je80NV5ACtlNwS8vkuBb614AJ8O5rnofkhofxaMM5d3VCxXFOD9JPI+cUk3yNC8CRGVibcU7pZN9HnhZDRiVyrjmcfBpkw9gAsTAqPBgfDMhJct9k/06awbau2ohSTvfsCAf/zS+n2tNdLQASimOMRTyEt9+POa5MYPR50zYBO5xew0eXwbZr4FXGrP2s/Nk8A5p0VEv9IENQ0ZJGNih9RfEo/ZuyX6RQnJD8EuBTktLBbtM9+HLriZMSuJBFVLedEtuyp5lgsmpNaPVsXfAc91vO1LWkEbGNWi7S7+xxvhdRARpTEXvmZ/YkLODbLIJbriOmieXD28RW3RMifXoQ+wk7EMOz3hytyfgl38j5VZO/0zYDQcPyaqRgkPpSKEi2fWSmQNBB0quhKNpZOttFEefttxDprioPDr0mUybm10holN1H+gutD/lBVlYj3wXXsmzEbU5OSRbqEH/buGwaxJD7H8fFqIphOjfckRbvCm9u8g6Zc58g2CqRB1OjNWZysDAXjo5cozGmgfvQ18FBCtuZe8DIB2yBXq7Xb33qLOpQXrRNIqTltxyDiiHVdFFFUCvuhGGSfpuGtaKu871VuNISuLXQxz9Xg29yQK/LIrBGLBdyr0U+eYgRWOi6EkYNO+x+9Z2On1dsjxFlAEU9Xrgx
 ytqxK0nF
 vciX54sbvkHoUZXabb8mlvEsQQo/53/UWTpeD7IXfRxjRjeOa1Qv2gTeIUTU+UxdBdyaECTKAFdPWDH7rJUn01IaSxAhYMvzecH+69/Jhp6FTgcsMUJxLXpSSogpyuho8weyWfYNT8V/5eY6jpwn6ZDN1z9SImg4m3Y5LCpOLW3dmGFWgct8ObgBkwHxJ1RcuJJJASfNV45irZbGf2SkszwtjF8/OrXYcBIYgU67Z/FRM+8KnrzP4dJPLE54ftFchEXddwSP8rJW60FUoadCrTnnHYFCEPXDBld1f5OWDF5yBTX9CRJEBDRNYqahru11Iy73/4NteNwVpZ6aDpxvYFJ/kzI+qf2RICq0xi6q2DuRxQKImotN3LYRp7xDimGwOtv2guFNL16s9/dVluSJn+fmwluvMX7z0NW6Nga4Kpm2/HKLlHh9O1Ar3ukwlv/N1lvBgacsc8GfyQWp8THLR2biZmNvQFQr77VVVoRNUq46XkV82pWJ/Ajt+GpMp1BR8SVMR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: liujinlong <liujinlong@kylinos.cn>

damon_merge_two_regions() computes the size-weighted average of the
probe_hits of the two regions being merged.  probe_hits is an unsigned
char, but the multiplication with the region size is done in unsigned
long, so on 32-bit systems the product overflows once a region is larger
than about 17 MB when probe_hits is at its maximum of 255.

The merged region then has wrong probe hit counts for the DAMOS filters
to work on.

Use div64_u64() with u64 intermediates for the calculation.

Fixes: 57c6332f2548 ("mm/damon/core: introduce damon_region->probe_hits")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 067def2627a2..a99a99cec11d 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3716,8 +3716,8 @@ static void damon_merge_two_regions(struct damon_ctx *ctx,
 
 	i = 0;
 	damon_for_each_probe(p, ctx) {
-		l->probe_hits[i] = (l->probe_hits[i] * sz_l + r->probe_hits[i]
-				* sz_r) / (sz_l + sz_r);
+		l->probe_hits[i] = div64_u64((u64)l->probe_hits[i] * sz_l +
+				(u64)r->probe_hits[i] * sz_r, sz_l + sz_r);
 		++i;
 	}
 	damon_verify_merge_two_regions(l, r);
-- 
2.25.1


