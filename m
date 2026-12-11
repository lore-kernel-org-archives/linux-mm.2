Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 857AE606A699
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 09:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XcJ8JNQL
Received: by kanga.kvack.org (Postfix)
	id 57FC36B06B3; Fri, 11 Dec 2026 04:46:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5576C6B06B5; Fri, 11 Dec 2026 04:46:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 46CF76B06B6; Fri, 11 Dec 2026 04:46:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 170E66B06B3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:46:03 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 648F7160972
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:46:03 +0000 (UTC)
X-FDA: 85531221006.09.204FFAF
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	by imf31.hostedemail.com (Postfix) with ESMTP id 7E6212000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:46:01 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XcJ8JNQL;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.45 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796982361;
	b=1IaUe7p4cO4Ac3dSgXin17nYi/hA7iwRYnh/XAa3dMM29MlbF4OV+ZNRGF44yRsB+bRDiY
	7MdO1jdCPKNrOI6zfZaSlhZZ8llf62es0AB/wGrIgEXiWP8Q8AYSaRfiRzHV168pC6OE1N
	7vkqOCLZxvIjW7wL9UXsbHoWU2YFMvg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796982361;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y9Pi9BUT9+N6s5GERg23JnJaJELNxyxmqvrWB+43/aI=;
	b=3XpsTW/qarylG+0Y6rIVdkS1ifnH4yljuR3zNjcgtMYM/J9WYSbtKT1FR69Ss1GJ2rt7Co
	iR5bB2QC73rg1HpVmgOz5PxW7OiQe1vDGIThlmCO1cUsI88qf+H9i9ycOT6KEOqvL30Jsx
	XadWqQ7WmPcqPKDTb7NkbOLVB0vYNKo=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XcJ8JNQL;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.45 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-492f0a1b685so288104f8f.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982360; x=1797587160; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y9Pi9BUT9+N6s5GERg23JnJaJELNxyxmqvrWB+43/aI=;
        b=XcJ8JNQLqkcPMVrWl4opn/yW+SPF3eGgoEuEZfI8slICKLhWVJL/I9lc9IyIZpFnJM
         T5JPTm5F75mIHBhoK8pU8SD4C08z4ixoIeWrbX/GbSQJlPoTd8d/qzGHmg3FmjrNUurn
         EYrKK4WqK18y1ICFFpn1DrEU8QmlPu1HD4idlJDotAgHYkYd1K0nqtwXq5gGY+9m44Uc
         zX4mrOPHFRL1b1Ieo683SHTVnEol4s2oB44mS7lZd7O4ZKX/aMOeEZVwLfsPi6F62+Vg
         7BqvPnISdbda1txdn5BhlWmhbuAwikquzj6sMSJj8dI0bIymDRIOjnur5vMuyVKQeVe4
         JHUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982360; x=1797587160;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y9Pi9BUT9+N6s5GERg23JnJaJELNxyxmqvrWB+43/aI=;
        b=1v+6eEAoTYCQ06MZyx1nHDqoH5Po/1aenu9fxP40BmDo2+JELP1ecoDSrVG65LlRHv
         v9XCtFffviZRg5KMFqbF00wuJW6NV/o5q9M3c850gZBUFlnPHpGG4USHxroMBdgTXA56
         DPiFzaPtjd+cFfJS1CR0HQPrDpyC9iTA8P9qp784zE2AgrfxQEbW96WwifGggrpx1TjC
         ZeAjtyQ2U3KcEKCJ75U0mK8DzyMyFB0np6p4+2zJ8lsznLiqb6Nq9i+syPGu0pVt+1Yj
         1NIcjR6MVfCiUg4jePgM437anNI2Y7s1ynRtn9OjyAHtGC5G2M6SVpq8IKmK5UT2ggVu
         iq5g==
X-Forwarded-Encrypted: i=1; AL+hErHreYt3RmRKUpCpfP6T+lax6RxcsTDJWfYOoo6DWaFIUatIgmb1FZA0nziHynKbXuTIrGhJWXWNUQ==@kvack.org
X-Gm-Message-State: AB4q+uEOSCKmvyKg9KI9LYaoSVntmcFlEzdQcXQtuYNlGH7jHd5lDimy
	/xiiNjKiRUeSbgVvg6d+06Fodr/ZWcG+nphzrA3XyqCLAOgyJs3CJ0db
