Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 049C1606A32F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ra5ubg6S
Received: by kanga.kvack.org (Postfix)
	id 20B406B00EF; Fri,  4 Dec 2026 05:38:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E2D76B05B7; Fri,  4 Dec 2026 05:38:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0ABCD6B05B8; Fri,  4 Dec 2026 05:38:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D026B6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:38:03 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5A58E4033C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:38:03 +0000 (UTC)
X-FDA: 85505950446.10.415AA8E
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	by imf16.hostedemail.com (Postfix) with ESMTP id 6E9F118000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:38:01 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Ra5ubg6S;
	spf=pass (imf16.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796380681;
	b=sQ383tFZ7w7mimn+8vxxCiRpXfxU7x4ur6a/0hRXTGq8M8QD/9Mg8ByhjJDm6KBGYWjK8u
	z3VO9Uh60MGnkcPrG7GHGghFh9AZ4KiL8hAf8aYyxNB6qnJkSe82CuvtN5QgQa3doM5bLD
	VFfnai0nmXHj19eb0t1opBTG7BbEmvA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796380681;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TYpzny5O/2Wg+6RlItAdRD4jM2Y8tH3y8Y7nT+v519Q=;
	b=49wl3C38ZD5CwAf/OQqHXmHBz7/DQO9CTVAZyy8kfHeh8PQGlS8p+npTr6QG6B6Xszbfg/
	puevidWQ/MZQM36QkkiVwd5HK12zoZkZCGGMOrMu4LEQViSvpem33Zq60HZ+Keztd3EuTx
	zMGS8iJ+eDGi1Fi5UIhXIN7UEjXAP5E=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Ra5ubg6S;
	spf=pass (imf16.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so4616645e9.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 02:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380680; x=1796985480; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TYpzny5O/2Wg+6RlItAdRD4jM2Y8tH3y8Y7nT+v519Q=;
        b=Ra5ubg6SsbtUuRuUJnNeuXsnZicuW8u92JHdUx73KBejEnY0OvB2CBxkKO2+4CYbQj
         LK5e+jrD3t+MkeT3u5pd3CUHdiykiy1rhpvJhbMxkIM8+38mfSQGNgeaJV2R1Qzr0xiA
         WgY1DMzqB/ShBS+YNabYKZUmHtWeGacz8K+WTFrdDHZcutJ7JxQQCeYiJXLwhSSvShym
         auaOquqKBybWxnX+cPuUpBxPOty7yDEJzh3T+MU+UCLMG8+mbkWmxBY87qqnZERtQYr8
         cZh+WYvesODo9FJWoqaoDke+OO0IPa8BfEMHgBBp3wcCK39RSTnnCxGTYshLO/92ktP6
         HIhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380680; x=1796985480;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TYpzny5O/2Wg+6RlItAdRD4jM2Y8tH3y8Y7nT+v519Q=;
        b=A0V4dCC0mPIhH1I/IC2/2+l4XGnUc48i54uemLoSQUoRANtov+Lq8VayiI34nMR4HU
         mSVRyFJl4wdfTBFre/ODff6MXJz9TQsxV62fnDJvKz1AJdyCL41Nltt4gZAETj5fjOJP
         faqYBS6s2sgpaSRaHL+hh7NHyiMbIx3ei1asUu692NEilPtoz6U5zfUgl9Qjf/4k331U
         StMRbQMrFb8Oyf2CqpSnhw+Yyk255x0sKb8L6hMLxbvSWg505Gsm7ZvJ2jdEb9DZ3U+S
         x9jMnkOgQj5CZjj/Pqbj8OImdxzeIh1Vb97H0+No08XX1nwVQx5oQ56rVbLm3jvWgQOP
         sfhw==
X-Gm-Message-State: APuU4Z//JQOcMIgNcuJzi+s7zOe5k9KhdgSGiM6ehE10kGxbN2cKneB3
	zW52iIbZroGjBLD5Ud+j16lejy/vzdJMxJCEdO7jXqwF305jJSJM8IQc
X-Gm-Gg: AZFdTZcvIoKafszr0wNPAg0CQxz2SMNOy1LmirFq/LKMtYS+r23vr3ElD8KDFgue5c6
	T6muFGAqIX9Zf18BoPI5oW98bL5bIALAEnm6GFt+62A9OWiZrUgbK3/mB6yhp90I7h+X1h5nH7o
	ryUuVwEqhFUQHhGz7YqE7tfaSynZ4uMzQxZ711eSaSYbzDlh+3RNV4PX424q0VdgE/7FwtAiKV4
	VzzkZ7axCqW4qooRukgUK3WRlafFt6CPXALp+t6Ej5eiSwwUJdDarzy4kEAnoKR+uIeDbtrvGgJ
	F832i8NMEK2E7pYBNMSPTo90iiznqbwuyXTgA722ygjJygD+dSDiM5iCQ5DMrT1nCY/et9ReypV
	5+H7NB+EWMEkvXJXfJUbSF5oKU/GZjxY0h3SWwNDp22d/aGL7w8gNhjgfAn6NN6LpU/HtX/m+CR
	m+bozua/IJs29lg3Hw00vT8XBIzp+8/WDGe/Sx8BGtOYpYo6e03seekMtIxVap09+xzHd07gYsJ
	RmrL6AlMiX+nI04q999BoNEbGs6Jk2HNQKl0EXH3cBQiGaQMvMRnpDdMJPk3hcuz5uCtt/X11Jl
	iyv2+8F79J0SEnEB+L7zehXQIhhDVu3SAcKgiwmnxCjhfN/x8Wh/en4E+hDG6mojrz0Vr4DFgc6
	J1A==
X-Received: by 2002:a05:600c:3f10:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bbeb60246fmr32423415e9.0.1796380679893;
        Fri, 04 Dec 2026 02:37:59 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435d9e6sm4267071f8f.48.2026.12.04.02.37.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:37:59 -0800 (PST)
Message-ID: <18d128f6-de1a-49da-8545-f8c8ee6d5818@gmail.com>
Date: Fri, 4 Dec 2026 11:37:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 07/35] mm/hugetlb: always mark new page cache folios
 migratable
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
 stable@vger.kernel.org
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-7-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-7-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6E9F118000C
X-Rspam-User:
X-Stat-Signature: g5f4o7rrghistgwmm5s1nhpj6jnqrz85
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796380681-362410
X-HE-Meta: U2FsdGVkX18Wt/TpLJrUH4bq0hkyUq9tx9SAVgCcDiaql3fBO0OeYWk/8T2wsXyAxpLkXrAmrtnOCa2989eY6RFROzZxYeXDhO+hmDxCyl8aKZzWJsuL9V4R6snfzXdz/yGBfTzqiXodZZHSvq48KTMN8kC1jq4zZHlhC6SJtqK4byH6qKMXWrS6iCvTt+CQiI4GpEiaA7btMPnYHhZbk9kjYyBMfibfrIsE1Q/LOuxzxBHAzVOhWabgcp+TbAzqbkMY1+3MLcUX4U8BIjo+hta5LaDOhnhrnF4/AVG8pwc/RKPACK++AsR+q+p4iE2QY78zgRTM3tc7YvHF/mXXA8cAxDDpqZT+XIraDFdbp0VU04EUDR23rEe9JqB/BCokajJFXP5siORv0GguhlXRvKPrtCnnVRzx1kemwYaPxNB62S/43SUd3Y6fnw739/veI5/P86faBp8tfQdt1pBNHJn+icwBLD4VKJEUHnotK8L3dIw9+B7zYfwcaGicv9rIZ48cIPXU6m3ZxdlkEhExTl9Wu733TFtzDp5YoHzRA9UPBjWAq9sVz2kaN9aIFC+BCeRbzWDrYIfKBOExatXSpcpCbw2izINUXWFWb21oGzJr7ZGDUbDIiHnrGgwLqr6zz2EKIFybplTfsVW7uvhOSvSq5LWgFT1qLF6S8iWDtC6okYNBlAxiA9U+87x/mU8KhR2jGSyZ/FmL5PZXuOchoC3mfqkQq4D3GZ/YU81saTwXmTqlvPqUt/biiTH5hlNI5eRea4PkYU9/GbNuW8+q/OIb4Hg/juy7GbeCwVzid1WlnHGD2xBoMCX1eY7NOLNJfULsNcsp1kpI/M8cx9N0xm+LYvz9gfaqLK0yDeyIEmPycTaEdURrgKfRdn+CR9ssyOsWakQpJOsCQXjx4+/zNQKyZgfqwC4dOmydtNaBDzWSSSEeNZ1fYGymOYSkoR/d1zAqP6zJPoZlzuGuXfb
 SEsXetup
 qnIlNitG3+QpfZTxxKPIV04gCYA3JLC0ITdPm+DzCKmfKz2a9iOlj16Rc63ZuHhwCPu8REkgK/ikgj0RUOR2FiyQbCVbXkEKsgK6JoBIoHm27WyzM0fLvXTGYV54RsPWDzSeew0sT4y0CCmRj4liYp88yRvJU5uGGaGtm7pELwCrIkz6EbBULldg14N5LILh1cd60twKE7Kwkikm6mgPtBIg5T9lcqp6gLlrNV3CaEoP4OSjM77Ci9C607TVHXsVh/hom4KvtoBsp207RNbFp4Lg1bHFWqlRfLJRjP4xK1euLrEAofUHfiZhue/WPdKbKIU2vJSz/5zxFX0hzH8Mi8nVAAVsr65TawTM7LOn1YfwVuz5HjvSO6g+Cxqcyxu9sKSy+YawpMLJqr4iU19/iPCnZJ+RzV4YuVmOCs+ikG704he0XweG03bOqQlTExB3iZTCXV9Lcd7ZIdiuim93w9PrxePLKGIHZjLwwfMOTf3TzMCeQjDDEwzr/Zs77OMz5I8FlDdqeXg5PDts2KEuKfZRmbrxcN35A9RUiMlxyjMJSYK4CR4SCuAuPmkfF1v+0mNqsCxfKhj8BvadMcGurZHZVN1gdXs5ip8Owue9xL8kPjvG8TwLiuGqjQq3krw6MjIDldGGrFZ48VlpO5sKkpbD82VivCmzLDGRfYfsVF5woloQbqGIbAW1F7hQvpO2N0iRg6tERq1oAH1FPKQpYPsnKth8PGnTe5WB8IJ982e0qpHJP0twDqlKK9Fr1su3nPZvaodut3QeE5hCm64/rRxlFjg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> hugetlb_no_page() and hugetlb_mfill_atomic_pte() only set
> hugetlb_migratable for a new folio once they installed the PTE.
> 
> If they back out after adding the new folio to the page cache, for
> example because the PTE changed or is no longer empty, the folio will
> stay in the page cache without the migratable flag set.
> 
> Later faults will find it as an existing folio and never reset the flag.
> Such a folio can never be isolated for migration, which breaks memory
> offlining, alloc_contig_range(), longterm pinning and memory failure
> handling.
> 
> Worse, if the folio is not longterm pinnable, because it resides in
> ZONE_MOVABLE or CMA, memfd_pin_folios() and the longterm GUP path retry
> forever on -EAGAIN. memfd_pin_folios() cannot even be killed, which will
> be fixed independently.
> 
> Let's fix it by setting hugetlb folios migratable whenever (1) a new
> anon folio gets mapped; or (2) a new folio was added to the page cache,
> like hugetlbfs_fallocate() already does.
> 
> This has low urgency.
> 
> Fixes: cb6acd01e2e4 ("hugetlbfs: fix races and page leaks during migration")
> Cc: stable@vger.kernel.org
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

