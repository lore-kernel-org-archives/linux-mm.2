Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9119E606A69A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 07:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=sjvJ3CGw
Received: by kanga.kvack.org (Postfix)
	id AD5926B05B5; Tue,  1 Dec 2026 02:18:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A85FE6B05B6; Tue,  1 Dec 2026 02:18:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 99C126B05B8; Tue,  1 Dec 2026 02:18:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7A2246B05B5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:18:18 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 06C7F40D8B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:18:18 +0000 (UTC)
X-FDA: 85494560676.04.ACB9FE2
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	by imf06.hostedemail.com (Postfix) with ESMTP id 9DECF180005
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:18:12 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=sjvJ3CGw;
	spf=pass (imf06.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.118 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796109496;
	b=1lzPy4Pwkk4bhrt5T5/ZdE3pkrwMuLi26ERaYVhY3Y6Lp1iyGkoh4ziV0R1YcYiv5mfM/j
	mBApLdPxL+RUTs849y+i2KS45fgTCJRXKTWuaotFHIC+kkcO3uCWOtRgzNYc8zO2/GyTVk
	zLmrYI5UZHMjTbf825VOqQw3+JbJw2g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796109496;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WZDTygY6vOd2Ozs/JURt5dLZt3yAD2SdaQYaU/4uNWQ=;
	b=rSN9VcQ9nGOp1LgeUCKdAkVFAkKy8eXx0i7NMXYxOzkF8GDh87Hhgjyi0cikmd7N+IDscW
	63IQWt2cSb8BTRPHK1dQeCNcEqWsljkny0QMy+AcmuGeB6Bdig+uI4LgwcEk5CioudLUJc
	Hn5AdDEYMfTe09p7mnYbr6Xz9YZ0ZCI=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=sjvJ3CGw;
	spf=pass (imf06.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.118 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796109490; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=WZDTygY6vOd2Ozs/JURt5dLZt3yAD2SdaQYaU/4uNWQ=;
	b=sjvJ3CGwtJF+rtPOgoJ70Wv07f0bSBiDJcKshYXB7M7s6GzsK17BHMLnhtifbcTl/rCtpJGCcMQP+1iBK+9wczeHk+XOUKnmhUam63+0IwEs3jsaLs2ASs/AX7yML5X7yB0Hiy06uqty9UYrDkvxrMez0WPwnb2M/ADESEsoobY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R701e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=18;SR=0;TI=SMTPD_---0XFvuofD_1796109485;
Received: from 30.74.144.135(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XFvuofD_1796109485 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 15:18:07 +0800
Message-ID: <86852b44-03c1-4865-8ef0-a7c0d0b26113@linux.alibaba.com>
Date: Tue, 1 Dec 2026 15:18:05 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] mm/mglru: test PG_lru before taking a folio reference
To: "Barry Song (Xiaomi)" <baohua@kernel.org>, akpm@linux-foundation.org
Cc: hannes@cmpxchg.org, mhocko@kernel.org, qi.zheng@linux.dev,
 shakeel.butt@linux.dev, kasong@tencent.com, axelrasmussen@google.com,
 yuanchu@google.com, weixugc@google.com, baoquan.he@linux.dev,
 mason@kernel.org, david@kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, ridong.chen@linux.dev, yuzhao@google.com,
 stable@vger.kernel.org
References: <20261129143759.96221-1-baohua@kernel.org>
 <20261129143759.96221-3-baohua@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261129143759.96221-3-baohua@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 9DECF180005
X-Rspam-User:
X-Stat-Signature: qc8wiwuu7h5ntkyffp513fczs9xnsir1
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796109492-934684
X-HE-Meta: U2FsdGVkX19+UbQwxELyFikdJuFlpfIXQKKI9YOoVVZGXcQhsPNoDxQ/NQ+vgojk/Rf0S8ieEsEWBvjwtmpXWrwjPMqpCbGa3JClKnmCy4tcRiTbrHRyVRy6GEHyJV+MIaIVFjOauGe4ZPPz3KQan71PSP5X5H2uC7+Eyx1QiHzX5EDnytFEOyVlMvRThbUva8FIHDB3NCt3PtbPrgI5jH81M+6oA/E77UiM2ZaF4/eVc7fUI/mYnC/xAWfyLz6Nfxmb0bC+60cMUUQUMSeFzbpOsjdmKjuUTWhBgUA0b6gHu2HWhH+wYdDTyQH/ozm1fDnrRzkXwOtDPt/p5IVNvIOClgBYyMZE65cAiP0YwCZ3qzPJt2ylYiUbUeWj+rPwVpdcD16Nt/2pB0fFn0kb7+bKoN2hb0lc+eYMMzoGsWgAb5LrizEScoI4Nk/vVz/nY0uFpdxA/WnjCW5/SJnHbbeZsaEJ7sqSYaULhntqUJiGrn+9C1Mv1SV0PRB/sCSRg9+p5wR/JHcqL9dSFTCad/8/f6Wu/aulkQmIWvHzMHw9cwDwMEseKPTvhipNjGFb6q3/VVn2kxNXqbILlU863SNJlQePnJus+pwnkNq2N0YFYOW6Il8Czey1z2YNO2yJjA9yr3UbHuPhvHy/lkYivRKUQfbfMBymtn1cxS0GZd7k1OUW1DdoNIPkWq9G2f9u++uMJekHrSFRC01eieYYL7LRV61QPsP5QrPf0KlUfq4LwTEAxZh7k/d9UFOrLgGR6BlYbdSTBIEzIYlznQYPcK5D6BErHkymBHEgrUO7naCgKWM+DYmHzPEk2HStKZaKm2ON8n26QjaWcqIWRzrRPIqPkq5NNIbeofwoZxNhoMwKOFlkrcqGMN9SSNtUn6qNYNbc4KpeWN3xyE3R74vPn666q/dL1fJVLecEgpXUS2vHdjGJ1+99HyfhGGk7IvJ4ORaER+gFRP6ovm2AwId
 FxGXaIle
 zM5uun6zT7ndsvo6/gPpYzt8/uGP3QoRmxWo0Zkct+oFccYjwCmCkID99AwV9ya/cSU7E3AIrBIoKyJDplLVNW0o3Rmbu0j3Ei2KjC/misHAkWQQHQOm/TyRwvobsN6lpvXzWpbXj+mZjCOqh6DzevFmaycjNnIQHCO1eG+gqjY0lTIxjyJn4tmswIHXzwroSKoTsWbvbMDSEemVbywAgJNkVPGZum6GDAH5OoSoqLeZ9Ly0pSTu9ams2VRkkAstvRiioLQoINbXRCBkAv+xpTsZIJiCbwK+5pOFSv98Yl+9pMOT+xehY7T0Iicr9RYTjP5ONIiWuwP53f0svACglq+mT+z7332d/XYKfs5FSH9bOL62MpXGxZSlBWkVpvEweuO81DBghfwTtIZdhgLK+o1e4+LbjVBXT3i32d5h3JHKwLBN4QBvmKQZuEwPBsIo9QK4TfOrPgKOnV6MyIoHEX8sEg18a1HQJf6beuBKNQtEzgGnYhCQvNL/HSg2EJjsrZAPeWTWyYK1/n2Nm6dubbJAAclMXA5UrmVy/BH7jW+Fhj9E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/29/26 10:37 PM, Barry Song (Xiaomi) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> With MGLRU, reclaim that races with compaction for a folio can deadlock
> on the lruvec->lru_lock that it already holds.
> 
> isolate_folio() runs under the lru_lock. It takes a reference, and drops
> it again if another isolator has already cleared PG_lru. That
> folio_put() must not be the last one, since the free path takes the
> lru_lock if PG_lru is set. But compaction can release the lru_lock while
> the folio is still on the list with PG_lru clear. If the folio is
> truncated or unmapped meanwhile, the two isolators hold the only
> references:
> 
>      isolate_migratepages_block()  evict_folios()
>      ============================  ==============
>      folio_get_nontail_page()
>      folio_test_clear_lru()
>      goto isolate_abort
>      lruvec_unlock_irqrestore()
>                                    lruvec_lock_irq()
>                                    isolate_folio()
>                                      folio_try_get()
>                                      folio_test_clear_lru() fails
>      folio_set_lru()
>      folio_put()
>                                      folio_put()
>                                        __page_cache_release()
>                                          folio_lruvec_lock_irqsave()
> 
> The fix used here is to leave a folio alone if PG_lru is already clear,
> before a reference is taken, as isolate_lru_folios() does. An isolator
> that clears PG_lru after that test has to take the lru_lock before it
> drops its own reference.
> 
> Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> [Kairui: Improved the comment]
> Signed-off-by: Kairui Song <kasong@tencent.com>
> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

