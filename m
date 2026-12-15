Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5755E606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 12:50:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Fyysh9Pg
Received: by kanga.kvack.org (Postfix)
	id 61DED6B05BC; Tue, 15 Dec 2026 07:50:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5CE406B05BD; Tue, 15 Dec 2026 07:50:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4BDED6B05BE; Tue, 15 Dec 2026 07:50:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 299B56B05BC
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:50:41 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B593C1C42F5
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:50:40 +0000 (UTC)
X-FDA: 85546201440.07.CC8861F
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf01.hostedemail.com (Postfix) with ESMTP id A400940007
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:50:38 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Fyysh9Pg;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf01.hostedemail.com: domain of linu.cherian@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=linu.cherian@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797339039;
	b=1cwFw7M4tLyhRr6odlpCAvp/D1H4Ww16TvMRV2Dex+FCNdsMlDLP1LGVpikr4pPAK2ehFK
	6pA1NYmVUAFIOGcm2R9Le9XrhPEDXI8QJ1bdM4XqRpdjKi9oT6nvlGT0nyGpBl6r/n2I/8
	NpKeHKt24UfFjKsqk0HJ2qbHEFbWTuU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797339039;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hQxuoVKoi4NgnUAycerWZOPOKVliFssCF/hGcOO4tic=;
	b=jLPpZuFE6jejsTEJc4w0i4hZgzw4p3/fSkpNhYL4eg2T40gpun+vZGOePUhL6lq3K3arbQ
	2Qv0Ro1AgeyVSrgjNXK3KEayCX9TEnuLm6LVYY6Hlxvv7l4k8Om3cVHq2nCIoP70EcYncV
	6UHafz2zEIaaFYp8vVKi96MNJdjCGH0=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Fyysh9Pg;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf01.hostedemail.com: domain of linu.cherian@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=linu.cherian@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F289F143D;
	Tue, 15 Dec 2026 04:50:34 -0800 (PST)
Received: from localhost (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E2A353F86F;
	Tue, 15 Dec 2026 04:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797339037; bh=KUjcyIxup2UuR9wjmF4cGKaMGbwxKpgeLB7z772Oo0I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Fyysh9Pgmrbx20zpfcJlNfbYXSiNeUhLs1G9wN1KqkuaN9VzZ+c8/d0eox/4WcxSU
	 iwHKui/PBqi+hIAFWymaHbda+4s8MgAmdKrXMsmXYgwyKmXPir89VHAjV1+7wrbJrf
	 gW9iuMiBtfA1qzlA2jNuFUNhk9VUdBk47bCI/vAg=
Date: Tue, 15 Dec 2026 18:20:33 +0530
From: Linu Cherian <linu.cherian@arm.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Kevin Brodsky <kevin.brodsky@arm.com>, Vlastimil Babka <vbabka@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>, 
	Cenk =?utf-8?Q?Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, linux-mm@kvack.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] mm/memory: Flush stale TLB entries before installing
 file folios
Message-ID: <gzcfimt57nzzdtqioyfdt6vf55morusb7eigbb4bdrmv7qxn7r@xntezyvvhwns>
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-3-linu.cherian@arm.com>
 <1df9aa0e-46c2-4c2e-a465-d0835d55bf0a@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1df9aa0e-46c2-4c2e-a465-d0835d55bf0a@kernel.org>
