Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3BC96606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 13:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z/t9KHhK
Received: by kanga.kvack.org (Postfix)
	id D3C916B05B5; Wed, 16 Dec 2026 08:34:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CED366B05B6; Wed, 16 Dec 2026 08:34:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BB5996B05B7; Wed, 16 Dec 2026 08:34:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 809C36B05B5
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:34:45 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D02751A09B5
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:34:44 +0000 (UTC)
X-FDA: 85549941288.09.714BB90
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	by imf20.hostedemail.com (Postfix) with ESMTP id E79171C001D
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:34:42 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="z/t9KHhK";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.177 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797428083;
	b=gAVMFboIgfGS5jyspETotqUg+7679ZvkO0TLTHlPcF2iw8fOY3lXfRLNfI7Lqg+AniZbCP
	kE4ZyIUARim/dYedi83L9Qm4MDv/nR/mzeu7Km3W9XvIvb1pWpGl6AayfTMQ2njd2Ak3uP
	5B3GGK+XRs6CgRiCHBw+epvV/vnGUbk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797428083;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EfrIik9EjcdNbyeE0xd1jKU9E9LD6XvkAOa3M1qKqVI=;
	b=0zAPVTW4C6hWBuKG4tY4M3BEp2f1eYSi/9M2UlAG2nPtyJB/A6VNFdbLLcoz+Mzv6WHDws
	soZEpz/cuF1U8Xxi9XL5z+giHSCwS5kMGu0kMb/9WA0HBPQZvURZmnL+2guuETe4CcP5C6
	CHIxryicKEMHO0Xn0fPsmV5Eus5AlHo=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="z/t9KHhK";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.177 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-53644b28706so22474391cf.3
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797428082; x=1798032882; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EfrIik9EjcdNbyeE0xd1jKU9E9LD6XvkAOa3M1qKqVI=;
        b=z/t9KHhKEddUUJIx9ZH8Lg91E2w3jhrFDrJy5FFiqrDrapE0p8vDL28KRd9YhCTv7e
         6CX+NsSLZsom+f6VC/4r8Vsaysx8q43WhPjry7gUO3+VGZUYpx/jLjJRz37ycMnBwx/j
         Ch9kpc69pMLkISFMCpVceZGYG75a8cjwwmqArZMAYGFdI0WYkadjNkqUg3twbqBLuv8o
         AU+Zlc4QqldHOPVodlHqL4eQaLj7nNfu5jWbpZLsiWEL7sK061pHtT8DVOLCIXshivIU
         8yVqsNgFScTTnK6FIeVeTuuGuptRNkcomj1jyDKOwRGBUXLD7jyD/+QjXXroS6EjFYzQ
         xqzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428082; x=1798032882;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EfrIik9EjcdNbyeE0xd1jKU9E9LD6XvkAOa3M1qKqVI=;
        b=TfMMkIpcT3BQdm5eRezUGkRKg+KosDd5zV9oK8RdbidATDPzqgQD0BFyzRsi4v8dXm
         /9Wb3ynEUTEnzD48Omp/48sIM6/+IPR3BOMr40luZcnBazzy5kTt4Wf6jVvycKIMeqha
         SEFy5Z6Zhz8EVFSDDzO40gMS6Sno3syotP95ZKhfVOAhEEkA/HrX6hhgyadGO9bwNVty
         sRXMshrCzlvdemXc0iGqZnWQ0S47BO8VGxVBRWL5ePbNKnB5MOvNoCOOoAplymTeURty
         uAczkhTvXAaTCOw1NgCh8hPgdCc7RokgvjjCH9Y5tXw4GChNQuMcRU/7utbX8juf7FLV
         lK2Q==
X-Forwarded-Encrypted: i=1; AL+hErE0yoJkyaiXOZleePKajTbs65B8Q/Zkdf2yuSYpf02RW06Gg4K/i8NSgMIjBoqwmQvlalcncP1TFw==@kvack.org
X-Gm-Message-State: AB4q+uEf1dESG4brMTe4fVEUJqofxx1LtkCE2yNl2icmvK+FWTz8+Wbi
	PQV62krVqaI2U+vefuDOa/5rbMvbK7c0gOQlEvlSd5PW7xxFomIqz0Zd
