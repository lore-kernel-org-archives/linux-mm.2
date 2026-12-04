Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CADFF606A339
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tCqrxdmO
Received: by kanga.kvack.org (Postfix)
	id DABC26B05B8; Fri,  4 Dec 2026 06:35:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D82F76B05BD; Fri,  4 Dec 2026 06:35:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C98416B05BE; Fri,  4 Dec 2026 06:35:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5F3616B05B8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:35:26 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id F05FA80369
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:35:25 +0000 (UTC)
X-FDA: 85506095010.15.457D071
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	by imf12.hostedemail.com (Postfix) with ESMTP id 141F14000A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:35:23 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tCqrxdmO;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796384124;
	b=6kYhIlCr/AIZCFxbjRWWnKfgl54BCeGPR2UN7P4fPOtuF2KFwC9rife3vtFHr7BzSwBJth
	bWBbbGhCp4kuwOMz1zrUBqvdVQ/Zdq4dnySbAyHhtaiLbDUAv1tD3dlBMX+uoSsm/X8/Ts
	xpSBa9vj1VOqxq2HoBBCkHNO3WU28Hs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796384124;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MfjQGwW9bCELn0V0eRImnvaxaltl77IQaHf0PSsrNcU=;
	b=TRh0X1fqhoEuLhqqWcnueuo2GQjNFFIizN4DnYtcbjFcL7pA/T98aTVmf1xKP23KTE6f3h
	o7Y8PYxHH15ryyRaNrnQpYz9rYClHb+hf0vkGLEZ8/hpvFWjTyfh+DA4+4avMGnM+qocpS
	ANIDqivtEmjRYPw106/gwOigWeN2mNc=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tCqrxdmO;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a42b34e930so707443f8f.2
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 03:35:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796384122; x=1796988922; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MfjQGwW9bCELn0V0eRImnvaxaltl77IQaHf0PSsrNcU=;
        b=tCqrxdmOrUx3se+L0Lo+FrQs2s2SDYtrseitG4Q9nSdHuHnAJZZlNcIhgjt9P6+S9y
         s98nNsvvYotFW8B7RXAsFT3hhFzwW7BjdsxJ6wShXdqZOMdHIBETjt7JmWf8xY2DwlG9
         W4sdrJmpriTWjtNFg43+k/0bOy48TWJBtCsnAG01ureZ58HEoXtjX/gqeTexPNdRgHdT
         9faxMDjNUFhKmMNt5AHpch2ssmnDL1irPpJj585ug4fTY5zHGdVB0qIf7Z5vff/K7ZBz
         cFTUVyewJyHvcVae7L8mImJB14N8xPJAtj3ajqAw0pFLbl6XsFIG4nc9YvSz6TQISywl
         GWCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384123; x=1796988923;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MfjQGwW9bCELn0V0eRImnvaxaltl77IQaHf0PSsrNcU=;
        b=fndyXv10WBoh3V/3UbmkCblbl2n/7AyPP2bilYGeEmjuHXQCmuD51yfxl7BxUygKjY
         P0a3sqsGOY7sDTuxC6ImDtZ77Uuj8Jo5SWLOf3d8139xKieFBf+EDhlpvB8CVP6ip1nW
         p9tTjXU/TeCFVcU1+kB1rUK0w9YnveTC8LEQKsRZIiwz0VdAVMIN0Uw7sIEZ7ioTWbiS
         Co02/AwquY4sKbv6Qww9kRam28OUqjlVQ/p4jyz/vBqhpJH2Tcu6c7+Y83AvNhsrrZ8N
         y25bWFl2LEQ3mMTtSEDEAV8FVKr1qHWe+Nw+h71V0NacbGDciuYLL3/f7e5xpG0UZmWq
         bfBQ==
X-Gm-Message-State: APuU4Z9JYgTDz7EZQnEPtGuaqk9QD2BJ5EC7QWH0L9JxW6dMFHy+Pn27
	S5DkNsS6KQHEBXIdnQT1MXa/M+CuYMvKM95gw/HHGeLiQlTSNPlKUCPv
