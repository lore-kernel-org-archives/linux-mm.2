Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA91D60A2615
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 19:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=TPsBTcbq
Received: by kanga.kvack.org (Postfix)
	id EF3F16B05B1; Thu,  3 Dec 2026 14:11:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EA3D26B05B2; Thu,  3 Dec 2026 14:11:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D43B06B05B4; Thu,  3 Dec 2026 14:11:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A0A9A6B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:11:42 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 1AA53A8500
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:11:42 +0000 (UTC)
X-FDA: 85503616044.13.5670A92
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	by imf23.hostedemail.com (Postfix) with ESMTP id 1E59314000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:11:39 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=TPsBTcbq;
	spf=pass (imf23.hostedemail.com: domain of jeffxu@chromium.org designates 209.85.214.179 as permitted sender) smtp.mailfrom=jeffxu@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796325100;
	b=lLDCo5wPuugsEEXwQkdsyfm5lk9ocB9jGpu6gCxxB9fBbBV8bw4iOM1xSDdGEmuoIr70My
	c3f2ZXrbpoknbngS4om9cVDtHX+79DBLa1DmFplryPmcO7x+m1djl7oRcZBZbwop3zABRW
	szaaibu4ToxnZ1bYirxmI+eb3w93tx4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796325100;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=n3XsyWxBrC4QRIgRsjxK0mxa6iYV8x+WdpJHqHxwlJ4=;
	b=P8/QZxriWCQj8iRqZWkX93QK64AD8MvuPL/ZrmfKlJF336Ru/pCbeECxXJGXrWrPn4UN3H
	pGqF03hEgVwiqbCeJp7RBzgk8sW2KkdsxMoHMR19iaIWRfe8+dbq5IcUY5VvBX2guJ1Pw6
	SzXxg6RRDTet+PZ6r0m3NsjxNC+xVZY=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=TPsBTcbq;
	spf=pass (imf23.hostedemail.com: domain of jeffxu@chromium.org designates 209.85.214.179 as permitted sender) smtp.mailfrom=jeffxu@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f11b4d6484so254605ad.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 11:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796325099; x=1796929899; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3XsyWxBrC4QRIgRsjxK0mxa6iYV8x+WdpJHqHxwlJ4=;
        b=TPsBTcbqM+BEljD0/zTxrEAU6TWTTXz0IZVV+h1zSP7pnXDRogjIzvckg81iH/cUKR
         /WKikhOnnNW+o0DUTrlynctmS7oUalMHfHDoIPE+UIl+ZUCXbFODF3vSDi3fxytYvPDn
         1KyWPh2sAi7o/OJIiNsCkp2pbZgQC/baZ5MGg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325099; x=1796929899;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n3XsyWxBrC4QRIgRsjxK0mxa6iYV8x+WdpJHqHxwlJ4=;
        b=A98Ono5XzUup5p8rFdg18P3uen5ETKkf1V/YnAT+j4TRDUiWMF8Gg1oaLdQWcg61LY
         qXZzZDVjcp76HlIUc4SOhUmap5XW9YP7Q/7vBpXmOTLZh3segHZd1AML4I31bwaZXuCB
         3ZVeuWTojgzNqNp5suaeyoWRRjY0UvONJDZIm10ThuRPSNDwGAoOHwzES74H1uYAvo+y
         djJJ5DuhAuwNw9eGTk8nka6mdQlwg5mYdpfXOEUYFGQO2c2Eee63B3xKSwKILpleCWYY
         Wcm+xn/rXn5DWS+1KQiAVy8dwXbCOTPJxbUJdQATme11PVLT/xF03yFOa4oMiq+4AgCg
         7fCQ==
X-Forwarded-Encrypted: i=1; AL+hErEz7vM9r87WskcQLE4uexgg1xTbhSjHc0KH/NUWV36Ya3KYe/CU5ugL/yYEKUQXbpeaLmWX5YUaIA==@kvack.org
X-Gm-Message-State: APuU4Z+vjNKy5Nm5xhcpNozq2hpN+HZhvjVvkCH1VVMHuGV4LpeG66W9
	/O1LH5EdYpuwzeuj+rBRXfr6UA3u1L6XWxPqfbfCNqgT3HI36ivOQ3F1Y4de+VZaZA==
