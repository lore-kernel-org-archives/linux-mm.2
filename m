Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F21B9606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 04:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=K5UtQxn3
Received: by kanga.kvack.org (Postfix)
	id F125C6B06D7; Wed,  9 Dec 2026 23:50:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE9846B06D9; Wed,  9 Dec 2026 23:50:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD8B86B06DA; Wed,  9 Dec 2026 23:50:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B323D6B06D7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:50:11 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2B17BA81FD
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:50:11 +0000 (UTC)
X-FDA: 85526846622.26.326910D
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	by imf05.hostedemail.com (Postfix) with ESMTP id 3D65610000A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:50:09 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=K5UtQxn3;
	spf=pass (imf05.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.171 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796878209;
	b=t7lJyzJfh2JFvOlT3swtN0hRa2g+v6MKNAvAPn+3a1ANFrTpkXvZaGpR0Htkc+W9rvUsb7
	d9NLHVIckIGdK0KJno6+B6VEHcpzIV0OqaeKzXK9HqVVbdZMTJ+s+frVJZAvkUCaVjNISp
	4pqNlt5BOUkSbSGlLNcdmaRyHZRDEBQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796878209;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0KaLC4XiQQRs0N3kR5mkCu+QSIiS2DPpcXcK4DirFx0=;
	b=Nzw43ADvo42B1eaFdmlecM3/7USxVN7fn+EgRSYH58oBu+FtSTRJW8ehIE46qT+OZIDDwa
	XkQJwlGCf3Zv5UfR97UfLhHWkOq+P9lBsNPHxg+NxvH2ET11WpMvqV3xR2vBJhlEnBY2IY
	unRwr0jRzeRkK4ntYCoVHKnBzB/qVqQ=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=K5UtQxn3;
	spf=pass (imf05.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.171 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b360828905so2075977b3.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 20:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796878208; x=1797483008; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0KaLC4XiQQRs0N3kR5mkCu+QSIiS2DPpcXcK4DirFx0=;
        b=K5UtQxn31oJtOcvYuI83Xbi9oTwijx4yw/PQQAlT4NVlsxyQp+r9iXCOLjmAjJ8dUt
         dHMdcxepnsRfLZKIEp56YUdkDwIZdy/xeRe7otjOAr0ahwUy9gkn5HFotWz0PEKk7Mb5
         z2+o0iDU62kSkJTdKB6K8gZR00tXI65Xv/JeE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878208; x=1797483008;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0KaLC4XiQQRs0N3kR5mkCu+QSIiS2DPpcXcK4DirFx0=;
        b=fvO1blZc6lWvZg+4LZxSjsg4tIonDRp+juaaS0fDaGX51jidxsv1c0nL8upg7ui8lC
         eqqwWONS7TaMZmv2ZWjyC3ITy/vT79cK+r448Cz37SNbHny5VLkqa8lf8900qdZpVJsA
         0uePLNMyUNZM+gRbV4uKf0gwuh65uRP0o6qmQ87226AK2KZawNIjeL4gs3seOX37e815
         WTFPbTtZrvoGZflFLVgJZtVSrgCsr+49RkJEQNZ5Vuk9di7Y2TgluBX8nKc+RSAdw0Iu
         BBb9tzHl8Fu9IEpz6dyhsn5eZcQia52K63vbaS1ZKMdS+n5BirikC7+2Lu6RihhonAhq
         QpCg==
X-Gm-Message-State: APuU4Z8DqQDaAsPFtg9ObleF+cfDnzvYdQwr1QKpSFOnP8LPEwjj59j+
	DHhPhci5imctscEl2AD0UKJmmE82//QtKKpqd+aea2pFNoJnwCwE50MotxprOjbhO3E=
X-Gm-Gg: AZFdTZc+cbWEqcZ263z1Agsadm0ROqsKPlOBzaCuTCaSimbpaCUJu68ojiFuP3rYPvQ
	IcGGKGS++uA0QQ6cOK+gAadODk/q0E7ROQ7cgrYFag7PQDZQ/34Yvv4/JFYnFLpi6qdIwnhCobf
	lVPdZQkHO0AEkI6ugHeGAoP92fJN/PSU7yPbEFF94r6lp7LCl5ZzSznlC9n8//0DRJyWzajvMYX
	OgkjlyYhUvN+jWSd13FF3yzJNLefnZQWFon5uWsAlmzvJ6NT4ydKI/TL8Fa3JpOW/L4Jd3pSQ7y
	gEEeYG3ujxWlknL5+HxduoIdf24FwaJd7wZU4Z/pbals2aEb48kHv+KXVyvGd0mzYiEX472AVdR
	Z4nOvb+87ob15p0sb+wCsOjI1cvOZ44ly+J1iogH0CncJGsjPmNbq1IzJb86U/gh0CgAn6ZsfzZ
	fkxH/YJtiifLtd796gdn9VO+eTH+5e0PoPxVwfOQlze5q/kOUeg21Vtvc1SF65jmNPNa2SP9mId
	KLJNy9WoHKY07/oHPKMs3fneJopIh+Ei1C6CgnG45E9FQSoXQaY+lygJfaXx62ankv6vn10/2H7
	7RbaGSWpMUgN3XBDxQ7pvXEhf9/qzVfWtKbOeEN+dg8zS7/6q8dD8ZOSA1BddOnuTPWspO17d3u
	TDe1CkEzwFTebQbp/wh9NFU6IX8PL9nCSTTF/w117O2C6gBGQj/LBKYu2efLiC4R3AVIjKQDhah
	gQupDjcVGjw/kfriiI9duwnLx+RRpxLO9nwVc9BIvyaa09/lahHnc9lKQ655xlgOJldjm4xN4LB
	Gx7aeEccqJY9IxIoyPdVIpoVHlG9EzgrMj5NrqMkA==
X-Received: by 2002:a05:690c:dc8:b0:8b3:a12:2 with SMTP id 00721157ae682-8b735a974e2mr20080947b3.32.1796878208098;
        Wed, 09 Dec 2026 20:50:08 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736675752sm19876687b3.16.2026.12.09.20.50.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:50:06 -0800 (PST)
Date: Wed, 09 Dec 2026 23:50:03 -0500
From: Chris Down <chris@chrisdown.name>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com,
 david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
 mhocko@suse.com, mingo@redhat.com, peterz@infradead.org,
 juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, ziy@nvidia.com,
 baolin.wang@linux.alibaba.com, nico.pache@linux.dev, ryan.roberts@arm.com,
 dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev,
 usama.arif@linux.dev, kas@kernel.org, akpm@linux-foundation.org,
 joshua.hahnjy@gmail.com, rakie.kim@sk.com, ying.huang@linux.alibaba.com,
 matthew.brost@intel.com, byungchul@sk.com, apopple@nvidia.com,
 ljs@kernel.org, surenb@google.com, shakeel.butt@linux.dev, pfalcato@suse.de,
 jannh@google.com, shy828301@gmail.com, hannes@cmpxchg.org,
 yu.c.chen@intel.com, yujie.liu@intel.com, raghavendra.kt@amd.com,
 stable@vger.kernel.org, Bharata B Rao <bharata@amd.com>
Subject: Re: [PATCH v6 2/8] mm: allow shared folios to be promoted to a fast
 tier
In-Reply-To: <20261210022805.3519876-3-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-3-gourry@gourry.net>
Message-ID: <axove9lQII8aWve-@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Rspamd-Queue-Id: 3D65610000A
X-Rspamd-Server: rspam03
X-Stat-Signature: gx599mbpihbzpd83j6t73ykqgpahxc8z
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796878209-140630
X-HE-Meta: U2FsdGVkX18HwTcoSwUsOkjmtQKMbmBpj4EdPCmsOAe7dUDayQD8oJ0Bevi7QlOlGUzyqmYgTNeBgt1UyXp1WWNz00MWbSnqHWKZmRKIDCa1MXWvqfEiypyAYnc3ssjMxdcky7BLQuSm5cCqmbTIEw9yf/yhPoXx6o3gDsJry9EfQqT1v9zLsM3VxZ1XLuRTP6qKmVgfjCOmWhUEg7QHkPAD8c0zKXWaahEim6UZSXci82KUeU2s5a2/Ci4A1+9cu77X1TdmeFGoIvy4nwKg2SnjHzC6JZCJHWtriQsjBRC2IkBTWFgVDix6CduHHoMilAb9HI9OlrLS93FPxsOutAoTs4qeRO3UU1jSiZjUI0xSZV8f87BGgupXpPlJ5DgvJ6Ul87a/hv8gpyJu3OicLQU04vyqyUsLGTLDN1TqrZ6zEp2Kh8sF0oPV8OELWCcnIVnfIyZD1T5HKcE/m+wizFWFxT+vgq2mwXkAlAvl7HvjTNTlhEC/zSwiPkAdd+L3I8Httn5GSD7IxkVhqXkoJy6dS5Nfygz1mwg0dLIxt+jv3bnOUMHyDFo1jBFKy1J9Vk9ifcjKkmWz4vFYIzuD0gakejWKOXCnvIBKFRA8paeNj/YYSpfQ90B9iDNejEyToPYtA+CTTy5lbNsNv4qenTqFGcJc0Jusw+Hf8XcZ9ZF+jLR+Fq2uJceFxSZhcSWW3098Cl08G/XfZb+7TIA8TxTgSpVZfsbWmDUPhGwzloaurrsNd2NYA5nrTlIKW0czeBd0ExB/M7cvxmabcPJP+ajZhwN5WPP5omNajrPukFM12hI6OHhwZOxFbpndpgnfXRlgahZvBAc2PSHj4awGVLth7pw2M12UH5aVfL4wX2KIAEt7c2JzfniPs9x4qtbc/Qr7zPt+kxTM5DCWYj0tOnMtiP7me81PFqTjagKAvrXiXEcgVhEJY/4RS70mp5zN9AN2oxpW3XbV09WuVht
 zK6ApJfX
 19qW2c7rDVwIrqO6P3RGAkrlY1Slxnj479UuZy00Ur/XQ0OxFiMhUI5b8veM9Pseyn4F0lKPF42yAcaqYAQz3pl0Feaj+2krP82MHM4UcdkyYdTEt51sPUVyfIgllSA2bIJKcf7WXe9i1w9ZuI0Xb1nH+OGjvry31wtLbIsxh+80wPsaX6JvVbfyrN3iF0JVI+lr1laYLA3Wj0YNMHxVpggKd4UZBILtPBiMguaZf5zPL1MSUJeKf8yGpmALzeDaJw2Qaq7HnCGsNHXdpGV2IfuLfLBvGi+0hEE9MsItPsvBaWup7N4O937uL6HkCv9bfci6sCKAr0ibxECBnvfhWxj+DJT6X+kMjSf3ZbBHxOVfzcCzxZnGmMgK4k6WgFmxZGsMPhQcxh1GJslf6OR6kI1AqILAkW3xkrxAWIy4oK8EMpKEEJyXQDCEYrAKWody5o+yNnipGNFhMhOGwQx16LfgOzoBbiGG5Dww6OUWVohnh3sxwf4qSojS1yPROm4aO132jw4n/z5VzTedeJPfb5RXrhxf38AQLLQDaAWZSRKlhpaKJU75/NRq0PEOpvXprKKTo7P0UM8ZaF17ysk0o9ZTFip+Uawom9LalVdZCj4TJMWmqH7KCbRWzEORVf8f3rP8bVK4Hu57Od/jFglVRflLyZ0gq+rmF3srhTwDfo/nGrkWftkk84R11cOV+iXR/OIjP/6YwNK/naqp1a2PIPgD3EuC6m+Fw9TmKmITkgZa8dOx1X4c+K6LfIpymDckxlBmFGMbSc3VNcxrhc1gGYXJhJLcsuEpyyB921xxH+JvJrFXUFhu4r9wtEA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gregory,

Thanks, I've verified that private anonymous memory on the slow tier that
is still shared with a forked child now gets promoted nicely.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris

