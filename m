Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3DA2606A33C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=qOAJo2Rz
Received: by kanga.kvack.org (Postfix)
	id D9CF56B0628; Wed,  2 Dec 2026 10:14:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D4DC16B063D; Wed,  2 Dec 2026 10:14:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C63586B064A; Wed,  2 Dec 2026 10:14:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A3DC16B0628
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:14:02 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 35AC616034B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:14:02 +0000 (UTC)
X-FDA: 85499388324.24.AFF5F6D
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	by imf24.hostedemail.com (Postfix) with ESMTP id 11CEE180012
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:13:59 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=ideasonboard.com header.s=mail header.b=qOAJo2Rz;
	dmarc=pass (policy=none) header.from=ideasonboard.com;
	spf=pass (imf24.hostedemail.com: domain of dan.scally@ideasonboard.com designates 213.167.242.64 as permitted sender) smtp.mailfrom=dan.scally@ideasonboard.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796224440;
	b=F9kpMdmZmlMMqp+AoURAmLeDrribGdPA5+AOKVmg8tt5czI8GyLe4JvffyrkkIiAnq1Ji+
	cYBi7Os//ZTQxwE/BL5Qqdm1saesBHByqTef1bTiW62K2Ub5Lf7f7fLHOmFGBx8RYIVLPk
	G6chl2ns88+wyU2upCM9t4OnzkmD5K8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796224440;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=viWvsd1qy46UAa5msWP00o8+zz8w7C5abbLe1TxiDwg=;
	b=sdnbsvnrywuAw///Ga1e5iyUnmnrhOlQdaMQnmqqNMZNn/sEyaTMZGO8vPyqLXWTSdjs6H
	BfV0fvsQgFwlmZkMbCOl9Z+OaK9zmcZ3/Gz18+BunlMQuO/ZngIFKYS9CDRqD1VQZY22TP
	7Oau/7fw5um349ifbqlxK8Q35yWJM+g=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=ideasonboard.com header.s=mail header.b=qOAJo2Rz;
	dmarc=pass (policy=none) header.from=ideasonboard.com;
	spf=pass (imf24.hostedemail.com: domain of dan.scally@ideasonboard.com designates 213.167.242.64 as permitted sender) smtp.mailfrom=dan.scally@ideasonboard.com
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id B0E4C33D;
	Wed,  2 Dec 2026 16:11:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796224278;
	bh=GXFc5xmSikgey2rybn9wIlVIYb8mizlUKBy93eaMF/s=;
	h=From:Subject:Date:To:Cc:From;
	b=qOAJo2RzhzEZ/R2LVkrGMUhrTKyyURfytYqH63nDB4VY8ezKErkBTZGEI2lxHwG6t
	 apIZnmawJH1fDwuufA8oXYa+6Gq6mVJMW8FaWc+5G18Ud9OPffYjTO+drSqLEEt0Vm
	 iufSiYc7Pz3wYOb5xfTrKccdwU/Saqqi+z9sjdcA=
From: Daniel Scally <dan.scally@ideasonboard.com>
Subject: [PATCH 0/2] Add ACR_FLAGS_LAZY and use it in cma_range_alloc()
Date: Wed, 02 Dec 2026 15:13:48 +0000
Message-Id: <20261202-lazy-cma-allocation-v1-0-af432f823fbd@ideasonboard.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAKw1EGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKGbk1hVqZucm6ibmJOTn5xYAlSva2CakpiUlGSRapmWpgTUWVCUmpZ
 ZATY1Ora2FgAYnNrvZQAAAA==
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2794;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=GXFc5xmSikgey2rybn9wIlVIYb8mizlUKBy93eaMF/s=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrEDWzXCzrl05ey1k8mat7hzGyaD2hawG71cPri
 vtfZPsIr4KJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCaxA1swAKCRDISVd6bEV1
 Ms7oD/44QWnhWYNxirvRihTnyok+hsay8RcN3iatirwAnGxZZ1pYN6Jf0GBSesEPjmnLSTckXun
 Oz1vl5Wtg+hngdofFCd8FMATHOJtc85h+A6jpMojfUrPxl26G4WX78CwNlsDJYZIw2/LTKBV2nx
 MNU8QbnxOJoGSpCKT0ismjB24ai+ks/GuX4ub7koEjOpCXo7n4rWgeGjJgKkGY2YuBGPb6RJP4d
 NhaU/9fsTuNub6Qr01UPOzkfbN+t4SExVTE6aruLURbcGJtRu9e4tNalwtkBWhLz7SBKUdxb/Q+
 PT9BY++PKi2hTVbAxSsVETcE/ZTmLTFwb52zIXxf867w+GZ+6MX8pLV9WoAk9XUpnxIWLE0UNOG
 HaXNV0NNUPHLx46byL7wo02V1kpsWBRWmBwxO5tZ7Pw9RDtvBsIns8HNJCWDjwo4sGiMKQH0xRT
 0QrNVn96YnHGMJ4jCe1AFW495tuFGwsEyLWvVaR2Wjw19I7mHjZFf3WXlNmDacjq/VAis3UXjZs
 44iZ8ltFi1D4dlKkEoXngEvjV0FnshHyOYmmwGqxbHoHuqjLCANB4XJlqqCa5gQmrwHyoSkf0oa
 w7z8RFnrIwPV/iLkijy8ABBy04IAaNpNp/lqybd0btdrTb2L+A+e5WNPObLgqpDQKiGOhSUtbqU
 LIkFfrI8Gc+v8yQ==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6
