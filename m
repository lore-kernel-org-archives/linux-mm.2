Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2F8E606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 09:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qkos6dzS
Received: by kanga.kvack.org (Postfix)
	id A46F16B05B3; Mon, 14 Dec 2026 04:58:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D11B6B05B4; Mon, 14 Dec 2026 04:58:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8979F6B05B5; Mon, 14 Dec 2026 04:58:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 640AD6B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:58:08 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E48911C4348
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:58:07 +0000 (UTC)
X-FDA: 85542137814.01.EEAB38C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 46C4320005
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:58:06 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Qkos6dzS;
	spf=pass (imf31.hostedemail.com: domain of osalvador@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=osalvador@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797242286;
	b=fmNijZFDms+WxCClLtTgf9Bt9K6mYLrkOoOwVOzw6jO9SM/C/vR5Ik3cq86HK2D6/7cvzO
	s0PuT3zGuVezp5Y//+cfMFuZ7N0iLQMTxMXctDF1nFpeWngnzwQ5V8ZY/PTbhinTlkRrBJ
	f8fCXOIwdnw8ZINlc74tNXunfbqsGT0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797242286;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CTUGz3DPTmMUZurAPDorTW/4/3CC/3x7pZcbEUbOtEc=;
	b=5+loCL0pIV5utu/N2ZTpKmFAZOPLKvZ1FRrZLJ0tNMkqe72HHbuGI6dmMDqlPWwJjyPKwa
	9O4IHa+o5932/cvpSxxS3e+ZJjt/ONLt5v/QTHMdkXp3BGHjQ+bO8uE2OslWsMwBQN0B7X
	3fiuAemWbetcTbLhMjm5f/kf8VrkKsA=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Qkos6dzS;
	spf=pass (imf31.hostedemail.com: domain of osalvador@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=osalvador@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9BED0409B8;
	Mon, 14 Dec 2026 09:58:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB5A61F00936;
	Mon, 14 Dec 2026 09:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242284;
	bh=CTUGz3DPTmMUZurAPDorTW/4/3CC/3x7pZcbEUbOtEc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Qkos6dzSEIgQimD9b0oDtZofCf1V2AZs7cTxcBWicdJ/nt4XaFF7SFEcLr5bBfkX2
	 ihtksMkxIgqppGTC8Aq9f7anhCLpNxQmIHmFtArhz96XOcV3gt7i5Q7Zv3jwrCk0M/
	 5f8NTmh1Iot9gz5N73Qeu+wJvSbMpBu3LK6Q09/ihy5aJBd0z9l0DzDcykF4+zEFSS
	 XREBgxIoqgINtA/H/euqOgDksF9SGYGB82oGJhRJU5vUozUYYpH/irNuJkCCoNA7bm
	 iedasFOiERHwBqLF/RsK4oKdLmx6xJ6mrBn1RCh0yF/7Yruwd00Hr5aZlQcg6ZGgu8
	 ML3D/w1fx81Dg==
Date: Mon, 14 Dec 2026 10:57:57 +0100
From: "Oscar Salvador (SUSE)" <osalvador@kernel.org>
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>,
	Chris Down <chris@chrisdown.name>, linux-mm@kvack.org,
	kasan-dev@googlegroups.com, muchun.song@linux.dev
Subject: Re: [PATCH] mm/hugetlb_vmemmap: disable HVO with KMSAN
Message-ID: <ax-9pYcMlWlDTm3w@localhost.localdomain>
References: <20261213104508.883929-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213104508.883929-1-songmuchun@bytedance.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 46C4320005
X-Rspam-User:
X-Stat-Signature: umw5t17x8bwi3skcdp15tb6stuhtta99
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797242286-747108
X-HE-Meta: U2FsdGVkX19QH/z2wdg33KJS/cVLzlxMsJU9n4OA65lxSZYlpI7YLHJw5PM95HxOzA4ffN6iYWbDG3pPJuVVWtbjHfEmqIof4+yVMntYdsN+AO/F7TcdymioUCBjs2hLQo2rseFUeDsjoZOrEj831RFFJWgQ98Q2orjc4pXegsrQcyTnieO60Nfuh4KKxPF+SxoN3/dpmg0yoIPdfARpUL3BXN/t8RJ02MrXjxuYUf1Frm8BxWgU8zq4CArqnI6l7ANrDeKZBHuyHvAN6BmfELD+ybzsO1NmJiZXGXwcQ8I9OMy8v8q5G3urfvO0V1bs7LpPfzWbH52xK2BduyLEFPR/E/BWVUdWSQhmNCYLT8+mLSjj6EzMaAJG25kDsNH3ASpkhdEaWN2MinZ+KWmI3xguc0xcgTTFczHlKvktjXWufcTEiDiR+cDcLH9caGwqdQwMiXZ1SVwyCGVTlJfo/UA9UMXOr9cgUtzcA1pJNF8s7e6sC5fTDD/67ydU14bTmKdGHsP7Pc/WmLElV3h/AeOcYWmEYFJEAE9e5ZtZFep7i7d2+EuPH0qgcMp+pMLaY7GirBtfdDlOhpnIMVErg8LlBhpaa4Ca/CiA8O3WQLfnm5VjCfpLChV4Ov6NCSk47VO/LoPAl+Thhac2+ADkUFQ6XiyYPhxW06K8VWgKBw5QoG9AwWEIl2GbKYOFXiVa/w/NWQUrBKiQ76UHigFEQ1fCJ9/0PSgcjrFewP2JxWilhF+UFDrniv15+w5nAujNFFxBhNrOfTc5H9cRlf1E5r9Vmnu6NS9UNvP/S3Ev6/iMlj4PZMfaMCmuvAf5j+Qtg2R7Y0FovF9brXsbwppqWldVdVOMsxoWKQ5zNjpWTcV/YB7kGzGlLPLLGQLaya3cYKYvnvdB7czzAGsZlT1sRbfnVi1oNIkAUHyUcs28UiGM8EO0jGSU6plqTct0ZNKFWkY/olApNdFs78msjVy
 DnQuBAI3
 g+xgqQa3XV9UEyu9CCOwngh1SoJ/wpcVcV0abXguVI0edPN59QhuLyINfmODhWezsO3nJBx7jdkRLJOnTlLmySPOYIp9U94fDHiPK4s5lVxmtMRKtJKzwo+rse7S+kRB7vMBU3dfZqze8zNU8Mbig8sIrJmUwX8T4/Uw99o239dnsIG6UfOQofX9ZSomxJJopUnVPVuzLMFYXwce5zS+fMGUD9l8fFNwmcImgjtzk948AwNtJV4gShtAAkiR/cQgMMZxuaZu8SBoLBHALoxeX0tWqQGr5sLpxSPJxpdXMHUt9WKQqF9VgyZLMs1Y01A+ERuMPqpYQqiAbKqdOc2s6yGCFRrELFdQbHfrC0dW3aezgUXccwDr2T15DFU3w6RdeNv2tEPy+Ptlz311uxBTYdMh7sGSRGjXY2XRqtmQhSspaq0J/nmMbqZ7sO9MdRuReHQWNCAzwjZD7umHtU1NyEMSqB08j2g0PD++eWjkZ9FpZ6+JUKJQ33jvW7IR76VOknqmgkJJiLA+nU0IjZ3SzHPPlYc8n8XEmxxzO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 06:45:07PM +0800, Muchun Song wrote:
> KMSAN assumes that every allocation returned by alloc_pages() has
> contiguous shadow and origin metadata: kmsan_alloc_page() looks up the
> metadata of the first page only and then initializes PAGE_SIZE << order
> bytes from it.
> 
> HVO frees vmemmap pages backing the tail struct pages of optimized
> HugeTLB folios back to the buddy allocator.  The metadata of vmemmap
> pages allocated from memblock comes from
> kmsan_init_alloc_meta_for_range() and is not contiguous with the
> metadata of neighboring free pages.  If such pages merge with adjacent
> free pages into a higher-order block, a later high-order allocation can
> overwrite memory beyond the shadow and origin of the allocated block.
> 
> Keep HVO disabled when KMSAN is enabled.
> 
> Fixes: 4fae1d21a54a ("kmsan: fix metadata loss during HugeTLB struct page reinitialization")
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>

Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>

 

-- 
Oscar Salvador
SUSE Labs

