Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E4CB606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 22:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMRm59AJ
Received: by kanga.kvack.org (Postfix)
	id 10EFE6B05B2; Mon, 30 Nov 2026 17:21:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 097996B05B3; Mon, 30 Nov 2026 17:21:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA1546B05B4; Mon, 30 Nov 2026 17:21:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C16C06B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:21:23 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 512DCA0CB3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:21:23 +0000 (UTC)
X-FDA: 85493207646.29.A0A1A92
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	by imf28.hostedemail.com (Postfix) with ESMTP id 635E0C000B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:21:21 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DMRm59AJ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796077281;
	b=LkGDpZM9/8IX9PYrIJGt4kXCqVOqyrUGEZsRg6cwaOUV4A/GnXQD22gHssKf20I3ofuNH9
	yxMLeBql62w9CcIQj2fU1jeF8EbORBmQDHX7pvSV/je7YT6Wn5TqywtcQPe3oOq3/pgf6h
	F65ICUFXCo4KYVFK8lzYjKFcsCq2oVI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796077281;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LAvZ50FkgsPtZT9tsXFDarjYKciOWSo12o1MJzU/NSA=;
	b=ghnwqSO1GojuZQ2Rpv3Ed/MiBc5lxp7ij/Fa7yyHSnnwgli8l+IuYHj0yt4XahFZ8FIP50
	X5rWgcJHHAPAFiQuiDs5DXbTbWrhU0aY562sysERl/tu7BTEoAPBc13ylqPU+eqCFNmkj7
	cRh5PqWeWqnmTMHlqUFxXjJeNxnb3jQ=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DMRm59AJ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso101906335e9.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796077280; x=1796682080; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LAvZ50FkgsPtZT9tsXFDarjYKciOWSo12o1MJzU/NSA=;
        b=DMRm59AJyIfErvniZ5s2cQTZLgSWg+j6APSjDh29Bf8+1R2E4v8dioo+xJ8wBAdX0/
         ovD9BjHWhDCOjrPLYENVwFjCQ7Likow7lmBFAuVO/aArOrBDHFg1yIg03bT2BLkfNxoF
         /gBrWGFPSSX4wFhzUJr5AprTLEGN5OQKu9ir0UK0dIv43dL1Iie1Kd0DACFyWg0EfpEc
         tOWGnJApROuMegSo+VDgpVsmHb+ABdg9CXPMYpMEpVsS9Edc1f4tVDqgX1JgETcf8+0k
         Ww/nLh5RpM0ifr0AZmWDEN5Q5fLG50/HcYphYMNvqQjO7DHFYf7dCtfU78SiiP8mLeGq
         HhUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077280; x=1796682080;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAvZ50FkgsPtZT9tsXFDarjYKciOWSo12o1MJzU/NSA=;
        b=ljVCicwhbgFFjyCcdoP9f43CWlh/UrXPiHO9SDf6bkQzxKjhIVey3ywYd2wkheeUEc
         /QHiEpbuB+BR+dZ3Dq1mFj92dx+3Ee0HuWbtPS6KDJHWu199Rw7E7SJbCgj7J9bGe+Dk
         QW9jo8pNwk+0BMm9hWQuHGvaysjCH3IfxHiWv7v8ZtfN2spoh/Gp0ABbLsxP4RelyOIg
         bQiqzYNLKH3xP4d3DJk6IttW0v9aSYi9U48Y6EFPvHYG7LpAsC9SC1naAK/QAcQQFyUu
         d7ZmaPnEqsfJ0XPY1UzKXsHmy6hm+Jvm5KlOmvUARtVZpBid7tA3D0M0nUhX9K14TnDP
         sw6A==
X-Forwarded-Encrypted: i=1; AL+hErEiQ1gWXcK02NSDoIcuB/+4eHjNT7cDTXazEs1jGoZ56Rje9LNW6A2nsptXryn9X9FzHKYaJKuzzg==@kvack.org
X-Gm-Message-State: APuU4Z8vUjUJvV+6eJTrnTLpe/p9hhMXKIGoZWRMfWIgcyKuOhb7yQYv
	PBiHEhPYErGWc9viSpBTbBAzuwHdRsJPHUt+0aoQGoLeNh6BS2h4DwxD
