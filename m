Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21DBC606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 18:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=iflzve+4
Received: by kanga.kvack.org (Postfix)
	id 210F36B00EF; Sat, 26 Dec 2026 13:15:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C2116B05B0; Sat, 26 Dec 2026 13:15:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 088DA6B05B2; Sat, 26 Dec 2026 13:15:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C26766B00EF
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 13:15:39 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id EF6B0A0343
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 18:15:38 +0000 (UTC)
X-FDA: 85586937156.07.BB530F2
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	by imf02.hostedemail.com (Postfix) with ESMTP id E634E80002
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 18:15:36 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=iflzve+4;
	dmarc=none;
	spf=pass (imf02.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.49 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798308937;
	b=L3lUmkCJCFVtFvYJBEP366gFRypnwnOJuU6qBzd8EKbBIn2xhkNTmLbAac5f/f4oST6js+
	acVkFP/Ux6PnX6Fp0t1xDY10Nhv+6U0XkMhk20Z4ZVfSS0Gm2aOAuYDFLNMq3KdEahmi2r
	W5ddh+0ji02SW3AV+8Y35AZsUw09Ha0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798308937;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cx30eMupBbRR9qK7ZYurWJY2MMk+58USsxy+yI8ab18=;
	b=j6dwLK5cXg1KGNYxR7g1o1DaAlVvQ76QafBB/N2C2CwUddMRnC0exJzz+qWkh/6rueahzl
	0YjhKyeq9y8vdAZFNhMOx86tA2rbXhNLphY/O/QHYTWjWnVb4OMwEzbZP2jvhUtTCIwvCW
	O6jB+AQ9xV2NTj0nH8y8AUd+hc/R0NU=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=iflzve+4;
	dmarc=none;
	spf=pass (imf02.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.49 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-91f0274f88cso53690116d6.0
        for <linux-mm@kvack.org>; Sat, 26 Dec 2026 10:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1798308936; x=1798913736; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cx30eMupBbRR9qK7ZYurWJY2MMk+58USsxy+yI8ab18=;
        b=iflzve+4NfBBil2D5Ju4sTLbtnlC4WzbEbPz0qzaN79vBhOlkfaccG6Ebh4nVM4Tdv
         jdbzJAE6PR4JOX53CjCmyeK4MDXbwhGcVCV50GpHGBTGHsXI7DWEtNF5amhLESRCzV/m
         WemWWUw/SPG+2vl8duaqxV22BxkKktyMSoZQwrSczoPQAeRTWFNPUQaw+pjTnWqUEPle
         79qMhMVMx3DRirB6NjKAps2KulYFq1xMPKeNeaM5L2z30tElS+2qVgAvj6cTwU5R87qG
         mQ5LWcI5JZI5FLqbH6jmyNMgOSJnailTZJKqEGYwfHjT44YM302FO5kBcAFdeQPOxzJa
         FNKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308936; x=1798913736;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cx30eMupBbRR9qK7ZYurWJY2MMk+58USsxy+yI8ab18=;
        b=hDqI0w106Lbd99q90zFcaQfn4Xuj09V4q0QWWN3lwWP57QFZFFpuQyFu4r+rMQfB7K
         Kt7Kv/WjHz79yS0uE76bYMJXo42Ph70IIYX3Vi15mt/GKtHuKx+Mycv2HpE3zHx39j6k
         NNZ4g20dg4oWgFYYpb/p+M+FYdNSC53g5L9P8ZisJhBr8JeO8mS3mQJ6f+3cZ3KUacbS
         tORnY8jkouGLRtCt1XdVr8zbvVDOFa+Kkqseg21wxwQIY31/64hkKeFNNXa0iZNgrkHI
         cZBY7+eA4TKs5jsOcftyvbHWeNXIhybDEqxYtZc6LKlbW3eE3ck5qOYSRO50KVbPe4DN
         YT8g==
X-Forwarded-Encrypted: i=1; AL+hErExMReNV8wEuGtF+NkFmIFHkjYng/jJo5DtGQTKmLOSf7ON7mx3nGv7HchubJcAx8lD2Q6Z3D8mXQ==@kvack.org
X-Gm-Message-State: AB4q+uGIsNdXndGTqEBQqnR+/Ji50XDSFVo88VA+GXzlfmumZ5Gm67+D
	vp6rUpJ9dQMPhZGjnmkdkKR8oWDU7Nq4xAOed6M50hxCo63O4fLmuB4sNnKi1WqnEWo=
X-Gm-Gg: AZFdTZc6PFdYw3V+i8SM5/iP6rFygckGAaeWT5ZGoK23m3mGaMy8xPUv/nGciGX/24l
	bAtqSZ6gXkS/x8zPb42rRxIZwfXHwdNVcsH/kxEJAKt6gUs7WzKb1r/XA0END9pMRrT61qPtPU3
	XAC6eZB3XR+24oHUdaJQiQhO8ALe0F/7BziSMHHr6Xizh4C9+GACeTl8Bn7pnphvmRBjMpRQnU6
	22PlCLcBkGgeQZgLPI/6kppZwCI9r+k77m9h6qmXtGUxUGmyLuHZvgZHBCAIyW3GW3fVkJdjxfo
	tflZn0+hhPVHauScQTql3YAxMds2zn2clXA6aHqenZ0I9eS4Dzf2GBjRZzZzLeDZwz5iJ3iWEux
	4s7nPiduRjjSGCrTIWcnEUUi1kyOPw6/U5JUNy6BoAg4+31bcJwQwOtDjDQ+BXSPaDfBLLR6dkH
	4gM4TB+hYwmxlnSqdFiqHnmfJITaImN8fX0wsJMkRJolQWmlxlfsi8bL/hQWtuTWMiQx+B2KA8D
	gxpJGqGOkmayJWyAkqo6FSl5z9Vl6mgTqZZRzOyYKRJueB7ibe+rewo8IYyQDj3ZtRyITdrGUw3
	Z8O+pLng0AnenHcRECCJQX1uxwoU3hEXx8A+fJRQt5VSiTHuH4wwpIgifaC0QI7RmYHoPFibQO+
	WZky7A0edwvVt6goiCO7NzTwZMnY=
X-Received: by 2002:a05:6214:1313:b0:924:2a70:67ee with SMTP id 6a1803df08f44-9249fba24acmr283406506d6.4.1798308935883;
        Sat, 26 Dec 2026 10:15:35 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247821802fsm182859896d6.9.2026.12.26.10.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:15:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 00/28] mm: various (non-urgent) fixes, part 4
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Balbir Singh <balbirs@nvidia.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261218231526.5459155a94b128dded4e8c41@linux-foundation.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216230418.a0b8c6d572679fdecfea72ef@linux-foundation.org>
 <62134689-4849-4757-92cc-0aa7956988f5@nvidia.com>
 <20261217140256.cb28653c1a4c99cea3d8c4d6@linux-foundation.org>
 <033ee89b-1074-4624-8846-062c53cc3b79@nvidia.com>
 <20261218231526.5459155a94b128dded4e8c41@linux-foundation.org>
Date: Sat, 26 Dec 2026 13:15:34 -0500
Message-Id: <179830893406.3888756.13679870711263894236.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: bw6az5u4p59o1eg5sqd9sz9pf3u316ua
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E634E80002
X-HE-Tag: 1798308936-973441
X-HE-Meta: U2FsdGVkX1/afcaRn5/voXrEBNgBoINEwwnmIyMQBiU6jT+zzN1YjqL7z7VxlAldzi/YvLsM/wc+i+OSBHBt2Z06Kje4mDHwYaXKGa7AOHdXFs7lpoWVpMg7N6EumwjCOG9jYCptjIspb/1QQtdlcxyq5AMCfPcIhcCInIa4dmRBl2vlF7z/yvOckeVSabM12v9JhdEP6iXZgBvtq4c27HKig7wHG//SnR47lktB5GVjHnKqCUW5E3HeGCm3pnxPArL0KKsQ81f4+zx/WT7BXZls78StIlkgHOOcRpR70wFw6zoXHr/rlVAHtVmj6slFDwWIyVmK3sYJlRbk72V8o7TF7OVAtauBx6vUmSipm8XeE0NZcjbwncVGqI0FQZGGsl1D5808bFDy39mZNqigZKpcIeaqART3IHY+NCZpVLdBRR21jXkA4tjWNF98qz76/gJpK079sdT7nxQVpYFqmtqqmuWnMrERMpx8tbng0ltqSw++tyNPmhe2+Snra6eJjcf53PNx+ufRcXrq6zZmlEbf5KzpbuFNb10blMFWRGZ3R6mG2S7jAgROkqkTR0BMVCNguKfpW3cwjEQXBqYsPfIxJkoy5gsPwLnCZNC5GdPIwyWSgWiqdxlHJd2QqC/pszu/lZmByx7ABxD2Zwcizp1i39MtD6zLGjgvWuDf0nOKw3TRTw0jy2a1juaghRavwKcia3IOja7vF72Ps7oJ6NkG0lj7PpU7HpQGMNO1/+G5fnAYaWZtEx8aUwQlyIHsxkUbtIqXZLEHfkDx9QU5WStOSWOr6xVzWZ8TxyTLSEGg7/yly7/gV8EsSl7a6AiWtbg/f5W689ieSwwEFLpZ1bPSjjsjJCBwyxhNfu3/1mpKLCpxaITVbdyzab6qLfj1FxEo4SNPdL7hnCrDXGtH7DWb+UVYIXH0NN0EKcs+G77vozIdrZ9PH6IYaCdEkfj++dMAM+8SlqObxAQFOf+
 DyFXcspN
 9qEFuh4qspEAnffppD3OWagRNS6nGMHKIEwTM+YPk02T1X7tPSyteEtoF3+cDgIifZc1ZkuwvE5z9b9vu5a5nfegLVb36Lok7M6GrmLvQgf+GzN5DLHT3ZmHr7fx6QC1NhJOkmbGD5HRWqaILoH5uWqtlOS+dFX4VZvlu0UIRSDzQWbE90tVZJjxGPyJ0rmanpvM1XWu4lSj2TPtLFG13K4Bo9fo1OGlXL18B3dKJFVUFeev5ytQ7xJkvlH4MmBODZDWsw3iagp/9blxjzgRsL3Ifyj8Y/idTJX4byHCp2V6YsVT0Rcf1Z72nj+46bUjzTgBUGn7FjvcN1jJQICE1XgGWHG/h7P3dL1/fs8OjQ+vrYuc3MgQbZ8IUo62Haxxegbz14IiCQjVOogVjDVPWdsIle19UQsac9GxDV/Ja6bmnr1+OzIIaMVJ5/vi8zC0es0Gar6XyezBGsHabXsYgzxzAiY/NI8SV0clqU++r634J61CYx3TqPu69dMW6YaLx9e6iCFWz2Ng+rXO8Kedt1zIL+ORRlLBc25UAjqlcdvErhg8ekYmIGdLiBa2Tvl+vyWN+YN8InELSqzhqct5T+HUyog==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-18 23:15 -0800, Andrew Morton wrote:
> On Fri, 18 Dec 2026 09:15:10 +1100 Balbir Singh <balbirs@nvidia.com> wrote:
> 
> > On 12/18/26 9:02 AM, Andrew Morton wrote:
> > > On Fri, 18 Dec 2026 08:54:29 +1100 Balbir Singh <balbirs@nvidia.com> wrote:
> > > 
> > >>> Performance: no change beyond noise (within about 3%) in 24 of the 25
> > >>> measurements.  GUP-fast over a packet ring, whose folios have no
> > >>> mapping and so hit the check added by [11/28], took about 405 us per
> > >>> 512 pages with the series against 190 or 370 us without (bimodal
> > >>> without it, cause unknown).
> > > 
> > > This slowdown was bogus btw.  CPU frequency changes messed with the test.
> > > 
> > >>
> > >> Andrew,
> > >>
> > >> Thanks! I am wondering if it is worth converting any of your lib/test_hmm
> > >> changes and other tests into a permanent fixture, do we need a new security test
> > >> suite for mm or should we get a new updated skill?
> > > 
> > > Sorry, I'm just not understanding what you're proposing here :(
> > 
> > Just trying to see what it would take to reproduce your results and it can be
> > automated via an AI skill? I assume that the test bot wrote new tests to check
> > for security issues?
> 
> Ah.
> 
> There aren't fixed security tests as such.  All the testing is planned
> on the fly on a per-patchset basis according to a broad set of rules
> I've given it.
> 
> For each patch it reads the diff, the code around it and the list
> discussion, then writes its own tests: reproduce the claimed bug on the
> unpatched kernel, adversarial tests on the patched one, find race
> windows in the source and widen them with delays, inject faults into
> every changed error path, and A/B performance runs.  The security
> problems fall out of that.
> 

fwiw re: race conditions

I would explicitly say to use kprobes where reasonable to hold windows
open until you the trigger condition is met.  This makes 99% of race
condition patches I've been testing deterministic.

It's basically as-if a VM were hit by an IPI at an inopportune time
to cause a VM-exit.

This will save you an extraordinary amount of cycles and tokens.

This kind of technique / skill is not particularly useful for
bug-hunting because it requires you to already know where to inject
the race and how to trigger it - but it's great for validations.

-- 
Gregory Price (Meta) <gourry@gourry.net>

