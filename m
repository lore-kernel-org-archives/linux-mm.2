Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56573606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 10:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IK8Wz3Tw
Received: by kanga.kvack.org (Postfix)
	id 776AE6B05B2; Sat, 12 Dec 2026 05:36:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 74E566B05B3; Sat, 12 Dec 2026 05:36:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 63D7F6B05B4; Sat, 12 Dec 2026 05:36:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 362976B05B2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 05:36:25 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 802191604F1
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 10:36:23 +0000 (UTC)
X-FDA: 85534976646.13.F851EF7
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	by imf25.hostedemail.com (Postfix) with ESMTP id 95F00A000B
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 10:36:21 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IK8Wz3Tw;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797071781;
	b=jwLAzsBfkhGLR9zWmGzYw8hwt7GAIgZqhJIKT7unBGRNex4VlI0Ht9lViHGtpwz7dbLh9V
	1xJ+SrDK1R7P81uneL5Kb0PawOuSFLoqfujg1Z23zQG4x9WdU+zcB2a7+Kp5/zxpAyOXXn
	WPEq6RwNBQ1rEizu0JeqGT+rjCZNqRM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797071781;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p6ZfXJ2CZjSZIabpyjCcHleRqm7GD7EXdSpllMQNDRo=;
	b=qp4mnXjtY5q+6mYw9RGQlhPZEJTJnyt+kj3LiEFCRWJrQupPUC7f1xIVIbJuPhb1IKmNu7
	eDZFdn9UGS04MPUNxxYpiyET+54AkQD09KmYcJJ5Ew7Bqr+NY/DSBvYcEQW+6Q7mxTzRxO
	Ut0oEhtGjtQmVOwrDCLSqTFD/TO24es=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IK8Wz3Tw;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2e1bbb7dso11393815e9.0
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 02:36:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797071780; x=1797676580; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p6ZfXJ2CZjSZIabpyjCcHleRqm7GD7EXdSpllMQNDRo=;
        b=IK8Wz3Tw+CeXdUJG4ulpj/kAu0GJMAaGXaMxK47HlDOPv6Z+bbtIPpRlYO/Jgat6LE
         NiJrp4v/C5lR/bsDfMzDi2O9tcYbZtOV9E8BItqhv4oAzcq20VY10hQv9Rzi4N7trOXP
         ryagOwTPLRUZ0WupWa4bWlX+vV11An3eJzNHM2p5TBm3mdcDxPM5rT4dGSwaoZimICyY
         +/1xnzH8uB7yWDSTUlhMrd2wPVVRBCHkY4I618qhDir7Q+a2WAxsgCnHd+UqqKY/MmIb
         9x3Sl9g8tEdEdCmj7GaXzIDwypWy/cQTSTG1/B0coOPSXnonMcpPAk8mWY5DuUTyskBH
         +8CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071780; x=1797676580;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p6ZfXJ2CZjSZIabpyjCcHleRqm7GD7EXdSpllMQNDRo=;
        b=O6Zy7dCX5bqBH1Uul0sjbgvQwwY6ZjRy2QIqQi+XmgVkgPHEgSvZB4weQ3boe8PpqE
         IbEheJk2EWlZ5cIoEIYuFsle0M2QtHHhSYK12ZWTGZ/vZZ/Cu1QM4AblZB+rxrhI7NWP
         DfTpgxkbu/DmPbT8d2Ro3dEqPiTvqiwPqlzHnLAHeBETJbHF8pbPVoe1IHZTx2BMf3OZ
         nlbHK032fZqgVSUYD+DDkYs8t0UZxfx8bXs46D060KgTygjc+qtWaxglx/QktDRVbtt/
         9LOnQxx867M17G7CbB1S4ueoTkcQANFe89frEVmr43s5ZU6urMJcVccpqIbRweb5SasA
         aJwg==
X-Forwarded-Encrypted: i=1; AL+hErHHWPo18gcEWb80GiC7k4tqZzvy0H2Hx1eZf20MpZdNYrUmprNmv7GPluOc6wi2nzJczuqXI3JhPg==@kvack.org
X-Gm-Message-State: APuU4Z9psKbLMlajJWYltqZJXDcP1unJ55BvVRjrYw8v6iYdbJftElwV
	pY3n5LLS2i+MoKFmkJK4OORxhHxzrEN4Qxo4IVhnXdx03Ul6SSCn4GHV
