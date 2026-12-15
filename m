Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2198606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXOmWeDX
Received: by kanga.kvack.org (Postfix)
	id C47B66B05B6; Tue, 15 Dec 2026 09:24:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BF9246B05BA; Tue, 15 Dec 2026 09:24:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B0EF76B05BF; Tue, 15 Dec 2026 09:24:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8DFFD6B05B6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:24:00 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B07684073A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:23:59 +0000 (UTC)
X-FDA: 85546436598.30.C769390
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id EB1A51A000C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:23:57 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NXOmWeDX;
	spf=pass (imf19.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797344638;
	b=z7KyCUygQFj05p08hZB+MC8fqEQqZhZgBjnSfCrBSQwJ+uyLATXylWDEegfs8/LP0yZXuz
	+xhj+1a9fTyk5tOu4oZE6ksZz/CQmEbh8YARMqD0obDghGi8B1pMrUX5poKZ/HzA5C0U8S
	7d8Fpw6eB7BQzNY6waRD3Vyl9DpFUwE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797344638;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=Patjl2LJ5qibv2ZILRafv7PDllBadQ1MNI3Aw9DgOoE=;
	b=UGsGxxFtBlFnoJA3EqBoVyt6Rm2LsdS8G3iQi9EkT5hyx7D5HvV6iW/0wHk9pXrGBYf3dv
	W5KZfXvrf3U4JilfafcAaNXaL6cFt0IpL4IA0q+u6fyX3+48/NCBvFuRco7c3fJbAm3h9s
	9JikCzGEoA4VthDJf03ssjEI36B7/qw=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NXOmWeDX;
	spf=pass (imf19.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D84B560115;
	Tue, 15 Dec 2026 14:23:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 070851F00936;
	Tue, 15 Dec 2026 14:23:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344636;
	bh=Patjl2LJ5qibv2ZILRafv7PDllBadQ1MNI3Aw9DgOoE=;
	h=From:Subject:Date:To:Cc;
	b=NXOmWeDXa3O1zEth2tAACiYXUbTjhig9Ntpwyg+WrNaCjdVpuVgWDQ+E/C4c6lUDB
	 p8FryMrXf6F2x6Z8pEafc5tk49oPEJLRko+cgRsBf85B5I0qoq4018EbLu5cLtM6HT
	 ktn55is1XEzyHma4IJLcV4CNnMjjGm6mI9wuquba8f3R1YpJ11jr3Kaf8QTvkUg4MP
	 nY5xeebF9PDc2o8mtXVUH4CM/WtXoxyB6CiVw5Vvo++qeQx0s6jOySf1+jj38VuPax
	 +MZZ3swjef8ytQha6GV3NVksZv8BnUFyEeNg1TS9QrYAQG6PkZd/PS53GUumXsYdag
	 C7oiG51/1gHaQ==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: [PATCH 0/4] mm: various sashiko bug report fixes
Date: Tue, 15 Dec 2026 14:22:46 +0000
Message-Id: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AE43WXEW6UDvRoaCSwSKId
 xd8B3gnTLKKIdKJLH81XRdEcgVhnPtlEtYvIsG/fO28C2y9zfpbedgnTnrsm3GZmrqVNoR3NaI
 gbFmSHk/afa7rBt1RSNJkAAAA
X-Change-ID: 20261215-sashiko-bug-fixups-3f769e95584c
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, James Houghton <jthoughton@google.com>, 
 Peter Xu <peterx@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Muhammad Usama Anjum <usama.anjum@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Andrei Vagin <avagin@gmail.com>, Stephen Rothwell <sfr@canb.auug.org.au>, 
 Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Ying Huang <huang.ying.caritas@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1164; i=ljs@kernel.org;
 h=from:subject:message-id; bh=sgOP9tQKJwinpM9daymSgJjNy5Oc5dYhhzqDHq73mJk=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLIVfUsKgoPZRJ88zBb7eWDzaa6P5Wu+ccYdVd7utbenb
 w3D15oJHaUsDGJcDLJiiizPv4jvDxIJm9d5wd8NZg4rE8gQBi5OAZhItyfDbzaHy9mWx1zUGP7c
 nCTP/7NZ59qc3kP/w2Nmea56tPDFlHuMDNtvf/s45dcVD3+ZadIWrw3mbVfolOv/07G98MXkqjU
 RsRwA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: EB1A51A000C
X-Stat-Signature: 448d53oyo9ka1zhowpe1xgph6whccbtu
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797344637-226752
X-HE-Meta: U2FsdGVkX1+3iDpF5yhvNOmaTkinXHJ965vFzTdkjruqAg+pttXNEvIx2+mXGwVoXUctPMCPp2YpG9R4I53uYEOKGkZwT9CPFGEz2AaDsmWJhTl5MNuiCzlYK6Kc+izBA8DCB8C/mIFpmZ7WBNVx40QmqQssKbU5bmZqtnNP+2B2gUBF53jXEcfwc16JOECpwHjrlXSGM2HilqDjdcauejyoXDfc/b4AyshTl5VofXGe9d1I2NtoTok1JNCvJiWyY1BOQuWMthOUrjSlYSVgvBrNvXYUIjXUynMkOzPwpioZ7BxyYGC6nmjeCt5+KdFKJ9v0tEsP4IW/eA86GZim1Ool17H9IkQbneZRHZJ6nD3AiFC+EStTJ3Ce86TYV/HCg9e3HyZ4SwBDgmqunzpVExGldGbap+8PD1cLba3uoHnv7yw4cCxPYWrwg1cqjC0CfOuZXFunO7viVG0Z/6H714LSKD7zMGpYd2rN6CI9AvkeRDJ5t+kIkwSo0/NrDQHwxBBMvKZ1kkT34EQ8IlbdGtIDS7ZRh26xnj3BlQq7zWewWklEnM4vBV0hfv7JVYHXoUrcO2yRqOo92Mmunijo6LySAOFBEE3ZUDIb7VKHcMa0HgFEfsmgw0raSjRGQDeL2fuXx0AXdKt/PJUTrXiO0EVT51rN0DkbHZyVLSF10eFgfMpOJ8W0uOkyx5hrSLwkgtSHrqz/PpoUsSBDEjaqhYE5emDVABaJF3Pk1tjb2o8sZ0RTB1Up4JBCbvAdfiXRodUiv12MobGk2cufwZXzm0Kly25KAu4CWk3o0xGTxlgEfkobTmiqx7O/SwPpEonI4v7QlD7HV4u/Ys+ftgiAMWOS6wOK5IIZte0Yiquhtkb8eqY25+SjP1mEew6aVjtXY6Kt5S3/VMEMSw6nRIUVAC5EU2HG+aBFh/jxQPLqucaYHevd2+wH2kGUezSpM2kWdCerm5w6bdEOEb/NRUR
 AQ+/XqHF
 eK5Xby1DGINrhCurxAp3rXjq5bRj7ujvPyLzoSVJEO58ZrfiLCzDjrMB/z7srP57QDOfufgKBiqeo9SQhkphbe0qGKr2SzZGZhfMdb65Noyh6lrFUte2tv55fWOZ2XFYdOjrYtGeijAF8bMkA8jEd6E/gt6atkSpWwfgcSSOeamcBYYYHZRrlAGob/YX9xYa4xi4yRZKuxb3Rr19YTS9cylt2IxHENY3oSeK5PEqsnhR9Di3OGjjWi9dEe4jijp0SgpILct685h4swmMKXUllJ7TzzfBGTuRbslSXo8/BfkhweIdkYbagU3iTvCWVlGpsVW/OfdlQrTamzBKPMtSxkvTrZ+aQQbC8QU+2Nk5ZgQUe2LoTH4CIT3g/tYBNquxBmHI+siQIEmel91GhgyC1I3HzK1lgcnLFvWadLAWvR+hDDsSIhSvghvu8dCUh0znXA7O+i8+AOscPyRqVzI7o0oMbAq3Vs1Lf2FdXQ/rGdqXCBAaihfu9/P/jgYaTbgT70p0Bfrzt3jqxPdu5U8qouN5C9GtTf2i0qTz8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A miscellaneous set of sashiko bug report fixes, various edge case stuff,
probably the most interesting one is that I seem to have accidentally
broken nommu with the mmap_prepare work and seemingly nobody noticed
again :)

But that is fixed here.

That one is probably the only one worth sending out sooner rather than
later.

But since the merge window is literally around the corner, maybe
easier to just take all together then?

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
Lorenzo Stoakes (ARM) (4):
      mm: support PFN remap mmap actions on nommu
      mm/mprotect: do not add error to page count on page table alloc failure
      fs/proc/task_mmu: stop PAGEMAP_SCAN walk on partial hugetlb page
      fs/proc/task_mmu: do not read young/dirty bits of non-present PMDs

 fs/proc/task_mmu.c | 12 +++++++-----
 mm/mprotect.c      | 25 +++++++++++++++++++------
 mm/util.c          | 13 +++++++++++--
 3 files changed, 37 insertions(+), 13 deletions(-)
---
base-commit: c5432ea017cfbbed6509b8a666d6c91c0edd0477
change-id: 20261215-sashiko-bug-fixups-3f769e95584c

Cheers,
-- 
Lorenzo Stoakes (ARM) <ljs@kernel.org>


