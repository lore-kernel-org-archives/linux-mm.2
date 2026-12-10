Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA361606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 22:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKknGoY3
Received: by kanga.kvack.org (Postfix)
	id 8FB9F6B09AE; Thu, 10 Dec 2026 17:43:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8ACD76B09AF; Thu, 10 Dec 2026 17:43:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 79B386B09B0; Thu, 10 Dec 2026 17:43:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 524646B09AE
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:43:37 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id CA50BA8430
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:43:36 +0000 (UTC)
X-FDA: 85529551632.11.A292E30
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	by imf15.hostedemail.com (Postfix) with ESMTP id D0DA2A0019
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:43:34 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GKknGoY3;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796942614;
	b=AlRZ8cRtwImwKS+i/P3nAdmeCV33qCIIDVXoNeOznvfSyf/9cvHJWxYZjcH8HPlK9iQO+H
	xSJcqYEOCY2HGLvcLNemeVgmqv5YfT/tu26Cfev8YhUBBq1zHA/So9cVGEU6wjwThr3bMN
	vK/0JA61TmTSgtmiphOBSatKWSGSwLw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796942614;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hhhAdyWVhlgNCbBYIDnVqbD2wnI7Sb0HIvMXGCmd5EU=;
	b=ttWKxN+Fi7QaLumuTVgBKLxymkY+zpvtUjhYNPTs0+g+aFjPkNGqT1L167Km/SnTEZE+Ox
	qGkqxkiSWevirydpX8YEhxYzA2AjE3N6yir636vrzs/wyR0ru56nf3ESxyM6rBqbnbYWno
	TegrjE1q7G2q5hJe9tttgFmNdls01ks=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GKknGoY3;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so753015e9.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:43:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796942613; cv=none;
        d=google.com; s=arc-20260327;
        b=RmwHg+h1Sz9WILlPJkLXOjgc8efd1p+tOvSdD8uJSw7mCmwdlaAEZxr1rW1pqvDLey
         avYUPVNuTLrQ5gX96Bx+4lkmX5n11DsuG6uDR3STVgw3m4TzpKxxQWZe1m0lwiVCE6rR
         xoqXZqXUQ+gKJcF1SJ3Zj5TYgqCuAFCi2M90smRtdXE3B6agXLiy04+ul/TVWUV3+QpA
         bZIbFLk8pBOCyDb1ke9JbAXVS8GZ1x5Wu7D/g5s1OsP3CosBeqYSavWSPjUuc8h81XQ/
         hN38dlVPkFNQQPdRI7uDHNLrIKPKIF1ICTsznuOoyV/EuRbCJn5tn3Qwz83YJGx5R0is
         GMpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hhhAdyWVhlgNCbBYIDnVqbD2wnI7Sb0HIvMXGCmd5EU=;
        fh=zvNMwKMNuLqAOxIBHFcdLx5hckchZfQJazjWuZglu0M=;
        b=kJi0hQxPLF05IW+S3UsXojWvAxmqeQnF6hHeQ8CHMxbDI74AlV56uJL9rO2DGnVDhh
         K6pdHtunL4HVQi2mAIqT0iUegjxEkhVao9jiZSsJTg7vUd6oPW1GdjxAOPbbj25pUn61
         1rS7J4hhcZ+9r7PKIPAqRiF+ASwWsCu363klEOAEhcS4b5CSgoBZDzSFBd6A6zhIz3cZ
         MNFKADENqjsYd3Ga+HSPUtg4c9zOf2NbUXq5DTDgtd0RUd85a4RVVAwM2E3dp2M10f9p
         QeHV9kGRCwUR+tQKbhRVV/YoFhDTdH4Xzi0iiY28WcgB5Z6j9JKnw87HIDnTqQC3IhVk
         vKDA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796942613; x=1797547413; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hhhAdyWVhlgNCbBYIDnVqbD2wnI7Sb0HIvMXGCmd5EU=;
        b=GKknGoY3aslwtZLvpsC0LyWxsEYch6OcvlusOOYyfX70nuUBuy/r82D4J0KZ6Dwihm
         7rBeciNG4DAvyRDpS4doArrXh/0K4X97oDEaE6YKf4CD2Y615h3LtwkyE36uwNmO6Sih
         4lslgn59GUlioYKqdL8yn/brPEipsHW/dgrIeTVq603WdZUe4xusmxX28E9g48Xu2e9D
         lr0G6vu7r6hLKbmRpk0Ti73/KyAiOcwHMe9ENuBsN2Y/iJYBecF5AOA4NhGQ/mVjYRke
         5rj10762GOTVNi+r+MQY+nNbpvTux5tzh681bsIgVlpZg2m6gJyUFsc0C/4d+6N6qC6n
         8EZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942613; x=1797547413;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hhhAdyWVhlgNCbBYIDnVqbD2wnI7Sb0HIvMXGCmd5EU=;
        b=LShwyuVokVofSbmUPTCEv5cejgEPB6Q4V49KSKAAf3SsogrTPTXsDGvcJrqgb2K+FK
         ZBzpMWDP/xJ1d0y4bKrtio03eZQZXN2olSBHWMrfnIxUCx6LaPVxvaUsK+ucBGStImOT
         z4KTA9fhJX2LCQhrJMqBYXcfyTbgf01uErNQLSsgo1zHyIMujj8fQZMSLw75tIW6gdb/
         O/VaZbAgdleOGQIvS77Y2HSuHADxcOIfxiysLBFWQoGadtXKjYt7uB8CxmED4IQgDZjt
         Mf7QiWjOa08X9p4rFcg6rCCwJRlaf+uaePDmvdRvT1eUQ4MJumKT53OaSJBV4DBCZa4B
         Ozow==
