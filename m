Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 173E0606A690
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 02:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=vlazJyfR
Received: by kanga.kvack.org (Postfix)
	id 304D96B00EF; Tue, 15 Dec 2026 21:30:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 287DE6B05B1; Tue, 15 Dec 2026 21:30:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 176A56B05B2; Tue, 15 Dec 2026 21:30:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E5D4E6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:30:48 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 580CA8063C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 02:30:48 +0000 (UTC)
X-FDA: 85548268176.02.54CC612
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	by imf10.hostedemail.com (Postfix) with ESMTP id DDFAEC0002
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 02:30:43 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=vlazJyfR;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf10.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.112 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797388246;
	b=BSA/9n9n14pKM2RH7sP6YIhq3xK53R9ZN2OwRB/u4xLovv1PhQJn1HQPEIs8y4h2oEkuzg
	UhQtO+bQW0Z8zryuq3xKHxfMf4LRQyIa4GF72/GTamY65gqQ3fFPiISK+Kcp3+9C5LiidB
	w4d4EFjBt+VlkhYefeMM6HUIxcfh9aM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797388246;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oxUT6G7F/TSvwkcn7J7FtXGawYx6cb5WT8LLOJAHTZs=;
	b=oeDnRTMK4RyuRHCSvSlhznp73EEmojRc5Hio+crEQsgXRCoIv9ioUQRVbGhHojMPq84F0S
	uC8OdYOB5VXcf0szhPRsaUWZYuxgAr5XjccUbUGBXBq8OkUA0VnON9oYmj2Q7z0LkQBgca
	EjwrH50Q7Hs1UZmO9s5Kfnnp/9kF2Jc=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=vlazJyfR;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf10.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.112 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797388239; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=oxUT6G7F/TSvwkcn7J7FtXGawYx6cb5WT8LLOJAHTZs=;
	b=vlazJyfR4wO2vfT0HwipRACrywfOv9DE6nwCw4lk4ZwzwR8gZdp6VKTX6DgVRSzZV7kpcNt4nNRuyfSQke30iWrWtv3jxxljaIbkPdOPhah0l+nKvWkkuAZM6/hYVvG7YCgl6Dr6KiHfKO5NU2mjhHMKV6ss+8nEshe035qCGBo=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R351e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XHVr5cu_1797388236;
