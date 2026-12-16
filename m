Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DBAD4606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 08:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=MDhMq6Df
Received: by kanga.kvack.org (Postfix)
	id B2CB66B05B2; Wed, 16 Dec 2026 03:47:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ADD5D6B05B3; Wed, 16 Dec 2026 03:47:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E4346B05BC; Wed, 16 Dec 2026 03:47:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7A7CE6B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:47:42 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 95850C0974
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:47:39 +0000 (UTC)
X-FDA: 85549217838.16.D84DACA
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	by imf27.hostedemail.com (Postfix) with ESMTP id 51BD340006
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:47:37 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=MDhMq6Df;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf27.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.111 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797410858;
	b=WxoTtBzwj99jcZZ86wfO2NUFwE89wHV9V7biXOCYBi+m7B2WkAs8vPEzxS6NqSD4hj9Gk7
	99lxFv7tRHq7U6b/bR5mpSu1NC3EM+1tYES7iUqfAhNoD21/SKJB507fItnYRntdYDmIOS
	I9PplMmHVTx+lV5Khi6VDqYRaNK7og8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797410858;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=0QIj6EId/HrY+hS2B3uF/HqcZJyNNxvNIVpMB0EuVkY=;
	b=nyA5ojD7o33IJP94RbRzxUfV6gQJOobQFLmI6rfodNxOFrAy/XzMtvfe3JtZVZDIMP07b5
	9q6p3OHWaIrsFQiVayfTPP0lm+sOOMrtd0ai1mm1zUPmokouyzM7Br7jiGWF3apz/RrUAX
	eB4+xyJvM/+YrLDJ/lnjSx+AX9TUH70=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=MDhMq6Df;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf27.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.111 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797410852; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=0QIj6EId/HrY+hS2B3uF/HqcZJyNNxvNIVpMB0EuVkY=;
 b=MDhMq6DfOjP98Z/o+K/3a3+fXCSdBdost/NLhHk11dB2gSsrJ2P+278TATPx7B4JarfBHn
 m7Gu/Rn8AsoiUsGtfTM6a2j5kNedHYljjM7vMEnL0yjWeuoIz/P1XHUn14BCuqC//qxpiN
 ExQK4JWte/dCtHG8ZXkGLwg4qDPkZEmlh0YYUrpFbb6GZv3yEsNwIHYYmb4xo11ew9uejk
 5hqtZdvxFM8p7bWZQODno25iQi02/aqnJ0Cov+MdT5Lbxgo0SD+0xbPZtES+HVXfYDAupu
 BA4zdFQctFEBMoHOiSOYMb5CRDv8eulKqhRa0gDEsGLdsI3imfAK9sLmkDycOA==
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Yu Zhao" <yuzhao@google.com>, "wang lian" <lianux.mm@gmail.com>, 
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
Date: Wed, 16 Dec 2026 16:47:11 +0800
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, 
	"Bo Zhang" <zhangbo56@xiaomi.com>
