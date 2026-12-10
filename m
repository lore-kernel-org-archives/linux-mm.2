Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C725606A330
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z12B/pnh
Received: by kanga.kvack.org (Postfix)
	id 305596B086B; Thu, 10 Dec 2026 09:38:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2DC8D6B086D; Thu, 10 Dec 2026 09:38:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 219C16B086E; Thu, 10 Dec 2026 09:38:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 007096B086B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:38:29 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id CD120120730
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:38:28 +0000 (UTC)
X-FDA: 85528329096.07.C9E890E
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf25.hostedemail.com (Postfix) with ESMTP id 94637A000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:38:26 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="z12B/pnh";
	spf=pass (imf25.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796913507;
	b=tVm1eHena+QOCu7e5X0cWn2Kd7hAkSUlac7xhenVNzQFlQTfjYrGHokA9kADHwrjblPe8Q
	rw/0d+AU7FE/fHG1JHnlRteLDvDBf7CLcBl0IQEMG+I5c2+Vb1KsvumZ96bn791/LRFH9k
	rn9RUz1s2Jcpb7AIdd7s4tUDko0VBks=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796913507;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uZFUsa1N1Se48pOh4QtCY7T0NR7VahQaZdk1T+4Rlo4=;
	b=cUthdn17hUqcnvoEfgCra7IKIh8LnVqOaQ5RLm7kEQDC7//f/qmzgQU4A3uEoLQw/f/t9j
	PmJnpWtbIevQEu1Mj+kLpJKTV4Hog5Pv6dN8BnnCLvxxV8Qzp+H9lu748Qg12BhVGcbbtS
	tz0HI2JSaxMXPyrrPtt6cXpqhOrraQs=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="z12B/pnh";
	spf=pass (imf25.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=uZFUsa1N1Se48pOh4QtCY7T0NR7VahQaZdk1T+4Rlo4=; b=z12B/pnhuQ1w8KjE56psJyma32
	TeTU4lsMCWoqRWkYJyEpOxWIGS8fXhcOvEADp5GtLJ2zn5fI8qsfkcIzJ+DNbBPzhgbLg9ldDAs60
	mODC+SSZqO9vFC6ECsEh4r74JFyC+GYdMkzA5yKLyj08VeurrwyXg6XuzyOZHaDn6rON14iaRzjm3
	H23KRm9XJ/CLM+udS+USI515hb8wCo3tm0t0C/bT0wcZ5gdmtD7gt6pbqv/h/c2Dw9WY4bPAeZBMq
	tRv4p7jNs10DYDFbjIsP0T3z4qitocLATheWZEFo9kMj4f+YB1nVRHLhZ8esMQQxBC0hYaL7YnbrX
	4HBHhdUg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfHk-0000000FYEk-2f9I;
	Thu, 10 Dec 2026 14:38:16 +0000
Date: Thu, 10 Dec 2026 09:38:10 -0500
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hirotaka Yamagata <hiro@pisnp.net>, ljs@kernel.org, 
	akpm@linux-foundation.org, linux-api@vger.kernel.org, chrisl@kernel.org, kasong@tencent.com, 
	rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, hannes@cmpxchg.org, 
	mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-arch@vger.kernel.org, cgroups@vger.kernel.org, 
	jstultz@google.com, minchan@kernel.org, raging@google.com, ishitatsuyuki@google.com
Subject: Re: [RFC PATCH 1/5] mm/madvise: add MADV_UNFREE to keep what is left
 after MADV_FREE
Message-ID: <m3dcg36gq3dlnehkypdng66znrxkvqmtgy54ofwdjiemn4wvzc@uxqsptkwnb6l>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
 <20261209183228.1312235-2-liam@infradead.org>
 <11f63899-4729-43ee-b0c6-d6eeb605a1fa@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <11f63899-4729-43ee-b0c6-d6eeb605a1fa@kernel.org>
X-Stat-Signature: 3fwdxdh183ptr3r4tiaxksw7iomb5rkm
X-Rspam-User:
X-Rspamd-Queue-Id: 94637A000F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796913506-871676
X-HE-Meta: U2FsdGVkX1+0Fg3hIIOhAYCw0PoYBTm/glF7OTxKhZ/Z9iSZpQxb/5Rg/KCspkdx6R5UgiXhkDxzvRQ+otlRsR5qyipTEcNSvGLugKq2RfljqzBmHoLYeejrp+zFsSSHi7pum6B/o+q9NzVU0rucdaQFVfaDQxiUShdgBe/wJvcLWbuV4iQTbOnLxXZsejjsfaEClKY4Y5Xu5rM0rHSPBS6Ygsmw4VWJwnLnfLoyXqMaUpEVvrWgb8RHCqwAB57EoCXuLK62XxPJGhyIraxNee2V2kppG/vvlRV/rs98X+AkgUtqJMxn94ktxplFY/r7Pki6MsPWI565Ca7mVaKpgr/zbV7/T/hDyms5cAvFRtfF0K657MeHMgvgorHNuYGANaiNozD8Fpgsv+UMNNBdt3zSQs7vvkFlrKQpxOTXkJZo279ICrUuo7XfiURS2Hc+l2IPvNdQjdctUqoaKwrKVr/ilDCF51mxV8xPAt7FoOoySkZ6vDa+vcl7s4viDe0M8lFFF1QlNa8pHSA8a88fd8O+yp+EjNX2wqI4pkadNFc89mvM25phF19IlaxIjZtHQU5ANo8KdU7NsjfwTi/VOdvpcxUVOKPSQ4VvEzCTG7ImC378Vm1PLrCOqO4oJ+xf8eSmAO0h/uLHaLp/XduQtV+IECcr+MmOZZfYRSNqTFdzqFjGt/RxKDz45krX3nq9Ab/1A/5ku0sW2nk3Da1eRlff4YhtqtzeudSKY6L62pzPmd3chAN1d5BGusS95yHo6PWguMN+RtcSI5IY+0DSUhxQUQkXF3CYO6NXYDdeH7Ab9Ty8aj3EqIZTftZVNT1w+sEUSStVN5w01UvLwRXjQ8NIFgh7WtVDiEdM2b1V/NezT/k9KY2+NS9ZkEABbWwVza58EVYoyQ8RyaPDknHT29p934lf8r/kbdXkuV2UbbMqJmwm3/TwAocniVv2DLdws3boy67ytr7XzQCuwIM
 zrInfwR0
 wnLwyFOcq7zLWeg4obI6GvncQ8awle/7azVhE0ZYQ+o8DV2ooKE3QDxrOtAT5zPZB8qBuP8VVklYbDcRCm4zGu4OLivgM0xoYjjllbUDUW5M7uVmjkGbwQJPWa54F373lbrMi/9BT1ZAhGm64EQKGg4hpfPOlR1NdLw703VQvlpsj6WY7XHPI4w3h89NXfi8O+/Nj7kjEutrFgCnjJb23Q7D/biLdJy9EbgMzKaUGuwdCmVqlKZWmLOGa/iKfbsdElztwuKBCSaM6sfjo77zuLA4uFYj+3PvtFgLKzUueVYAXIXZSXDtBDBIwKetGvSOgUZFlTMkKtT1Cc3MZHWArOio1af2G97HRu3kb144I06eN42VA2ECOmC2hFSgrQqk6qh2Jgu7LBOl49WtDois5Mfz6XpQxLQvPKpbGtXdCrzRxSsxZe+ICHZvy69AUq2Awwk6gHdOtQ8CY7ZHfnX9qhTs2PNOdBSjfbmFyzEXb9Gx/lEM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/10 01:02PM, David Hildenbrand (Arm) wrote:
> > index 66600e82605c2..35f2c7f2693c6 100644> --- a/mm/madvise.c
> > +++ b/mm/madvise.c
> > @@ -985,6 +985,105 @@ static long madvise_dontneed_free(struct madvise_behavior *madv_behavior)
> >  		return -EINVAL;
> >  }
> >  
> > +/*
> > + * madvise_unfree_folio() - Mark an anonymous folio dirty so reclaim keeps it.
> > + * @folio: The folio
> > + *
> > + * Note: MADV_FREE may still have the folio in a per-CPU batch, so it is
> > + * marked even if it is not lazyfree yet.
> > + */
> > +static void madvise_unfree_folio(struct folio *folio)
> > +{
> > +	if (!folio_test_anon(folio))
> > +		return;
> > +
> > +	if (!folio_test_dirty(folio))
> > +		folio_mark_dirty(folio);
> 
> Marking the PTE dirty might be cheaper. Any reason we go straight to the folio?
> 

It is, sometimes, but not with threads.  As ASCII tables are awesome, I
will now use one.

                               pte dirty   folio dirty   folio dirty
                                                          + patch 5
    64K                              922           683           490
    1M                              2902          6493          4089
    16M                            38996        102127         62346
    64K, 3 other threads           10303          1377          1003
    1M,  3 other threads           12191         11341          7440
    16M, 3 other threads           65322        139170         87777



The pte is cheaper for a large buffer in a single threaded task, but it
costs a TLB flush on the next MADV_FREE.  With other threads running
that is ~9us per call regardless of size, so 64K goes from 1.0us to
10.3us.  The use case in the volatile ranges cover letter is many small
buffers in a threaded process, so folios seemed to fit better.

I don't have a user for this myself.  Hirotaka, John, does this work for
what you need?

Faster chromium wbn.. less vma code to do it would also be nice.

Thanks,
Liam

