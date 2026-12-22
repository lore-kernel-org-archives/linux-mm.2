Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22503606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 05:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsepTwRY
Received: by kanga.kvack.org (Postfix)
	id 2B3F26B05B1; Tue, 22 Dec 2026 00:11:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 28AFE6B05B2; Tue, 22 Dec 2026 00:11:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 154C36B05B3; Tue, 22 Dec 2026 00:11:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CE51E6B05B1
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 00:11:27 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 373EDA9737
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 05:11:27 +0000 (UTC)
X-FDA: 85570445814.14.96FCC37
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 1DF63140002
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 05:11:24 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gsepTwRY;
	spf=pass (imf26.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797916285;
	b=0kzhMzAP1JcOlL7peqvVaAqaAZ4GdW8dC4+tZfrBVeG0Cl2TZ2S2sZ8u3ZMgM+iEPOdOCl
	1E0RygpdTkrLdg00cgYcKc1VItDyJpCmuYkwUXf5qGK/UkWCa+iXoVMkeFhnc85+RBXDTm
	O1yZ75eWyjBHlzzhiAk4NppK1JaK5vw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797916285;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=m4EdY9U8AOQcXHktDo7AfxDJKHS09s/Kf4AmAgmF81A=;
	b=gLZEYsGN5bHr0H2YLDaT+97eTfqI/QxVd6GCJjzIz8HWXJXVB9j2fcp5aOJlaE26S9V/M1
	9lzaHD75ueQRWpOmJW9OreYrgvH205WjF4ig/fPk5ntPRLSk4bzeZf/mefYncAs/kszmEM
	C0E5tuQ5TqfcvmcKw36eiCgnjGxfqOA=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gsepTwRY;
	spf=pass (imf26.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3E8AC44FF3
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 05:11:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 252671F00AE8
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 05:11:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797916284;
	bh=m4EdY9U8AOQcXHktDo7AfxDJKHS09s/Kf4AmAgmF81A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gsepTwRYE5UjxGU3aUmryzlVaAT8XOAPCnLCiw0g6xyiFsxBsMhU6CB2vVfz7Nmn7
	 tdmJyNd/OnWf8I7fAc084ssU2OhhpUKOCmTsYwL3e7KwRLhWlXYCkgt+WPqjXAv7da
	 wqN9HOJgPSdQjC4nvJEcygpURaIXyzWWS6ypEbgikDrTzd8F3pXh8LTvYsgF/HDlne
	 gWXC9Xq5EBe5klrWSbhWsSstKcvvGtrbpZS3zQEnQxdCF1BY1CwingpmZEq9oEvlp5
	 QdaHZ9nDU1+mk3e9lFQvB9VjDKIutMcH1Vh2hos4MrJEbszzC0lu7TZcpBXqPVd4+c
	 1ZopgUimMDrZA==
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-952c36154ceso33003385a.0
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:11:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEkNAvNW7cXAuh9iHHFDg2damYMO5VGlCKFPYHJKCvffBqYQTHnzbSThm+cQ7lzof6Fxhhi1qQWNw==@kvack.org
X-Gm-Message-State: AB4q+uEyRKFYJZ7qqyqq2neBRYtCL0apVVqNOqoG5COzuvG8taywbBGM
	7e8cjgvZAztNL9SbhNHWKPVclMoYlQ/a0F6vHLlo2KedxFRDng2C2YGg9Qi2VOfCxRqrA90IYnf
	RAk4U6JN/nh6Tvj/rCx69EfZ1o97Yuic=
X-Received: by 2002:a05:620a:4091:b0:94c:8fef:6d5b with SMTP id
 af79cd13be357-9562b93e29cmr140910185a.36.1797916283336; Mon, 21 Dec 2026
 21:11:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org> <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Tue, 22 Dec 2026 13:11:12 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4ykLggjWf-+a1tjJG15DrTk2tVSS41n5+5YVCDpyo6TVA@mail.gmail.com>
X-Gm-Features: Aa3M54qEfkJR8pW0xMIr0eAWAOzPTLgJOIqiwsfRfxAHu1g9n85Kx8IvqxUDD-4
Message-ID: <CAGsJ_4ykLggjWf-+a1tjJG15DrTk2tVSS41n5+5YVCDpyo6TVA@mail.gmail.com>
Subject: Re: [PATCH 15/28] mm/huge_memory: deposit page table before mapping
 the PMD in UFFDIO_MOVE
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>, 
	Xiaokai Ran <ran.xiaokai@zte.com.cn>, Oscar Salvador <osalvador@suse.de>, 
	Dan Williams <djbw@kernel.org>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Suren Baghdasaryan <surenb@google.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Hugh Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Naman Jain <namjain@linux.microsoft.com>, Michael Kelley <mhklinux@outlook.com>, 
	Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Anshuman Khandual <anshuman.khandual@arm.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, Jens Axboe <axboe@kernel.dk>, 
	David Howells <dhowells@redhat.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
	Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
	Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, Mel Gorman <mgorman@suse.de>, 
	David Rientjes <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Wei Yang <richard.weiyang@gmail.com>, linux-fsdevel@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1DF63140002
X-Rspam-User:
X-Stat-Signature: ke7gyqe948esnb5wjzk5gdffhqurxfju
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797916284-897172
X-HE-Meta: U2FsdGVkX1+OqDnxqdyyLLQA1xWJtnjVip3huJB8inOSftECvVf9gi42EgPFPWVXpLkNwaoPPAxxw39vamgM9cVaT3XSiDqHLjMYqAyerNZisSsi4VG/wklhEJBDtxBRYl3VoYmlGo/2i8yCmmdR3jT/8gS08GWENBYoMm/2N+NhZoa+akeHkz4G0i4347mCNFSwHb+c4B2UdOan8RvCxoywvwALdyjR+3kWDUO5SzOF0ZBKZiYmrciYf6Y0IXvpi74rot715tKAuq9Gyo1WpS3twGNHyC3PV/vTddP37m8IWkqZrgvZYzJgHgpY2c2u54NcoiGSUlyHATNbQu11zQTTk9IqVl+9U7Tfq3OM1Js0wBEOWUeWdPHnfIvGEtUJBE+jZCpINKUHWaGK0SJkUp+fgl4gJI8W+59ej7V9vZU1NNz5avMXr59aIOs0YfuWizJk3oFu0dk77TIfuY8kf6kxhFYY2O0SGczB99amM6JbciPcXqFVIjuFNUsfMf/riVnTc/gpjTdIysDxVwAS8aJXPPNUZp9KtEeypouIa/yuYHa883RNVmUZ7/Ko3x6Gmhp8haFYHkDXRr3Mj9hj/EuZfVvSH09sjU+6z7NauGr/sppZ+dXsONwVxQYg1gWdVBJBU++P9yTkvQjWYZ9RdIYEfkd/uE1YqODo0EZMOCb1ucXpB+H5Ub4gVYUFXHtoh6pwp+Pl5UhX4CK9OxKvpPsxQ17ARbX3dL0rYNY8igwTSIv87Q9U8v4Ch4KnpRFHBAq7+gW7Gm6InHfAI66Bq5XW4XKvUPdEGhYmlw+gpbPQSO7u49+M7p4mdG+0ULXqsO2fylEzbh0th41KLnEKN/80YmQRwpIu9H7jni0Ksh/lyzz9vK3V9/ZHhgxcjblYpBrWLBdRzNrQhkirh9sPjIlMv1/0L3wcko7TmwqhHpfvZ32uyyJrCfpZG85m/URtzhpJCkuzxQplVlo/dp7
 UjSCGbKG
 1IU3HpCjeeZnApyBFSK7Qt8KtQvffim0PbT9fVLhjHDKow+wgOgkLKJaKzSPUKQaSNzSHBfs3bpYW/lD+Nx/G54hu6vYmAfMHf+gAAUWrt6MJQ0D3gIGY1mDZEYo1msEYIXeSrI/lTQYZz/r/mi/mjL+maSHrM00j5yWPwPnFscLITtuOgP1myAkTdFdTCEFoD7WjKri9jwiTD1hIfUdy/ci4boejzW4eh3B7xzcsnY2mRDZBToavSehmIVveBHqRvTw+gSEML3GKHPK+jLOccy8qRDJpCMjWDB5NiiyIjJcyZnq175qpbyRJoTCbRregQVqbvK/e18tiuVptbYH+ZFWo+nAQvghn8sRI74W5k8WYfJj0awNFR6Cq4jc6aJIpQtnO+dX7MDa4/CGsTgHFzlQzZiEImbUmQC1lcyeMD+JcXFLVbxxnGXLxh2AGNsJ0Rqd0VmUTiPuMEBpo2RdL2vuvFpJ/nPbv4e9qS/OUB0r7Qi7hIWe2Vx/YElpl0bB1OYP7sa57n9foMR+AVH05lpyicHLVMnIJJoLKtDJctcHaaTWOk2T/T9S6Bw+Ufi6h9u3Q7/MweaufqbUaWCtnkh0T1hFq+RzVQOHi3GmJaXrfjFoiljxT0XWsQdG0XRlrpYAqkl05rAVF9ymW2lZvn6//dZSFNVROzwbVyARrYd4vngp38b4KZSY31g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 4:07=E2=80=AFAM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> When mapping a THP through a PMD, we must deposit the page table before
> setting the PMD. On ppc64 with the hash MMU, the lockless hash fault
> handler relies on that, as it will use the deposited page table once it
> walks the PMD. Note that ppc64 has proper memory barriers in place to
> make this work correctly.
>
> However, move_pages_huge_pmd() sets the destination PMD before
> depositing the page table. Consequently, a concurrent hash fault can
> dereference a NULL page table. An unprivileged user can trigger this
> through UFFDIO_MOVE.

It would be nice to include the oops message here, if available.
Perhaps Gregory has one? Either way, it's not essential.

>
> Let's fix it by depositing the page table before setting the destination
> PMD, like move_huge_pmd() does.
>
> This has medium urgency: it can crash the kernel, but only on ppc64 with
> the hash MMU and 64K pages.
>
> Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

Thanks for the fix!

Reviewed-by: Barry Song <baohua@kernel.org>

