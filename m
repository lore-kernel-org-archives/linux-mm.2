Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DBB3606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=b4HWk5q4
Received: by kanga.kvack.org (Postfix)
	id 135436B05BC; Wed,  2 Dec 2026 16:46:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 10C2B6B05BD; Wed,  2 Dec 2026 16:46:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F3EA06B05BE; Wed,  2 Dec 2026 16:46:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id BA4296B05BC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:46:09 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 31176C0513
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:46:09 +0000 (UTC)
X-FDA: 85500376458.06.C19B045
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	by imf30.hostedemail.com (Postfix) with ESMTP id 48EB880005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:46:07 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=b4HWk5q4;
	dmarc=none;
	spf=pass (imf30.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.180 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796247967;
	b=rR0R2vs/WL4WBfGitYH+h8Op4r12N05hw6TA5O7Dy32tmqfd8rFgA72e5bGFq2oX7v5P/k
	oJ2XOSLpO63PlN6RINlp4u6lGIYyg6SyD6meNkzDSXuA2HShhm8zDLzqvHb5hi3P+lRszr
	qoio7cPuCUc4RYQfX6L2OWfHAlDXJr8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796247967;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A/Lces7IEqJ7arehs5Fc5P0KWk+upxz+uNZBPSu4qZY=;
	b=QYwta0k6rq8jrm3cHK1V4N6luIT/mtEKdIeWYcmpdP+vJsVS2j3RSQUxkYQplt0/geZf61
	ljzncvndPMiFo9n7+9hYd7UEI/N4uYWRcdcTB8gDucS8CFeJRakBDZu4u28ac7R1OyVgeb
	QovNyAi8sS8t7EloUE73llxonNXv57k=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=b4HWk5q4;
	dmarc=none;
	spf=pass (imf30.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.180 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55e18e70eb3so14507631cf.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796247966; x=1796852766; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A/Lces7IEqJ7arehs5Fc5P0KWk+upxz+uNZBPSu4qZY=;
        b=b4HWk5q4Cj8KzN7jqsUSu+wdsplJQi53AR0IMlSvXXjLW5Gp0nB0u8WY3A9silVoFq
         TJ6O4syW+kSfyvb5+6uzewbrHWZtUSt8U3aVzMiqVZZX4v3R6L+cpeQFOjVHEUUiVdfj
         wq7KlH+hdIvrW9VfOTj8B7lD/zCIpGkL/RmUOOsv2bhwf6fXHjTlkmGH2W1sdCFg4eHa
         yIImRZhPsFaHajobVhN1KEey6cq0TOl9rU6Qlto6BGe9kebCF7nia0YTLOdfSejOqqHY
         Rwh8p2/H8hzszIkXudFTMAgc0Y1AF5kbCFTmAgOEOtmECvB1Zbpzkgs165VLAczOpImo
         jAIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247966; x=1796852766;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A/Lces7IEqJ7arehs5Fc5P0KWk+upxz+uNZBPSu4qZY=;
        b=Y8mTVbcHodqYZUno9zDeE0ilYvrfV7LL89W1o9EFJ7Yf5aIOMHIzOs14f5VSKy3/1Y
         Frqv1ijcaXa/3v1AerC4TExLzApMkuntL7B7Tmo4xHu/UX5YtQzbx/1wypS/JX1bHahc
         plV7p2FKA7cjWCcI9kuWU9IHryvDCeJsaGvApa8DZEGSdxuHVqKMAIQX9yDz3W65/lN5
         kKMS/zGid9z10h1VPjgSxRBvomH37EsufLqyQQwo5mVFnWXLfbrGoojkEcyPVwyt3hjR
         9k/JpxRIXsc/pGiiqOt82oEzAEi6pmoE2rYYh+Asb18UbsZJO8EwxJA6IJJPhpvQKMDP
         wzqw==
X-Forwarded-Encrypted: i=1; AL+hErF6e4b+o3x3C3z2WUnAwwnKx7kjtTRU7nZBee6H0vUHDLVaxe6Uo3HgCuRbW2YcXEdZg9z04RE3VA==@kvack.org
X-Gm-Message-State: APuU4Z87oTaOKzCqCcx3J0CXM56nsskRCTOVpFkYCYQTe+cqjoHS/HtP
	B2abMXgUaccm+J5oxWD86w4d4cLTlkCFspvyaNkizTrqZU8iKPe95B3dve4ARkKqjzI=
X-Gm-Gg: AZFdTZf3oGtV2Zbkzy9xOO/aLuxpbGixPlY7zaHwGJUx/gQrERS4rAmCqUk5AYvQc2v
	3JpHFtC5wmS2wachn2G1s0q6yjJjtYz+qXnO6EVC9XWXCmcw8v7Yn1nObZrpZ2gsV5QMvZal6gC
	38XfC383DUOezQu7YO8PveXbh0dgtlgVtrwF0z8470wV3U/mLVrHm4WNDOzH726VZIDU0CXnPHi
	kvnoqtV99TnK2jNI71TkPRTGv53CKg5ySan2NP9UlyC8DAMMPBqpAE4hW/gO5sD6UrtADkKHvlU
	FYfAAZnhd8hrSaeZwbXhG5lPBmt7VAVINOeVn+OrUV/JdO1vJJhghSlBlaCz3HhM0kZ3luGmK5y
	q8SWFtVLFYuIuNZ9M5XtYvZBpP+dFSuehN5U1KfewjDXenzUSs9hNmzm3tMKhWlg5SrI7yV+Mql
	oUj8PjKA+gAnEh3/nEsslOrX0+OUe/vaXaZO1HQLf/1zq1fK4yUX0iUgdu1TcgufGtNiqPSDPtj
	0JZRMBa5vSB9BMC/f9uZy5ctSkr5OEWHw4Udpk50nPrVDqA83QW/CfkDciq8/DZeVNej62vzuJL
	WoUSwAGxn8dyNz5/9lQtqAQWBbZaLrgS+cmJ58yMiK0P92pcx0YJo20g19W6VmfC0jSAtq8rJ7d
	mdpfcli7aV7jf/SA5/wg9H8wlUf8n
X-Received: by 2002:a05:622a:413:b0:55d:3721:873c with SMTP id d75a77b69052e-55d76a65140mr770899481cf.34.1796247966133;
        Wed, 02 Dec 2026 13:46:06 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dbcddc13csm203336191cf.19.2026.12.02.13.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:46:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 18/32] mm: consistently check MMF_UNSTABLE when
 populating in CoW mappings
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
In-Reply-To: <20261129-fixes_core_3-v1-18-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-18-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:46:03 -0500
Message-Id: <179624796382.2841792.15919708104381848890.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: zkun71ipbkdbbpmrato6igewcrmgxd4p
X-Rspamd-Queue-Id: 48EB880005
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796247967-425336
X-HE-Meta: U2FsdGVkX19Kw9GK9V5mCAhxGxRwJLwnlNcLrzcZGB2JxLgpo9zCzLgvZIy7udD0Juuq3+y2VtXD8Yu7tI6IrTvNtR0FjjWGmtrGlYG+45D7VMKMWcqWDKYR9auycwZmfqPK/iaB3DXAaZPXUXSB04DpReXg7giVKuan54ml3ftngPi6W73e31P5aK3c5dQqOHEL0dyrelCwBAbuhKQY8NJGl9puaGXi2TFzcW0Q376DJNYHfJch9akHXjkT3vNxaIGCzzFn0njUNYFj0RgMEp5Y23YejH+dwpGuCtRPAYcMIPIBDke9KXtQIz7yYqJLo5677esJV0G9An1g3Cr7f/bKCwXQqrsVQhOZ8L/KbAt+EfmvgQdGwsSMF4DfG1UusR6ZRLfA/Bx9zktB2xh0px4WWFH6mehqDurnrN5/WA6EdBsLk1Vvjuca+xvNF+Ot6k+6WgjmVzUXOpqu0HTk1j80wK/vlKGwbKcn8j1CfRsGHFYdZUi+pDlcQgkP94aM3/TFsDAiOrp/bzG/S9bJ9Muehm9XO/Ooj0SW7X3OowFgdWs80msiie/oDN+kEJQB2l8PJExs1mKrRiVd94lKYntxYfnQIm7M3LC3JxtBm4P7OQDMymu4dvfIxNs4cDaKXe/z9VP2rS17lRyXQ2WXzz0waSwB7tAg5qToSV1CEvwYyQfwaqh7NwS3emXpCy4mtlR8N4LVRDt1cMDHdN88Za0v8lzR81dk1bSXz+dPz2L5xwJSVwctUjrh3Kcm8/CrbgiWOx3PORp1biaBjwHmk3MtUXUVCPfsqmjCq+66RbfhKIiMqdJeia9KLC2+TZJlrJFQkH2vHGA0xWBBa3ucsJ+LOSlsCglhNDnUmJXgFEq/k8sDzYxH9RK8NQJqEmyCL0Jjn5YDIv2VPin2RUI6JVtx2q4pF8cg5EKh9u4voinr3vpcJafXijbJmMe7UVHPnoKd3b9hP2m0H6SLhmP
 Czbk5dn8
 5i51f4gxHQtVubpSkub5mZGzpyyhbXbW1vpdLCfgPZJ/tO/iupaRfcyDZiC0+jd0/DGiAKgTO2o0Op518YHdsj4y8tawRFN9cat6/fRU7Ilzhkd2VE57+CmY4Hr0IRURazbB3lOG9UfE2bqw1pdRVv5Abpzs4iKKRP3HQnJQOQdZuopqD51IK1ncLImsRX1EazcpDu2pQujrCaJXw4L+QcPUBscU33YVtHvJ+iNSnK6701fVDaxc980/vtaZcw65R+4kOI6oiEUdAK7MXoHLF9kMep0TFXPVIgN1wfEfoigxPE5hf/0M0e7Nna/x8qnusI1FnfZa4u8vqtrVakm6qWQO0hbKFdCIB0wTJIToi0yMOvCA0ovhipUdlDV075sgb3EMLtA+Jlpknqa80XDcIof9e29vjQT9+nJQ09E4Ytnapgcf6KFROoKgVicqdTwia7787ZTv47dqq116qrzyQg8MX1y8GPOaZ0Oksa9DUFdQFozP+uuCRAm+uWrWa9EldXV3hN15IGxP4aWa3fKZhmOlFlXK/aW+aX33BKmuJRVEX0CEaJMrlbu/dCymmTqjfgT+KVXSOmRnhditsT2o4cvG+F8Z2HrArfs/bHFGWsFmz9zBXf8zpndRyufiPap7XAtA9SaHclr8091c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> The OOM reaper and process_mrelease() zap private mappings of a target
> MM, including CoW'ed anonymous folios. Re-populating these page table
> entries is bad: it will look like a memory corruption to anybody still
> accessing the MM. For example, a read fault could map a pagecache folio
> where the process previously mapped a CoW'ed anon folio.
> 
> We must consistently disallow populating page table entries in CoW
> mappings if MMF_UNSTABLE is set, and we must check under the page table
> lock.
> 
> We are still missing checks when populating empty page table entries
> in CoW mappings in:
> - filemap_map_pages() (fault-around)
> - do_set_pmd() (fault-around, MADV_COLLAPSE)
> - the vmf_insert_*() helpers (fs DAX, drivers)
> - UFFDIO_COPY, UFFDIO_ZEROPAGE, UFFDIO_CONTINUE and UFFDIO_MOVE
> 
> Let's fix it by adding these checks. To avoid duplicating code, add
> vma_may_populate_pgtable() and document it properly. Also extend the
> documentation of check_stable_address_space().
> 
> Also fix the check in finish_fault(), which must really happen under the
> page table lock to handle races with the OOM reaping correctly.
> 
> After reaping, populating page table entries in CoW mappings now
> consistently fails (e.g., with SIGBUS or -EFAULT).
> 
> At some point we should probably consistently just use
> vma_may_populate_pgtable() when populating; also, we can think about
> checking for the existence of an anon_vma instead of checking for CoW
> mappings. We should also make __oom_reap_task_mm() check for
> vma_is_cow_mapping() instead.
> 
> This has low urgency, as the target MM is about to go away anyway. No
> need to CC stable.
> 
> Fixes: aac453635549 ("mm, oom: introduce oom reaper")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

used uffd + a child locked in inode-lock wait and reproduced
this pretty trivially.

the new hooks everywhere seem regretable, but I don't see an obvious
choice that deals with it - and we're effectively spewing random data
with this bug so bleh...

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


