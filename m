Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0FFEF606A327
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 09:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YTYtO7YA
Received: by kanga.kvack.org (Postfix)
	id 2154C6B0750; Thu, 10 Dec 2026 04:04:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1EA736B0751; Thu, 10 Dec 2026 04:04:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 102D76B0752; Thu, 10 Dec 2026 04:04:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E1BAA6B0750
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:04:09 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 7168AC06A2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:04:09 +0000 (UTC)
X-FDA: 85527486618.24.D1EC30C
Received: from mta1.migadu.com (out-155.mta1.migadu.com [95.215.58.155])
	by imf02.hostedemail.com (Postfix) with ESMTP id 31A1480007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:04:06 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YTYtO7YA;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.155 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796893447;
	b=cUWeyvrPce67l7oXFdLdkkfuKGmYdUT/rtpP7nw+CVrFf3zZBjRR7QGPoxmQ0ugJg0wEcR
	U8aLosrSf0OR0hmXa2CbArWloFkCgPz/E49BW611bI6p7f9k3sJAJHViRYqfY2aBtidZrP
	OJYn8SB2zrKdz5z5l8R16I17gzuNHXM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796893447;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=S2L0gCkRZVaq2NyBQU3x4sstINA7IWlymq96qiH9NB4=;
	b=t4d/gPe3BK1+JwJhzUGgH+ql52cUOysmlaZGxZM2MAaF17csixuC8gF5i4ShOwlvb6vZuI
	ZfNXhJN/l0+oQAR2uowlV/pWj/Zc8T+KkmFjrc3M9bw5Hf43XgRMQLgmhAJE9rfRvNAh97
	FAMEbgc4Bla8gdxZhsYhu5FEtVqfDmU=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YTYtO7YA;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.155 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=S2L0gCkRZVaq2NyBQU3x4sstINA7IWlymq96qiH9NB4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796893445; v=1; x=1797498245;
 b=YTYtO7YASpBMPFK527M8Ye/lD2WaG+hpyJ+A/oB6QcsjvhcqBYsn+yRrLfkZFi9SlengfQqO
 J8N9Skx44GTw230wx5FbNbnZx1VibQm7VnFHfE3sFc2JSF2q6dTMAycme5xH1fxxp+rNHirqrNo
 okRLqZ7upIdQOCaeRbMlbAz0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id af77b996b49f7e48;
	Thu, 10 Dec 2026 09:04:05 +0000
X-Mizu-Trace-ID: af77b996b49f7e48
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: songmuchun@bytedance.com
Cc: rppt@kernel.org,
	david@kernel.org,
	akpm@linux-foundation.org,
	osalvador@suse.de,
	muchun.song@linux.dev,
	lance.yang@linux.dev,
	qi.zheng@linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH 2/7] mm/hugetlb_vmemmap: rename vmemmap page list helpers
Date: Thu, 10 Dec 2026 17:03:56 +0800
Message-ID: <20261210090356.9307-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261209113010.86993-3-songmuchun@bytedance.com>
References: <20261209113010.86993-3-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 31A1480007
X-Stat-Signature: ihro8tmqwr8cghopyje1u8bxc3ypxsz5
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796893446-326205
X-HE-Meta: U2FsdGVkX1/22TZFb+RQafGz08r8xr8Twv25CVB8xWcV8ILZzRP6hhyIA8BySAAXoaQPwbB1v7hW4loZmLyPf1bbEkZLK3vPLjqP+Ot7oGtVWvrjtH3zyBGeegTPE33/Ak09T0qY2G7m4BBhx6stPKjAS/OznVoysuJBxacjCx26PQ3WnT31QkLILuGszSyqh11TPaxn9d36XrhS56sOGuoFV1TxNQNiDdpxyP3Opyw7KR2k/H9/LwhnlxJlJdl3urAnG5wy0Pad8xvQvoCmrtNlA1skrglNBYJ7mMNb1M4KpM6iyYcXnk92AXLMq9vSWWtYxgirNjqWUtueJ3MtC0AU8+etbtPBK/7dTvQP/72R9j8GC6Iz9neVV4quiOJk9sVckBiezwv03afpEm/B5QPCTgcgQGMdLz7Nlgq5lVLrlboXEOVNjgPhnOjavX5C51CsB0l2aEdtcK6Au1mynwiS4ZY2fJ9ByloZx/ajvXxR+KXPv2T+eO4OciBI/UhHlqKoV23i+Bs1r3Sc7sAgfFM1LVPFEKMwLlxIYkUmTTNVskBJ4gPpFuu7N6xFs0R7vAP2tOW/Ebg1huerUWFZQ3jVITUxE8PERN9FypvNo+HkaKhl8QuTGqF1Q5AYs/5LWKBiDwln1qkf1l/0mFPNlxgjcpkKEiOmszFe6VQuG2eu06BZ4ExbeWqHEEe/eT/bFv7bx56IfSH+i2IQQBYxIUVQLQ6auyKu8iei/ONHJy5ySSx9YMTaZvFXai3awgyG0vwSSJ44mfOBMtYvOSJyRKfHm+vwjhTagJVu9l5EcSrojNq7AbLuuv6im+43aJVMBpgpN7ewNjW5Twbt+rwdY6kUMELXilGNIZRRRQgOhwY+ge82ZcaQirXXAEqVGBeQ2u1mvYn0oEFQP83pohcOWnwqZGvlmkp+t1Y20OBtpp2zY2BiFQnsWZi+55MrjTNWORpgPM51AtdqEB1W1dx
 38jePazn
 8UbJXAUGKM4MgluRVsvh/TglH/idS6ywo2puxZk9yOGdYn96C1+/cYnnJlEm9ZXSOWyKcOiKbJJbNQXiVGfWa1MazCSdsHVlqoh1FDyAzKuZyK95PI6avrSIWcXM1LnQeSjYet5FBi75+riKVkTViSpb0SsJUFc8Qo3lhg3MN91/lNwSrqHcN/Btvl6+FYmmLFvvDQnumD4KZ/fW2ZbTBLEFNpgapiw5UVP2R2oG89Q31WcF1rLlLC6gTD8nxOxxSqvWMJwlXObKsy1tGHlUfrhaXdYYp7SvXhB25H9W6lQbShMOwxDYIUNTW89XiABs4QY5o09RS9Pmjk39EQACNtbb5cgfKowlNs/bZ4sYX2yp1DLje1GRakRSZ8SQoYClwgMyHyG9wgIzxWyDmy2g5lb3dqGqsEfuILMFlwZIycEg+plIfHhUi91xhkl0GHvoOEHSCJXj2pBHrmLeBpbl4Xvtnan5TLaoz1/wzp3FT1uGETUVjI6IwGGquHz1dzOkbIePiLLuS78PTo40=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, Dec 09, 2026 at 07:30:04PM +0800, Muchun Song wrote:
>Most helpers in hugetlb_vmemmap.c use the vmemmap_*() prefix, but
>the page-list helpers still use alloc_vmemmap_page_list() and
>free_vmemmap_page_list(). Rename them to vmemmap_alloc_page_list() and
>vmemmap_free_page_list() to align them with the existing helper naming
>style.
>
>No functional change.
>
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>---

Hard to find even a nit here :) LGTM!

Reviewed-by: Lance Yang <lance.yang@linux.dev>

