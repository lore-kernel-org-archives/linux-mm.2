Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CFDDD606A69E
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=AZ3xH13n
Received: by kanga.kvack.org (Postfix)
	id CBE516B05B4; Mon,  7 Dec 2026 15:49:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C96416B05B5; Mon,  7 Dec 2026 15:49:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BABC36B05B8; Mon,  7 Dec 2026 15:49:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9B1756B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:49:08 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2DD3C1409EE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:49:08 +0000 (UTC)
X-FDA: 85518376776.02.47FA65F
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	by imf28.hostedemail.com (Postfix) with ESMTP id 093B4C000D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:49:05 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=casper.20170209 header.b=AZ3xH13n;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf28.hostedemail.com: domain of willy@infradead.org designates 90.155.50.34 as permitted sender) smtp.mailfrom=willy@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796676546;
	b=an0hi15sJcbaWlp9rDhqGyldH7DhstoqeW6GbwtxNVU4zlm60X9FQ8jNltu/Pg99/5w/3z
	2Sm2NUsEB5ysW4lM+eYZiYI0yPUnfH+zl4wbbKJCyS/p9/FQLbW80bCfWcCZS2dzaJe5xN
	SUaeD8nQzymZPlt647zjxvhLy5evNoQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796676546;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LjotMhKuo7PUv9M9wfSe5/Sj0Z91Pu73Ub8NBhiesc4=;
	b=Ew7z3C1htE0zkUKc+MM8Qsuy+GCdRfqwPXGC7cWOks+A3131+EKLiI3N3jmEoiE1k4fM7d
	mqqXdMl+XO0EMHvF3gAH8L3DMF+GBAsew/Xt8BTFKxnZtPaUKMDSai07EbA+tdZbh55Xd5
	AzMPWV6lSNOzzHgfew22SBo7iz1jtuM=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=casper.20170209 header.b=AZ3xH13n;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf28.hostedemail.com: domain of willy@infradead.org designates 90.155.50.34 as permitted sender) smtp.mailfrom=willy@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=LjotMhKuo7PUv9M9wfSe5/Sj0Z91Pu73Ub8NBhiesc4=; b=AZ3xH13nNjiiI6kpjjdCsY6xMQ
	kzFkG6uPxkg58R8XOss4odrerMSh63E1ETlnoWllPV4C5Wn1j0pRM/Te5hRaAUX8ZgwKSy4RTnZgP
	AB4nvm8NFnEusvTPHc9lyIcwIFWz3Ynqkgasj9gT/Y+wTOuwivpvR3qEc7bTCkwj4OiJZ7bfaxZC+
	JfRt2hDUdEpmUqIL/GV4mwEKOSoPr66Ieeoo87bKXNXd3WcZQbe9a7o+QSIFt1iFY8CE9p0sVYMS6
	pPDHWE2lcmxsAmtt0W7hf8dhlRLQ8BN8lv58LQP6hrnXGQzKNa9vpjZau2XsnPp4RgXPikBcyHfoG
	iAUyuA5Q==;
Received: from willy by casper.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafdw-0000000BglR-2ZE6;
	Mon, 07 Dec 2026 20:49:04 +0000
Date: Mon, 7 Dec 2026 20:49:04 +0000
From: Matthew Wilcox <willy@infradead.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Shivank Garg <shivankg@amd.com>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] mm: remove unused vmstat and folio refcount
 helpers
Message-ID: <axcbwFeftioEdeWj@casper.infradead.org>
References: <20261111-unused-sym-core-v2-0-3edc7fb8581f@amd.com>
 <179456369702.3609.11370807693107108517.b4-ty@b4>
 <axcF6uT1__eUMPHp@casper.infradead.org>
 <269b34ad-bbea-4eaa-9988-5bc07dc6e0a4@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <269b34ad-bbea-4eaa-9988-5bc07dc6e0a4@kernel.org>
