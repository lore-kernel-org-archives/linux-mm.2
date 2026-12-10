Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A1881606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 01:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RtXvwy66
Received: by kanga.kvack.org (Postfix)
	id 3C7B56B05BD; Wed,  9 Dec 2026 20:56:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 39FA26B05C2; Wed,  9 Dec 2026 20:56:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2B5916B05C3; Wed,  9 Dec 2026 20:56:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id F35EB6B05BD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:56:22 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 6761E1C3F0E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:56:22 +0000 (UTC)
X-FDA: 85526408604.16.8A0F5C5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	by imf15.hostedemail.com (Postfix) with ESMTP id 208EDA000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:56:16 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=RtXvwy66;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf15.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.3 as permitted sender) smtp.mailfrom=liujinlong176@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796867780;
	b=ZJelHjlMCeW2uu3E2ILPWZeESB2zU1FSuMKX1azQQmMbMK6YPkQr2xBNkNwV7MRgh34OIh
	/9lQ5DiMvKfrmIEW+/+pHP5EEMLFsG1/RXmC5X3Z5YEzoljmvuw3QlvhfA77e+0DRLxAOu
	SAQpJxxtG3cvb9+G494b97Ki5T5j5rY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796867780;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Wwblaf8xspkU+4xzpJrrIuvq0TxwIFUx/Bn2xo/yklo=;
	b=wbmyYftfw239sYpVhfKoIkDOFcp0QVt9QLNS6yEP7FgwH5CYx23eYXyc9Df0pN43S7l6Pk
	JILIdVPG2Yd+WmrwqV0+o7U57o2VMOCNiynkvlWBuOLYjsI72DBD7Nk6wWltUVhVrKNwOI
	diTcHRg2HZChyhtINC7OrDxYtkHDe+g=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=RtXvwy66;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf15.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.3 as permitted sender) smtp.mailfrom=liujinlong176@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Ww
	blaf8xspkU+4xzpJrrIuvq0TxwIFUx/Bn2xo/yklo=; b=RtXvwy66exBDFf/X89
	q6eER4CF04RHeRnJsgfIi6HKJdfKQ8IqozbTDyHFDjAWvdXVKM9CaRvsnuToVfgK
	hsQB45DUaq2BuSdW1FcCWvFn52gmc18kzhyrYzkszAXEGcbGzoqJg5rD1vPBaYdJ
	UkuVJy5E/SUcekix09pHRvj3Q=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3fyK0BhprxhWCNw--.59629S3;
	Thu, 10 Dec 2026 09:56:06 +0800 (CST)
From: liujinlong176@163.com
To: sj@kernel.org
Cc: akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH 1/2] damon/core: fix 32-bit overflow in age and intervals score
Date: Thu, 10 Dec 2026 09:56:03 +0800
Message-Id: <20261210015604.1486685-2-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210015604.1486685-1-liujinlong176@163.com>
References: <20261210015604.1486685-1-liujinlong176@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3fyK0BhprxhWCNw--.59629S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kw4rtw4fuF18Kw1kCw1rWFg_yoW8KrWkpF
	4fKw1Ygr48try7ZanYva9rXa45CryxGFnrCas3Kw1fAFs09w1SqFW8Jw1YyF1akry7ZF17
	X39Fkry7AayqqFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jxfHUUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5xYQI2saBrbtjgAA3g