X-Gm-Gg: AZFdTZdzEjjFqIkUCjIhoT3An4RyOYLxd08iFL0N1uXFGVr8ltvooVlzla+fb+gVwup
	MonHC2J8MfafFRYCVuYfM1dWJmpAmgCYkhHJbA7kOS/H3DjlXaVNF9HYRzhH21SPwmwoJFYgO0a
	oJOHZl+Ns2tC4oCCloG43hQRSBs26nZnBeiMS5wnzRjwkTD56pivm00RudoB5J9V+vsDRA5lyD2
	MmGqC3jJp6MEz7I4ygni4Ul5VJ6fsxBbrSiZcpXzGNtsYSoIDtArY+CeJ8cKd++Fn4vrO8JMAli
	mZ10MXvamzdPExfsCoivVys/U/JN+lqmlKvx28hZnD3/+Bxzv7ZOVefcXGDAXIcN/oZhJck52Hi
	zg1+s5hHA0PuJP9CLPLN2275k6/KnAUzxJWeVe7C6lOy33a6JifKAX7jogbVWx0k2znF0h7xBss
	3L/CEaF1FvJqxcFZfUfYsTACajL+gj+mPljPa+3+4HHJsuYYVzdBnG0jdzVaLYT0DQNm8SgQJ0R
	ttrUrQrGveR20caP5ZCCFMVhOmIfOUoIEqxCFsLuUopU6tB5FgMJ0YBYTLWLqxS6KqRD4tZ3xU9
	HYLt4MXtmzR7zzUd50m1fxcTqs53pIMoAFY3Q8XJIKIBhKhBugRDMg30
X-Received: by 2002:a05:600d:82d0:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bc368183bdmr16635705e9.2.1797071779943;
        Sat, 12 Dec 2026 02:36:19 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d8dacsm103656515e9.15.2026.12.12.02.36.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:36:19 -0800 (PST)
Message-ID: <3ba26894-7603-4dc8-accc-9bf416edc8aa@gmail.com>
Date: Sat, 12 Dec 2026 11:36:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/hugetlb: exclude pending charges from the subpool
 minimum
