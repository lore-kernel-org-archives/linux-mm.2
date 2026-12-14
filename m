Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 49461606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 15:05:10 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 66E616B00EF; Mon, 14 Dec 2026 10:05:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 618CC6B05B1; Mon, 14 Dec 2026 10:05:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 52E426B05B2; Mon, 14 Dec 2026 10:05:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E1C786B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:05:08 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 887841402A8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:05:07 +0000 (UTC)
X-FDA: 85542911454.12.D42EB0A
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	by imf18.hostedemail.com (Postfix) with ESMTP id A5FE21C0019
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:05:05 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=none;
	spf=pass (imf18.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797260706;
	b=ACvt+DObSflNTqOaQ8EwUNb303sIPX08O9XoEAjgstxQCSPWPJ/tHQYffyxdXz9M6wmB08
	X6CmUeTRvpbLb2NFQi6juuhhzVxf12fV+gZeZuVjjNma2XMZ7/hMk2eZLi3WZFRqKwbVND
	FQKhKqj2yfk3dfao0FZ8k1PR/yKQ28g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797260706;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NmHDzd6+Qpj1JCN9oL8/X61wR9W69WzHBrp2p+7Od+M=;
	b=dQBDQ+X/kHUqS1aU8vuz+Jg8SUicfJwA81tREEw5iNT+gqYh0wccah8S84ySZ0f/jJJyqX
	CO1j7cgS0X4RwqzKgE9EovYnJjB+RNHHDpTcVhlcc3/xprPJMrM1tEEKop5kfjeL3LpUKW
	KX3EvTaKwLjDBl8XgP67iZ5RnImoBXE=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=none;
	spf=pass (imf18.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 18F1468C7B; Mon, 14 Dec 2026 16:05:01 +0100 (CET)
Date: Mon, 14 Dec 2026 16:05:00 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	John Hubbard <jhubbard@nvidia.com>,
	Jason Gunthorpe <jgg@nvidia.com>, Peter Xu <peterx@redhat.com>,
	Mike Rapoport <rppt@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] mm/gup: don't return -EAGAIN to a killed task
Message-ID: <20261214150500.GC2911@lst.de>
References: <20261214091555.2661-1-mason@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214091555.2661-1-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Rspamd-Queue-Id: A5FE21C0019
X-Stat-Signature: brp8dsyad5uqorr85jsu76pcx4twgqs6
X-Rspam-User:
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797260705-390089
X-HE-Meta: U2FsdGVkX18umS8YSfjfUR5UhmCDSZQ8V/wuNgVYxH9V3+IUBotFccF3na+1xa9PI1t/cP6P4TOcQ5reyUgREujyBIXqOVnRh+IvJBlren21m/VpH4TI3jTe7el490g/F7m3ENkzmGy5k/C1j/hOSwNIftSG5wZSFaCIrP/UbVCYTKtW0I47h0bJaIvBO5apogAI1mHVVEoUEDd92tq7kZX8JTzdXhqJIAIgzkoAk+4yPn6/YAA94OVafNCJ9DnMa5CMieuDKr8m8iQZomDCssY1gTLreFwvIwTcKdA20pVL/BwK9nhs8P7+0Od3AUj8PIT54qcqo1z/lp9Pu8KAFP00PPPgv/PZRwBq3ML15w1EXGW1nhKbfp9hnN3MWbw8Xz4zyGJwKrj/HARVJU/xLTWdEuVh4oqO4E3BaCH6zuDdUezPMoJEUM9SG2NDtiAvyJNAaQ8H5mjmOMBh7lZMRpR1LnGOrG3B+KWvmyhKesd8SjGQ433/LVrf5JxiWMbo0E8nMSQWq6e91ET0PeRUvIspGiwT9Xgnl1DZc4hLhJ+O7TMziClSGZw/xnRtKieivPTO0oL9h/xXTmVjYv5eKMlhOuucjpm6D0o4yReIXDZKcBVjI/S3ExPuoamjdqLqMtbameyVXiECnd9qSmWVsfMlnANkiNcOu3HyQsYN8LBA9JOBDls6JVmZeLzQIVyCWKQ/42UX/1p+3Qmg7kDlBuGKZJnrvDZ5eEAQFvaOUECbCb98qzsJzzUHM1FzrpDLh3ughAUY+Rr4K4CiYp0R2Kqr/NH2nLkSKIjOLIWRFAk0XfisnbKe+p/nGpsokALrkh7pIiaRfE1FiK3WC4E6vI4ci5b/peQVqaOj80m/mD4DvS4Qd8TFwRMkdWzu3sXbJ18THoOVCsel51JAmnJ4yqR8Xa0kesSCu+3TsPVrG7GAVsrXvW2pWIaOvmNqlCI06c1rCh0ZsCykCok/oCB
 24ciqz8e
 rNCr2PZJthqah2JEVMuxsWKlhY0xMXykV/bEPvQMtzAm19rihKXqFshxtt50kMYJOHl1dEhnC4vFh4VnsGIK6n28Qz/niZTFNsyl2+wufjAHOzkSlasp5ldctjObaVKbIZYU8KEVfqE/IOWJqm2dvVg2WY3Gr10I8Xqe40dHL/rsT1arYQ5XqRSeEl/oQ3UnaoDvzveNuntUTcBsW/GkgqFGnF5DxU2VTJZuO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks!

Acked-by: Christoph Hellwig <hch@lst.de>


