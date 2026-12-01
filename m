Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B365606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=DYGKt7Wp
Received: by kanga.kvack.org (Postfix)
	id 1BD226B05D6; Tue,  1 Dec 2026 09:57:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 194B96B05E0; Tue,  1 Dec 2026 09:57:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 082BF6B05E1; Tue,  1 Dec 2026 09:57:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D23B46B05D6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:57:07 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6C6D61A0DB2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:57:07 +0000 (UTC)
X-FDA: 85495716894.11.11550C5
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	by imf02.hostedemail.com (Postfix) with ESMTP id 6719280014
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:57:05 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=DYGKt7Wp;
	spf=pass (imf02.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.174 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796137025;
	b=GPREfMV6cwvTlVTmeRXZFqlFcjKoXVYb7CiKupujxkc605FGrZga5YdH5so6y+doDGeLO/
	DqbP2IOLfIj4205u9BYg+J57bGcSRRL4ZgLvDokznVyAUYXYfcxd5e4AczNmvmG+SZoA4h
	ebbLmvp0ifXlrAVApwChmfCvafL6M7A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796137025;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XEfF+0S01mFizWwmMDSGUtkkqNWT9IjeYcaH6xu72wo=;
	b=W/YJe/QJ6C4YIIUzQGyx9z0HPpo22a5hx7teJUqu3to8bQPU+zbCJvkL6WEA5z7HUFY1qb
	RuCzAWYBS2PC3YSyvwD9JfY/pxy+fzRWm01o3YIJCvPCvC4wFYwY6D3n5tzpGr+u6qor1I
	GWf06PNmz9hAN1DX8syF6zVbUMeul9s=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=DYGKt7Wp;
	spf=pass (imf02.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.174 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55ade1de0b4so134371871cf.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 06:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796137024; x=1796741824; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XEfF+0S01mFizWwmMDSGUtkkqNWT9IjeYcaH6xu72wo=;
        b=DYGKt7WpmDy90UqwnUR/ObQhDLSewFyX9xWsFL3BXdkVmcdMSMVqqlzTSQ6DrnFW1j
         Q4bwurM7x9Z3m0kPXtN8X33Yld635Wm8pdMuiYFAb+eQNm0KbBEBtQMlvhsIouZktH3e
         ZzWlKIb9/wM4e/NRAcI/T6ebimMQ84bILxfecuQPxF0064C1UViLeUkmy3LGa/r4bGke
         sN+fms1muRsSW7TP8CH+8yymqRlAUTT5uO8bC3mAKATJTz0p7a9bQZAiVCXLTdKg4Fee
         xl2EOo2pM1lZaGX+dZGUMdfRSBePVDfwoqc5PwE8WWlAmcAEkxgMgUNDip3HnJJnZRUx
         5vfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137024; x=1796741824;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XEfF+0S01mFizWwmMDSGUtkkqNWT9IjeYcaH6xu72wo=;
        b=WejV/sF3hWZJQzFHNSQJvOhNHLdUPQc9x4KS0k7jwPvrQ4qVAzyriKriMbp08WjgKk
         4ZD5PMSbOlmuCiW/oAQbV2d7nZC8p23SPRnE24zCJv3hAOSI3LODDr0YdMAv7+DMTMcA
         /EzUd9Qi4lFh2wDG4oPiGV1hb9QhoZG3fIR/cxT+0h8HEZtX7DpsPxpcwScZxr/yOyvZ
         zVu/pm6ewCir/mmKaLdJQKH361zdn+geyPyXKDh3OMKfavLT0wHf/9cygpev6Z/sf0yo
         Gyf6Q4rL91pKzQpteFulYx6MMu4/vlC9lOMNrimbJ7IFL+FhvUuhL1tT1RVkTj2nmBla
         LTfA==
X-Forwarded-Encrypted: i=1; AL+hErEnCCU+K6rFBUYqE25qjyzUpCF62Nv13x5+0xYVYpve2DKNqmQkjW+St+mruSKW9Y57zXS7EQP4+Q==@kvack.org
X-Gm-Message-State: APuU4Z+H5/f5XH1eLaUz64fZUSZrKr9W3mJ8YrrIs2LFZMN/W6pVrP4p
	/pi50j/6RgKLUMk+1olXVHtVMLjecPclSd6CA/ECi3S12J6thz+xQ52ORezz4uA4MZQ=
X-Gm-Gg: AZFdTZcaMNabyZlcBVPHazZgApkLTMOkm4vO/n602RW0xrFnXZeN5r3hQIOBoHV9UOk
	SyKc4WzE86LLO1PDst/ujEd9T5NSJlquYQ5tj6/U0/S1z6T+yjz24bvv1A6ibMtD1dvavtt1R3S
	HdzTgN4l8j2Hzq2Rz6ZE3FGUaXwzCTC7vzdp0tdyOf59k2Rg2uP8QCrXMNnxVKzYlNp9yVJIvXL
	E0WsRDq1OBZiQ5aFoC757g4+xWCLXVCkcQRyhwcbMNVfXVDoYSBqLaM9csfWVECaYJspw4tpdTG
	0AIlwxj6EHE2zd5hUz+u5bSsX0UODQFAr/pXUKfuhcMSy3T5XhncUlPs9a89HTNTNrInmpLZrLy
	Qi5PFFbGswKjrR+xuVd8U/QpK86kHHkPBHHi+jmmo6nO8QFfWSvdC6jq2V3W32TfQi0lp3igXYa
	BZQZNXngY370gKTHtQ36PONkhgtMLz6IJkiba0I8EsgWDST5Uk9HtS7hO6liXqNfOcqgVGmEPS0
	hKfvlpB0F+9TrIe6MHI6UKpUa6Lx/uW8XvJC7eq9zO+dvxFGATrrcE75xJlTsicITkEcEpZS1k5
	i6XBd8dS9gibPl5ero2jXo6ZElAb1T9qWwGoCc/CteGe4YG1nfHldVIVVmefN1LS5pA2WHvm8/J
	w2H07PSVY1A+gY9K26i8sm5SDsdXG
X-Received: by 2002:a05:620a:700e:b0:949:735c:90c4 with SMTP id af79cd13be357-949bab1df97mr6514796685a.70.1796137024391;
        Tue, 01 Dec 2026 06:57:04 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm1824728485a.31.2026.12.01.06.56.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:57:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 27/32] mm/ksm: copy KSM folios at swap-in without
 VM_MERGEABLE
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261129-fixes_core_3-v1-27-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-27-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 09:56:54 -0500
Message-Id: <179613701470.412063.16914787842119276918.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 6719280014
X-Rspam-User:
X-Stat-Signature: ou5ijd5xbuwwcidg77mtbrhshcag1zbz
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796137025-214152
X-HE-Meta: U2FsdGVkX1//P/SBOdTJ57TxfYaCbJK6ORMBEChgIlkT67lX0aU0eWdXSCAGTwdyTy0wCINiF1z3JaDD1aw4qHuQcxOnBiwfyPchrwzLHzC+QdCAAaKoh+5peJe7dkyp1YBQbRcXCWmnU6FwIKs1VmvklmVnLlrmXVgez9zvEMrLNiVM0uhV8trksXIh2EthuTM16k5ieWXx97DVH15cmXx/oW1VwtH9NAKU0abIIACFFBHSgxs/DGC4cDuS9twSu+POHr1W1Xr7/6qI1Iq5dEQho9b/R2az35wlzfBtVD+fSH1K06FhJVp04USF+yZudiXrFfwqLzVFeRZTkJg5ENSxMVqR26/O4KJq47Jfp9bkzN6jim/DDWXS/awS4jAQg5z3g3qkt9PxAGevAMcsQ2li67ZDb8tXbGa7ic8l5QMoFyeyYqaBDQXXvCNkfKmuVAarkaYwVj47+gIPCytIyY0p5+LzakrqElws8QtCp1VPJfBFIUQaTQ6QGURDAp+GuC3lC/Djy7x/D231NJw0FNeTlQcKW+CScJqFuOiAtwSgorZFJ3joWSBBNtuyY6EHOs8VxppRJtiHM5bXnbLIyVXcEADSuu0k000w8nje0BnUNI9RoLbE5y4FfFrKZDK97BwO4Iab9n5HeqZvjF8GU4z3a/qsYVYUwO5Hp9hyggqy0q4zgvEQ/xQpRQA3YfNLIbfoTN1efMntFjcL3o4lbNY2H8/7XsxIEtZlZKR5hQpJLVX6AcXrL2bJKffwQH9hMJoTzAiobFUqfB7y/KQl0EHYhINIihDr89tJFvFLhdOIOd0pZj44Zp5jVMo+upBRhhJT9jiYNdgQyL9FOV8E8dwViwOo97ok0aZVcK0Yl8p3zN6fQtguzkTPzKhx2ZfjUcgJiadoRRqKtw9vRwb3eybW5eYUZVxf99dgTWr4NBnjHWcvqlem0bIGweYgd3ffffRk5zP1G4KJJ87ZNZg
 4/UuM3Oy
 0iVZiZWj5ALge6CyJrR7MMbvIXtwGziAosqF092Iu+RxOhfObiN3eUxz0WSfWh2keYURBnmTvfi4ZTLvY1DjOUzvsvslnUcgGjoNf9at16U6iedgiqvq5OGx6jiDBh/FX0SDQ1v+oA95bcRxCozcqW93RXf9aceQyoygMnj8ppwofMMquG//MVFrOBlwvharsCUA4A566n5eblArHZYLfcbPiiCQ+U0A6cCzEoRTp/Voh1+sZhcsQCUUxsZd3MXgCJwWo9gH3EU7mVzaBhzA3JZpRMcvARNedHTUYUq+fZV3JYMcn8CN+WSYN0pAbFemR6kiEY4T9plYTfPWb0I3L5PYN4ZHb4Q4ouDlQ2VC5Ol53LnGuYUNZX9gsipiPPLNbq4mvB1mCcrtNlQHDE1lxGzT4srHeWlLU59Ut4oKR/TQZEm84pu65GCkyyqWEV/3gUvn/bFjm9p12GG0gXYOrU7YdKp4PUnUzdX+hAIwUpoxUFUezVnJosmy81SxwhVlkIT3Qk4/2nqrSbAjRSMpwPdaLoGsbQVcenjugw5gkhHQKvFOOR7TytQp6nYMOTq2r0pBOITtfceMf4vutlN0DO2dN7LeqztghM5c+5toiC3WjboDJB+bey3xIkzztSgxAu+DaRSQ/vvpZ5t0=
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
> So far we were under the assumption that only VM_MERGEABLE VMAs may
> contain KSM folios, because we unmerge when clearing VM_MERGEABLE, and
> KSM only merges within VM_MERGEABLE VMAs. Various infrastructure (e.g.,
> rmap walks) relies on related properties: for example that a KSM folio
> is always mapped at rmap_item->address, also in child processes.
> 
> We ignored one scenario: when unmerging, break_ksm() skips swap entries.
> If the KSM folio is still in the swap cache, swapping it in after
> clearing VM_MERGEABLE will map the KSM folio in a VMA without
> VM_MERGEABLE.
> 
> Consequently, rmap walks can miss such folio mappings, resulting in
> the KSM folio no longer being reclaimable or migratable.
> 
> Worse, until ksmd notices that VM_MERGEABLE was cleared and drops the
> rmap_item of the process, rmap walks still look for the KSM folio at the
> old address. If the rmap_item belongs to the parent process instead,
> that will never happen. If the process calls mremap() while the kernel
> is migrating the KSM folio, mremap() moves the migration entry that
> try_to_migrate() installed, and remove_migration_ptes() will not find it
> at its new address. Once migration frees the source folio, the moved PTE
> still holds a migration entry that refers to the freed, and possibly
> already reused, folio: the next access through that PTE will hang, or
> worse.
> 
> Let's fix it by copying KSM folios during swap-in if the VMA lacks
> VM_MERGEABLE, like we already do while KSM_RUN_UNMERGE is set.
> 
> Note that mremap() in a VM_MERGEABLE VMA can similarly move a swap entry
> of a KSM folio, as break_ksm() skips swap entries. But in that case,
> rmap walks will find the KSM folio again once ksmd scanned the new
> address, and we cannot end up with a stale migration entry, so we'll
> leave that for another day.
> 
> This has medium urgency, as an unprivileged process can trigger a
> use-after-free if KSM is enabled.
> 
> Fixes: 5ad6468801d2 ("ksm: let shared pages be swappable")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: code cleanups; clarify comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I could reproduce a stale KPF_KSM flag through some convoluted
interactions with vmsplice, swap, and toggling ksm.  This patch
does fix that.

In theory this could generate a UAF or the hang as suggested, but
I couldn't find a way to reproduce that.

This otherwise does seem fine.  I am now a little worried that
toggling KSM can generate some other degenerate race conditions
that aren't otherwise covered (haven't looked at the other ksm
patches yet).

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