X-Gm-Gg: AZFdTZdqkUM9dENEm5oGRN70440c70aj7NXgpfXIFgHXw8jCfr+EFlKHNAP/4/TnBrI
	9q6IeEHjbdmunai0VTrWk5WG8+YrlngPDTHyVop2s4gRTOQLVjtAHMD3UxIbsYgRPXgG3iHAZJv
	b2NigVRXV3GvGR9p9kR6/rdUtZMuJWa1bYSG7iRNNxFOmyjA7zStBqv8Cly8TjTBcm9wQ1Idl5Y
	Xhe4vO6PvL9BFkK2fWG4AGAsP9uGdsqGrKRZH2/7igV7D3HZb5Dg77kt6qUYb5QKnLeozeAhF2j
	aQlHzUa/uaPRe/zwMYdJW3dMkC7eF9bK0dp0LYUyq//I+agw9x5XXNDyIuEletEM25wOcrq0d69
	0Y0jBFkEiSvmFcBe+CTgt8tccElqW829O91nDDsn49RMUWaDCUutm0IYGwzxZ/EDJynoIl8/2Db
	4hobkyIT+9E6ZSYTh4/+gOPPnN9ofcHvTU6s/vTj7i1/gMEJkt/n7DYJS6GkC+0YJQ4pHyoL0Hd
	8KZVesnFcIr8lkYvwjE3VaOPS4PckSaEfVQ2h117EnSvIaYvgL5bY7u/FgOjSo8eeJp7Ojylvtq
	tVnhP0G0Mydk4DC4BU/BgrBzpfAY/Ez8M+aeEycmDH6vkXakYeo33KM=
X-Received: by 2002:a05:6000:290a:b0:4d3:7dc9:c2f with SMTP id ffacd0b85a97d-4d37dc90c3bmr450812f8f.42.1796384122504;
        Fri, 04 Dec 2026 03:35:22 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737dac8esm5050149f8f.33.2026.12.04.03.35.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:35:22 -0800 (PST)
Message-ID: <24ce3352-f78e-49f5-98c3-cbfba8a0a957@gmail.com>
Date: Fri, 4 Dec 2026 12:35:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 27/35] mm/hugetlb: only check PMD table sharing for
 PMD-sized folios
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
 <20261203-hugetlb_fixes_2-v2-27-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-27-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 141F14000A
