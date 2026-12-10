Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A307606A684
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 10:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOVprIz4
Received: by kanga.kvack.org (Postfix)
	id 996C06B077C; Thu, 10 Dec 2026 05:19:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 96E1E6B077D; Thu, 10 Dec 2026 05:19:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 85D546B077E; Thu, 10 Dec 2026 05:19:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 596AF6B077C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:19:04 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id EEB57A8256
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:19:03 +0000 (UTC)
X-FDA: 85527675366.13.B4CB64B
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	by imf20.hostedemail.com (Postfix) with ESMTP id 45EFD1C0003
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:19:02 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SOVprIz4;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.49 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796897942;
	b=kU9PBbL1daOWOVI/tO8guxM1yXIqnYXh2gI5fohhfR9s8zwjXlwqC4z3J5g9lnxQQPb9ah
	HexUJFEEXLRCyA8kteZwLskGtye70Mtq0l3O/WR/Sie1YJzKw6HPCbFzyLqgnooTCooRd9
	oMe68qa0UNgJ0JdHIlmkQ6G+CKfuX/o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796897942;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=zbEnt0uMZYxq+AAzdFT0bnZFr4WVtVNn/FlK9HNIQYw=;
	b=swxt8fNKFrjkMnZ8n7eAesOeHp69zoe6wlw6pDt63NlwAYIK7caDEdMN4FaGoJkKXk7Ywf
	tWFwFuqUNmgdhGoLrI9/3fO9RyBLX4edp6RazdfgV/AqWfTXNlhtdW4Mtn33/05+bS73c9
	QC57B7K5iCTu7T9r1vf7JHVmk2Fe90E=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SOVprIz4;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.49 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a2af4c8d00so885696c88.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:19:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897941; x=1797502741; darn=kvack.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zbEnt0uMZYxq+AAzdFT0bnZFr4WVtVNn/FlK9HNIQYw=;
        b=SOVprIz4QTnV3ZrZTiWSu5taQHXXbfwj0/7JbTLzhaoUxxY5erIaM8G1x/f0iDg1/1
         xm9d9vla2pIiFLXQzvVWKXe6Nr99zZ/d/bI4wS6g0Ci5e0D8nprfTvREboXW4T1iKKHW
         ASopKCNwgfzNCM5o+IODEVR51KV0FJxuCATlBQYCQ0A8CjQ5wXXSQHqqOi7rEB4u7r73
         V+D4arxapnVXIBR7BBp+BjFZ6Gz8a6ECowsrXyDDsl4tYoGrCiyg5O6K695m0GZNpCgM
         r0oiwhL26jzs0TfAlDbE3MCkKDXlbnNlVInUmqy+BXhiq1D7RYWIA/fw0cvnKVXbdi56
         0LuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897941; x=1797502741;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zbEnt0uMZYxq+AAzdFT0bnZFr4WVtVNn/FlK9HNIQYw=;
        b=d75WZhr0ngPhdDDtpBEBWInrf1uG7Jh9c4iPgDR87ZrIvh72G6IUl9ibvdOLAz4O6K
         iba/3lBA/x4oPtw+rX85M/DVGKZ6rCQ+qdofJS1qqQ6dLiyG3Fu06UgnOEjSa6DbxL+W
         qiXo5txotvMhlZt3uWmIQiezfkZx8WhICgy5+fwfk73VQ5Bs5BOm9uRMVrCNkEUDurDL
         Nw0HsJXqn4+wvMrVusOS8t5bZjlj67uvKksLIygKeenjy4K6xBfO6fyXscbEugkE88L4
         2yBu9qMInH+ol/o34cjk1dxAYiP6pOXrzYdjSfOzjyW9mqIh9xzPTBUkHXvmec8W7NYu
         ymSg==
X-Forwarded-Encrypted: i=1; AL+hErG1yi/Metl231RPWr8f07XEG6hQsvoDuHOZdWCD0HRXPDNjTPHi+rNkJnGx0yvivIYzrM1bPSOkHg==@kvack.org
X-Gm-Message-State: APuU4Z+yCMbeLy1REfWlVYS3L+lcOTAIPVHjN5YmGJdAGKBlc4yqJIuG
	xQVdqdPGxLUrzGkSnqNkX7+oVpkD7mTl132Z+Ia46AT5XbxjDjbv21b0
