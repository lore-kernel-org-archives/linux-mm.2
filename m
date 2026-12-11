Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14A3A606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GC9pkJUT
Received: by kanga.kvack.org (Postfix)
	id 2B8FC6B05BA; Thu, 10 Dec 2026 22:09:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 292A26B05BC; Thu, 10 Dec 2026 22:09:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 170A66B05BA; Thu, 10 Dec 2026 22:09:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DFF6B6B05BA
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:09:49 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 61DEB1C4309
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:09:49 +0000 (UTC)
X-FDA: 85530222498.01.ACA8B24
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	by imf30.hostedemail.com (Postfix) with ESMTP id 9A4758000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:09:46 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=GC9pkJUT;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf30.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.3 as permitted sender) smtp.mailfrom=liujinlong176@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796958587;
	b=QQBlV8+0av9+PT6Ia/xlF8hUO2GQShov2cHR6CTezUcmmGmjwH8nYVponsny+HSuotgzW4
	zeP0dQ2Zr6TxqCSB0fWIfHGLYAdf2eoG+kiV5xdwKCfupAJQiZtTVuwZDggsQps2WWo0qG
	92GRXaDANZv45KOcBCcZZbHDq6ECjck=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796958587;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vOSvkavirfzQiaW4hRMUYYPg1/1B5J8b0xYs2jgkvtE=;
	b=OFQQUzDHWCgK3O1Q2Zc5zTO1Ru3+SGQx/S6ELwZXW7D6i5mpDFH15CoM1SJ+UQ/uRztnN9
	RDhZN5K2yAsuG0DwIChaqkRX7JOKUvQirAG5rxa2mAncyFsaJtyjQXIOPSBTvN6zXtMZAc
	w4rgXBn2dEeQ9pfXqQ9j7eiTxX4bgKw=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=GC9pkJUT;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf30.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.3 as permitted sender) smtp.mailfrom=liujinlong176@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=vO
	SvkavirfzQiaW4hRMUYYPg1/1B5J8b0xYs2jgkvtE=; b=GC9pkJUTdlG/a87dZk
	hd9GOFHJn2gqHQ0D4rQIVXeFwzejiJAIoUYUMPtjKcrmzQTv367k5fDzQgAmEbSD
	zTXK8lv2FQUzf5+T1YLBEza1h0BdtbCVi7DNqqhjMqP9KDBGHQExk3CfVrYUWaKM
	P92CT+KRJ2ViBRIMJqFCvbyc0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD339ddaRtr4znhOw--.27094S5;
	Fri, 11 Dec 2026 11:09:38 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v3 3/5] mm/damon/core: fix 32-bit overflow in nr_accesses weighted average
Date: Fri, 11 Dec 2026 11:09:12 +0800
Message-Id: <20261211030914.2026084-4-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211030914.2026084-1-liujinlong176@163.com>
References: <20261211030914.2026084-1-liujinlong176@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD339ddaRtr4znhOw--.27094S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7KryrZF43uw1kZry8Xw4kXrb_yoW8Jw1Dpa
	n3tw1j9F42qF9rZa10ya47XF1qk39xGr47uayFkr1UAFsIgw1jgFyxWa4jkrnFvFWxGa43
	ur97KFyDGFyvvr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jXdbbUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5xIYK2sbaXLn0gAA3Y