X-Forwarded-Encrypted: i=1; AL+hErGYMnhUsm8jLvk7wm9zMlu+4mnAR3kWh14XWAidjwNLUpNbVVwNp74rgDDZTFvmxDIsWQ8dq1dnhg==@kvack.org
X-Gm-Message-State: APuU4Z9bGLEdfqTW/2FywzIW+eyRaN1EIdHiSCHs6O5PdWb0Por7piis
	goQlAhwA8DZNdQMFsAtl0V+xI7qubYyHaUX9lUIxjQXH/gvPjUxFovMOov9p4itmN0AiX5O+rcV
	DiKtXgJxMhVbrm1L29vLg/WJzOEmY0TQ=
X-Gm-Gg: AZFdTZdY2ONpbNyuulqQbF4JlnRmEcPDUhPXjPDn8LFPlD0QNa+lmCRU087itDcJPFh
	nncnP1QqAFm+gyLEFIrXyYCJr27oy5j1hg6XoBuJG73g6GxATNriZdKkQ6AGp5rYlwMSzc/CbOo
	NELbLL7zaN8VnyaP7ZDiontrbO3YTJazga1QJec6/j27YV9+S5Vj/364Kvn2B4j1ZGbblFL7jf2
	vD7bbhh/rjsGgE928ivi6esmJZO0YLlkgy0JD72wmPN2NAuDi/BZhcoelCsLmjLoHQOQFpY12Bo
	vJcV8FKKW++CQ43DuPBrgcvAGCqlfbJRwiAwE3FQqaE7HnjJiSNtrqPCNSvd3HkMIpqo/wlxsF+
	oi7Bky0lpFHCrgxBhyi/i/wR38sdkGBeqfDrllyxtj3eI5+VVGLUHZ0a27IVEGnidnRJqejFXXI
	FR+/H8s5SfzLsIhZOnSbsPf/zJHzpEQ3S9Zwa7vQ4F9ZIzHv9Vzudx
X-Received: by 2002:a05:600c:1d22:b0:4a2:1960:6fa with SMTP id
 5b1f17b1804b1-4bc28646d44mr9761325e9.4.1796942613143; Thu, 10 Dec 2026
 14:43:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-mthp_orders_below_swapfile_cluster-v1-0-09af9127b2fd@igalia.com>
 <20261209-mthp_orders_below_swapfile_cluster-v1-1-09af9127b2fd@igalia.com>
 <CAGsJ_4xv1aWG9ziafkzq3GonvjCPrydnVJei-L00C7wAL6tuag@mail.gmail.com>
 <axsV3Gb2Hg2V26Gn@quatroqueijos.cascardo.eti.br> <CAGsJ_4wFjvV08oWfDr_7gdjRMafHWCcRHr0R5=4QPOjWmvL22Q@mail.gmail.com>
In-Reply-To: <CAGsJ_4wFjvV08oWfDr_7gdjRMafHWCcRHr0R5=4QPOjWmvL22Q@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Fri, 11 Dec 2026 05:43:20 +0700
X-Gm-Features: Aa3M54oN7l6J4pTEtCAY1qK2a2LASxnGEPJvDmm-q_-pViJ6Z8UBXKQ9P16jAS4
Message-ID: <CAKEwX=Orbb=gfgBS0PTNK+3UFg3ZVYMgDFAOd7Cw8SAobPHSBg@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm: swap: do not try to swapin folios larger than SWAPFILE_CLUSTER
To: Barry Song <baohua@kernel.org>
Cc: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Chuanhua Han <hanchuanhua@oppo.com>, linux-mm@kvack.org, 
	kernel-dev@igalia.com, Usama Arif <usama.arif@linux.dev>, 
	Alexandre Ghiti <alex@ghiti.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: D0DA2A0019
