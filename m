Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8CC0606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ia5uVjrr
Received: by kanga.kvack.org (Postfix)
	id 0945B6B05B7; Sun, 29 Nov 2026 14:55:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01EA16B05B8; Sun, 29 Nov 2026 14:55:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E01C26B05B9; Sun, 29 Nov 2026 14:55:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A59326B05B7
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:55:34 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 689C1808DD
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:55:33 +0000 (UTC)
X-FDA: 85489211346.01.667C12A
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	by imf18.hostedemail.com (Postfix) with ESMTP id 7F9DF1C0009
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:55:31 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ia5uVjrr;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795982131;
	b=GEC6Um32bm4+s2ZVYuRkhZu9tZg4hDrxrEkHmxxtNQWdUutx8bUjzYKEfUqghMOy8YNBrZ
	zREml6rX9Dfi5HvNxs8ggtj4Q6cxZuJDgMDnXUOaJAmITZDzdFuRF31fva+mSZ94fN6dBs
	IP0DKziTJH7JrHQiCKX0BahAK7LKloM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795982131;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=10lIXH+ug9JyJ9Q2jEr15V5UxJ7Xq2lKcnYCfQtSLj0=;
	b=NCSVfx4xgX6hAQo53UaF+9G6giBt0uE2afcqBTLHCQW6g6++LpXwnfuZm6Jzrx6KYNKcMy
	3SoKooisXgVTlKBmpuJv3YfHJIRjLoRwvFlmzk5UgpuVPPDVdu7fQDmg8VUw7/m9gMsIVH
	3iT9rszVLU1VoE9pzldlWrYdmTQFeKU=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ia5uVjrr;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so59369605e9.0
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 11:55:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795982130; x=1796586930; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=10lIXH+ug9JyJ9Q2jEr15V5UxJ7Xq2lKcnYCfQtSLj0=;
        b=ia5uVjrr8qkQL+Ph+6YdePaQ6sEGIH3yYh+cjSwiCl7PDraNRQ0l2yPRBt+H4KEov1
         Nyq3qWsjvN3bpaQG5P+Twx9Gl1YVqoiLr0hi2buP8ok5tHupJoc9Yt1/UbGWZoyPkMTn
         ETX0P8yBriaG6r3P+UaTywZC9aje3yjH70DswhkMRHrSQtZAqzoMhvCITiI253EM1CxK
         ZA7P6+am5y0LQf880llOtMkR+1r0R0dag7JexeyJH2kghJO/dqkS55jZimCBRgkSG8Kp
         2C3fk84ifHOH5cGRAug2Pf+jrvwlK2UPeoGMo5ZzYPNxqhjgrQiGyamoIrBkQoUvXnzB
         4CAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982130; x=1796586930;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=10lIXH+ug9JyJ9Q2jEr15V5UxJ7Xq2lKcnYCfQtSLj0=;
        b=EvD6NWRigWe8yzP8kIefnxMEAERek2RHLLK+0wRzvhBpChHgdRexEDmRK281EAgtnI
         kFexHn3DlNTHrBSOQXvaYXfUplsF/1m1C13bU1ElZQ4R0FTx4KvGonE9psM+10JjzjQ1
         j+opfY3TPBRvWurCVcNtN19x2XPZ3A3YD5w1Fm/PGmx1vX1e3F6G8eqRbW4SuPIHQgmo
         jBQuSZlrDgFcepLqqGbwB+tGpo4Zbecxkh6CRA8+8Phhb6cMpx35cY2AtfszVbSvFwGE
         3eRvamAZMIGIWIGhdmVJsCSnnOJiWYFJ+q1jq8VL4tUsDTYUCPbXTWSuyg6LwL0Y9uni
         wAmQ==
X-Gm-Message-State: APuU4Z8xj0SuE0+CvKAz3lV8wHdGKJ2uWAP3cxyVJMJYRfPIjSi7hcYH
	IaVWYeFACDMxIg3z7qlkxPTqQ3kvbQsrdCLPP+7IUq6sVyS8FfAffx3b