X-Stat-Signature: nuj7r7d6xbanomzdrjjp7woz8q4so3qt
X-Rspam-User:
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796384123-87237
X-HE-Meta: U2FsdGVkX1/GvAD6QotSztMNsgLgrW43EuU2qMaksKQQpNdyMMrkuO8chPHoPN3e/849VJt34oNZJWP+4HzREql3yKxhL1geJBsvCQsGUonOH+YYgfNWzAer4x4W79Rhkwbzj7P1ggrl3+JG6xXADhgFjJ7j1nkNrp6P2RUd8DrfgEGkFg/2cCvH9eW0poRXIFrxp2YpdHQmVwly23R4TkWIVkkbwiT4tB8rgBfV2nO4M4EQC0wZfA20okIQ2OSgXmD1Oko1joZUDFbaVpJQ16DrZ4SItwVQ3MZPEozTFd7/fJewmD1fzGkyIEPg4kc822697zZMKG6Ftn+x4W8dvPX9UGMajc2E/N3/R8WvUkQmcF6XaM0iKn5aEB2E83MKlCy+22ZLD2JXWHWKby+bPjAB84qIZRFxDwQhXZy13MriM7j4FpF549bxQcwPmf3MT+JmDZ9L49sEpCP90TmzSi8AdGTemvLpEvhcIH/0C3Qu0BR6Mep4cRcb7rSGKWr0cpmoeEH6cx83thZGhgv0YzcilOXMr86RCWgsrOuT5fF/0UZhZi6ufX8rcuIKHtYPnsR/zJhtzZ0FbzMWF9SwfioC79zKMMVncn32hXGgzQMw8osMvXIcnNGEWY8S0jb7TUsZeqf8uMlq74ydzWIJUGTa0KsJ3yNp6NagnO5OAQDRfYtUyt9kWFiY67MEZ2/yMvay2C0/9O0l8E0XykDS045ymoYUNVX8fbNyS0VUGJ3S3tf8UBUeNQ57TN2mJxBDc0v1JA8f/GIYTc/d+7V/WW9fZQILFoLHo4cpD8ltnVDIr/mYuh8Gi3BxPn3agcRvP30kwinVNjWZjP3GovJpmfylrGknYWDyXj7uIwmVjhvaBQHyJPbdxpntgzzy4LBvueiPsXjAPklW+smvuUyiO0wJrMObHf0H+IAf26c7LKNPJz0gKrQ97zaqodD6poy1MdcKqBvN94SOj8UPYdR
 8zdnJp0j
 ANVR3i/YFAkOHWwcPMVjtPtMEdjiK464UVHGFEHCapwi6XAMVGFLUc1B+q1rrma/ca+u0gL8U/Okdker+OA3YqO+iqoWHF2uP4b0YLHlACnWlGXDidz0lpEYwpTQpULmwh7eB2MtXMqRKf2KsL4V4sdw0qaZfi/YTNxUwO2mdffYS/1/taDZgJ4ZzGg1HIBeqH65d08tbbAf4MhjZooWFWIYpsEU64Gf57HvZ5ORnarayjemUsqr9PK8wVTOOWjosvPhl6EXp6iTQzX+J8KWxwl9t2GriHd8DzqWEV4UY2dJi5pOVrsr6DDIHNqGMFU8b/Lqjj3IQvR0fP6hKIm8sKkDpYsT4Tvg0QhjWh4hZdvTGF+xvxQM7C2gzdn7ugH+3fKd7so5iuJe+Wr1DoHbY2y0VhINcyae3dEjrDIKmsuKLz/aONMHHUQG19oUZ7xydIY/PhAyIPFCij7eTITaX82aCKsm3upHy5R6f0x+BJrnU1Zaq8l+HheRL8B2tvfgbp2QHwWIfx9SO1aGe0HiRFqGrCANcqQLNuVt3DwXbaX/P93Qi+INl0sKjMVR2V2wag8xHEDKAp5Ulcsn3ICNc1vHSwYZVlJbzBYUdFRI51Bb/ukCzT6Y9x9RNELswl9flyd3UiWZSUm/MJqg+en2ASGtHgIsa83+InHxL++krth1NcXrPZCdMe5WDuTtrgc/28SL4C/nEe9vyRAE+DTYUHQ5OSR3BIbnJ+g+a7eeU1pbZJrOwS3QP9j/E8OCY2ncjKiDkYDYC63EYyY9fbqLbp5lMWg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> hugetlb_pmd_shared() reads "pt_share_count" from the ptdesc of the page
> table that maps a hugetlb folio, independent of the folio size, to tell
> whether that page table is shared. Only PMD tables have a valid
> "pt_share_count"; for other folio sizes, such as 1 GiB folios on x86
> that are mapped by a PUD table, we read whatever another user of the
> union left behind.
> 
> As a result, such folios might be reported as shared in smaps and as not
> exclusively mapped in pagemap, and mbind(MPOL_MF_MOVE) and
> migrate_pages() might skip them.
> 
> Let's fix it by adding hugetlb_folio_maybe_mapped_shared(), which
> combines folio_maybe_mapped_shared(), documented to not care about page
> table sharing, with a check for PMD table sharing only for PMD-sized
> folios, and using it in the affected callers.
> 
> This has low urgency.
> 
> Fixes: ca1a47cd3f5f ("mm/hugetlb: fix hugetlb_pmd_shared()")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

