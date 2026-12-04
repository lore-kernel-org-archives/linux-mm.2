Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 374E7606A690
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bo+J4tSA
Received: by kanga.kvack.org (Postfix)
	id 603366B05C2; Fri,  4 Dec 2026 05:56:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5DAB56B05C3; Fri,  4 Dec 2026 05:56:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F0926B05C4; Fri,  4 Dec 2026 05:56:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DE0756B05C2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:56:04 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 7B103C0333
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:56:04 +0000 (UTC)
X-FDA: 85505995848.12.BA80C7E
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	by imf18.hostedemail.com (Postfix) with ESMTP id 941F71C000A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:56:02 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bo+J4tSA;
	spf=pass (imf18.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796381762;
	b=U8ckRWarpaK38ougUE6lXAedtd/+OQKZhjZZRxlrN2gDVzY+dbfzxVBbSoH1Dyod158uxw
	tNCE0IBNTTZret+df0kw2o1lkBFMDvIPtNcQYwX+rF8X/AGUgQHKJZWErH+sIRsWV2FDv2
	h6DTaP7qzVzQMEAdLwDGnUa3mNMb1AQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796381762;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OnC03R+0Bfa8dBj33KuCRsI2cyYv6om2Nm1Y/vMevQM=;
	b=rvR0xToGVqzpSI/od0CBFeSJ/SaDo6fav8ZcRvSV+gQHmF3QmlGxl348dFTfn/f/gfbh74
	kX7rQNKgFnFkFjsSo9s+0jn4bdClhwTvHlxG/CKcWXuV6kLKDlN76lSO+NqZqpHFxt96OH
	g5LqeGQV0JMI68RNjN6UlyI177cYK2Y=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bo+J4tSA;
	spf=pass (imf18.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso4285665e9.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 02:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381761; x=1796986561; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OnC03R+0Bfa8dBj33KuCRsI2cyYv6om2Nm1Y/vMevQM=;
        b=bo+J4tSA1yzWYng+Zd/cskZdrupTsG8gF0ZucejjUBnCA7Q0k+IbQnlKpgMnmN1bXa
         s4Z8aNWuJ9spqJLFArUioTsw7Ar5qM6aS5821Ikwbf3VaB3MEe+rPjNPVHHB/nOiOtA4
         eDciMbarfc0VdemRPB4lZgLzT5V52RGLJqNk6q0UyQd/vR4qqNNT8yQNXiQ0SZ/ZPL9G
         Q+b3JmKPmJkxtTKJi33VnM27SlBrp+3gM506qM7Pd2gr3NImnFOWSDo7UoxvjMFY5Kh0
         l9xMGrOGTF8TGG2/llWatmGw/J65s7VpPH92zzu0VS7YaGmWtFWbNA1PH9GO/0eSyWZb
         NYaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381761; x=1796986561;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OnC03R+0Bfa8dBj33KuCRsI2cyYv6om2Nm1Y/vMevQM=;
        b=FyFP/tljFG9TiwJTzMpVaqwlljK3JJDRivi1D/0xO/ncTUrDdd3B5YTlaqL+y15qCr
         1yK9ua/9qvobDAJslgc9FgsbG4pbY7SGOl+dDQRdHdipm95FGog40QC15f/ya12iAx6D
         CQJw2FzHBwMYp9IKlyYnB1aTQsluZ7SYMzURAKBctIeDXQKAij/JzOvFP5Q/jbfg2hoy
         uFv6bBciTvl9emXh2qcx74DpHs1BvMQfBgpWHsLf5u+/8B2DzHSjP9TIWi4Io0iJYI5r
         6ygqphacjsPm54iOK5p/n04ItCZZp6pmaf7gj4eyHkJBoRD0q2pvckeh6cB6UbCwlJjA
         PO8w==
X-Gm-Message-State: APuU4Z+x99kvfql2h7oy3+K0vgUh56PpV2G/vL1PV9LdI8KnBaY9Y9U+
	pdudWtrtj/WurjPRxpYIVn7mUXi8yvjtEjmohZAd3ITf4m/4EasCgQEK
X-Gm-Gg: AZFdTZd7uu8iJQUWJW6xFPSyftoY9h2GrC0NyzvNtEflQImsW11gx6HIigaGbyMUDU7
	jenDZIAZKjnZFHxu/9fLMh6SZDhXeSytHSIxIGH6hzqUhVRYh/IyvPjN6AeZsbCW7grkd8H4R59
	vegv+NZ053Tlt4hnTBTgToZ9pJrPtadm72RPyzmBrP4YJEIG7ODesOUvxtMpGWnNIixF7Da2kZ/
	jdv8AQ1H1R8hvQSg4gr2smSpJCjyhMZeJxd+QW3nx4YlLSf9ikjl6oPRDmXBL1cT1Ft+AUNK8jv
	u+H10XQST6v4GhGVHcOKkJMTy7g7QAcsZeM74a6oCt6DX6nO2UBiC8TWTkRgCYURFhvJKHr2QY0
	gyY0Swey9JPDasghSY4bHxyHvnefXxX+phRvecnZJPlQrpPam2s604EuquuqLTyKA2m+AZnfoLB
	ELNTCl/NXAQjvc2JkiYBQd2J2/xj/IyWMx/KYYDHzq5eeOYS3h9wh2zTj0Zk+Sc9E7wfF+6yomu
	PhFeqSIFI2tXv7FsaBdsiV+zFQkF8GB/JL8gbOC5O/xZulJNufvHtkefzS0zCyNAVDHAwuhoxmt
	Cw1MARdQP+b8Em+ZGf2Xb1Hu5iRxjt4xJWqFpXDt9Y42y2o0aerBAKc=
X-Received: by 2002:a05:600c:c16a:b0:4b1:4017:c4f4 with SMTP id 5b1f17b1804b1-4bbeb89cc31mr23838595e9.20.1796381760828;
        Fri, 04 Dec 2026 02:56:00 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm140385865e9.1.2026.12.04.02.55.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:56:00 -0800 (PST)
Message-ID: <a1ad6b0d-976f-4709-b642-bb6180f9add4@gmail.com>
Date: Fri, 4 Dec 2026 11:55:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 13/35] fs/proc/task_mmu: don't clear VM_SOFTDIRTY on
 hugetlb VMAs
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
 <20261203-hugetlb_fixes_2-v2-13-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-13-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 941F71C000A
X-Rspam-User:
X-Stat-Signature: rk1fgce8wumggj97ox1jjos6okjqbu1u
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796381762-848975
X-HE-Meta: U2FsdGVkX1/KfV87iBejBp9Kp4NIbqrQS0A0/O5ZXo2Xnj1jcyFrOrqEvdiAec8/bthkYO3isLhuT/zaagM8Qq3n3pPrmzh9w7iHdJjs35aFxaLaiJQZi/FyiLePJAMZyPL0hd0b9ZBtV0yPClxADRA3mcp6YVQpl3NID8stZXgt9jz7faBV4cA9jv62gFLHIVahzoL6diBTFBj2S0BcPYhfjAtGBOFkluoTXJzfbx8DZ3C49UfpIZT/2Y1S11N9Mn8lC2oZIDJMRxo/qwvl2CrTwkqwufyAzloahuz0+NMPXybubrmA3gPGzQV4KWx+Vzn8u3uIvrVXv2PzPSv/FOMrZHfiWLxdGnfCBqVlOrdhdkq1m2m7YDcH1Gh5438Ry2x11Y0470iO/JZSAnXxR7Ssgq+xSuoJ5on1XSl3qttZ7i8pU4pYzRM99DVSxJC65dQPmnG+9GXX55HFhOVJk07q7T1wkh4T3ZfRxFk6JhW5FsuQfQ5HvOAeDKm4Y+CvZaZLxfqiMQ67eadbLR2+5aEZLZCU0WxgIW/u+/nzCb57LkQdiKDEy4jSJAIOXrOcVpobZ6cPT8h+wHDC7cnQC1L2M79gmrkGM4cRgvXNls5D7AgUItBtRwgHVPP8Vt3fxETFdvOJOJVDd9lqIW1aWzIS+LI6BqVTRj4zcOGvFCZez/UpRGvuxPk7XOBhIXH8ttx26fZqkYO7AdAyotHCZ8NU2QUYDFAawothUQjH8VRn/JXOOSLDIU4Km45Va+y7+nmAFgUQsttKAdqrVmR7PMDjyuV7gi0NcvL+3Um5Smap91Ea0XH2K+Z/vRPoVDbE1I+ryTgKr4anSaUXyeRNnTqx4kS/l6C7FrqWmmYg2BAo/h5/nT9138K2bxm5gCsf6JCbiqRGLzlSsSBohHFndGTPpCkHdxJAU6C791gcMdOwS9W7zFH3O9wC48DVMOKQIrjd/JVo3FJUBdeUpvp
 GS3fT/Wx
 mVpWGdOntPODOpk+yWaxLFJmhoLxZNR0NmBllNnAzIKj7wwmbOrhcJHoYfG+y3gBvKtSi5RE4qRJ18zR3uHTQ5AvzKKLWruMj6aetYyaTwkVnYVLBiMP06GrrJi4D5ufwrqXtwK+COeZzR2M2fihZ2O0mck5SRAAdwuaYnW6+mbUvaIDH4S+oP77hzZUB3gLytfx0mCof8wR6BoFM/puKxhXpc9fAzHwuSU0K9SsKk003/T3gcG6OQrbbb2tFTF6oz8qgmvZcOl0RJRQTScpEuCk6zmEnlUCrBannR6GljBdWNGApEfQCRzef4IbQ7DnA9wRyVWrypg4PDg/7ip25QqsN7IG2Lfp7RH+hyn+36+gzQ04MLa5NSHbcKxRiTISvRsxzhnkGstFNcV1565Vz8Vfg6PjAnCPPseFLshVJX5XhR7ZMwvczOmwqIHgq1AxR5oEPbVAnQNGaLL4JU2TTuClLJhCA3lJQjFw0Sp3ODQcRBpHqqqzc/DWbPJGHltnhajmN8K0+HT+NsSC/pyox+FanyA+MkizaUUMtQAxODItaousVpNoYcUaUoe9XAQP0DOKx04/ldE6UqFU8TFl6+UMos0NhFT4lqpCVzHzqCxBjGY8rFXhN16QvMxMsK1iDUNdTvoo03BJnG59MhroPh+gUzITGVJ1FfjSXPXFWei2aHhLoME7ISi/dbgR9EyubxIVrcD32CN5vCD5imBMdXirPgb2Y87kftPkERjzfeoAoJHQOn0+NoKi2DzzP3ixltaUIjXcSxV9wyyhi2qkFx1duDQiqeNzPo7y8LmhLBqYCNQJ5WrV10dFExWqBXsdzyQyS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> hugetlb does not support soft-dirty tracking: since commit f96f7a40874d
> ("mm/hugetlb: fix hugetlb not supporting softdirty tracking"),
> vma_wants_writenotify() ignores VM_SOFTDIRTY for hugetlb VMAs, and
> clear_refs never clears the soft-dirty bits of hugetlb entries.
> 
> However, clear_refs still clears VM_SOFTDIRTY on hugetlb VMAs. With
> CONFIG_MEM_SOFT_DIRTY, a FOLL_FORCE write to a private hugetlb mapping
> without VM_WRITE can then loop in __get_user_pages() until the task is
> killed, with the mmap_lock held for reading:
> 
>     __get_user_pages()
>     retry:
>       follow_page_mask()
>         follow_huge_pmd()
>           can_follow_write_pmd()
>             pmd_needs_soft_dirty_wp() is true
>           returns NULL
>       faultin_page()
>         hugetlb_wp()
>           set_huge_ptep_maybe_writable()
>             no VM_WRITE: the entry stays as it is
>         returns 0
>       goto retry
> 
> Let's fix it by not clearing VM_SOFTDIRTY on hugetlb VMAs, so we always
> treat hugetlb pages as soft-dirty.
> 
> This has low urgency, as the loop can be killed.
> 
> Fixes: 052ccfbcc6cd ("mm/hugetlb: support FOLL_FORCE|FOLL_WRITE")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