X-Gm-Gg: AZFdTZdF05YOMKm6JACl2RmmaxUZVHMWTUDgNyzCrRALmORdd8gqe871cHEoICca1jT
	nmgcyf6PL5rgn3UuUXjsyVH6Dd1L0Bz7VtzQMTfdVz0Df/keprhrh+TwQET9KnACC4az95ASU9n
	MODjJ+mUiATux00f7/dh9rXG3r3O+GsV79f+jyd/KCTvKmgzh+oIRQoSkFfUsIu48L+vcZoFlip
	pAVf550AF7yijyNBrZLhOFKzrBD6dAdjQiM/Qa4HZMxDuk9gMwSgee4+k4CP7fvGBsTP/2AKGD2
	p2KtFkVUsf/tRy6DOcLbdYf98PRJxb+uVYqGfElWmTbxfAgOM2x1Uq8kvgSHvp4mgDpkCyLvEVW
	oW3LeCQpTlEbKPe7LBDretgt7wAN3nzKhN4VmgT9cdNNVr6FIbNPhSh9TA+xgR02IBqI+Ur4MeG
	uxDFemjC1bm+j+gouzBrM04ITofLs1wvNxgzAPS4/9hP0oQwbJN272zcWNuMbtbfdWH8dnVBqRk
	0hh62NR9Rs7oh0pB1fFtZQwnK9vag/EMNsmltipyfEgqox9EtWMDjxPyUfheW2jlR6AFskCVC3D
	k9eoYDKRxDorNiaEBrjaEWVv
X-Received: by 2002:a7b:c5c1:0:b0:4bb:b850:15ba with SMTP id 5b1f17b1804b1-4bbb850174cmr118843285e9.11.1795982129986;
        Sun, 29 Nov 2026 11:55:29 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a68048esm62984965f8f.29.2026.11.29.11.55.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 11:55:28 -0800 (PST)
Message-ID: <99ebb6f3-1647-4067-b6aa-198b54ff556c@gmail.com>
Date: Sun, 29 Nov 2026 20:55:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/32] mm/khugepaged: check the VMA before walking page
 tables when collapsing
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>,
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>,
 David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: oz5npzbxwa5bs3jzkc71w4fx3ecccwxj
