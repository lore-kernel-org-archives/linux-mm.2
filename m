Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9B8F606A327
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 17:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2VeztYo
Received: by kanga.kvack.org (Postfix)
	id 6EC216B05B4; Thu, 24 Dec 2026 12:07:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 69CAB6B05B5; Thu, 24 Dec 2026 12:07:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B2E36B05B6; Thu, 24 Dec 2026 12:07:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E57746B05B4
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:07:24 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E3FD3160BBD
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 17:07:22 +0000 (UTC)
X-FDA: 85579507524.07.6515795
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 5A093C0019
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 17:07:21 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G2VeztYo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798132041;
	b=G7mkyQxi2aeHeNsSnXagRhfDkHrLuXwvX3nam6XNn3w27OYzIqdxdrx87cwSS8dOnA9TUs
	ykswsJcxALK6YrcEWds+s+iP4a8Pah/ZWz7EASqrHY8KKabs16/q4hXFjhneKAv7zzRaDy
	r+MWsOWP6wbhlAZKmnIogrqwsTdZ9sc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798132041;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Lzj31zt+wR8e1TRzvmv80i1dPkUK4rceSNbOXLsyRu0=;
	b=MAt2VECyGI6fDTnHinDqHBCUPLETla5yF2nDiLfCA4AlhQ/asLoJGNzOA1dpHjEQVhGOvr
	T4R7fqKxGciYoJmPBUNebVShYwgKxR5zI2y1DVvf/dWCR+EGEok0tL6dthxNU5Q7cxDJma
	pbgrn753Ai3DtGahGsM5MICd659/hgk=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G2VeztYo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 997FA40612;
	Thu, 24 Dec 2026 17:07:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A22FA1F000DA;
	Thu, 24 Dec 2026 17:07:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798132040;
	bh=Lzj31zt+wR8e1TRzvmv80i1dPkUK4rceSNbOXLsyRu0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G2VeztYoBQvU29hYk9T8wzO/+w4XuJfP5ZHfomyn6NQAsRNNrLDQLCl7oLyPlqjHn
	 qYekzPJPsDJnay3L/JjUh5HvoA5xn57PBVDvHmeyAABVC+WNXH/1AYqXm2YRIY7jy+
	 LbeIc2498X8KxJAfqTeNByCmvLPn7I/KKypP8O7KprNPDG2R2sIxuXxj+HPo1ekP3G
	 S+Em0pRcZVk9L8QSZQe3Hx+CSdfvHs8XosFyzzh/GluLGngfja8DbAXLf4CfTA5QRx
	 glyGTWIc6mgXkV+dVuod+lLK/q3B4ioRShJBl2WnIkL0v0Z9vAZYk4fZiaB9qeibGF
	 8FdWDvA0b/BdQ==
Date: Thu, 24 Dec 2026 17:07:12 +0000
From: Lorenzo Stoakes <ljs@kernel.org>
To: David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	James Houghton <jthoughton@google.com>, Peter Xu <peterx@redhat.com>, 
	=?utf-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, Muhammad Usama Anjum <usama.anjum@arm.com>, 
	Arnd Bergmann <arnd@arndb.de>, Andrei Vagin <avagin@gmail.com>, 
	Stephen Rothwell <sfr@canb.auug.org.au>, Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Ying Huang <huang.ying.caritas@gmail.com>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
	"Gregory Price (Meta)" <gourry@gourry.net>
