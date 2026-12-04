Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02ED1606A333
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=VSJsdTPz
Received: by kanga.kvack.org (Postfix)
	id 2357A6B05B1; Fri,  4 Dec 2026 02:13:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E6336B05B3; Fri,  4 Dec 2026 02:13:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0D46A6B05B4; Fri,  4 Dec 2026 02:13:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D7FDE6B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:13:24 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E51C7A7A14
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:13:22 +0000 (UTC)
X-FDA: 85505434644.17.C786D6D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 15B9880002
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:13:20 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=VSJsdTPz;
	dmarc=none;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796368401;
	b=UeAgGTuws0rJRf0NZil+2gkJX7IYmIgTwmnQ0g2np6JCkO0y+WaXseRKLLdg2xEdg/ncF/
	08sCZIA677CrTazgmrT9G8YemGbIGs5b7JY+OZCzXs+bdQYr81C2g+qntGkcJ+M2sCZSbK
	goBtf9PuNJ3Ep77ZPM5R+Obg8DQ1COQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796368401;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=noh/Y8clq8BDgF7yoCng1XtSGQodiNWKwdNnohC+ut4=;
	b=lbCKmQo+MdATt6cV0sjPDx4e6Ly8GkjfUKSTDDqWa/PsLMekaOjsr2DpUFDp0PfG5ho4H5
	vEkt4St3zFTIAwyUiqmtQAsvDc9T5WkMEvS4vUPts+l3WKx3PZ4Bq/fflvZZAA9C8RdZLW
	z2cNJ7DcWQWubj6UIEMZ9SjawgNHmCE=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=VSJsdTPz;
	dmarc=none;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 29C9140BED;
	Fri,  4 Dec 2026 07:13:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A5B21F000C2;
	Fri,  4 Dec 2026 07:13:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796368400;
	bh=noh/Y8clq8BDgF7yoCng1XtSGQodiNWKwdNnohC+ut4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VSJsdTPzWlXcJbyxu894r7pMrIXwGbIoMSdYiXCS1nuVeHY4NAI5QhZnKhiqldq+m
	 Lq1TwY9Bj3elKk1Fcw55wx/XBvTx8ntfplAMteb7hIduPaNTzYEQOqeNEOV/rqHRzJ
	 LFWF/pGkGTGcwYB9fnI1/AorE1Nro3e1uhz3AvlE=
Date: Thu, 3 Dec 2026 23:13:17 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Muchun Song <muchun.song@linux.dev>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Oscar Salvador
 <osalvador@kernel.org>, Hongfu Li <lihongfu@kylinos.cn>, Jinmeng Zhou
 <jinmengzhou22@gmail.com>, Mina Almasry <almasrymina@google.com>, Davidlohr
 Bueso <dave@stgolabs.net>, Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko
 <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Vivek
 Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>, Hugh
 Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, Andy
 Whitcroft <apw@canonical.com>, Roman Gushchin <roman.gushchin@linux.dev>,
 Barry Song <baohua@kernel.org>, Andrea Arcangeli <aarcange@redhat.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>, Yang
 Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>, Rik van
 Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, Lance Yang
 <lance.yang@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, Peter Xu
 <peterx@redhat.com>, Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau
 <kas@kernel.org>, Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>, Hongbo Li
 <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>, Zi Yan
 <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim
 <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, Matthew
 Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, linux-mm@kvack.org,
 linux-doc@vger.kernel.org, Gerd Hoffmann <kraxel@redhat.com>,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, Johannes
 Weiner <hannes@cmpxchg.org>, Chris Mason <mason@kernel.org>, Jiaqi Yan
 <jiaqiyan@google.com>
Subject: Re: [PATCH v2 18/35] hugetlbfs: don't overflow the end of the unmap
 range on 32-bit
