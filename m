Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34B64606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 13:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Qg/wos3y;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=PKb3gr69;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Qg/wos3y;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=PKb3gr69
Received: by kanga.kvack.org (Postfix)
	id D493F6B05B0; Mon, 30 Nov 2026 08:06:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D20A36B05B1; Mon, 30 Nov 2026 08:06:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C10466B05B2; Mon, 30 Nov 2026 08:06:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 992306B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:06:34 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 38196A871C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:06:34 +0000 (UTC)
X-FDA: 85491809508.08.E365D29
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	by imf27.hostedemail.com (Postfix) with ESMTP id 41ADC4000A
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:06:32 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b="Qg/wos3y";
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=PKb3gr69;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b="Qg/wos3y";
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=PKb3gr69;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf27.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.130 as permitted sender) smtp.mailfrom=pfalcato@suse.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796043992;
	b=oEbLnyIqr5/pskElqA0El4KeK4y79HAX0nPtf5kURaQTzzx9EwCmLx9hmMwRtG8xqTlV3f
	31iZKxZrVDD1wCuBA1GPD0u7KaoqmAdSFzyoNHZT3RSfkXb7F5ZF0StQzRFUWh61dumdqG
	YARyIH43zXIMS1evVdJ6EqO0U+M3WyQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796043992;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=/12YVMf95kaweNZF/2vF77jczXORtBbi3nwboz+OjM0=;
	b=aQ/IBBMkJSiig4hJCCkGMkLfTkuDJ/f9QMbZYb9xATWMLN6kJ6KRj8axaXoSXwXSRyotpI
	5ZtohtsM8nm0RiezVTyk+hHEE8mfkc3uoz6IPXujJM7Ml326FxVma6zVUmTWEAT0BYQzNI
	IK9ZhsJ7J93JF8cjeR0obRwoKN3Bpwc=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b="Qg/wos3y";
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=PKb3gr69;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b="Qg/wos3y";
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=PKb3gr69;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf27.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.130 as permitted sender) smtp.mailfrom=pfalcato@suse.de
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id B991E220BC;
	Mon, 30 Nov 2026 13:06:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796043990; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=/12YVMf95kaweNZF/2vF77jczXORtBbi3nwboz+OjM0=;
	b=Qg/wos3yoSHTs2UnvDvdnhTTkW+YjNq3+zSO5OvqYEGk2eLzsPqz/aMD3UZC8jkceo8XS6
	dshuvFnS+kRQFH4oaXtsFfMAIRmbgZCYUZyNn5j905g384OLtNclsE7162bdJvpVU5pNi1
	mH3cenUdivRUJTHOc2QncRmIQkyw4Zw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796043990;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=/12YVMf95kaweNZF/2vF77jczXORtBbi3nwboz+OjM0=;
	b=PKb3gr6916xmqD9yULSHEMM3Wu37klwTvU/s2MtmQZIf6CCSR1AFPpGO8HHI9+qPQp62MM
	1qgbAOsKdS2L/nDw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796043990; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=/12YVMf95kaweNZF/2vF77jczXORtBbi3nwboz+OjM0=;
	b=Qg/wos3yoSHTs2UnvDvdnhTTkW+YjNq3+zSO5OvqYEGk2eLzsPqz/aMD3UZC8jkceo8XS6
	dshuvFnS+kRQFH4oaXtsFfMAIRmbgZCYUZyNn5j905g384OLtNclsE7162bdJvpVU5pNi1
	mH3cenUdivRUJTHOc2QncRmIQkyw4Zw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796043990;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=/12YVMf95kaweNZF/2vF77jczXORtBbi3nwboz+OjM0=;
	b=PKb3gr6916xmqD9yULSHEMM3Wu37klwTvU/s2MtmQZIf6CCSR1AFPpGO8HHI9+qPQp62MM
	1qgbAOsKdS2L/nDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 51CC713326;
	Mon, 30 Nov 2026 13:06:30 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id lXDhCNZ0DWvROgAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Mon, 30 Nov 2026 13:06:30 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: stable@vger.kernel.org
Cc: Pedro Falcato <pfalcato@suse.de>,
	linux-mm@kvack.org
