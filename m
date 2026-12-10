Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F25A6606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 09:08:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=R6LBH/sD
Received: by kanga.kvack.org (Postfix)
	id B1D726B0753; Thu, 10 Dec 2026 04:08:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF5936B0755; Thu, 10 Dec 2026 04:08:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A0BB66B0756; Thu, 10 Dec 2026 04:08:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 656A46B0753
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:08:47 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DC980C06AF
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:08:46 +0000 (UTC)
X-FDA: 85527498252.08.17F1EB7
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf25.hostedemail.com (Postfix) with ESMTP id A332BA000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:08:44 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="R6LBH/sD";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf25.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796893725;
	b=yeIaHHuWGRU5prl80oaHKdGbeUYefyOUQ45cYoJdESmb7uMHKjpLyIRlsgY3hNKcG8dvoc
	1W3PBr2YxFEcO4iNVSH8Nn0P8vA7yjr84PRoOhEYitZhBoctAES91WR9wo6gija/1VpYeD
	8QpQChNk7T9cFDS2j8MOq8inJtIMhbY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796893725;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=Xl91sN26+FFIH6I36+eUWCZdyVp0th5Arv1h+DOtCpw=;
	b=vcwscsU4RQumylh3HuKRveTSDWTCcGwd2ebHoahHnRBbJtkrsTkSJJgUT7/Z7x0s5OcCwp
	YKwEsbwndBlHwxZ7qcCWrjvJOskl8BF6TYC4OYrRW6u1I+6W0CWGi3GQpyNzGeW2MlrDFi
	R7Ga+xyt8gPUA33UkIhdJJKk9ATrtPE=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="R6LBH/sD";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf25.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 91DF6143D;
	Thu, 10 Dec 2026 01:08:40 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C1E8F3F86F;
	Thu, 10 Dec 2026 01:08:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796893723; bh=knBZYPYeSc0F4mBqLNpj/T2cfxMBvOL+yHTm4KTlg6A=;
	h=From:Subject:Date:To:Cc:From;
	b=R6LBH/sDEXk7lYNXDGWDnE/LCQge4cBba2WBFf2x6iFC5R9qmrGQxiFPmjN6ekZbH
	 xomNktJOXm7yurYYsYtBB8IkIdebVaeqVA21x8jydjBfhtrRItlMLmnA+6D3QZWfeu
	 J0WvwYOgfco+k7XCJNDawjDSvRZfWhETOAOu51wc=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Subject: [PATCH v2 0/4] mm: gup: handle fault retries in __mm_populate()
Date: Thu, 10 Dec 2026 09:08:25 +0000
Message-Id: <20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAApsGmsC/4WNyw6CMBQFf4V0bU1bpIAr/8MQUvqQm9hHWiQaw
 r9biHGpyznJzFlQ0hF0QudiQVHPkMC7DOxQIDkKd9MYVGbECOOUEYrBGXAw6d7aPvjwuItJY65
 41ZYt4W2lUFZD1Aaee/baZR4hTT6+9peZbuuf4EwxwQ2R5GTqeiCNuYhoj9Lbrf5Ryx+qEpWhg
 5RDKdhX7dZ1fQNF/Vx48QAAAA==
To: Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, Jan Kara <jack@suse.cz>, 
 Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Harrison Crosse <harrison@crosse.dev>, stable@vger.kernel.org, 
 Yeoreum Yun <yeoreum.yun@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2550; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=knBZYPYeSc0F4mBqLNpj/T2cfxMBvOL+yHTm4KTlg6A=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrGmwWHOwR3sQ915GdyVXBYW4Xn/gHOQ+rJYmc0
 2FD8yEsxRiJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaxpsFgAKCRBt1cPRWsUx
 MwAwDACpwlMba7rLDuD2mFTe9bchCmSEIUifd2S8aTz+E0FPuAJ1XywVDznto+0rVzN4sSCVtgn
 CTzoG6V5GpuFaSHiWA/9ogQUbPLXWZQBu8b2J0SnRWgt3veGWIEexkmMZqPlgeE7vSuL2bt1H1Z
 Ww/3pMJSjp9WHDpInJF/URc5S8XF4qVSZq8ZJQhu08SLwl6JxccqF5bEjQ2T1mqLufS945aXm7p
 7NF53N6Mi30KM4I/XSHrJd8fCPVIH2yB1VY5ROKZSEZx/nL2p8dtq2inBgkMSJyFbcpI7ULNUr1
 aVdIJLqG15wtg9K7pbhyie1gq+arNDl5n4ZjqsI1R8Vu7bYjc4Qo6Q3sl6Ra7hWV8o+RL7WE8Z1
 JUvPcQlQFBGCu/Ze/0u7Dh+ZzbsPq28/CJqf7yMT9WFPqTGW+uOn6KXp82elVXm0uhf5AR6WlQ1
 eHw/Jb/1T1Chu2BU3B9FUVqkF2H2ALrDKzSuiTFGBWSAhRsgAx3n1oBeyK5biPk+QkB1Q=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: A332BA000F
