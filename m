Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2262606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 01:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=UOPudlsv
Received: by kanga.kvack.org (Postfix)
	id C76956B05F9; Wed,  9 Dec 2026 20:36:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C273C6B05FB; Wed,  9 Dec 2026 20:36:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B3C576B05FC; Wed,  9 Dec 2026 20:36:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9587C6B05F9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:36:59 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2D0CE8060A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:36:59 +0000 (UTC)
X-FDA: 85526359758.04.D3142F9
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	by imf31.hostedemail.com (Postfix) with ESMTP id 8405120005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:36:56 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=UOPudlsv;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf31.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.118 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796866617;
	b=FjB3VoQx7jKVhws/z1E0M6J03WOERWmrmjoszL0MVYZArhKcrmwfljORDLs2be+QgzRsBj
	RDPEdeIhYkDlfNhCcBF1CHyFIazdN1blsgG3cGHwdoNxTQfYr5LeQhBwNDRcCO4GzB+L2t
	PDZK1cQ/5seyx6K2AEUHHQaUm7HjyR4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796866617;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xDZP9jSweaoSzG/v0/TJaegKwa5PqIykF9rUuYJTruM=;
	b=fRjFZPxGWEeAxJt7d60Fis+eFsTxy/5ZgopNUqO87q9CjlxINoK8i48YQ2F3vwb2d9O9d/
	YU8B5HSo8p8Uy+gXWIJEIAQUzjFQD01aVnAlImNwIJnqwoQ8mqhNR1NvpXMlVzFCeLl48A
	Atzn1fdQP7cTVyCKqUz0rC6NP8W7ZLw=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=UOPudlsv;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf31.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.118 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796866614; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=xDZP9jSweaoSzG/v0/TJaegKwa5PqIykF9rUuYJTruM=;
	b=UOPudlsvvbFp+qhqMUFxaLxCKuWxYpx4XV/NzluA9u0aQbdkQAlvRl1TCrEtPjRU/zl9Tzop8CRa1/Vsbk3vbwFN95ooEBvhwCPwnwBuWPSDEeOgjCD2WPt37dzCjaefFFX9HXondExXtIVouvSLR+ri6iE97cLPM2WReR/HuTg=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R481e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XGuxuoQ_1796866609;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGuxuoQ_1796866609 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 09:36:51 +0800
From: Baolin Wang <baolin.wang@linux.alibaba.com>
To: akpm@linux-foundation.org,
	david@kernel.org,
	hughd@google.com
Cc: chrisl@kernel.org,
	kasong@tencent.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	azpijr@gmail.com,
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/4] mm: shmem: exclude swapin-error markers from swap usage
Date: Thu, 10 Dec 2026 09:36:34 +0800
Message-ID: <9ea54b1c2a78ce837f6f48f0f21667216e913a81.1796866196.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796866196.git.baolin.wang@linux.alibaba.com>
References: <cover.1796866196.git.baolin.wang@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 8405120005
X-Stat-Signature: ob9imcrrgkdcdiy4z7gf8jiihw7ue6jk
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796866616-584977
X-HE-Meta: U2FsdGVkX1+VfBRjG5B21yMloQxueQrkbkx/J0yBZXyf5dKr26XjSyVV+uGfWeM7JYLZ2yKPOYWKbd+Yepzes5ycBXnqeayed5keKeYWXX9JT0CmUCXzgPalcZiNN7UqYEt4ixMYxxQ91A5g+1Qvep5Y5SzvD4f4GJHOA0TPMfpWFE6/lgBRL0pUASoJjYS/TbGwmKfLEQieovUSrb1INmV55VUIVIyFTznytgcqHFri3xbFLH0WY7BiJZXWDwy4F4L5XyTaojeY/IH/KQpw3gtaUTRoFDjefFyY99KOjPXwZjQ3gJuGQ7CCv1AxOMh0SBF2rJylqEeCcbhfwokKJwAewW7M7BDO0rxDnCzJB8odvecHucloJPf21zfQUf0+QHxDXUPRiU/eW42NrOReq8bGL6k0NNRh2D1A+34+FAngztyQudG+bJ6Jj0e9FduF6IRut9+7V7PF4OyLWLFbUr/qCeWNs0rQ7M2My0PughnDHT5c48kLYgpOBVp2ojhBcsAojxYX6YqeP1rK098U6iOVlwQwJ8nuuWUtp1zURIk3+BGrYXwjx+V2LjntS1/OQpSMoCCrk3VBi5s7qqy8mX0kEdL+37hfp+G8qxxhQHCKolYyScS4PJ4U7Hm0X053LFewWPb0IW/1EjB8jg1d+upJn7YYf0ghvqtI0v9xQpKzoQVHw+QMqUDpb1jrkDndSpQnn36njWRDX+w6THVkWT5tCZfECO9EwLkRp2KUE4mWWJ6Zn22FCGMevCAxPqdSaoyoICuaJfNZc1mcAIVwNe/Cmas22VhsP56ytky8akfR+Z3odU9v5RMHz3QQgIiBPp5NnmuTmbTUt2yi+AGeCUf9yQ+HdR2O7z4zaf29GYDARi0oIbN5sj8SdAFP9Gg1pfJI7mZHXjO+w54wQXSe2a/rj9TWUZKplqVOczuRXJBU1rYE5llzqScBSjU2Yucm+eQVk7tvtbgZE/mlBQ2
 nr/wrn4l
 rdmbcMyO7CykPOvjwtyhvTziOU/Sb3PTsxh7bqBKztaMu68sCP63rC/in65ZKpJu7bykXZU0ShpmJg5OULncnbAUDfi1kpmS4qs9TLUoSngp+KZJgwbMgfGJj0sW5nY4Ay1Jifs1jzWE72KiSUImz5y6c6laudF+4hC77A94HJDQ1Hw0QU/o7c37AOnBsysu3yPWFY6F1i6f+vneFtj/f/8Iv9C6NKemGggvKevY+auAkX8uJSCpp4VqcDZumC4Y+6+HqwkxMLiwXYk2Nxn/FNIL6QZT8/j8eGgyDDdPm7d+uD5UQ5+WkJI3Vsm4pQe6oud6kUuNJlHuUCKE/bPYosO/vQnh8BnKRtbJmcZnoxr4LVV+4kOG5/eeiqZh89A+nswYUsxrforvhbcsEDhb4P1JPlPe9t0cvfdEN22TxCFqAy2sqh1kApnS8abn+fC8LON6/lhi1R4+VYfCbfBzdoxxy8G9rAJ5P6vBnEsfDySS2shqxnhSTfBWe9QFGEZ9O/mjO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

shmem_partial_swap_usage() counts all XArray value entries as swapped
pages. This includes swapin-error markers, whose swap slots have already
been freed, inflating the swap usage reported by smaps and smaps_rollup.

Count only values representing real swap entries with softleaf_is_swap().

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-4cc5f131-bf0e-4e62-ba50-77624c312f3b
Fixes: 6cec2b95dadf ("mm/shmem: fix infinite loop when swap in shmem error at swapoff time")
Reviewed-by: Nhat Pham <nphamcs@gmail.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
 mm/shmem.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 3fa0e7c3f21a..40fa7e3e507f 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -1286,7 +1286,8 @@ unsigned long shmem_partial_swap_usage(struct address_space *mapping,
 			continue;
 
 		/* Account only clamped range as swapped. */
-		if (xa_is_value(folio))
+		if (xa_is_value(folio) &&
+		    softleaf_is_swap(radix_to_swp_entry(folio)))
 			swapped += last - first + 1;
 		if (last == max)
 			break;
-- 
2.47.3


