Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E044C606A33C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPhftO6U
Received: by kanga.kvack.org (Postfix)
	id 15D126B05B3; Fri,  4 Dec 2026 06:41:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 134E16B05B4; Fri,  4 Dec 2026 06:41:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 022F36B05B7; Fri,  4 Dec 2026 06:41:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BF4ED6B05B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:41:12 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4DEC44038C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:41:12 +0000 (UTC)
X-FDA: 85506109584.07.1FDB084
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	by imf05.hostedemail.com (Postfix) with ESMTP id 65462100008
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:41:10 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lPhftO6U;
	spf=pass (imf05.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796384470;
	b=BKRs/QvNvrlVSU/o3cnNmnIvM9W8x2dWLo8cWhF7O7jOw7nZ2aKjyWtiV2QMuFTGeW6VqY
	Ah2Tgl9KevVw/jqLRaHBEZjpN7Arh9L5fPy+x3YlI3lIxowoo9cOlBAMn7my1CkDz4NLSU
	06eeyJcdcM3HMLaylPl52m9+/eWrgfI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796384470;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hNLBJhp8o/m3dUKts4p9OvFI19NmtVc78TKZK0mEorA=;
	b=Y34AU3HI0CMs3rAs0ea+WZajKmswbedul80Cr4ZYC6puHyUv9VjQxmuYN1zhad4TJbJIBt
	wbfOuzjmZYIBMTXjLdzzrG8SvKMO0tKwfjWtssqZNS9lAL0q+Xk7l2LxpgaNbZjADbcU6E
	ryn7jOW9qbnnEDB5fmK2so1aHt3joVA=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lPhftO6U;
	spf=pass (imf05.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4b467581b98so6333245e9.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 03:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796384469; x=1796989269; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hNLBJhp8o/m3dUKts4p9OvFI19NmtVc78TKZK0mEorA=;
        b=lPhftO6UCqD5Py2Y/gIctN3c2B5BLSnSuogcoejKlwdyslLmhUCzz7ta3a2e/jQb8l
         bUSBSfTOAkZZLgo8hj12QaonFPH8yXZFKLdzCV9Z6Zol7WtaKMjWLefUiFdN7DxSRVBI
         pOHyjxG0sUN6D7pDx5zJa7HOPqLfoOn7XIcxLiPep+LqRBeQUCTe2ouW5j1QN0ii9wD1
         iA81ZMloZu9dSIvNT+F6FdamoCEv9ipyvAP6tE5XZPIxJx1sQbFwb3XboJRRQiD39QKS
         GfnY7PfSpxxKU+580R0NEwLWDGCF9bECcaWEaz9mKzIPcW9MBOpPMxnxu2VY4Gc3KKaI
         JBVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384469; x=1796989269;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hNLBJhp8o/m3dUKts4p9OvFI19NmtVc78TKZK0mEorA=;
        b=saSiWKXGYtz6tSHJobJslRl8Fl0a0OyFqPLsyNmxnUA28H5lfafHXlkv/wCEUbMBfo
         auz6KXy6ZI+rQStp8BS9Rk3Kk3g/RwcQld8maPxKWcf00/Lj31cqnLFCSLw/KjyTxmlK
         H+C4K8Hchm4MA6tK4qT2Oz/0k5RQF/1qdIOfNb+dnBfcxG1+1Xq8ijihstHm4wwuMwGb
         TxoWfUhY4N+48cOoG5VHs6vNdq2/k0F1Lo/qtGJRWGGmB8w4+e5MeKpACBJtVL1r41Ou
         3v4l0hIk4boUkoVdKeg3+D0wDU3BRYer2vt+9qKnkiZ1BIp+gsLvklGxASCTmQ2fTW00
         OyiQ==
X-Gm-Message-State: APuU4Z9xzvY3WCRQFe//qov9SBXTunyr+K6svOX56J9e1Wm/ChFKfaTp
	NbKRzJHAbIQjbrf0oh4SX9KQUNRxaPaStgf1Hl7OCmF4pfAnGug7c1QC
X-Gm-Gg: AZFdTZdvpBmc3zZt0laPQIbPlPKW6j4QNqhi34/2Elu7zzZ9tQd+JU4RVhfEvaIL9YK
	1wEWe5a+UpiExXh17Z9DBpj08olbFdmKx45DUDxO+X29Ld6ppHBQ+S7oP8gy75OM8tSI/IwR7tb
	aawqqyMvsSUz1/xASN8uQ5n3L0GJFFrPq7Kvzj4uX6m0lwWlC/p4X4JE4FfJl3jZii876fGtLTd
	noHvQ4VCbQSxTMHPPCvU7D4IAC2HLWgI+hn+1o8P2YMd5mMciIP2hPu6syyeKMt22AGQjE6D1jJ
	l3Owkwjsk/RqRQRqDg6NbHjRKF7K9vfQCmbgfcOcxRPHr//KecqCKMS0pv/mplgGWujoULWMm2e
	ddSu0w05wv6K1YjDD1PnDMNGZSiJs45aDhjnwRpUjlpEJSypwMxSlCDjxCFtrbnOrRJ3P+VKJjY
	YTp3wYEaUbZqzP7jC2Ev2lyCN+XN5dlsBKz4xzmAwX3Xh/liVGbv2fcLey348vNyeorbuG3VX9v
	AB6/OkZLNax7029kbKs0wz21ucIRD2ACFFbsbpSNWrbHClzLdcJZEBkX5VE+XsNmFCHTqBP9fDr
	daB7TX0F7YMfy3RkYRAXKiC0OFl9Jx05u9vsIQUGUfmJQFd+7XKqVZNmTGeJF9f9K+uneQyj44Z
	l
X-Received: by 2002:a05:600d:82e4:b0:4a7:76fa:87e9 with SMTP id 5b1f17b1804b1-4bbeb8eb938mr32488795e9.21.1796384468867;
        Fri, 04 Dec 2026 03:41:08 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2acc6esm52439305e9.14.2026.12.04.03.41.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:41:08 -0800 (PST)
Message-ID: <7fee97df-8ea7-4044-a3b8-bda2a59a3b52@gmail.com>
Date: Fri, 4 Dec 2026 12:41:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 29/35] mm/hugetlb: don't share page tables of a VMA
 during mprotect()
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
 <20261203-hugetlb_fixes_2-v2-29-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-29-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ps4rda9w36bnoox5umc1uj885quosg15
X-Rspam-User:
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 65462100008
X-Rspamd-Server: rspam01
X-HE-Tag: 1796384470-713629
X-HE-Meta: U2FsdGVkX18rdLI3umxSHvDWiUc2j53LzXex3dW76/WsJLC/hUr1M+T8QVesfgAZ5lH9o8NPiG7Lox0j/VMUrHspGI/bE6TM32LDceG+BnLJflTV3Xip4iajLZOaYYZUxC/LHOBNOe4IAiHY/zXHLMcLTw6er1E7p2rUGonmCk4hyiCQmMPaxJYOi9JBH0bsGerPpOIv9K3jD/l7Ygw1JOCateYadbSnRUALJeHT5ZUxKQefBkA4AuBj6uGSBzxFSDM9QAa8dfEFuZwxqf48CB+fEKD9YC0mE8iiGSlEYjEOpuVFHqbWLRL8Ih3Frc/pKkcn4V7CG++PXr37JqiBbgQL9GA/9tbiVUMbkOvBhkNyQUA25RDHBQLpaF53b55O+LYKnaeL995aN4AmJP/7raLcDU9JQWtOjx1KYv+KUTigi68pbLpMvIr7I5BIvj6socjOwvVg4UHngsRlL4/8d5DV0cAZH2Jc310sHorMpvRHzcOlyuxNJxQofaoSXFwyrO4dX5JDbiYQYVdTu68/LMPnsDyqosNiIA/MgTGSuPDINUpkIxEoaQtOdHz256Ynrecatr+cznM5qGpccE91TizrIvrcVs717KWlKf28rHCGOxFqAsflpEuzm90JRZ0KTNUd/1iEdwkOeHCZEzNeiQIZyusHWi5FM7lQtn5B2uWSrTWKFB3A9uI2qHcj6iE6rMP2vQ0LeL5za/Fg8BWA4FShGgA+7HSk51KW2UGC5mffwElfJT6Hp64BIJQyVV/NKkY3kEQiFGbLeJhNRvfMNAY6oCeVF8ObsEAKr/JShqKkqnptB9FrWojP9BgXxGyvkCjGc0LkYW9DVEhtUMKNxyVEuS3EVxXTQceRVCAt5XepX4E6eo17vHhRj7IT+IVvXwa0vWQt0PEkw1Tu0a/ih36X9iid+KotfP73591VvocWcMEsg8M0ESqL+B+iMoQE8Lcq5sObO9LaANy/l8c
 5IzmMpcK
 Zu58It2TMOznGLKHbGiQPOLklfvXQw51BA4RNy7wPYSEOWds/ZtTgKU4hiSUCQK06x1jAG1KTuU8m4yT10Zsac/N/4aRC29NUtyR/WqM3vCvzEcxvOiVrwNiCqQJ15HmFnH8pAyEF925lL7pwrgxsqoEsthhMeaPmia8uo6yJvhMt4WK/IW3tihwMQRza5H4G6w6aydYZinSWJVzNzU3WLQT6kBYeedfQ0twf9T/1F1x54SDfNGQYMxOBPmm+i3ykTh/0XuHEKqVhfn7cE7ArfqIfLb2vZq5c69x87ZT+wd7sOZ9IZy2E7K1G5C80aIle/PV02DoeHPS8BqSASiOgjpUBtXPWjA9k0diy3uL7ubYDjV9AcjhFta71VuOj8THV8ol8ai295trHo+hHAEYv4Ihd2Uz3lKOfpXzmLBYRys0yq8z9IueQNhyUjxMmSowS9SFvLF1eCT5viGPG4Ondyj5ljv6BCe2qeoFoDfA499yFO9KAin8Kw0/LR+dZ9bM5i7FsyioXbdIDhTq/XGJpVb6HsJReA/AAGz9hurXQybAg+gtZe78G2m+3NrNK2GCahOa/4j4SmU0Wp6gr5kTAdKAK++HNUnehoWaDklRYdAzKWFYu0sY83Jh3gK1K3+3zwUkkhmITR35LcHir3d/XIO5Tp8Tk3AVRWwuT7+DzDgt7j3SxGuPsn8PONWy5Lgvhv4nwHG1FqKpFrPPmLFG8Tb0PV+B+xVy8pvlM9LxV7Ju+GbbRgsFA7VWon0k5TMe9ShVj9tUMMU/95ChsBldGqEWEHw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> When mprotect() of a shared hugetlb mapping races with a hugetlb fault
> in another process that can share the same PMD table, we can end up with
> page table entries that don't match the VMA flags, such as writable ones
> in a PROT_READ mapping or PROT_NONE ones in accessible VMAs.
> 
> huge_pmd_share() takes i_mmap_rwsem and shares a PMD table if the flags
> of the two VMAs match, so while that lock is held the entries in a
> table have to match the flags of its VMA.
> 
> However, mprotect_fixup() stores the new flags without i_mmap_rwsem, and
> only hugetlb_change_protection() takes it. A fault in between shares a
> table that still has the old entries, and the walk then unshares the
> table instead of changing them:
> 
>     process A                        process C
>     VMA is RW, entries are RW        VMA is R, PUD is empty
>     =========================        ======================
>     mprotect_fixup()
>       VMA flags = R
>                                      huge_pmd_share()
>                                        i_mmap_lock_read()
>                                        flags match, take A's table
>                                        i_mmap_unlock_read()
>       hugetlb_change_protection()
>         i_mmap_lock_write()
>         huge_pmd_unshare()
>           clear A's PUD, return 1
>         skip the entries
>                                      VMA is R, entries are RW
> 
> mprotect() changes both the flags and the entries while holding the
> mmap lock in write mode.
> 
> Let's fix it by only sharing the page tables of another VMA if we can
> try-read-lock the mmap lock of its mm. If the trylock fails, we simply
> try the next VMA, or allocate our own page table.
> 
> A trylock is fine, as we hold i_mmap_rwsem, which is usually taken under
> the mmap lock.
> 
> This has medium urgency, as it can result in endless page fault loops if
> mprotect() races with PMD table sharing and we end up with PROT_NONE
> entries in accessible VMAs. If the kernel accesses such memory, for
> example in copy_to_user(), the loop happens in the kernel and the task
> cannot be killed.
> 
> Fixes: 39dde65c9940 ("[PATCH] shared page table for hugetlb page")
> Cc: <stable@vger.kernel.org>
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