X-Rspamd-Queue-Id: 7F9DF1C0009
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795982131-915397
X-HE-Meta: U2FsdGVkX19h5KSkIIUcy2JMBTRnregixR+e91WkUyaB5hwdwzd/7w4UWcwh97xHGJCXPxDxhoNJz7K2v80t02BB1+jMUeXv/os4wOpc89/fu70wc8O+uYOpvRD/uVGn7AACyJBmyt0VMfNsDsfyhuRfUxG5KpFxhX0WM59amtljYqLVkhcC2gRos7lZdbYoY4sltCmg6uCSlrgnJBh8cVw913Yp8x24C+URSGJBlazIvsLdqNi1NBs2ZeOemjl2h5Tkz92+avrjaAc7kba9ZvPFQuws2FN+FchBBmBzkmp94v22BHoRgbyBHnppgIz/is90sPjwX2rcb8t3fLg4nbqZfkURh3zLIZ9z4OlOK5k2AjwWllFQULrQVLQ2OGFsZXLqEYfsI15uul3fBHGkbKMb+AqER9wobosTs/5m8n0/DFGRk7+4i2JBK58hRI2px4Etmq6rT9gQIjlTRTB2q+nnmGuzukCWqYLcCI1Dg9YCjr8yuRyE7A1GrXDg/OH2xeL4a1yUv7GgVIsuDOeXuQfxzia5SdZ/OnUiqONXZ4aIPHaCmBOv72k4FMAJTcMupOiPCAIOuq0fACFrDlYV5mqS3zVNzWn8hpHh6bh0MNNTgsVe/uyx9bL/CVOg8ANsMR4QVLN2l4umeouz/SYoSZx9UlVYTv9cUoWtjzakyvV83YDEK1EZn7a4kaNGTvm/BkXi6mSjyXeny/JHzMkqEllj4ilF8t0GeS9YCQcn1Q8aApEsUXzGYbWpGnor3J70qTugPJMgX0BscUtgwZAsANLLS8IQF6XtBudstL+9navzQIrYRulis2MmQMnpN7rRzgRthg/6YWGFHlUR91W2GoL7bllcTpkAaryh0Ge/b3B7JsSOeEcmsfJ3+LFDr7hXh2TBGrX4LkxhMlsH9pKkmzrtGg2xWD/hTGEpLxHZNiChnVZzEWmJ1DrQHlL/HJsNMIp3V+n4NI1/tvbNPur
 bzYb3CMF
 yxQtK2h2zJbaR98aZ7/Qm0aN4Y+VSq9QOfTTDBkfqQdSPka/oTSDOqWn7xoRLr95SomqkG4mOTJ0MvsNH3oOOSuIIussn2zGL5CvrmOpUUZ+xxZi3NmPCcRpwWhkGQ+34CVaTJblPVWJtZHi2BmQ8JthbdD0uNxEERVz0tN6EE3IT5wQya/5piNrJpE5J97T1Yxbbqi2HGgszXx743M5O1yM1EViLwtO/gEpJdEgVkU7clDkLlaZayup7WGgisoPPh9/aLCHAB5B7+NJRwYu+SyhsjeXPiH3IwEH3MBxEi6QvvvIxbnlSec57QDyiGn1DwLfKV+V2RX6LyAkYFXpdVDymmc2cXqicw7mSr+n1YzvZqm9B8xCcQn/g8n/7/Rg6FSfTUFTrQHAJefXZB4DuvHeoLm2C6OQAML7SElZq/4G6KNf0mi7OKInwbPwzipWBCfqjpv88Dm+fbR/7mMIF0c8ZkYFwfJi8r0k5YydpAu55Zdi1UBe1vrAQq+xw5WkM9U1XJXNrkYFohrXklJDGNG3PsrHV6PD0PmaMA6/AJNWO7wriH4CrfsWfH8dp8qcQH5em8+2QnmYiBbKupPPmnwqkShdt5aaRWELCAxClmH2I5KRZtsM8RTMLr3jkFSKyo+3OLEG58Xb51dU/Dmbx2+BBCmwF5Gu6R7n08xbyIbwlanazZ10lXRuZ9BBydRyVvbHkaABtlTpXRyTP3tuxXrzqWCPFRwA5T77/ikyXA0qWvBN8PtyujIS8SqXq6sr+dZ/6QwZalcomg0K8TCVN+NyDPQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> MADV_COLLAPSE and khugepaged can end up traversing page tables of a VMA
> through find_pmd_or_thp_or_none() before verifying that the VMA is still
> as expected.
> 
> Calling find_pmd_or_thp_or_none() on a mapping with PUDs
> (hugetlb/dax/PFNMAP) is invalid, as it treats every present PUD entry as
> a pointer to a PMD table.
> 
> Consequently, we can end up interpreting the memory mapped by a PUD leaf
> as a PMD table.
> 
> Let's fix it by performing the thp_vma_allowable_order() check before
> the page table walk.
> 
> Further, let's also make find_pmd_or_thp_or_none() harder to get wrong
> by rejecting any pgd/p4d/pud leaves.
> 
> This has high urgency, as unprivileged users can trigger it, although
> getting relevant PUD mappings (e.g., hugetlb) should be rather uncommon
> in most setups.
> 
> Fixes: 58ac9a8993a1 ("mm/khugepaged: attempt to map file/shmem-backed pte-mapped THPs by pmds")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