Message-Id: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Subject: [PATCH v3 0/2] mm/mglru: fix premature OOM under min_ttl_ms
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
X-Mailer: git-send-email 2.20.1
X-Lms-Return-Path: <lba+26b225022+ae3e87+kvack.org+liuxiang.277@bytedance.com>
X-Stat-Signature: fppj4dcagck1rm6nuzzhnxig1t9aqxex
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 51BD340006
X-Rspamd-Server: rspam07
X-HE-Tag: 1797410857-124758
X-HE-Meta: U2FsdGVkX185uCHEmC4/w0UxfXgliFC9WxzSbzQ2t4rMYlTyNNYzMGLqyupPBa93lr3vngKqBV/sbc2BKSuMBQmCC67GA3+OrDJoeyR8zqnIleXzd4vSu2g7gPPA3lyTWyEyuYKGQn44rc7X5i0/3nQ0x7j+rlFueA5AzkoFamllrj/b4D6ptKHEDrhyPC85mwux8tzcRpkL9bsyCssTxLkfN9a+8DPhi7HF9NT5NbovcA2a9u5/FQtiVdppxitbci8DveHUc5e7trghZ76diD2c60Y0DDc+bjFRvUOlkxw/bcKpmY58oPeFs4EA1n2ShBq8iWX6svDO81k8k0BfrKFQg/Gzh6mr7rviQW0bOyN7TKAbD+kCtMDS+u2wRjF7vCIU1F5o01XXVwB1e0zwgEGL9K1RvNlnfW/IKZHwck9XfAQc5p8QIzJFNxH9dLB1XxLV/rI8VVkH2fNckyfrGzSxT8nXd1ZktoyFtsLrGhaQl6HQsmncaMnPM2Ix3A//wFUDJtm/fENe8+wDqCFZYAq98sCIZPUobygvhkath6bjy5QmGrN9fLoRamOwUA+yoNKBj54AjK385GXderJvaHotet5q4cfCKyiCkJF85yrQYxR7u25C5kW09iVPjpu07ov0C9p/2Ue/XhJT+i6zyclePuIijDgoV0f9TEGOOg6PqsQKTJIkja3tkHEBxynp5H5i7ZoNGBkXxBzTDQ881yVVyzVjTDxLlXs2L73JXnAckEcG7iETRImSM43LnGi9AF1XnJRWpn0gwNi/8HEizH0NW0n8Gq8cnJk9n8nQLFqc/AXW0WHWc85JI8BENht8tQRav1Owzs426AD5ajnTPw3iSFSgGL6SYznTzlnWv0SU15UvzXJv7YbcXo+6wWijoBqzHHGef4V29VcW62dCMT52ZajVx12LAunrwOyyGqaW8HO1s28U+cMIU4C7yKAldcKxkiWoFXXxhDsP32R
 JVJ+vGBx
 fzhFHHqkfj/6AVgXrnIUSQzmK7ShLNzQP3QWhRcZn3CmTF9osd/1Z2o7m4tFwOO7dwuk7afZTahbZ5nFNkm4yUlmW6HW5FjY1RunyPzO+4vDnMG8t92xqEAe79N0TkTTD/wqT/Ihtl5/ABajZpTRmhI8Ew5EogtJcVqAp1SstiQtLNw9C/ELySJ4824r/8XSL1uOFU/KabIhua8Dz1279S0Eqf1fFvi+83HkW38FCJ64drE/sxYlntyOZNKSBfhrv3NmyPgE2CcOUgxOSABiHRTFQeLLyMSdZHvmIPprnEgVMagUkzQj0q52NlcKJbsm4API90ETMpqsLepW+973bRmLr36HhURPrC+rRNr7+sQ2wS7PyIxrO1IlnQgbqL2O6UcdE4OY81xOICYZY2Vszmway9or/Z5RiG3L5lolDZIYlznMkn/v6WGoUTW6feNg7zE6YTgClphT4ZDLCac/GDvAes/A9JhL8OdvJyEU1F1iT/92uHbvZc7yLG9SjPKJb9JejqotQLJPe/1tYi82fM2ETS2Z/znRI23M5gv3O4Yx+xwry1QE6UutV/Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes premature OOM kills in lru_gen_age_node() when
min_ttl_ms is enabled, following the discussion with Barry Song and
Bo Zhang [1] and review feedback on v1 [2] and v2 [3].

Overview:

- Patch 1 skips lru_gen_age_node() during boosted reclaim
  (!sc->may_writepage || !sc->may_unmap), mirroring
  lru_gen_shrink_node().  Otherwise, because sc->may_swap is cleared
  during boosted reclaim, anon-heavy workloads with few file folios can
  hit a false OOM even while the node is balanced above WMARK_HIGH.
