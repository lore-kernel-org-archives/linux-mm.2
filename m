Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A53DE606A33F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vb1fWeKh
Received: by kanga.kvack.org (Postfix)
	id 7EB1E6B05B6; Fri,  4 Dec 2026 06:05:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 79BBC6B05B9; Fri,  4 Dec 2026 06:05:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 663746B05BD; Fri,  4 Dec 2026 06:05:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3AB416B05B6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:05:08 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D03A5A0361
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:05:07 +0000 (UTC)
X-FDA: 85506018654.06.8C13BA5
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	by imf24.hostedemail.com (Postfix) with ESMTP id E0482180008
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:05:05 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Vb1fWeKh;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796382306;
	b=L45RPnynLQ11Ag/IYDCYX1GleTN7bmxpwfKEk15nUqtnhHC1zdfNytQiO75qBwDkEWx1mQ
	ezLGz663k0gfEORmV0E1363dcpM1BV5ywvtoqYh2Sq7q41HWiQhNaAYZpqNNSo8eGaKlPP
	I+AJvUYEAiM0UwC01EBGf2dDKQvyjkg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796382306;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FU6xSL+XUAbO79Yd3kUyNp0XYiPDoEGuvohe/48ZAw4=;
	b=CjyAvPmX1y8Z6QBuoQDMGQHabFDZ0yEjO+KNqYDqtamlFPzFGwqKXTyt/ltAZvKq6cyY2l
	BYX6Ro4IrQKU2U9c5TlY3KbTDPDxUcYOIzS/TSC//SuXclDMxZxHUCVnNVmNfmY/cOGBLi
	JPs9saDobdIcuz3NVpQOMKKVMS8DXCA=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Vb1fWeKh;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso4453935e9.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 03:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382304; x=1796987104; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FU6xSL+XUAbO79Yd3kUyNp0XYiPDoEGuvohe/48ZAw4=;
        b=Vb1fWeKhJJmduBzMTrRK3PAW8ghMK5kVsDa7TxFh0W2pSYWWr73Xp+EF5O9b23bIZh
         XVNf8HX9TVu4JnZLbiAiF0lub0JNfNZTN0adOH1PMZb0pHzMszLo5aBqAlzh66Q2oNbb
         JBYOPSzBjCSFhytVf8aKfBuVD1Wz7xZBl2ZiuCISAXoVoiODheCMNqjVJdSjMGhiHw4I
         iLmzsKBcNQKC83rXEl2jluoQRGHJluiY9XlENaXipSFPatHUxnNdvBbVVGjQFJOpjun0
         0MqNGkjTcG8TZeGoL1CIzPNBmOl9Wr/y7qrAatMcxK9l2LOlEtCEovcBfX3jvIiHF2gS
         4FvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382304; x=1796987104;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FU6xSL+XUAbO79Yd3kUyNp0XYiPDoEGuvohe/48ZAw4=;
        b=JFTNjSi5rnURgaEnusbArSK8KA6kv1+jS7zZfzDy5a+lol4nOsH0hwVRZACkbL67tJ
         hquKiXSWJjBdfw/R13SEY7WLRXnJv2/q7gabtXFXpzVv/lcDgRrvAUYmki3P//OcSrps
         HpiJQu3ItisSClNR9fLXKzIecNlzF4DeA+U02MEL4Mk5RPkjxmuzFoEyBzQrgnJNjvNX
         Kvkew4ERQY439ZZ6OklCdeNm7wwF5Mv1GECsDp2okkK52KIoF0siz2GppxHSUxGIzIoQ
         JCDl+0Q6V2+MyjTPE6ZTyf/iLW9NYRFrlsbUiDyk3PagxS0NV8TcLerIITMD26jzEGog
         myAA==
X-Gm-Message-State: APuU4Z8NLJyF7XYNmBQwrNPUFkEElRiu8wRtOCvBw/SI1zvXRANucwtR
	NcKUVaTP6TsuUFDf0HGDqjMpWtmFMksV46TUzzfqqPmMjcpqvyOofx9T
