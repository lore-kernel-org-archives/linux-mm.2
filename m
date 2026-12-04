Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 049C7606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JAnKQS55
Received: by kanga.kvack.org (Postfix)
	id 18C596B05BB; Fri,  4 Dec 2026 05:51:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 13D7A6B05BD; Fri,  4 Dec 2026 05:51:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 02BF06B05BE; Fri,  4 Dec 2026 05:51:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C91926B05BB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:51:30 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6A5F5A7536
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:51:30 +0000 (UTC)
X-FDA: 85505984340.11.AC387AB
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	by imf15.hostedemail.com (Postfix) with ESMTP id 90D63A0006
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:51:28 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=JAnKQS55;
	spf=pass (imf15.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.52 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796381488;
	b=weQoo53PMPEy5wHfKY8v4KAJQfJyU2A5RQGPldLIsJkqtuHsJ8hFGT3HjTgSea2AIFml6J
	9nNXlwejtwr4I2wDJIJW7kEX04or2wWT5vpXvnvGiF/SqCBZtdRagFJ0RUeKoRfBuUX80J
	cpuoEknKVwxBvcSH7TaqVQzosoNrAM0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796381488;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cDCFZdvR8IyNqzDuJPcHMc7z4+5W4azgoLKZaqtbexY=;
	b=dN6mf7UUkR4d6ZRlSy510mRXp7L/f/2Tfl/bZQ+pes4siReXD9pALA2JdFFbySjwRlpRAl
	iwcqAaSirfABQWHtW9aeEpaAqBDod5AbOsVgm1cQquLHGP6Wxl9bUMEuSKNFTcNLMCR8yN
	GqcQrkNl7O4zoGglSQEov1XKuh1rPQs=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=JAnKQS55;
	spf=pass (imf15.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.52 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-49412eb1474so309094f8f.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 02:51:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381487; x=1796986287; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cDCFZdvR8IyNqzDuJPcHMc7z4+5W4azgoLKZaqtbexY=;
        b=JAnKQS55ghgIlDTx6tvXyksmYwDbRiX4y/ot1+/ic0GOPYxLEkQW62W0cy8ivM9YAx
         vwFDGAR0J1BS/8UFmV5NMHIKaREYWShPg45FPAEa0C0hrEvk2IM+pL94kc3Fqy2ucyPh
         LE1tkiySQ+gmsbhe5c55opgxUQkJhz86K0CtdSxmg6QP/HzgKhOSU3RXu7xPA6NqjKIs
         hpzZ2KO82K5Enq1wKow+LChjaJ3uPOTLIJKOUH8EZwZ/1iO2nYQy5iJ9Gv75dtk3KQsn
         MCsI8KoLyzZ66qAf4+H5RuE0Cz+k/crtTeG/nAQKRKmFe88y3m+bn61wSsB9FJy0vHQc
         W/Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381487; x=1796986287;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cDCFZdvR8IyNqzDuJPcHMc7z4+5W4azgoLKZaqtbexY=;
        b=rmjKL9cqm43FehSXRoneD6IR9IjB0xE1OyvoAxLu1KOLg8gpNaMg3sydLVddXe5TBa
         npRsc3NvJFr5HR9V8BxIOymp6IByKLSMg+5QaCDFzNy1FBVfhy49QQOFtcZoRk8zqPMM
         mu4eW4s/FO89xUv+0VFpxgt27C3aI5zGjkIyNSFCIF1M/bRuSd35WKvMae1ioU19N+xw
         0gYGjNwW3HeDDus9JKPlwNFmMNDzlgslfzWodVHMxwbOZM9cC9bXeRqk6/0K1mOIaB0X
         dZmkLIcLhdjKJuGY//y5H8E4/thR66W9hxp8ut/ba0pdj/ZogF0GNXjp7haV//ohjHLP
         BRgg==
X-Gm-Message-State: APuU4Z/9y5qbfYILozsxIUmU28PO0oDdLI2hz+XZwhlf4sBrXQfg145a
	2UNZRRTWq3H/p1lS3Y42GUh7KZHoW53mRh1Z0Ew99LNKbsD+0KfYyS9J
X-Gm-Gg: AZFdTZcs0rzg79lhf9wT/dCLExxk6fd1ubOwTUg5LEjelJ7uEzFxpjTpnlBgdXNFvE5
	Q8lr1rkq+3Zmrr/kn5Kp3ISU+r/TMGFfo2XWzQmRAfqg98NYV/1p5UrgAca1omOB97oLeiF3Zpb
	p4GWiwVbh46y5mDxZKPRQYZB1hNnbdIQeXLuDQ+oSkyMEV9RDeVO5huHdLPaqgFmH9eQBRdewrs
	tbpOMnE6zXSIMhesuax7mfHsTTKOSqRbOdjQkPsZWIIuR+hem+PelBr4DNdlngJ/fCaKgYOSG1G
	1F94uxOneyA57H46Q8FYXxriXuZC+y8M9lUt6gSLRM1Mm1zOeHxMbkr/zEXvbVDbDQCkOkFj+5e
	AYwG1ARjl2qMwLp6bzVBO0JuojNbS2DNBiqTL54JKR1BJ2rht24zZUO4C/tNcM87J+rM6Kr9Yhm
	icDVpUI2NiSdIIQz9oLY1H6Qwo7CPhjSKoBumMXEabclIWyXdzi8HOkRk2Fo7d5aeQ2vMXCWHjM
	nr9WO/mKHOzRmuln6/bWbqznIoTKjYGKene9pGwzDBc37sZWispBLRZGVAUTPxwqKpdsK7orTn+
	/yGDNYgp+nRFxDEsUEUrIBZfDStqcDDgS3ZncbD7F0kPkDD0Rqi0DfI=
X-Received: by 2002:a05:6000:2487:b0:49d:7e8c:e89c with SMTP id ffacd0b85a97d-4d1ebca0904mr3369325f8f.42.1796381484798;
        Fri, 04 Dec 2026 02:51:24 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm4959509f8f.22.2026.12.04.02.51.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:51:24 -0800 (PST)
Message-ID: <140d3731-fe1b-4bad-ad47-90bc426494fe@gmail.com>
Date: Fri, 4 Dec 2026 11:51:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 11/35] mm/hugetlb_cma: reset hugetlb_cma_size if the
 arch doesn't support it
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
 Sashiko <sashiko-bot@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-11-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-11-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 90D63A0006
X-Stat-Signature: khcraeihswypijqhk8uwzt9ebdbunx43
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796381488-709095
X-HE-Meta: U2FsdGVkX1/nKwOreJeU9gLyCWsBfHyMZFxaQ2kAk6uhJgqNIjd+5sEjAB04F1FyXM40eP02RTXVnxIx2jtAlb/HOlY7IJD6hOfkeL+MZVs/ghTb08niqp9QEjFJ9amnkxfgZwQpCvob4VJXmOM++obafzUb/N1PBxQjZHCL4lxOwQwIWra3oJR4KX6KCxIHPIgcUhMYo/inwt5GP+4Cp0pYIpyL50u94b0/dotCcrD5D61tR9T6NgA2kIJb090VgQo/3zysas1A1yDgJ1HC38cLpVbh1+TcdoJ5R53auqLcExBxF71Y7S9yShj0/i1QoxIBMSallHCwkl1hzsXHXDVp4MDceqDrP92xyomrFG8BUarhmdmqs8lJ3GZEUCdEFq2b9dv8/p41i5p0rZsupyf2/TmxWw4tkVElJQ2jWCQ9D5oRiwlaq+CY1GyVE0bPkbJgpUvNAQS6imIDJusW1rp1oTDdyh5dUSrsIWVqTjshaitAmP8q7plAiGXAIyrZ68H6SSNXLPAdqzuvTSESZIFMbVC3wYvOpnwY3jV262vqZI9gjT/yGop7+y+8Xf0OnotuwQI64B1SKR9sdKkaHEAx+zdfCYfiLGdxZCyhJ5SWr6VL+lfp10Gb/CC+Bu/ihtn77W9Gxh6WTn7kxFovLjF6EeGQoFFNgWsMUy/Z1tPe7AKO0Yp23Agpiq/bRG7CrkJotW808nvnBH/27XpKmDgmi8EqiuHxvF5kBYYIz7bymOd//Z6HBEqTDQeztRsIcS9MKQdaoIpLcUYF0grVuC8Y0CthOVpcQ9Jdn+AJ6DAUTMLxMGFtC5EegiUf/2BMRJgKS0MvhkeA9nWupvN1Y0F3D9nm/bq5oO35E7Fj2PK1syoB6gC2WqWH6Y3B0VQpbeoSNdbF6HNfE+5caGbEom0MohsaDSyMuFziqnip8Og/yzH3EHnbjS7A4IwiU00f/IKXTt2mX/1NMXDjpxr
 hCgGJV2D
 YlZUg5wLFXYPoejRvU9bzoPcip6Ej7x4t9l1VlIpl6Zn+Ua1wX2QraLql7PDZfmAkaSCtYfhuRhOjywnNyiyQPF2WtYrel3adhf3p2pyc9h/VEytgzO4rO6Jdr5cvd34PHfE9xbYjQZ2Xmq2n5eUqIOK6VdimmkvPfLSDsSpi1ZOE8kMZLAbahU/f4wODEndqGCZ/bcv4jHEi5M/7tGSHLuxXuNFm0DvEqMlA1/2CPhLhny4IqhTVOLQYhYDMxG/gTBuvaFRbFnT6Uc8eYIDAc55SG7DGwnrqiIw02LpdS61t1vu58sKghG4v5pfJksy3X/V4snGPePuwmH/FFXvYfgETGXGjzeQrh59DPXuUqk5T7h+JuYS5bxBBmaBtM8Bsz1qSyxvvRVib0USOWPPeMLUJWS+bsIveIjBqvHhM/FZKMf6vtICHmGp5miue3TLjTKTmlUgNYxapyQIS3cKTQ/oBwqAEtKDGAnpkN+CcvyQWD7+8X4wYNdukrbVYUWW2VTNXWgbtK1ZXq4gRufGqy2/1ijTRMNG1bfBJwP2NWASbTC1RaL+cI6HI2EG3ZWqQ2Umwo00tB6bXR0uEwH+nNcPcLY7drfeRzyKkMoMR8n0mePMWYI652ejmVdsOomDkNJ4GFoocrJ5gyf8nKajDetM2LlfMpQg8xCIiC9V08E4GIdQpeDvJDlyVg37eTN1NgDLFaPl3fdsOuj7TPEIc2hRf+sZpVOMaPBKMsbpPaW7l9Lt/L7TKZBO5s6LRUr1RphL9qiweRvzSR77gXlMcmQU4KJn4TcY6f5OxcCGnE+xENzMU/6AVDnt9S2bR78PAiMNT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> With hugetlb_cma=, hugetlb_cma_reserve() reserves CMA areas for gigantic
> huge pages. If it ends up not reserving anything, it sets
> hugetlb_cma_size to 0, as it is the signal to the rest of hugetlb that
> the hugetlb CMA area exists.
> 
> However, if the architecture does not support hugetlb CMA,
> hugetlb_cma_reserve() only warns and returns, but leaves
> hugetlb_cma_size as set by the command line.
> 
> Consequently, we skip the boot-time allocation of gigantic huge pages,
> which matters on architectures where gigantic huge pages are allocated at
> boot, like powerpc with the hash MMU in an LPAR, where the firmware
> provides 16G pages. Further, we disable demotion of small huge pages and
> don't clear hugetlb_cma_only, so gigantic huge pages cannot be allocated
> at all.
> 
> This only affects architectures with gigantic huge pages but without
> hugetlb CMA support, such as sparc64, sh, or powerpc with the hash MMU in
> an LPAR.
> 
> The fix is trivial, so let's just reset hugetlb_cma_size like we do on
> the other paths that don't reserve anything.
> 
> This has low urgency, as it requires passing hugetlb_cma= on one of these
> architectures. No need to CC stable.
> 
> Fixes: dbda8feadfa4 ("mm/hugetlb: avoid hardcoding while checking if cma is enabled")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

