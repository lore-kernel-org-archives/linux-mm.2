Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E4D2606A338
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:36:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zuk+lW+X
Received: by kanga.kvack.org (Postfix)
	id 64BAC6B05B0; Mon,  7 Dec 2026 10:36:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6261D6B05B1; Mon,  7 Dec 2026 10:36:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 539036B05EC; Mon,  7 Dec 2026 10:36:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D99336B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:36:45 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 745A080A33
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:36:45 +0000 (UTC)
X-FDA: 85517589570.24.5DD8DA8
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	by imf18.hostedemail.com (Postfix) with ESMTP id ABFF31C000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:36:43 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Zuk+lW+X;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796657803;
	b=X08AIH42INGTkekEV+TJvnqQkHeBz7rT34OftIoqStIZA4IihRS1yP7hXSh3y8+zTYHk2Z
	JPq5NWgk+9EKeXeKdKRW7IAFmc8cwKR0bCDzCEf5gc2UWu//6w0JDTfqNXSgKF47tMkBQm
	e1tdEZU+9jJOAZxxxr39kFHeJEqwU50=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796657803;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zPr7T0qpz59lGSckzsoJuGtkdvOnNeNzbvC2YQ2l2ys=;
	b=tfxwDpSjgNjFTfaQW/Za4upFUoJHuPlVdwaN1+BxwFTbFslQYSRKXop5HTrkLgJE2QyzMx
	C6HTWXI+vrd3faLqzEVte5k8R1ptOW4ECE0w+7m6cEes/8M3zlcxaigcFXWivoKlqd1IDr
	9sP/Xv3ea7SH91fcT//bQLHyks20OeM=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Zuk+lW+X;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38190551625so4508739eec.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 07:36:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657802; x=1797262602; darn=kvack.org;
        h=content-type:mime-version:references:message-id:date:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPr7T0qpz59lGSckzsoJuGtkdvOnNeNzbvC2YQ2l2ys=;
        b=Zuk+lW+X7NNvgBc6vBwjWqDBz7ZmxvXzBYZgkFihELZnCO2BnBCk94bf1O8Ww7JX3E
         KLSLPNLs6+RGyNAw90oeS1PvfhhaoTH/HVk70yyyJj4ExDr4XHEq0VzxQTO8wlfsJhNt
         MJD4snXCQ9XW+2ylJOcgdK0IdVW4HBYuKol+GdTe6yJv3vqjfscIcaceaj5hwS+x2xmj
         OWAyjPOEL8X3cMppFs9TLs50CACGEnZJD9awrJIvIrSzA2bhYfRIkcGrhmM6bzEWdIre
         oBtMxPGA6UtIMb9OiCBAEw2h79Qs+tCK0zUJ7besauv+FyfmOoZLJCYsR9WajAZOBL5V
         jXxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657802; x=1797262602;
        h=content-type:mime-version:references:message-id:date:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zPr7T0qpz59lGSckzsoJuGtkdvOnNeNzbvC2YQ2l2ys=;
        b=B6OW8fijkldOXf42msjSS9TPJ0fCZmdj+Qy327ceugKXwUmEsa09Thwe6zvpFHlAUJ
         TskIVsaIjRRIHhKH53XzU/FAveQxPdy0ZrdXlpblDyDkVkcTwLBrmnAfSqcxY3XEDzjL
         6YRvDvW2xz154kx9bumhsO9KbILVjvfxBEhv4otbAnLk2oZ1RkocjNmm4ylg5mMSTi1B
         4oOPeGztTrbP90qQMJst9/kgRMQLhN6CNOP9B4H32n16mXdiTpG++Kcda/ov62DgDWG/
         Z9KPHMQdTo+p6ksA26TV1ZrjcFNBZRQ1+NGuD2jB1+cJ/DhYb5E82qZcxNqJdAOxcNUL
         URIA==
X-Gm-Message-State: AB4q+uG+hL2RvQiQ64ARqX73AM4AzeRbVHs0R94awJiqBTW4aWZ42RFz
	7DFEd0Vx2sLTh0CvzRwTRBtsLc0zcXk8pyjEHjtFFk0itjtpKITZwALb
