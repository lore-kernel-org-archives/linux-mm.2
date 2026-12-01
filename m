Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0923606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ilWb0vjB
Received: by kanga.kvack.org (Postfix)
	id 46FDA6B05BA; Tue,  1 Dec 2026 09:51:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 447646B05C1; Tue,  1 Dec 2026 09:51:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 35D466B05D6; Tue,  1 Dec 2026 09:51:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0C2F56B05BA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:51:54 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 97A8E140DF8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:51:48 +0000 (UTC)
X-FDA: 85495703496.29.23B63FE
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	by imf14.hostedemail.com (Postfix) with ESMTP id A188E100014
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:51:45 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=ilWb0vjB;
	spf=pass (imf14.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.174 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796136705;
	b=7ctp9aNw09SVSk6xUvN7uGLsCWMjSN46ROc1Hw1o0cMmNdFV2/J9ezvU3s/7I9Lws03omm
	ufZ2vyGh32vZ4wkEy0vZPERhS2u5il9TWmEQ8cODz4Vd/4ZkllZWkWuz+ZzpOUQM3X9hbU
	56Dtx5IdbMY29bJTd+85xhwnK9vWgEs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796136705;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tWNUe/X9ZQ0BQGT1mJvrnXLh1o5PD6/Q43BRfopb8lc=;
	b=e94lmpDJq7iRCeXweJORsQH83sH9OL2DgiY1zq3q4ogAPrUmRdUoLs49QSKxw860WT7JtI
	zEvyBxD2dy7dnTHCSHdBkLgZfDqKpYPccsEPwHYZsyyfDl1naat/OJGh9PXgnTMUHhnKm3
	dvlEB43xI5FA6oKxJYKyphnKKuT3Ax8=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=ilWb0vjB;
	spf=pass (imf14.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.174 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-9497a167a6aso1467380685a.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 06:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796136705; x=1796741505; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tWNUe/X9ZQ0BQGT1mJvrnXLh1o5PD6/Q43BRfopb8lc=;
        b=ilWb0vjBkDlupeXT9so14V5ehM4r61NkBTmHQuM7IJ2ovFxv9zi8QJLJs14TcMWWQT
         vk7jv5U2p0caY6prsgNPiv2Kl8fZY7bWldMy3RTTSVKYnjwJKygH07IOXAKp7+7m9TaO
         CFapeJ+xwIAyDJypw9lQ8Jys5ltLLJcUqWLr/ppjLaoiCKgMBrqGCQmPiqniJ9jIQAbN
         tWpntnglNOkH/Ksu2fgZdWd/zG0wrKBUy0r54S6nFwVnvD/YLHmo1CQRm9WJAYpvEqI2
         X4I9oLlY+9+EP31O7rd4qocwWmqyinaT7zt6YjVZP+qGs0SExt8iJopYfi5pZtGSDsXM
         1TnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136705; x=1796741505;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tWNUe/X9ZQ0BQGT1mJvrnXLh1o5PD6/Q43BRfopb8lc=;
        b=dqjmBONC4bGY8iAQioqydSoeyMHPSoPt52ha5VXa641ZXW/8106/OORLxGcxiJ9p5E
         KtnVNxy2GI6HXWi7YpEnS3nqRX9BvgbA96HUF5sFbGPOrm0OPFiciJAdn+RbaG6xHE2A
         Jwiemk9PNIJZ7K8A0bo5JXaqpty0C+E2NiL3kAi1SMUKDllHDzHZxPdwUlvk0/ehbYxG
         nz+kk28tKun1GT/qFUxhtQWM5/9kbBJ9H47gpoKwyR6tELfjRggJ7NASnGuvl8DDiuiP
         LEQu5v60HZOcaK3L9KiLHdeagbO3AmjZ//JbXo9zJl43yQ9tG9SI7UAGGg3nhsJFF5WZ
         sPLg==
X-Forwarded-Encrypted: i=1; AL+hErG9Ar5Poj5rGaXHUUqxnWHuP22c1gznllc8qTlekEIKnRWB5KtWOpAjzzRiEPPBDFxXw4MZy73KlQ==@kvack.org
X-Gm-Message-State: APuU4Z8I1GhQf3awQ2Rijc+McRhLEbtqT/xRUoFFGCG3IbHIAHZohZ6E
	hIaYMlHOTfISO4h856l0zwmyS62rV79fYOQzAhn85A7W/beUvE0AZhiPqdjlDY8szGA=
X-Gm-Gg: AZFdTZdNwCjiX/AUm1MbkUPWlBFmuNQLYsywOwnUAxm0IYu8jgv5tqLFZCNoy3gMFJC
	zP1yE3jYptvk88LDGXr4XDi0pFoAAUOIm12fUha+TlBGCPcl7GW/5fyaMlH7za+FUNmmmbXIXdC
	IxUQxvDYTQ/QcHBiQtJgW1f7TxTCpTxeoV4CYLMn3RKOWmVdsQknAtJ2XadkiHlZAFK517e3D6J
	5LPvsGeIEce4WhSHrUtEdQ/w9IJq+ij7oXXXQTG+T2UJVOVlEOZwUQQMQq8wkg3g3pYYyzLC67U
	GzZt8uUVdQYMzI/znJwRP6B3o9QRTukMwJvSMsdgE6l9j1JkIDoQ+/t8uvgDppBBP1PiEnYWku6
	M9a3HAdIx9j7G5PCX0tsVS3DV3gc6YfqJvRXuefwbAvZed0OFPT+XhvgX/qoV0zwJ0YHqqfOj9N
	l2Jx0HBdqEzNfyRVwN6b7cxaaICF5d5jJ0T26Rjf8gnco8suRq+BPcxjjw30W6ssy1Q3/nakMO+
	v3JEhWG0fBEokQBTr+c8DhJT8Wv77VrqhsZl+qJi9CeLaAnpdAHGiYOLtc6fQfFVRs+DrfW+VT1
	e+inMpVVuJ47kZkFx0msNYpwUOsQFHWY1zIDmk6dTj1HmV/ucgrc/0IvamjeANcyytEu3atTknI
	SGtZdtkw=
X-Received: by 2002:ac8:5a4d:0:b0:535:1cee:dc42 with SMTP id d75a77b69052e-55d769c8d4dmr653988191cf.7.1796136704787;
        Tue, 01 Dec 2026 06:51:44 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e040a5cd4sm17869141cf.10.2026.12.01.06.51.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:51:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Yury Norov <ynorov@nvidia.com>, linux-kernel@vger.kernel.org, 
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
In-Reply-To: <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury>
 <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
Date: Tue, 01 Dec 2026 09:51:34 -0500
Message-Id: <179613669459.412063.2372288091171323325.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: A188E100014
X-Rspam-User:
X-Stat-Signature: sronemdny9m817z34jfujteo3huaygp6
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796136705-828881
X-HE-Meta: U2FsdGVkX18xYCSNymAAxXlyewpE3dS81iq3FWJ8YIpbswvcW5I/eBHfURt0TVvod5LJwLotnkoXvjp+21zjl3CYu6F6n18PEhH6lRg13wFOB5c/Gm1KGizuAnhnCo/cm/CV7OMONr87kwWeNWsWBlmMuxaZNugXDolS/vXjeo3ICOlgm4FJ+/BuYQve0HmTXfMR4MrTcPa7BjF3UUPjpRUfKiCV4KBGC6a9uNWI1Ep+6W0Sf31fFce0rIgPuIPbH0/EhBymhUOdZc7YOvcUIw8l36kkMZS0n1xbZTQiysBEeBRN0cWZ1PsR6WhL98C9n00YbcNiXiAzlfwZuRjrAqfbYXf7lNBjEMHzqWZP3dGpRZmZxhKrPKEdkqxwh4pENXU1zQMpJymnQv+R0ms2ghJPiExHQVhYnI3PubqGwsTaANnPOmxqLaWGZ6W6mvHlOiIdHUO/XscuHipWTzU+rIM/e7ZhLVH1u1SJ0qE9JhCw7vVdcTcUolXQZjQmm4rcsMsIi/ataZrFLSKg3C37gyHIxTvkncOGAUsTsvO00GA/yD10k4BRlO0tPdJioq4JDL0OzsQaSgf3LeP/glv/V9XDWL71+Pc1raphWsMK5AaJXp9IPz9Mo2hEB2vyInpTYeQFQnSqWEZZpx6aHfuBpxOnukATiRQhyXDNz65lGpt8G9weiu7cdPqsNLhC9i2u2vFQjCye0gZczaQ3msaMnYoFS4vhfs9N3Id9MBCMlkXd8e0Gr2Vk2c6ZtG0b3afqNxl4DIOATB7OSacxSAqyD+5ZnFp1RtvVToU8Ys1j734IHjS3APauequ1FXMlfP6MaiRAawQ/XOCrDA09zrGDNdYcAF+YhDRSe7v0HrFyxJOl49DoL5Nu6QOjcWo1TMK44jKq2u365N0ZpkTorApPVgAXxosZmd7nuNSb8Vztf7n8N9YWiZrdpo+esm7/z36RWPytuuaDEbJ9iM9XOso
 ONFWXxHL
 V0sagq0vzO8+etTf33yR1KT6hGt/hskDmcJQpq0yjX2VSnPNWukkfow6u/72SUbtucvt+YNmhYiN4m4LhsJ5p4HCtB34ap3GrtxQ2+R1a1wh1/lmabPRnO3rK1SLsOD1RcJDDUiCK+M59KIByGO5WbH/CcQR7x4lq+m0TknnyrA0vkHKLR+cCAASZFWs3hZMIXLg6Qvs++wgvCyv+V9oUUAy8UTal0mrETKXdt0NbCbFabaFwHIUdzpOpagh5EhPGY+QCUbA2gPj41uxM7MkPZQha04NnNRTu8WF+acp6koNzzTTFgu3SJzVBlexjpF1MAxKK2x3c1K3Ibs4c8BealKs3v5FigoJ2P9e0jBJUCjZK1hjy0z1rWZCaR2o1Z1OlQSki9BnIqRe9AUrYzH0vFoghYASTprovQe0sbzUPiKB4rS4Kc0oTzrGC47tz1V3MS5lnAENzUb4Vg7InQCytQdI0t/OFThsA7+jObMEGW31z6c42q8XMjZhc3/C8RTkER2X84V7kHaYQurx3kbiOPGYt0kMS6/8jMRsfNC0oM1zKdNVPSjZJKWQOtS5wfZrCNAJmTKHi5ClrYC4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-28 20:20 -0800, Andrew Morton wrote:
> On Sat, 28 Nov 2026 22:01:46 -0500 Yury Norov <ynorov@nvidia.com> wrote:
> 
> > I would suggest another experiment. Let's on the system boot print a
> > message like:
> > 
> >     The kernel is configured to support for up to 1024 NUMA nodes, while
> >     the actual number of nodes on this system is 2. This leaves 99.8% of
> >     the allocated resources unused. Please consider reconfiguring.
> > 
> > We can show it, say, at 90% rate or higher, and wait until this will start
> > showing up in the people's boot logs. :)
> 
> I love it - you're a troll after my own heart.
> 
> I guess we could try it as a standalone thing with lots of convincing
> justifications.  Are you able to estimate the cost of these wasted
> resources?
> 
> otoh, I'm sure our downstream have considered all this and have good
> reasons for these configurations so we should find out what those
> reasons are before adding shouty things to dmesg,
>

the cpu bitmask has implications for whether the masks live on or
off the stack, so minimizing it is nice but it seems most everyone
bit that bullet a long time ago.

We (Meta) recently ran into this because we *hadn't* converted to
using 8192 until more recently.  I think everyone just shipped 8192
to avoid "I bought a random box with +1 cpu and linux exploded".

The nodemask is a bit less of an issue because it's already limited
to 1024, but you'll find the use of SCRATCH increasing as more node
work gets done - which is probably an indication of a bad pattern.

That said, I found two issues that sashiko didn't and it wasn't
all that hard to see them.  I suspect there are other silent changes
that this makes which aren't obvious.

-- 
~Gregory