X-Gm-Gg: AZFdTZfPQbj+MAX7bCNggwtEVF18agmXuz5+Jj0r1Wgp4MwMxrDMhD9mZk7sL9Wr/tj
	Dq0LHedyzO9ZVs8vSunfFsmjkkQWtSZ8/iRwgTk6gIWCsl/30lfIdSh/9B492o6d6jiEFSs6Gus
	sQ62CMPH1KkkiPO1m/KtNQCToVG+cNB7FUdAq/Va9/HmUtEPUx4QGxfxWBkHUge8rogq9w8qhKw
	MAPdLqvS9oMmyrS7kOc70cwaIE6lj+e6j9WRkGWT5HqTA8k9GSsgdhFZ1VsRA+xX3RagFj7Oh2X
	hYrehzObafN/NdGO9DkMXKTAndtFxv0avBLwYN6Pg4BPJFzN3REqcydloa/oFtfaeQtxjvKzzv4
	NnJrZDmm9mVpmh0BksufHwT0lKmL1iHL6RBK2aXZddRvZw/hoAFRAtpxZryVLRuXV8fXTrr+S02
	xsWhb6tugHSC1+nYP96EBYjIJmIm+7U3/vRSUJD1CqosahXM5H3SxHt36cPkRGa1VqDAVAzH3EK
	YIqJLFKfSQ47kC0UcgTLqVFNuB6kPqj2DrYt6zidLdKPBbKvhM362dY/NjNAdwZuAuQm+LlotOB
	5zMTQG8AezAK8v8jewxWtyTfTkFkyDlPy95a3JbgfBb+fXzHEhu++1q1
X-Received: by 2002:a05:600c:1911:b0:4a1:7c56:d4e2 with SMTP id 5b1f17b1804b1-4bb8880cf84mr706794265e9.16.1796077279654;
        Mon, 30 Nov 2026 14:21:19 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9066f6e6sm491468025e9.3.2026.11.30.14.21.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:21:19 -0800 (PST)
Message-ID: <667eee5b-03af-4c29-8860-c4b911b4c48d@gmail.com>
Date: Mon, 30 Nov 2026 23:21:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] mm/memory: allocate the deposit page table with
 NOFS in do_set_pmd()
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Zach O'Keefe
 <zokeefe@google.com>, Hugh Dickins <hughd@google.com>,
 Kiryl Shutsemau <kas@kernel.org>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dev Jain <dev.jain@arm.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Johannes Weiner <hannes@cmpxchg.org>, Rik van Riel <riel@surriel.com>,
 Song Liu <songliubraving@fb.com>, linux-fsdevel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261127091344.113688-1-azpijr@gmail.com>
 <20261127091344.113688-2-azpijr@gmail.com> <aw2-nfMdne49Mf0l@gremlin>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <aw2-nfMdne49Mf0l@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: h6tco4orsf7ywbs1y55az8jdfowormee