Subject: [PATCH 6.18.y 0/5] Backport of "mm: limit pagecache folio refcount"
Date: Mon, 30 Nov 2026 13:06:23 +0000
Message-ID: <20261130130628.389952-1-pfalcato@suse.de>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Score: -11.80
X-Spam-Level: 
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 41ADC4000A
X-Rspam-User:
X-Stat-Signature: gijp7kamz5hi4of6j41ynxjm99ejxaqf
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796043992-392430
X-HE-Meta: U2FsdGVkX18xmJlYXBc972RGlhUnMND5jccOZktCKvZJ/irDUt0VOXowiyTMNmxJZyz2tc1tCkTmuWuDWaNdq9MwRmrgUHW98926bmBQc0mMcwq6U2HgLHQyR20OtYlBXz9VE7LBl1wPVnOFeKZMKXo4nD+pWZ+yAPXvWOrcAEo45u/vnCo4VT5ABadeZWF6+lB9YEplXWGRRZnSz0u+NOiMqywptPfZdxdqEdQmUalIsQN2qi99QERzpcaULzdaT1OC1lGlUFli7P0OqNq/k2nx7H/QZbBMA888Cx91SquE3XXLqRTHSvFELAWqNCKhBRZSqqwoeo2d4GPUM5GzXxgPEJItlIgS5fptYUT9xuGyHwu8OyphBQv1Ehdy8h/n+SUuyCXxr37ryqwT1d79WvJsHoN20xJ7p0Rxy0HcUD7tgtnz7Qou62xT9DawRwSV+kBdj6j1W7t4MQ3nQUU9cMnXpf30gCOPdjVF7e4QqCTsorv2pzJHZXE/xoUcbgROZjRr2k9VAOOf+/euAvheKBH642OLWeJiTMh3PP2oIzhseU4b7g3iWV2HJevuPW/79SKFgq5UbNDJ/Bwu9N1+jpudR7LyNQJwqcW91UiXYaWElmhQ4xM6Fedkeb0WiUDbj8y0FCq4O2aZJ6iV6itOl+npspJFNQlB9jYybRj7McniR7vVbSVVhqhYL1U/xfje7tdnM15r9GvWwl9LXqFa29jUyp0ZNXwXNIdlbxJ0n5mzW1xJX6PAah9cXQBHgZpV6cL9ncdJuvmpAaEgaJaFf1WvM6m1vKVs2tMo3EzO+qz+ZT9N/SaC3H0jUNXzGM1VBla9eTOITQFLh8hs6H/4dr3PB3hvOABygDks8CSSgK1bxZYHmW2q1V6vnpLdoGVplijXzWMR4rCPu7VdKQ/hUrRaUtSlnRw0Fk6yOAWJL8o7Q5ZyjhipE8v+rR31Es4nC8MGgtw5aBgx/xMukUt
 R71VZajb
 L318vgTkW3NQAXpUpA0qbBioFLchWP0Q1dKT50fanwCnX+YPZrIGevDFtCXZ7EyACGSk0HaIbQ1Shvahz+NzPXXXQRe8SHbtsqHYAzLjcMQdiOut1l/iaJ0ITH+cR/ps/aB70aXFl2Chu8djHb5XWwXkcl8aHTQSPq+gfLTjCbwTYquVl227sbTGbKRCIuKUh91dOLO/vCsjnAx2frH0goFlrYXBkuo8S8Fz/fnpte7K1yC1gociYafgGui1EwXjoxKyYzrRbJ82JKxMMFK1qEpQ14QPqiU7LJICZ9KZp6oiRYWXS+rFoTY8Yy3xO5APbciZmw84G2TpZT7YgIIVBIJvz7TPIwhs4mgkffRSzz2lAFtDZYSOKyDf+SaAdJvuGe1asmYgtJLmqm4woURzrkjyUR67ULEkPp9FXBZuMKiNNTxDLTEfhOAI1ck9wB8iYcOFDGPFH/B2DmcyhgUEJQJjyziY5IlIoSbZTcAzfGtgxZX8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

here's the backport of the "mm: limit pagecache folio refcount" (or part of
it) to v6.18. This was mostly trivial, all patches Mostly Apply, apart from
a couple of userfaultfd hunks.

Note that these backports, as well as the following ones for 6.12, do
not include the net fixes, which haven't hit mainline yet.

Anyway, please consider for stable.

To: stable@vger.kernel.org
Cc: linux-mm@kvack.org

David Hildenbrand (Arm) (5):
  mm: limit pagecache folio refcount when mapping pages
  mm: limit pagecache folio refcount when splicing into pipes
  mm/mmu_gather: flush pending references early before the folio limit
  iommufd: fix cleanup when adding memfd folio pins fails
  mm/gup: limit pagecache folio refcount when grabbing references

 drivers/iommu/iommufd/pages.c | 15 ++++--
 fs/fuse/dev.c                 |  4 +-
 include/asm-generic/tlb.h     |  4 +-
 include/linux/mm.h            | 89 +++++++++++++++++++++++++++++------
 mm/filemap.c                  | 28 +++++++----
 mm/gup.c                      | 32 ++++++++-----
 mm/huge_memory.c              | 32 ++++++++++++-
 mm/internal.h                 |  4 +-
 mm/memory.c                   | 39 ++++++++++++---
 mm/migrate.c                  | 11 +++++
 mm/mmu_gather.c               | 10 ++--
 mm/shmem.c                    |  7 ++-
 mm/swap.c                     | 26 ++++++++++
 mm/userfaultfd.c              |  4 ++
 14 files changed, 247 insertions(+), 58 deletions(-)

-- 
2.56.0