X-Gm-Gg: AZFdTZcHQIjuymDyxkBpmN07X1kvbDfdqFptaA9noBH5nbsuunC4MUPxueIrZoNgmYM
	rrXPfZ86ZOtk3HVDxgrlWDMFAqNaDe4iRk0ubWsa0Fvw/7Ma89O2SzXVN+CTGi6UU9Ilc4n0JJA
	ysXIiYFOOblRi+nOLSTlLaiBO/diR3rwWl1lDcF881s5BuT2k/9yNIs2Kuqp3DSjuKasGQHv7Ni
	vfYrkUU3vgnXPzWvUukPbtDVVdVVreVNjQXMMLTGILc3DYS9xSeRtYp1vXAc+Wdws454Bh3e60f
	4E8lDPNoEf3qfFSPyGuzwnwrOkSWKFP9i86+eC3O7bGtt5kdlA85J7IgaLNE4jtsy0sOg8Ar/O8
	2uHEy1LJhi3f6+FWzg/FYdPTTwBTupixfbvcFr2mY6o9qMdoGUn/IWkxjSjZE3Y0vb/OTeSmtqW
	62MPDRESNi5hyn7bZLtiaCFfPHA4Y5uGqutMVULrry4auATFHHRQmrApTA8aRIQzTqUyzyk/MT7
	v9SGoKhP+6EHGOST7DqVDPJphdz2QEuEoWwkSHCPfScjVhjNnynnaTRmMK5SOAcl+m/3zfx99Fv
	Y5HnIPQmyqw5glSEo28iBF3fxsFY4Rhii6vpLcpboI4RPgMGZF3IFJyR09oHJJ5t0WVf3g==
X-Received: by 2002:a17:90a:dfc7:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b5ce128adcmr4517988a91.2.1796325098852;
        Thu, 03 Dec 2026 11:11:38 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b44b73b2b3sm34571305a91.2.2026.12.03.11.11.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:11:37 -0800 (PST)
From: Jeff Xu <jeffxu@chromium.org>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>
Cc: Jeff Xu <jeffxu@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Marco Elver <elver@google.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Chia-I Wu <olvaffe@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Ian Rickards <ian.rickards@arm.com>,
	Jann Horn <jannh@google.com>,
	Jeff Vander Stoep <jeffv@google.com>,
	Jeff Xu <jeffxu@google.com>,
	Kees Cook <kees@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Collingbourne <peter@pcc.me.uk>,
	=?UTF-8?q?Pierre-Cl=C3=A9ment=20Tosi?= <ptosi@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Tomasz Figa <tfiga@chromium.org>,
	Will Deacon <will@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Allison Henderson <achender@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-mm@kvack.org,
	kasan-dev@googlegroups.com,
	linux-arm-kernel@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	kexec@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	rds-devel@oss.oracle.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