X-Gm-Gg: AZFdTZcbc6jNE7MgFO26+/d+xqAdhO08w+0K8673sA+CfIZ0wa4IlHmJnFbATGvtY+o
	MZYe1V8LBt9tNIa0jnWLY32mX2Q0rZf9/MfHk3IaJAMuSPPKBy3HG7XON3FsKjeIvnvDCyJS+8/
	9BusQohf7xHPIjlOFv0/MNQnFy9b+zenHehU2spNEW4xMw2vCCTynX/mLQvN1tsmIVnZjIiPvqP
	kCgZ1yuzCx3dSTIkc8BLBj9zJEOmSNR9+ApiJT2yaYs2fxXKT2FzhVP8bdUPg+JJoEnn5sUff7/
	Egwxem1K1L4HOM97/nm/bwnsWWGT0T1xeELs78SL0Zp4L31qezBfinNMDRg86KWPdwcJ3rrwX4k
	CknqxyChTRlZ3ift3o3sH1ytcMbQZ34mUyyyEOk/0UbH9G4t++7xGEwUuGZn+d3GQmgrFtS3Xbr
	vu84v4ZDAslaluinLVQ4ilisXmeMzz6R7KTlBun9T9ZeOe5XWjy8SzGrCObnURl8lC1PJGMqTjs
	iaUfoyTUg+XTO6kjA6biNqTlqpVkzLfVpdNgg33VPite/9PsDmM93rk39rmnFnmjiMGjnnJjcb7
	zqi84fQT3eNxjApM/2J2WoQr3vpWEtVRf5To7LJi0A72sfNdcu7hziFie5IdLd9SSnpq27OmIfJ
	cVA==
X-Received: by 2002:a05:6000:4504:b0:498:be72:6371 with SMTP id ffacd0b85a97d-4e33d16fb78mr2056593f8f.21.1796982359832;
        Fri, 11 Dec 2026 01:45:59 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm4380089f8f.33.2026.12.11.01.45.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:45:59 -0800 (PST)
Message-ID: <a307c0bf-fb77-4fde-8c8c-c9ce88cd635a@gmail.com>
Date: Fri, 11 Dec 2026 10:45:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/4] mm: gup: handle fault retries in __mm_populate()
To: Yeoreum Yun <yeoreum.yun@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 linux-mm@kvack.org, Jan Kara <jack@suse.cz>,
 Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Harrison Crosse <harrison@crosse.dev>, stable@vger.kernel.org
