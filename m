Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6846606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=HakMcm5d
Received: by kanga.kvack.org (Postfix)
	id A604F6B05B0; Mon,  7 Dec 2026 14:16:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A10E36B05BD; Mon,  7 Dec 2026 14:16:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 906806B05C0; Mon,  7 Dec 2026 14:16:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6B3706B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:16:00 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8E378A8893
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:15:58 +0000 (UTC)
X-FDA: 85518141996.26.E1C32AC
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	by imf02.hostedemail.com (Postfix) with ESMTP id 4F8FD80014
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:15:56 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=casper.20170209 header.b=HakMcm5d;
	spf=pass (imf02.hostedemail.com: domain of willy@infradead.org designates 90.155.50.34 as permitted sender) smtp.mailfrom=willy@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796670957;
	b=QLKR8MXdAlDjhz34FhYTUW1zAchvMiWthHAmnM7pntkz3ncO155ZqJz2L1DNdTCABb7gC/
	2PwjqxGAh5HjZ5+dxyzeXwZ+yxpoB78ouglmIQM9FH7UFu9vBG4RNlzYx3U38sFbHA/ZLL
	lGu+QpLCStMcUQIIika07h7hjEK03fg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796670957;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=G5oS/r0j4sY0vxzaayyn3hWG+kFgmB3/Z1KZ+QTHWgM=;
	b=1PKx3ycfr91A4vSnGfqzlLuBStS/Jtf7fX4QH1OtokFEFX5jMkQIjU3C4MOSyF0NUGEB6W
	dUiT5L4nBBX12WfN6jVr2J/F0froCMgCyyI2sUuw9ydFjooRQC25Kx3tB0BQ+dZWu3GbER
	cU+lOo4GMV6OS43iwRIYrKQkOvO0hog=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=casper.20170209 header.b=HakMcm5d;
	spf=pass (imf02.hostedemail.com: domain of willy@infradead.org designates 90.155.50.34 as permitted sender) smtp.mailfrom=willy@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=G5oS/r0j4sY0vxzaayyn3hWG+kFgmB3/Z1KZ+QTHWgM=; b=HakMcm5dug+N3fTEBTxHYoRXFV
	zprwOyx74Xjh0I4p86olOskNLlXNT4IJcRGw2fip5CT+xcqzjGoep3hO8V5WM1yUgCUyNHyubnLxO
	yiy5HvSIWjwKauu19ik/kt93M7eEY8hZECSjFRGv7/hwZCG1ni0+2jUv3wlC/hguMXL3lCiSIffSz
	m/jOE8qs9eVJDwOCmtEzFZ6x7IuGH30/VXKF1LiKzxbhQmL9/hkEx6IKAzf8G9M5SkSANjoDAIZb8
	Oa0KSzI0jqydMjAN2kG9V2lWNK9I7RqPgbxZcxA9RHMDKls/07BgXRNhJtchojwXWqeVa+cMOK+Oz
	U6YaKSMg==;
Received: from willy by casper.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeBm-00000007R67-0ycf;
	Mon, 07 Dec 2026 19:15:54 +0000
Date: Mon, 7 Dec 2026 19:15:54 +0000
From: Matthew Wilcox <willy@infradead.org>
To: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Shivank Garg <shivankg@amd.com>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] mm: remove unused vmstat and folio refcount
 helpers
Message-ID: <axcF6uT1__eUMPHp@casper.infradead.org>
References: <20261111-unused-sym-core-v2-0-3edc7fb8581f@amd.com>
 <179456369702.3609.11370807693107108517.b4-ty@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179456369702.3609.11370807693107108517.b4-ty@b4>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 4F8FD80014
