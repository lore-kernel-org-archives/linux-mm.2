Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 292B4606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 13:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=ulCPKR2u
Received: by kanga.kvack.org (Postfix)
	id 3C32D6B00EF; Mon, 14 Dec 2026 08:16:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 39BBA6B05B1; Mon, 14 Dec 2026 08:16:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2D7B06B05B2; Mon, 14 Dec 2026 08:16:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 066996B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:16:12 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 96101A0377
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:16:12 +0000 (UTC)
X-FDA: 85542636984.10.43F6048
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	by imf10.hostedemail.com (Postfix) with ESMTP id 6E037C0019
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:16:10 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=ideasonboard.com header.s=mail header.b=ulCPKR2u;
	spf=pass (imf10.hostedemail.com: domain of dan.scally@ideasonboard.com designates 213.167.242.64 as permitted sender) smtp.mailfrom=dan.scally@ideasonboard.com;
	dmarc=pass (policy=none) header.from=ideasonboard.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797254171;
	b=LPWB7xu2SkZlOo4gRtoR04gYf0rWQVOJ8BbTplSz6Z0pFUb2HnLtEiv89HEOKHMp+4Ahbc
	ZwymCpUcXuxR45mxwC9Eu2D3GoB6/U6nsw5UI4jR0zfT1znihfuK/yJOb4kJcVktdML48F
	Xz1lMAo2jK0BAeArNTysYKEf84Td1CA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797254171;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=WkqZmmoRsrCyr5SjiRHWvSQb7k7ZFSOaRrZ4bN6VkYM=;
	b=mrSOvrvUo52A0OwLswNxZyctZrBcL89hMqHC7jR+ofkFiCTJ5hF04SbXeE5vuczKEW28ct
	KfgMaLwV2C2y7dTQjkPJWq0XWmUpfAPdkuQ1Ka/brMx8z1/TaEsishdKT1gfRWXASXVyzI
	JlEI7yai5mqvY0rLzkHfznMskRa5dVM=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=ideasonboard.com header.s=mail header.b=ulCPKR2u;
	spf=pass (imf10.hostedemail.com: domain of dan.scally@ideasonboard.com designates 213.167.242.64 as permitted sender) smtp.mailfrom=dan.scally@ideasonboard.com;
	dmarc=pass (policy=none) header.from=ideasonboard.com
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id C2F41177;
	Mon, 14 Dec 2026 14:13:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797253999;
	bh=vyEAXY2yiz5rTSVfl1aaCyl6PDqphYRB8RuMIgffYJM=;
	h=From:Subject:Date:To:Cc:From;
	b=ulCPKR2uDfPHnByjnRQUX9XlsY0kFBqaCgOf/4vfDtvc9UdGv7mkegxDNUZU2awef
	 q0ktn/e6EwbmQH+jdvaN7Y5479NDoVJcbokQAO4ZA0/xY2K+yiOP+l66qitX0D1j1a
	 m6Cxf69HXhZNzPsUovLkVnihBs6jfpjHwJnlufK4=
From: Daniel Scally <dan.scally@ideasonboard.com>
Subject: [PATCH v2 0/2] Add ACR_FLAGS_LAZY and use it in cma_range_alloc()
Date: Mon, 14 Dec 2026 13:15:51 +0000
Message-Id: <20261214-lazy-cma-allocation-v2-0-699b2f27708e@ideasonboard.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAfsH2sC/32NTQ6CMBCFr0Jm7ZhS1KAr72FYTNupTFKoaQkRC
 Xe3cgA3L/le3s8KmZNwhlu1QuJZssSxgD5UYHsan4ziCoNW+lIXwUCfBe1ASCFES1PJozo7Msa
 0fPUeSvOV2Mt7X310hXvJU0zLfjLXP/f/3lyjQvKnRvtWN964uzimHEcTKbmjjQN027Z9AcDno
 Wq9AAAA
