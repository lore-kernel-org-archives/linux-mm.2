Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3FF7E606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=m0/9FWAV
Received: by kanga.kvack.org (Postfix)
	id 537256B05B6; Wed,  2 Dec 2026 20:22:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 50E386B05B7; Wed,  2 Dec 2026 20:22:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 44C036B05B8; Wed,  2 Dec 2026 20:22:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2797E6B05B6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:22:28 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A9CE5120562
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:22:27 +0000 (UTC)
X-FDA: 85500921534.07.79AF980
Received: from mta0.migadu.com (out-32.mta0.migadu.com [91.218.175.32])
	by imf09.hostedemail.com (Postfix) with ESMTP id 8EC38140008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:22:25 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="m0/9FWAV";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.32 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796260946;
	b=wVdGqCwwBHrl6L/GUc2hGfWKqGsXtjVbIpvS9ogcPVLy/mtRFQP9nG3CX2k4WgcyJdLpLb
	V1WHdasjOGcmQB/dToEL8OLLRMvj2ODaY43MZWxELYt1DQ+PoExDET0NjEC0LBAjvwDSnw
	P/Dofv/k1Q3+dBz939Heg1gZru6USGE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796260946;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=e1H+By3Oiw19V/2GCo3OW52fsCAz30YeY4fU1KKozI8=;
	b=otRqUGvzCVsvIcHA76xw+jXm/ZzfExthV+ZjbI+frbn94HkLOvpLLE0skFjyM3HZpcT9lS
	ywropL2WuCvYrXDQVdk1/Fb6UITBaalwYU+8Bw8MHhMAhF0cPa0OV3sLhEE34M/TKRIylq
	MktbB+SntXCksLeNvSyolytcA338DQM=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="m0/9FWAV";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.32 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=YNwdruQC7gN66mJwwEhfhwflnfx8cOJtriARufOH9iY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796260944; v=1; x=1796865744;
 b=m0/9FWAVQ+u4zp27IyTMMVTV6553s83UNipbiQJLDwis6lN0iCVjzq0Vc/c/46zuGU/4N3da
 vXUe+JWOkSbhh49Yk/lr7oyhITZ4E8Zqp+SbqonDCK0tYAPiB69/TrdAFv6ELpeGKmXB/NBkzvI
 eoVIH8IQ3dlghHnG2WXTshkQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 49cf76f4fb87db95;
	Thu, 03 Dec 2026 01:22:24 +0000
X-Mizu-Trace-ID: 49cf76f4fb87db95
X-Migadu-Flow: FLOW_OUT
From: Ye Liu <ye.liu@linux.dev>
Subject: [PATCH 0/8] mm/vmalloc: assorted cleanups and minor fixes
Date: Thu, 03 Dec 2026 09:22:11 +0800
Message-Id: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAETEEGsC/x3M3QqDMAyG4VuRHK+wCvNntzKGpDGdgVql2WQg3
 vsyTz54Dr53B+UirHCvdii8icqSDf5SAU2YX+xkNEN9rRtv47YZU1pooMSYP+vgXegjjbFvu+b
 Wgf3WwlG+Z/PxNAdUdqFgpulfmlHfXOA4fv4ph5J8AAAA
X-Change-ID: 20261202-vmalloc_cleanup_1-b9fcdf978658
To: Andrew Morton <akpm@linux-foundation.org>, 
 Uladzislau Rezki <urezki@gmail.com>
Cc: linux-mm@kvack.org, Ye Liu <ye.liu@linux.dev>, 
 Ye Liu <liuye@kylinos.cn>