Subject: Re: [PATCH v2 0/4] mm: various sashiko bug report fixes
Message-ID: <179813187716.759256.13558561189207008831.b4-ty@kernel.org>
References: <20261217-sashiko-bug-fixups-v2-0-87011d1a841f@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-sashiko-bug-fixups-v2-0-87011d1a841f@kernel.org>
X-Stat-Signature: aeg4rm6b3n4ioidhgak1sckdih7xy6t3
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 5A093C0019
X-Rspamd-Server: rspam07
X-HE-Tag: 1798132041-726567
X-HE-Meta: U2FsdGVkX18XXmMUxBgRGjKjyq9PgPeDcaE6FkXuRppHXCXbWo7KdH8XGPzNHN+KUzHhwgykLpY7+uU2MItlj1xLpo4dD9AtctCko5Gcp79nJTKsnblY9n70ui/ZTJM2QEZGEDcggO7+2Xn6JqFc3zOfwVh/lZevZoCpowZ5zgVfnsh1ylItFzdD/39v5uFRA4P4EGKunQ+tsjHYaom52H7MljUOOT48YGP5dpDJEIawap1wTtW0B39iOnGBWFzHBU+vm7btGe1V3RBwb/OV0/O5/OUz0d9tFwoYg6obpnn1QMovsxWRFKQW78mOuvbWndsPUhmIt8dc4uN35VNVa/c0yLgp5lVh1o2OkLylyD7oXnoJFpL9AZnfmL+Ol4dGsR2Re1AjkmZrlxkDgQmdWzMvOpRraalYKTay5E8YHlbuSoUZMDWkY/RV4h3K8RZ1mqd1zX8PuKZLQIaHxeBbR5SBtjXXkd1A5txBmKrmTmQSVgtWoZYNLGLtcJzcOgVv8W2WPtBBXS5UR2HenPDUW6+2bzhw+XSm/YKQcDdQoV6IimDxVfxb5eWxHxKydSEKrlABSLffJIooj3gVZHNXypkuEgbbihvkRBEg11mNXOKJdfoGTye6s/uRTb2v5U0SfP+bZyKKazxz04y3GKcBgqpLK2IaZpCUXL42/W6ViaJpQM/+YGvKly4Ma7vLxemM60N+RLB6dUNg4J16jpf3fdtnCtn752+NfPY6bAj8BxjiQLEGXd8x79nH5QfhAF7tbcAdmLhWbuz8keJIWv2u6Sv6Q9bn9DXAoJ4U51h/H+8pLsc1ou2mxyEsjRHunEbbJkkQ53RNv1czDVCw0vm4fWY/xL5rFz9fNYyTooCNxMZAtBmQYayAaCFNkIryRJiqoaaXKspQSxv0O5WwDW/0JdtiLzqRfpkDj702wAH0sn6pa5WA2XrawAQo2ucU5gUBaZJX95HHGMH1x2VgLJI
 MlA40/7P
 PBAy2AsuVq96RhTvOf9khetVezUs2CB+aylm4XffVd7nokVnm8v80E9/xy/s70Nc/mMCUAViB87GT1Y4ZBW+sf4mLsZpqSUWk2jsA/O8LjlrsgIBQVzl1c6vtj2K1ECcntyyGGuiM40vljxjv7CfoAPB4lDeQQGeaWvoh3O3wWt4gQyI1DzjpjGh+7GfcX2rtA/StoT3IFTg4SzgxZA+7Hm9ZK754B6I0qj0Y7iaqn6sb3BKyaGLL5yJZAaybRNejXDFjmwLyY5YAXi6Cn8jvaTwtNxn/vTDQcdSQpHgIDtZlgCHnWFSKfrmMt4gu6oVBKjdGKUHaEW5Yk+loXwekvhfG2BSZwpcffy6U4uRb3QNNBwp22iPmPZGEPGrXJUFeQO5kRpoEnoVYm87gZj6KQkmIKoCL2kFytUqxbR/dSorm8bXo80TynCiGPaGjA2gjoyByy3IVONOxdfpu0X17zWwKyUjsx4lnzUHElRVWtIOVnDFFOpoGa0DarcyZ07gtOnpf5IIn64d4xbsMriCjo7JTwxFXmXN7jtX1n7yk1ShfJpCABw5bSEBHmXoZbwODSQkEazytaqkik+0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 18:14:13 +0000, Lorenzo Stoakes (ARM) wrote:
> A miscellaneous set of sashiko bug report fixes, various edge case stuff,
> probably the most interesting one is that I seem to have accidentally
> broken nommu with the mmap_prepare work and seemingly nobody noticed
> again :)
>
> But that is fixed here.
>
> [...]

Applied to mm/vma.git (for-next-fixes), thanks!

[1/4] mm: support PFN remap mmap actions on nommu
      https://git.kernel.org/mm/vma/c/147bd5b8d575
[2/4] mm/mprotect: do not add error to page count on page table alloc failure
      https://git.kernel.org/mm/vma/c/c9a03adb8216
[3/4] fs/proc/task_mmu: stop PAGEMAP_SCAN walk on partial hugetlb page
      https://git.kernel.org/mm/vma/c/18b6d86bbacb
[4/4] [ dropped, as fix already upstream ]

Cheers,
--
Lorenzo Stoakes (ARM) <ljs@kernel.org>

--
Cheers, Lorenzo

