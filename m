Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BCD20606A692
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:07:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=Wr9pXVeJ
Received: by kanga.kvack.org (Postfix)
	id 96BD16B05BA; Mon, 14 Dec 2026 11:07:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F5D26B05BB; Mon, 14 Dec 2026 11:07:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7E5D36B05BC; Mon, 14 Dec 2026 11:07:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 59F1A6B05BA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:07:47 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F25D81C48C2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:07:46 +0000 (UTC)
X-FDA: 85543069332.20.3AEDBBC
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	by imf01.hostedemail.com (Postfix) with ESMTP id 9485140013
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:07:44 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=casper.20170209 header.b=Wr9pXVeJ;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf01.hostedemail.com: domain of willy@infradead.org designates 90.155.50.34 as permitted sender) smtp.mailfrom=willy@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797264465;
	b=2e8XLMWApK88u349Utu2OYibgOkuXWHan0FCGF+KE+NSegr+X1txk40VCfN0+w8YXGqJ6D
	Eji0WTriPnV9Y6yHq6nHYamoVqBCpH4IvBvVLZKd0pDt0/os9DIPy74BgFmvHXLBq63E3n
	kUX0QXvI1PdL1vov0DvB45i1Bv8sfPA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797264465;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1FPLqqqrcOddwfxfUPOHJOS1pdsEyu+iak4KaVvQLFs=;
	b=ramQTLs4dxxU8O06l3K5ljXdaUkVhe66K6fo/ZNJBmvbHgUHVu+e2vM4d6Y34kNZxLaTJw
	PiFwCx2f3OQAUBqToIQr8eVE4Cl4b9IHsfJSnpvj/vg8yKG74tuaDpOQd7ToVYM8QpDlke
	LgT9GOAFtg0wYKAWl8QFIEYeapHWkJc=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=casper.20170209 header.b=Wr9pXVeJ;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf01.hostedemail.com: domain of willy@infradead.org designates 90.155.50.34 as permitted sender) smtp.mailfrom=willy@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=1FPLqqqrcOddwfxfUPOHJOS1pdsEyu+iak4KaVvQLFs=; b=Wr9pXVeJMLIZnqMwDxUkg3sPww
	TtJZesmmaqk+QLqYYMEXL8fc9kHnievuWXkL1/KpNI0pOC6v5mLcOtTwKfc90O15YDPpHgF+Ys9Hv
	Xgeiay6mTdtYczE9KN738lGt+7MxI+ZHPb75xvXbYrsBb3LNSkH9G6nMuCpsc4KeafZNnEIWasNm3
	ZJ73O+10I4/RgQr0UiQ0dMipINDtDe9VPrmO9og9kLNCFHz38qz1LeMoQ3VFvi6NUQfaKS5ocrHgA
	lg+rrdWjm2/0hq+QHcaTcDJejfh/B/3oaahbnZ86uJBRGVLqdhxtW++mg5bTBXH9Wix7/7ZECPzBm
	BnuBGfRg==;
Received: from willy by casper.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8aU-0000000608P-31Lt;
	Mon, 14 Dec 2026 16:07:42 +0000
Date: Mon, 14 Dec 2026 16:07:42 +0000
From: Matthew Wilcox <willy@infradead.org>
To: Chris Mason <mason@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	John Hubbard <jhubbard@nvidia.com>,
	Jason Gunthorpe <jgg@nvidia.com>, Peter Xu <peterx@redhat.com>,
	Mike Rapoport <rppt@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] mm/gup: don't return -EAGAIN to a killed task
