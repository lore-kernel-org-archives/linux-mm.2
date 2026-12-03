Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5D50606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 05:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=U76omKhF
Received: by kanga.kvack.org (Postfix)
	id BD5B76B05B4; Thu,  3 Dec 2026 00:27:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B60D66B05B5; Thu,  3 Dec 2026 00:27:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A00AC6B05B6; Thu,  3 Dec 2026 00:27:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 67F5D6B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:27:32 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D8A021A057A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:27:31 +0000 (UTC)
X-FDA: 85501539102.13.B7C8EFE
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	by imf09.hostedemail.com (Postfix) with ESMTP id D71D9140005
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:27:28 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=U76omKhF;
	dmarc=none;
	spf=pass (imf09.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.172 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796275649;
	b=XHs3o/yJII5n60yCGoHECApJc6QZR5xWHkVLNGgTztcEMopuUKfkaEpK/tHM8GEj6Bhwhn
	lO0Bdr7V4dIfDonPw8zNSQhlM5sSGa1LGgFqE45k1mMcVguNI/aY5C5zrPVPr/w8nL7L3Y
	CYsRkGmmDSLYZfc4f4H3OnIPJLA2OIs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796275649;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3oAE/g5lTSCNAO/STdfn2kdRtUI6uMRb7d/xOZwFAq4=;
	b=0IrBs8f2wzMROSvUOfP8wIQM4PAa9AWBjWVym3OtqxNvo2t7htsu5/q0QMxdFs5ejKpuad
	6G+NlFo2kzCodbnb44fgskpFmPSzEN7LR3WjpRpG07EehLDHEKyExyLtJbiLPjlAb0GHWj
	ZzsMlaqjoFr3TwnaWSUMe/qhmJzuG90=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=U76omKhF;
	dmarc=none;
	spf=pass (imf09.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.172 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-9495e8ae239so1503366785a.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 21:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796275648; x=1796880448; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3oAE/g5lTSCNAO/STdfn2kdRtUI6uMRb7d/xOZwFAq4=;
        b=U76omKhFVTCLExmT1IcnW2+qC5nS3bMO1nWN8mxv2bYyT4S71hhNO/NfIxVIVf6t1L
         a7T1hPJ7YxLOr1L/NHaXdBD3p13VgSIAkol30I/2FESJjSCB5JxKTdV1hEdXprDUg3LR
         /sqfG3Clr6fLfL6PpgMAYDLG10Q8aNCOprHJKXL8d7eAb+/1FT4VrIG6yFWwP/6P0gih
         fVwSwiCTN52g0tKcllu9dcLRQ+8z/Hkj7wP3yX3M347kZTYD5sFozQPBInCB4M5puNso
         I9TlJXs78HCQjKYcAM4lFw7+z2Y2p7QGLEavY4WIv4qSzcXf+95d6ZIsaqSdtSVlvKUm
         +07Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796275648; x=1796880448;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3oAE/g5lTSCNAO/STdfn2kdRtUI6uMRb7d/xOZwFAq4=;
        b=ds3/KepNsnTIVm7gI/yVnzQRBFiMjYIseocdHN563iCCneCatN20SlhMBPtUdYzozW
         UUzh4MNs30roVNi4fVnZ6USfiiouflqU3RKC5L1eZDCx2/YIERttarXFEuw5uoz8uwVQ
         o2RUMt82g1/HkSLV7JLAb727fiNh0Hedk59jDtgrAXWFWU6e54b3oWA3VfqXloutVljZ
         AexgqT8sFaKyi7jVSdiL+61hRa/vYahoE1EqKckqbYQLFCyFMSSqf/ihXc4pw5EaA+d4
         TpgoBROlIDIKQvmXbvCcoRsR9GHhx5zZ2G55ylB0HZQaBFmmxmCdzKL0mkL2fR5aw9IQ
         M1Mw==
X-Forwarded-Encrypted: i=1; AL+hErEQu+w0yOdXGv3xeAVnNhSRR9Kj62mJag/VowFU2ZPm8QouPqad1YpVqJfmZGs8sSEB4w8LOfc2Pw==@kvack.org
X-Gm-Message-State: APuU4Z9PI+BTcPFwo198SXH3+EX6HzKHJgwi0/nqXl0I5arix/0etXFd
	OXAbnzEVOvnI70SUaKSZYHnNyPcG0E3iAXixt+HyCe6qo4nwsQOi/E4HVekFoq7Blsk=
X-Gm-Gg: AZFdTZca0lnyR/NJ2cChz4Ca9Z3Sy8e7TkxEyucKlTt4AQHlJXX5D6ypep/sZh05Er7
	auB6gAD9ZWsEkCRyz4uY6vyvK9vCxQnjI3MvQdJRsV4qejDlBQhtdQerbq3d0k+g7uUsctIHxE+
	AmXI+MbXtXEXxCbVYrcoEUEpK3MlU0jc3E9Uykv4kTLU+OVA4d81hFPP7Oo/wnInFFIg6MWebUs
	o/5aHeQbS2VPQeX/JemB5335D7x5bD7RlNPQDcVKmH4pSTsifGrU51oVgBRIgp/ZzhXJ3TT1jhI
	vEfw5JsqZx7y1zebcQ2LukgU5E8Vl9XF/ZTsPeBxhMG+nnz9ir4xrobpiVnas8OtgkLahkQ9lZx
	x0MyI/FtHyyYWqDGtnUAe5gp7W69c6oNax71KPl9HIuPRS7flzbred/R9Gqs2bGRy0kDMHu8CfN
	0fOjkXixZnkVemUA2LLvWQJZ/OjS+iWlEXTUnlgcwFjlCO6eG3eESxEfURfDeYtgYxq1QkDBNcG
	GB/D1SDpsA+9gVBzG8DXaH8CwGvW2HPq8LsQW0EvevqDgxx/WhcQ9iFM+dSpBMw0thqkdGFx4v9
	e3HXzVmQQz7HKYbiA/qzBFp7Oi/NTX/WftlZhUYlceAQaQUs2/GcJ1YO7J8MpvV5IuOMTjgz+oN
	FH0r0wB4=
X-Received: by 2002:a05:620a:6494:b0:93e:bdeb:f067 with SMTP id af79cd13be357-949ba9fdbb5mr7335469785a.48.1796275647941;
        Wed, 02 Dec 2026 21:27:27 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2250746485a.31.2026.12.02.21.27.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:27:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 29/32] mm/ksm: use a migration counter to detect KSM
 folio migration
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
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-29-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-29-f66094116801@kernel.org>
Date: Thu, 03 Dec 2026 00:27:25 -0500
Message-Id: <179627564549.2841792.13187972375134523049.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: D71D9140005
X-Rspam-User:
X-Stat-Signature: 5sfs3nanhb3y7fcp7tuiqctr1fzfuxur
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796275648-571192
X-HE-Meta: U2FsdGVkX194qakyvL72teZdzKNGAY3RSe9AWJgRjXRq6UJB1MfZYQq3DQGS7KjcomOAqfUqeEVlzDHXVa70R/eNhc5iVn+LuREMF34weBLopdWQ4c3RCpwFRwd7e058l0wi7kbw7Gh75ff1TRsWFr8tXIfWy31hXi1RR0fFvYesuutQkbeGHRKw2cgd3Ss1YCsxqbcGWWU22GgPse4uyqc1McOEMs4UP5BglzNXILJkkYTiyPJfXtKZ9Loz+v1debzLYKaPwra/2tqKU1oBFoAA+XF9RktnVXqn3djtrYNPAfG7oUPympmr33Qe0M+9br+6viW1087HPtA6cr925c9m6Rq1GG0605h/mMRLmOuFU/+9qa6BLhblkVjItN0BWQpVGDiosCjKXlKVeg853Hbwi87/pkW59wNSx5gTc7zqZX3E/MVoOgB+4tdBliSs+Vml6Gax4va4MMWYJ2SwSnnBCmcMiwnxrt+yzJ1IWLrTup1b1CXNIxbPzz1B/lSCdMRkitxh9qd+okEZ4Bl8Mp1NR11GeqeEypmrU0oRIHbPQzmbFSdsSfD7rbQ5iq2DwTjugwNFB0d2wz96aOsfcq8NskZmN/0QQmEVxqi6Y4SsZ5ZLUNb8AXEmUocOGAlS9Ay9oDqipADZ0x3BN+wTJIH/WzhKinKCNYxRKFVeNxHg1lo6jYsMK2Ta7x7uXTmqAkvaMAqDeuN4wgarZCgB5DFPzlJxukKbMI1WbgHpLuf1Ug46EAT0E8D54KFdRJc5H7KnPOLqhSbgqtNayJQxd8Qoi6Ija9SXGBVEkFZT0rG5s8wpaRc9wqIOnN9+dIjhrMSk5tXjQhRhCxJXDh+MachSzdQh1SNqh6MbYIfkSGzTwRjwK2VC9VpbvnWwhC2KCvVLEZGgOYArgPq+Wu/WVDKXmWX6jvmZSfbbTFPZQcyDB4VML8PogIidHYPSHu42XduZgn4tsvMCpMXpjZU
 RN7NIefs
 HI5d78Par/cbCqWxyXTTDx1f78dTFw8PQSutZtyxFsec2H1Q1gP2pzdms4ZHW8WJlopKt0M0ulu7+R2XCA6GXHFj7uboOhoNMBJ0JPmXVxNkBA8lSbyMKmoxvy/3bOzRGvC7xIVDp+JAV+AuBFRjmyGnqkyp6xXTsY6ZjIx6bS3E0B/eLTK7GhqHWypnBAGe7U5vaG6QIAS7ySJfbs0Vdd+q2+3rFeJFk2LpYyBAbjuDV8a25dXpVYLdnA8CnS2aDy94+8ECn3scju7n5rIX9pG+BF+tEuFmq3Oe0H73ZoVoDNds8auXa4lzVPjtpqoXNlq5rzs6s9AWTid0ZOecXydWJ9yc2YAb59Z7Fj6X87PJFxMlEN7mvYUMQYjukEHkPMuQlDGw5YaJUzYc2FtGRXuaS1+vcG/qvStcK5oNywgZAI5SaeAWL1SAVII5F3/asgbvyynt883cFyU/xUPJb0lkAmvhjDL1UcRvg9DMZmgQ9j6YVmkK2PA6j5O3KlpljLtu0P8NrjcDNpaS4uJO0l/2syKwwEvHwZHB+TA0A/ZfDlTODCRALd4TTntteynroCPOaxluHqNOs4Vz0AOqOgHLSsg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 11:07 +0100, David Hildenbrand (Arm) wrote:
> ksm_get_folio() holds no reference on the folio referenced by
> stable_node->kpfn. If the folio at stable_node->kpfn is no longer our KSM
> folio, it was either freed or migrated. When freed, we can drop the
> stable node; when migrated, we have to look again for the migrated
> folio.
> 
> However, a second migration might have migrated the KSM folio back to
> the very same page in the meantime: stable_node->kpfn would be
> effectively unchanged and the KSM folio is still alive.
> 
> Consequently, we might remove the stable node of a KSM folio that is
> still mapped, resulting in a use-after-free of the stable node, for
> example, in rmap_walk_ksm().
> 
> Let's fix it by storing a migration counter in the upper bits of
> stable_node->kpfn, incremented on each migration of the KSM folio. The
> existing check whether the value changed will then also detect a KSM
> folio that migrated back, and a freed KSM folio will still be detected
> as such.
> 
> As a pfn never needs more than 64 - PAGE_SHIFT bits, convert
> stable_node->kpfn to a u64, and use the remaining PAGE_SHIFT bits (at
> least 12) for the counter. A wrap-around would require 4096 migrations
> of the KSM folio while ksmd is between two reads in ksm_get_folio():
> not relevant in practice, because even two migrations back and forth
> would be hard to hit.
> 
> This change doesn't grow the size of a stable node on 64-bit, which is
> what we care about. We don't care about 32-bit and likely we should make
> KSM 64-bit-only soon.
> 
> Note that on 32-bit, the pfn will always reside in the lower 32 bits,
> and every update changes the upper 32 bits, which hold the counter. So
> even if we read a value torn by a concurrent update (2x32-bit accesses),
> the pfn will be valid, and due to the existing barriers, the value
> cannot look unchanged after a migration.
> 
> Rename stable_node->kpfn to stable_node->kpfn_seq to catch all users,
> and add helpers to access the pfn.
> 
> This has low urgency, as it should be extremely hard to hit in practice.
> As this was not reproducible and wasn't reported so far, and the change
> is not trivial to backport, let's not CC stable.
> 
> Fixes: c8d6553b9580 ("ksm: make KSM page migration possible")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Did finally reproduce the UAF.  It was very convoluted and required
root to get there.

I don't love the new counter but i don't have a better suggestion so
bleugh.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


