Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A70E6606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 18:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o1Jh17/C
Received: by kanga.kvack.org (Postfix)
	id D07906B067B; Tue,  1 Dec 2026 13:55:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CDEFE6B067C; Tue,  1 Dec 2026 13:55:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF5906B067D; Tue,  1 Dec 2026 13:55:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5BCE96B067B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:55:59 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 058271C4AD5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:55:59 +0000 (UTC)
X-FDA: 85496318838.30.727D591
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	by imf28.hostedemail.com (Postfix) with ESMTP id 0E667C000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:55:56 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="o1Jh17/C";
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of ryabinin.a.a@gmail.com designates 209.85.161.54 as permitted sender) smtp.mailfrom=ryabinin.a.a@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796151357;
	b=hOM1unC26mSB6Aa/sjge05pnrpx3EoAW/ymkTle6dMEZO/PGhpXvGuDlI7cZVQs9k7UEPw
	gAjo/wQr80/WWn8e9KZaUEwrZzfeB7ZE7Z71FQnyjz2DcHgysmS5/IdSdUSxBx62R1Jz5f
	AU2USq6DhPWnKkn0qCFEh/iw5XE+ZDc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796151357;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
	b=1Tt/oCMbVtYbv6XlMpDMd1+JqP06ssEFPfXeeEDAINSJz0vy0Hcb2ugNtdH0hZP5tS/zxW
	gombmPRdyLXZRuigoLoAbzZzagke5lBEOAjIaxK500Ihf+qAc1+wjbhcnU+/7+sEHjO8Sn
	k97g0EG8d7quomI6ReNgiHuiC0oN3Hg=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="o1Jh17/C";
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of ryabinin.a.a@gmail.com designates 209.85.161.54 as permitted sender) smtp.mailfrom=ryabinin.a.a@gmail.com
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-6b199e4ba99so749951eaf.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 10:55:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796151356; cv=none;
        d=google.com; s=arc-20260327;
        b=OlaWY5f69YrUCLNXfJ57J5/LrfMBOJ5x6WsQ3VbJcWI4ovRm/TAO9ph7LiYse2Muw/
         n5RzWEGyty59d9sjxoXaqdl0IG7Z8p4YLIEI9IYeVu9vyaHCyqKNc4X3OTv4KTBxaqu9
         RmOEFWgqBS5CKcSyQuXB1nS0GjuzpXjBHPBYUcw6Wge8OL8xNh19BqLl4W6Ig2hrT+pJ
         SUx0U+X4qGL4ktP1s3rZo5r6Gtic+x1/ohDDhcmPh6WevcgipbWdtPctzE4F7eVXxmze
         H4FVok78Wy/9ZefTD7cQSE9j40GvTF+Fz4kaIGn3M/EYdkx9pyIbpcfMXj0hwOTzqyYb
         NZkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
        fh=OvCaCWJWquoMXZEeT9JJ3gmKtZF+71MPojBATkdkhnU=;
        b=jR3w9MSq+bG/IkMlOgjlIJSosPcVm8Vbn6FqzF8S6yz9T/xjwQhmLjGtSHuC8aC5A3
         JS9YJAqujcHrL2fFq5AAGARmkPDiGVJ0ecE7g2yXzpEKyqBZYBu8k8ZRzVQJ77t8jKg7
         GvE4qXQb2hJkbn+K2y1qVLP0UA/0DP8fJAiXevNsZ+3wCGij/rBRy7R9s8Faet0UoSpX
         6qQ938E4+AInGOvVnfSCmIY0GaJEUb/zVzaTmbVlgrJWVvK2BUmIZdxr2w/l9y3Ebgj/
         Ckao7rOHg2RzDP4Y2JDp2ZL9yLF+l7TVd5S+YsDCfsvAC/Za/3U+JabuFQOw9gacAuJC
         NNsQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796151356; x=1796756156; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
        b=o1Jh17/CEjk9msRsv6muGj96iyNDfaPOY+fpnr4VW0UTuTaeoEy23NpYF3mNqPpUKp
         ClIGFFrhTjaTh7sPZRVWdOgweDhZn1q1pXrnotW8biVeWOnirxHAS2NitIfl84/qQpEn
         xQVXSJZYSGXwvbSV9IAqJ26Q3+6DMCev0GJmWt/dgqncUwQxsVKzHM0l+3oomE0zuJVl
         Q7GeT2ISKrDwVg0vvQmygN9hweAqIsJdek9nn38gMLVY0E6SL7mGn0kIrbBBraynEEHU
         y1oSP6lAfnadmzxKqhDR4gBuGMkR19y6Ien7IY1DABZWrppe3mypnZnIbz1R9fhfkdaA
         wyXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796151356; x=1796756156;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
        b=NBmERo36clliiTh/wzeKe0uMd+mG2IReb1fOekgTiROTW6U/ololp7xCNCRj5B132w
         SG3liBN7+D2w1bCss9UX+e+TDl4gvjaujpCkFHU5VT9dEFuQWbgS/SBP7X3FL1PJWo3+
         7Kuq3kwL4wvaFBDFizePtYCu1maFyZ0Ohlh7ESgcnL76lSq6ihg0cvjAuAuRhomcXqWQ
         DK8TmlnsZnJqr+ar1pCIFty+I1IgjZRjzj6ax3jjK8eAX/oK5MM9YXdki3sCKmdYaSIK
         bkz8+0QTovuabtxw9VwB78HZTeS88qfZ+TJSigHa1NnE+FVs5GA2zeI6ceIH7Xw6VJ4o
         Gcpw==