X-Stat-Signature: qp31g44wx77asp6n5hak18meobcq1ect
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796942614-697683
X-HE-Meta: U2FsdGVkX19bkhbKnPqx9+Dybpafdviv/v99cdUGv2VD8UgwEqWaUlsqmaNA8n5qDl2+iMxoZoc/icXsiNcoKNMDgDa2pefI9gW5svjTdJ2vCLv7g/lG2mhoaJG41alUZI5oOjsxmGTw+otTQRLY6Mv4i8B2tofdX1xuQaNifOOESx3jkMHJ4ehRxxz1UXxDTUkiHsZQwscyK8OKlQigCiGDYYsjnMXkecuvWPkFw8KUpjeGA//yEpgKRpWqbY4yrrL+wJMT6r9lNvYPrCQsRY+q2qwe3fSdx2aboYXhcic66FDEDccsnKLOGUvPTBpGaLuNaCwhPr9v+JfGR7cGDH7WBbwHYmry/jEK5R4qCnctudhbmfll5u59G7k6pmyqdlQIWx39ie41AniK/lap8zc+1majCmd9P4f7M1BZ+km9eek3Yg6e9mLviLOGQ6g67k999kKsDNlG/n8nyy+AKRgrHM5jxUYPq3EXoCPnj1+DFBQG6BaLI7fiACPtTHm6u7eYSnkEYWC6Sv3iJfYNgg1GQQ0+yUe+286dFWigJfqHHdgGSIeq5C8ZsotU1doOyxV+WzkXyUb+exNLiDetkvvUJFSSU6rimKYJa+KasqyrjUtGr+jAxVC+53L7+qavlQ5crbBICRqrlIksY6NG09BTSS22uYHyrcC9UJa0jeu/TFaEReFKk7rvVAnoKINg+b7LKQbJ9dWNYTNORVsgzu0pUN2z1Aa5b30s15yN2Ko4fYPN1HJaCkcpdtHytfYanOjVDLIdXHd9MQGnV4KrFLmNGhwYDeNU+ib4Ea5jEvzLEK76635oVFrouAk4EgiEMUy8WDRaGVlG1wEUYerj1c2Grdr+pDhg6z4n/p5jZVowvTigpVnvcppRagidjQaDiVE5gtbrBOqei13DXcpbuqTybTsZhz4V7FMRz5GTOIa4IUlB5+Cw0ZsQgkfuXpnnBFJlHwzzHUN5dD0bc1o
 RxvSYi4S
 wPwahX5s/qdMCqP4K0PnbppXtreo4Gr3Eb3hSnB3vNNOZRH75tS9geARpcrvBDWxvvolc2re4FpVHsJSiw0lXOeHjK/RkSj9sYev0MZiPVJya+YH5b8N9FPU8sTKqMYSBYuxtP2tKt3jlWq9ck89b9GD3TFSfCjcyONJTSjcBLzqh/TFsnQE3jTGoEo4UyltFJaSdLGRD3GtbKCKCvqisv/+ghaUb6Qp+rQCkYAhoKb535XoHq5Hq++w+Z82Pk3NALu0QciiaczitrFAPUgA4Wfa0TW9JFXuv/9lRzZ8WsLltyA2E4kdRLT4BpAFMiv/WkD5utHePo2/2fMHxX+3gop3dC9XyITh9Rphw0NIx/54riemf0j2iLHQfzwDVUtUF6mNBwy9nr0ZodyJ5Fit0pyIQaF6s/APXWw2ma4jcYmlPciAGjg5L1hqmXi62cO6UZuzDfwvMk+b5F97trgYrlPfn1NFHO3vgaPFo02AO2r1UV6Jg6g/Qt1A8pjN0ojRstH3W5CNPSGhdwxhJ5VLqkbM/RIit1ZAX0X0YUhzQdcUzVcEes3400AkOiNxG5Xbd/gMw3dWnmD7KcTvnWBczRP0TIcHMby5QbLH802SVjP0H3vaJTneN3b1FG1V7EvIMrgnhy9LPo7eor3VUwHWs5q7+mAYU74GYRS5xE60od7oWVfXIlfPg3e1qi+5WGaufL4Cc7ha0/f4oz5yvDLdw0ysUfI4BVi7zGiD4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 5:18=E2=80=AFAM Barry Song <baohua@kernel.org> wrot=
e:

+Usama and Alex, who are playing with THP x swap.

>
>
> OK, thanks for the clarification.
>
> Yep, there's certainly a chance of swapping in a large folio,
> but I suspect such attempts would rarely succeed, as this relies
> on a contiguous set of pages happening to be swapped out in
> sequence and getting contiguous swap slots. Meanwhile, we would
> still pay the CPU overhead of trying.

Yeah I'm sure on a microbenchmark like usemem that's likely to happen,
but this sounds unlikely on production workloads :)

>
> So let's just go with the change below as a hotfix.
>
> diff --git a/mm/memory.c b/mm/memory.c
> index 124b816b066c..312d488d8214 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -4903,6 +4903,9 @@ static unsigned long
> thp_swapin_suitable_orders(struct swap_info_struct *si,
>         pte_t *pte;
>         int order;
>
> +       if (!IS_ENABLED(CONFIG_THP_SWAP))
> +               return 0;
> +

+1