X-Mailer: b4 0.14.3
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 8EC38140008
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: j9r65pn7tjqrx7o34oqq5arta9f9satg
X-Rspam-User:
X-HE-Tag: 1796260945-850595
X-HE-Meta: U2FsdGVkX1/2IhZZ/6zEqefvmGTnHI+cRU71Ew7WYZAtsJdDUFm7HvfW2d9bK9FESNu6QYtMQ76uqwJeiHxnT0I2j5xD8J9p77wdhv1/btJFaQbuNojuP8O7NOiGWjxnOXlIWy3QeRg08uhXal5uilg23s8DCBwQHitTRpESIoQ02bhdqAwktoS76M6+CL1f1EPEZ8ToZl/V+nU90HVdnNIvOE4LGqqtwba/ucpuiZ+e17FV6T8V9dSFoQAfgMLz1KEa5GQtraKCGdmFURef/9OSDsfbYkNOBMe2wDlouNqjiC4RooeC3KhjMdsLP/mWvC9PCyt3Fib6i0+fU+hZQZSIlriCmJHtZcCwpzw6pCwAdgRWLudkBcZmmH8UWKB/b1mh6RdsTWh0tPNwT/QYy8te7sMJl6pc7XunUk39Swg9P2TIVaHTAlTFzeQ9Iszd/fjk96ja2DBWFLNlnGxXVC7WWWV/lLlJyl67OB6VFaWqaT0C8YaUUdVPfpjfnVoGGR74x3XrLo03y3Kc+qhGoHBtsk1ywUMx/4IFDe9WQvzBZOGcCGmXd7qX/7YCJAeANMRaQAVaaSb1tpyNzESCw9AmozqDQfTfoT4LVDCDZfwv8h14AslBNwZ7CbFiKhcJyOoA1BQ1uWWzR0sj3Cd8L4wLa/sdJVqcRGP+v7Vbk99Ii9FwaT9fO1ZT5NNnDUXep+3nR8L0+WFC41fiMVMi0SbnM/jOAbqhekvTRNbjJtiRGF3DjG+CShTs94GjqxUy7qOVpxF2kktuJy01mE870Aqa1nScT4U6w7yovQEEKkbnPRoSi90gbyE2E3m9zPuaqagjfz8itZmtrUsi6yTukG16nE5v3WyBsEJbhQkSpLY1MiX6bwHMdeFEvhpl/dwMxSK/TW5Gocgqcoe/qZwnx0B8uQayXxa5oP6uVESDPze/wr1s4kHPdhw+bdHNQqglZWogapOFq4Mm4EHsZnJ
 aB/jVXfN
 Iwy1KznJvldikNPJau7GJa5yYrOhlekVpbfW++6hey6IqQSawqHVG+/UjRNuNiILrrDqiB2PGjsFcbWRItE90Lvuy5I1PEiTaCD6ISm1Umb2+YYjNYUBm+BXeMa6icbawetCKNeXF1/dLx9XQQrh7Knb6XC0Xonao2P3FfN7Jriy46OGIfvwvP2/gcvFV1lgCz6lqYQgtKX2s/nZInD2rX3kr9Aup2EQNi3cWvTx12+qQ+ZU3zUJpM5FKvdQmqtSef4I+wz/1Ju1Fk+/hNG05o1AbqcyxA0b9I8IQND6RoCho1Clf7avxl11PkB3rlbNPlPQbeJwXiLSQ3vKIjw0vtnz2Hk6UOEbMbZTXUzYp4oe1JAK6GPuuZ/Xw/XjNp3bDM7YSNvuVezsCM+FjCpvzuxG8ViiNJfl9vKYTnHNH3DW/7de8K+F1xu6xNKaJ7dIsjocw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series collects a set of small cleanups and minor fixes to
mm/vmalloc.c, mostly around the vmap area pool management and the
free-space initialization paths:

  1. use ALIGN_DOWN() instead of masking with ~(align - 1)
  2. extract a pcpu_release_va() helper to avoid duplicated KASAN
     release code
  3. fix a misleading pr_warn() in alloc_vmap_area()
  4. simplify the is_vn_id_valid() predicate
  5. move the pool length update under pool_lock in decay_va_pool_node()
  6. report the node count when vmap_init_nodes() falls back to a
     single node
  7. drop the double negation in vmap_insert_free_area()
  8. compare addresses directly in vmap_init_free_space()

No functional changes intended.

Signed-off-by: Ye Liu <ye.liu@linux.dev>
---
Ye Liu (8):
      mm/vmalloc: use ALIGN_DOWN for vmalloc end alignment
      mm/vmalloc: extract pcpu_release_va helper
      mm/vmalloc: fix misleading pr_warn in alloc_vmap_area
      mm/vmalloc: simplify is_vn_id_valid predicate
      mm/vmalloc: move pool length update under pool_lock in decay_va_pool_node()
      mm/vmalloc: report node count when falling back to a single node
      mm/vmalloc: drop the double negation in vmap_insert_free_area()
      mm/vmalloc: compare addresses directly in vmap_init_free_space()

 mm/vmalloc.c | 84 +++++++++++++++++++++++++++++++-----------------------------
 1 file changed, 43 insertions(+), 41 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261202-vmalloc_cleanup_1-b9fcdf978658

Best regards,
-- 
Ye Liu <ye.liu@linux.dev>