Date: Thu,  3 Dec 2026 11:11:31 -0800
Message-ID: <20261203191131.329097-1-jeffxu@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <CAPAsAGyQ8K3vkx+zPewKguYFwFcYc=iqri9ehtHowfGiKPoyqw@mail.gmail.com>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org> <CAPAsAGyQ8K3vkx+zPewKguYFwFcYc=iqri9ehtHowfGiKPoyqw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 1E59314000F
X-Rspamd-Server: rspam03
X-Stat-Signature: hqxnhftcdhjhqzjyas4p9i9ad8o7gx8i
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796325099-107833
X-HE-Meta: U2FsdGVkX19fx0GGjUaR4Ep5l2rPJE0y6rb+sFKlgxmBTgmlKS8xoHpPVYgDR0aVTWE8E0LfmFBGLNwmjmI+GPFMc9fo6AdSPXFSIdjzcYdWclPcklJVMJEZYOIjVwwkmGE0j3Ok2P6nXhczkusd8veg8nUaxekgJqqQ3cueL5LUSYGt6DoUhTzDVRBg5Fp/MiWdrSveZDEPT6bH3j8i/yjnnmceiEXNIbGIDtO+MhrvPqAvDKzqYqSMPSWyAKyUkgpC+0636nA8KkMgVidppWKZiqpknXQVbGwha+R+gj44MgZGCHTsNidty+qFrBLGw4WDc1khZIaZSVIkCTnWMT6TN4iMcizwXqkbOi5FjLdGfHkFfdGNewWSCYq+VCmk/rYqwIC6lRpyu5QNJ80712UGykr9kegd7uI5KDZoVyjZTh8ToFspcoJFr57fmU4g38XJ5VPCXrPkQ6r4KggayBizlYHcUSpWiC57tYD9xLoILktMibpJbDiADQB2BC4AKbDfzIZzVkPthExo3QNrzWKLy07KCUDvARNonBz2kUz2B0gKLRhCe92Kqu4/FoUU7QAcxEsuBmzpNxGyBAmbRlkGUwK0vt0JvuzgazE5+wi4C7ssm9fDnyWtmxNG46LQViO9SASDdnRoovSkE/Dp2zAilrjaquQjPO10etqajXqfGIaJ4H0GibcbqPSZG+M83w8LTLJRno3Xs/qGTLjJcioRfhMx+GWgOwAHOjOdAK9CZRz1KY3Dp+TL21Af4dI1M/2yRR06ttD3KVui+928HW/4cjbZI/838LkQf03Hsuzg+seQevUhDJ3xFJV1xQaGVu17XqFww6uXCQz2M7MVCXPkBqhlPsoMli20o+N3vaDSPIC0TAjFjPQvRmi1INjmhdthu2O653Tp4o4VGrXlDMHoreJMOpS4WGFLh11gM1h4zxv7V6tzkaS6NejVSoPecJUjMM+1wxTX/r+6XNX
 qaqjZiex
 IyL5mRN4dZTwRMR4uGCD4vrLhUNbHbiUCgwBwZICJB2ozRL/bY0pbPOOn0YSACpL9BwOfqFU055LZprjzwCjP8Y84W/27vdVM6tEpjN4IfzYY9/W/BDoV/7v5B79VNiKgMGWoUbk+6QeHvEMTva5WKdv5DENomMReCzLJvyoROfU30CvGJr14OZd4MLRvrULCMKBmn/l3WfoDWwdEqIWip306AGXTzfYS//swpKaNodA6KWpPyDr7VdGeM9adn7uMwyYXVUF329epn2O21PYkwYY5y2aFXkfGaQu52UMKvjy1tRHlTlRQTHfx+TaRRaSt6laACWn788vLyvltbVKsDH34rqLV8thNnBJmXghbuc6VD0JxthPXaqVE1B/mkHXygSqawMOM6HqWZSWjKIHKp0iXc53SFl+GYPKulUJqyFjOvwPvxvAdrkILjSYeJMlxZFlBZYQm7jffblC1SlvaSr0bq6sBUZJHZ5L4yhwR5yK/I/upUMuMdT5M+36T1laLplicsUO7p7T28FmdQlO2QfzxpTxIzSlJLVko/ZsOTJE7t3H5BpU8Aj45X8Y98IpwAaABB/zfWQks9ZGY93EJY2NqAqVq7wq3TtqNc0ATONd+rmgdd0VSiwLomn6SWYrWxkVj1FsFUE3TQ3s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 12:33:56PM -0600, Andrey Ryabinin wrote:
> Jeff Xu <jeffxu@chromium.org> writes:
>
> > On an Armv9.2-A device (6.12 kernel, kasan.mode=sync), this reduces
> > 32 MB /dev/dma_heap/system alloc+free latency by ~80% (~59% alloc, ~98%
> > close) and improves an app-loading OpenGL benchmark by 15-23%.
> >
>
> The changelog describes this as a performance change, however for at least the
> HugeTLB allocated with GFP_HIGHUSER case this looks like a fix for a
> false positive.
>
> Since the 25c17c4b55de ("hugetlb: arm64: add mte support") can be
> mapped with PROT_MTE.
> Anything that can be mapped with userspace tags shouldn't have
> in-kernel KASAN tags,
> otherwise it would lead to false positive.

Good catch, I agree with you. I'll update the commit message in v3 to
describe this PROT_MTE false positive fix (referencing 25c17c4b55de)
alongside the DMA-BUF/GPU performance numbers.

Should I also add Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
for stable backporting?

> > Callers that access GFP_HIGHUSER pages through kmap_local_page() or
> > page_address() (such as ramfs, pipe/FUSE buffers, kexec, and RDS) lose
> > HW_TAGS checking on those pages. None of them store kernel structs
> > there; this matches the trade-off already made for GFP_HIGHUSER_MOVABLE.
>
> I think the main reason GFP_HIGHUSER_MOVABLE skips KASAN tags today is that is
> because userspace might use tags and has nothing to do with not storing kernel
> structs there.

Fair point. I'll reword the commit message in v3 so the PROT_MTE
requirement is stated as the main reason, with the per-granule tagging
overhead as the additional performance benefit.

Thanks,
Jeff