X-Change-ID: 20261202-lazy-cma-allocation-05dabbb8e9ff
To: Vlastimil Babka <vbabka@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, hughd@google.com, kieran.bingham@ideasonboard.com, 
 Daniel Scally <dan.scally@ideasonboard.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3234;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=vyEAXY2yiz5rTSVfl1aaCyl6PDqphYRB8RuMIgffYJM=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrH+wV3Mclf7GIMqXEt87X4oNjo8OMo6oZU8nJK
 mEUUsBaZiCJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCax/sFQAKCRDISVd6bEV1
 Mkl1D/4j3sBDmxclKj1bhI6Rp8kbpMyV3mlYuFX51MGcs32EYx3/uOuCmIfKklibgRITrGGHVVy
 5GDUJPWAhHZoFJSH3P/V/PETTfGp9uA8d/eOnHzEEpOLz7bYnuAZ2umt2JDlWrQwPYrSHeINlNH
 qaigax1dDHWgj8y7F6vwFib4P3Rg+80ACFwndTWjgDBLuk6ms0MFr/3rQ2/A+w4+2nf9ySaeKXR
 actmvwuVNur7lsRzVE8Indbq8m2eA7W2zEw/wgBEjZ5pu73Wf2TR2ILHvo5p3NYmQNMLk28MpI2
 iMZe7mhDfwUvfObNa3hJM1in6QSDBEWvz5CKAqnmR3vmiejE1IJ6trEvr5nfHsC8CT8JAweQhy6
 LKTjyHa86c87j6TPC1pIo3cThKsueHOxTHDCC3J+TeFxud4qWW/mY5lSiv2OeSzDYUXn2EGec+I
 a2fQdJOhcfqWBT5PQt5lS3BEZhLss6SXRV+lHCln2brJhp9x4i38kbAKA4wdgq8oO8t/J5tS5Nb
 xy0AxF0gCL7eBfuEka5yB0vd0bZjAaER0gHaPcXYyJkvBo0jy+4rgO/To1GUu/oyOl5gPLqzHLM
 V1MbzW/p4KgAVB6pvObh6jkwdw6FKaFf3rdK5SZXP9uyZJ54SYIjqE0acrrz+znqpSoC/eelCkB
 q5PEPeYdjbg3UQQ==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6
X-Rspam-User:
X-Rspamd-Queue-Id: 6E037C0019
X-Rspamd-Server: rspam03
X-Stat-Signature: 8mzyc5u8qkumhgpiaps7jc8njumbasjf
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797254170-959698
X-HE-Meta: U2FsdGVkX19c7PDBfyCVpcFd6jf+T0Q4hD0C/pQtWH7DnzTbYIN87Kgi+7raMXyxrYGjyvFGRaeCiQAMX3aRyPZhZN3Xs9XP/T2tKg+uL7unQvCu8kEVGcocSsttIQgyZg7+g2rLrFfbmEBL7B5A0cnZPHEpy6D3/Q0jcxsASic4WicQjTQ2CTrZGcOEGrON3UkkyrvRIAJI7FppEHp6ZfTtE3GdHeseYG22M2kC+4bULMCaiOBQG3ZXg71WsNNuWiTJ0rN7Yx9gDHwHKLrfuiO5uuBUUwSkkORV/pTAt20mkWXbs36ag3yWH3DDhCiVochsej8fPQ3BePLXHeqOOWW9tqnYm0qKnTKTfusv89Fs5AiZ4m4LPCaOF3+caqQyXmuVTNNmVIh/+mdV0j4JTY4afTCdgBt0S1NaAQOvNWZKNsrK+c6ykd3CkuEmk/K/KlddZuU47cr/AgCWAQ98xq07DFhEGHXOEBWvckL39k3UzRfSoe5miWZdUk/E7aIaiu1WCqiLcZ1gk349ZoxVjB+mhJ/+WlG2vCJK/ia6b+e7DCZH91nneoR/zddJXC7Z9MFS0NnLmYwWiB6wWGLhXiAY1lODBb6n7sYUOPHVq1OTGVBy+DGfHRwxFU9dCOh2N48IKWgGUm95Sgki3Y6yCTQlekUuoeRyLZjMSGSwhyzlIlEEhpveEF8/t/pM1Nyy5E4zArOCy1XbAmG1hE7z26FF8+yqyWFOGc8P87RYo1+ajYha2hNjhysEQM/nBktueJlM/ivHXfo9PmbfGQSScaBMj9N9ZaF2/Ot8q4peH2o9uUsOxhSqhq7DfJcl+jGwpE8N0ssPl9OEDEg1+7VUAq40CShai3jWrKpuT5qB4TGHxPx+W4oyoYeWd/7UFCPIHFQI+KC54cghjtCbZ8bMcixZoCJk+yMXWGSUEs9fKvtX1mcTqXGIJ5llKaqEa5uwXJsYoNyunNOvLfvO+Qx
 WVs19b1G
 8l8qQwuQ0EKUozKWSQkw3Aqg3HSiJDOHnTxk82VLGWRiLOXvlUNc+lpXmGSLDL61spojO6oAt0MKzFR0LVOXur1cJYmkqXwmnWS8qd6WQzB/amOQyrZ4ICMMkwbbgQGXDT40TcmHcPrXyeBathZ9ypT98yoROTWwA2pHCSsl3hiuiA5pigkVtQYRHPkK2h27jcsPxpPqSAaINmArr70jryPYhaKBeSF+CNknoQV2Coo/hLjyXhS8m/tGLetxt3oj3d+uKcXpEbWwA3LzWyP44Zzm/5g9Bk8hEPbLwar/CoWO3a7X5JuCASk5KEEebFk6QuwjtvBbkiamYabLncmb5XilKiukwH98rHRnCfsmtBSE9qCM8R1HcQoJewqSf54m8e8hgVTVeJpWIXtm86nMrZa5R3QtnGpg+cLGcvHh/RCNgBiOlL1yYGpwLL7dHLYLJVHiwd1G5koO1ac6lGoIDClGjyBV9MHlty7TacX1sswFdStr+3IjC515+jOZdq5p/46UkqePV0QrSOD66y3wz/G7+mUKQFkUf9JiKu8jKVDO2C4NVZw/W7h/zp+CZFIlKAQuFQInv6oOgG7XXElBPGEIMU02GZtTzN93l
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello all