X-Gm-Gg: AZFdTZd/bBYwaFWH0Y1xHsqulQHKOckt+CFsNM9O1f6CCjqCclP2Iv8otYBDW4ptUZB
	+v1+ZOlvPNPcZB2e6WPNqQlt3InqCu0rkxX6+VUaKixjSg5dJK93ft1oJUHhzerRNDbkYm9vjkW
	Zd/S0pCfSakTNbAk+O+eUA/xpzyYxs0bONdwa4iuoOckbLZa/+8UYg9ejjttuDbdBWf5VvnhZb7
	PWa25duuUMaItxuSou+D1oLzIXbS1eH0wC3JkTPKF1C4ekWsf4zi/u9lZgEKBZI114ziozhkt/9
	HxLmyAtRwqc61zXonuKbkmGIENIBWd1J13L468/chcWBjGw7AhU6gQo2E2CHq9akPH0EMCaaYQd
	fn2A6mLy8W61/u7kZBFYhYtWfo89VvIQegKPZI1SZKV0BLPRXzVCtIWExyyIbLpTZbAJ7dd9DLh
	+qaOfvK6Yb5Qfr0TO1bpya8b23k2t/IeIdjmAEJNBk/EffIoX43tSb1a8ccyjwwnNXBUyqutiiu
	Cg7ycJeeiwZCGeNfjwbCe07/TeQqOS+9JKt+DeSkKU4VjunXpu3cQvXheAd02toxzY+GPsO7684
	sX1/AKVjooVwenUK8B0H/DMqfmmCy+vSp4AlD+M2xZXpZ7v0j4dD/n9ZnZ5+flE1XdPOWt01sLE
	yWxDlzw==
X-Received: by 2002:a05:622a:4086:b0:560:2f37:ca25 with SMTP id d75a77b69052e-5603dddac3bmr46802411cf.44.1797428082143;
        Wed, 16 Dec 2026 05:34:42 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:58::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09dd98sm19490081cf.10.2026.12.16.05.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:34:41 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Shakeel Butt <shakeel.butt@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v2 1/2] mm/swap: make swap table allocation more reliable for defrag_mode
