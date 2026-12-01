Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07814606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=PLHWEAbg
Received: by kanga.kvack.org (Postfix)
	id 275176B05BD; Tue,  1 Dec 2026 09:00:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 24D8F6B05BE; Tue,  1 Dec 2026 09:00:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1633C6B05BF; Tue,  1 Dec 2026 09:00:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E5F286B05BD
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:00:20 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7E66DA8E3E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:00:20 +0000 (UTC)
X-FDA: 85495573800.25.D9350D5
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	by imf10.hostedemail.com (Postfix) with ESMTP id 7C10CC000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:00:18 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=PLHWEAbg;
	dmarc=none;
	spf=pass (imf10.hostedemail.com: domain of gourry@gourry.net designates 209.85.221.182 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796133618;
	b=axk0ec/xUBNO5ldkDgGMzC3S/ZmIZMG3+7dxGAJHRKMU24mRC7GOElKT7Q5LsT1KKxT/PX
	eso3xETCwNf9vEypHpB34HUzoPEmStEBzEGtZWyCYgEYa0u4V3PKwDKkJA1rGB7cH2Fc44
	yi+dB78sX6WvnrxWe9vrA/TO7YE2GAY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796133618;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x4OuzUCzv3vu6Dpm9snTl80aK0E/0wD5Gkc7Xk79ynU=;
	b=JgXpIiuKZNJwBzsiYKHymgP4nG4kCA3QUwlkS0LffbFHoDEfdvXpcktSOzNWKcN1cUlIE7
	zZ9bGDf4GUhutn5nCXjz3Kops873Z2qNLEgNjDH7JmiU0V5MgLUgNx7QSa5BP32HCOL42o
	yWdv1sTGz5D4we/Guv9vObLJt+asI1Y=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=PLHWEAbg;
	dmarc=none;
	spf=pass (imf10.hostedemail.com: domain of gourry@gourry.net designates 209.85.221.182 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5eadadf23e5so8152653e0c.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 06:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133617; x=1796738417; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x4OuzUCzv3vu6Dpm9snTl80aK0E/0wD5Gkc7Xk79ynU=;
        b=PLHWEAbgTMHslif836MP/eIhUwLgNGItYFbttzspzwGTK8gJ2FpJD56CS+ZHuDluNy
         jkXFvk9VhlQDsvbVEKjkVNnqm9s/OeFBPy3cVs3TENGTJUynM3xn1aLSpkfD7+0uyu0I
         K27yk38J6DzenRekjHzht9N4QwMo6oEL+iralCPsCPq3v599UqmssEBPNfJcZ/WSPqmf
         Kds8mZjdIosF550ionqqN3cpVn+TD7xarF+Ep2aYBXGzqFbjdMwYBR2cM2QSBGGSwDZN
         nTPpp1B6t40aaIB3HfYzoJac2VBY+tsM9er03qrqH6Khsy3b6pqxx4Ap5YQNumI5Okqi
         Kdtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133617; x=1796738417;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x4OuzUCzv3vu6Dpm9snTl80aK0E/0wD5Gkc7Xk79ynU=;
        b=po42JpcFc2hRp5EKnQLwOJDioIXymufBOzDYOHi/T47cJl6Woa1lcS35MN0YD/rVsI
         wQK7Cp/6+OObXDXKNrIC6XngRhARVBkvohAfj0ChJHKCmzr9XXl7jTvAWo086YGljDoO
         31EPYHdoKWuEDobtSEJ59im7u60/b0LFNAjZEZ6zGvBv8ev6lIWrFsY61pF97zEqc/F3
         p3Y60PRWdTycPBZure0oZyDC/2ga0FpEsm4ac/Isya5o17y/TVl2aAQNiuEc5iFPeWf6
         zU1/nqWamwUYSTFEFdfYnCC6h1QLmQG2iOyVwKzhCQkO2LmHTvGmCXEaGf4WGqL9EuNU
         zeJg==
X-Forwarded-Encrypted: i=1; AL+hErFuJR7iFEuNxnEEyL4Cz0kP0Wc+VmnF0BaHQoxY0RXR6KuUqTYrI8PzuKlKHZmb+0/zekqeSnPssw==@kvack.org
X-Gm-Message-State: APuU4Z/LMED6DKXm9ofMWExUucrip5eaWuieUzQbgMOCjMrjUJdHyAIT
	pg9PZ9++SRyYv0E4OW4/Dza2U+vcTc0PHksBMqtkq36fxN/wypsPRoNSMfvSnMIL5IGUXj393r2
	xcLpZ
X-Gm-Gg: AZFdTZcvrFLxNNlDA3OgbOulMf1ifIoBYlxnStILhGnjMEDb7s7URe6/Jv4syiQMhAW
	FE1YKWwiEf3ow3oGryix4Q86KfP42u2UhAzpyQNFnh668XCj54sgLJkUW+9JFN9c3MWBVcImI6J
	Hi3WgznCKp2H0XJuJ8eukCgZV0wedWWe9pojo/Kkub0HU7KpOTECqZjPD0GeWz8diCIBW8kENy8
	Z7Mninrk3lqydFHKrrC7b9FATZXVZZX9VREwQYdDW+y/a9PY+I9cfITAv/YeEgBObXJ27uKzDZ9
	Z8ZH6hFqm72ca+lZLyCJjK2ltPA7qGrqoK4kqmLHkR3jIYbzmunG1ul9eyiWFarBB6XC9x5LPAP
	5Epijo6KuGzmXOQ5mbHnBo1BoENV/1fXMlCjC31ZAQ7EOR63yKUyy+ardd4tybrnVVtjEl0YJAS
	mBthjvFykX6xvdMcW2ssg1SFb9TXgk1nLTAeYNHf5iGhMUnpy3FbLrCeT1lXheUOM72WBD+Ve8f
	C/df8UbBY6a83nI+XPmEu1pLuHu15Yfnz8cDpwqeToy0otmEY4vptIXrO4sl5eWHYYcSywZ82Y2
	NHJHufMpFgfTp3w4Tj+OSNZgLNQj7IkjxYbhlNulDUy5ISyTOyCFXJXLscNkrORvgytihS8PkPU
	/3YWwb3ZFaPlkSaBdX5EaHZFCqCMu
X-Received: by 2002:a05:622a:ab0a:10b0:55d:bd82:16b3 with SMTP id d75a77b69052e-55dbd821b79mr269923321cf.77.1796133171485;
        Tue, 01 Dec 2026 05:52:51 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889f8absm304792731cf.27.2026.12.01.05.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:52:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 17/32] mm/memory: drop the swap device ref before
 do_wp_page()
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
In-Reply-To: <20261129-fixes_core_3-v1-17-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-17-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:52:48 -0500
Message-Id: <179613316879.412063.5173966058931866821.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: 3rsqpt5et4oyujiky53i1u7xgiabfqcz
X-Rspamd-Queue-Id: 7C10CC000C
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796133618-163289
X-HE-Meta: U2FsdGVkX1+EngKCmwF4sNp0Ye2jT08eXr6WvmV6mSrdmIvCyNbiDcD+No2fFlsxklHS6P3+/hxeWeMqrnQZ6zBXTmxbTETsqW/twShcMv5kzWhZmq0C9rXf6upr+A1djH084V5dSksXi+G8C2cb4+LGSos++wJK7FK8HSwK4u/+AovbpN1wW9h+QSSK3/AOqKpPyeOJ/YL/4i+RHwJuGKpCtrp4tDjbjOQlFdb5NvpMj8D6wC9LrtQZ+W8wDeBHXuhnPXsDcfrr+UlV466080V02uyoxyIOa6y05bDnv4kv49CeAY7ew6SGPMth3pHiBqCpeKVHcNla1kvGI5fxsM9/jggDmvlrB5JlXmk+NzETc4Irp5mVAVRJdjYWVRplpMCzLrXhlDvUM4kCsnhtoljWDSjVKLigAvA1fUgsb9vkNd/TdANHaefebzWV6iDcjqmscUx2aKVxd6+/JOlzyI9GSrcveRVhO7XpAO6p9/ektyH190B8FCiHFdwlsWIFi74t+7gOVTXJ4K8YuItfwsg4XY27zIWnHRj1ouKfMHXF+pCNU9Miw3nj5hQXzf3EqwoBOf6knPydDVsVY4Z/tJCkBgir3XL5Xnx7OuzlI+XPxSCHkCfrIwBfkmldBBB9cK2z0u5l0lhskZUhGFaU571jLegYwYnpBRb/jgWgLyQqY1U7EHsXCKhqOS0pYAt3EeX+LGwELLhrk6dNHU+7UKq2CqGch5oqW65vdptnzpcwFluYrgK3U8LinYgN0V4oKcdHisTgphENwOJD2aszBRUYPrsGYQlsvYCxmouSE8gB9z9CBBEvzk4qIgTmi0Ij84lNSr9Vy79YKGpXf4FuLHm1TWUjTLtBNQbZmrG+sssKAeuIB89lkPT895vprGG//gW6aI7HGpnYl9LM3fVNCe0IMFv50+23M3EXTEgHERcAkW9qEifNH1/scOMsrllnQeDMdAnpwVNS9hvPlGh
 uJrzYuEH
 nBT53+v5Cr726bbDAFLmxZtUeo3ok8A2/hyt0p9HP0luMZt7aPOAK7iKgJzE6k9ZjR0J5vXPvkyB5/AKEZ1NFXabzTk29qpdsn6sXXaBUpT8LeLRxsWuANtxMPIZLC0go2OntwZBKQ9kYXOeneFX9TKrOdoXKzdC5UsUuAHJbuzDEG1XFQSml8G3Svdsa4A+pyhvuxmx0gj2P25YRQ4NrS4Rfcbnpnnt4hZdLTOljPJVX/Lw/vaRFuNQoqcMuFyw1oEKtmHnZAhmb+Vl5K5olDxkW+IwXbU5PKEtIRdLBFkvz5Eo9qyVeSrFq232K9zrS/5u0v+QutNNFXHWgA3oNZP+04kwt3bXXwHEC3vp4seBpJwhOvZEuMNtHf4C3M5338NH0VRKSHFQpDqQYaIbjn9zzG/syDnMgv85tN98o+GiXVxkUNgg0D065Io4h/eFFfcvHgRHB1ODCcVynzbdr3x11oaLniA0pHsysNmzilbDIunLJMT26HYkAPEk6ztCxXb6onSgo8S6z/M01nS41YQmEbJhON6rum/p8DBSl0ngJhiMwaRs9rCe9jTyqGBTng5awLAay+bxVtk/Wg8NsRFYTIyxqveBmOymh9vQjU8JVylsKLHh2ct2UEnLoqoFb1ZbKTpHl4XRPzi0=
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

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