I feel I should mention at the top that I think that this change is
ok and that it fixes a problem that we've been having, but I won't
pretend any expertise (or even experience) in mm/ so there may be
potential downsides for the change that I have not appreciated.

I'm working with an i.MX8MP board which has a dewarper device to
who's driver userspace queues memory buffers ultimately allocated
by the kernel calling cma_range_alloc(), which itself calls
alloc_contig_frozen_range() for different page ranges until it
manages to allocate the space it needs (or fails).

We're finding that the call to lru_cache_disable() within
__alloc_contig_migrate_range() comes with a severe performance hit on
a PREEMPT_RT kernel, and so we'd like to avoid it. This proposal adds
a new "lazy" flag, which alloc_contig_frozen_range_noprof() will
treat as an instruction to skip the page migration step.

My understanding is that the impact of this would be that an
allocation that could have succeeded if busy pages were migrated will
now fail with -EBUSY. In an attempt to get the best of both worlds my
intent was that the caller (in my case cma_range_alloc()) would try
to allocate with the "lazy" flag and hopefully succeed in finding a
range that is completely empty and needs no page migration. If not
the expectation would be for the caller to try again without the flag
so that the migration was performed as before. This should mean that:

1. A successful allocation that did not need to migrate any pages
   is faster
2. A successful allocation that DID need to migrate pages would be
   slower.
3. A failure to allocate would be slower.

We did also come across Hugh's series [2] which removes the
lru_cache_disable() and lru_cache_enable() calls (and so fixes the
slowness we experience), but the changes are much more extensive, so
we preferred investigating a standalone mechanism to avoid the slow
path. Sashisko sent back a problem with my original effort in v1
which is linked below. I'm not sure if this is still worth merging
given Hugh's series will likely replace it, but the work is done so
I thought I'd send it in case it was thought helpful.

Thanks
Dan

[1] https://www.kernel.org/doc/html/v4.9/media/uapi/v4l/vidioc-reqbufs.html
[2] https://lore.kernel.org/lkml/e28f9a94-4339-f8ac-8301-6be3c9b5b7ce@google.com/

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:
- Patch 1 skips the entire migration step rather than just the calls
  to lru_cache_disable()
- Link to v1: https://lore.kernel.org/r/20261202-lazy-cma-allocation-v1-0-af432f823fbd@ideasonboard.com

---
Daniel Scally (2):
      mm: page_alloc: Add a "lazy" flag and use it to skip page migration
      mm: cma: Pass ACR_FLAGS_LAZY to alloc_contig_frozen_range()

 include/linux/gfp.h |  1 +
 mm/cma.c            | 24 ++++++++++++++++++++----
 mm/page_alloc.c     | 50 ++++++++++++++++++++++++++------------------------
 3 files changed, 47 insertions(+), 28 deletions(-)
---
base-commit: c27a2b8918178edbb28c3ae5ed0317f10ce80295
change-id: 20261202-lazy-cma-allocation-05dabbb8e9ff

Best regards,
-- 
Daniel Scally <dan.scally@ideasonboard.com>


