Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6AB66606A329
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 15:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bggte5La
Received: by kanga.kvack.org (Postfix)
	id 686706B05C6; Fri, 11 Dec 2026 10:48:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 65E126B05C7; Fri, 11 Dec 2026 10:48:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4D8446B05C8; Fri, 11 Dec 2026 10:48:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 27D576B05C6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:48:00 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id DC808A87EF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:47:58 +0000 (UTC)
X-FDA: 85532133036.24.8200E6B
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf06.hostedemail.com (Postfix) with ESMTP id 4F103180012
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:47:56 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=Bggte5La;
	spf=pass (imf06.hostedemail.com: domain of BATV+929c23150a642d01eefd+8510+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+929c23150a642d01eefd+8510+infradead.org+hch@bombadil.srs.infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797004077;
	b=Kd+aALxxeXHvLfdxgsFx6mUo6FAXnWI9KoYb4oE2tqFZr/oyop5T1TWKKjrvKe8dxy1KbN
	r9SPmvQ0m1pUGLXls5gfnYdYKK2u33mM7k9ftiGrU9a58kJ3w3C+IMCWXgjx+nMpEecD02
	A4KUSGc7gz7P/3KJIhQ/aFeZH0GPasw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797004077;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fMmKQYweqcKtb0zSRzOW0SrdkcTdQ7QL63RVIVPkJEU=;
	b=kiMWv7Gb2f/6URVTm+6lkErwmfUWv8ytRdYxNHqAOSoTO0LVTDXk9EfYJe/58Ur+Nedq7/
	Aap/3UgPS1+7NfjTVbV2DIYPxlMEjcAOGqQsa4SLtX9benM33A7uov2+Qm0rg4FigUW4//
	u8bXy1ODCCtbzrRFU8rppxlaawvHZSI=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=Bggte5La;
	spf=pass (imf06.hostedemail.com: domain of BATV+929c23150a642d01eefd+8510+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+929c23150a642d01eefd+8510+infradead.org+hch@bombadil.srs.infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=fMmKQYweqcKtb0zSRzOW0SrdkcTdQ7QL63RVIVPkJEU=; b=Bggte5La5MzTvP/Gl5+1zDNjsN
	N02n8Y37WnD4plB0agt2SP8a7qySxaBhz++H/9uxZy/gE3UqSXSkmkGdd5dTnRJlcE8ArxBXBCLC6
	6inwXqWyV8NEuNKgROEaBLO9eAV8676tU0jcuAOp+xu66ox3SyAQ3Xydy9dqWxojxeRsGNtC3OJ0D
	DYgA4JQODJs9dgLrxM9+fF5tSfP+WvqzE3vqCGZra0f8OQodLkPPObqh1CV7VIdfs4Ct2usmkW4Df
	fDs4D0sAiVbdYOhXpORgT6bqZRFkAnTLEsGXjHkKwhKZQpYMOQPgchKD1NVykf+g2KnU9v48aAeR4
	GGEYmHsQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2qa-00000001Dc7-2WGF;
	Fri, 11 Dec 2026 15:47:48 +0000
Date: Fri, 11 Dec 2026 07:47:48 -0800
From: Christoph Hellwig <hch@infradead.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	David Howells <dhowells@redhat.com>,
	Paulo Alcantara <pc@manguebit.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>,
	Lorenzo Stoakes <ljs@kernel.org>, Dev Jain <dev.jain@arm.com>,
	exfat@lists.linux.dev, netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
	stable@vger.kernel.org, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH RFC] mm/truncate: handle large folios in
 pagecache_isize_extended()
Message-ID: <axwbJJ_LoWXBUe5O@infradead.org>
References: <20261208-isize_extended-v1-1-53c546980e16@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-isize_extended-v1-1-53c546980e16@kernel.org>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html
X-Stat-Signature: jj5qn4s7jh3mzo689fb4m8u7977ruqhz
X-Rspam-User:
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4F103180012
X-Rspamd-Server: rspam01
X-HE-Tag: 1797004076-809009
X-HE-Meta: U2FsdGVkX19p05DAqd/fIvIoYNhthC3qBtBz6F1k5C82E5Z0ctJeJwzolGVb+ECd/U3zwanfYydJBeWoPonl7Q1VCdb9DaP4BoKOJdysWAGB7Y9ZFLhE9DfeDa2S8Pzqmx8vmYYPY2+vApnfd1FVBABd3y8DPooVcrZcRcrcbr43nZ0m2nnEYajHM5P2xn+bibvPLSHV0cEpCXG226kiBFbAaTlpBaS0Nhv7t62VONnUeiKZtIW138bbT0pPs0wMYvTrtSxB6Y1r5G9G7/UPTI+m5y78eTAVdeOEkB9VJWT2+X0+yPHhgzw3WK8lEUiSvUFOEfmH2V3z5xfg5g539o6Qf8c1YmDdBsPyh1g5M8eZmyRYl/GDJIQ6k6CF3d/FipBfDkeb3/0GlwLzN+IbNQ0U0N/t2dPQZIJXTf6EtcB/R1307NIBscpr/dOMVF+pH3ELPp7/n+IZNdmdGft4oIitLVOgCu+kcmmCQfeJAuLxD5/sZnA9w7/tCPdFFANZXkbH3kh+Z3EnSfDJyjl4amWaIFiXwUHoex75ap7XPTF5HJ0sF5wO9fSc2m04KjqZzHrX7BU7j29p8ytPIG5nU8+T8zCKdtezWEJAyXzegCD9yzPS/1z1XZHBVij8fbf5OWdNOe6iwbUNFYMoPM+7Kx8U5cxWeITDhNGrPknxbx6Y8BmP6FANxTDTKBfvMVFzPckPmLTHfUohYZzzEPv6AeXR2D/xCqti5QywMxiazNSKvZ5Z5jQqXv0I9B7bAdYcA38dNSxOeVP7HW6JxI+FBAzt+vuj+Vat0zbOUKPC9XSfpJkjcc7l6Gs5As8cOalsxLraTrVqg8+cKIWnxedZn6QVbN6BcC2aRNBy8uTz87zljn8XxCRa9AKV93TfKgRsUA9V/WcK3mGrfL4tDieG3ObcYa95rjoaarKBPS67WRpO5SBXftQ8KqpDvjE8UWGY4d+bk57Hbv+v9twkqgL
 /nhurM4p
 4kVPy63KhGTTkPeMySCvjOvlShyf47lqUIZ2m7tzWOcRccC1eavWQJwIoJOW6iZkrLEOa2dCJoZed9iRNpZo5rFBexiDAQn5WsAZsI9MGvcwmN6vVBMUrWig+UP6QQSrBzrhN83+hePkUAklXXB8VReMPOlQJP+ruW69wafy83p4r1DqhUPnHLgb6KDcT0zxuHnGGjANVOFWxifkvz4DsDYNx2cdLBhPY2bdhEqBWe7aDTidfrkHt+BG6hu0x2Kic04CV0AAL4sI2K6B9qYjWfpfKQmVpnLWHu41SoeOhgUJM/xiZ5p+TOQSwrqk9gvspQmO0caAQqy2yARwMuyTItS11tOHK0plv02+lZec3AHqdCROnchbIxaHwHMnnROvkUhcH3HR7DfBp/0YZIyjk+Z8hjiXhuutK2lCUdvgnr2UsGfF/QbKebHzuGslGo0U9ySjG7Xq54y6De46TU3/7eZzGYCM2ZIZUfnoXdgmF7dsv2C4m1p2fMLxnYAl33sQ3SYrZc3hUTXWcOXMI1RLspUQDStsvi7xJzjfdwaPR4zgGrUX1uxtuKb4hUvLqhethiheZc5B2dw4M4oGcPWYrJZH4QveFNPx5WJJKM+abkpOuvsx4A/hT0S4DARuTvY7zk+gsIXm7P97MShqVA/ZCld6X4OJr3lMXZ0G/Ot9X0kaw8OzidsDdJaQ10mPLHee+hFfWMC0+3E+knmbHj4bbc6xZbDOzIH0UaP3fnnc+Ny4YJIBub1RAsgOsFK8bEIwZFlgJ2w1plK8WjfZ3PaJZLQSBewYRG0qnIMZO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 10:13:18AM +0100, David Hildenbrand (Arm) wrote:
> 
> However, pagecache_isize_extended() was never updated to handle large
> folios: it only looks at a single page straddling the old i_size, and does
> nothing if the block size is at least PAGE_SIZE. With large folios, a
> single folio can span multiple blocks beyond the old i_size, and we miss
> these cases.

Urgg.

> Reproduced (1) with ext4 by racing the first write fault in such a folio
> with a write() beyond the folio that extends the file: after fsync(), the
> blocks beyond the old i_size remain holes, although the mapping was used
> to write to them.
> 
> Reproduced (2) with XFS with 4 KiB blocks: write 64 KiB to a file to
> get a 64 KiB folio, truncate the file to 8 KiB while holding a folio
> reference so the folio is not split, write to the first page through a
> shared mapping, extend the file to 64 KiB, read from the sixth page, and
> mprotect() the mapping read-only and back to writable. Writing to the
> sixth page then does not trigger a fault, and the data is lost after
> writeback. With CONFIG_MEM_SOFT_DIRTY the soft-dirty bits must be cleared
> (e.g., through /proc/self/clear_refs) before mprotect(), as PTEs with
> different soft-dirty bits are not batched.

Can you wire up your reproducers in xfstests, please?  This is really
core fs functionality that needs proper coverage.

> There were recently some discussions about page_mkwrite(), and I don't
> know what the long-term plan for dirty folios vs. page_mkwrite() are.
> 
> So if this goes into the wring direction, it would likely be best if

s/wring/wrong?


