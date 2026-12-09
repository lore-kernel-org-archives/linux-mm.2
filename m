Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13229606A32E
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 22:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=HhbtLyxR
Received: by kanga.kvack.org (Postfix)
	id 3475C6B05B0; Wed,  9 Dec 2026 17:57:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2F8466B05B1; Wed,  9 Dec 2026 17:57:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1E7CC6B05B2; Wed,  9 Dec 2026 17:57:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E5A2F6B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:57:14 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D17B9120597
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:57:13 +0000 (UTC)
X-FDA: 85525957146.26.78C9A50
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	by imf03.hostedemail.com (Postfix) with ESMTP id 018292000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:57:11 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=HhbtLyxR;
	spf=pass (imf03.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.178 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796857032;
	b=x7R0ObIFYArs0Jo7pP06i7igHkr35ec0+3WthmRGqOgUlMUPeg2koHRQbRVQYdDnq3oz0n
	FfGFUidjmxuZA2EBrtC8lXH1zumXfAHeVmS4Y6kMyH7dfxQvze+nEyxctYgyh213L7oNRU
	CKQxDkd6GroTZY4s08x8WjBZg3A9kqE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796857032;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wYxNsZTnhAVtcQ8nZFLD5IusNHAK4+C7vovhsz5Uatc=;
	b=dsNnuhKJOmy4ZvQD9rvZA9NadOvg8JGRrGsr3cve9ICSNC7MhID1DYPEE16wTm9F82ZM0S
	+r3tj0PK5Yk2TxPOT4PJ30kRu+pMtOx85Vz8HHJ2Y9uNJZymJntWjqmEgEezVd5wztKk4i
	xzceABKQCibEuphzVPcgU693NkLI4GA=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=HhbtLyxR;
	spf=pass (imf03.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.178 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55d03bfd477so426401cf.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 14:57:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796857031; x=1797461831; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wYxNsZTnhAVtcQ8nZFLD5IusNHAK4+C7vovhsz5Uatc=;
        b=HhbtLyxRidcKCzhL34w98fEvRas2fO7G2Vh/0CXwzjziX1O8CZ6DteWjrgqDB5QFYL
         tOxyJXfKkDsKCVG4IlTgcSzGgtxdAnhoNngUYqhwU7AuU46QIkU0iaCzac9BOyTKRnrZ
         tkhGTUG6NGe6mz668F9kXzBHkxzPA/IfdwtLoCyI+ZmhwmPRGGBpFs/6Hljyeir3YVwf
         kewtguaJB/K1NnbJijuGDoUkVqw3H8C3uRRzS0sr0DWeVj3IfiOE3sfI97bde2zHVW3Z
         QRs86QCcHz3EDD2BVvuyqgOJbv7jgjD+cmdGi6SQvJY3V2I1tTLBfyhHbnFPCLIa9HN1
         zHFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796857031; x=1797461831;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wYxNsZTnhAVtcQ8nZFLD5IusNHAK4+C7vovhsz5Uatc=;
        b=KkO9KP9bxDOwwCDWk4xt0Tiq6rsfqdKbqd/nLf9ww/D7FMbnWP9Xk6urCHEjjDTvar
         WARHPNcqU109vVQkFVReTv48q/zee6TiARlaoEbYFTXxlrFuqCF9J0eOWfAAI2/04Uua
         HajI+SiHgtnvGr/TUYvNlHq52aEOp8kesgnbCnCSr2cXp5vl8qiW8U8CY7rc3xYer+vN
         Q5VVQ2vRXsF9QxZwID4q9MZuQJXVTZ+fXME6AmDlAh1O7QydJoiQ5D/B2JAv2TBnhAhP
         TiuqtoRID6+vL0Ss7LS1KbCmGo54dz+PMk1/i+H6Ymi0eqYrPXw2QIed9ZlHUzyWr8LH
         UN8w==
X-Forwarded-Encrypted: i=1; AL+hErFlia3sy5v55KrGei5psKeIKtvfdPwlQhdXmLQLXBrbkV5Sa/+w1rvX1Ncewe9NJp9ZHvEzcKZPfw==@kvack.org
X-Gm-Message-State: APuU4Z8bxV2pMvQNl5GE6q6sND+gSP22PzYSG+iIFNcXKXE0BzfHVksx
	r4MduY/CdnpUwIs0PVguGA+QZiy1VBgD6JeYWju30Rnb6vTvw/dBZOxYkFLU7RVY1p8=
X-Gm-Gg: AZFdTZdkbjtn+0z/Zpevghkvqu6KD5v17xF/AZtcoqtl8K9U4xNYWQZmnUMJbwsmx6b
	buZLy1q7aXyIKZxJKJn/TzLc0crofbh0QhrjAohXnFQH6QiXQAXATWn38H8uRwVL1L+bG9aC9KO
	2TMp1B9sDW4Jl1nehhu4Tuz71HC97ypyl8JdQX7QxGt7cSKihtioVj//mBh6pXdY9YWl2gbj4CR
	6dPwTsO5giitqN03exe96aZLcjsGPM06vX3EWHaIx/AIA0GE/FOjG92cUqYgrtsAW36pWydoEdQ
	vFCMC/ZDl7Z3dcXeTQjjPoZL6XSkUJuBDD2zbW0MnD8qfizIPhxUBMN2rKJABVVNEZvzIdRJM7I
	NtHljhtorwVCnf7vhQmufu7dqxLsrAzDqFLtuG091hpUCqspx5FWFhVaZJK2mN3pPX8j1OLMKuJ
	WHVJ7Jcym6l9HyADgDPAOXwHCbNwQZan9jFZkZO7h0RW46IyvEutHxzxtHcdE3yM7ETt5lYt6d2
	gmdAuW7TgyKfbDKgIfnoZ5Npew3jV1o3fsHzpRu+tOzlmB6KU0DfdbvHtmKppe+UgzEcPIZOpqG
	zCy4Um6KYPUpP/hVsxIO98cYA5d1GNHi0okj2pHVe8SsB10ohYg7aFtXqQpXdkvGegPOCJZnnVs
	0KNh1dSM=
X-Received: by 2002:a05:622a:1f06:b0:55c:6d3d:b688 with SMTP id d75a77b69052e-55e7d6b85f2mr62414921cf.0.1796857031210;
        Wed, 09 Dec 2026 14:57:11 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3170d56sm28497286d6.32.2026.12.09.14.57.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:57:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH 1/2] mm/memory-tiers: move
 pgdat_free_space_enough() out of the scheduler
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
 Dave Hansen <dave.hansen@linux.intel.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@kernel.org>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, kernel-team@meta.com
In-Reply-To: <20261130215258.2202513-2-joshua.hahnjy@gmail.com>
References: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
 <20261130215258.2202513-2-joshua.hahnjy@gmail.com>
Date: Wed, 09 Dec 2026 17:57:09 -0500
Message-Id: <179685702971.3270528.10469465011601788209.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: eb1pbep8xqja8yjsnasemrtod9soxn3a
X-Rspam-User:
X-Rspamd-Queue-Id: 018292000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796857031-763814
X-HE-Meta: U2FsdGVkX19Cvop1795fdrJLtVeJG3ggOC481ujNtJtnT+odrwIXw9pHswskxC6P1+9B27XRIK8axZcjYyFCt190kt4bjJwJqichYl8Rym5JJ4XWDrsxlu4RXfTB4kwdZL9HNFAqrh5nT7j6A2FsgRCa5nmiGUiCOekI8i5KYsR6SzGcDOvEPS+adgA98H8T4xO7SOz0y1Tzj3Du/KSJhMYRz2k+3r7LbfbZAkP6ksxWgGEoe7wmNZZMhKHIkuls58V07d8xYJAM4eIEArq5bo39wgbAuwkXMAm7BZFtdOX2LcTdbSyoKrQTa52YKHhxfs089Sd04lsRYB+HrhJP5939AqCW7N84TPh5k5QjguSY0N5e5HmxMITCZfEzY4vkdjVHCsefIUCcWlRLYw1C3DhqZoR7z1j1qjXsrDlSLHAQuUqi55CqRVuo37ouW/M6eWyANfvjgYvxKh9ElP+YCxK2jw8Wmb2gba3J1NIYaXZ/fxVrQ9U6tgm4JIiaTbCc9doa0oxPyXG+dxbIwWlM8O5SuEqRT5odd1EgGayTWVpQaMoFKlWV38tV20eJNzV8rJhK7N9ucM9c2aBvaibPFZJosILDdSPa1yNq3xf8mfHqZpiiwj+0PlY/948oZlaHc1kwMqdmLR92UPCy7YOwC6ZyZTHJyNIys9l4ABpCTtnAjndlt+zCHgtbeq3VX9DFiq0D6u82gm9LTqGxAPG617kDiM7JgPv5LCW6wECVfI5qvF73mkuU3pzo+eNRnsZN+9lswJ1TG+4ba9kTvMPlLlO+8VOOd1WuGDy41ImhJf54a3TVPZIWsNhYgWhuNiEtpqaMWpkXxGGu/d+flsGBSImROlwLS3pCaqTefIZD94ZdcYhi0UOAziMMenpInkyL6UGGLYhPHIiC2CDQzvVjdCy3X9MNlvS+GepYvskFx12YHEzvRuOf3ajhcqkItv1lLIoglMf+wbFN1nvMlf2
 u5AVygiL
 PhCLjjWnBoZKUTYCgUMo5BkzYx/eMwTQItRlHIN70CrUyKttKuZ7Ov4Js1Whf+pDZWUBGDkmlj1/jmszdGKdI9RoaDIjwvf3u8VW6t5M9j+rmRddegiJtwmH+urii2jicZWIutZA9chg7IXagb7ISkuZFL0w+GAAqF9QJmyTSmbZLHoRao8/3MBHXZrHdobVYxK8p+xM33r4ZAi3xYY7i4Dk1Lv8L9Ywbqk0cIA3u1L6grzHa9BdvUQ6pz6unQjXiv/luYJIF+Acp8VRKXhzdkXLdbQQedNXbGeXDMIV0vaflhImFklBhmx8P4bSrPlNoimPQVSXH5i8/sUhT4r2QURaQ32b7Cs6mxD9xgWt2xYimUDPheQtMbOQm6BOr6Rxkd1ABaLzNGU/6AlWHv13aoWxaNSKnEtlPDjuWhblD2b3kS+1oh0xcqC/0QbSnVoWitBvMmbHOFDZg+ZjCNma5DUhXuP5l36FONMJAvrOxqzRzKn3V0hu+1AcwZqXMxBwK/FVMRKaoTk+5oyc/mwuBPUR2PQf1wd11eiNWNS/2GyWFB9uqFKGV/FggYvtYrEZpMEiIQvc5vVCS+/E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-30 13:52 -0800, Joshua Hahn wrote:
> pgdat_free_space_enough() decides when a top tier node has enough free
> memory that NUMA balancing promotes slow memory pages without applying
> the hot threshold. It is a memory tiering policy, but it lives in
> kernel/sched/fair.c as a static helper, so mm cannot use it.
> 
> Move it to mm/memory-tiers.c and declare it in <linux/memory-tiers.h>,
> next to node_is_toptier(), with a stub that returns false when
> !CONFIG_NUMA_MIGRATION. NUMA balancing depends on CONFIG_NUMA_MIGRATION,
> so its caller always gets the real function.
> 
> The next patch uses it in reclaim, so that memcg limit reclaim and
> promotion share one definition of a top tier node with room.
> 
> No functional changes intended.
> 
> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>


Debating whether we should just rename this to something like

  node_above_promo_wmark()

or something.  "free space enough" is not very descriptive

-- 
~Gregory