X-Stat-Signature: ernu9mqh6151naxad51p13y1scxy7wcr
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 208EDA000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1796867776-358039
X-HE-Meta: U2FsdGVkX18EhxFQDoyM2ZgsJOb89mJJWbsYWmQTE4CVLIe06z++f5jMhEb7l0PnpN1Of7iABNQ4G/SsKIAAxcA9oMXvRVserbCw2IHGZCmeevHEgvS0T5XzmQiCKrwErBSbcTLq8BnLlAqKv1GcYBml6SRz0U4d/Ijs897G17nHsLtLj/RB5CTY3FyjHBhCc66oE1/CN5YLUULI2/UBVWsnJ/7yF3WRvpsZJY73jPAyYXzJZ7ZX5xRq2D5UPAOsjE37qaTQcmNzbtPkgkqtBopDAG00DgDunUtsv5nch+dx48iOf4Qcfjvsczd4rhyl6aKdJWK0bUDE0I9EZfZOOIKQAtYx+xwUdShI7tbwj6eoVz5L1O29mvLE6AwmI1xhEeI+r27LZGrWoBgFAGiC7CRl9aBeWnlGw3NQk8V1dvcLOK54JisFTnDJQcpexLAtX12zO2nd7eKAHFZEpPETwk0OrMJzFIf9sBBB+O0++FhAvKOEN2dpIlJ4ieL2Rd/bSh7Pg0QLMMG8cpcLjuCb/M+HIRJH/BScnaL+zmGcPQlBPJuzcyWyq0SySJgMMvn7Fy4vqHmX1H+FcDsXb+wPCI3oqWq8JhVwGL0zSor9TElu2CzQeAVSFkXyuk1oWPHcETR1mvhUF1jBDhxGvM5SgpEt/1AdZPVVgoSqxOx00hRQcxu1na7YA44TJ1SPUYGXV8VVqBEBBTnNTlHg2sjXG/BQK3gvzZNXg9NCch+ZDJvL8j0p3If+SkIJ18wXq/L48Pacq9+MuvG82gkaIMWqj043CQ7IMGFkAVX7yQ2ko+G4Rfy7tUntlVGlHbZwEDvNvFrd8gjdzXiZsdzOK2g9ISmkpq6ApSkeUA7xmPr6x5tJWEg74pjiuBLk0gY0GQj3YsUCAX1wpuTH7aIB6dL1Cmv7FmVzdRdoS7cuc2Y+bna/WfUTPQAKhWfh6w2BP24m2/VqrPOr5aYuvRTsiF+
 J+nxRBal
 wgC3UHfFC7fJPiPFun3FLMegCqvrAprKd5EJBWn5cNUOhNTjPyPAZtGFtWFOPnWA2A+7PEUfD0oR2E4Xd4k8IkZeBcbV8//sTYf6fSo5Pym1riyMHzisAZrLopIlhlu0kAYoU8QUuxmByaBOwTpvGG+ZsJAwS+6o+n0kvwhFuOLBeYkSRiQ41oqKJi6J1KB3VXNDb2UHfYYhktV1P9dWra/KtplUWj3GP/tQ7v+kJp1/Jk9+K5Cr4zB3lf1T6zrFuE/+ehIMfnDJH/9u0k+VFG93fELiT71SMtOt6F19dWMHtrEdryS+j/K+KvxpqCVcYJGywCsD2/gRLVgUQXUUDGDekJHitNG8GlZ5gM476lluhagBc/8ET0qGYhF1fwQLdqfUyT6jlpT1AUTkgQYCjmea4uJtoLZnkmoAbmtQ2+XoFs1JqklxrWaNwgzXSSpyfB4eq5sl89112KJs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: liujinlong <liujinlong@kylinos.cn>

On 32-bit, damon_age_for_new_attrs() multiplies age by aggr_interval
in unsigned long, which overflows after about 72 minutes of monitoring
with default intervals, producing incorrect age values when monitoring
attributes change.  damon_get_intervals_score() multiplies sz_region
by aggr_samples in the same way, overflowing with regions larger than
about 200 MB under default intervals, producing incorrect scores for
interval auto-tuning.

Use div64_u64 and u64 intermediates for both calculations.

Fixes: 2f5bef5a590b ("mm/damon/core: update monitoring results for new monitoring attributes")
Fixes: f04b0fedbe71 ("mm/damon/core: implement intervals auto-tuning")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index a1ac9cd65c33..f02b988b0845 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -991,7 +991,8 @@ static bool damon_attrs_equals(const struct damon_attrs *attrs1,
 static unsigned int damon_age_for_new_attrs(unsigned int age,
 		struct damon_attrs *old_attrs, struct damon_attrs *new_attrs)
 {
-	return age * old_attrs->aggr_interval / new_attrs->aggr_interval;
+	return div64_u64((u64)age * old_attrs->aggr_interval,
+			new_attrs->aggr_interval);
 }
 
 /* convert sample ratio in bp (per 10,000) to count */
@@ -2379,15 +2380,16 @@ static unsigned long damon_get_intervals_score(struct damon_ctx *c)
 {
 	struct damon_target *t;
 	struct damon_region *r;
-	unsigned long sz_region, max_access_events = 0, access_events = 0;
-	unsigned long target_access_events;
+	unsigned long sz_region;
+	u64 max_access_events = 0, access_events = 0;
+	u64 target_access_events;
 	unsigned long goal_bp = c->attrs.intervals_goal.access_bp;
 
 	damon_for_each_target(t, c) {
 		damon_for_each_region(r, t) {
 			sz_region = damon_sz_region(r);
-			max_access_events += sz_region * c->attrs.aggr_samples;
-			access_events += sz_region * r->nr_accesses;
+			max_access_events += (u64)sz_region * c->attrs.aggr_samples;
+			access_events += (u64)sz_region * r->nr_accesses;
 		}
 	}
 	target_access_events = max_access_events * goal_bp / 10000;
-- 
2.25.1


