Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B633606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 08:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FV/OAO+l
Received: by kanga.kvack.org (Postfix)
	id B31196B05B2; Wed,  9 Dec 2026 03:43:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE10C6B05B3; Wed,  9 Dec 2026 03:43:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D1186B05B4; Wed,  9 Dec 2026 03:43:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3838E6B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:43:40 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8BB33A0336
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:43:34 +0000 (UTC)
X-FDA: 85523805948.27.8BC5179
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	by imf09.hostedemail.com (Postfix) with ESMTP id 9415A140006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:43:32 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="FV/OAO+l";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796805812;
	b=3gD0/h3NpjAm6BJzl+AJFV3T0zx/VZe2HP74+LMlLLab2zvtivfh6veAwAO//6Zjaw2gkK
	drhPBNNabInfSj/4yFRv3Rjta7NEvJi7VqggoxDrVRz8zcXX2b/pC8JM0ETwZw9hgbqMVx
	PVNjrYqGGOxU9pAXaJ24IBxD+t49noc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796805812;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1cSYwYDRZ4nNdLdnucoy55bw6LzojpX9agNyT8QX39o=;
	b=UVIgG+pfT0N8ZHSrpjsgiEkyZI9k+RtCgbsCJD9IWnajKMgoQhWvSWgpDFjl0mQPtedM6h
	F527BzUZMEAIWsZ9sEFmWxphMvddsfKBxyLj9lmS/9jdRqi+E/KnBZ/LKmOtIpkxfoUPyi
	KyQmoYulrzt8HaDT2qwO+crolDdQESA=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="FV/OAO+l";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so5259045e9.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 00:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805811; x=1797410611; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1cSYwYDRZ4nNdLdnucoy55bw6LzojpX9agNyT8QX39o=;
        b=FV/OAO+lV2AzEAmzdQHi+efw4r8EsfZMIDqxTtyer9+ktZBF5QcYgcbGMRP6h19U0v
         ZqeWp4n9Py1+49NclLSr4h6fGa0fG32tfY4PkCO/x/Pknv+uYEeoal15tToB9DgKSmMH
         sA1dYDx2VG/WuqYdZEHcPn51s73o4XmmRUY7OV2LXc1Ebzjj86L/mI/oriZnQMZqLclC
         MTpoOGpaTt1JQ91PgIqHpEyW69Ep1jM0OdGvUlpf/U2qhlGNLBUvEiZWFHJnLg1VDiX3
         kkrIwdxcEwlJZuzrxB0f+LZWnbg6bop4VNnLI5QS5RANS/C4McnHsCIP+NEOQA2jMP5J
         v8yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805811; x=1797410611;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1cSYwYDRZ4nNdLdnucoy55bw6LzojpX9agNyT8QX39o=;
        b=GVsfrRAAeA4Vg4kgTKU0NUsq+3T+GOvpteeRy+VMfKAeGzOdUX1gspcinFpxhTNFH9
         dtNiXTMsWzuAk137zGM0IHkkqLSoY45sQFzs8xLB/J7NJqj7+FyPNY369GITql06LlE8
         hRlYwIAK4gwhFhTTq3iMNeBrQvjHSkKAE0+dSCugGl0xEDYqG1n2B3HRepsWjuaeTCpW
         G+iFNoZSrZgTweXgd9YkefYhVyX/zdM0ysSoFxcI8VIxgYQpkWGJ8nONJFf01ZWqx6sd
         ctPadFJN5Pxzp1I/Prl0tvBkiHcRm8uJu7dhmXhvP8UVYnrVSEyVxWis3F+HZTDXZP/M
         aUew==
X-Forwarded-Encrypted: i=1; AL+hErFNjCgciFKtW2ZJXtiCitMUJN0ZJ2yfR+StRD00VbtJA/W2WwK6K+c9JKlbxYAtdY56G3NpvDzbdg==@kvack.org
X-Gm-Message-State: APuU4Z+vt2Fr+EBOgSjQRqHb84cfMX8/YkoaIKsZnyVplqM4Hmt98idZ
	RdpAVfWEkxwVUnQY3sn6tJ8L8KSxqU2AjKmpRemKbk4+BMH9r2BEnObg