Date: Wed, 16 Dec 2026 05:34:38 -0800
Message-ID: <20261216133440.3663947-2-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261216133440.3663947-1-joshua.hahnjy@gmail.com>
References: <20261216133440.3663947-1-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: E79171C001D
X-Stat-Signature: 5y6zm1mbgpwpobdcdcqzztg7dqt95uzn
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797428082-959820
X-HE-Meta: U2FsdGVkX1+qNv2SyK2l+Y3Mz5eL2QP6ioHtbAyc+73mZTOh+oiAk5wITo/fWkQit8bYBa4zbMhEqHExL88Jq+KJJBoEDjU4R+kyl5nPnFSVPhfMLcSoWIj6m0gbNoEOZexwl6ajHRXlRjZoAT/ESBSyx2gna6dgyeFN/9yb8QTlR2wTUK9ZkfZxaO1WuL74p5YTLicUrYPPSq8qbvmA8bnA477JGD5kt4IhMQwOzOru+SZjtIPmjVK3M7Uehlja2DLBPYkmzIJcjN8Y78KlnTRwOfxlWiwW/HWnMCwiObvHMZcHctmu0qTzMNHgvI1vYhz750oNc8ZTac4ex+u4jyUx1AKTpcQTOxhxPCryT+KV3L7gIbk3IqSJlsPKjmrIpwF2cOaNN3ykIdqoEGjGPnI4pVRjMKmRj9xZjw/b2y7Y56IB3WFrzMOsXNpbSrP2R74KC7T01JD0/wuKnD1cb1Jv9xv2eQeZ8l5XU7gR+HBs8OkQg0lYIe4oZ1/D9vYVX6fyehEHU9kq6IPR+L4Skma8dImLoyFS+ja1UMS+iuKVmpkaP05prDhazXt3WItJ7rWCwNA07og6JxflRrp8VmpWFb60rYhMjzJ+t5r6OMGU2/jYNmsvVIyaxECZB4hb8mNLcAoPauUq5QphiKVHHNn3pOZuY+5kNN0S/PTrXOAeIk97edAYP2ATpA3w9hmAXqjr/EvZotbean4nP59SsTg7+Dpd+PsNv4VJeeWPTYnSh0hhKGB010DmgXG7WpNaWt70N6SK9PUtyqUX3YqMhj7tqfMsrqfBb1p8IchrW9vZvN8HeoI2joLArOH1kOb5FHr0NM5NW3UTM+vTHMmfo7EhjkRWOlxZ2imsQYKIPiWhcTCzXkPSHOF+gzukEND3l3ZNDydsAh+s+8ROYY4419pJpOCcUGgsszFLwrPNPvo8KwoEoEMAAdmSaP9+5arWCeTFfSnNaRn+usgnGoH
 sfHUWKiL
 +DeJlHGamU9KySW0I3vmeN9jgEwZGr+vyDpfbjt6RCs7GJC2p8QEo7o2l7EedJHXZ0F3cPPgpsqMQbQYbTf2zNhhlOic9PcTBJwa/Kx6YoM0hssnBYi/q0IeZQsREh8xELbsaboSM6SsThH6qbc9duuA0TQbeqBngQQyjQgU2aUk1rx5enOXG0gd0r+5bQAtzy2Ebp743I485gBO/g5DJmhedtX5c8bJ1txd+0GvQGi/BMwj5H3Gyfvsrrh0vma05tLa+kQuQHBn2zrZJzPlh4wqBtGqj5KAVarGRYMOvP+4P0DDv/Q7/T9XPNgo2tENkrxagv75/Nqm0oBGFA8XxV+wTxEPxE33/doOr4ReklCUBB4hDpOMfeuLPrKqJr2xtKDFrPIxIrQGa8s6hIqsO1xV7wvitWGhQmzunH1M+0prJJ3GwMq1tCX+CLlFYZxgFIhBCMBtHj7TF6tbNh0sHBIwr0FhfWibLWc24c82adbhN2TxsYD38DMY87F94k6yS0p7wKjb0XNb72YESYV+1AElvxzVii70neYEmrSSY7oUr/pZMcMs73xpdRmmDCi5JZsHokcc2fDMFB4SIouQWIiYsa1CkQLYtFszhUtugsSe8c6bm6ZyX9HOUqN5IePpYV9rH9g2l8XJuMnoE199bv2GAI97Z2sksEOhSMREZWJx2rObmfzuM7ohGYmPZN7dr0fPb881mchotnngy4RfP9qCekxTwVyB6sTokOOETW5eNLjFuAxRHA8fBip2OQY3EDkWeit2N+bC3tPA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 4c0ed883e051 ("mm/page_alloc: fix defrag_mode for
non-reclaimable allocations"), allocations under vm.defrag_mode=1
that can't reclaim can only fall back to other migratetypes if they pass
__GFP_KSWAPD_RECLAIM. Because swap_cluster_populate() doesn't pass the
flag in its atomic attempt, it just fails whenever there are no free
unmovable pages and no free pageblock to claim, even when there is
plenty of free memory that can serve the allocation request.

Use GFP_ATOMIC instead of __GFP_HIGH for the atomic attempt, so that it
wakes kswapd and can fall back to other migratetypes under defrag_mode.
Keep __GFP_NOMEMALLOC though, so its watermark doesn't change.

In a VM with vm.defrag_mode=1, atomic attempt failure rate across 6M
attempts was 99.7% without this patch, and was 0.005% across 20k
attempts with this patch.

Fixes: 07adc4cf1ecd ("mm, swap: implement dynamic allocation of swap table")
Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/swapfile.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 29a53951b6283..778483e133bf2 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -587,7 +587,7 @@ swap_cluster_populate(struct swap_info_struct *si,
 		lockdep_assert_held(&si->global_cluster_lock);
 	lockdep_assert_held(&ci->lock);
 
-	if (!swap_cluster_alloc_table(si, ci, __GFP_HIGH | __GFP_NOMEMALLOC |
+	if (!swap_cluster_alloc_table(si, ci, GFP_ATOMIC | __GFP_NOMEMALLOC |
 					      __GFP_NOWARN, true))
 		return ci;
 
-- 
2.53.1-Meta