X-Stat-Signature: ja3nsourtw9heumgaw57qzhj1g1y6rc1
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 9A4758000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1796958586-773858
X-HE-Meta: U2FsdGVkX1/499ORhd1IaJcVoiDiJpKrus3sdqKyJO1QioY9vCUH+vNHdoKtp61Qvq6khHaXvSGoLtL1VLXk8FqYjFbFKSPnOvRJs/2DqxRkRzSW2KognADrB5yShuB2QheyKsA3yuAu9C6H4CEHwK8BgQqAmfOzAK4WdQ0RG3/Cb66k08Lub/9s9ht1BXAAlFvSjXKooXtGd9TD64Qs8URbbuJIgHISeDzyXxK7v2KJt30q+BTQ7kHrKxSh2Hzijam4g6w2P4BsNsfkvl8S25pB/eXfW963kfIB+EwZgUl0TV7gPFzBWmiMM/7MH7uHUFgx9StVf5XprTnLSpTOigHayucsT8nVHT8Z/eBTrXhShKOkY5AL9uvNL+6h7VNpV4Lxlmg8t6NXXWOhQEzNW7BrsqNnumLdb6ywlwmybq0cxbuGqCMF9t7cskNtYA/UqtTIrhJhP8uJiGgR6WbNk4CFklw8WUWvaT62KjoY7Kq+W48g2RDmjp2A8zrJo5zmfCH6tDdKyI0UusX9ilGMfR2RYJ765rdZwG8zXpCdjX1xSuzK3HZbou5kCdBqIk+aqd4uNhFvBtJJY6nMSC7I1wt3LSYVa97XmvSXC591W9HLrGd39XZH0A0QHcBK3uJBIyWnDA0xkJSJmpkC64UNTDLFDy9umqlTgxCpQUIFbWp/LC9+dOxp5+KEy06L4zjHWQYldcBSIDT5BwLaAnLcC2XOmL/dAV0/wbZjVVBlmKOEYTkX6u7QdgVkkguenYVGXJayOfuYR2YHklHBYJiFM/e66gA4W8OxMzeHkQHijbSub02XhFRJVLf18p+lBijDn8gqMjmF+Jc7cvtHV6huVJ0UI1OWxVUlrhXHxO9q8guOCy0HsC3YBdgLqQO75uZbefnL0aILFkvYZ7Rc9HG54xqvINPtdQRoGYxjU267NMgqtYsd3sheqILPf6+OOKuVNE5Ib/lIoJ6IsTbP0nY
 q2hEGgje
 zW6YLjTaOIVOnzXfCe3vOMcggtOV/zf91n+qbOVwJZDK7QdsAFNnpDmpQ2HVY+Cq7hCU60HdgXwc/7dL1s86p0YOOvuEahNVmAW9MMhGVs8Wkot0o8cjZfvx1HUF3FA68ck/FNApCfvL1XDViVkVgsch9lAYBKaekAqSVPAOwzuQQMBYYJwvoGHx5Dfp48j32K4yHLEZebfE3E0+LAAHlHagtgrJ4TUDC61NnScBCZ/myC+/9uM5DaPeoEN3/lXO0HzFY5+9a+mMYwSV49t9qavYeNKIEzR3gnsKOnGWAsMmoSwvZYfJ3AVGECokg/baQESWzeFOArQsq1KdF95yGPCEYVeXM3JMwXQVetu9UIV221g6rvfgR8B3kBXKXeNvwE/ReGQ9oeMJ0VEcLxRcmENDoo+mZUt/kPnDqkbI5wY9xz6JE1nTl+hn0O1tvIefWWjAcuXyQ+Pw81F19iTjaumX6kPiKB0JAULex0e5rVR4qIpPfGyXFJ/OOjNP2WoVPueQS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: liujinlong <liujinlong@kylinos.cn>

damon_merge_two_regions() merges two adjacent regions and computes the
size-weighted average of their nr_accesses.  The multiplication is done
in unsigned long, which is 32 bits on 32-bit architectures, so the
product overflows once a region is larger than about 215 MB with the
default 20 samples per aggregation interval.

The wrapped sum gives the merged region a wrong access frequency, which
DAMOS schemes then use to decide which regions to target.

Use div64_u64() with u64 intermediates for the calculation.

Fixes: b9a6ac4e4ede ("mm/damon: adaptively adjust regions")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 101d2ccef462..ff323d74d3b1 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3708,8 +3708,8 @@ static void damon_merge_two_regions(struct damon_ctx *ctx,
 	int i;
 	struct damon_probe *p;
 
-	l->nr_accesses = (l->nr_accesses * sz_l + r->nr_accesses * sz_r) /
-			(sz_l + sz_r);
+	l->nr_accesses = div64_u64((u64)l->nr_accesses * sz_l +
+			(u64)r->nr_accesses * sz_r, sz_l + sz_r);
 	l->age = (l->age * sz_l + r->age * sz_r) / (sz_l + sz_r);
 	l->ar.end = r->ar.end;
 
-- 
2.25.1