References: <20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com>
 <20261210-infinite_mm_populate-v2-1-e895230d07d5@arm.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261210-infinite_mm_populate-v2-1-e895230d07d5@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: zjofhaku6bdb7k4qfekyjam5uhh5kqta
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 7E6212000A
X-HE-Tag: 1796982361-245753
X-HE-Meta: U2FsdGVkX18Uj+e/oaeRlTggZjbcWSWVrOZkgGBzSQA8iONn3fovGGbJUtyk6Jz2zfXQBmIfA5/PDDL/DRR4SjW7wuC9A2rrWW2KPQOwywDNNCQEPpXAnfIo4niAcnsPUwMsNKm0GdKv4fOPv7ZBCLXfBsVru4si5WEi/88C2L7MgbvMr1WSE/SumdUUkQhSvoES3HvXczuTcaipz4b5sPtpuyKBJUSmDleddwtT/UKI3BlZu7q+8aDVWKOGsX/E/3vM9Q06I0ddYp08G+gCKsmhYF8XGGAk++F+05J42R78ABN8zLwgrKYRWAuytOtkkXsXPYHNw0SewP5sgRi9BvfS4JG0VuXjgM1t0aLqilXsB6XnUpc/qZNIwD1/wxN74sN3dplhTsatBSjoOoi5nKmgF7VK3dgQnrqUrSu2C/70N/r2JVV9B20d0RIrBWsWg/jQ0lQjI3C/EiHNdg2PjQFABYdmuVxplwyq7DRxzWDfrJDepGWsAXggDY6nlVrOUxBzM53+kx5z2HYa/ZIfmhvqWsSIiwVfb+o/v9xp+CaEHN/+wCYvoIyad3MwJFFB38WFwpUielR860BozAzzEDxq6vOfGoHTnkSBHUUPeSoYUkvvrogM5R0qjjJcePfCcnfPgD6QJ7nie+a1E7g+lAwy50D0JLgSUg1KdmUi21XDmIkCpgQGHN1TbtDjI85L8eOWN7SJW3OMZ0UkTtONAt5Ajt64bLvvyyrg6r0WblXs0D0s2WylvC4AclUlPu8Zdl1v6VUvUabH2sNlzhffIQ3qFHVsJQNuywpErN0DuaG8cpVcKmYzXah7keGfLFrg2k1vUXqGrseUiOQ9L6gckkjifz5/umchTY48m4ClwurNNixVxbgVAzpnJ61obuL9QaTpPKLczZy8oiDUolGK/+lXVTNb0/QvM0jjODIjXd/tWwWb+9eA9C7n9xR3fJ7/amqvdOu57UwI9ZISM8z
 lk6+xmFr
 EcnbWLaXSUFGRM9Xeop3L3Ds6unb3WEfNMOfYSU2dOBKpfHS5bGPtR8w4blyHo6ROFoNWSjJtcU+RZy6UzvMy+z04/xyGvkAYIyCNhxJedXaTidNt1VJMKWZYJsdVv/wwRDLdhrsltFcUofCH1MEKugdBaNq89Qk2h6q9L0uBNPy1AEx9xs/LDS0tp6tcjr45oHmWaFvwrLkpl0Mu+hWTV/ln6X7k8DGYGx65JiILYSZ9Su2PGD8QTj+BYEN72Sq7bxVVsdX4Lf2S8rs0czBl+58m6/9WBOUSle2sSEWnCWQBJKY4Ii5VxT+fxcMwlLxCQ88jF1IbvjhfgRXXChfBnh1YNKLtY3hSqpMk0tNC4ZslPX057KUJyOQEDQUKbCdQiqpyKpX9RnKmYq3BW7imd6E3Xgzngrxz2FGVZxfqZaf+yA7SgRZZp8ZEsQYCzFPg45ExBKiLNrYItCwy0mhh7dURzxH3rKN3QvVtKow6iIMyW9QQUjRJwoUZxyy64pmwFUVB6Zsv7JQ2/Xj6rDOtdTK54YqFPoaWCINVItj8wwK8zF0y41yObuCH9rcZ8zdDyA5jC1IximyemWhyFVB5oyomjTExtFn3PZ+Tcq2+2lbNi2a7DzpQ0KjCyNFeaR2EfHLM/dn8j/gXKl29NktDCFI8DVkG0NbDjli0edO24+SiNYJvwq1RIx77qPx9Mjq//3YRsjA36oWfcg0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 10:08 AM, Yeoreum Yun wrote:
> When populating a file mapping whose reads repeatedly fail,
> __mm_populate() can retry the same page indefinitely.

[snip]

>  		/*
> -		 * Now fault in a range of pages. populate_vma_page_range()
> +		 * Now fault in a range of pages. __populate_vma_page_range()
>  		 * double checks the vma flags, so that it won't mlock pages
>  		 * if the vma was already munlocked.
> +		 *
> +		 * If we dropped the mmap_lock due to VM_FAULT_RETRY, retry only
> +		 * the faulting page with FOLL_TRIED, so the fault handler
> +		 * reports errors instead of making us retry forever.
> +		 *
> +		 * The VMA may have changed while mmap_lock was dropped.
> +		 * This is acceptable since this function looks it up again
> +		 * and populates the mappings currently covering the
> +		 * requested range, rather than preserving the original VMA.

these two paragraphs can be a lot shorter, something like:

	* After VM_FAULT_RETRY, fault the page again with FOLL_TRIED
	* so errors get reported. If the VMA changed meanwhile, we
	* populate whatever maps the range now.

>  		 */
> -		ret = populate_vma_page_range(vma, nstart, nend, &locked);
> +		populate_end = (retry) ? nstart + PAGE_SIZE : nend;
> +		ret = __populate_vma_page_range(vma, nstart, populate_end, &locked, retry);
> +		retry = !locked;

why not have __get_user_pages() drop FOLL_TRIED after the first page
only the first address fired the retry:

	nr_pages -= page_increm;
	gup_flags &= ~FOLL_TRIED;

and here:

	ret = __populate_vma_page_range(vma, nstart, nend, &locked, retry);

-- 
cheers,
jose a. p-a

