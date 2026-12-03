Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 434B8606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nNkRLNAf
Received: by kanga.kvack.org (Postfix)
	id 9417F6B05D7; Thu,  3 Dec 2026 10:17:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F1AD6B05D8; Thu,  3 Dec 2026 10:17:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 806EE6B05D9; Thu,  3 Dec 2026 10:17:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5A63A6B05D7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:17:37 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8EF614070D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:17:27 +0000 (UTC)
X-FDA: 85503025734.06.9AD49C1
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf12.hostedemail.com (Postfix) with ESMTP id 472A24000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:17:25 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=nNkRLNAf;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf12.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796311045;
	b=PUaPTAGAGLDoFpShDzAG601hRVK5lF8iMPkT/9nEdgjG9Dc60qvbfrM57LVdlSCVb6aizp
	FV6zvtS/fckbsdGzx4I0Ycu/2jNT12Tuy7QooT+Kjx01ahARK3jbn01RESJ7z/P71XHy+O
	3yjnLNYfIuhYMq+kgGDAhTlQZDMFDd0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796311045;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=LPh3mJwwXLdpNGDhGXvM9yTVAdBUBkJxhkyXb0b5Y9g=;
	b=LA3N/7lITnKUgugxEqTuLcIHp9Ycv8F/y0cngpih1VGLY0boQ4/xGd+m1U34j26AMuy6Dx
	M3tNx93bDdexRMayQsds/eEQl/fhThJzp2ttuNH/bqIJvkbBMHQsafYjHCOm+8EjepunmQ
	Vl+7KEf9vf0ZU20Selv9pPad3GNlo0k=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=nNkRLNAf;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf12.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4710C497;
	Thu,  3 Dec 2026 07:17:21 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 93F243F7D8;
	Thu,  3 Dec 2026 07:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796311044; bh=7CUWInWq1TGzmw2MFK7HC78en+eqjRdTC9q53Rc430o=;
	h=From:Subject:Date:To:Cc:From;
	b=nNkRLNAfwRdUCBLT5T7uKtHMcnX4IWc5y3Eefy8kS/un5AFLSsYlywlO0EiI6CaXU
	 of02+0/6dBdpD2yiU5GmLKCBV1u+N7UUPDDbX1roDl+wbGCDc9EUabQpt70zM1KGas
	 QrERwG/lPKshX5y/oc7uVpSXd7oFxS+1NyyAI/70=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Subject: [PATCH 0/3] mm: gup: handle fault retries in __mm_populate()
Date: Thu, 03 Dec 2026 15:17:16 +0000
Message-Id: <20261203-infinite_mm_populate-v1-0-da5f1bccb3a2@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPyHEWsC/4WNWw6CMBBFt0Lm25opSgG/3IchBMtUJrGPtEg0h
 L1b2YCf5yT33BUSRaYEl2KFSAsn9i6DPBSgp8E9SPCYGUoslSxRCnaGHc/UW9sHH17PYSahRlW
 1pxZVW42QpyGS4feevXWZJ06zj5/9ZZE/+ye4SIGiQY1nU9d3bMx1iPaovYVu27YvMjhAUbYAA
 AA=
To: Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, Jan Kara <jack@suse.cz>, 
 Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Harrison Crosse <harrison@crosse.dev>, Yeoreum Yun <yeoreum.yun@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1911; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=7CUWInWq1TGzmw2MFK7HC78en+eqjRdTC9q53Rc430o=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrEYf/c1mgVFpDAKgZpD1z7EtFn7zZOWqddIlnb
 qrywyYd5m6JAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaxGH/wAKCRBt1cPRWsUx
 My23C/4k1OfTWSS5scd96EVPuL66Q2832xv0XhklCMbhPps1bhpZA3dwC8I2zQEmXJXt/J1jtu6
 xDRgclbdAdH0kptqrTuzUG2LdBUVtsLoEzErpTix5t1K8ehtiwj9tAd/W3S31WlEAtVP/uJcDe/
 kN6lbBUfIIIW6UGcC5/X/Lzmftp1NIeVG1JoOC0L7s415tECCa+o//f8Y1z0f0OE3m89IUh+bKY
 pfp5tvVrtOqwHcQUujXEqwuV9YD58Xy8D0OR3sS9WYOJORI47Rj/+jyM84G+u8QZx9nzaSfX2ou
 A6QEPpZqZbm1Jh+rRVpsQMnaXR+CG+Dije8yWIu58Jth/61Bz3HLfIh335WCZSjBLWpxp3ray7W
 TOtuiiK2P7fRB6bz2zQ5afrGuBWuZmjHl9/Kc4xUbJ+RyjxrLjAolC2ssg0L0Un/V7Nix1RLxXT
 eoDcBFsoKKzWnQvdPgCPXdHdoDTqgbfnUB3yfD51Fvb7jcTk+AU1c+CHu+NmVcarNd/MY=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Stat-Signature: 4b76c5k8dpin73b83fjzso9tdo96tgft