X-Gm-Gg: AZFdTZcGWc9X6yC0H7fkphQhWs/oQ7pOA+o4Qibf06uJh1e6xO087gWzSEeGdFWZrOl
	wnltoujKblDWwwIRS5OiZAg/oyHd/d1qPlxYjaPNbF4Q2moF2wDZTVUA21lgyhDARQllMmr2s1r
	gg7z0h0KVvPf/2+3Y27AC5bHu4urRJJp6v0sBC8czbsohswQWzVJXsL8Ak3+PN9xRxnU/cOtGID
	6uj+s1QuJw5+9slhG40gBINTX+bGjVK800wcx2gUrc7hWSfaSYj7wV7Wy2DUZ1m2ISz+3Lr08qq
	g7fgFnGjNPUEBMWUcdIshP01EdnGkhkPZg/mnyXPH2yg6SMGGUNbzm0dRHFlhFA2MZ3SUcu7cr9
	4YUIOms/iT0r8BhMm5Msqqod45DzXef1GDvp44anug1dQTIsHEEUq36ZJpneP7wClm+GCD7tVPe
	oZTdGsdnwkXW2qk7ZN/2Jn5HMIAyKSCgM9ofnAyKbpxFFn7stqK4NcfzMzuQZ7/A/4C4VbZk4ay
	Shs/nl3cg8QrjEUglBeh3CUJX62Z52+O74X2fuSIKkPglwbukqUEsylWSy7Vx6/H1lstPfcZjcl
	vD6Ow4Wf6cEYqsHlXP6ciat+aHE=
X-Received: by 2002:a05:701b:4343:b0:1b5:58d:fd9b with SMTP id a92af1059eb24-1b5fe86585bmr5319950c88.31.1796897940850;
        Thu, 10 Dec 2026 02:19:00 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6ab090sm15107619c88.13.2026.12.10.02.18.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:19:00 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>, Muchun Song <songmuchun@bytedance.com>
Cc: Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Muchun Song <muchun.song@linux.dev>, David Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Chris Down <chris@chrisdown.name>, Alison Schofield <alison.schofield@intel.com>, Michael Ellerman <mpe@ellerman.id.au>
Subject: Re: [PATCH v2 0/7] mm: Generalize HVO vmemmap population
In-Reply-To: <20261209215512.dab363645ef8b957c52b845f@linux-foundation.org>
Date: Thu, 10 Dec 2026 13:47:56 +0530
Message-ID: <5wx1v9aj.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261209215512.dab363645ef8b957c52b845f@linux-foundation.org>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: wuxqsx36ym68oion7pn4k9u1538hsohn
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 45EFD1C0003
X-HE-Tag: 1796897942-641250
X-HE-Meta: U2FsdGVkX199+7D7xh3/Ak6zzJvCkv95S5l7BI0onOVaYJFOxsOsNZ4uL3lrErTsStCZQkY5Xc0seAUe7Ueo80dVIWb2j2nrU1zKdWUSISVEJuljle/6KlZDa+VF7WG/IVG81Y4T3kGbQhbjmDIKpUbTrpd45/uoj0eV0ju/o7WoLPg2TekREfrjVLvRR7fty7RSQdMe6ErpF6Sh/mm+k98p3B32vkTpVqjCYBxwM3tvqmeQ+MVCnEG1PZA1JBJSJ5nQYvFoL4Mwq1aZAxhOOatrcmYVHyY+jblTOdeIJ58PrrrTH4vhQECTa02kjlDHdatrrSM1/ujASN7k2ck2S6umirAWwp3PL3n5Cqm8Dzc5UoBJOW4MI47wYCrOHSiojjA1zDotOcNnzPCmB54aacspShuSBfCvr+5ijjuhazgigHibn9uCQd7BDyES78vGIYmtc4nrLaPykIpCjDzBCVZVjf6EbO+v9NlGIWM30fi1LSUH57aL1gaE4kS5vUzI81/I3xDWYXTYQ9Pd6byVd0bC3MqE1Oj1g8ra4xpQefmRoWzG4MGiW/AsiScOW0Dae72AVuFMuhJRhqCJa1cmGXLPclsyMhocXCw8zh2rIthLFlbEKgpwn19VsiZEqzsKr2QURfaRXmRd9X7s5INDFFexWvD+t8nmfYm2zrW1xTynnPse/gcKLASGCzJ5DkaYJcalvJwL6kQeUzhVwUnwjI9iG+jVuQUDoJH3jzrR7lewUR6Z85oWUoiibXmV6tRnbUBk73SAFu+eNB6rLQ0D7tAJGYOgNNUGrYZlzwsitrcS/3/KAN+Gzp1RDG2rTAcZlSpQaxpnC3qQ+XVcVDp7Td6hIH5G2o2kjw56oUaYeYrOZ7+3daUS1vuAhD3ihJKWn1hCFwFUnTRcRwicIyFOk6e4hnRqMNckM/TXUIt7itrqK6YeuVHDRPAXBlTa3HZxXAI8W5z0o/f4RZMI/pZ
 TQQpB82K
 SiYwYcgKXpUQ0bFkwZXLKAefjV/Fxg41z2hR3xQ0ma6uPtZr0joy4CLbrtFymk3pzP7sC/HoZrzB2wWb1RpGQJ5gcRrk5jvZERzQ108EjRytIblll03DkMQpG5OYk7mM3eoNcSekeIFpbolL1FFuhPR2t+P9lKxXnklNiWkpJJk814VXldLyiZ0+AErGSS9UDuDtpcONKBlOXbcXV0A2wf+xuGeqh/9Vy37bgi5+phHBU9lj0YadSgojuLu07BIa2/faSze+Zal7Zewc3n1nnr3kNWQvDnQUAf0j3bdW8RYUBEC/nsFrLIzidVW7SP109aj7W5GZ3AXyL9puBztFgb4Pa5VflKDNOP3a719qMzYXJsVJQ1XcfPmN7A0LsDW8yZr+AFdJcyTu8oSTX5s0r0OZvrW4QGVTwedpJbCI1cqxw0edfIuEAE3aufXUwvZ4VkNyQ+VKRqGzR/+KgOENZCEhNS5DkudXUp8KsekX75rT0v35Z7AT/qpwIqBAQwj/z3nHRg4RpfQ370T/DSyH0AZjysXuA2wwNwUbyFyXbyTDhzLWAzq0KrSZ7QMsaj/WuCBEo/lSNLoUJsHV0u1QA6FjGt+++7Ng290HGtXRteI+8NVkYWfJr3VH5U6Q12xJc+1YiMB1G2LzvOF6NpH5V0+lceMqB08woUaFuPFs2T+6D/DjOxXbfApJf9nYiYAPV2BNmx7H8YY1NZ9eDVloH9kjImtysoWfKcd8cxapPfSZ7PV0hkNXD+Vq4YGpb2X+HDXv1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Andrew Morton <akpm@linux-foundation.org> writes:

> On Sat,  5 Dec 2026 11:26:20 +0800 Muchun Song <songmuchun@bytedance.com> wrote:
>
>> PowerPC radix currently uses a private HVO vmemmap population path because
>> the generic path lacks several properties it requires. This duplicates the
>> generic sparse-vmemmap page-table walk even though the HVO layout itself
>> does not require architecture-specific handling.
>> 
>> First, PowerPC uses the regular page-table allocators for runtime vmemmap
>> tables, while the generic path uses vmemmap_alloc_block() for intermediate
>> tables, bypassing the normal page-table constructor and destructor
>> lifecycle.
>> 
>> Second, with 64 KiB base pages, multiple sparsemem sections can share one
>> vmemmap PTE. The generic HVO path rejects an existing PTE even when it maps
>> the expected shared tail page.
>> 
>> Third, a PMD-sized vmemmap mapping can also span multiple sections. An
>> HVO-capable section can therefore encounter an ordinary mapping created
>> for a neighboring section. The generic path rejects it instead of reusing
>> it and disabling HVO for the current section.
>> 
>> Fourth, the HVO path maps the vmemmap with PTEs, and PowerPC needs a
>> ptesync once they are set. Its radix__vmemmap_pte_populate() issued one
>> for every PTE, while the generic vmemmap_pte_populate() did not. The
>> generic path now calls flush_cache_vmap() after population, which is a
>> ptesync on PowerPC, so the per-PTE ptesync can be removed.
>> 
>> This series removes these restrictions. Patches 1 and 2 address the first
>> issue, patch 3 the second, patch 4 the third, and patch 5 the fourth.
>
> Tested, thanks.  tl;dr: I tried hard but couldn't break it.
>

Hi Andrew,

Last week I was on a week-long work trip and and have only now caught up
on my review backlog. As you may know - I have worked with Muchun in the
past on reviewing & testing the powerpc MM side of these changes.

Please note that I do intend to go through this series to review and
test it on our internal PowerPC systems.
I hope we still have time for this?

Just a small request - for such large changes affecting powerpc MM,
please feel free to nudge us (/me), in case if I have missed it. Although
IIUC, a series landing in mm-unstable itself is a signal. But feel free
to correct me about how the patches move through various MM trees, if I
am mistaken here.

Thanks a lot for your help!

-ritesh


