Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1780B606A332
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 20:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i1t4UoNU
Received: by kanga.kvack.org (Postfix)
	id 41D6D6B05B4; Sun, 29 Nov 2026 15:50:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3CE456B05B5; Sun, 29 Nov 2026 15:50:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 296426B05B6; Sun, 29 Nov 2026 15:50:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EBB6A6B05B4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:50:23 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 6E788C092D
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:50:23 +0000 (UTC)
X-FDA: 85489349526.04.3260873
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	by imf12.hostedemail.com (Postfix) with ESMTP id 9322D40004
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:50:21 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=i1t4UoNU;
	spf=pass (imf12.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.45 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795985421;
	b=wPPW86wSWCHk4k5MXmCWdOS5wyLx1wmMMODQ7pebsOq0djKmiCllaOKfIXlNh5qZOehobi
	dwrG2TrW7UqcBk+Q8fn9osoOvaXPFEkBvdNMVQ8U4CaDDZ2WNxEMM8FWaaxtpbSYtKxsPc
	qKxpj5Epg42mW4UCFP1ZIxOQyQNVilc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795985421;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rIVFcBVWHzmBKjJmlHw4Xft9KMriatAB3nThKox5rgQ=;
	b=cawdbnuOQzEaXRyeC5hKsH0GzPwWgYT1TB5XvRQcqZw+OMHFyK9mYcKs1xTDV6/pNQE27H
	GTqzgbXfut0j/MnC4nQIm6ZHV6JbjK/xBE4xx6ijvnhWBu5r7kgeVnNXagA5c7co8IJirs
	tsFuI5wAUJwWWD4e4LDaZ20H+Aeq6m4=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=i1t4UoNU;
	spf=pass (imf12.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.45 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a357b1c649so5555937f8f.3
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 12:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795985420; x=1796590220; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rIVFcBVWHzmBKjJmlHw4Xft9KMriatAB3nThKox5rgQ=;
        b=i1t4UoNUAHG3qmfeACDSHBgtsFQeopuBycCvn/zhC3bryUpKDPAt99dMzc3blaHtoL
         yDWVcm50fa5v4WkDGv8/ctxoQ44LsEkhF8sVgBWzuq0ibUnIaQIS6fnh79SImZjpuVbP
         2uSWjKjvYFZg8cM3jPHzw383d+x4jxtjEZ5edH52FMl5vzsNxq0Qe2qKJJtbjtQShDBb
         vRGFNEgyQWOpS0Uw9XvOz6KUs4abxY6hypCYNkNgQZ7CqDDbqi/PRCBDR//tS5zoPezO
         3at6JPNFk+TVmxgUiyxyJGdgKMYzEwV0oRSFsh5zt0Wrwy9GcXEIC7QEHCfbxPknbcBs
         u7Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795985420; x=1796590220;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rIVFcBVWHzmBKjJmlHw4Xft9KMriatAB3nThKox5rgQ=;
        b=0yUHMnEWuWaaqUHN4RB0WUzKpSJ2hP4HBMiQHyX7kOsPL4chV5e7pMHjOAE91yTejd
         VBO1TcUZSmBZ3s60H3WMWNiJtRhzWEHPRJlt2x14Sp+mkX5S+fupNJsOvNAC4Of72jBf
         ez2vUfzZhjP1/tRRIo09fX/sWlGuHElwHKvVRinhtb+srqF/rZCf4XnbZMas2rmFAY3P
         UU4+qLevzkml235G7SuoirL+KaEu4Kj2rOrWOzO9HY4AXq89SorhlBchTe1ndrariDWT
         PzjTQco+fPqzFlC69jkXx7wvxafWVDIh5mwRF7s7fA3jr4BX3HzR0wT7HKjVI7z4P6Rb
         NmrA==
X-Gm-Message-State: APuU4Z9s6QxM975/lwfP+SJhdjvpJK10ll2aeBFSzfg+s35bxN2cqlNL
	HQrAnKvq0zUYftuLNasT+dTGKsHDWenz0n0dhL0KWQKi6GuIztKOJIdy
X-Gm-Gg: AZFdTZdEdX/OiLZ7qc2xbvHar+WSCEJVEStCS8A1kNW+Btf5tBuAF/ThimXH+lq26zh
	k2TBAloPMgvqG5jd/5ni+3qiSuL59JQs4RF9G+LIWUZbsGddFUC+xQkJKs1/SUxs0WlOUOLYVTl
	Pc1no88E5yZyVyDMQ9A+fHkV3kxNkPYUDrgI1ZgYBZQeOe+Jfj9xxPPd+ZXSP8snoifxX7W4FYI
	NBaU2obV7nMt7hHY+9PBo2oxqecekb2vqHBGRVvauTcUGp09hzR22TiUnNeG0TzqA/eH7PWt2z+
	Id7kFQPIcoFhZFD8KF5sbaZse1DLpQTEB9/yehJ4f1rvoP5FunJbWNxOS2H8JEgYSAhNWdspC3x
	Ec9jVCyx9MEV8GDynQrxCv+VJi1ATdCFfh/462kwckTr1ki2Zui0RNr9p9SXcXHfTWaibizW2P5
	UPsYVdhZ4EWntExc3uUVqqx5ahb1kRw8RxIkwzQ6dQz0xLBVWHnNdrOY0+wvPWxH3f9vUbmNM3X
	ijifssxLpbyqpLZotNgKK38JaJfMaL8T53MSyRTEMzj4GoeeC12Aa433GGUkHEhAPbRt4cM2IT4
	P+aJ/IZKSGfLVLRB6Se8SiCd
X-Received: by 2002:a5d:5e02:0:b0:493:1004:96f7 with SMTP id ffacd0b85a97d-4abb4c7aa66mr50775423f8f.54.1795985420122;
        Sun, 29 Nov 2026 12:50:20 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe48sm55034956f8f.23.2026.11.29.12.50.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:50:18 -0800 (PST)
Message-ID: <766c753b-0fe1-4bb6-81c3-0601e59177ea@gmail.com>
Date: Sun, 29 Nov 2026 21:50:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 17/32] mm/memory: drop the swap device ref before
 do_wp_page()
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-17-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-17-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 9322D40004
X-Rspam-User:
X-Stat-Signature: 8bcychhbf7o9z7a4d3btgtoqcearsx3m
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795985421-618508
X-HE-Meta: U2FsdGVkX1/n4fc+heTqcdWOkpClnKaqqRbjHYJrTq7vFx9GZRsUDb6WTPLGYD1te0pvnyDA1b3HdTM6EprwbvKUFAijRhEKXvuC6mjQToBmAXkvvgF2VhOI+4mrdU6z2KIQ8+qh6NqK1iW2KrlZLy5ErcZOKqAS+lo6cqwTpnrrjD3c/NlXIkNuiZLWBMPoeu/xr3JG9hg+IUOoS4Jl+Uzp7yVuvZVrJuZsaV3v6d9j0l3eMVOfQ8ZFJbMlQ+923CaXa8AhctAmIHEl0VLRMbnSD3NryngDUbBPpeAOO/52vH0Z5/jYw9eq0zL91iXx/UZOjO1ghzZyXYqSP5O6NA9jkXcQdxO0MLij7CwHi7W3DR4O0NH5M6lkyJRm4O4ZkX6GHHuvRc9nSGn4OsWFG9osYx5gjA6RtbfkzXbf6MoeSmf5tLuqzHNNMQ+39zOL+E9i/8FZw8mLfy8S3K6rsoPlbDdXksuQscVD9dSDR3AxICLfbb9VsqnGSbwirXtmtIwVotiEtqfsPRSArLdx9zR85rByCb9julXry3C2szP0AWFoc5tMB3LUF3y8sXTdKMTlzZKb6Bfoire7hakkJBBo2OhdJgVEcRNZX8lsj+dpd04t+Hhq8dM9DzgbrLALBWkT5q7DFg1rOpULnf4mmDHrTSPZ1/07iGZ9xHnF1wMILWSn4qMDWZPNxOevH3NFJU+UPia5wuhKV92p8Imq09DewhD2fvxnKBdlr54zi7uyozWloSpkR5MTlf2zEIBEBx8c0qSJZMcv84jZiDyfQZkUqW7Z5b60lpZPaurzSBQwdPpfilpWmYmfoXnHDHoqu1VYwCKUv/cRIk9YdPVoZ1hGR6ycpOFef6MS/96tQnfESqgjkIQEItEM62rikCyvaTMqivFXx9sMVn4LGwT45RfFMqMj/BrO2lqj6McuLufCCW7giEIvcLasm/75PpTu87LHYqubzN/5pBZoCKZ
 dtwBBIFa
 4uYUQiBM8R1WmmMxCNRXi0WkBfbpNyDLnuPxGr1LQ0vS5aPHRp2GdJDqU98gnRRHZsDbYMvxdI/WlAtRlCb6EoAvs9B6dBpL/wGNSqMYh5VJZX/IX4zqhZwF9ZO8IEVkqnIAFTzbvpiEXlxeriqF6fEGlJtkEqrK/k1FQP2RHCJguqVlweD+RorlZihXhxzgzgaa6isjFKssS1Mxsw/be4dseJaRU++XNS8HJuge7TF6JVz05XcVgualRSMp/X+dPsMv8XpPzY1cPoI93qXkWR697Vle7LmOuC0yRynsEWxPKD8XJ7SFrvCaF5sMMKwcJzjOTYXDZ6ZZJrcJomSfIB7ZLVsLbzo9ucjXawmfr+TEAzkEIbZi9r8X0xr1aF4tfK6b9rBk1bdKAw3xmtYp/KT+zlzbXEc6Pw5X3p3y/P+fQ6JPKerWt0PqtI91V2aLtJeFsFBHjHg5NdynKZ9U5aZ7q+h5tCfrpBHSltKb/EfvuGgxh5bMv/urxYutGsaF5ppUX8nuNiZIc8QKYVIxAY9fdjc9dFU4/kDyPlFKfTSOemo3rzDaI/bOWD+QR8a1ZrvTScbefMC3AQDDWQme7OEm1+NybY6jlKVM324mmr8t/vyvwlq+wGZYoSoQZU5H8o+m30d8+8KAHedKdUx/X5J9AywC5hTqrh2jYmnfLw+oHeMQhzwB3hRW6L30gnLaB4h70l8QuebuLYypE7fnpZoAvyphy8xbzjk9c82svAsuuGIJ/P1qNRCZSpZwF9Iafun7MTttalGGCxO8LJxX4qf5rgxYuxBUEm2r6z66CQ0xqlohNJu7cwAhrv0DRfIThCeqC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> swapoff kills si->users and waits for the last put_swap_device() with
> wait_for_completion(). do_swap_page() currently holds its reference to the
> swap device until it returns to the caller. If it ends up calling into
> do_wp_page() and triggers uffd-wp, we will sleep in handle_userfault()
> until the user space handler has processed the event and woken up the
> thread:
> 
>     do_swap_page()                 swapoff
>     ==============                 =======
>     get_swap_device()
>     set_ptes()
>     folio_unlock()
>     do_wp_page()
>       handle_userfault()
>         schedule()
>                                    try_to_unuse() returns 0
>                                    percpu_ref_kill(&p->users)
>                                    wait_for_completion(&p->comp)
>     put_swap_device()
> 
> Consequently, swapoff hangs until the user space handler resolves the
> fault.
> 
> Let's fix it by dropping the swap device reference before calling
> do_wp_page().
> 
> This has medium urgency, as an unprivileged process can make swapoff hang
> for as long as it likes, using a UFFD_USER_MODE_ONLY userfaultfd.
> 
> Fixes: 2799e77529c2 ("swap: fix do_swap_page() race with swapoff")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: minor code cleanups, adjust comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>


-- 
cheers,
jose a. p-a