X-Stat-Signature: 4h96jiza5it9gop88zqkcd8radgwrowg
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 11CEE180012
X-HE-Tag: 1796224439-779270
X-HE-Meta: U2FsdGVkX1+YKfFE5kWJyWmIFd3o02OpuaXFV+GBWmCX2b20BOrKlgiXxpJ6otdsaoCQF8zZ1HYwaA6Qu47VkYPjRS3VK2zxs/zzrK7w5GpAzDP3ougilzbIUQORAw6EOMWI9WFFQxgjiFq/CukmLG9F4LTKbTwWNh5p6Xv90XQ67lECCTYD9Uj9nBpHaDu7U05gvPjkbKPojVeFRvsphU+JfPbliMm2UlSbI7m1JxopW+6hO/840fkSZWOzxfX3oq9FPl5taYS+gPRSImNilu7lY6bpmvKhiRvjicAOHejgFiZ83wXLGXoVb2vqSDJ53vjMUTDqC9TABOCzPj0e3klKjIAfe4SV3KJPsJnJAH8w3YeMeMaugbh3jQ0m6W1uzdU2Py5ptQ9bJcaEcwa8mPrMgJA9eGRKXhUTMiC1hb5O6PT77IcxWWYrUvaORrWUbHb0jDYw6r/6KZyvztEVsKRfm/E9f4t9JyIgBR0wWZrhH76P1r5lgr7dXVI9o14YKlJMAQk999iyJuPTIox8MvkjYyWHZmQMKYw/9uq1ZqTA7AGHs7aFHQ3dqLN7jMiJ8Xmj4yjQ7DgPZs5vVq0jCiSp0vbtdSPG54csltRaFvIhYHn0BvTKMCDnnXHHr3JqyDID+oB4xMBBsie1eUo52/pTJXZGjy1rCtsTV4Y7JkWskcCPrnbWyixmGePnQhmCdWjg0xST6KeariXzlnCqc/ZWaMwRuUryLB6yFxTD9du6B2/qTm47W3J/I2xgrkzf4Vhh07CU3lrbULPo+NM4u3w7ARiaHuki6ISgaM+CONWzaCvHWUREzo4mLEbqGh0eCLqe9viG1KxaEuSivvYq/g53MqGajr78Wk9t2JWV0ISOalrpumxje7ZUiUm6vekRNq8VOUhbUGGsf+1PwtxaRvbrvB1INEBg4uR4nC52FSNe5x2cdYpJMrWnPD6lTLqMNhrK1moV9rn0v8EUvEr
 FgaVPXnk
 0aZpzm1ZfeQ5uEQ2Q/Gm2x2dx3cqzvgYzhRUuUejbHQH5wPhRXNVCvfcbRmfYnwqn4OdMKRBQKiF2sCaFdTVksnRgc004URaWVqgqSzC+zLuPpKWrmoh2jIq0LKZZ1dIU2+ramgnsdYT2Nwn5iE6Lr7nNXXWv9H6PqiPFJOktTEDaVTDfLXa5DHht7jExHmOCycfWZNGuWS37J17ECdgzCrB8fyM/Dr80v9xSBmKSdaICKszQRpWs8YuYJXNR5YE0wxYX/7heSCEzOCEp8zF88+OQwv4aJrA3d7XowQ7w43C9JVAo0oXyve95bog8gD7+A5x4X6vTwgVtI9bQZymTQrk9BuJZs4LXb3myscVhHIL3HbniDjblxc3mKP5JoSy8dH8dzoTtyBtSkuNh1KTWpvkxKQ3ziL9IswS5oi85LmBGhDl+gAaQT7l0I+FP+FeUH+nWtl3l3Z7hddVB9DC/xqQ7wv8yYCeJaegka7ZAGcF+BdR3U0jiekf6TycF6ANLRCnpyEXkcC7ggm3OPGsp8MMynHc9j0PX63/LK1hJcTSlVh1QM4kxUXwzqNOlOdjGXiN+CFO7pgiDSoho3yMYsf17zZDP/1/JJspO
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
a new "lazy" flag, which __alloc_contig_migrate_range() will treat as
an instruction to skip the lru_cache_disable() call.

My understanding is that the impact of this would be that an
allocation that could have succeeded if pages within the LRU cache
had been flushed and migrated out of the region, will now fail with
-EBUSY. In an attempt to get the best of both worlds cma_range_alloc()
is changed to run its loop once with the new flag in the hopes of a
quick successful allocation, but if that fails to run again without
the flag. The impact should be that:

1. A successful allocation that did not need to migrate any pages
   that are in the LRU cache is faster.
2. A successful allocation that DID need to migrate a page that is in
   the LRU cache is slower.
3. A failure to allocate would be slower.

We did also come across Hugh's series [2] which removes the
lru_cache_disable() and lru_cache_enable() calls (and so fixes the
slowness we experience), but the changes are much more extensive, so
we preferred investigating a standalone mechanism to avoid the slow
path, and I think it would still be worth merging if it's correct,
even if Hugh's series will probably replace it when that is merged.

Thanks
Dan

[1] https://www.kernel.org/doc/html/v4.9/media/uapi/v4l/vidioc-reqbufs.html
[2] https://lore.kernel.org/lkml/e28f9a94-4339-f8ac-8301-6be3c9b5b7ce@google.com/

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Daniel Scally (2):
      mm: page_alloc: Add a "lazy" flag for __alloc_contig_migrate_range()
      mm: cma: Pass ACR_FLAGS_LAZY to alloc_contig_frozen_range()

 include/linux/gfp.h |  1 +
 mm/cma.c            | 24 ++++++++++++++++++++----
 mm/page_alloc.c     | 12 ++++++++----
 3 files changed, 29 insertions(+), 8 deletions(-)
---
base-commit: 1a7610248a3802e38124ce66b07eef12277be9a0
change-id: 20261202-lazy-cma-allocation-05dabbb8e9ff

Best regards,
-- 
Daniel Scally <dan.scally@ideasonboard.com>