X-Gm-Gg: AZFdTZdpEap+QCp9IFBCNeWa+ZeHlzpFXiSOOCb1yLqR+UwUdv4NEPeUuJ+ZnLtb2qU
	sQCaBQqvkZlzinAlRSf46g3qYfTUn/+cnGyv6PImwRBc9k1S0FzdtWHB6YcWtcH7Xx/R2eK8JVS
	KucRT9xcAic11KTHD0QSYre/sK9BVHuqAR5xmtG79dbHTuKVglDmkKPc03aRVGCMG7Y98Ca/vOZ
	Y5qIRcGFCOSn9Ypv7i09U1lTXNi9dDQN39b1rNx9maAWTRhsKMM3kZC40Zx53x2Bm0MhM33j4vk
	OY2VppyqPRz3M3peokXY7F5VKQYoajeFvr1MlQUdRJn+0q/E6DbTT6NL2S8S1KSddfUisO4i9qa
	MiaeJj+7B0ZbjJdrB4FXPf56UsqKxJkDT+HbTXJLLGmzDd4UDHfxD3txn3ceaXEOJMBKF+7Qvn5
	IVBe1k/cuZQWARphBW51u4qqLD18a1PLSzFru7IJR3q2x4K6PyRlsmyvmH2xsI5WB9bK9dih08X
	2kitrj+P/DRb+JYeM/jKcJIx+NR6WFDTExUIM9VwUtUrFRDNxmWHUB1bavC5B72qRJaiE+R2ElL
	UwfjsQ2lFEsltD69ZCj9FW0ljRf13z7xJwu0VRpQG6JGQNvNvmPVWaE=
X-Received: by 2002:a05:600c:8b10:b0:4bb:e7b4:31f0 with SMTP id 5b1f17b1804b1-4bc0ec702d6mr41917345e9.0.1796805810830;
        Wed, 09 Dec 2026 00:43:30 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11c83dacsm16417365e9.2.2026.12.09.00.43.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:43:30 -0800 (PST)
Message-ID: <342cfad1-c573-4af9-ac9c-79c8238d845a@gmail.com>
Date: Wed, 9 Dec 2026 09:43:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] mm: shmem: poison the full folio range on swapin
 error
To: Baolin Wang <baolin.wang@linux.alibaba.com>, akpm@linux-foundation.org,
 david@kernel.org, hughd@google.com
Cc: chrisl@kernel.org, kasong@tencent.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
 <79f1f08b14883e5645f76c07cacacdc1eb0355db.1796799525.git.baolin.wang@linux.alibaba.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <79f1f08b14883e5645f76c07cacacdc1eb0355db.1796799525.git.baolin.wang@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9415A140006
