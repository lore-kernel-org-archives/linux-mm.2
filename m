Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 38451606A325
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 22:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eNnTCI4t
Received: by kanga.kvack.org (Postfix)
	id 2A4476B05B5; Mon, 30 Nov 2026 17:28:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 27BFA6B05B6; Mon, 30 Nov 2026 17:28:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 190C06B05B7; Mon, 30 Nov 2026 17:28:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E4D306B05B5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:28:17 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 27AE8A0CC8
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:28:17 +0000 (UTC)
X-FDA: 85493225034.01.9C8F2BB
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	by imf07.hostedemail.com (Postfix) with ESMTP id 3257F4000B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:28:15 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eNnTCI4t;
	spf=pass (imf07.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796077695;
	b=t80mm+m9NbwFnb4yQfPiur8mitzA2uyMgs6MMPSbfMh8uvzO7VSOap94LHZXNXh1vzYxke
	/QXfm1aMbizfIzlCSFDEZmg3nEFbgoR3doGQK5FBkUgVed6ZxSviO4696cYmPmcymifL3o
	gzpYcwxT2kTpvXImEG4youljsNLHppg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796077695;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vVgjE26QiV+2+o3nGpXvuSm7yL6PwXN0RptrpOzMaIY=;
	b=TS14MFGM0t5qfZJTyr/pwrMcJSeCF2ILBjs4FJHZjif8IDtq3sGFAqV3syoHZdkyv0fiKZ
	kbbgq8+s2Cwgzz4+vN+X31jM9M4pA+qUhc02W3qphrKAn14SbuIPlzYGAwhPLb2bx74AyD
	dgM5kq0VrNHYyeRhxOtxE/kUNIOVuas=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eNnTCI4t;
	spf=pass (imf07.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso58604075e9.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796077694; x=1796682494; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vVgjE26QiV+2+o3nGpXvuSm7yL6PwXN0RptrpOzMaIY=;
        b=eNnTCI4tQf/qxh8fFQ18F/Lxwc2kZ3tqm+FfeWRkrTk/4RtJqJDCgOfvnw40OY/QZH
         zsYdCfYX7kK5Uq4LzoAIzqokszWcXmAmbYsrUow9WifOUe+aAkJeLmnoytvM3fjYnSQ7
         vr5T2tov+3hRIqAsR/wh+fZWHYNM1sBFXpZ96BsuagJz+Xib5olLS334F7Qri6k4wei9
         lM81NrJMXwCPwUEta1ht0PPZvzH6smGjfn/K9dBmEMT71SMKo1DXvMh32wWcR8lh+Ib7
         0LB1xc/cVoPHldKGB7tquoeYjOeFVC5EjcXxq0xcWj9ZH8ESwFFf07GeYZOE8z6tmfbA
         ZX1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077694; x=1796682494;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVgjE26QiV+2+o3nGpXvuSm7yL6PwXN0RptrpOzMaIY=;
        b=zcGwX2Pls0OGDF52nh2SwdxzjEfphi87lhsVsu4/uNRDr5VKCVcHuTZrLmmIZAcU/7
         5Z60MFG6OoZS5twhgtkDbMxVF1G4T54X73T2olze5RACd2kfLFuxb0yVuwc0IbpXVxAP
         uS4HztHg11PL0Rv4AiGt+xq3J7S6DMS69YPeuVQ1swDhz2D4btaPuIBVCik+NWr72edQ
         cIHL4MKBzooaliQREQDmmRASQ03qXV+5tmY7t1QvibVrMyE0/akxNTXzmTXLqRViXorf
         31SRVVcWn18r7sj+AYZOdnIpeSQw4/+B444kfKeab9nHs5pKmTDLQq6bBgbti7486Stp
         4b4Q==
X-Forwarded-Encrypted: i=1; AL+hErETm7V5XPBSsLHHyEqiXUlO4C9dRj/uTzPtZAlXswqBj0swReyO/9CyIWDU7qUStbs6GoH99Rmz7Q==@kvack.org
X-Gm-Message-State: APuU4Z9WpAl01+rAK6mTTkKMZwYrTXlpEBgQF8uRuaiJ19CJOS89ftG0
	xZu+nsFBtlwkuonxdvZzOqIqNA63/uXi7uAqphtBzjHgxAAL1YAVsp3Y
X-Gm-Gg: AZFdTZd4XrO650Sy24YJjLL2N2zZWUjkKGzZiCOubUtTFTFaQJFElpVmFfx6k+rLI7Y
	capyNExNshYdtj+HPAO7RoUOXOxnico8hrEazjiiX6ordcXUSGSyahsk8VQPybusPkl9Pw0F+4H
	aePqJnO795zhFN2dO549WvWFNLYN/zf/3umpyJKGgLLDBjegP+CbxhZsV0UCkqd1ck2EEk+JZ50
	vMvuvm5kvqimkN/Vwda6HLO+d0HLWMr5jamNHNvN0PUaeEe+lHJgBTTPWOgTUelLwGsFBYZZoJc
	WEcLy/+/RgxRyxS6EVb6MHzpM4WjtKT/PnXfkgSAOPrKpP0Y079k0BRiQuIRORhM25gtXrklBEJ
	Pvfo6NuN2taRw1tw4/xbAN0NdD4bUKWOvezEnyDx55n3/G/N1bwsQuDPL15pMA5po42JdmMcyKJ
	FYPkhS9JDxRhho7OVO09IEiQZy361/Z5jTUMG8QkVEQW1elnkphr2PrXYp6saAFlPfRQMyDifIB
	VJABi68c0syFiWVsZjjqvFsZIyCev4+NjCPqkA60EfwkD2m6qHVk6kkCK8WbG27UlobHSkfK0q9
	UrHv8J6qZQxgLdWVTxDUZI5D6JbJQWRC7zVxEKz6TYl9pwNigBSLa14W
X-Received: by 2002:a05:600c:1548:b0:4a3:5aea:21e5 with SMTP id 5b1f17b1804b1-4bb887fe7e0mr716324075e9.9.1796077693532;
        Mon, 30 Nov 2026 14:28:13 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm883884635e9.1.2026.11.30.14.28.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:28:13 -0800 (PST)
Message-ID: <a54fc3e8-1a6d-42cc-b7dd-9b31f71079a7@gmail.com>
Date: Mon, 30 Nov 2026 23:28:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] mm: don't allocate page tables with the folio
 locked
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Zach O'Keefe
 <zokeefe@google.com>, Hugh Dickins <hughd@google.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Dev Jain <dev.jain@arm.com>
Cc: "Liam R. Howlett" <liam@infradead.org>, Nico Pache
 <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, Matthew Wilcox <willy@infradead.org>,
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>,
 Rik van Riel <riel@surriel.com>, Song Liu <songliubraving@fb.com>,
 linux-fsdevel@vger.kernel.org
References: <20261127091344.113688-1-azpijr@gmail.com>
 <c45c8b8c-0ccc-4e0e-898f-039f84fe1e56@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <c45c8b8c-0ccc-4e0e-898f-039f84fe1e56@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 3257F4000B
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Stat-Signature: ppueh3gs1wemcuej4hnrwwobtnu9q3pb
X-HE-Tag: 1796077695-629882
X-HE-Meta: U2FsdGVkX1/iFW7V/fDwG4Asyn0axkCZA/NM/W/JjS/n5h5A2cw/rH/1O/0oe5R8JzdpliRt/l5srQRMvXADJzIdsPrCXqFgejpq/hW71fgGXRvgg4fabhtNIDZQY0uBUyMr8F5/V/jPCHUs3L9sOCsQerJZFt5tkxyRtkVeiYZnmkOB48zCWWmbjz5RrtxYRfsyBj56qTzosLLcKxgvC/Xm5gnYpoVfXWkWUXnW7frFM0h7FqMfIvfRiMGFdJw/dBrFCPjew+TIGOn/IS5AgPJUaixrKza+xPXU5bnjkrtEBdObwcOsoN+RUaqPJnmU3LW75KaE/BBvvIhKbTuQ2bsef33ymCvczZF75zWi16aQpQ4Tco1Fyd7Zf1zIeWZ3/sLWHsq0CJCt5IqbBuJT/lf2pgIasrGR3olhBbHyaHs1hUe+yzA3ru3z9tDvEgS1EhEucTPiswaomVLvmdsgXerDqPvks7+EFjDi/3ITXGAEHAgtaJhg7Reb9YX4pL5jM/KZjDDdVYVgx6fLmbkvbIEHnxAiaFaBlKG7kbEVOXLpaKs0Xci0cuP2QV/wXFgvP+R3VICymcZSHa4rVH9aIh3QHvCdvyFs5CBrH+91cRdM3JXt5fE3eM7CLYFbr+/nG/JgZFTnBQPHgkLKn7oKqFOWbLAK3KWU9otPIYdqqKBD7+dUdSinBDJOGwzcVygMF80D6w0Uy43a/roWnGwoh3jnxqs9+tZR7Dz3G3K9aoiK47wpDxPtTZeqCUGhZ4mecCqa3uonNs0P72heXgUxDGj381mOlsOR+q4NlIp9LYcIQ0fp8DKUnAF3FX2LB9Ar02beF6Mmsx2BtejI29WC+ChwZZSGqbpyBFNc5MfgIhwe3R/2LNpuMQZChjC41JhBMYdwE8wO8ZbRCUbvRlsEAySJJLontHyQQDd+oiOkVlaQ/BvgjGOK9Hr99+j/gI4GABJ5DE536QPvv+evnx5
 7Se3cYUV
 Uc7GmpXuJUqFa31TPxfOMSd5/xYGEqD4MwobXM/RHwFS2PE8Y92dWMCvqRR1inCoLhIGgZOXklN/iQEeCn06XXG74kcrwpLYUIRshuU2HWj+OoYqbNAkZCyYKyOOm0pdKKRljYttcyPhv5MhPu9cQlW7ooNprfShxgXQ77W4/6rGxqz8iw0mBoYAVVeCQs8rpn4ygvqPrO1FErsTojKQUO04RIPKX/+B2dIpVxA72KSU8CjFfxyL6cuVrinYPWe+2P3pLjOrrnNd0C6BmnfliJRvqHOtZ8a9z0vpNiHTWLoRejHzg35jKqqGi4cbSb/gjnmy1G+H5c/L/it0oZAF4df/qz4RqdpmJ7wLomorEsYskuCjj/Y2hU77cWMsiZsr+5WrbQNNmmzIUZh8RZg/NuzWa2h5uxyZacFPb8WdH86mMpyr3vvKtZq2euOQpFsRvVfsb+JY1muKiGEJrwukz1bnD/qeg7xHF868LTd9KTGIgJXKrFZEiM/zUA7BAeCB+J4Fca072AEcFo8YmmfZjLL0NfbHhF7grzAViTnZEmEfPTzPNOk8kx/+dOlC1povXgLTybRAAAtYnhew16jHPkcaCdL5Ri32l2uMDAdK/dPSZLKqnkf/bB7jRmdFFYPXxCojvlNKMvVB89antu/cT34EQ/Gp26W9T1Lff
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 11:49 AM, David Hildenbrand (Arm) wrote:
> On 11/27/26 10:12, Jose A. Perez de Azpillaga wrote:
>> David asked for the remaining places that allocate with __GFP_FS while
>> holding a folio lock [1]. The fault path and khugepaged still allocate
>> page tables that way.
>>
>> Patch 1 allocates the deposit table in do_set_pmd() in a NOFS scope.
>> Patch 2 does the same for the tables set_huge_pmd() allocates.
>> Patch 3 makes finish_fault() retry the fault instead of allocating when
>> the page table went away after __do_fault() checked the PMD.
>>
>> Tested on x86_64 and on ppc64le with the hash MMU in QEMU.
> 
> While doing some digging over the weekend, I think we have another case where we
> allocate with the folio lock held: shmem_replace_folio().
> 
> I think the calling code can make the decision (shmem_should_replace_folio)
> without holding the folio lock.
> 
> Can you take care of that as well? Can do separately from this series.

sure, why not? I'll send it separately :)

-- 
cheers,
jose a. p-a