X-Gm-Gg: AZFdTZdpQtBB85Y7ZtVV0bWz4zVIU/+cy3tx2IemjKzFCVZhF/dJtIGCRcG8aVU21X9
	zj+vVExEO94C7EfdS58gRQ0ksRw9qK742uc6/2od9SMg7KTisOInVW61ZtW4SrQr2ZhqhtuWLus
	zMlTBTJ1WiNdfSTx83XclFHR3hE1g0U+vHXhZINqwNU/5YyIbV8i49KbvDg85WOaV9jz8MqsJ42
	eAOQM+0oygK8OXx7EI32SlZ4LvlSEjCAAvgwZnVQg+q+qFp6mGSE7vZZ8yWkarDEZ/x+kieNsqo
	6PGNS0XDOrP6XRShRN4EjMVnl1G/M1y9Sg7N4j6ia4t9c+2LGPWpVkpAuy/KZIf4zw6kjbuCTdt
	88GgMoa/TjuE4bLoR5daENrmUo+UwQbF1JnZGOeyBbnj7cusHX//cqQyyAzirniOKo5H1WsgUQJ
	A5g/QeltJmsAbzpmEEMriHN16DbOtGRlPIhsJHHF5/eeEGZ76ApcprSBqIDB4YUwxmKYTckP8RQ
	tSet0SOuhwJ76ex2vvT3DlVRfeRjVTSi0t+aV9WOGTRPTYcw9L0wBTVnDyBoTbRyIY+nv7QFvtr
	/SLuDg/r3KG3Z3NFrHbhfgK+1/s=
X-Received: by 2002:a05:693c:62cf:b0:387:465a:8e77 with SMTP id 5a478bee46e88-3875218dc24mr10834863eec.16.1796657802232;
        Mon, 07 Dec 2026 07:36:42 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm71205748eec.18.2026.12.07.07.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:36:41 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Hongfu Li <lihongfu@kylinos.cn>, Jinmeng Zhou <jinmengzhou22@gmail.com>, 
	Mina Almasry <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Mel Gorman <mgorman@suse.de>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>, 
	Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Guillaume Morin <guillaume@morinfr.org>, Yang Shi <shy828301@gmail.com>, 
	James Houghton <jthoughton@google.com>, Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Peter Xu <peterx@redhat.com>, Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, "Steven Rostedt (Google)" <rostedt@goodmis.org>, 
	Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>, 
	David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>, 
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>, Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>, Sashiko <sashiko-bot@kernel.org>, "David Hildenbrand (Arm)" <david@kernel.org>, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH v2 11/35] mm/hugetlb_cma: reset hugetlb_cma_size if the arch doesn't support it
In-Reply-To: <20261203-hugetlb_fixes_2-v2-11-9bbeabb555d2@kernel.org>
Date: Mon, 07 Dec 2026 20:53:27 +0530
Message-ID: <se09unbk.ritesh.list@gmail.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org> <20261203-hugetlb_fixes_2-v2-11-9bbeabb555d2@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Queue-Id: ABFF31C000E
X-Stat-Signature: 9pd53gq4yu8o5q8gqi1dcuakceiqsru8
X-Rspam-User:
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796657803-633492
X-HE-Meta: U2FsdGVkX1/Y/WCYDQKk6hIxgvZ/c01fUnMy4nZA7xllItelb86mq5By8n5slQqyTg5knNHneHuS3YIjkYtIkfCRrF5/ca3RW1DV+XsCm5E+6YlhOtJ9gnKMe+5iDqUzrINO1q+nDLv0ha+gpHexZpvQJL6HABpUCSQ5VBNOqlstAei5vNWDVFgJ3jr/tW6EaPiBYkVbbn2rr4BzZLGerbFNcgecU8WkA7OAZiKeOQufFnnZt63qjHMFxVWtnF385wB7C9BRytty0DdtkOljAGyTL47XO3ZvL2Gn5Z1EEXe2cHlQrtnGJzmbI5Q8Y+wjGONKdpYVfSEINoidMKT5cwvE/NZqBP4BS7bafikunMUGEzITh4s9WGA5sLEVU8aZ2AWulaIN8iTKmFGlHahMA+EEr7L7Rv+7+1KCSAgPQwtl0PvtFYy6P1e2vWu8Tm/dYvqZ6EUHAml+I8k427yc0jcx+yFiSFN7HhGSCZD6VVakJ0HIO7Gv5hV3q+FXnBYhjGot70unFvRtIU/aK89PKnDOIZF49a7qsJOE2FqSk2NtDN0aQmlImCQayW8gtcY5Sdd+TeS3QqfU5wod4ESqM+u3cf71s+Go3mlojBgFX97U8uJKqOWT8JwXV/OGSXh4iZk7eJPolMyl39BPi6ZHPGAUkNRLAD5cSAchJf9bPC8lIdQAIM54m/PMd2QmV3IecnHtdntrn4YPYs9fgKXkKPgHPw6su0jkFmxY/255aunE56ly/fdCnlh3YQzeymePZi/zKN8SVi+wR0KdNNcXtfrut3TeIsn2JugnZu3FMzwtNhqDzLjH9bMr7YG0gwnzfrJF+vSvXcf5/sR818teoo24jkZ8xzE4hxRLoI46S5wvt6WTqP99yfVCDG2GalEhOapf5Haaazwv/4PJVvuRramn+GNs6nl1dKOJehs2TWahkz4b17h/wU6xy2ZwVW9PElwWUtHDxBZQYcOg7Q4
 SiTyibIG
 UTvqsDziCDuCS7oXFKspypvZzdFTybD6cl1xzkkK5RP+pEfKZPcpxrboDsTtauSCPOyxoftnMoXmjqByKS6fA+4zHqd50nMPj+8GKf2Edr+Ft1EcPMC8smEGsL8LYYrk54MsYFV+IMWOv0pZ6djN1bFAlBifpbHwqhnTUEuZpO5iaHbj+aO9u707mZvPiR/Cp++qnuR1rbbI6/Ywdxw3DhZMT8OjFFZ+RdDcRvmoI4vWvpnixuzvu1So7RW4jJOl7myEn2CHwB1DMDx9/eBeHSyfSA6mZe3Q7s63Uq5+LETPn5Avn5O1dylzxNxXDCcH6vjuhbUBt5C7Y6T7AH6P+Q4ooe8/TXiPDgsq4iXZHEy1irvR7Qzbziy1ufbnNUGMidnbwGXZ+k7dzSEqk6iRpnZWCiPbw4kXFhH4MO/Axy1WQCm2Yjgm2vgKkFnkh6uCFJXtyJ4CiGALrshNA3DSv/9OvnzQcKmX0vaBwLLlh9ArY+r+CZ93jeOjXuOKvFZQ2yRrE0MYS6f4LpuIYWtO+Vz+vkmOsOwybKL+8eH7zQYSlqAHLyuOtTxorzWgfBGdMMy8my8DKP5LWd7zjzfHHNUKBKWZ2laMUe2rB+yVgan4AnKqGwYO7AEKq9Syw/hjx0icgxcVtOV6mOa4sEW9XWPYngBClRdDANwufgj1/0YuhVDPvPzk6UGvJRjk7nhRVkQY4WRmNnOPwpRxbNChoExZWfVuUsFat8SJIuzWZFZVLPHMuyyVvWJpaAZqLE3ahI6SptkYi+P9S8Guq+cs2kRBx6t308dM6BmyvPxHyaRC+/xVlhET/j4zGFA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