Message-ID: <ayAUTgW7CfRllsxI@casper.infradead.org>
References: <20261214091555.2661-1-mason@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214091555.2661-1-mason@kernel.org>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 65y54kizwguasbnxc3sf818uq3krmct3
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9485140013
X-HE-Tag: 1797264464-979366
X-HE-Meta: U2FsdGVkX1837IAwc/Yi/l75FkR/IIBnIgk8NvWhTnax5xL/ZXwhxQByDXg98+ACx5SPfnZwcrt5eEUexYAjZT1k/5XXcBoq0A1LmLoZXQmyVL0TEvYNlbpwR7R4eHo3QQL5QBfDu4d+2d3jk9z3L8lPfGU4pTDnea6UyRCZkvweKoqv4gSd8YiZMzWDiCk8Jwo0hQGvQ1hI5wRRLNZ1o6SwRAnkrCwAuOhJh6abMvq90tnhje3TpI0ZRo8CBfsB/gRy/kKpn559dCQjdhwvWzue9EHi6ar8Q8GbqRPxgnAYqX2A9vbJIPZifZam4GKsxUuitT19iCiM4xmHnex3rQUYsn3Ypb9RDbCYJ8cAUM97uXMKZbdwIrWD8Ewyx/SOF1DZ71iD+Tvbg9frslNpE6gFzXBfvXysV6RbESPNm5y4bWcQLtyNqK9xoogQl02ySqZbrb7ZfypankhO76I3gQI6YCTcT+T0NTPuD8KXJqX6odT4ZnpspK/+1esNakUex8/wasrCNYBGaqIZBuG2su3RVaAXtzYe8HQoxG3ptQ6B+D1yXc6XBAGqEWGw7TR/aGAyZi6b+M0zwzTzFYcJ2VsoFVqd6B4E5xya/5VcQwIbCK/r+D6TPS9ku9OXa/SKR5vau8Ij6ClJBqoZjJ8xqtT3/5eKRLJybafm4eBwxljVPdsUm1dpbe9oBKlVx9esBSJGhq0irIJSoDiUvCc8oIAMEjE6IHcJBNX+hpNOmQ+O+4GrtysmbSs3BDEAXjYod3onOJRyTiY4m+Y8o06JWn9rjlM3Ajt83LrNCJw5RVIAsdpvVFhnmBRrNhEYfPSmzUOTiiv9FqgZ7b7XF+y+6Kkl/KaeC+nsSpIul+ITEuviIf7FzaNzkLZzjilgwb7ZfO7qlx+/A/r5ilHx4LD/v6biSkVReU3wAtWn1ikeKDp83zkg1nv/OnIFG288xHTokubnNIfh0CXZ98mW+Tf
 xdIgR7zy
 jLuAoA00CO48n9dxweiNlNlzCjDfb8OmOeuj9ei3reeMMK4tLhYnGJkT93YkkmPAwpS4eNwzgAU4jq08SuHgirExAjTJlHi2ItCB0ESzEuAtVcKvcoZTBrgurDrhbyw5fS444fQaOEy/Zb4pTORowP5bzv/uIL5cyRQPdpdJZGkGq+7ftq1JYWwqCNEyeTpk/hxIBu+nSHft5YgYM67nTMQ0xaIZTMqGFr8/qEkC144SJL1LIhamzPuPPzqSjRFdQ2om15bhDUvw41no1juvNVS21xov6N4BzH9iiAvAGllsNVk1zuPXv8EtuqfhQBv/s5TO9vUGjZ1OsHiompMPPWOEzHnGQ80Vq/3l0kutW++QnrUZe/aijJEHOalDfnks1TMSuihHWmrURbpgp4c36RFIKcPuibwykdWD+hDPbwoxZXK0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 09:27:12AM -0500, Chris Mason wrote:
> @@ -1679,7 +1679,7 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
>  	 */
>  	if (!*locked) {
>  		if (mmap_read_lock_killable(mm))
> -			return -EAGAIN;
> +			return -EINTR;
>  		must_unlock = true;
>  		*locked = 1;
>  	}

This is a perfectly good fix, but it was written this way because we
return a different errno from EINTR.  It would (I think) be more
idiomatic to do:

 	if (!*locked) {
-		if (mmap_read_lock_killable(mm))
-			return -EAGAIN;
+		ret = mmap_read_lock_killable(mm);
+		if (ret)
+			return ret;
		must_unlock = true;

> @@ -2013,7 +2013,7 @@ static long __get_user_pages_locked(struct mm_struct *mm, unsigned long start,
>  	 */
>  	if (!*locked) {
>  		if (mmap_read_lock_killable(mm))
> -			return -EAGAIN;
> +			return -EINTR;
>  		must_unlock = true;

(ditto)

