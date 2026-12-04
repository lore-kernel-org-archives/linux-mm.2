Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9EDD4606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:49:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fhdkr5dP
Received: by kanga.kvack.org (Postfix)
	id A6E776B05B1; Fri,  4 Dec 2026 06:49:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A1F736B05B3; Fri,  4 Dec 2026 06:49:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 90DF36B05B4; Fri,  4 Dec 2026 06:49:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5C2B96B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:49:15 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2391F40386
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:49:13 +0000 (UTC)
X-FDA: 85506129786.26.91EC242
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	by imf20.hostedemail.com (Postfix) with ESMTP id 42ACA1C0007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:49:11 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fhdkr5dP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.49 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796384951;
	b=GTDuMQlZKPRwhV0VW5x1I1EHQ8xC4A2HNNNtuws2C1TJ+tbC90QAtjhtwb0QNn95064Lbk
	y0eheeUf4mKGMB6T8AMW+5da54sC/CER5Tw5Qd+MomzdIsBWU+SASXUAFN46mNjtJDzPIl
	III1TRmRNsUMManXDpCYPMlsZbOS5XY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796384951;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+68bfPZNSBM0lDhOU40By2g0STDvJj8CefcNMk5wE1M=;
	b=e1UismZBjL3zsMhNWY2wJD3UCYpnOxIl5o5Ou7slcP3pJm7yxMJUIdqIdUotEUnLgECD5d
	wyRMV4qWU/njukkMeg7K2LD2k+VEHOH82lwjcgSR9hh0td+3V5OnIZJmjYn6xlYnhmIeBO
	HjnTx/VWr9rUIH2hjrcqbT7ni9vw2mQ=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fhdkr5dP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.49 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso359435f8f.2
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 03:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796384950; x=1796989750; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+68bfPZNSBM0lDhOU40By2g0STDvJj8CefcNMk5wE1M=;
        b=fhdkr5dP5aX5fVNllFH0PEMBBumOofoET6vU5zA2HOy3sC4Rk3vDhVcmpnjzdVGKY0
         EaInlleplpXoqmDaSCEAC3yaSm8hUgRKXUZ7lD558w1jp5d9d92Jp2jlmJnRpviVT+Sl
         EWaMrIYSHhFhuLjhSKXMyCuCwziDkiFN8TE8X13Suv0yCikmCmboRhne3A7pby79in6f
         QQPtzb9uCNjFI1go8vph6SPjfESvzIk/ZYUN9IXhPyJ3qkLayhPJuVAcrNGGj1MKiWey
         Dd4GYWkvT681VFL3bh9tI38QAgJpnRISWmGW4BaghCGmo+M0CSGX1EZdqPRfwDazwh+t
         hjBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384950; x=1796989750;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+68bfPZNSBM0lDhOU40By2g0STDvJj8CefcNMk5wE1M=;
        b=pJi32P+WkKa2A4Yb4CrDu+7F7Y9yVRQccj1PldOleKSvsqTN4KZrdKIjKLH+9qFzuu
         ith65vfJWBppuk4lLkIabOru1NtQeaGEpklsK1FyySeUJ2XMh264wtfN+QvR2TfoOT7U
         cVGW+gSoqv2jmCbTR0wumiPgkuoTH9BJrtoQrKrXVyC3w2PF9THojR5Fu4+Xuf4bqVqV
         VBHFB4iPC924V0Fi7FlcRKhgXwMRl826bG5Ff5r6kPWKXGlhaopW1UXWhYIW62gx8aiE
         sqyVqrUfjBQWL2sSi24OWzsgEKFOiMLlT4ZMM5AB2hJgsX10t392QhSlYWzEsVEEPxr/
         4/Lg==
X-Gm-Message-State: APuU4Z/lbsu7+iDnSIA4KrAskHS+/dfd07QmYb5qkclVOAutTBCucVNw
	7SzxilK0qrvvzhNVhgPmUe+x/5wXRtt0aqLaMmqMmjGpe07HWH19M27U
X-Gm-Gg: AZFdTZeFYDqGJejPVR5QJEhbGN+V7P/tEQ9LXS+aCFpIm/4a5uNaRBU0pIlhCZMT1jP
	eeddSAPCeY4SkadwltE5gYPKbFIRdpocc8swvRaY8UfLIlw0rpJI5E00BQt/JCTF9RQWK++4UYx
	nl4qb+8oPnoHMYyOpKsfaXTBrQSs2DBlX8AuVwyvSHJ1BDocLdd8YXBWv0hnkjh2zLRxi+EbrHy
	CKv+gzoW9imMxHR2GhA6BWLvJFwZM95NRJP7R/71UJ82vWD2WCCFC2T2P7vM0n2M+fd1R8jApcY
	lI46vOT6xXSs5Ih7PcgR08cwaFq7zIDKtg0LG+EHrir79mLKYLSnGDAgYbIWl5m1KGmAf6VL0DQ
	IOCnC5rBIc6tELBInslD9up0XRhKjXkXDqhhE1NNQXTJlRTIlRalILin8zQ1eim2ymUa2ADlGR9
	q0shexDT/yIb2wjCNnBpn0KprOnb/0xZ5AO2Ug4bYsIsjIoporzSwPeoe38N3r1en523MQW5RGl
	igyUol1cQybPzvhyWPP58Irp9tuR9gO9bXlQhwqdY1rfDRihBi79NKHA0MZtrsDZvwxw3+jCaeb
	JgslF4lUXG9Hafx8tLjI7EPmV15qZbDizExUiVfM890QobKXuBVYpzkN