To: Aveline Noir <jm5905938@gmail.com>, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Usama Arif <usama.arif@linux.dev>,
 Karl Mehltretter <kmehltretter@gmail.com>,
 Ackerley Tng <ackerleytng@google.com>, Zhao Li <enderaoelyther@gmail.com>,
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, linux-mm@kvack.org
References: <20261212-hugetlb-subpool-pending-v2-1-1be9842c3842@gmail.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261212-hugetlb-subpool-pending-v2-1-1be9842c3842@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: fn9zpyrrnuwt1wxkf968kgwxh8w3o9bs
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 95F00A000B
X-HE-Tag: 1797071781-5434
X-HE-Meta: U2FsdGVkX19QoSqmBbdYQIcd7K1nZJweB03CDXeUHvhHGgyyzZeCQvphOGPO4AjkLpEsNCmgHu0DtAXo0Wb+B4Z+bAquWFKAtTxZA8tCer+4qZqitpJxxRts0fM9S9P4dwuFagbma/sIF0WspvKqkuJNREbDJlwZdNhRoo7zXxavxIjsh4yz40XQ31Z2V/FoMlM6JRpx+UcUwms+BvGXm0pfNcZCoiV1C2a093rg9zRTuL2CpdCZJ2ez9F3AEBbMDiflHupiKvh6j5l3xb1cpct0SraYJRtezsr9F4gSS0XVj6fSITvT+khyUCXtBo6RW9oAPTHBQm+AtOmFikVLwQz4PhBhZO0iixmGGDSRZLIXkGaf/OfNQIkTgGuFNVSJx128aL5Y0Ekkd9br5UtPC6SMpaPd0FxG6HGeoBhUL5iEWtdGhltLwZBUBEmEtWHqJw5oMLQD1bMcvoCT5Hp9HwgdYd+MCaqIQSyTS54nH2FOK7shcrEK0d8OtZxRI6FnmwRusFgW6Mc/Yn5HR+6Z1UV4bLP6WvL0N3HX2SxeDsSCsN/pcU/oGBCsZpi2DNXeq2sRKbLML7QVXF2uVSZsg+/MTjAjy2Gw3gSjyqX4alOQ4759KSWynvkaBcY6Q0vaE0EBIl+8tGOCcxvoCBfqcbSWO2Wmdvsa7ygVNboIDFZJof/cpOC6dokSQCzHg02IL4yZBms4dTF0eifsV2B6cpGGJG1jgWloSQy5lHpRdaIVErlB26H4PfdIBvxJNDHs6tOvZDWv3Cq2x70ABMSScF5qf4epJUUoTKFgJIalj1al8b4HaKZ+1+uuZeKCseQ1jLQpS2uxg50M6Qh0nMvtzTWBPloVE+vijURezAri/DSGBmi8QxTkINqFpWi4f69t+EiWkU8K0MtgkTS+H7pQUM8uWASfn6DF6UG/dGI6eg+Nk3uI3P0rMSeRUwdKPsnj82l0R8T3cNZn9Cb2xlL
 BCKq39lB
 WQNY/kWp9+IlOlTZCmLKyVBHILWWFa03HLArVPGawL8bA0oA1nOD/Y1UqhfGEupSO6Tzg6PGwoPM9LGUu3MK24T9UGfzSLGUtDVfZzjeU3oNYtC0uVxh96bs7LTH2MLCV0gfsHZHHNcDQA17+0l235ovYPsdpyoujRsXE8ZwBWpuytTorzPmebBY+EdHCaosydFILVjO/pAG8/YbDa4Sm5rEtIVKs7afbjDzpaEjljv4zf3a01JhnBpSrhxqP0GLeu7mQyEaOllVTjBWoThmJ0FixBzUApj8YfulRfpUI7loLRHft/l+gqAfyaSt/9QufKI5ds3T8DcggX1mIsCJzPJZJbwTj6xmb94Sy+iLD2OHioAixi1xuMDxFiyM+N6H8BCTPg17eL/APOpomoVln9P/2ioDfaiAXR7bbABSWIjfQm1TiZkAVBdbtZXBEDQU7dTCbxecnNarfMPm+gB9uh3Yxg/FII5ta4lqfupzHse0AYKZ0AETxHUOLJBivtrCGUMEXY2RCJZvgxDd2i9qgeakQBLQzl9dIOnbnO5mfLFi2gPAZaXcvF1yjIKtTjcNFUkWpWV4XSEsLRvk91Th98k98fgTkU8FRmUHkXSpvsFaQGJ6x32nZKrGSFEOL7WT14bke/+qLwW6zn7ZLQCrMM5hdxk9XQGeTjvsgJbD286aSj383QnCgOu7iLagAsVS8VQQZ2K7FGiR+rRfHXh2oCCOjJsOsmmghYU3adKD+eiPhxd4PvyVgy3xdH0Id/iJ7Afi/yYUyG3ystYIO+WS2fYhNnA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 10:25 AM, Aveline Noir wrote:
> On a hugetlbfs mount with size= and a positive min_size=, a reservation
> that fails global accounting while another task releases pages on the
> same mount can leave the subpool short of its minimum reservations. On
> unmount the subpool then drops all min_hpages global reservations, more
> than it still holds, so HugePages_Rsvd underflows or another mapping
> silently loses its reservation.
> 
> This happens because hugepage_subpool_get_pages() counts the request
> against the size limit before the caller obtains global backing. A
> concurrent put that counts this unbacked charge toward the minimum can
> release a global reservation that the mount still needs if the request
> fails, and reacquiring that reservation during rollback can itself fail.
> 
> Keep the portion still waiting for global backing in pending_hpages when
> both max_hpages and a positive min_hpages are set, as Karl suggested [1].
> It still counts against the size limit and is visible to statfs, while a
> put uses only used_hpages to refill the minimum. A request that overlaps
> such a release now fails with -ENOMEM if the global pool has no free
> page, as if it had run before the release.
> 
> Once backing is available, hugepage_subpool_commit_pages() moves the
> charge from pending_hpages to used_hpages and returns any refill above
> the minimum for the caller to drop globally. In hugetlb_reserve_pages(),
> commit before publishing reserve map entries and clear gbl_reserve so a
> later region_add_limited() failure returns fully backed pages through
> the normal put path. If hugetlb_fix_reserve_counts() cannot get a global
> reservation, it uses one of the refilled reservations instead.
> 
> Fixes: 1d3f9bb4c8af ("mm/hugetlb: restore failed global reservations to subpool")
> Link: https://lore.kernel.org/20260927170103.2381-1-kmehltretter@gmail.com [1]
> Suggested-by: Karl Mehltretter <kmehltretter@gmail.com>
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