++linuxppc-dev
  ...will help if affected arch mailing lists are also put in cc please.

"David Hildenbrand (Arm)" <david@kernel.org> writes:

> With hugetlb_cma=, hugetlb_cma_reserve() reserves CMA areas for gigantic
> huge pages. If it ends up not reserving anything, it sets
> hugetlb_cma_size to 0, as it is the signal to the rest of hugetlb that
> the hugetlb CMA area exists.
>
> However, if the architecture does not support hugetlb CMA,
> hugetlb_cma_reserve() only warns and returns, but leaves
> hugetlb_cma_size as set by the command line.
>
> Consequently, we skip the boot-time allocation of gigantic huge pages,
> which matters on architectures where gigantic huge pages are allocated at
> boot, like powerpc with the hash MMU in an LPAR, where the firmware
> provides 16G pages. Further, we disable demotion of small huge pages and
> don't clear hugetlb_cma_only, so gigantic huge pages cannot be allocated
> at all.
>
> This only affects architectures with gigantic huge pages but without
> hugetlb CMA support, such as sparc64, sh, or powerpc with the hash MMU in
> an LPAR.
>
> The fix is trivial, so let's just reset hugetlb_cma_size like we do on
> the other paths that don't reserve anything.
>
> This has low urgency, as it requires passing hugetlb_cma= on one of these
> architectures. No need to CC stable.
>
> Fixes: dbda8feadfa4 ("mm/hugetlb: avoid hardcoding while checking if cma is enabled")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Thanks! That explaination make sense.
For Hash on LPAR the gigantic hugepages comes from firmware & DT.
So, if someone passes hugetlb_cma= there, then we should ensure that if
arch doesn't support it, we reset hugetlb_cma=0, otherwise the boot-time
allocations of gigantic hugepages on that platform gets skipped.

Feel free to add:
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>