X-Stat-Signature: pynekny9guc8rp36ez857san4bq5ux5t
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796893724-467903
X-HE-Meta: U2FsdGVkX1+EuWYfeAWkJAbm8ArWC52Lb/ViRpkjnB4kWnLBr1jRp2MGxZLVi550Hs5O8mLQhJqVxgTLe14TdZy0II8GYHCMfTZmgwj/yw6rQASfqbOgzuQdvjMhhIKxiBMZWsyrwwrc49D23V+/PzZUwkZfLqXVFkpQIlmCwrWYRkRllRJisa/SZ1p6uFm7yoYn3TPHednF1c2eF451rVImDJH94l7R3u0Dh1qRY/2LK6ASBbrPjYnaZwBzn1rgjV0W6CCv1QtbVY3SPRcL/Zk6s49MuSr1QsZOtffnXvFo2AzAd6iPn/Lm3q8cvmQNUYhgK6AQDHjLzdn2MHW7VTf+wSf6B55PjvKC520iYzqf1LBR+pfJVxBghib1JfLbWH3EOC8pJWGKhx7Vj2s1M8r3YKet/RZPKFqRpyNfe5ZBcCVwNOgeKi65jHLywdePbk/204YnU4jD3x/PS1al7Vfi4/+tO58akXMgKfWpFoXTDEeNXbN2qg5Ru9n6Ib/16F9yhbkvWBiBasSyAEK+VV+Htkw8mez8wD+PBOZ9fgz7iw6H8Oc8MPe9kTlQqtje1Nyl1BwFqxT9CkE1RPoqDae18Qx8D69VZbB1aKY+M48DN5L2IWZRPT8QuleYPal4/23b9IrRgQ8tplKpPAfThGyy0XrAmbKP3JuDqPqA0I5+FMtlxErIbvUwB+GsYSVoot7a2Mv56fzfbdiDPJ92t4H/LbazwxjkOTLnZyLqm2q1dzKkS0Zg+nAJnqka0R6JqiF67diceSdOdRsaUNytK/TmsWqtWbtKm3k7cHgOXVnl5+79ykK4aN9/9yZfsdGP1kSGSltVsF5F1IMku+e47xc+m0bskd7e6EnBZXyaBec/pEVuV46vC9P+9oyCttHAYOuv/Zf4+SpFZo0i1Eg2gs8oIDXXL768x9QfL18ATgLaUNDqlMmQ2x/NXF/fVk+DiTZv1z4kcSVj9OGV6OI
 Cht44awO
 moV0b9/yz2FxRZIAL74s+sNdz14hCQCMBgaPCbyCJ5tR7EQ8cSdFt8zwHq9Ao1r0nnsL17a+nRNnziOjOEtFSuo2br6rv3WchZFBNlxSwi+luS4FOdYRGPWzKMAbo2czFHYXuSrptdehLWowZMxIfo59qJ6mOKBZQHvtcd05RiKeUwUBP9kQtcu4h1yMzRXJYlXf+uFxppHALWUiQWEUAG8MaPTCf6Iy2ipXo7mxgGOJVfSMtf4SImwBfoCZplraH3JMUO/IOLG7DvSuOagYBxatKFZcrd89u4k4k974PLn7JrTAlkFD+vZWNntOYSYsQhBBd0cve6kNgJbFUv1+I0KsgItli2SgtAx74NVv8jRaTSU7PoQYNHZjp83m1ZwA0qzq1/9ooB9iadiqdZma7hfHeh83668kk2QWWA1qdPXDijBHxoO+ZrrsY2SAu6dY7j3WNyvI5j3555LmBlEryvB6zhphGLjq/VrkHCTQhTG62/llcp2r6XmsgOJ3dqLaei+kjbvKt18cbjnCo1X9S7lBlD3I0sohY5Md0M/MITqMGbWv6CPBJd6ZldfjTdMVmDVVFx/CF9IdVrsSEf+82ckxkHVE9oXCBBmN7RdmTxQKu4UhEDZa5S6dPHOmFCzDjOxD7W0USUTOaaY862iKOSqVNPGOg8mABUgBaWi5VDbE87Y3GfuMExdzYiQ0qvUj6O0miEpug7DLeJ4AOht8bBGKYjcngzuGUuPrvfjk9ndX3iG+iCscOp9SbgUbIpWnzIkHXoYtLhrtmMRBcTKw+z5U/RdMIbpb8BZEAztWjBcos/xxYVpT53oIsFccfaQDaRXWf1u6k9BnuXjHZXfwQLn1iUQgt4mp0CLi93WhqM6G33zK8jsCqVMp87chJq8Faza5BFoaoIzbhKDqImrH05njghswb/uLx4L+OxryDM4a51dQzn95QastArVmEmf2R/b9TB+GnjkRxEAym9RAXItdHCPmn
 BZ11US4c
 LQDREBfjAv7SplSfmccr3RdUm5VI6nZcbtGxwLARVCjSxP2KAggMtw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When populating a file mapping whose reads repeatedly fail,
 __mm_populate() can retry the same page indefinitely [1].

