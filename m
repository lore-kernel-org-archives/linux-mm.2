Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F26C8606A33B
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 18:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=sALpEsNI
Received: by kanga.kvack.org (Postfix)
	id 131386B05B2; Mon, 30 Nov 2026 13:14:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 108B26B05B8; Mon, 30 Nov 2026 13:14:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 01E846B05B9; Mon, 30 Nov 2026 13:14:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C05706B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:14:10 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4C093A8999
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:14:10 +0000 (UTC)
X-FDA: 85492584660.29.FFDB92B
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	by imf02.hostedemail.com (Postfix) with ESMTP id 4C2608000E
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:14:08 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=sALpEsNI;
	spf=pass (imf02.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.53 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796062448;
	b=5vkIvlStA+UMSrnyIFIadvvEYqjWCs0+Lx/sqW9ZZoORMB6nhsRN+CGHZHWM425ZQUiXTE
	7lW7hNiOomB5EASvR2v926Ni0bWGx/KYf8ct/AH1kf/q16hzSLIAg4IWNb84w15p4/Awns
	bzOWkSF+HrlrcY+9+H4Q8uU28dE04X4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796062448;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vJIYckdDX3+h/32Lg6ZgofafJlFz0D8myHQvf+tGp8I=;
	b=YVD5RPcv/HzkXRajHvMr7I9XWGkflEcsieBksQ+Xu+JCPPVo+0A+rv50V+/IvJ9j0RJF9f
	VMNCc3vk20l1A6gGKEPkVgjBjJS4JjgAS/i28cMrBZd5946/7CTxiGn66pB/FAzB72dOTu
	H1u2p3Q1o5a/UxeoOGhivgUEl/1+R7o=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=sALpEsNI;
	spf=pass (imf02.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.53 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-91ebf4cd218so95379496d6.3
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796062447; x=1796667247; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vJIYckdDX3+h/32Lg6ZgofafJlFz0D8myHQvf+tGp8I=;
        b=sALpEsNI/sgqNisP888cSSrWbdgQ0HPD94Xhir2dj5liBTYzmy9YhmVUmh2SmdlgZb
         pUPjhgGvzGk4LGCF9Zkwv9cqLgsIj33aICi6L62yAE/FhOfs5w1Lbrl/TX7wQt82iD4A
         htBpYYetXJOKHkYx68eBIA28dw7zjSf6QH/JYKeUiT2+122zS5CSEpbSX/ltDeIB/7wa
         dhoIwv+yoE68f3BbpspW/Z6zJ/Ub90owmVAWZlwWOGJBINs0ay8osvuFo05e0FyT29ET
         53mp+aFtxI3kS9zRI79URbRHLJCCGlHPSkXWkc33r2FLjBj2fT8atqdmUzzaV2Q1bfc3
         RWag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062447; x=1796667247;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vJIYckdDX3+h/32Lg6ZgofafJlFz0D8myHQvf+tGp8I=;
        b=Q09hbSlBDVQavHh/bMLIAPF6krjvt3Lo6HiLFOTzWbljbvqlce7GoGJJv5I+2dGHNg
         CRoANZmni0qumC8l/++8+Gh13aJ4XW+9ewzyp8i0DYTpq9nfJrxC3zmrt7+v723mZtGv
         1HffJb4uwS2F3+wNFHk7xcjHB6OLWAnB7qFl50tBhZfAbijEcAvjS7/XHEDWCAbCdC7H
         jVGiPr44VpoIkCVFOWumU8kiUBUAxxAs1miSvrASQVOc1qd4yiHtj4HuDV9e/l8l8jkA
         pwO/sAfOX1E4swtNnpRn+kKprlj6ZyTzqGoviP7tFcZ/IdB2sPeKttNAt/YqtPV0xkwy
         K7/w==
X-Forwarded-Encrypted: i=1; AL+hErEDW9jcmwJUPprWUwsbMmo2FFugcu5qnapMOZPmaJvl6ms6krsncPcoptoteK6BRJqzdfcaOnUNVA==@kvack.org
X-Gm-Message-State: APuU4Z9Izh/jusGiRNRmyAT6olth3dXp8TKP2qaAA3gyeCoMRafQ5/+y
	3dhTqFsJX6FRC4CknNXiliXKeU0a8SbeLrTiLI4+CASr5lc/MM+FpVZ6koOCDIvUOTo=
X-Gm-Gg: AZFdTZeSdl6+vVpoLNqzhA3UcjwAbWhaEtdzJp0OzgGNJcHP6rw/3OGsbCibu0F8dD8
	yVGTAj/IHy2++CmZDbVGB+5Dt/vmaDOQVodX5+gUBIaKw2SySBkovHeYFaBPr8iy8XbLWZx0k93
	0AsUycKacOPzx2dW/WOeiDaK2JFfASOBO9qQG+l4ZnaskadA6/+MIBQbTifqHZ+p0fFKVFF0UuR
	3+MacNcxsijSz22HncjG3uM1gpDlN8a2eafGThxh0LR7ljrNlB2hf07o2Yo8xgtrg54+qHbcD++
	PjepMRpqpMSoskWhi3Su/NS71XRyd2umG57xDph5PRdE5oMMLVKPQuJG+x+VzB9eeb4ij5OZHKo
	EDzhqTSZcYwx091bnZE2HkVQzakt+qkQS2Euv71tOfO2vL0BM7CB1/M/NTCqIURq3LCKiahIsj0
	MQakWCDC0GvdmGbN5C67qzWsqQyOVd220sbsixi2LpRRCyxhGIeYHYj9SpWgL8ceCTsabRwK863
	bVQr/heXkerBbcI+J/0zdWiGtW+0aoAo0Pb7ezJTiTR7YINYh3hd322oeH7wwkmHj6yfaVFVFGQ
	y9y6BJf5DxF0kuDjIC0+5Q/HaOzoSXBfhiazW6/Avvneb0eLjCm+2GadDbHTnUF46vrZzT+tYHM
	BbRZo1Tpr1wwy363+X+N3PNpjfSDkIA==
X-Received: by 2002:a05:6214:8622:b0:921:7b03:3fa2 with SMTP id 6a1803df08f44-9217b0344e2mr331996596d6.55.1796062446965;
        Mon, 30 Nov 2026 10:14:06 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134bfe82dsm298696636d6.0.2026.11.30.10.14.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:14:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 23/32] mm/mempolicy: check access under
 exec_update_lock
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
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
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, Oleg Nesterov <oleg@redhat.com>
In-Reply-To: <20261129-fixes_core_3-v1-23-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-23-f66094116801@kernel.org>
Date: Mon, 30 Nov 2026 13:14:04 -0500
Message-Id: <179606244459.412063.15223256711330589043.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 4C2608000E
X-Stat-Signature: 85m4m7juphd3wqtejsorc48hcd3h11o3
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796062448-187462
X-HE-Meta: U2FsdGVkX19N+K7qKh3jRbTHzfTfbheGI0+ulVH3WV/oTP5PiOxhN4ppc2VBu2QwWLI3lSh4wLoPkBUfJyf5q70Zztr7PreidoO+hDRneDhgaHp9X/f0O7zF+zCjg7AcN9RMhW7wuyB9tIR3QVz7Y7nq/ANuETXtu/JjtZyFjVnAyyx2t10xveYy/rSEqjweYnUCJarY6LoQ1F06A4z46I4leUt97f+7H5JwU+BF7c5WmWyJej3aTRUTqIWkfQ8B7BYO7F7El7t9U8D/0XRWFHiUFzDj+wFyFBL1/7341pNUR4Uvh6cdURvK5vMi2gPTKZw+omNbCX8HRJocoR0P8a9S9ZqicQfEG5Q08TResHIk6OIY4FLFN6OFcsf4VbG7wnED+3iPL54TXtiChBfJScCqP9qQoF3XpzzdDpOveN6F9vqwlJ0ZsncD++c6PxeJ2DCfPX7kvpSg2wswj66BIM3MN9esHgdpmX9W5+Yq8ATpwjGIy1WUKk6Tbk/JuBftxNaEEIfhKluN95AE6fvwXPH13+5K0I6AzXSzqHO4hYmsyfMB58jq7SsiGfops/yg4WfOoBalL7PtOXPvZh6k21WtDX3qOS5R8F4/ngpJ4utY4G5dFwX4PijaueCsX+QWps1wKHW28s62KUd7dBgZ9P4Al7eiBwL9hMg3IogvhPgsh+skIfjUPSViNXOwG9B80TxRCNu0UiBFUgQqIZb2dZJaGjATek9atgOPYfhjbF+3z9ymN0g9CXwugl0rrIG8r5AUNPS8//+RWlbeox/NNTOUmNXDvhyXI7gVnqIhtIwb6wVFpkwyVZEddxgMeA0GA/eLqv2Kr3KRDa5VDYHe6mxJ5OzsQ7BMkYDXfp4sUDZhQebjUqY00hvW378w7Wpry3LdCiB9MhaK7QpxIdPrDqENk4ogLJm8My/TLuHifaJ0swcI0zAsWmFoik5rmwnqC2ASyTz8VU2TYUR83VB
 wRhBHRfx
 8bN3WwwP2Kjp8YfIzNIbp+5FsyYvaOzgiEhyuWw7D9mPOxTnbJRdN7Useu4k8wZLwVP+p6rDy5BkPsojGfl2tyTo95Z4pfYN5DcrQYBrFYSFFoa+YhX/TnQSfw6gwV/DzdT1zNDM7cozNI9jcg7lxXEiI4RR6t/WFfIIPc34vFm7FRrlhKB65EgI+CXvavBYhpqOmPO3S++cQEDi6kRSycX9KPKcN6r7zw/oNwGCBiciXrvAhabhH532S+5Cco5H7VkMSiBBiHjF9D53I78lEBR9Efmmd9/4TjFIR4hliPLRu2I9ZgQw0zx0BElcpc/Zt3JX16/HYyeFGK1by7PJxoA68ZjHcK6Bpt71BZm+DDhR8RPqLTmPXThdTj5yqKQf+pkxIQw472aXVdZ6bx9XcuvX+qhRA+RvdMtT+faIC61O/Kn+I1PznwSAmUanDtQqwzjRNr+dnpsNzXLB00IsIkEA4deATnFEYaa0nyRUF17J1XEP81Bt3tPV6Kbr8ONlfe2RSGjPtqJGLQGSEJa3aQWNKrhLVk2JDJL8oF2tgjnbmP40Of99qcRvjnUFvH/Fk12Z8qc7SBgKceMAyfMVcbPHp5Oh/yjxQrJKQC2El1T0gSnJw5EvdxDTyKSK2OIE1NyUO6b96ZJsX14I/22/sexb0iCijJK6xFZu5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> The access check in migrate_pages() can race with concurrent execve(): if
> the target task execs a setuid binary, migrate_pages() can migrate the
> pages of the new mm, which the checks would otherwise deny. The impact
> is limited, but we should just handle it consistently.
> 
> kernel_migrate_pages() calls ptrace_may_access() on the target and takes
> its mm with get_task_mm() later, so the credentials that the check sees
> have to belong to that mm. execve() replaces the mm in exec_mmap() and
> the credentials in commit_creds(), and holds signal->exec_update_lock
> for writing across both.
> 
> Let's fix it by holding the target's exec_update_lock for reading until
> we have grabbed the mm, as move_pages() does ever since
> commit 13f77972b94c ("mm/migrate: find_mm_struct: fix race between
> security checks and suid exec").
> 
> Regarding dropping the RCU read lock earlier, as explained by Oleg:
> 
>   "kernel_migrate_pages() calls ptrace_may_access() under rcu_read_lock()
>   for no reason. This is a leftover from before the commit 313674661925
>   ("Unify migrate_pages and move_pages access checks"), where
>   rcu_read_lock() was needed to protect __task_cred(task).
> 
>   So we can drop the RCU lock right after get_task_struct()."
> 
> Waiting for concurrent execve() is not really relevant, and move_pages()
> already does the same.
> 
> This has low urgency, as the impact is limited. No need to CC stable.
> 
> Fixes: 313674661925 ("Unify migrate_pages and move_pages access checks")
> Reported-by: Oleg Nesterov <oleg@redhat.com>
> Closes: https://lore.kernel.org/r/ahMt6xyUNnacZU8-@redhat.com
> Suggested-by: Oleg Nesterov <oleg@redhat.com>
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description and comment ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