X-Stat-Signature: 5677opra8qugktghhspis5xden9m8sw1
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A400940007
X-HE-Tag: 1797339038-808617
X-HE-Meta: U2FsdGVkX18wm1L+47PrfeYOye8bi/ruJ9rmQrxlI6l8qViCAt1Pfeyy24EbNknxG1Gck1Egs6QisTBN6TCv8s+s5h84dieR5EOl0jG648F/rc68Sd8gXGtr4J/sS+fexokWoHM2c/CXojMOW+t2NbZV1wR1cwP57hSJMaDTlRN5V1w2Nerl2FuSeUSmZ/eI9IOTp4dpwqXob1SYj4AYNjbh8t2216V5pka94Q0597Buiz11wsBeE4WmelIYlMsVJo6o4s5urB4+wPdeYaaurF6SZIFkYwhnd5KlYCSVk9Me83FYKOvsZ4m/NVUnxOHCEiczYdFA+fGZYmwIkewsYPvIPn6wnhf1vj01nel/ORN2gWsSGD60x51/glFRz2ceXpEhW09jUCq33gVCy+BrePNkVZ0Fkqdv4+YWyIj8buPj/iOEfSk7NKYIr93IXS3GmQfXd5tXZGExQymTosV29sJCDHRfO/BDfUwpyyVgC0DCktNFswguJywi7HnHPzac8ZcvKNnqgS9+Hi1btNnEIsOO2Tqgq5XVt8qzUqRN7Ez/agqU5kIuUxDH2cazn2lYHZzlrEpbG13bDJwH3ySIfTo/OSCvlSTQxHvokseu7j4zFkOmwBGR6YDq5oNFoChDqO+tk/N+ZweSygV4DfM3BTMvYWlWVGMchQgLg2QNDg1QDamrqqnJUIPfIJRQuWhKzHIxQEGp5CIXKeQ6Mja6LLK/iMGFBlXzH0XgyqWEXXFaKzd3MkRQsbA7ewd10ugujWcoBDMgv3yWZ/nLH0Ug6IKg0BF0ILtCCZXSVapopmu1v8w+ey2dppIKyiGOcr+5l/6iDAA86oE7+WCJtacziAAZmRwsWIQWOolBgoi4F5GmOA+cm+0yKBGVEADhg+EkIZQJQOPFgOxqxCqoH5ubVj0EfeZfC3nYwiA8/lbDkPurNo0+8G0qLllo7pVfjzQ5zKfWea0dl5IKVlbqOgz
 j7agagEF
 CvNXyWeA8u6oqL3z/kWRwA4/3WirnAEbBXvownQyrlXz6uOCr/theCTLtpifqNK4S1axkVEqUSAE6/PHqnrE7m05bK8wL/UOqk0Npz+jrFyTzG9wjDHTh1UAzi02jXCA7rOtLBtW3eAVdfbL3CzjoxnOeLIK49lMgb706O5Rjvp2hZEgBqgpemUt+h8O59kwAj3E5m41Uk/cIAaJLZTHk4h99kSKlJvrQs3nnAW25rYqIi6dveo05x58tNg7vYbYo7w2xWPOoDx4igWqQb8tB3BH87lrDtHSyhuA/OYgJbcPm4S2H5arXYXlqfZT1dpoAWeUE3RZ96uPzImJFDbXmgldWHtjfqIy7Q9i32mz+pLorNxPL6Zir3O6my7u+wDEQDFpm1AJhHzEpb5yRcSITSTksnttRFJdwJfsJ8y0OPdDf94OpLJR+0UjcoRe7N8017Kc+eATmgSM6TyZvsukcpI/fn1Bl8elnLBctIMoW6Zo7u1NMBqA5HAJ843XvMADl2c6xz4x3VxPp1KaMrlRdVZJX8g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 01:08:48PM +0100, David Hildenbrand (Arm) wrote:
> On 12/15/26 07:56, Linu Cherian wrote:
> > A file fault racing with an invalidate would normally find the
> > folio in page cache. But then, an overlapping invalidate could
> > remove the now-unmapped folio from the page cache while the
> > first invalidation's TLB flush is still pending. A fault can then
> > install a new folio before the pending TLB flush gets completed.
> 
> Isn't this the problem I reported in my series?
> 
> https://lore.kernel.org/r/20261201-file_folio_flush-v2-0-994d587aec8e@kernel.org

Yes, it's the same issue.  I missed it. Thanks for pointing out.

> 
> "
> Remaining Problem
> -----------------
> 
> There is one remaining known problem that is not handled by this
> series:
> 
> Zapping (e.g., unmap_mapping_range()) removes the rmap of clean
> page-cache folios before performing the deferred TLB flush. If the
> mapcount drops to 0, a concurrent invalidation (e.g.,
> invalidate_inode_pages2_range()) will skip the unmapped folio and can
> remove it from the page-cache before the pending TLB flush.
> 
> A page fault (except a CoW fault, see patch #1) can then map a new folio,
> or write() can modify it, while other CPUs still read the old folio through
> stale TLB entries.
> 
> I think that this is low priority: it requires two concurrent invalidations
> of the same file range while another process has the file mapped, and CPUs
> can only read stale data until the zapper flushes the TLB; writes are never
> lost.
> 
> It could maybe be fixed in the invalidation code? unmap_mapping_*() holds
> the i_mmap_rwsem in read mode until it flushed the TLB, so
> folio_unmap_invalidate() could briefly take it in write mode iff the folio
> has unexpected references. But dropbehind (RWF_DONTCACHE) invalidates
> folios on writeback completion while holding an additional reference, where
> we must not sleep on the i_mmap_rwsem, so that would need some care.
> 
> Something for the future :)
> "
> 
> I don't want us to flush in random hot paths simply because of some corner case
> thing that never happens in practice.
> 
> There must be a better way than this.

Ack.

> 
> -- 
> Cheers,
> 
> David


