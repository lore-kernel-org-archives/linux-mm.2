Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97C96606A33B
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BlVSN2WU
Received: by kanga.kvack.org (Postfix)
	id A06096B05BF; Wed,  9 Dec 2026 04:23:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B6D06B05C0; Wed,  9 Dec 2026 04:23:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8A5586B05C1; Wed,  9 Dec 2026 04:23:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5CAF66B05BF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:23:36 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2B7A980349
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:23:35 +0000 (UTC)
X-FDA: 85523906790.19.3A708E4
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	by imf20.hostedemail.com (Postfix) with ESMTP id 47FBD1C0003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:23:33 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BlVSN2WU;
	spf=pass (imf20.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808213;
	b=c3stechicUJnWr7HDysaFOwk9FN+DKWnoe6AcTkeUEqHgQz2Mz4ZTHsYt/kUn3lBcIDYTO
	6T5rZGuQWlj+PO+3CIQRnrVaDgsNMgkmSuGwiRJrjD+rLXpngsFRv8tniopV5KWEZYCezj
	FIhwZSlMaZYIM5vvvyGDgv99A8r1w4w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808213;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/PSdXdGWTp2m6Wt62k+mBXEcnhH2L+l6ZSS92VpwIME=;
	b=NjCRq1BHQ0mDbO2cDA7HNmHGzDxAYF1IlfFSawz3GJEE1OwmPTppNFM+I3UzPNe/oVMsb5
	C4xAA1UH5uuLYGMHnGxPLvf5v33H59rC151CvKSNlQyDiku0hNZMkhha0WB5mYOr8Qs9zl
	BxxBBD7RaVxUL9xVCsLMs/ScXGDi0qc=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BlVSN2WU;
	spf=pass (imf20.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso401582f8f.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 01:23:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796808212; x=1797413012; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/PSdXdGWTp2m6Wt62k+mBXEcnhH2L+l6ZSS92VpwIME=;
        b=BlVSN2WUhbCNtuIWI/Zfg/ySw69FSI+uJauqqUue1Sb1PdZKPESiu+OYDsnBe4YLnN
         UTTVDkoSlMuHr2aoetFiA3J7u8paf1SffklJ05xSxspXAjbuAZItZQJ75gEsHpOEkI37
         iMiBuV8bJI+clEZcl1Xik641s3TGCmb30GsE0Zvd+hEh/httndphqdsUymWcPskHAXD6
         +YwRNzEAWBcQDO3QAxtjkcHIx5CirdqptGOMXoMnN5NxqUBVCvAgP+Uoxb8O1t0QSbz3
         ZM0y7nR7fyZvDDHRsuHN0oPs2WLgge7WfHxqRCaA0p+5NU+znYDkepPciAhE6b39zQrH
         366A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808212; x=1797413012;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/PSdXdGWTp2m6Wt62k+mBXEcnhH2L+l6ZSS92VpwIME=;
        b=OQVUAvK4PTXujHKorq5W/dsOZeAbyyAphneXhdgfp1DqblTkDuHVl4U9loOShzDyOe
         z0EiHfITel+/U+suVmhY3DKYDEHGVc+Mv/Fye+d/5g9tQU3RCAQP2dOKt+UdQL/gEkaw
         WFVupbDi6q0sUrU3ONeKpL4dLhR7dQro9p1Cc5L4iPv44mKusv7beRjsYD8CSx6dTAHE
         uMXHtY8bgDB152I1If2clL/TNQZdXu6OSQoOjTqwRNCQLUmKlDix+tXNKJvASjpqFZc3
         tcPBv/BNXmmxVOost8uSyh/iB4u77on6JFrkfX4m2zoomMpAvaRfyexm4EuFU9HY9riR
         u2mg==
X-Gm-Message-State: AB4q+uGlodmEnr+wTueR9EeHkXgCugvBSknOs//LAeELiCcKYq9E6cM4
	2QabNwzMdFBsdefJZYvxxmuSxolz/XmAENdi9CeqQHuV3nZfWMPlPrvm
X-Gm-Gg: AZFdTZe5ETNvLOalq1AxDWER6MQzRk9AV2VRhMLTL9z8Dm1kCMKeNvi8aWoQ4Wx6IG7
	HV0cHq0RAgh2+O0vMRvGiKA6BrWXr+N6Gu10aoTmZ6UjN1PEWlUWzo6bJnFK1CWLuAE69PObUpw
	Ky9WSWX/p2WPVLMasSUFlCWgaLbwm3X20TAc9cd/zXE20Q7PJ7+LzQAj009j0jjdVD+jhzpKY27
	Qei5zaz18Y+zngRjxpSrly3zKyb2CrF30lqWG/o91W7oUJ1QH8qswSuSC6edve7lS7W+GaJYBB/
	hqD7UIgty+wD1gAn2/ksFhh286ip86wEw4UQ+tZJK1kjOKWkVg7Xnz8+Dyz3K5OEXjStfSooTas
	eK0oTWRYRimMQYSZ7Hoi6FGAnjywJCPSxVnore9JWmF1S1bTVcbC22gVUhvzOC8/bqXh1TVjebN
	yBvK9oykxkqOa9FcZEBKIImZAJ/OeydLC/O9rInSsDLMHeetsyKw60J/1LeEhxmyxqlYkKujqrF
	XuvbTl5rnFOQ6qYZhrnQntrbdayq/AZ4r5YCk9ZaqKQLdGJ3NPX4kcoL+evJWJQA7iBVDeG0Qg7
	laeyTgbA87CsB9slJTkyqdBUR8tcKyrYVaoehwHtWCeKwbmp9fdoPLY=
X-Received: by 2002:a05:6000:1b0f:b0:4dd:8439:cfad with SMTP id ffacd0b85a97d-4e04aa1696bmr2588288f8f.47.1796808211632;
        Wed, 09 Dec 2026 01:23:31 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e031b150adsm4732081f8f.21.2026.12.09.01.23.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:23:31 -0800 (PST)
Message-ID: <b403e219-7f88-4381-85c2-23fe476cc281@gmail.com>
Date: Wed, 9 Dec 2026 10:23:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 13/33] hugetlbfs: fix integer overflow when punching
 holes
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
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-13-c58829b0625c@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-13-c58829b0625c@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: sqtrpet7y87kdyah1fjyzbgcga8ew8mw
X-Rspam-User:
X-Rspamd-Queue-Id: 47FBD1C0003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796808213-351936
X-HE-Meta: U2FsdGVkX18UuQQh12FJwAP7ZqFKP7DX+2sPCCX7mV1ccB0qTBhMyDvYWxjoje/vIj7R0mfqs3V9OuXKFYOuB/YCFO7HuPwWHHSob/NHsfmfHZhVjADcM34CcfWQgSO4nGEpTh3tx0NOAEVQM20w6wV0d56qABBT3tWBMXCHy0TC8npqTd5CAPZU4Ytot9mBboQdB975V+/HVsVHn3atPE7E4YAZ1K31/QgMnpMs17B+6/8t4PvdIdFjD8i/03n7qUv9i494eyU7Yz5rDv2pvAwkf81TyXLxy+tH/CzQgQ1sj2sbHa/0zxQISwyJ7m1iyOwbu91PREs0KhA3FhyaAKYNCdIWeDSPXXfgT/SMpH/+H+1vDKEog6mnC43RaAwGL2mpsyZwuvkJj9gc/PyVCmk6HHKEtUW00J+cM8QMJNhfCxIPtAic4CqPEMJ6EcRvlg+YdqfO5onCU2LSZybZAeazOUW4QDJuY+psqZq4AfROsKLJ5chD3qYZ4q150HGvDnfZYDqvoIJ5PFc5encqVDu9K3Noz3SKirr0jTKNb/DIABw5yQmZTTBv/FtOrtT8N9L5fxnV8ZBkghCs/wKU98jf599l+nVzSKhxFJkDmUW2ktg+21G2vq3o66SoamTv8eSsNpp2cU+08Si9xMOEx9PdwBX+bgNuE51JeS80q9zmSx4HiiTWGghiGBy5ZC5HcMAlZ2xCJ05G3yPUvnOej8fqEnNj1BfrB9S7o1tKvQYyIR7OSaLcQqiPzMGWf+LMxUAk7eR3aewtVQOak2JTohLyhgZ3U+FixuUek6EUUnVaDn+F/nLDj2aj1zjR6QmbhCSEkIvyTlPQPXhFBC4UfM2uF+GUbvud+PoBxHGRrYe2VPK+h/4RQWv/HR3XLmD2Q8MwlLOvsq7g7TkMseH2ABGMEKkX2igwvODDniGkr+P/yRJL1CS9F2AHZA5c8VdgOHtVLeJBxQQfs51C4RI
 ojquuE8z
 qT3P6/1Pl8CNTbruj87JTCu6Xl6Q49kWwMcmtkz4E4OIMEZR7heZreEaS1+HdpNqztlFHIyMh6pUt+DIWQKfu/xVDnIriXOzRhHXi898ippZtPvDClPA+gINJLmdhO1Qg5KJ+E2sGC1MTPNOTvTV1PtTwAfYs4Q4SzDCOsZNF8fPpoyBOVq3qzTHbU79a8khV5/MWpQFNtTwr/unC2m0CQSv37mH9bhcl3E2tsKSyRZ7peAPEqk6FoiZFiutLcZVJd/A8fiqlo0guAWj/ZuOpEOblV4M+x4bVPY1s4tfJJUMejbmtxYKeEesHyI2BiGUbDT5sWB9RZniElfPNUyUMFY8z7QUVcBDGxM5U5wrrfX1uQSKyjlL+iD3vLrLLqXJtN0uZq8ICnShsAPJKoa9fy7V6pLFJhOCpVx+stVCXMbskWAfoFa66KUmXNjKXwUe3E+WvdSvFNyof56GzaimqgydpPscs9mrZiXRrY+LJZvuhZwRIpRvW84WcZhTp0mFOMKvnZILckKVOx/vTo88m5KQP+zy6AmU+pR68qQiVsGbdxzMOWtcvBYlC5fyTz2KfPAxb+5Ieu4f4sS4pROP7qFo+cAUKmeirUbnDH3IenNQBXJ2STpwbx2kl1O3hzqaP/gLGRoNRa6i4hEvWOZZn2JuOfgt0lt5jHEcjMrCqEO0kP1G4XJy9/j+lt7WPEntVuB66ePC5tvSo8INV5Ly/FBun1bxFUjVSI5QSW16qL1W0SsB4pGAA12U2bDjMRScgbsyfQ0HcsA8sl+Oh2EuU0Q8YPA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 3:50 PM, David Hildenbrand (Arm) wrote:
> hugetlbfs_punch_hole() rounds up the offset to find the first full huge
> page in the hole, and zeroes the partial huge page before it, starting at
> the offset.
> 
> However, if the offset falls into the last possible huge page below
> LLONG_MAX, but not at its start, rounding up overflows and hole_start
> becomes LLONG_MIN.
> 
> Consequently, we will zero from the start of that huge page, not from the
> offset.
> 
> Reproduced by allocating that huge page with fallocate(), placing data in
> it through udmabuf, and punching a hole starting inside it: the data
> before the hole gets zeroed.
> 
> Let's fix it by clamping hole_start to offset + len on overflow, as
> there are no full huge pages in the hole in that case.
> 
> This has low urgency: hugetlbfs supports neither write() nor mmap() of
> that last huge page, so only something like udmabuf could place data
> there, which no reasonable use case does. No need to CC stable.
> 
> Fixes: 68d32527d340 ("hugetlbfs: zero partial pages during fallocate hole punch")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

