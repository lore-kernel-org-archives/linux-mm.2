Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3ABE606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 05:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=tSevq1dY
Received: by kanga.kvack.org (Postfix)
	id 7C5586B05F7; Wed,  2 Dec 2026 00:52:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 79C906B061B; Wed,  2 Dec 2026 00:52:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B2276B061D; Wed,  2 Dec 2026 00:52:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 316D86B05F7
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:52:24 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 1DB831401CE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:52:23 +0000 (UTC)
X-FDA: 85497972966.24.67D71BA
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	by imf21.hostedemail.com (Postfix) with ESMTP id 2CD421C0004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:52:21 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=tSevq1dY;
	dmarc=none;
	spf=pass (imf21.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.173 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796190741;
	b=D0h51mhkKGJaf+XYN3DFEnoOWDbeT30cGT9zxOFM4SJq/iBhQiIiXBn4LIxY2SJu/x6JHO
	vIgW+37SOe+3f5NWLupFm5/B+rVHz6d9XlXjq4HpY/pJ5VxJ9GZYC0g6rTTDph25Wioame
	uNekpQY2xHRJjurjA2T2tv84EdqjYz0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796190741;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=D/3iPfUBJ9Rx0Z7IQs5t98wpsQCkB0muBdCTGnjJDZE=;
	b=wHTVTnaZDydfFsQKGCJAhuV6uubZSpR4Vkto7EqReQ3A4gyTZDcj2JENw04AD6BRO/k+MV
	qg/qD0i7BCyl5pgL9+4nq03JVisjb/a8sKZHnmpMcvJz4hUfBsVqjcsiHD2FH7M6uoA4lV
	oFsyePr82Y/ACESzcf8hSfPl9B4hQVc=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=tSevq1dY;
	dmarc=none;
	spf=pass (imf21.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.173 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-53634b8328eso118961841cf.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 21:52:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796190740; x=1796795540; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D/3iPfUBJ9Rx0Z7IQs5t98wpsQCkB0muBdCTGnjJDZE=;
        b=tSevq1dYCTFKXAGIRhskmpj3wBybYKsxejBP0iWJDHdnsl5z8EjgSyOxrssMMTZNkl
         +LoyBP0NWP0OjXgwyBMpto5j2To2DkN7lu5L5phkokxWK1KTADYZipjIiNTsZ/rlzxI3
         jZWmwfe6I3K8JmbnU3H7SaZiP5kxAoivDQaIN9m426sB4gGAui05q2u/IHE4GtQdewTN
         tHUuK/7Y2Kwl8YbjnYZR2rMRnxLXH8tQw9t0DMzDbq3OE2IEkfxHo6OMM+TNDDM8j7Dh
         wDBksB2OKWdrrAc5YdN8Oq87iUwSSNELoW5MFbgYxzGvhw+kzuHdDnBSBgm+RK/l1Imj
         y+Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796190740; x=1796795540;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D/3iPfUBJ9Rx0Z7IQs5t98wpsQCkB0muBdCTGnjJDZE=;
        b=HjbGa1VIxTg0IdSQnZ7VpGaY8Ra+2voSxn8Jvo9ZAk/gGq5xdH4/ni0Phko7eGrXk1
         O14abKCnCA84msUtc3kwJAIhGCLicWdJM1eFmFa58kN5wXIW5a7Q/oBUxj4bv2Si539t
         PNzugA6K4QxWAJKI9R/EPy08IOKsF7RXFWSPCharjRFe6BzK+m1YI0yfqSTJLc48N6bd
         QEOxSg3IXiFyKYbSyDCndSS4m0jBmHeQvedAU/rbq2Q7xlTOZoQfvryaW30eH//l+zlb
         Mp6+qLHQ5XU7Yac9yIGL+8ufYYZocU+9VbG8Xh8rSUNi2eHXyu6297bke0n+AH761+9J
         BWug==
X-Forwarded-Encrypted: i=1; AL+hErFh4+cTQPnyVP+i2WzJkuy+aa/MHcPLlEPdeh7N7s3Tat2Cg0sR9CTN/nzKv1Ko26UJxFDLvcVQlw==@kvack.org
X-Gm-Message-State: APuU4Z8YN/knG16pn1d3sVqFu4sBqx6h3i09Y8ZNPHSTxlQq476t1WyK
	6El0Fua6LccGdJKMbIUGqFKLeyDHIMOuUAPS56Yoe+Z4dJACKkAGOu6b6zZGYyUybvI=
X-Gm-Gg: AZFdTZe1HayQNVpk0xHQ7QCevdCdztwBO9jSWUL9uv3nD4Hhf1x4xYYDm+uISX43Pr9
	mTpxRjf1be67fP/R8sA+z4p0HRdUhAe57Yt+cx7Uvp7TjFzPFRFTEiT4SQCV8nynvn1jqZCbEjw
	lnJGM9brG5sQxAXEXp6RGljOni80OGHuSTY9iI0QahstH5xX4PPs5Plfm+pcGK9/7pylLROcAoK
	v9OfJiAZ5fKKy9x+PDY2KS8szCVDBEbcoTs5H5IWE+mqOaXt5R7eIsTEPOzcqKAjywHbPjbwuFr
	A+NV4/q4LFsL8wdk+63Ecu2+KdtbW2Ouh+PinMUxJtH+4J02f2gy6fXaB5VlciKZjqR3498l1LE
	vxSNM7R8hyLDUXo1G0bN3lS0aZkv/p0qKIb2P7usvAQKb9H5W1ei6NfYFSkDEaLA5M2m40PEboM
	9xqi57mnGBXw8K6nA97yUl8oFJwRhGUoiYoSubaxEqP4Fc0VSysPpTHeN9eFVebo4E6IpVVq9H5
	5LuDCTHtbc0UkelPj2/n31wuDzsbEsOFGSIdVxHvtQQdhfbFqdIK8o6UVUB8T8yCVWYQ1IYA3vj
	eYEjUXJ7WxcLaPtCkMcCNIy0Hlor2tdzeKZ0zYNqf0Rfsx63B/nazi/vGIz4l2Y3qKqdN+4+4ZM
	JR0zuLtk=
X-Received: by 2002:a05:622a:22a9:b0:55d:2b01:4047 with SMTP id d75a77b69052e-55d76aa9838mr760721041cf.59.1796190740296;
        Tue, 01 Dec 2026 21:52:20 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889ea4csm327952981cf.26.2026.12.01.21.52.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:52:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 19/32] mm/gup: check for fatal signals in
 memfd_pin_folios()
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
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-19-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-19-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 00:52:17 -0500
Message-Id: <179619073763.1767256.8999634988260104802.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: fb578pc676q8c54hnfg5iayyrz1qz4zi
X-Rspam-User:
X-Rspamd-Queue-Id: 2CD421C0004
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796190741-836048
X-HE-Meta: U2FsdGVkX1+MFhYBankNlt0g+Ws1HVOu6rxvuQZHV3nxXqQwdJEkYIXWN06LnbHzsmeVYu0ilfwe1BESyKnySWxqmfc3bJgSCgv8YFhu2b0pGygkwejHEVBhxh0iEqfTi98SGLjl+QixgGDYGfPwQwDiDeeOItLCFZFboA8bLpXH0etpEBRmmM6D1ko3fJMvnqKSrKyslF9bmfZQS0SjGzKmg3ipvcda87sKSA7A6fgfw4tA116A70ERARq/Y2UzBCNNDdtl4I/FJz4LTH8mYavjV8m0IvMk9LElkcs4zqTdzJl6aOTLoIXIRakMskX8kYseBqbgOL2Rb9YTHAtmIJ7+ltkUfWwdS464Xb8IOjeuyVhCJ0vFDg05x+vtCIWvLdriqPn4LBUvONqHekvx2kkO5RTV/y+iKMhuHmFC9Ki2YWq+ZIcqCOBVLdzgTozPUqG3QCrTHBwfNgL4/adXZH9T9FaUzqydOr41qLqns6VWUYRMqWoGToggqhlbW5NpjZ3EbWArK2nDyAODsJGUdR6XIqduZQoyCe0GvVVdSXDi0iDFUWcZ/wUzkoczpZnfiTWEXTckfyNKvELpvfBTKNu84BmJbA+nbNNutn2nUCZ+mCGqszzJBB6o4WQVQvBlnMNMgpKbD+JPL+yG0jUhwzwNqLY+rOwJW3+eSSyT0hAhaP8k0FhyppTgKy7eJUsmZhH2p13LCia9KQqv9eeRdHZztAVd2gKiafUpNUnf/NGTBDV3Fmuo/crUKfRyObCFwyR/9/fDtA1keji7nRqJxwhwHga2FZVuKYbci4ec4zpX3Z8OsYSz/RGNlLqfq4zuEaJsIq+6O1Vwt2aTMzvOxoU0IaYQk5qXhVJkmWHEQM7WDT8ljg1+hk6DFcxA8+UZPBFwUrMvo3L2UyZUsbIOdxpZ0NUp7lnuDnmOldQdqGFSgHvsFxp9j8a8WzhIPJEIBKDMpWgWQsgo0upPesp
 ypqmuBj6
 t19DTklPex1F41WeOEYJU8fGprVsvQWpdy7qp8eVG5OpzfEZXEHHjRfIHX7KyKt8FnWunR27J1FyTj0yVxsEgGojyq/KTl/OZ8j6XsE7jTF4QLB0V2sR3cv6vuNkwsxTLX0jj/ujJ61xGa7z60hnY2X2J9SddaU1QRr9yjLLzaesFcoz6gOhflPkzWe9utyiazNrM65h+5lJtm4V3O/YuyM0A0mxe6QPW5W40Q/3hHBwAPOx5lBQsQt/OCHgYxBpM6DGaZGzSecV0h+EBHjEvo4vhM4ErAlovr7MKvGUGMjktIBRRZUxT5ggFEOsc9p4s9KakRO7gyNqdHnMv5lWNMXGg75gmxPCjBjzaho4moFrqeHfKQ+TIEtCl16x0L05hIRXgO6GhVbt560DdN6wOyFD0Eyx1x/DUKnYdjiJNgc0jQ4LGgm44BMLU5cundI2U/vKAX9ISMRK4Y1c00NQ7BQn9iJTiU3SupmamUl+D2e1v2luVbopzP7Or7Ek/bvFRNC+X14mStyKjKYFrFk/CCKFu3qJQ0Oe29RV4WH3QoZk6kublr3i7EKz7LfNv4xKDcYX7R0ian6g/PTjygn5nUa4BGE3poyylHOdwKGmqzEJY9NvfmrrWlLgUSuyiN+RgJjJ3VEXesKiOqQ6P0WzKne8nGKChgylRcgucZVTC+IKYS+thXYRc0HWkkgJpzdJ9pDFoMR1OZmxYgJDJACsc2/w8fA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> memfd_pin_folios() retries on -EAGAIN until it can isolate all folios
> that are not longterm pinnable, which can take an unbounded time.
> 
> Consequently, as it never checks for fatal signals, UDMABUF_CREATE, for
> example, cannot be killed while it holds the inode lock of the memfd,
> blocking a fallocate() of the file.
> 
> Let's fix it by checking for fatal signals before each attempt, like
> __get_user_pages() does for __gup_longterm_locked().
> 
> This has medium urgency, as permanently failing isolation, as recently
> seen with hugetlb, makes the task hang forever.
> 
> Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