X-Forwarded-Encrypted: i=1; AL+hErEUyU71F9iSxkG9qbudue8PoK2s/XBikkZ2cxXekkTLpZVFNOoE/+XWSvvkOzQwxW/C/V/4kbWXSQ==@kvack.org
X-Gm-Message-State: APuU4Z+mfdscJbHiuILYbMTwz5u3kfUQaTfp86zKgFtTXQlGE9mrrGya
	1fq7sawPRz+tgSXKzi53JHANKzIOHYPs32Uu9GoXjVXdJGD946VFvcGIsmSx2fs5NOBBL37ZBWG
	XvMTnFMTx7mnIny1p/5zAQSGGPCRDfFU=
X-Gm-Gg: AZFdTZcex6BLKsxNId+Ly3MltE82irOShPm4SAjXpQzMKaEowegSHCo2TrHonGy02ey
	nwkWE+PDwL7wyHwKlSHIrw60m/qka+ezqz7v5SM1vio3JXxpACeCIvyQrzjRw3Gy43cS94DIeoc
	Eoeet6c/sm5WwnMLKcia9FGMlB5zoj4FlOiRfzffEVwjN4C85Tnl0n97Ngo37R8As4RY8OGh8go
	xkV6mJs6y2hj4iqeCiR0tqFuTzuzDt6oFm6G/9K6c/3ZlXEelUVnSSzk0HchjufU9aevkZKS0s4
	r/js7OI8mw1pr0wAMFKbjeUWKK9IDsWE/rjbMD7J6FmukoH0So1EPpFD+LDXZKdQa2jcdgUsRaW
	xIhga8u6h3hkf6Gv+PfhBmcbVOe7F77M3Thg=
X-Received: by 2002:a05:6870:390c:b0:4ad:2118:4adb with SMTP id
 586e51a60fabf-4bc82489bbdmr54971669fac.4.1796151355939; Tue, 01 Dec 2026
 10:55:55 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 12:55:54 -0600
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261124195455.164425-1-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
 <7ed1f755-5759-4b5b-ae00-a814f16b7903@kernel.org> <20261124195455.164425-1-jeffxu@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 1 Dec 2026 12:55:53 -0600
X-Gm-Features: Aa3M54q9-3Xh4QgXuX7ZJImq0amEEH8cY-yf3T-XQ_XORccaZ2OgjpCL5nxaaO4
Message-ID: <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>, David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Alexander Potapenko <glider@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Marco Elver <elver@google.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Chia-I Wu <olvaffe@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Ian Rickards <ian.rickards@arm.com>, Jann Horn <jannh@google.com>, 
	Jeff Vander Stoep <jeffv@google.com>, Jeff Xu <jeffxu@google.com>, Kees Cook <kees@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Collingbourne <peter@pcc.me.uk>, 
	=?UTF-8?Q?Pierre=2DCl=C3=A9ment_Tosi?= <ptosi@google.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Tomasz Figa <tfiga@chromium.org>, Will Deacon <will@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Miklos Szeredi <miklos@szeredi.hu>, Baoquan He <baoquan.he@linux.dev>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Allison Henderson <achender@kernel.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, linux-mm@kvack.org, kasan-dev@googlegroups.com, 
	linux-arm-kernel@lists.infradead.org, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, kexec@lists.infradead.org, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: 0E667C000C