On the first fault, filemap_fault() may drop mmap_lock before reading
the page and return VM_FAULT_RETRY without reporting the read error.
__get_user_pages() then returns the number of pages processed, which
may be zero. However, __mm_populate() retries the faulting page without
FOLL_TRIED, allowing this sequence to repeat indefinitely.

This patch series addresses this problem including small cleanup and
based on mm-core/for-next

To: Jason Gunthorpe <jgg@ziepe.ca>
To: John Hubbard <jhubbard@nvidia.com>
To: Peter Xu <peterx@redhat.com>
To: linux-mm@kvack.org
To: Jan Kara <jack@suse.cz>
To: Josef Bacik <josef@toxicpanda.com>
To: Johannes Weiner <hannes@cmpxchg.org>
To: Lorenzo Stoakes <ljs@kernel.org>
To: Liam R. Howlett <liam@infradead.org>
To: Vlastimil Babka <vbabka@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
To: Suren Baghdasaryan <surenb@google.com>
To: Michal Hocko <mhocko@suse.com>
To: Jann Horn <jannh@google.com>
To: Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Harrison Crosse <harrison@crosse.dev>

Link: [1] https://lore.kernel.org/all/20261118-mmpop-populate-v1-1-9c561d178d11@crosse.dev/
---
Changes in v2:
- fix modified vma case after unlocked.
- reparsing commit message.
- add missing testcase.
- Link to v1: https://lore.kernel.org/r/20261203-infinite_mm_populate-v1-0-da5f1bccb3a2@arm.com

---
Harrison Crosse (1):
      selftests/mm: add a test for populating a page that cannot be read

Yeoreum Yun (3):
      mm: gup: handle fault retries in __mm_populate()
      mm: gup: remove unused argument in populate_vma_page_range()
      mm: gup: make mmap_lock acquisition in __mm_populate() killable

 mm/gup.c                                  |  45 +++-
 mm/internal.h                             |   2 +-
 mm/mmap.c                                 |   4 +-
 mm/mprotect.c                             |   2 +-
 tools/testing/selftests/mm/Makefile       |   1 +
 tools/testing/selftests/mm/config         |   1 +
 tools/testing/selftests/mm/populate_eio.c | 410 ++++++++++++++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh |   1 +
 8 files changed, 454 insertions(+), 12 deletions(-)
---
base-commit: f9816eb74fe6435ab3dec2b627c3231003113699
change-id: 20261201-infinite_mm_populate-6d659390695d

Best regards,
-- 
Sincerely,
Yeoreum Yun