X-Gm-Gg: AZFdTZe6D/ul2TDX05xNjCnYqfo17LxFU0O508sO/vHkkDBno/fXUo9hLToX3eLG+nB
	PjW4ePATM1MscKBPSgTP0WBQVLo9aoqWht27pB2RSgtsYojejJB1c9p4mVlgCC4gaMvXPJC9ajH
	VZnGM6jJvJtZuz/+bqw5eHA6AQ6av3lWiLejukElTPz/UJhcxwmAa0cwR2p9bfq0X9pOLytaDA7
	aTNZv8+EqMx1rGvOvB5QkuDJ+TJ6CrKpQ55xhB/q32IfSl2S5aZtW3YcUmGwaSFcODKDVxQjlzq
	zdQwZxiOWF+yR47jnWFVhCpFvQ8DIdxdghdDccMAKHrssJEK3FV2IwrvlsOPa9LUvK4qCzWta0P
	qaSaiLBEu7a3ZULR1Argp7GZ/RtrkDnzBk2ntNNPx03NV/UutsW3PBZgLefx0JGCc6xHAEliiI2
	DwPxYm5TTW48bq2HOftZqAAYiMnd1+w1GV38OrNeJZCVaX842LJ2v2RcFvv08yGWDZt3kb0cEcD
	+1hgO1i5vQRxwOxLOdMMdwi0LCXFQavPfom84NOUng1MqZ9vY6hfHJXhFiSv15dTcuYi75+fPRM
	mlJXIw4y3rXhkLlIXfqq9kN0ID+dW0FlbCHm0IoeP+q4NtSv1PDb5Rw=
X-Received: by 2002:a05:600c:8b67:b0:4bb:e1f0:1fd6 with SMTP id 5b1f17b1804b1-4bbeb6fbfa9mr31402305e9.4.1796382304289;
        Fri, 04 Dec 2026 03:05:04 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea297f3fsm42914465e9.1.2026.12.04.03.05.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:05:03 -0800 (PST)
Message-ID: <adfca234-d8d6-48f1-9604-7b3ed69c258c@gmail.com>
Date: Fri, 4 Dec 2026 12:05:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 16/35] hugetlbfs: fix deadlock between hole punching
 and memory failure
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
 <20261203-hugetlb_fixes_2-v2-16-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-16-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ge9harw6zmk18pn5fxh4kprt9jjqn564
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E0482180008
X-HE-Tag: 1796382305-67592
X-HE-Meta: U2FsdGVkX19vpu3UCPWv0wRPpX/1K5h3HFjkmN0UNrSnASugQH9fkpACtc5ROWD28lTA7Un6XvIvAtcQLcxt0j8KhMdHLmK0mJIoTVzaybNT++CcN8mlG8lj17HLhfiwWmahvoEJ46IqGm5DN8DnrRNQC5mAA+VnY5+Yr+dDsoVgpCsm2mO9KAvdjQpBazCmsEXTG9OYDZvdsWiWWZDbGyywHDwu10hKLv+/JzS0o7GT/Y1EDsaU7d34vdhARus9/Tjuuf9sW87Dw/SbnOXDQ3z8yfaKWElg6vs7w5w+FVv9b3sesuYn7mUdxRVQ58uTz+Xe2YDOPJkigk67yqZHL/O1C63TSIbGT+RD0VgVwoUiPPpsnKcXdC4hsqYfjMv1Uw/xXRGpg6U4m4ZDmzMqNMPgq4OY8AoGaVVXTKStcZ4J2OLPnKiptA1yPAj+Aj5Z0Pw19LMiG0nF1FWSuJFpttinpnrpI6/sglPVynSYfJR3/VsqryrJNAybGVnv1vVasDeN/5tqHzV6hmInrHkN5wk08fXbs1eVa9Pv5G4DgmczeELP1ayNdsb5Bs1jEpZMwJj5Tn2OwPLl8/cSkIgJFbFr4opIgmHJ40IxgYKRFqyC0ygYL0GHke9SZ29jr+4jJw6DyV5ATZpaJ7vBzJPnRZUuY9Eo42z0T8ESAxSfahGdYLZYxTMCikuQ3zO34TlSvM5XTSh2SvW9Bl8pvzHz0pA/WQ/jPQzriIns5Jfro0FgW8+iMtnBMG79x6mYQqJm54Eow5kbALfgDfRvbawhxaFpZgQhuR5z+cv4b6SixwiOZwVyaAUEZ9UZ+SCxkeSrOGNo47OFckBmrgEwWrP33kcAi0VnmGqqET8U/Gxaj1Iciuehsw4PID+gzMYHcvUrFa9GXOVqVpNUvZZPowXDQ2DqfGCJ/fgAIcJI4yTTOOHoMSFq1L9BF+OC+dGMVL2WLsrBkL4MOTo5Y//croy
 leNUudK5
 HoZbe6bdaVDr2V2lWsiYViFzKlgQ4PFXy76EdEIzmFWvsWWWd+8diO8NuMvL+hx5pd/hQwU6W4D2k/bowqJm9r32XkMRa8RX70GX1XGE8JcMlJevt9DeH/cGGBQzs2j8kaKkL0YZE/LV/SlNCkGsRqWSMPGYPK+l8bbh7uF8brjRcUtnc4fV+CqXDchJYvVS3XIrmmM6ycJh0HzxYbr408J+kX/cX+845G4tfIEBqTcLjI4429bCa2aVCDrCY8k1JzmAanoRZXi2tXL8xcuHQ/yLgnzOTFEvUd0+H++qR/dtBLW+CPBxfKk45jfw6xVjL7xaUGXHrDu4nRECnQ1Jddywdwj4A3luHymwmISdM0TpMAQU3EUGHW50jum3azdwNGD6hGRAQWgCqRnsv70BTIPHWqGQ7569WM81ho4PIzHss0AuqAvLpQj+2SKw/1qnPQ/Kly6WP2Zch8SDHmneYoCGQ6JNIR5d71bdjINbbhEGRXhr8TOaN+gosRd3o0RUIh51a/vOARITiQ6VvPJm5LrCl6OYMNJ1SmQ2AwuNh978BAkU5vGRK1u2RYDS0FEaKNqz+xD9QehV98Ipd4yjj8h3f0ydBWQwHp7pnwfwc+dVJrTo3noQiyRn1RfAEGC+mNsfk1HrTs3De3uVepjEa8c3F0jwJBp5pV3P4MHnZ2eazv/LJ5XfjpCwPNJmiV91oUo/J/Lvea+m0EkQknFeVXYOEf5DPbc11v5GnydA3pn9DwlI8TS+qiE7bSChDglXe19qSGQhhxZWeo57aBDlGpZPeRw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> Punching a hole that isn't aligned to the huge page size can deadlock