X-Stat-Signature: ad6ucnjw6kxfmnp8mhyaxppt7bub7guw
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796151356-758135
X-HE-Meta: U2FsdGVkX1/bne0MaCUxZGx412105v19jXXClHKag8bjyskudBjiqLIGI+w0Wcf/GXinhIN2O20NUNkI9ZOmHCSW3dmK+RuabcBYSGg+jaLsvuM3g6nDNZGIsXfobUpz577fHSP0rhzIeW2Qwghc+chkDdlUb2cQNI9H7vmomx3zruWIBNmaf/fPSE5zRiuxyMq9FOXPyOL0MgJv8Ag4ylXRpwSvi45aBxugaMWioCN8LdZYrwNhSxXNctaDPo8EmmlWvdNv8jYac9TMBTFsZ1Hv2SzSPaYzS/kltlhjpo70XxywbvcPFhvAWrbWKzH1HAOArAfwNjp/0kYB8+VLkPWsfRPZlujroGkVGZAPMQxP+bNfBTOeqgcO7l58EPhLV8uuX4iWY4cXwARgKCen2vZMzaJnw9yXPmCV+W8rejv5PgtmJ9BzWI8ljgTiXq1yH5zw/gUg5pa0AGvgqzmv2iNeQF3+44g0q5cXke4fLQaZtBQBIwtmbRAJ066mgqJbTmW0e2jPnpWi2fgxR4UZ1O1ZY/3lI1sDuCojoj3ZO9Fekb68RJsI8wH4NPR/W5hJzJdHNznVGz12u9D2J9eN+vIJ1HciIu4Zit91e67BYnF58OxfLSEeBcB9S8/aH8xgfoW+nsD+N9olxH8a2+2B0BzhFbylaHAkR7me01Caihs3z/mJPtcZrq0u/MR5yBycYVRcq+Jn80kWucnezMqe3Ch3cmp2iy2YDzl04R94CoMqyI9qNUaz/BhphY+0aZbW1LKeqc/CvIWj6EljufjGoX7ZdgY1ruXjd6TnaDNYFHGmYcqlS/DpYEtizfhO5QA0I2G6CjqkMiL/6T4q3Zl8d3rRwO1U7dqY4fXE5jMmVyQ6bTNSIP4Zj24Kst84TqRTkk+PUUvV17S95N7M6Y9hchambDJ5OyPxEx8HLiL3VlbP8RCx48WPIWebEAFkKf8M3gAgbQN0dAXct2mz0te
 pJLYzLbB
 7aNZidjr0AFOr4r8gQH48/R5nU/DX/i5iDxXWvVqZdSISZE4RTrsDB3qjoHenIwla5Hu9aktcd5Tp75RBwFF1jV8vQCFIfnjBk9aAX4uIn/cpA/cTa6Zf1jiqO4JDWQAQsv5aJvv2dumpB1qhO1GIqI7/t2//YtX9/3jzTocGQUr1tad6QE3THZab7sHI6VPT47BHlDv4rLqHiDMlj2FRsJEOEIHyT4ikBxjRal1cZtd9h5Ao7Jac53Hhb3gIGLxTLJVPwz7K667eq7031O+x6PG41cT1NNqFKbzi8V2Di0q+Fx+Y8REDhcfBXYNZwnn1Qpcd/PdlXubZj03fpZgm/jFz99IXqr3LmYoevb55dUnwP8Fns7q8A6UGh9KbpLxkX55p7lkfW9Wqj+Wucv0J8J7QZsC6NPqnkPN6EijHxpdVBStn1knNwtXxoKt/tvhtwG9URHoPnkcKd3P516KhmzrkVzDnRKYs9GxAB+jYhtCpf0mH3K5uVz+LNdHoadxkwlJ6yR2CY80wGuUxNxbdqJIjcKYfBVkkYX7Qs4t9nuJ68zAnZBKzFFw2reZwAHeNa5Mt9zajnR/fGhdHMjkMC0gpA1ECLKjkfvHTui9Q+oEhEcrfMSMvclZ2gYMGFW2ScMtSSMukleVntX9Q9kCm1YgNqTu1vCqWTwXZZPDSBKZBI+/fbeAUhpQRyUbEdGC14zHqNVtaLBbQCrF/ed5PoHkx9MH5Dr0lhQ/4QAfTgg5tsXFbJtRgAWpiZIUrrhJ883BnZN8PD/jQJa0Ox8IctLJP/Oup4/eGh1vl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jeff Xu <jeffxu@chromium.org> writes:

> On Tue, Nov 24, 2026 at 09:10:53AM +0100, David Hildenbrand (Arm) wrote:
>> On 11/23/26 04:31, Jeff Xu wrote:
>> > -#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM)
>> > -#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE | __GFP_SKIP_KASAN)
>> > +#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM | __GFP_SKIP_KASAN)
>> > +#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE)
>>
>> Can we please add a big fat comment above GFP_HIGHUSER, explaining why we use
>> __GFP_SKIP_KASAN and which security impact this has?
>
> Sure, I'll add a comment above GFP_HIGHUSER in v3:
>
> /*
>  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
>  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
>  * free. These pages are meant for userspace data (e.g. anonymous and page
>  * cache pages, DMA-BUF, GPU/DRM buffers) rather than kernel data structures,
>  * and tagging every granule on allocation and free is expensive.

I think the comment should say that pages which user space
can map with PROT_MTE must not have a KASAN tag, and that __GFP_SKIP_KASAN
is what guarantees it for these allocations.

>  *
>  * Security impact: under CONFIG_KASAN_HW_TAGS, these pages carry the
>  * match-all tag (0xff), so kernel accesses via page_address() or
>  * kmap_local_page() lose HW_TAGS out-of-bounds and use-after-free
>  * detection. Callers that store kernel data structures in these pages
>  * should not use GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
>  */
>
> Thanks,
> Jeff