- Patch 2 caps the priority passed to lruvec_is_sizable() inside
  lruvec_is_reclaimable() at min(sc->priority, DEF_PRIORITY / 2) and
  drops the now-redundant set_initial_priority() call from
  lru_gen_age_node().  This lowers the first-pass per-memcg floor from
  16 MiB (1 << 12) to 256 KiB (1 << 6) to avoid premature OOM across
  many small memcgs, while naturally avoiding Sashiko's 1-page residual
  issue and preventing tiny idle cgroups from aggregating to suppress
  min_ttl OOM.

Changes since v2 [3]:
- Squashed v2 patch 2/3 (drop set_initial_priority() from
  lru_gen_age_node()) into patch 2/2 (cap priority in
  lruvec_is_reclaimable()) per Barry Song and Sashiko to preserve
  bisectability on pass 2+.
- Kept the existing 2-tab indentation on lruvec_is_sizable()'s second
  parameter line per Barry Song's nit.
- Added Acked-by from Barry Song to patch 2/2.

Changes since v1 [2]:
- Patch 1: carried Reviewed-by from Barry Song, added Sashiko
  Reported-by/Closes tags, and quoted the relevant Sashiko bug report.
- Patch 2: switched from node-level summing to capping priority at
  min(sc->priority, DEF_PRIORITY / 2) per Barry Song, and added Sashiko
  Reported-by/Closes tags.

Out of scope: per-memcg min_ttl enforcement during reclaim (the first
issue noted in commit "mm/mglru: restrict eviction accounting to
eligible zones") and high-order (sc->order != 0) OOM handling.

Testing (512 MiB QEMU VM, MGLRU enabled, plus W=1 builds with
CONFIG_MEMCG=y/n and CONFIG_LRU_GEN=y/n):

- Many small memcgs (72->176 memcgs, <= 4 MiB clean ext4 file cache
  each, min_ttl_ms=1000, boost=0):
    baseline: OOM-killed reader at group 110 (oom_kill=1)
    patched:  completed all 176 groups, reclaimed 62,150 pages
              (oom_kill=0)
- Protected memcg (one memcg holding 160 MiB of expired file cache below
  memory.min=220M, alongside an unprotected young pressure memcg,
  min_ttl_ms=20000):
    patched: kswapd OOM-killed the unprotected memcg while the 160 MiB
    protected cache remained intact byte-for-byte
- Boosted reclaim (512 MiB swap, ~270 MiB of expired anon pages,
  < 64 file pages, ~172 MiB free well above the ~10 MiB high watermark,
  ~6 MiB watermark boost, min_ttl_ms=10000):
    without patch 1 (patch 2 only): kswapd OOM-killed the anon workload
    during boost
    with this series: 11 boosted rounds returned early without memcg
    walk or OOM
- 70 x 1-page expired memcgs (70 expired memcgs holding 1 file page
  each -- 70 pages total >= MIN_LRU_BATCH, each below 64 pages --
  alongside a young pressure memcg allocating anon memory,
  min_ttl_ms=10000):
    patched: kswapd still triggered OOM on the young pressure memcg
- Empty/tiny expired memcgs (20 expired memcgs totaling 11 file pages,
  or 20 empty expired memcgs, alongside a young pressure memcg,
  min_ttl_ms=10000):
    patched: kswapd triggered OOM as expected

[1] https://lore.kernel.org/linux-mm/20261203160122.1562883-1-liuxiang.277@bytedance.com/
[2] https://lore.kernel.org/linux-mm/20261209143133.4163015-1-liuxiang.277@bytedance.com/
[3] https://lore.kernel.org/linux-mm/20261215131554.799168-1-liuxiang.277@bytedance.com/

Xiang Liu (2):
  mm/mglru: skip lru_gen_age_node() during boosted reclaim
  mm/mglru: cap priority in lruvec_is_reclaimable()

 mm/vmscan.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)


base-commit: edb1ba61d5cb8543fbb3f23d745a5a87c0530ba3
-- 
2.20.1

