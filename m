Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7FA60606A336
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 04:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=DxbXgyQg
Received: by kanga.kvack.org (Postfix)
	id 1547C6B06D9; Wed,  9 Dec 2026 23:50:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0E0606B06DB; Wed,  9 Dec 2026 23:50:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC33B6B06DC; Wed,  9 Dec 2026 23:50:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id BF7326B06D9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:50:14 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 404801205EA
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:50:14 +0000 (UTC)
X-FDA: 85526846748.09.63DD534
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	by imf09.hostedemail.com (Postfix) with ESMTP id 70535140005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:50:12 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=DxbXgyQg;
	spf=pass (imf09.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.179 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796878212;
	b=Hd+cDr0t1y92s/vyhbWALAl3Ez7Pf+ZpH22YnHHJqZaCpFFZZzHdsJtXsKRRW2WMGd99DP
	q/SV8hn/eCE/cVeVjWGAOsTI9TMfIy43ShyFAj56CGA2tpijHjZVnxbBnin3tSUEW1XjWZ
	l13i7l8gfv14dOWaHmxSAXM5inkwA4o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796878212;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1ExiTz472zWHxkR2yWVNb6rGfoPM2XlRdCcTxNt6wGc=;
	b=CnhRVtSi4mvS2Nza3ai11dLrcUEOBCSPVa9q1OZBPT+kKtt/nTP8uEAbe5M2wBoergj5Qh
	0wDpmalPegVuA35qC6TS8r5aoQb26drHR/Ps6EKK5F4o6ycWNThJZ/ohBwa0nCF5R7CLgn
	D5NYCb8RTSBZCZhDVhlaMPKa07A43FQ=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=DxbXgyQg;
	spf=pass (imf09.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.179 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4cd576f2aso12223877b3.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 20:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796878211; x=1797483011; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1ExiTz472zWHxkR2yWVNb6rGfoPM2XlRdCcTxNt6wGc=;
        b=DxbXgyQg8o3MLBlVn3qTOfcqpTM5tSYeaLI8NK/+2KX2715AYwUA6RT1QolDZTeA1M
         JZyqCinvfXdPtX8Y2/pJ2HNPnnfVAQ/VQnQB18Owb973R6YRByebTvbJ7Tt5xcSAzbd6
         ZOMzV308tzN4ABaL9NsXgTRuMw8tDksxJXYy4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878211; x=1797483011;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ExiTz472zWHxkR2yWVNb6rGfoPM2XlRdCcTxNt6wGc=;
        b=IPjBq/VHVWDe0tnaRcFy27BNOmRhUvuoa1X9G1WiUl7r5TjHn4Guf8DxZPw1PR5BPa
         v15IMxDmZkqVDZ0nfUEtyxk3MNUWcUAvZqC0flxogLY3goSLCjwMAhUTCxTioiV4/hFq
         J1CZNSIjO7NjPXFnDDnesn7Er4kXWz0aA8CrQeFNO2wq/+3+PUd4w9ewsW9kyGLO/NKz
         4ghVfDrWkk07AQm4FI054Rf/WzIvBWsjhak0ylQUPhRg/o1z9tS+Tl206QBNzsfwlncK
         8wuE73pLoXTUAZwrf47Rq56ZmirR9ST+WcU7FS7eWWq+S8BxjTmCfhQFYeU72mwLMi5q
         8UEA==
X-Gm-Message-State: APuU4Z/eE4mbwnZNzaYlqGA6JdErwyHWJu+uS5leyY4cy7RcZHHVo8DL
	ZXSj5KsYt6sKBJIeFzrEv8NjKlibrZYGPprrLx2hnY7cDVNeZDS5MWBmJRTVhDeoEqQ=
X-Gm-Gg: AZFdTZcJAGbKSOXnJsrDzHMi9d0PQxMay7YNWZrvfH9dOLAUZnY/lfCmSVNVzsdkVzK
	B9zTVQpfZJLCW9bXJqhH4CXEVHMGXkYZN3CvunD1TScua5K7Uv7/nUk2epMlN0Uq2QHRVcbzltp
	OT2V4t+yNWEaQlkTIy03egnVgu7iuMOwoIKjVwcUKYYfTc48ckIrMzOHgT49mYD5XoYn3la+WdW
	A8CEYUz7PhsX2F9S7tGHraJr9Zbzu3OP3DvsBo5LG5tKJF4jrCoD8t3ahOXfhWJOkGcsEWOxu81
	EEGApumCZ/8RsdvgqnSZUGvnhTen4SWtcsFXKyzo9ehRH0D3ftSsocTe0UP8y90X6s0f46S6CTc
	LiQOjffiB5CwSP5a9LHCz67PpKgKWPNen3wmFfslmZxkbAYsk1Y65aCfUf0kGcsM7E+2WboDfvK
	8QXP+B6JOt0ZbUPuq3m1WADQu/tNjIud+O+EhrdutgDbETJ5huDzkFFhFpi2VcJNEQxsLUshvQ8
	4ANZjmr4IXY9CgHIZ3Z13NbX8hciiGp+4j/GEB1hanBmPhFKswodCRP33GqkzcpaiLJ1ljKcesz
	bxT9g46lUIr4b1CFLk1AjCMo408RZ8oPqFINghv/EGaCnVzCUqzE2ZWz/SYWNJekNufgnvQOu0t
	5tkR9+J7elk3Fp+EQ5S4JUT2O+e5OJMy/GiELUPbspJvqtKazLFpa4m5HrwNOdxAxg7OiokiEUs
	Cz6WhYQ+xHNvBJIkiv0fHz8KXz3OiA2VwNfCL8yLQWOsN8hU9Kq0XY9MfDM9DgBWzY0WtdWaKS2
	P+YltEhMf/KgLHz2Ok=
X-Received: by 2002:a05:690c:1b:b0:8b4:f24d:b702 with SMTP id 00721157ae682-8b735a45926mr28346877b3.10.1796878211455;
        Wed, 09 Dec 2026 20:50:11 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73664d889sm19666347b3.8.2026.12.09.20.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:50:10 -0800 (PST)
Date: Wed, 09 Dec 2026 23:50:06 -0500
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
 stable@vger.kernel.org
Subject: Re: [PATCH v6 3/8] sched/numa: scan read-only file mappings in
 tiering mode
In-Reply-To: <20261210022805.3519876-4-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-4-gourry@gourry.net>
Message-ID: <axovfphyWRymoKu_@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Rspamd-Queue-Id: 70535140005
X-Rspamd-Server: rspam03
X-Stat-Signature: jadjusorbc6hryfmqcdteci7mqyaxzkn
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796878212-711333
X-HE-Meta: U2FsdGVkX1/M75FSnp/m9XKN/dVbMUpmFMn2jlNutOdcWYXwHdUcgW821cKB1rg/xsVzLDsHCAggBHTbS1jp/rQV8XSL5RrbDvPOZLrIDkZzW5W3FTbFReMmLeKgUiymtotud9EKkptuEa1sBKn9A1HhSlSh0l7EyP77TuR3oDNE7mcuBdjePRSdXg+hej0nE0mZ0yQqGNgAAGItUeqVyEzAKLFXx6K3jvdKQUoqsK3lDRp+Nk4HUczraQoLgVyWe5jBq3D4oq16sM4Z76a7ZvHhWxpPDRnSqrXeMP/X5dYWtSbghxzJly2cIrjh6o2nTnotw5cSKf3uKhsmuw4qEBTjjjrleZjCxkCfRBspWCYUSh2RBkAm41/I3HlGQRlVuYCksuFInX/usMEaaV8mMtTTrRjRZC1eRqckMeMUfbvsQ3JidxLvJzMm2zPxQCpE40sgEOg+1WGcC42JW9vBByJORAYLSmO+jW4Q9uKRDtn9oL/Tuc6OpB68ko6XJ3AoWrfknFzU/DfTJjugPNmlRt/cDu9jy4QCNDk8s/Fr5RJezzTs1ff5c89DrtS+Pi7di8LnT4npF8L6zSxElO1LbVacgbW7zK5TVmgM4pWK5PxZM/MC1iNO0wjLI5YUSFkYWsYWJip5tdcfo0DhYRlqTQ7gJ1xXt0gjUTplxibcmL7/fSo4kPHGK0M6NLwhDx0IdoAaIg0+q+d1lURZEE4xY+yrGe19Vtyytn4OJm6nH5LSE8G7g95zdtE6IVLw1CkDnazWXOs6pU8q7DpLbLSI+J+Fuhvifl6HuyElRQ2hwsUe1P2SLYd2qiq+P5y6cmRf6BwS2YGasbs/VBWkGWdamqsecVadeq6w+VezlU3aowtiiUE5CYK5blbQsE2i+M2l5RvtdeWWb0JoThrb9sJXULyTdf+8LuMAkqIZ/AWo1bWLSkMVxoK5YFXFhTYk/YqQyePZ4o9uxOHON7MuEty
 01Wz8SJ0
 dH1CUzBfe1qA6RkkhQIz3TbLSG6LvjSXPCdmEMQareSwF2SffMlUgvDe9g973OJpHL7gQe+qVb4/5+rEJ9Ad4MfuVlvJILdYAXWh8FUpqQqKbKUTRDm5ZWRYpczf3/blAZc5NRKtPxtHgBAhFBMep8E66iLcng7RjmYqDrmBXQtYQnpbfptCLYW2htHY4Kn9lM0b6E9b8FNcK8DsPZecFOAJ2FPk04rICnJtLNs9wM1BMuWdyDW2C2ZVmBVxZhYtR4ABkMm6QG44FvZ7bCN8x0GXIRZe5CjckZWC3wYGvXnxSQhO1MnYr87HYrGGt/dzRwc6+/ublLgtNxhl4BcN/aWIwHSxQLnYU3YNj2NqRdYKRF9b8haV/3XJcy+1MH+vdfIHuRatgRLEEcJJaM8cLRbPSSkSQQk6tFc/wiPafl+MEUf8STku++W1O/g8YYgBagmbNwoG+ZzUXJZFqX00yY5EQSNqLxTgLnc3ga5eQ0KzXlYxcFv8k5BSQj0NJyoSIrxs95SdBS5OGY+wTxr82wzAr0hShysWxhqfic0zySw4pFIQ99f2m7XKylJyAXlqkSnJb/kQrIK3bEH4CP4A7JhNRT8CS6NfezO/DkERQDtpwx0Y32prNbWRa8susStZKwlyK9Uj40iiZIIop9W1yTrlSLxGGjGpHnYNLakeJfBLvfo+ZmuDWIxbsHXJ/qejUgrmb/9nNNpwiKCIcrPOkbHGuDkOY88O/CYqO2Gf/jabGQ3BK7mI+bSY8rvn8+JQ57JaSi1y7BFvIkz3k08Re1Uv0xbAQye+KZrKARg6msTg6J20PgmQZY4n5OQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gregory,

Thanks, I've verified affected pages now get promoted.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris

