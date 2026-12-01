Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF808606A681
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 13:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=f4w/Cb1V
Received: by kanga.kvack.org (Postfix)
	id 8A4886B00EF; Tue,  1 Dec 2026 08:51:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 855706B05B6; Tue,  1 Dec 2026 08:51:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7434A6B05B7; Tue,  1 Dec 2026 08:51:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 438BB6B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:51:41 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C9DE180E88
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:51:40 +0000 (UTC)
X-FDA: 85495551960.27.1A68C28
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	by imf19.hostedemail.com (Postfix) with ESMTP id DFE951A0017
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:51:38 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b="f4w/Cb1V";
	dmarc=none;
	spf=pass (imf19.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.42 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796133099;
	b=qdA1lVatAe98TO3N4p43jAqBOG9to6Tc0hPpJl86qxdMQB6jj8GDqsDC1Cpe6e0Kjno4Ln
	a+RFdSceJyHrAu8XnMJOeN1Dc8pqZc0Ww+ohpda1O4pyBvdwqmAcFuseIu6sK50xXdmDX7
	Q1DVMKCqQ/Ak2282qqwcYwRWmSduMXM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796133099;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7ZSyjDXDYJlS+fU1bTLDgIBEXsmNmL+Ptqq8M1+ebN4=;
	b=e7eElNna6/UcRp3R7tgdlEnf2Y0mvFvz0tQrbOApJWbuUgPV4uSPWkwKUqp4ixMwbyPIxa
	XHgCLCa07SFHg72qtU1e0PJq+MWSiiMbfAqYcyXmFKs+Hwr4OuU46rtcLlIYbjQgvlJAl5
	JtSLbT6OWXyGPS7on3bZM0oMwlIJx6s=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b="f4w/Cb1V";
	dmarc=none;
	spf=pass (imf19.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.42 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921367ef6b3so85418676d6.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 05:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133098; x=1796737898; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7ZSyjDXDYJlS+fU1bTLDgIBEXsmNmL+Ptqq8M1+ebN4=;
        b=f4w/Cb1Vekmabjm2lTIhxssTr14XRh0Q46bFR5Nt1F5F4btN2JAv0odIJ2P0F15fev
         QVRgTCmVlB65gxVKjoko31wYDwKLPpSKv1mxf3AVVub48OF0/9Xvs+1qPZ8Por+KkB8E
         Wdh27fkIaB5no97IcIpczcQR1lm2mTDJMlv1I0h+eW9xdCMwULPXx3ShLOwsBX4o5dcG
         1/UHDWRYZW1+nuZbfOmYK54ZE1VjIRMbWkNHjv0PkQn1b45dNchklV+KhrZDdYp834CO
         Nh/UB4tkTdx0xQHV+7wzohIU+mec0vOkBpdQYZQoexeOgvurs/iKLzTIdV44+8WTGfjY
         UJjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133098; x=1796737898;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7ZSyjDXDYJlS+fU1bTLDgIBEXsmNmL+Ptqq8M1+ebN4=;
        b=YC7e/GCPpufHq4zt9x5M/DlHLBK/pO9lhf1Bh1LNlsyO6xpu379j7AOMMvx9diiD60
         7x0MywwooAABNBv9+l08ak1+COp5J+7/sz5Y841NMGrkEcFtKxmVKr0A80SPMI1NOxaA
         Fy7WwEMrP8Hvi4WPovhiZsN3rvyOz+I4GxlF2fcahtJg7ZzmeINW1WWHvr/Hn/lJdVHd
         r72Spuh/T5ox0XlD5kFh7bZRubluem8sHM6WxxqMBE3mtt10Uxd4KKWt+SwLQ6zur3By
         AnnMB6S3VXSq+ingZgcE9HwrkZb08wjSppr1ohN7d+BLSBCSo3E0+ah0uvucLCclpgUT
         Jz/w==
X-Forwarded-Encrypted: i=1; AL+hErFxAtpe6x+zy12eHVYpBXFW4qA7GHUtBVzxhk5ZiB759jXSD085AYGQvj5vMhZacpvGFgilGtot5A==@kvack.org
X-Gm-Message-State: APuU4Z8vz+ZFdZuSmUwCW0wg0sulP7qwBaPXaHTZqm+euJfRfHndGy+j
	Gp0/RcEECjCxSn1SJXH6pHa8XvFSy1UR64zugXWi/LLFw5vfpBOyDBlwcAxuB5U/1Vg=
X-Gm-Gg: AZFdTZfB3ZZ09loe90KVMBflQfHRPrBedfQMzAootHRmebpbZ6HhMKP5LoctSd+j3WZ
	I5LaLsrsro0WU2K0W1Web5953ayMU23Bvpl9yHAV5+v05xVeWK96sL6U6TR3NepbZG0P9edD1hk
	xDtUEhxeGQMbFIqctJNl41LDj6rXOQvN5Y8dmwdDxYgze0Gr/txjQqkD069nyKFpfB3JrC/LB15
	mT2aMTUv7I51Yle+RBk0NM0ag5F66Y33M36YBr6j3ZX9TurHuDgqY8YWpREhEQGDC9aktvVOwhB
	oVK15jpmPsC4nyyDdeKL+j7ko40of+K47ABkVQ/04K/VwPpdsBQGjCTgcyrR1fKbpQd/ugqLSQr
	vzHa0V8wMREm42UuZykmRrR4xxH/5KHjsQ4X83fJsmfSNj+68Bv37cJCF3ZRqo2+SHYHBbo1ybE
	B1U8jAaGZ4bhLKesTejTeOExexbSu2o4P5M4k6WvluZBcAf02SuDZH9yvnhPfsc3BCQ/Yxw2Lwk
	8z80T+FdcoSyUegnBjyXNJccYbT6v6ZqieUWdSP4pXYuZ5pam0WDK5zrTzWnWafEbAmwNLuoX0g
	5AIDC/eY8GmG+6+5dCu5+IHPnxCqh0ZmRRZuigNtDwtD2dYqP00Y15VEO2Ei4BujhpJTUHVmr/E
	Ji4p2acI=
X-Received: by 2002:a05:6214:33c5:b0:921:65e5:5da8 with SMTP id 6a1803df08f44-92165e568e4mr492490846d6.56.1796133098015;
        Tue, 01 Dec 2026 05:51:38 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349f2186sm329255206d6.29.2026.12.01.05.51.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:51:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 14/32] mm/huge_memory: split huge zero PMDs on unshare
 faults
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
In-Reply-To: <20261129-fixes_core_3-v1-14-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-14-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:51:35 -0500
Message-Id: <179613309561.412063.10046964756705914254.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: z7k87rzq4179y7ihph1w3t9i8eozc4yg
X-Rspamd-Queue-Id: DFE951A0017
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796133098-48129
X-HE-Meta: U2FsdGVkX18zsOBM804t/1PVOYjo2xa6LZ7GClVaInt6JMA0ZVn94ozzOb6iBxoksVGZStLVDzVLsDYKoJTSl9jegwjnrNcOh7TQmjXdcN1w0xaJlkDonHx/YiVZzVw248HcdpyCCyFWNVoC7rrKA90XNkUbrXo/8oYU0+h4SA8AQjk7cP3uQcfBcPVX9P1KARRRVxTfISLXSYfcyCMV1lC5AUZIKTwHVN5Ke8eJ7bpdIijGunthMzjhBe1i/YWw3vGkH4Dp8UYk5Mi0UfyB2Pb9NOFtYIXPxQ6jOSssih5ZTF+RzdYtp7nrwqJIigWX43PMvyr56SA42X0c5rLuQwxh2YElIRLSZ8Vg/o+J90CKuKeDUUC9yM9PfcYRohB6kmgFKel7xDsEmzjlWJskH6L/PjefcLATBtcxVh1D9IsTPCxFp0EMgBgOVWHoIpWUonwiqmhjebaXAaCbJ+BAaVYLxNqSJ74ZFf4oqTEVcOhDtomCOZEAAQwKAdx/vW+IsVv0h1/MTcwq4i5KDEmvhCIn7HVAuf16g2VFUC0Gd9hUgzTpDDACxr5e0zp0zFxl55S17Jc+GzRGs2RfR+2et/xt3P0p5rQNC8cop3c8HtLjgbOxc6wiROj2QpYcLLsWEzBk385/DKK6IKZQbFysFAH3uhing2vUQtv9kXCRI5S//M+TKOu6+v+WA9v7iRv7Cc0bY2GUEZFxRYTpmU9acaSc4KKFc3K59akY4nhAH5Ri40zhRdsi3lB9Oo0BD+4FcSENc82lIGZwt8PRjLmDF0WiEltTOjOKDQI0NQAHm/Z5e7XzSlq8O9VXs3v+s+Aat8BhW1D4GxBvyDyAIcrc9Jaeckv8PDQlvybbS4YoWFN+srgpFiw6uCrtcUyDbal6zncF1mOgbDzye1JViY6F9PVfAlA1Nf8bG2yKc0NJniv4Jmb4BkzYtA5uG9CeiFBrzqsGN3KNJokAMEGx1Y0
 yeLQxsfs
 0N8pl4JdPLQy3+Yn6SYw6PzlYIoGiMFrD9Zts88aTaB5dPRNNcwfbvG8Ciat/TBhjyUa1sZIR6wx2QG3v2fGGbihGDxY7BwqfscaMJ4zlBmmkG5Z4FI9kfQkE5wKPTxMy3r8STvpvhVF5RBv/oZGxtHFN7yGm0ulwLaaHk5OfJIKCGhxKEFl8EABBzXjEn5WUM2Zw51TYMg+kDOWYbcSxG0mlyfdKwRAl8xzF5/vb+ooKWpYG+FTzXSMQnz8rOwy6eyDAeUPNMyJQS/o5rkTqbUJ4HpVj9PUmmQVccsUrELBQCMmw4+Rb+rDVQLXYdfD17E5f7cRWD0iUUJH2et1KqV2nPub4dnAK0yvJMy1bO75quZ1W/VKGy1aTEHGRA/qHIGVDAyABetY98wyeMwrIsPV0bZBoli9/W/yvVFi7FhktQSAOq4xl0rCTFe6A1vq2qP2hhcBLkSkgJcnvrwwf1gea78xrhKIvk8Z4YobuC8NpHtQu0goYXJ5TbmHCuZCWB36422Ia8lFDOa/+yekO8Pd+QfMbXtL11m5lGs2hTDZ7mz+eEw36W3IylkpaDteVu4c1alj9ZomSl3z3VVhk5zBTJs8tNgLxo/D6p3rTt9mPDe83XRBXZ0Exr6X2XFZaaLbr
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> FAULT_FLAG_UNSHARE breaks COW without making the mapping writable.
> Unlike FAULT_FLAG_WRITE, it must leave write protection in place so
> that a later write still faults.
> 
> A read-only long-term pin can trigger an unshare fault on a huge zero
> PMD. do_huge_zero_wp_pmd() treats it as a write fault: it marks the
> replacement THP dirty, makes it writable if the VMA allows writes, and
> drops any UFFD write protection.
> 
> Consequently, a later write no longer faults, which, for example,
> bypasses UFFD write protection.
> 
> Let's fix it by returning VM_FAULT_FALLBACK for unshare faults, so the
> caller splits the PMD. The PTE fault path already handles unsharing
> while keeping the mapping read-only and preserving UFFD write protection
> and soft-dirty state.
> 
> This has low urgency, as it requires a read-only long-term pin of a huge
> zero PMD. No need to CC stable.
> 
> Fixes: 1ced09e0331f ("mm: allocate THP on hugezeropage wp-fault")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I continue to think UFFD is the un-gift that keeps on un-giving :[

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


