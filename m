Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1698C606A33B
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=fTSbQuGQ
Received: by kanga.kvack.org (Postfix)
	id 086DB6B05B8; Mon, 14 Dec 2026 03:11:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0096B6B05B9; Mon, 14 Dec 2026 03:11:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E14166B05BA; Mon, 14 Dec 2026 03:11:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B1BC16B05B8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:11:37 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 18E09C02C1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:11:37 +0000 (UTC)
X-FDA: 85541869434.21.4A5ABCD
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	by imf22.hostedemail.com (Postfix) with ESMTP id DEC00C0008
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:11:33 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=fTSbQuGQ;
	spf=pass (imf22.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.110 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797235895;
	b=0uGHNAL5shFuJrVr755LkoxLOfyQJMUaq4XqOpo8OvZK9+Dk07rFP38uiW1O9IF1Nt32Lk
	KdH4jeQ72dqLjJTFJxFm3zHDP6GOIN6UsV/cVfAAyGJfBdv22dnsSwACPpq3jq3phgXJ5A
	fxxlK2vqjJkMpopmVgg36g5ouzQci3s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797235895;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=deGp2j9iMO7o5sGolb0OTOxti+KEsMzA/PVwIKeE/70=;
	b=x8Zs+ksCwQv7WLKwJYmiSGMJwqi9TYDTyr9yv6n6WKiGnSKC2MiQNlDKbsHfeLIdLwY3/B
	yo/ynO8csIei2pRSldvw9TRWAmb12mVR0W2MFzaI5UbmTuSqYcKy9Ey0m5lPldgP2RVYag
	p220a1fxnQC/yyXFYnzboifHAjVOHAQ=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=fTSbQuGQ;
	spf=pass (imf22.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.110 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797235889; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=deGp2j9iMO7o5sGolb0OTOxti+KEsMzA/PVwIKeE/70=;
	b=fTSbQuGQTjvGAx7rVUYwDE8487w9crUVIXLPRlRZEkgPoxulwlgB/cnxCuD3wXowYODCD2t1syyk0J9CVxMFXv0RluUM8dEEu01ndLeOfqCAEZJQnmOdV0lVpvFZVqpUlu9g1iaVBrz8A69vdGsbilovski5jrz+PdOD2kTlCQU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XH7R1fK_1797235884;
Received: from 30.74.144.164(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XH7R1fK_1797235884 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:11:26 +0800
Message-ID: <4c75cd3a-b8c4-40dc-a029-6e23fbfdb6f0@linux.alibaba.com>
Date: Mon, 14 Dec 2026 16:11:24 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/mglru: account refaults regardless of the evicting
 memcg
To: Ridong Chen <ridong.chen@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>, David Hildenbrand <david@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Yu Zhao <yuzhao@google.com>,
 Kalesh Singh <kaleshsingh@google.com>, Suren Baghdasaryan
 <surenb@google.com>, Charan Teja Kalla <quic_charante@quicinc.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261211073611.3162162-1-ridong.chen@linux.dev>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261211073611.3162162-1-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 56bd9111k46kcw7dejb9eete4qkz6adt
X-Rspam-User:
X-Rspamd-Queue-Id: DEC00C0008
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797235893-329610
X-HE-Meta: U2FsdGVkX1+OGxSBT0Esyvvvf4fXEzi87sZ9fikRGeSHo0xEfQnOswAj0CqCWqYIDpmsfVwYEY43lW0ngDim/lzHFxJnCiDV7zby7pOlA4d5Zz4Ee7ABIKvqPE81Lb5gtVEQ13L7YYlA28EjIXpcCVaHDlXBPpvfwJPLED4hZsCVP0P2oLV3h1M55JSTfP5APzgFuxjhJETmWpNK2kIxEAWmzVoJd9oRdx2wZMA1uvoNNr2PvZIl1rFX5jMpXDk+EuFuRH7zREd37H+WIJ1FrEqaWrrH+CDLxon/MuLrE2puxfCuYCD7y6BuXVOFYC9vrypJrzCKkpEkujXGYwMy3iMXf2YFRg2IfSJ9s9icAZeloVq9h3BVwpuGsvcX7zj3cBv4jGMJuiC2BxcMMwoju3uyzm9fW1ToSF4n9+wAiTmnA/vpGx2GW9dDsYYfq9FabK6zRv4yGYo74JmVKo4+i7vDp8Xz+xuUjY/U2BbVlZMx5uOn1xgiiWUmjkxHH4QY9VZ4hei6SEzuS6qNEAe/FjxS3uy2YjL3N+erOjlo6Q9y6Y39K+QLPg+X1nVDPQ/9xJqAfSmNyFIITMC0DkvIXXzhv6T+I96/4i1tDLGKHTGdAis3OPsIe+Zr3garF9sgiUg8WqGeaTo4VsQsxJFM+esiTky1yNg1WS+uxHrGM0a4W+amlkmNQ+HhlZaPKyFF7j8bs55TOaolCDrPNXqwTPhYSHxBE7aRIEzhM2aii7qoNKR/8ijDq5Nyr/A2MZsS0gABfhJL4+mVCTaPHy8LS42M3K7gBKY7N+Ousg9+mRXLPOHpPG/Yyy0kcOTVK1q0d+wKTuPhDsX3e6iSAayaWPWjqy7zoYIGqyZo3V3AxSdB1SP1rhwbq5RR9J+nwoG79r+91/0zc+j4ggSwbqHtU0hf8Ape+Z8P1u1vBR0cglGWeXfkZmAiGTW4AhJ/Ycu7c2lnzlvwW7WmXBV/cC0
 LjByn/wG
 AhTaYsOx8WvtNMROzvmXw4IzkVIYOUfpnUKHcoucLR79MUcl99QkItrxJXpZX0fSC3oxUGYF4xny0tjsim3KM6YlXA82Ij80tShvVgxX62E9mYyJNvZ1uZssr194A4ojsk4hsTsX+lRdQdOek+xpBJMBcsRMq4fdskPvQjJefWLJoZpbf/7f6IJNLm/RtI8DjbSrEUPyhBRZMunAtEE0a0ZwSJZEnoInshS8cH1DrMdeEDmVXQUtttP5Xg60TWu1HIa3yy+RWEmsxSEGzLAvHOpt+m/FenpqK2ykhXhXW7W15wQqlMQfAcLeB4K1FSlIcPkm9Ui5A9Sxez4DuQXiIUmCg8T5JqxC1rc03DYIChKIr4sOH2RU1xznxopq3qh0p9CcCamxGpu0M7VhROZoTZPnY1WqBGEYhHjVUIo+iH3X926tkDNgder7GeBPTYyTVkWQCpQwMyX7pf6h+vi6uv+7rpQ6qyhxkzimcfWbLkaYe/Dr1YB9JzMaqbSsUTbGZyhyV2WqH8RML5QCfSUy0lMrMYIQZaAsJKE0Cyj7zbESp+rs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/26 3:36 PM, Ridong Chen wrote:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> lru_gen_refault() only counts WORKINGSET_REFAULT when the lruvec
> decoded from the shadow entry matches the lruvec of the refaulting
> folio.  When a folio is evicted from one memcg and faulted back in from
> another, the refault is dropped from the statistics entirely.  This
> happens whenever file pages are shared between memcgs, and also when
> the evicting memcg has been removed in the meantime: its private ID is
> gone, so the shadow resolves to the root lruvec.
> 
> The classic LRU accounts the refault to the memcg that owns the folio
> now and only uses the shadow's memcg for the activation decision.
> Reading a 200M file in memcg A, reclaiming it, then reading it again
> from a sibling memcg B gives:
> 
>                                workingset_refault_file
>                             classic   MGLRU   MGLRU, patched
>    A kept                    +48648      +0          +48643
>    A removed                 +48648      +0          +48643
>    read back in A            +48648  +48643          +48643
> 
> Userspace that watches refaults to detect thrashing, such as Android's
> LMKD, does not see these refaults.
> 
> Account the refault to the folio's lruvec before looking at the shadow,
> like workingset_refault() does.  The per-tier refault stats and the
> workingset handling still require the lruvec the folio was evicted
> from, since they feed that lruvec's PID controller together with its
> eviction stats.
> 
> Fixes: 3af0191a594d ("Multi-gen LRU: fix workingset accounting")
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---

Good catch. But I don't think the right Fixes tag is 3af0191a594d, as 
the problem already existed before that commit. So I think it should be:

Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")

?

Anyway, with this addressed,
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