X-Rspam-User:
X-Stat-Signature: q9dqxcsensjdwfrs9mnmfm3syar6mp8m
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796670956-134500
X-HE-Meta: U2FsdGVkX1+kEVOEHxhBJiHx0s+M5AUCW6JGTqWjnBpfaw+bFfY9ZTApifliElF64RIaIuAoxZcLncG5Nj1elVxGyy5jAoHsOnMfNO+RnbaWxf29KCtL1S8PRAb0ruRTOfGIpbomfsFcTBRsAjVccKSjvqHSMIcbUhtQ0OawVZciWzmmV0KdpGs1nA24IfFJtif1ul+WlXBdvWEOaGltZ7ID//oGwMFSCcZwgjtwxwS4VPKsGs7U9cIxf3xgjKEhLjcCT5UYAwY/aCGoNlsoNkJbh3wxB0d4nPMF+oNCRAhHxIHLI4Xt1n9+gopNWpgte15fXoxoQ7uL0w76k8oT1xQRLpJ6SXZ9TGKsqfTxJ3D865AIZGEgBQ246knTn72JaTm61/jWtpON+KJcwUOvepkOTHBWRqCIkb66vk1WAVasjhp3+PMO9lcyxZ2AlF9rdepomu5i5J28TxGPWwpjcK99L6+BT1yG0vPQke2XP+QUMcXCGrtQLc+dCh/rweh9u6ef8U0uvHR9O6DkBGq/RuZMyWPmazM5PPMFkZfryKJnO6K+ok7PpT0/VI5B7/z6CwocDxAa5RlqU7TuJX/Ahv+qeiftQWYZZZUJHp6x5XZg3Wp8e9xJMQZtpM1ee/f4+WCZJPHMUUqNK/piFipvR4Oe100BxSCWtkoZMozmUrqI9dtj8K79IeOEflyPBctsLwCvLh6RohghPqY8lePk9OmvsF3A8qRYyuyza0KKUWs/spa4DB4mFuoX3w+QRmmuFk0TU+FJEMdIW5qdt56RfAk+cr1EcWqkaWfIvPBR4BrnBAMPqXh4CXtAErfr1px4QGNpnv/kAvHomY3F6QEWbiZTyIvnUX2jbITMFnI6Ovl413IEP7IepTAgxp7iebTZgEEckUPn66DfE6eXMY/ZK+XxFqrsD8y+NRCRhIfTDEhTH1pJf5M36DYxBDyWmizpcteNblOFcM3TItPqPe5
 9lbIRBDq
 6x06/CQMah4ngS3y9AXV3O5fuF3yzbCrmEWxN+qFJ5nr++BaAL7Io1L5XOLwh6pQVqerObSjQmlrguP2kiJClUbYV5ovWbHLuVI6qW01mgC7barduFMfmuQcQh3o0yob4CpbU/5UiR+hNkq8xJMivT3XpRl3YzSji0f6ZUtGadKJBeHqmGl88S0MgGhmgzABvS+d0wqBNyZjm6uuOKn3IeNzHDTCKhXo8wFpGGhluQXlvvXC/AOwoA+qnsJPYANCBDoG9ZdqzsJ4OQewlC1Xp+WtJc+4jCDkAQlz+Adsi2EbD7n2veMMXwSUI7tspVgEEbMHVVQwHURZYjHYyMuGsNRFCRsRVQZYQgz5LduQCzjzI31zAcdIn2hQl9fH5+KOvXQuyzds0SjjHZE8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 13, 2026 at 10:54:57AM +0100, David Hildenbrand wrote:
> On Wed, 11 Nov 2026 03:34:32 +0000, Shivank Garg wrote:
> > This series removes ten static inline helpers from
> > include/linux/vmstat.h and include/linux/page_ref.h that have no users
> > left anywhere in the tree.
> > 
> > I found them with the kunused scripts [1], which I wrote with LLM's help.
> > The v1 cover letter [2] has more details on the scripts and how LLM was
> > used.
> > 
> > [...]
> 
> Applied, thanks!

Please drop these patches; they are misguided.

For example, folio_ref_dec_and_test() being unused is an indicator that
the callers should be converted from page_ref_dec_and_test() to
folio_ref_dec_and_test().