X-Stat-Signature: bsyhtrtfb53gwr4kuadmfeh4azq4jdyi
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796805812-935937
X-HE-Meta: U2FsdGVkX19nNocF3E7EagvRZty6IjsRKwxLleTpsjCxt+0EPXC7rDBVRYFPq0O7qYvNvX6cQQNbYQmb7D5N8DUq4hq7sOSn4nRzpqLV7fi4i5Y8JYxAWijJZrg7wXMiQvUhUiTfa+5fwqImed/1FcpMkkUA0F5iEU4LPF8w5DijtwE/iX4OY6TpTAWhm2pMhhPnOlZkIgjKE/1vLyOmPWYzJst/5cukSOxDtXnT3NlASzAnPb7+fudGRunq/aBvfMWVr9efVvNS4KpeBdi3Jtuz+e0RvWNTQBu6H4GXg/CLxZN4sAEVYu+Il2c1mBOR2LStYrsjXjgbuhgdaTCDgQL9CjuPp3CJTcj9bpaHgTzg5rZABVAoo//c/Dy4IaKWHUfKnbqNeK9vjUhrcE79i+umra2EqPS8cCVeFNbFScnSwTzW1B1spYNYjWmn1EJ3kC3N7FDL40ZusstPdR88bedWEm8hs9pp3u0jp8tTxjW/g0PgKr4KBU/PCgVsAhymi25mm6ESPSLx/hMCon+eAK9wQqJFuFmBk+IgKP+u1jgtxVKlGHtCZS50Qpw8p1f+e5zsRGTQFhaeke/RHXGFI5rUWlI5kTgVZ1KjM0NblD+zUepqNZvxBTX6BlU4c1z3nUK1XtvzNGKhf3mv2cjfcctERffx00EmO46Vw/0A6ojNhTIXJrp4HKL+MbnRxVQ52IXBqGWsG9Y25sqxRlMa4TW8Mk6WjepoAFnsBo/FUpzR1w+WsPbsj+rpW2z9iQ5VBiDos2tTt/k24J9/NR/uNaw1PgccTBca6WYIQIV1P2AIRFgEDUT6EPNlRC9ZmT44yjNXhObNd/9B1i3avN/5ud7IXcc1VLsSrJEK/xvWC5RoNLilk+CQybErYX01K3VV/9QZmzpjgAl4kUEO1zBzBtUtMfvV3joqluuTkTrvdALv+0tHgj93IKbnNQ0SqNUJ/hKFzYs62+enSI/DVzc
 /Uy1iofx
 +6Ej8iMDrlp/iUd0nG6pw9DSjPveHj26brW8xmZ1jxObUf+MU/sesCiCmF9b2l3RtvADdar9Uiy6nO+m8RCch7k2sJx/XHQkV2pq7ffphlqR4iScXsC/QF6Zp/rMrrzuCUO+uyXHlpFHNX/AXGl+o/3fL4YwStxFTiaGb0VPHujiuuoOUiScn6DRxSDTUcLcWUDHKd/48kuhYuNn0+BDkycz2PpWaYr2n4I8ErCr3PQbweUP3pEu1uLYFsfV4HRXnS5C8Ih9sZBDC7eq/+fC6bpGSX8LjR6UOi5L5wv5UGgxXV5boTqvba+JlYyeOk3bZ+rcClreFWBHHrPz41o7HrtWoaeOiYcobOvfruOC0n42TxYa7okhDUkcbOyb6COBqbUIVDEP3a36vUwMl9wJF4NxcLU7qHSYekcUWpkNLQOIXsDEVDXhDwqZgKQUPpMmmGxA0LCCXFqMu0JqDWAPO/hI4ZOVvx+uUau1/Y1olwjn9GfxCbhv4TYXsOZTdb7UiyUJnhmwqJ6FkVhnzjSLkzl0eaBpuk+65OfBixmIfQJa51YJrNZknOGrWTeo9dUytMCbsmIyI0gui4v3Mv31cLV+VfVRHJi3Drg1VRae54zE+VKVlkC4ADhf1HVTbgd8562VYoZVvLs0lXhQ81SRYdv5VVCHpbVb7dsqjQe/FyaTpzdmtQVBq3jCG4bXnml7XSkPXnFUwuxEHCxJg56VLyGPlnSgOp7DhgpKxb3fiZdBwyouSAL36Gq/9sAndj6UNRH++OUmsiNVsRQs89prVtlMhUybFaLNCeMfy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 8:10 AM, Baolin Wang wrote:
> shmem_set_folio_swapin_error() can poison a large swap entry, but drops
> swap references and accounting for the entire cached folio. If the large
> swap entry has been split, the remaining entries refer to freed swap slots.
> 
> A possible race is, initially, S is an order-2 large swap entry and the
> swap cache is empty. On synchronous swap devices, three swapins of the
> same index can race:
> 
>   CPU0 (stale order)      CPU1 (allocation)      CPU2 (split)
>   read order=2; pause
>                          locked order-0 folio
>                                                 find order-0 folio
>                                                 split S -> S..S+3
>                                                 wait on order-0 folio lock
>                          memcg charge fails
>                          delete/unlock order-0 folio
>   resume with order=2
>   allocate order-2 folio
>   swap read fails
>   head S still matches
>   poison only S
>   drop refs for S..S+3
> 
> The large swap entry retains [poison, S+1, S+2, S+3]. Later accesses can
> use stale swap references, and freeing them can decrement info->swapped
> again.
> 
> To fix this issue, validate and poison the full folio range under the
> xarray lock before releasing its swap references and updating accounting,
> as shmem_add_to_page_cache() does.
> 
> Additionally, propagate the -EEXIST caused by a concurrent large swap
> entry split and hole punch from shmem_set_folio_swapin_error() to evict
> the mismatched folio and retry, so that a !uptodate large folio does not
> remain stuck in the swap cache, causing later accesses to the remaining
> pages to keep failing with -EIO and swapoff to spin forever in shmem_unuse_inode().
> 
> This issue is hard to hit in practice, so it's not urgent.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-d56c15f0-6bb7-4cb0-8a5c-716115caab8d
> Fixes: 5c241ed8d031 ("mm/shmem, swap: improve cached mTHP handling and fix potential hang")
> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

