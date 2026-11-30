Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78DEC606A329
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 19:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=eBW/uZCA
Received: by kanga.kvack.org (Postfix)
	id 772DD6B05B2; Mon, 30 Nov 2026 14:59:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 723AB6B05B4; Mon, 30 Nov 2026 14:59:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6129F6B05B5; Mon, 30 Nov 2026 14:59:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2F4726B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:59:42 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id ACD5412097F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:59:41 +0000 (UTC)
X-FDA: 85492850562.24.2765A00
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	by imf10.hostedemail.com (Postfix) with ESMTP id C28D8C0007
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:59:39 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b="eBW/uZCA";
	dmarc=none;
	spf=pass (imf10.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.172 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796068779;
	b=RpVchNIltzr8ohXdQaosEDpBK4C/upJVOYECuzu3IlNtOqVPt3gdKawR4ATsgFtSygL0RZ
	IFdLB3xRuken43aikAIUJwtDhCuy/Xya05anYnO3GCaWrGy5b+ge7FCUAY+M/iZlh54CJ1
	gecXHnI3l+CqNpE4nw+xEKBPRX3rM/s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796068779;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZgxkKbQuksRW4bq+HxqSTRsIVL8MfpbX/4nEAm1eXCw=;
	b=6qD86c53bYzZqwJV6tZ8kg5BS9mz7SO+I8SXBpDXyVpH3Kbiw/g0AgfV4X6MEqOS+HBEUJ
	uBuM4DAIp4jUKFaPOqOPvn2WvGvGRj3vnjXjjHj12m8Uco/ADxCYhiA2MLOhewJMlrcXvJ
	TdzAaI8Ybo+Ovrx24grJxIfhL7xIOx0=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b="eBW/uZCA";
	dmarc=none;
	spf=pass (imf10.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.172 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-93f3c616c84so838162985a.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796068779; x=1796673579; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZgxkKbQuksRW4bq+HxqSTRsIVL8MfpbX/4nEAm1eXCw=;
        b=eBW/uZCA9nqo08qkjNtDJF+PVXvloTyg3x4ws9Dc+Qf4XECCAZuFquqCk5D2olKPoZ
         ZZF4RR39VE/44rGKC/Sdg+7oYnvjd84CnWua57FMlNkrR60qWX1UTc73f/DEASkAZEPY
         /28KN+HSCHYKzYm6cyT1294uivm2YIQPWbtfqAYx2cLQhusCaZJy+ukZOxso80FbG5N4
         0iCFJPrphX5xOhNiafwSNyts+Hly0vPT3hzzyXmeUD3Oz6+v8IGnFBjx1WAv3FFV44Ut
         13tHwKoFXIW4VLyW673/xdrPPzCwqtl8ObndclnMNGKbaen/VZlq5sJ7fdegwhYzBKXA
         2S2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068779; x=1796673579;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZgxkKbQuksRW4bq+HxqSTRsIVL8MfpbX/4nEAm1eXCw=;
        b=Nl/UCA0M0ENug9llqnGKwX6svirE8l7hNsVNWOhENnCLVTkUiwCxHEqksfQeiveDYJ
         BzWatuMPA2quw1Hyi9wWLH0PjKlL7L+2IQeyF5mRhW0/5134l4NvUrG9atiNoqtdccjw
         9raMy3+N0ra1MXa8F2JbOxeydFbzOZryfr2QHpNl3JbWGLgtz1r7oOOWDoEQvjMvvqbv
         0YTpTaYmniOMsF2JiDAXqTCuyZ6R2t+EALWi6JksDBH4ttGipgpZI/JCj7zRhWnz/Xu6
         9OEQ23uaS7XEU4SyRccFu+d98rVAZZr//1qRj8qiJJXq9R4+6hJ4s4CvKC7VurS4h64q
         NeQw==
X-Forwarded-Encrypted: i=1; AL+hErGk1WFttv8OxQ9+LSIm8M+v6Bp9AZv9eE8w0fuShE6igYU+UAUkxevyUKtUQCS6n+ELqPmRBiFO+A==@kvack.org
X-Gm-Message-State: APuU4Z9pgFiql7KH51LTA7Q4Iqa2ViA7VXCoexzmaxhTB4RMaH1Dd0Oj
	HJznnV3T1ni/rV1lQvm4wsllUfB8Pi/fZ5Ve1nrfp2xhsHYVEtE+SYMexIWBa+jtrUE=
X-Gm-Gg: AZFdTZdpD4AXsbl4tuqfb3OWh0rE4o2eSPVsCgabMo7CkvVe0I27Df4PcgT+lKAicYI
	7vQMacCAv16D1Gvjxf8KZFRL51PTxlv3RqzgNjeBJGRXbZ5GJB2+ZO46OSpNF46fBkRbF3kn5O0
	SJmHjGFliNafVF7ZlxyK8KJDTIjmY8VC+eFkm5PxwjJT7erB1TK4YOzfISz2MgWVWi0CKNCLjlG
	sIfgWFauoJ7CEtPWf33ER62k5fOC6cupptz9AXQBetsWVw7uj13oYDP29TkUmuUUKDdEtMXGTv5
	3axA10OxoxEe+dteh6NCWxSfRw2N6JspnT6zP9fk8BIM3UTchkIu1v4BoKbRXeaRu0lo8prGAdy
	ZtMvAPTCqC1KWvo2zthz0qxRFR9NqiyTlS/k90MyW+TQP84ljcoZQi8u0vPELfbbMz4TmlCU9Fp
	BqLcXyjnZ4VCGSbI8gpBT4GiaTRFrMas/PAPDS0AHJbgsj8MZ+IIn/G8ZYbHbCm8sKFegNZXoLU
	i/SzEsbEd81OpSPLAZ4+vZoQNpo4MS8Wg2vutyJycosEKRcXlsKgf4DVIG2M9/INpaA0uOGKiTN
	ZgTqQ5L5Zqx9MEt1cBVgH5noAWpb/4TzlGkGRwse4EHDMPpW3ULWXcoQFlyZ3Gph2716xn5TmXq
	68i+P6Ok=
X-Received: by 2002:a05:620a:a982:10b0:949:c532:c427 with SMTP id af79cd13be357-949c532c487mr4233863085a.10.1796068778834;
        Mon, 30 Nov 2026 11:59:38 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3a646fsm2655922785a.22.2026.11.30.11.59.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:59:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 11/11] nodemask: add cpumask-style operation size
 bounds
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
 linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>, 
 Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 "Liam R. Howlett" <liam@infradead.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yury Norov <yury.norov@gmail.com>
In-Reply-To: <20261127230128.111933-12-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-12-ynorov@nvidia.com>
Date: Mon, 30 Nov 2026 14:59:37 -0500
Message-Id: <179606877701.412063.14508847057119050581.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: C28D8C0007
X-Rspam-User:
X-Stat-Signature: pjdtxpigcc8phhwbdt9pwrzrghrx6gag
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796068779-863972
X-HE-Meta: U2FsdGVkX197s/783nke1cVm9xCpf/2Alyi4aGb2HNEiSk5B6AkCFBzegORn8TQm9zLm5pvdbupUkwG+r99wIde45ub4Mni/5pUXDdwNf/zkeq3jSQBslb+QpVtCt9SKWI0r0rFKI5g8usgQY1vCFwrsaNWhqfFBI1oOh5W6ET2QnHu31iL7ou68NLFjXuizwbIZh5BrmWDqQGdirvL3/MV7+f7xFbzb2YCM4K6gAm7uc6cf3sLEtYvdHW1i2V+0ZQ7MBNWIdgxqlB6zMVbFFkbPMNnuUCRMmGmTGiuoTbOFqL7n24QQQ/7D9gBfedRDQij0urNr1yl7hEnHhIwdQ6d1xBjuxlkQUJ7vg7Hk3s+g7ObNbes9n+fE6jCxhxuhBs8P3kwzvC20vasx6A3SsC27LtjrAZaakHujdQP5t/Ykpt7UrYSvvFudwLIBvWPXo+fMV/ChLvbAO//YHnL0LlbzsAfYUiLdZ4foGfkJUlJ5aEathxWa/4JZ4BM+lKFEIBIV+wRwi0h0I5Q6Ipj21I/8lSGyl09ERvTHZX+T3qavb0B05hkmUgdacwkBFW3ukfDMd7rcZCyQiCuxp2kNkqX12yK8a5X71DsKevlPdd0G5TEVFVBnz+oRZAEah2HJA0dldKKkaZPpOAP+IJCYBcetz2q93a6xAhWI8K8yqjenJKHa03kxFaN3C4IRnDJGkIlO8+dsqMNQ33YeCFrOHqtDwyRANBU8+eLngVIxA57jkf0VpUJUgQ8eLlp7/idoxdS+r0Yh6aiBJCtt9dpDoApq19/60phK6dCsz2NBtZEMJUBAkTtj9Iv0kF9Wly0UzADSE/398uf7PPfhejds5lzH76x4uIzJkFg7fe5nYXA8Rh4ehQynNHrpGGwHt5N6GPYKLj27Htz8oYuVay+AB0wyA27Sg464qBZFlCoSlT1bGtfi2K0unUQ8DpAI7q8WEqCRLCubETRaI9AwhBm
 in+3Z+Qs
 ehjhM+NPxQCIOGw6s9CIFfp/D0rQeVn6fqzwQzuHpoa1iDlEZia3XewocTllw378lktj4i1wS+c6dsNoPDwMP49IiqgbfkNkfdymJiRp5Va41PuES37tuU3UCVnlW+YA6Km/vATnwX4UIlCnYA2oXXOGfj4FrxEUmB2rm6C6reqT4l6hgLilTis6Etfw+/J0bTP1Yii/VjW3D/SxJfZl1F2VS+aN3TcrqLhTpbvq8Q9fnqM/WWkg67S/vt2jMNYbUbeYZJ1ynRT6Vmw31aJarEKOGfEyuO+3wljclGogmuFxjqSdWdiClTcD3jh8AKJ6RNxAq3CwstMmLKgTVgQ3r8t4++GQOeYrWWB/YZttgPQnfikSx+1zmOUyXklqAWEKVa4TjUt6eyG+Af6Vi9FzEjr36AgnN+GLmmESWlwd0MVb5Ryhn98IbCYwtwJZEpYp97bnol3cQfrcL3TID4ljg9kjWASLf+b3Sl+tMpU5QVIIN6sWTsRNH6c6UhdiOhdo9zxv9zmXLhhDCGj/B0bNAAQZ15o8lykR84v5r
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-27 18:01 -0500, Yury Norov wrote:
> Nodemasks have a compile-time capacity of MAX_NUMNODES, and
> nr_node_ids describes the runtime node ID usage.
> 
> Modern distros like Ubuntu default MAX_NUMNODES to 1024, while the
> actual number of nodes is typically smaller. All nodemask operations
> currently refer to the MAX_NUMNODES, which adds a substantial overhead
> on every traversing operation.
> 
> Simple switch to the runtime nr_node_ids might hurt users configuring
> their MAX_NUMNODES to reasonable small values because the runtime value
> breaks compile-time optimizations in the underlying bitmap API.
> 
> Thus, switch to using small_nodemask_bits, large_nodemask_bits, or
> the precise nr_node_ids, as appropriate.
> 
> Bloat-o-meter reports 1-8KB decrease of .text, depending on NR_CPUS
> and MAX_NUMNODES. With nr_node_ids == 2 and MAX_NUMNODES == 1024, basic
> operations like nodes_copy() are ~4x faster
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>

This breaks cpuset.mems :

2 node host - {0,1}

echo 0-3:1/4 > cpuset.mems 
before: succeeds - result: {0}
now: ERANGE

echo 0-1:1/_ > cpuset.mems
before: succeeds - result: {0}
now: {0,1}

i think nodelist_parse probably still needs to use MAX_NUMNODES or the
cpuset code needs a change as well.

But this also has me concerned there are other non-obvious, silent
changes this patch produces.

-- 
~Gregory


