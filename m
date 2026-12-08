Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27D4A606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=DreS2liP
Received: by kanga.kvack.org (Postfix)
	id 0068E6B05B3; Tue,  8 Dec 2026 01:19:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F20656B05B4; Tue,  8 Dec 2026 01:19:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E0F036B05B7; Tue,  8 Dec 2026 01:19:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B83306B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:19:14 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 50F61A889F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:19:14 +0000 (UTC)
X-FDA: 85519813428.10.020C657
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	by imf31.hostedemail.com (Postfix) with ESMTP id 64D472000A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:19:12 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=DreS2liP;
	spf=pass (imf31.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.173 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796710752;
	b=Ol7lrdKv822afW4w7I7aW9Dg/E5BHMbE2oxv7udmvai6LSOTz6hA1AlkeQ0xGpC08E3ksE
	cu4lRQCLWWI2VAOOqqoN7cYL9A+NLQdWos6nPX/oCTQMWrRC9FgsxI5TVEXE1g/M76XlIK
	rT3Eagsl5ks0WpQrGr8WO+dgnmPOy1Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796710752;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=U4Wsx0zjlkyGeVV36IKqEmJtkj2N7J0v+xv/kfq6WLM=;
	b=1kewC8m63+Qy0hy3h9BgWpcYAfVxC1DPxrKyEpzZc1pb4vxiYaHzhxDbG9eCg0gPUlhvxc
	yfmwmVfmw5DHC9Kl+dbUfYRqFJthXkuF7mXmGeFUP25f/YTZq/MFJ/WI8n5dgphrZ1XN1P
	RV7cvXQQRrKYNiZtAaLHS1nVZA7CMC4=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=DreS2liP;
	spf=pass (imf31.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.173 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b51389f58cso44135197b3.3
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 22:19:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796710751; x=1797315551; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U4Wsx0zjlkyGeVV36IKqEmJtkj2N7J0v+xv/kfq6WLM=;
        b=DreS2liPe2q30KjZfwlZcBYh1md+gk7GKf/r6vWw0zjZ9FTSp5+kCABgDV3jFASnPG
         N3znZ8eP0VuJhHWYV0KeMRU5AwjPHd64BtrveX0Yon7EKrIOxU/2mgEFt46TNX8IORyY
         YBkDpHCu54w8+70Jn7PbeMmxL1Y/7UR9uqCpM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710751; x=1797315551;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U4Wsx0zjlkyGeVV36IKqEmJtkj2N7J0v+xv/kfq6WLM=;
        b=11EvEY4fq22Mc++8NPW69ib8oHTRp8YPEEbv0RLgpY6SLjr+lN6sZOYu7DYPGMECfo
         oBPpSvay0NNCLPzZjCNLKKlM++KWk4xz9tC0k6I0LOkejdtBWhIqGP189JRaStUg+C7L
         ZhIxhV7ZWoWjaGbukLHUyHBlDMcNk8G9NHfk9oRUYstzIVRG0PtmSH9PFKU7lMIRhjDr
         GJAa/tmrmit3b12O/tzA7NFrRLdTZkz1CnmXPPK51DiLxXZLa1s2bRXDxzJpa/QpD185
         X0iCEKBNkkLuM0T3onZnAOZydP7Hfg20mMJv9Y6oG1Zezkt9ShhiadqG55J6e4zgYitz
         8UmQ==
X-Gm-Message-State: AB4q+uE++eYUvFX5ZIhAIRQjM3ZCn+mYoIjvLTshXJmtQdPwuoIUBwBX
	ei8/UWe3ZkEcnh3q0mLopzzyiqMwxX21pIeS5LEkuZzkwubG09TpKlEMk/SudG+RfkU=
X-Gm-Gg: AZFdTZdPrQrBv8K1a68xO7rAXlcMlFyzAIRnGGjz4t64v993x/fpol0byWdDjLqO4HQ
	Lqvljwpb0BGH7dDlGGQD+ZlM3/SPcU1s50QZ1WupUD/RLByOnjE7Q5/AEYfX+g0PFgyGzafozF4
	r3Qx3xlU5FDzuij/01GSzZeqM/nvItcZRdh4mwVvKqLGcK1OcNZ8gnqHZAQIdQrFywoMDe1NbGr
	8SEOBVCW8+ZctklhVsAJqIjRxDMas4OdQlqT9P3Iiqj8IclIr687rBtXZ5hpGwkBqtPfOHXXqpx
	GLZa8TwWM3cfadbfaOaNk+xghknYGwgTcAF0BAWgR6sei64v5YUurrHCB9DtoJfErK09kipti98
	J90slM6HvN05LMGocIEDCBZnUHBywW5jIlffWTQeNWn2OqXHP95hmFsiy3VaDfaeZCcXpBatLKE
	Aptw5szo+5rhP+gBx16T7SIz1HIZPSrx/pkCgCuxT2k8p5Cjmr1HJsP1pT2cF2/z/c/DPdg21T1
	m4wQflwgYLCgeOsjVv+ipCGrVx65b80GfxvV0WNsGAHfAlXYFISxuOwOHmhy/5GKpEbpkU38SH+
	2muXP+DS04syxqkPGdW+RoR0Nn4miB1JQg38leC+hccHgAmr6yxJzijehTWbp0lUOqL7M5siGgA
	r+BUyYJ30yoe2Q1xvEjBTSjOxbw0GOdB518q9tkKbROY55YXwOJkt7+dtfTWEH4vbPDJxa/xbKQ
	g9cjISlP34tAbFWtw9jpoZwS4DKvCvnDt7oChZ/QuOY6LBd99RtPdDUMgRCZVagDtH24uQlYJk6
	GnPSDe+IHqhCl200NB03XE=
X-Received: by 2002:a05:690c:6f82:b0:8b5:bc5c:4f8f with SMTP id 00721157ae682-8b660d4f4eamr48607287b3.48.1796710751377;
        Mon, 07 Dec 2026 22:19:11 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6608676d6sm56401167b3.12.2026.12.07.22.19.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:19:10 -0800 (PST)
Date: Mon, 07 Dec 2026 22:19:06 -0800
From: Chris Down <chris@chrisdown.name>
To: tarunsahu@google.com
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com,
	linux-kernel@vger.kernel.org, Zi Yan <ziy@nvidia.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>,
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>,
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
	Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org,
	Frank van der Linden <fvdl@google.com>, Rik van Riel <riel@surriel.com>
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
	non-CMA -> CMA migration)
In-Reply-To: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
Message-ID: <axehWlyhEJx5Qd2s@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 64D472000A
X-Rspam-User:
X-Stat-Signature: 17cmoysozmxzmgonkmnn3r5iqzgffk5k
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796710752-553606
X-HE-Meta: U2FsdGVkX19OGpoJIMOVNDsSDjmO5f2Emn7n0K9VgAuQhr8kOnBbY+bE0obDau1HPIxzaVJFqlaWgmfvXbCmqIx1tkZUwByLZwvD+EIYc4TF/kT68hN8Xvohy8PMk5TjUwKhgRZRuTxBvECd3VJa8QsT4izskTqHkESoNMGTK03wkBLAKN20N55R/49Enr1qUxXdNy0k5cC3/lUbIDzDk5NHvCVld7rBMBb39DrInLLR4WiUhX9X58ihVkcYlRKw2REWI8NXR/2Lb18eJb8gAWLsV2qmnlJqK6rBWw60meD5rWMXhNYYi3QxA6vbIdVMHEazBiAtbra8n0NdUCX5RqCbg+HFA3cZ+jOJ5m8SbJPFn4t9EtbeYotdXL21vZwXJmFJel7UeJE3beZmxzSkFNFDh4ywHLihCahkLGxrfgaXrlJYHCOG9YYHx8j+4Cpc/I1yzwrAq6G6b650UcE56zt+NLS4nw/zuq+3Nbc9ksoNXQVWkaBcvugQlRxhHW8+5IBXOJ+J5A8t5q8l4hRZgywusHfTBTwuk4STv3pl0hRJkJVFJqRTSi+OZREwzxvJtSGKNW+jFnH5k6UientNmT89nT+2WQtA6X6hxumWX8/Rjjd3dOcJ06oYoi0WTG1k/Bt8WESss3thYbq08a1XLMPU9qtOBn/G1k8YlfGRtw6jj1cACQaL5B+x02AhureqdwBg09g+9qP3zLrtpwdD7jCpsKU9V0wT1bIjcVMBQ/stSgaPam2qmX/m/OnirMLfUNbeBV0tMOmnQV47pzuiFOdwwTbQvY2o0MPgU1lZtglwuDU0I+8jjXxsnCBodI48AEW33Hjh37FEVlXPmrpmLa8ciDVbNKtQmNLQCVYedjyEnSGYeN4lj9dmZDwqwQ3RJVQhFdgenNA+Sim/JTmlDci6znBAJEr5+wiHCxYdQWfl9JtjoaU73sOnbj7EL1a510q3fTgbXmZOJzgdlF6
 5BpVTroQ
 J8KkFR2u6j7RwRQTZsz4AKRbIH+heTzNzzBKhjtWK8JYMcqPR55mlWkHpP6Smhgb9hkOrvz+a76D0Z4bdKMr4e3MJIZEUdJ1eqwDUbAKRgc64exY64a1yH6dPCMKScTtmao3kaFJNELjSQbWAXMAjTOgXo3YLuWMLKqJgcO/SFuDLhW7ViHwcS5YZfOX9WbKwG1pzJT173XnNJKJu4SCW2/0hWtVhQ3Up1u/P5ZebSKkdzeXnBS8wq7LnnDDFLFGgCQFBcGTetK9MLRA4thV1HCZ64iIbmR9toZhQhDtbBhHFMgmnCYJfNY/LokdpduaxnnqeysAxTyCqprN7MMuUJvpujmrHNJo9I5iqnuEm/oLATM1+cGnDFB19nFqZpp1SDkFYCWGbvUGwDsX8xGuCiSbO0G1RiRMZVmjQEgBbxkYmGdCJwIZ9v5pHhj2+jOSaBPlN6msDqdGuH7UrrKyoB8QK9qW9wPCH1aDGRFQFX0gjihgfIw6li6LpIylEjaet0bqhZIIXOgsTUjhKXVKthHsWWfM2aSjC0SlTfR5ObKOz/XwGnmosXijqUnGPkC4wDDHhBS7boUX/T6rk8V9vtXtUv2R2Gm1Y3IQ9IREacSlJFkPAtkavfsGA+rK7FOOB/MheyjiFLPkTZGiuYoQSZFf4H33nS6n6KVLdOOI74ImPG57kitKmxbDPONtkPLBriUdQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tarun,

(Tarun and I discussed this a little elsewhere, but also leaving some
breadcrumbs here to help future readers.)

tarunsahu@google.com writes:
>1. Are others seeing this in production or testing (either with small/
>   moderate CMA like 10% / 64 GiB or large CMA like 90% of RAM)?

We saw this in production at Meta in July [0], and in our case most of the
CMA in question belongs to KHO.

That was a 7.1-based kernel with KHO on by default booted with
hugetlb_cma=6G (these are relatively boring and have one NUMA node).

From what I saw it goes something like this:

KHO's scratch areas are MIGRATE_CMA and 2x the size of what the kernel has
allocated from memblock, which includes CMA areas (and before Mike's
3ac98437016c ("kho: fix bootmem sizing") anything allocated on a node was
counted twice, too). So on 64GiB hosts, which otherwise reserve about
1.4GiB at boot, I'd expect 4 x (1.4 + 6) = 29.6GiB of scratch. Tellingly
the reserved count in their boot Memory: line went from about 1.4GiB to
about 30.7GiB, which with the area itself is over half of the host.

Allocation failure warnings then went up several times over, and as you can
imagine we then turned KHO off. Most of the reports I've read are plain
exhaustion with CMA full as well, but at least one looks like your case in
GFP_ATOMIC:

    Node 0 Normal free:7306324kB ... inactive_file:38532644kB ... free_cma:7216116kB

Going by the code, with Mike's fix the 6GiB area would still add 12GiB of
bootmem, so I've posted an RFC which leaves hugetlb_cma out of the sizing
[1], though that only shrinks the problem.

[0]: https://lore.kernel.org/r/axTNg2I4HQ0QUmOm@chrisdown.name
[1]: https://lore.kernel.org/r/cover.1796592593.git.chris@chrisdown.name