Received: from 30.74.144.139(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XHVr5cu_1797388236 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 10:30:37 +0800
Message-ID: <4f99c6d8-ace9-4bcf-92cd-429c63710634@linux.alibaba.com>
Date: Wed, 16 Dec 2026 10:30:35 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/huge_memory: fix oops when splitting folio while
 migration frees it
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>,
 Yeoreum Yun <yeoreum.yun@arm.com>
Cc: linux-mm@kvack.org, Linus Torvalds <torvalds@linux-foundation.org>,
 Chris Mason <mason@kernel.org>
References: <20261215-thp-split-unused-v1-1-f5e33a802162@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261215-thp-split-unused-v1-1-f5e33a802162@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: s7z99huxsinetians1bdroiod3rmupog
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: DDFAEC0002
X-HE-Tag: 1797388243-82961
X-HE-Meta: U2FsdGVkX1+NZKY7caWKNWmKlU22AqQ/Z4FAUZxEn5UH277ivxR4Vgx8kGfMBchy30P2Sb2lQULuxMWx7dJEbLsNiaMf7ADm2ntZBP9pJP1VWVVcg+1BI4Ic7NW+0NHBUSEfYNBqBch4u5/SNoOq6HKb8/l2MTw88iZd9YpEHW5sR2kiV0YTW46Ja0+s0dt3p9N5X4z4OXGC74DR29z9tpIvV4o3HPzwewFEuSzj1zIM1DKpzxcYLiHlVKxROlFAiwLpRHrQRYCY6fYE5APZUzXjQ2tE9SlwUxLnUJHoDsb0XZ5mUlrqaYt6VfZWitDLwCKWzPJBS+tspIhx2paKk5NXUnJpalNoqtrBDwjLhLeeg6ctZVNP4w+7cd6FC05lMQ90s06RtuUNPyRyJ38doKjoGDJo5cwWbymgYQQPBgqqagIWeoh464Uao+FcZJ5JXoZ2p09IDD6CPwtGhDxJz+g74+ApYek7L/maGhRC0cMdfJ35Qdg/ZPP102H+OXC34QuNX9vdK+P7Z7ovPIcZY4BCKwplYGqU+HXO57+uiU68YTOC2hr+ekFIG0J9SVuws4QTL2A4qsEHN0AHQtpzO8Kkgv5cy9/YjwfnfXCsWf14KPOnWE/K6jYP/yO44seamt9Jb2PSKwVCRxoUc59mPVU3PdTkJr75yf7bzq/26O0Q8KN9SHEEnkLSbBMlvcxfarjRNMtQj0kFFMJZZG9buJbXBs59C5SSpf5JHpgqNJRV1Gc5kkKtsx+Cew7XDf1DrpiCbT3i3xXs8F+u8ZFsfMn74zyUejCAq0jnRbZ3ZIWrtlTT8uSTRVA+z4Ir4izeybmcseguJjZ+kSHOBEVxUCboRYNNH8r3MnzzdB6ifntkKVMNntwdX71jVmZ9fTtONNO7ccrW7R8AY3/Zz//08cwCMV8uXxNPkKc5xpMdeUviS8i8XwDw9wzXD6sUX9jDNyfKEbQQpt3+9E0LgGG
 TdSzeEG/
 GOpSBXIWvOav/oaaS3Ruvbwdq3w6XQ0Zzp7IZRwuKGdUR0ZrP18NVfXARWH3YgmfWy9M74FaiRdcKgml8oI94FrJxHvu2m6LD3k7BgfKcsciKjv43pYkuO6lvMgW4HVPzt42HAMgCinaLPKakqYia4uEsOt9k6/7CVNdDTqnfi1rpNogOefCF62QJnaiUYRGON/wIvdLQjG8Yakx1bF6KMNRIFqYyYNVxhe0YF0yNNqfXAtKYEjLyjIk+t+ovm74uRkNEHfaxmlbKH7IZvbM7i9meiZSU0/xdqJ/wq4AEZjzj11xIXLpYnlXGRYoLWOAGTWoB9YE2AeJswBP2OSzhj6jjY9SrtwCRO4LoqZOdlPSaUBi/PPtBXE31x0jli6hqoClFn7HE0Wrmkvdtg0m8Fbg+paeDCMnQZ34ARxsBWR7iaAbzJ4EOL7vNJDImhY+RE0xwUu4YKTZL2K1ER/f0lBcRvVTjaffwHZeln/1HuUuJJuFv+mBZBrLX98uwPhpHRPiTEYq+js4Wqqg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/26 6:04 AM, David Hildenbrand (Arm) wrote:
> The deferred split shrinker can race with migration of an unmapped
> anonymous THP that is about to be freed and trigger an oops.
> 
> Migration will skip anon folios with a refcount of 1: when they just
> got unmapped by their user and are about to get freed.
> 
> However, a THP stays on the deferred split queue when it's isolated for
> migration, unless migration manages to split it. If migration races with
> concurrent unmap (e.g., MADV_DONTNEED) that would free the folio, migration
> sees a refcount of 1, and drops the THP without putting it back on the LRU.
> 
> If the shrinker grabs the THP at the wrong time, it can end up splitting
> the THP that is no longer on the LRU:
> 
>    migrate_pages_batch()         deferred_split_scan()
>      folio_ref_count() == 1
>                                    folio_try_get()
>      list_del(&folio->lru)
>      migrate_folio_done()
>        folio_put() // 2 -> 1
>                                    split_folio()
>                                      folio_ref_freeze() // succeeds
>                                      lru_add_split_folio()
>                                        // oops on poisoned folio->lru
> 
> This race was possible before commit fea0f0ed65e8 ("mm/huge_memory: move
> anon_vma handling into the anon split helper"), but harmless, as we didn't
> allow splitting unmapped anonymous THPs before that.
> 
> Let's fix it by refusing to split folios that are about to get freed,
> which doesn't make sense in any case.
> 
> Fixes: fea0f0ed65e8 ("mm/huge_memory: move anon_vma handling into the anon split helper")
> Reported-by: Chris Mason <mason@kernel.org>
> Closes: https://lore.kernel.org/r/20261215141331.35341-1-mason@kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