X-Rspamd-Queue-Id: 093B4C000D
X-Stat-Signature: ihtjg55e9tstswhwgyeqij6eudsoshay
X-Rspam-User:
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796676545-753398
X-HE-Meta: U2FsdGVkX1+L3uxYqZneBBPt2NH3jF6E/b9BNd9JbXoAwf1KsqnqzV2xWHZ/fhrl/mXgKFMx1dAyDCE+SRxyaM1RFPQnvmPSqfr8+Hd8cNDMsuQ4LmaQjuq5K9flof5OxKHDD4O8ykah6bVuL9ClhqEv+qclO/hhDbQr8s9/7sTqSnY+epJ9NJN0KyWRl1xLYddYqfEsn3SjEZUwNEHPz2bkA8e6noMlil7fiFN1LEkLzjwR6MbBzV135xLOYC7EaUcpHAr9wopKghE44aMeWZfhay6Kbdl4Nuss46pj+NKx72UinVh8JA+L6F3v4vm5XQnMWHgXuc9AI0N6F3sd0UFQKNrkdSArR6zhkideRzjMe41Gy0XW5w8izJKTucWp2zhz7/Cm13Im0f9RIRioB+MVtVjVoOtuXmrkakyJgqSp8SQ3nggLjhSAu5KqcKxiTHJBZe6W87Lv6cnJaTt8/adcf4LwXwgP1v5SNT1qXWT+aGJwcEUsr6FlbDJHos8okhHeKaxC+2c5cMvtVTQQOMhKgkH/m/+VMPa2ceXeYgpPgBczEu5xoDFX4DSaANYxkOixL881SlylKQOsS0iUpoQPMKT0Pm6vYqUWkmUPux1tyjYB+ebbRcG3kU7jFJIEYEE4mvB962E7xDXs3Zg4/WSmH9HCDzKiEiX0/4jlhpW4wEQgbLF8//tXCu2QiX6pXJI6rQym60WXe7BTgRySIho7zNKD9AyTW4JDU3vguQ6kTr4uFQGVLSTsSRPGSB3ApME04eD7UI770diKM8ETVPGQDk/n2WVHgAMZKqgnea9JLgPYLgqmewj2Tg9RqIuwPdq6qx/K5/21zU251CcOEKUT+E1JrCYlJSRasGtIcUKzcrtMHQ3iGNd5CSAR/Ie0wOQX9WVqWbjuzi4hB8MjG2wi6NTG3Q+MjTKF7PYK9cufAMgdWYk+NeN4hXCsbz984NqxVsnB+mPU9ApsMCx
 g3KujmwD
 jKu61KHEgDjygTyboO8vLkUr55KUaRv7685z35LbhZPKYtJkl9QTlW07VVd5XJaLe6ThAzYJPvpds9Bozq2hPSfjpA02qzoshpYHzmoDLAowEkDoLFaMVkJZX3MS0VmhpeTvvaQl+ifgoWVuUVT/YWrHBn+8EiFNfE086JhQiN/Tg+SfviybEL1IDUIn40B152C/Z6mtn1JeL+tIMQ7Q0EMniqtz5udX7sSCAETpsoJz7JBxH80g07S/PRBnzHFTvJ6k65pUOeWDi01ZKox6Z0woL2bipmVa8CR2sq9pDN3rxzfglLSVr6oRu9y3vBz0R5PcxsZGiYLJgZ21uGRp+HOguNNUR7EXWncav4TFDIWCVsVW5JVgOlr24O5W0lLojqFnq/4uL31ktWlQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 08:38:08PM +0100, David Hildenbrand (Arm) wrote:
> > For example, folio_ref_dec_and_test() being unused is an indicator that
> > the callers should be converted from page_ref_dec_and_test() to
> > folio_ref_dec_and_test().
> 
> At least the virtio-mem user should be converted to frozen offline pages, not
> folios. So folios are entirely wrong in that context.

Yes, you're right, we shuld be deleting both page_ref_dec_and_test() and
folio_ref_dec_and_test().

> put_page_testzero() is more interesting. I think at least the page_alloc +
> page-frag things are also not folios?

I haven't been too exercised about removing put_page_testzero() yet.
page-frag will have its own memdesc that includes a refcount because it
really needs a refcount.  The page allocator will naturally be converted
to not use the refcount.  Same for CMA.

> folio_put_testzero()->put_page_testzero() is clear.

Yup.