X-Rspamd-Queue-Id: 472A24000F
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796311045-619447
X-HE-Meta: U2FsdGVkX1+9L/tq3Ib5mPAGTplhKLeKYe70MgoKKKxBVoAtAJGjbWQ+rRrW1DRxIjr5s+3KV1vOGOwQy3KWOzOrrHkU/vy061ycCbD6oL5JCLGaBuhVhdEQ59PLcXlXwlYEvXcDAK2/laMwNAsegrZ3nqyUUaZiukHg0X0mM2ijhlPkg0JSDMlWjeL6ZD8NMwpDKwUSfyox5HaJu1Qx8qMbGxoiLRjU1FvkrGS+giU8Eydd0vl3PTmfzRXvRQ2fE+J0O4XglfB/G9a+RFl9Yi5cyqMRQHmKKurmMfcetftz9LI97L6sTGJP1AqXN+O9NXKhyYVS3hPxeVxL+uEA/EErGp4BthSYcnNB5jtiqw5TlHjUzQyOkEVYePBU+qyESVeaZBk3tk5fhimn+8qook8vK+SipV0/8rCfzDQDZxKNHNwK3o5FMyG8nYiMBsa4uWpR3uI5EutJpng5p9hJ0ILPvlj3jKXvS+1KKXAOqy64mNCGxTHPT54rg8ie+5mOJUTJIEVuBT/R9kCUAEDouW2aVLdJ90UBEUUa9a17PjFRHebrVE3J8xNMS//E1qiTmFXRzfGjQazh3MTopspdwslPBM6T+GEIPBMngYTBT6kUnS1klF8GUQqZVcVsbLLsrfKC+zNFReSXzsCR3332hWJqi59ef5A3RFeaP94yXcSQtRtyLhw4N7cMq/jMI5soYFonZowB6II9A7LGcAWmRuUpiW+T8gJ26c92Sr0P0ydSxc6FmnL/Eb+Y3FJ8ZEtZt5XYGOvcc1w5xJUtLc9QYKKbYXdsHPf037O18eHyjeJ8chBnDWrhXGvXnivFCADzRy4TVFvL+BvHxdMCwpDZFzAoRb6YyRPOa06bJWgFkJqA80zAf2q7hbY0vQTTaAtOsAO5PMQyZcx70Qdumql7Cc/HnvhJX2BsRq8w3wGysxeAlWn3vFb0bT9jURW3+mW7PThywYNn59gcMsuwcYv
 GGfcN6vy
 7N7rX8kut62Zlm5L3Hv7xlUPhG9EubeFKT5UvfIGcwDfJgmpEhkPA8DQjZLlOB2YfzXnJhfZzysA9pu95GLp9QaV+fQjSQIN1t2n6Wx270eaMyghZ5LRHHDIlrAMoJ8wHVT8uwQlYU2GCeNT7Z9SSCUKuTLCps+oya6jpFnGaIDfZC1TjXtBz08q/4omZxTNLgZNaeIz0cwtR6eSwe+mqZcGmwi0F5JonqVoDs6a6zM58oS8Xr8a588W2Zpqe+nF58w9gEjBBLP2Vsu++675IGY/yiwcggiU90Dn9DZHpeD8e517xhq1Z17BbGZT3mQC4hjvjbeFkz/6i5fM49X1lqzvQFohCv/p4NFlHsei/0Qqrh7O6/BzT6rHkQmDNNrqNirB/evdGVCV88MV1a4pmzXOVbbian7T2IlX2LbtBRdbrqcMJTc/B2FxKiX8+oMzWg3L4QfccRahf+r+AL3nOOqvUhxf2HO1SUJcCpKC16atTy58kwwtuNuMP834MzEA2MTWCK0yxWTLzXHbjGGM5n+TyuSzD3XQ+Rc/wetUmV0J5lyY2pI+tS0FwGTUDHj2gbWiRvrze+pkpPqyRA5NlDpX44LTGyJ83JfYE2Wa9Avagj08A4egW0+FOgCnuv9ADb6ENRnbmjJDIRRH+Tu6+00g8GI4NKpAuyuLsW1hi1QWvbDfzjKN4POUk4Bz7375blqpnFZ2/RgPscmmdUiYwB9SX9JM7ZG0UwND/yHQQ8scrDwzp6VUeh0bwy7xgAGcNzQdik8lxkKIX3Y3s0ql/OkTZ+KHLuAp/XvJxPBKmOqg+OKtzDTs7nkoxEjHNgfh0mGZq8vzydJp7k9/7Ndwr0zigiasgwQ9yUatT5D9lHnZisL259gtk6p3jqviXb4ezQjxDAZ9/Q4zVgsi+CtRjXUp0Ia2+KmR2FoC+dCJEKnCjmbUngVALGWuQak2GLVVBgRiS3twyJKksvUc5gHgRedNIVBTn
 kASBsEjA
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
Yeoreum Yun (3):
      mm: gup: handle fault retries in __mm_populate()
      mm: gup: remove unused argument in populate_vma_page_range()
      mm: gup: make mmap_lock acquisition in __mm_populate() killable

 mm/gup.c      | 30 ++++++++++++++++++++++++------
 mm/internal.h |  2 +-
 mm/mmap.c     |  4 ++--
 mm/mprotect.c |  2 +-
 4 files changed, 28 insertions(+), 10 deletions(-)
---
base-commit: c03465593e556e594b4efb1f6cb26565f11dc8b8
change-id: 20261201-infinite_mm_populate-6d659390695d

Best regards,
-- 
Sincerely,
Yeoreum Yun