Message-Id: <20261203231317.a373d18fa27198137ea0e61b@linux-foundation.org>
In-Reply-To: <9CB3DC39-869D-484B-AAD2-D38432CAE612@linux.dev>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
	<20261203-hugetlb_fixes_2-v2-18-9bbeabb555d2@kernel.org>
	<9CB3DC39-869D-484B-AAD2-D38432CAE612@linux.dev>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 8wx8q79iiy17qqk85tzjnuag9t9kewc8
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 15B9880002
X-HE-Tag: 1796368400-524722
X-HE-Meta: U2FsdGVkX19002fV+oPnSgNmSHQFWtfDzL6ebkKAXxy16aAYYx8RR0TKc3FTv/yzuGaIimiBB3Dmw30ZWCcWHC9D7VDsOyschHTsMq8IUWgnL1+ZwYaWs/W5ft7SemoSSBgcE7GMknTCQixsO1jZtxOzvsiyssYzejTfQ2+nkMJkx/rbq8gtLMdQrbqsgXdpj23HB9uji8nGsF8qwxxA1M+jzHQbmfUjTPCSmgVHVG1MVv5mRuChUQ4TSTbEkbHJIdnbjEuKOzuW0bdv7MPE8xvwUt9qnAjCOSBlKUStU2JXq+kvXpHEG47ELZ5WafStdwTZAlic1b6twQnA0M57HeuwKyRjF3CoWK6S8WB/Cb7VPqcZCyccn0MZ3YeSZyMw680soxXpKBXd10H1cJfhMw9Of1afLUSLgzpr3K69awaY3qBIgYPBbfoE7/a81uWZdE7Bo8TQImS873mEpfUnI9wG8Lb4mY6iUXdzlKNjpwE4S6ttvrzmF+xUr64UZSqlpqAd4OoY3PQeTiwgbhu8W7MqqOpxZtKdnHreIRIwLDl2tQSVS6FZjwOvyRgp575U61YEwivRB7FssU7Rr2buL7bae6yotgrXoTxw4QhS1atTC5KsqVKG6GTm/Mit7k7eyMrrY1NVoKxIxmDjdbXrW8UI+Gumz7cr1Kc6YBxYhi7pOH7O0vtPSGD5j8CXtm/wdn56abtqZftxxcSKDZDyDKs0wa8T4zHg3KoTCkV6c5HRyUnUxN5+Ky2dEOCUM+aby6LGck7eCN0fBL6Qmw6kymjB2pbtHdVpXoRH8Nx6tzNXZmC5WAV/qQJWMUHTvAcw9+1QwG68dLYXwAwPcGUOHoDvG8enK+RgHo76R8K9mgFsyy4zxKXtxy1SSD2qnLgd9rdWOkM5n3qlM3DVGMoTwWthXm0THJRwD7RG5vOPTmHAzP5c8Tdgufrh7FiaKwfDxkx6N8jopVPsptPSTWj
 7FX6T9ZN
 Luq3iG/7CAhpSU2BYcYAKUnmS82sL9sGYp1XEb0Rbhgi7cP7+4UWEi2qONImM2FU4oo8xzazDttQMuspTo7WNFG/o9/Vrg+rtZXnycqM4sPz+yEAaMyYy5Mc/kS5t3AW3Bk7ojVgN8X2CuSH3GGr7aIUGng7gWL422QbqoHzkj6VTxFJ9XFs/b/i3HQUmP8VRg2TlEtU81uN49EqtuV/eugz2/kttwxaj1oHGDQ/0L6EemMvVaNyps/hdEGtAuR2PmaotM7ElYiQx82EE+uq1CNPRISvjmEettX0MBl9xNUX+rSNxnYjYksh1xvz/fMoibuBdu1BiHgadxknhp0+gI14LOfc7+ycv7GapNmNbWwi6nSW0uAnSHq5FyP68OJ1kE9qU7PNR1EWKfgd9u4dJQQ4Yw56Winduu0nVjofmDK2D3Tu1hXZ+dW1+685f9bEql1J1oZvqS37mjIh4Q47ax3PXGzYa2or0ycK5/YQrSpC56gZDptLYyRvMvhjOji+vV6jrJ33G/V7nJlkaOwUAOn/oVQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 14:44:20 +0800 Muchun Song <muchun.song@linux.dev> wrote:

> 
> 
> > On Dec 3, 2026, at 19:37, David Hildenbrand (Arm) <david@kernel.org> wrote:
> > 
> > When truncating a file or punching a hole, hugetlb_vmdelete_list() uses
> > vma_offset_end() to translate the end of the range in the file to an
> > address in the VMA, limited to the end of the VMA.
> > 
> > However, the end of the range can lie far beyond the end of the VMA, and
> > on 32-bit, calculating the address can overflow before we limit it.
> > 
> > Consequently, we might unmap only part of the VMA, or nothing at all. For
> > example, when punching a hole covering the first 4.5 GiB of a file that
> > is mapped by a 1 GiB VMA, we only unmap the first 512 MiB of that VMA.
> > hugetlb_unmap_file_folio() later unmaps the page cache folios, but
> > anonymous folios in private mappings, and for example poison markers,
> > stay in the hole.
> > 
> > Let's fix it by checking whether the range ends beyond the VMA before
> > calculating the address, which also simplifies the code.
> > 
> > This has low urgency, as it requires 32-bit and punching a hole that
> > extends 4 GiB or more past the start of a mapping. No need to CC stable.
> > 
> > Fixes: 1bfad99ab425 ("hugetlbfs: hugetlb_vmtruncate_list() needs to take a range to delete")
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> With Sashiko's comment resolved:

This?

--- a/fs/hugetlbfs/inode.c~hugetlbfs-dont-overflow-the-end-of-the-unmap-range-on-32-bit-fix
+++ a/fs/hugetlbfs/inode.c
@@ -346,10 +346,10 @@ static bool hugetlb_vma_maps_pfn(struct
 }
 
 /*
- * Can vma_offset_start/vma_offset_end overflow on 32-bit arches?
- * No, because the interval tree returns us only those vmas
- * which overlap the truncated area starting at pgoff,
- * and no vma on a 32-bit arch can span beyond the 4GB.
+ * The interval tree returns only VMAs that overlap the range starting at
+ * start, so vma_offset_start() stays within the VMA on 32-bit.
+ * The end can lie far beyond the VMA.  vma_offset_end() must check the
+ * page offset before converting it to an address.
  */
 static unsigned long vma_offset_start(struct vm_area_struct *vma, pgoff_t start)
 {
_