> against memory_failure() on a mapped folio at the edge of the hole.
> 
> hugetlbfs_punch_hole() locks and zeroes the partial folios with
> i_mmap_rwsem held for write, following the hugetlbfs locking order
> documented in mm/rmap.c: i_mmap_rwsem before the folio lock.
> 
> However, try_memory_failure_hugetlb() locks the folio first, and then
> collects the processes to kill under i_mmap_rwsem:
> 
>     hugetlbfs_punch_hole()              try_memory_failure_hugetlb()
>     ======================              ============================
>     i_mmap_lock_write()
>                                         folio_lock()
>     hugetlbfs_zero_partial_page()       hwpoison_user_mappings()
>       filemap_lock_hugetlb_folio()        collect_procs_file()
>         waits for the folio lock            i_mmap_lock_read()
>                                               waits for the writer
> 
> In fact, the documentation is outdated: hugetlbfs_punch_hole() is the
> *only* one that still takes i_mmap_rwsem before the folio lock. All
> other scenarios always take the folio lock before the i_mmap_rwsem.
> 
> Only memory failure can deadlock with the hole punch:
> 
> * truncation and hole punching of full folios are serialized against it
>   through the inode lock
> * unmap_ref_private() holds the lock of an anon folio, not of a page
>   cache folio that the hole punch zeroes
> * migration only tries to take the i_mmap_rwsem.
> 
> There is no need to zero the partial folios under i_mmap_rwsem. The lock
> only protects the VMA tree and PMD table sharing, nothing about zeroing;
> the inode lock and the folio lock are sufficient.
> 
> Let's fix it by only holding i_mmap_rwsem while unmapping the full
> folios of the hole.
> 
> Update the documented locking order in mm/rmap.c and the function
> comment above hugetlb_folio_mapping_lock_write().
> hugetlb_folio_mapping_lock_write() could now take the lock
> unconditionally, but we leave that for a separate change.
> 
> The order of the folio lock and i_mmap_rwsem now matches the one for
> other folios, which is nice.
> 
> This has low urgency, as the race shouldn't really happen all that often
> in practice (never seen).
> 
> Fixes: 68d32527d340 ("hugetlbfs: zero partial pages during fallocate hole punch")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