X-Rspamd-Queue-Id: 635E0C000B
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796077281-137094
X-HE-Meta: U2FsdGVkX19DkjOjfgNqrNKZktD9xEvFJEszV4SoAmviwGvCzFQ+VRTSvL5Zg9yVfyjGILrluHcbnNweJYkFp8XR4nGLry3svybTS0SbOmZUKJaNHhc3i0McKLbcXCnBoHeR8XyHRXMbQCoT0WvVns/19b+eqeHcdJ6V3JcwmGfryU7rNztoVC+BllKta0GxC2u0ZUJnkb+6z3tWoynh1ZonJ9hWHfyZcM9T2WN8NLOBQ6FK93Ppg3ba/s1F+7GAETrDYOoq58Eljd5bhuPjXm5F0VZL/fuF58qalxiylyot3ZInOpPrWVLQRmmQCcWIwPJ1SOvJLSFYAJZ25grxuCtmkd0mpmW1YYCcZDXYdKtmFRTd7EqOhb983OLt4NmQTOgVvWQIImD8ybQGx5etbJZoB8ZM57niKS3LM6a2rA9U5TWOGHzA4DAdLgTkGuxPf6bFAPfe36PCsmvmpeFTukwSzEtgAmlBeQ2Yvvn8/DSYYyJPVcfNqXsIkA/5lK5wBlRDJfNj7eDdJtiukC7r1DT5vdF1X1GDEs7gdvNq4PvuJB88mMVdWPON+RdZDMMBjZIX729Ad4GgpiomMqeWTp+Ky3P8Ky3xuJwjMEi490DigEuPvLhUSIm+rn5WW0xYdq9jwzslylhif3Ob0Jf0zBObmmWxObdLu7M2U5/405AiwL6x7XEryZSL1okE5kgN5PAQtoW0ERKtBoALGZc8YppWQiv0ieMBjldjEHowYUod5oNOq86sIskd6sReS1/77v/e4XlkCJkwTiSSZq8S0n2GUYUvSKIR4P9F1NFm/5R5JScwlkbsMlg7h5YYJ9RvTA+JZ4oY9N4kcZNWYYGZoaPA/iG3NbTu1UNAGo+ZYIYvC89WBlvodGxBYMTpDBGDzaDJ8tnTllLISiOZ2xJ3wt1yIXGlVp5gvzDPCB0hB1TcoOeLTLLg3Ng9EN/AmsYduIdsq6jKyvXgSo2/8A1
 SkRV1+9u
 ZESzGvdJiac9/lDrZ6zKL8iH7qbdF1+gdKpFPklgjUjZ2JkWoZKj9+LEVfNrBX0yawN7X/f5BcPqSom4oTpAY6DrKp1WCmov3+xSq+hAmcdLhtDeml7rbO0CMEfU+K7eD3Hn71Gyr6c40LFxYt1CafbgUVPGjuxN8qHWg5P4XGCyD5hEFeuP77JVE3M97Vpp8WVO5sILN3Km1EUoe55NGcj5qfufeUA1S+gj0Eo8r5ZlsYhWaAU37oC/w+8TfPGwtnkFqpJPymyCpp70E6787V6EtDnw7kqOLFKkQ+SdTQxTRH/XoqMPEuiiDVssSLcOKrgERgcNWcWIRHzLDzHBWNkin9JdUbkVQETMVwSyVAbf2XIdSt+KnHnaiYccYM3rFDbG9pegUdz1TwAUUuQrjqND7LX+8lnCeaJpL4siU7HpQTiGqSPPLg5AidbV1SfUQdHRVIj8oVzG9/CZiRU8DjPPXmYewCDr8JcyZx97DKKmE2vi2jjxDkeaZWivZjF32apcv1M/MfKWpIPoCDy7eP+kcVjZkzQFUCIqDERuQEhFYBSK/tF3rBoCJLSTqfLphbsb+oD143KN5qRfMWBXSsOOyJ1xVs5IxI9wxjXK8DHFwSZKW7akJWS3kyt67joVWayIV4GabGtTa1y0OK02glsQRYZIdjDPJnyQiyp+G+xduLoxkofhyj6NrMeYP0CjUCzcJOavjFLivlGxo3ld4thTq5tDTTuUiiAR7eIpO+su+KJg5i5RQkjwCJOioMbQD4NBN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 7:33 PM, Lorenzo Stoakes (ARM) wrote:
> Looks reasonable so with changes requested and to commit msg:
> 
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> 

thanks for the review! I'll address all of it in v3 :)

[snip]

>> +		/*
>> +		 * The folio is locked, and reclaim or compaction with __GFP_FS
> 
> It IS locked? Under all circumstances? Presumably so.

yes, finish_fault() and set_huge_pmd() both hold the folio lock there.

-- 
cheers,
jose a. p-a