X-Received: by 2002:a05:6000:1884:b0:4a8:647c:f965 with SMTP id ffacd0b85a97d-4d1ea887511mr3941874f8f.41.1796384949666;
        Fri, 04 Dec 2026 03:49:09 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm4827470f8f.7.2026.12.04.03.49.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:49:09 -0800 (PST)
Message-ID: <837b6aff-4a85-403e-a271-45f2da9bdeeb@gmail.com>
Date: Fri, 4 Dec 2026 12:49:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 31/35] mm/hugetlb: count migration entries at fork and
 unmap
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
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-31-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-31-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: fabppot6qg9jgrtaufxtkz645zsypos5
X-Rspamd-Queue-Id: 42ACA1C0007
X-HE-Tag: 1796384951-503654
X-HE-Meta: U2FsdGVkX1+OaRTMHXXsOES1xy01pTZpj8cbBgICwC8/3E6mN/oSEdG1f4nKfioXS/8IJbt7RfjqT3+pFr8syXD72bDAc9n8n7EOZi6CPrjbmPUdEC/WNtMVHZNGinSCRciO0rQ14GsPt9sKI9FjEzukgWXWa6NY97DCqFpSTOwZDiWiUraQaf51x355UFOBffI8VBlKl3uFkTTSYnBu3JK8DKYSnc7N/zRHrnytKgg16zlnlD+nwxJgSSfTvYXQ5zBQD1kLSH2QXv1JUSKL48V/jnmmrNdZSmtPR4J47AkCLG4LeAOB9nhSYl4g/UhBWVwBAhYrofrYFVQyQp4A0gqMX9rT4y2mpyhJWlpxK6yWL2M9fUKNImoZclwrDzISdMn6nG+I6ddDfMJ41J5qjFUlfJnFlpHEWTkgSjOm8v4M+sn0/YnLSSM7FI4PP8z01v78PjfoOJwhwX5NU5JuuqPPqUML3DgBkXhVDD4L0YTCJ0LLFqRT4OfCoG3vSGXk8oWdaxRwuUg/OOApbHfNd0D8DIoHhciQtgwZq739S/9ZIOGeh5LlLCKCVRrA0+6eTEk7ByHmGdOaiLCpe/Dn++X2XlyDv9dgp8Q+++V/o90cML21BbocYhIhhZedn9Fnx7Qe7l8hdqrR2CLQT6nwCa6puM3qB5d8XhYL0AicDL0TJJxegQLB1FxIyPS+eM/1rKIAcZJvxX8ieajmxrewD4R5YHL6NgibLqL8iKIvQAs9s2lCmFq8Enz9E/panxLg/VPLDBCeMj0YZhp11RafScsweBgDs1atyEI5PoI4GpjtAQhiiDlp1JPfdJC212S8r65xUJF1PjwW1395g5RrphXIo7fus+C07sG6s5mh7ZGMkNk0Xj9yRl7hHLYMe9xpgkJuFdy5oRFix191z16vOaLhXlHrSs6ozYAAMZQ/dQvMARVUO/wVGjdZPhJFJcOSJopv77cCerC6JOHOJ8U
 vuOFR8bd
 X2aKl7/uTQ1mpbIqWvmGrVO2ddWb7+HIyzjE+RmFR9/I574OAUJoRG/xhwPpZini03u20VymfqlY2Jw7QQaP84fjkirEyLiXj2uVp3e4KHMGOFK4LjoKQVxf3gIC+SP8BopHMub+z+Iv+K6v4zIRYKexvgLjsJ9Gd9Eo+a3HLeLVVc9rC9KYYvCziqVG2wIQ1a93LM2Z/uqlFzBJ9Yvpq02cZburEAkVJntMqfz5elbDkb+WwNIy4T86bRbSlh4F9OfRYHpUHJTcP1bEqURSsMQeSlSNOYyYQys3Kk32JbDpDMFWy6C8LpNwx+dnG96nMgT6Oy0ZkQibUwQo8WwBdlKZ6JWpTP7MvGTCWJpUPWH+3GAXWDBTxOkzgQQl2qXEg75qliSKRMV0Nk1UqWf8Tk3nd7WqdJU1jtjgGXY+hKEYOOv6OQ1Kw0L35/gdAj3T8srJzE8IGKdkmVOj5TYliCGv+cax2etFBKLgJAH2POFxOstH++E/0vbBsZv5eRtyDta7AcgRI5LRwIWWHvYP/jDhwgmGvfJXYeR/yYb6F0k1/stncQmzyRe+ADp6xE18EEXH2OwmuiiINS6UBH/+xLHi7glqMJOMnbyMtC6qKMdoMEc3s8lQXbkvrABZ2lyipkWeoEAdux8xP7r1XVqNlB3r6KecMnDyWcRo1UWqqOb/UnJAjM+tlJg5m6O9z2Thl8jFfZVXBNeEmunMQrSj3iLTfJHf+cKXh7PjfSwZ1pIOM64ROcAQ5JIQn6b1wXVRQnmU5KrZc+aCL5Fxh84m/Od276A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> HugetlbPages in /proc/<pid>/status can be wrong, and even drop below
> zero, if we fork() or unmap while mapped hugetlb folios are being
> migrated.
> 
> There is an inconsistency: when installing migration entries we don't
> adjust the counter, treating them as if they were present. However, when
> copying or unmapping a migration entry, we don't adjust the counter like
> we would for a present entry.
> 
> Let's fix it by adjusting the counter also for migration entries in
> these cases. Add pte_is_migration_entry() like we did for other softleaf
> types already.
> 
> This has low urgency and given that this has been around forever and
> likely nobody cares, let's not CC stable.
> 
> Fixes: 5d317b2b6536 ("mm: hugetlb: proc: add HugetlbPages field to /proc/PID/status")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

