Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5421606A333
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 17:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ufWOueoj
Received: by kanga.kvack.org (Postfix)
	id AB60F6B05B4; Fri,  4 Dec 2026 12:53:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A67036B05B6; Fri,  4 Dec 2026 12:53:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 92FD06B05B7; Fri,  4 Dec 2026 12:53:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5CDC96B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:53:13 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 33760403D4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:53:12 +0000 (UTC)
X-FDA: 85507047024.09.DBEA763
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	by imf18.hostedemail.com (Postfix) with ESMTP id 3DD881C0009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:53:10 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=ufWOueoj;
	dmarc=none;
	spf=pass (imf18.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.46 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796406790;
	b=GTxyrgChKbdI995F5kCRvGIW6U/u0F5RA5+/rxNCN0EeNz9sNQhrhk39cj4sStX9Y4Cm3F
	I8qwV5+zcDpAG60RbU4FrIgBXzwXshytyirKpsrnkYl1+FvDnkSf4wE9CrbK21eKpGHEHG
	IomYyfzNhOjaDF7jPXwAFfHsdvN46Ic=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796406790;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xgs/qu8ZstMjyLayqzPBi0Lx5tX1SbNcrnjwYcYcAT0=;
	b=xa1gMaoBEqpSauYH96i+pemCA9W18pXBOACwHCesBZZPndTOX1abkPP24KwX/nMKyfWC6U
	4bXcpLAoIZUqV4SGHdG0jxPPIe3d89UZqSrnbimgFre+gTF9AzsumZkpuQbJrRurktl+PC
	+YkVm/Pt/kbPUBDVvlqZjiMAGXggulU=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=ufWOueoj;
	dmarc=none;
	spf=pass (imf18.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.46 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-91c1f548f87so14861356d6.2
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 09:53:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796406789; x=1797011589; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xgs/qu8ZstMjyLayqzPBi0Lx5tX1SbNcrnjwYcYcAT0=;
        b=ufWOueojZ/U3wZX/U/9UcMuTo7MeFTXNp6snYjCE9r8LZmDECm0LzHoS577sUGf67h
         OHhReZNLPJpcvxW7x9437O/fnxd59ZPN5L5fvjIYm0N8owzOx9VmdISe0ZkhkzXlJctF
         NJmisevoXKGzFxnnJpzlYYfjo0ZT+j1v8wnaPY6pTPLqpvmBnBzLgj9rhErRzV36S5GV
         5OhVGy1bhKMwfQ49f7z4udUMtQA4h3D+UBwoIUaGHC9DxStvfpc7j4jCqL83nLYuviZc
         KXFCeeYJiYbd4VPSwZ6CsAIL1jLyj2F7SkiFHabS6K0q15StjJCP2kAjpe3nUPglpR7p
         kf2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406789; x=1797011589;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xgs/qu8ZstMjyLayqzPBi0Lx5tX1SbNcrnjwYcYcAT0=;
        b=jHCxQysSLZpPd6PMVsMnGPEzexmmAyFO/v6mBkGqT+GQi2wd2Ou7BA+nDQ0VzIqZpr
         bz4fOeS6h36MiRd3PRhFuoof2/L0/dbkoNKGaOybZKCMBN+ojECrF8gU+xWpysUETOlj
         A9SuZGc56SRpAzFqkL69td60sVOlpFAdngs+6cHC1nTjxskyfEd5g4FxBvy5/Z3uW+2C
         1QpAAgVngLaDXOTxjoWqGVf9catcuABDBUH2SYWW3qcAsWQz2CbuN/RDkyLPserb1y5c
         v8PYUx0vdvMXFsMwSgEWJn0S1r6f6bQS6STbkLhf8SEjZi6m0DaOlh697N94EKzNH1n8
         BBxA==
X-Forwarded-Encrypted: i=1; AL+hErHUTfAII0bA5e755iTooeNdjHfVVP2HcuT9c5sP1KMPSQxe8v2e6ddIkknFQz2nr88QLsNWUKPgXw==@kvack.org
X-Gm-Message-State: AB4q+uFUl3EoU2kXVUYNkaWqx607y2TUSnyf09+zUfFTyaxQLVwtqziD
	ZTPEpSqogttCyrqDmgxAi/gQzv/ZJJ76V5os+3mmJQUSlwAuoeMEecKizxJfNxoK8PA=
X-Gm-Gg: AZFdTZcvAI/zXyKH0kLPNVD0sDZr5zAdp6Q/DA4h7WxTh31a1gzHLMfrfU/cnXLm0IA
	iFCYxV72IG1SECAZi1A9w8mMn2rVcIv2bgAJhTlwJICbNbPIxoFUKB66T0T1yQaHBJPixtgeqfb
	UkBpNYEz+M71FTcghKd4a92CZ9zPU4jz68W3k4WODnM4xxJEQS8x9hyhtgPlDlocqEdvm1ffXv2
	MCF2wrWNxQDCSTX/Hja8rvXA6nFD7zGD2H6FUPJ+g+bm/oyntEw8a60CixhzDbS+qQqG/PJLt2N
	O1MT+kkgrpwx4/RfEcLiJYw1dRgdY2ULj7bGyH+z99xZvDmKzP9KlX5HxUGhyX2vpT0rt+N07ib
	hwLb0t059DPLkbwQebCrScJbWjwASpMULRbxm27H+PuRNfG+J5N3IYJvAKJtg3tX6iC/d2gKUpB
	d6Gkoa9h1F6XXuLAgL+BclVO3vkqItw9uS9IGXwS43i4hHw39oLF8nhGKba5xnl51DOmOAupE6j
	brAsxuTN+9y16ktuvoSwBl0Pyiyt2GiE0bsRJ2pooZsx1Pi/xckVdm2fTxPiLoEYnzgw5E7TJS4
	33ScNZDb85NMj8ls9wzef+kGwjmAQHhaLF05+tVwCfGyhWtFYDK4F0CYgpux1CpzeFpl8ZkKWFp
	6BYPuC90=
X-Received: by 2002:a05:6214:2b81:b0:921:1ac1:34e2 with SMTP id 6a1803df08f44-921e269d0e2mr46847126d6.24.1796406789293;
        Fri, 04 Dec 2026 09:53:09 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05627efsm27335736d6.15.2026.12.04.09.53.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:53:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, 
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
In-Reply-To: <aw8XThqaTZg_yJWR@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury>
 <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
 <awyhjqBjtnHdsNby@yury> <aw8XThqaTZg_yJWR@yury>
Date: Fri, 04 Dec 2026 12:53:03 -0500
Message-Id: <179640678376.2841792.12783333256826172134.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 3DD881C0009
X-Stat-Signature: ww8crzip5qtdsjc7rwuy9fi6kz57kj6y
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796406790-724823
X-HE-Meta: U2FsdGVkX18WEwYPf2if/bjDv5tYYk16d1xGB+46Odu4I/2dqsBha/Z/C8c8AfqbO0ficM2g7Hi8QcABXfLCyEUHUz9QeHK/d7lAluCAkAS07AWdd+NrKyjIHAPm2FCgg9W4cA4UZI8hUNLd5SF1qFBV+0VrkrGkeGqH44wFpZZjF57ObGSl3xk+lSFU6gz/VIfMEUsujnjJ2WBnTVdvHuJEKyUX5GsDrsyW+cCjHMZN/nDVXAEXFWcaOWn/3n6LT/j+9AmlzkXSkXNoIKKmODXoU83UPenpb2BOKuJq/qEOzZme4UwfjlI3yhTB/wbz6ssq0dcVUvjv9zFqLwFRUA9h0uYhbjdRBO6g0iMYuWalYEa3cU3ImjdWye2h3RKOWX+vWRSwRxH2BXVv+rNquSDlme6J2dLzjnK3vrPLQQ72VclBOTp1Y6k6TTshX+l6W3vn2B06Z7VEhG6P72tC7hkeHxDeAtVu/AkUDkquORfQN1VDVqUfbdQL7xpCfa1wP8DXaTACYtlKrKe8aBDrr/uniUQLApr8frCMaaROj2bmihICaTdmibgslltTourDs9uhsIC+6iOghsGRDfAZzM1D40WsUrVzmcQbko54nCIwzAkF6MUu8Ywao0HqwgEVAa0s7/VUxvdHWwk1HKfBCJae/sKr2Qp7VJfYWQxR5sXeS7pMPX+MKVufGLi2FLBk8pmEQvAdKRhpquynsG4nk985v1+TctTdUymhUOIPrf20ku4Osq1R6VgjjLsL5L4yFhciqSLF8xw1RjDrBIWHg/n2pp6svM/foUCOZYWtlCeI/62jGi3jLEiYwqq6tTh+GLlZPdlGj/lgVtF0VxLDHIJikKX2qDPc+ys0/E/V+xoeshaDAWexenRoVnSy+4+VAiMbFVb4aPhZNsWR/rnKpuh9BD710ZfmVXC4tOWHZ9RV8dRZr57GTmrErsrDTKX2eQXMgFH4l9903aqNJE4
 9Tcjn8+8
 rk7fJ3DwTBRNitErzbntX+3m0AXldJ30DLgfjVsSOQUWP3dPTQ5o8Hd2Zj+RvqdpcVN3Htl7KdhIbe3Q92Wum6kjdX5Bl3LOTprVcXpyObOTSV2JAqVKyjuFKQyeZs66uizPuoAAxMvumS59mqX7bvxoOwFqzBDnrzsaIZClMTdADuTneEWVOEF0fXPRZ5TyGGp6wy3u0NmWd6drD2IBLVOoWCUzNDcglcsLoLED6b7Am1bffYmpmbUCDuL6+jR9GjzN+MZyVIQmkFjRVXIvdxdCJevfwY9lhGRp6PMYqd7y34GwHfHzl0ZwMbBtwIjmuC6b22b89faZGNCT96boVP54j4f9jmFRSk8ppB2BPtYb3bYzR+kr9bFFIB7GibM9drdeqqK13B5510TS0b9wikXxTb0dQ1AzU/5WVEnULDbCy//8H/tuuXYwpYkYspbdrquhmCI6RnXhu/Nyy3zayLc/Maid5++L7MMoRbGS/yPTKMdo6EkPlW6NXDNfkLSCiOhiQCSJf13tum7psJ2aABI3l06hu6xsC8wcPeHjxUfgmeGGN7bQuogjzEQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-01 13:52 -0500, Yury Norov wrote:
> 
> set_mempolicy(MPOL_BIND) is 5% faster with this series for MAXSMP.
> 

just for additional context, you're saying calling the set_mempolicy()
syscall is 5% faster, or some other operation associated with the bind
after it's put in place?

if so, calling set_mempolicy() is not particularly hot-path behavior so
this isn't really useful data.

> Performance: MAXSMP vs 1 cpu x 1 node
> 
> Baseline:
>  - cpumasks basic ops are 3-10x slower;
>  - nodemask basic ops are 10-32x slower;
> 
> This series:
> 
>  - cpumasks basic ops are 3-10x slower;
>  - nodemasks basic ops are 3-10x slower;
> 
> Before/after:
>  - cpumasks: no significant change;
>  - nodemasks: 70-75% faster;

This data is confusing.

Baseline vs This Series are both slower? slower than what?

How can the baseline be slower?

Before/after what?  The series?

Please help me understand.

-- 
~Gregory


