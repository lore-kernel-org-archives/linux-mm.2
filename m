Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4C07B606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 08:02:05 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 043CF6B06E5; Fri, 18 Dec 2026 03:02:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F36176B06E6; Fri, 18 Dec 2026 03:02:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4BC46B06E8; Fri, 18 Dec 2026 03:02:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BA7D86B06E5
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 03:02:03 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 22569140696
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:02:03 +0000 (UTC)
X-FDA: 85556360526.30.D751C1F
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	by imf15.hostedemail.com (Postfix) with ESMTP id 50E39A0013
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:02:01 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lst.de;
	spf=pass (imf15.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797580921;
	b=NCjTxrZtvXIoIT4+g0HpWXlMczvT63sNkrv94Oc4wbUdYbekdO5IlIFEGfs7n9ghaDKrHD
	fuy2gz9g8Sb3d+N10EWI+80a28PHvJzCcBmoD9n/xyrfPZXzkp7BvCX6LA5HZ5fwIYKkpx
	871VMAoh62InlHv5qkAOYKl8RRBf0mU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797580921;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=O/G6bI0vTc02G7o0axFtWR+edCZuknozZnUtaCgsmIV8F95jmt7XNoy7BU30hGDZw5zsUO
	81QV5ij8UFlPB3y1g/9LDY3DN0FQxrdmkzwcB0w2FoaK2I2aSm8ahOjVO89EUgG3XdTrdo
	+rrWeWYtaDsXijg7/6rkgTHtWqsaFhM=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lst.de;
	spf=pass (imf15.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 0B3FD68D1C; Fri, 18 Dec 2026 09:01:55 +0100 (CET)
Date: Fri, 18 Dec 2026 09:01:54 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: David Hildenbrand <david@kernel.org>,
	John Hubbard <jhubbard@nvidia.com>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Matthew Wilcox <willy@infradead.org>,
	Jason Gunthorpe <jgg@nvidia.com>, Peter Xu <peterx@redhat.com>,
	Mike Rapoport <rppt@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH v2] mm/gup: don't return -EAGAIN to a killed task
Message-ID: <20261218080154.GA12238@lst.de>
References: <20261216185153.1391-1-mason@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216185153.1391-1-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 50E39A0013
X-Stat-Signature: wdcbj7t3xs65st93m9shhdsic15m3ba7
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797580921-804734
X-HE-Meta: U2FsdGVkX1/HdKEEgoxKE/UUrZ9MvNFT9M3m44im/i6GDpKa2+I5MPQKDD/q5BnZGEawAgF2uDray6/j4Q5YAI8cGAPRw8m/wmhXIqIyid50mdIZTGuds+5zcvQPhBJPlul2oszFwJn67kJ3HXdMqNGBDsUUBo6k33tc6RwV4sZNKTW5RK75ctPaKz/nFJ78aY7AVTNEu8BynUyX2wKmxpY/fx8ihApI87lF72/ULmb3zwvotnWca4EjtOe+KAdoF5Dh9cuwkq9xvNxjm1mwVyhFpq6m2mldps63F38Mv1BTVRY6fqORAcIB3dzGeziBNwY+Cw/5ELvJOrfr0dALGpoY8U7cT+ZXjGcd4zfKae0I3baOOwqRe8mKax3881iTkFR+/Ex4a4fQEk03bE1/bI8TNyztzLS1kb69qIN2ql9kkjM6oqUBfSTINBH1ggOAdKPatHAl9VFbl6NnHcR/spxfGNsm55xNH3+Iy7z2VVFqeOQ/8c1GPczDE8vb6KGI/maAGFsdGYxpBr8HphorXr13kKn0aVOIiCzhJBbF8sYy8kU/DKV0RzEAT+m4ZPRDhlsG+t8R/DiB6Jrq1/vRCtcvxzqbi6oxWqNau0YcgpEXBSw539TtHFv4MMfLYAR/G6sQoda554P0We+SWTt1pu1M/WH+UaAXLmIqC91Rgfefh/uaW6cXRbaL1DkctSd+uo6bQX6OooA7XpmgvJPwgnjKqcbvU0f+Dy2ynT9K266eg0fKSyEFLprNHAOAK1UsGHs/PJ+16OMBY6VhiDzbs0qr2iLNXoDsS/yCOCKU4FsEuzy+zZ5cQg1D+Tkj5LVKbpEa0PFBPCJPcH1evfAhUHX4xWoSiXDgAvCae+JP0DgUuurGc6T5s1RjPXg1r1cN/ccvHTKNNBTsc24Xxl9/NmTFovG260CTwYkswsP3zgZjt1905rmneQil292lQqFFx1ff4lGnaZ+03hD4xpO
 OQlBhunj
 n5GvpNirRsWf/D3vxuLDPOF1/mOMU+NXCba816GD83TD/u6SQrr7pB7AHzsWrH4SIcV3XVus0kdtz04buVVgTT5QOno4QdwAEQSa3GJ1/7TnqOJ/1QyNADMkCxqbdbqDF08tnZ4X5P0wuOCdEdOtgZ5rrB78LD6oCq2y060LndRy83XIHPEhC2fdDKdZDf218v6zx6AgtSzg4mCdl+Vkg6RH8SOt/0vSiTbp5JXyivWDXIOhjBE6ITMVSFp1/o9K1sg3spHNnoaqmSb4WD5NlSHbKtEQatg5Q/oLenkhOVo6PT4QkGM6PM6pUQfU9hHABI/Epj+eFyZYItNS3y/h9EHrZHwSLI0vlMlKg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>


