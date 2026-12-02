Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 803A0606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 05:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=HNd+a4hJ
Received: by kanga.kvack.org (Postfix)
	id 867216B0611; Wed,  2 Dec 2026 00:55:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 83EF76B0615; Wed,  2 Dec 2026 00:55:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 754986B0619; Wed,  2 Dec 2026 00:55:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4532B6B0611
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:55:11 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id F0E051201DE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:55:09 +0000 (UTC)
X-FDA: 85497979938.10.D0E9B56
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	by imf27.hostedemail.com (Postfix) with ESMTP id 1540A4000A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:55:07 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=HNd+a4hJ;
	spf=pass (imf27.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.176 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796190908;
	b=EPTQGtiKDfwFzSKmZ1U9z419FpNl7HMn/W+q4R2NmY4z6ZP7FT6OPA9mZ552yJLPMo+eqW
	AWyDmCmCJoGbDlqKmEGhGQDKlfi9tG8OxEloMn/5ijbtmZuFQ1ZEWnLnRf3jEX3pRnOx2w
	shJum4rbCVPW2Fti3AurJGgefoEEfd4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796190908;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h4VLsHrjHvKiOH4gJn8QoYhhEdUPahF7NNhS7tTRSvk=;
	b=MMJ/d2TfoFeWr6DGcgtmSrw2Oo5O91zLaDxkcHvmAwm38qYu1s4QSm+Om0G3A+ZOzxr2BN
	mj4ME7c2dCrK5BGtvkprooLVMQEcKp3hpbri5Shv9UgfUUf6QYs3T2OeBT53RUUGUZ2fEO
	VUIoj9jaMMqdCiTZxN0xekwkrf7uHQQ=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=HNd+a4hJ;
	spf=pass (imf27.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.176 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94a08e4f95eso580495785a.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 21:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796190907; x=1796795707; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h4VLsHrjHvKiOH4gJn8QoYhhEdUPahF7NNhS7tTRSvk=;
        b=HNd+a4hJI0AZMab7S7fiIHVCShdfV2CU9qJyF+ucpmRNAjRF6LLyBc/ug3aHRsAPW/
         PbRA9AyX3r/NEC1Efo1B3fSRjwm19V3rT3+CSfhC9U3fe7YUv/dyk0+1LfddZP2WYCS4
         t/y8dS7a+3I4nUZ/KRzZnUupv4xPBTjMwQ6SVtkLPvoDfDMk7Ddqpsuw1fmI+xysUxqM
         NfbhnxZ89YK1hGSHsIe6t6cHDQWub3bkGV8s/FWUy7pLiYjbIjN142+E+8soapjGqN9+
         awmuOTLaxOeBc9c1Xc9VB0lrCuafXcCD2GyZd9HPhsKeUUVaDdQuhaP8qE8ePI55/P9x
         VHPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796190907; x=1796795707;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h4VLsHrjHvKiOH4gJn8QoYhhEdUPahF7NNhS7tTRSvk=;
        b=DJisUF+Vhy5caUmRx763ogFS15GLXZ3LRGwrRGWL1JPxIOj737PhkawmRoxgXjlPlL
         kb21wugYW8ooZWQrq0l9rF3V8i1hi7ELQ1hNA1jKM9oXhoiiR2KJJrOkNfOOmu6b7eyd
         zdy8zWP5j++M/otVvrhf2wI7JDaXogL2DwxYSU0FLVioudnQyvJAXBsKw6anHHSrfFIr
         4Km6NnOH1cstbPXtfJMuFCYCw5Q+ORsjYg+NOWVmt95PXuv0hSe9kLjcHbW67n8d78M6
         HKCV1nP8SEX+j9DExM2CIQX9k7GXBq9tus/uTsFcBZRL8HG4a/vlzOlWwp4NEOEnkf7f
         BUIA==
X-Forwarded-Encrypted: i=1; AL+hErEFkBsw7fOYyN5V6CZ57QFAkgipfAclB/ExeGuH1BI7Cr50a290ceB6RdpjQ5t5znyuHJVsjZSIdg==@kvack.org
X-Gm-Message-State: APuU4Z+3sRvEfwC21CgY3x7J49XmmaWqDrVDPLUy4KYVyo9SIucnV85k
	8y/pMbVWgSzR8fYGOaOBr97xvwJVxs44guWeSu9u1Ouv+SaEk4oY4dcI1pDyT2sDje8=
X-Gm-Gg: AZFdTZeWls7+hd5oR2iW+TtUcuOEUWYFkn30p9P6ZpSgVjoZBSt2x63zy34U1ZUTjez
	Sg+soOV6k0mPLST+5BNu35chNWfTEQUM/zyl3cA8tQnFh8lAQWB46LFkJE7ZRRrQR6iDJlsQ1tB
	xQSlY9+th6p7rFMXU91U6XGuCnhr86lOgyrs9yC96jsUpRjV7/ZEuC1IAt4Unn6oMwgwM8G0IpG
	ogkI2Q2QRild7Dr2HwehVsl5mZlha/oZhkGUcgVLREZoIe+IUaqnfnNWq26JcOJKxSixUIpUMbm
	fJVnJnoW9eZczcWylZcSqnEzG5n2TQJV1oC5Ju8r31ZW1VXeaaSW6waEnnWS97xnNZf8Fc9wuMD
	OsetvWRa7ir1SsVqEq5EOqYd0gNzu/Wy3TzuO5tz9J3kyjF/M7FdJg+TtObR4bIW/UlclL3elGg
	YN1F6ESUPHgnC+Wm5eflezbk+vGYLNDtr9Sdv8YikoLECAsn04pNA9aL993WvHXa9RVd4SAvdV2
	7eN9QSKymqqzOkq9/wDoKKfkSzDkDDjJwstnB17OJYCIz8qTMe73bzayjmSaH8yJ/6n9fveAZPs
	42B72Ruv/4ZA0uaipWLnI9hduJZy+M7+BxVYG0a47nftb46ejXL5M4Sy55LW7vPYRmL15DScF/p
	ZwK3ix40=
X-Received: by 2002:a05:620a:1a0e:b0:93f:5754:4eb6 with SMTP id af79cd13be357-949bab0dc04mr7318426585a.49.1796190907214;
        Tue, 01 Dec 2026 21:55:07 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34ad6dsm3012489485a.12.2026.12.01.21.55.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:55:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 24/32] mm/mempolicy: reject an empty set of allowed
 nodes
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
In-Reply-To: <20261129-fixes_core_3-v1-24-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-24-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 00:55:04 -0500
Message-Id: <179619090494.1767256.4287449844580326358.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 1540A4000A
X-Rspam-User:
X-Stat-Signature: jk4fmzadnnbmpm6tgmx44qsefdhu9xtj
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796190907-849687
X-HE-Meta: U2FsdGVkX19A16+scOGWzwSMfAsdFTEm4RtVo+End1fTTNOjPRsdWlIqmQk4De63WQ+vi07ZDRqUnWLdBwYLhZOCPzGiTa2fJXfrlOSrHx14CcZn9OVBeBxQD9/tgbXkqZ4sD5//kzuXL8GYlGNdePpb4kxrZywIjQG1V4uOjdqrh/Xvm3h5sN+qsnCWsz4c82EuzbenW0aUQsQZN9i2m3iRHK6LRM3ayJUPepNKjJ0dBmXbE8JkJEXIHEzSfcC386dlnI0h+O5WBcNKrVQ+qweJrm/ooXOOmT00La4IDiS31s7XSLPu/Zz4aeWgnnUOpgrazjfB6wD6jRdhSW1WFuCUbgHOB2ylJRAnxwi6i+cSBSLP5C8SXzInhJguoszhaT317XGdi+gvgUNEmp/0TSqS5ooU8pF4aBjbWI3xy78EWj8HmbEz8j+YTaUzMaLgqOXmnQlTSaPUg1UbOeEO64zg7CTO2yhIkZz96tHuDAPXl4ifwgcr6XuG0x5IS9G7ZKQjC1o7DEByjinuRlpl5Tsxqb+7j9WdbubrCCsFQXliGJOZ4fNjCMXruOrjp2EALzlT7XLqG/7MfpJigG9nz9pEdGFuFQH3xcebDBxBsC5ZTa8QzwdiVZjN5JpSzFYLb1uxAkeH9Z4Qa/lqWQ2REqVMSHF0e1G8cjwJKclH9/xVzqB16MnRETtg1nb/LXa8DaGUkK8SNlfSe+PvgyScUy1IQB5VJsZnXMLKyVJWjxnLCqJMptABmldFjSaSEHNYRPrd6QW58XCx+C/89hjCM+WJaV1W9PAP12QjIQuvdqh9bqlCI8axIHpC35C9mVF/+X4XbCvP57ZzVaTYfumj79NMGEeGCV9iuLoDezrKnP+QjB7puw8AgGJWFauj8O74FZjonL/WrKIGjdiKavIpGcULlD1RBcAQ6odd4W+qPpd4Ofao7fwhGXwdM2uY/oyNFBWU9gurt2hGJNbjRdV
 W+OQAfQ8
 70TLmvWSf6l3zdaUV+uYHDeI+nSnfIsKvzPoH7Ty3d4btS1dCfuYv+YzUj2gvOfZi8D4AopJqHnEvE0G0VhHM+OwtnSD4O3zBEkX9HC9aI2vjKU2yXPWmLHG4D75RGEhvJPHxyC9Rho+ggsXrUg5tqcbv6IYZFFzpENGmajow5La4Ojbsd8LK2AEtRKK7mCuIucQC7BZPycUlLzU4UHQJYtSxH+GXqMWELdz/5/4WxqAzAgwF4QKSiPUJVJCePSe4KIBq+hPb8Rkqx0Yjzx6i0LHVyxJXbqNW/EXIG39hGo8i0Rj4eLIitno8mBkoGKWc4fZ8EGkGt8hEwOThEbC8rs1M+BO7TR5dwttaEsL7QDwIKNKUnQiue6V8WAGQTwJydnEwHmLjCRvbMAHqT48RX7d4sNo5AHGFNaNHlu9+DwHY6qXizWfago3W2Gn9FMzfjSsDymBNVKYhH59wJjb15Vm5a3JA64OJJyy2BfrpiiEfzX7Ux8w8DCah6btxlRRCMj8uP5bl31aljAmwblap4mnzOK7K17KUf/0/Ri0zcqNYm/4RXqsPYSohPXV1tORso/Slc5RV7uswjKbwgWjvseM8Gv2IO1NU7ZV+6wb8AugtaWRydnndah2XwqA6TCAhXEXK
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
> Installing a mempolicy with MPOL_F_RELATIVE_NODES can trigger a division
> by zero when racing with memory offlining. I managed to reproduce this
> in a small VM with excessive set_mempolicy() calls while offlining
> memory:
> 
>   Oops: divide error: 0000 [#1] SMP
>   RIP: 0010:bitmap_fold+0x43/0x60
>   Call Trace:
>    ? mpol_relative_nodemask+0x26/0x40
>    ? mpol_set_nodemask+0x43/0x90
>    ? do_set_mempolicy+0x5e/0xe0
>    ? __x64_sys_set_mempolicy+0x6c/0x80
> 
> mpol_set_nodemask() intersects current->mems_allowed with N_MEMORY, and
> mpol_relative_nodemask() folds the user's nodemask modulo the weight of
> the result.
> 
> If memory offlining just cleared the task's only allowed node in N_MEMORY,
> but cpuset did not update mems_allowed yet, the intersection is empty and
> nodes_fold() divides by zero.
> 
> do_mbind() and mpol_shared_policy_init() call mpol_set_nodemask() as
> well.
> 
> Let's fix it by failing with -EINVAL early if there is no allowed node
> with memory, just like ->create() would later fail for an empty nodemask.
> 
> The same division by zero was originally reported by syzkaller for
> mpol_rebind_mm() [1]. The discussion of Yury's fix attempt [2] also
> identified this path in mpol_set_nodemask() [3], but only the rebind
> path got fixed, by commit b983c5642638 ("cgroup/cpuset: rebind mm mempolicy
> to effective_mems, not mems_allowed").
> 
> This has low urgency, as it is extremely unlikely to hit in practice.
> 
> Fixes: 8fe23e057172 ("mm: clear node in N_HIGH_MEMORY and stop kswapd when all memory is offlined")
> Cc: stable@vger.kernel.org
> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
> Closes: https://lore.kernel.org/all/fe33c767-ea11-43e2-8732-f752c9c1205c@kernel.org/ [3]
> Link: https://lore.kernel.org/all/CA+0ovCgxbZkXa+OU8w3s84R3KNPNxxRfmsNR-udh+afQBbGNmw@mail.gmail.com/ [1]
> Link: https://lore.kernel.org/all/20260528190337.878027-1-ynorov@nvidia.com/ [2]
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: update description and comment; add reproduction details ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

fwiw also reproduced finally

Tested-by: Gregory Price (Meta) <gourry@gourry.net>

while looking at the test, I wondered whether we could fix alot of these
issues by figuring out how do all this work *BEFORE* dropping the node
bit (N_MEMORY) and having people check something like node_has_memory()
instead - but this seems like it'd be a pretty big lift.

I've been learning that node_state[] walks race bigly with hotplug in
non-obvious ways, and I don't like it.

-- 
~Gregory


