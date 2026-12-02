Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70D28606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 18:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKLZdjMk
Received: by kanga.kvack.org (Postfix)
	id 7C6066B061B; Wed,  2 Dec 2026 13:20:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 776EA6B062D; Wed,  2 Dec 2026 13:20:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 665C66B063B; Wed,  2 Dec 2026 13:20:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 48C346B061B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:20:14 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B9BBC12043B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:20:13 +0000 (UTC)
X-FDA: 85499857506.28.BEB6635
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 1DD6A80009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:20:11 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iKLZdjMk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796235612;
	b=EgR7VlQ9pLVdoxutGFZ+C59Tt3H7soIiJtkPqYKfLl06PZ0z2/tVktq1FWPvmxHEc6K2tv
	YqZMhOqFRnQFPJK49GIroEdOK6xwnnephBECUD4zKv9VphjWnwGP40lduTkPH3DZZH21B7
	C4kMJRs5Yj4QcZlW7ytj0ji07QRpG9g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796235612;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=tb8GXsC+sC0qS663Iez/23M2ITkpc23USiakA5hGMys=;
	b=4flQ1gx/dMONQxx9i6QTTSboqPsCSHqcGwecffBk7b0CcTVVrnWLwgyGpviJvx4iUAfs2c
	KUL/UNqOVK1QgLVqmWBPMEABSb5VcQu0UZeEZcvWW9Ip8/dQaHfdtAk/+K3HgPb3OxV++c
	svk5uGt/I36Thue0yt/jyCsM0ydLhDk=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iKLZdjMk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 588264190A;
	Wed,  2 Dec 2026 18:20:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 251221F000C1;
	Wed,  2 Dec 2026 18:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796235611;
	bh=tb8GXsC+sC0qS663Iez/23M2ITkpc23USiakA5hGMys=;
	h=From:Subject:Date:To:Cc;
	b=iKLZdjMksZEkmSEZk+pLaSdJSGOYItWK1OT7DLBGIfrBR/dGM2lUkrmLdHlNelrdk
	 2OsKaW3ObOeH+10hbFTD/r2V9BnthwK2kJ6pCGyMIRcqhf5gYBHEU0N7Dh0Jmph9k/
	 +HlxEJN8buLP7Apve18IZ33Mv5NK0DLpLpZlu4UDy8jgYdUqqmeGN6UmMGaNwATWtJ
	 gYjMQLm4Z9mTvK8HseZpkjVRTybySYtf2mnMUs6CYMCAWNdtL7QYEaphAJIoUF9Mao
	 JtwaNpQe08y7+q/LQd8haQKj/dUOfByphH7fX2+92n4IQj/+982Nek8sp4JdZLMmo9
	 R1E9vIZAl91+A==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Subject: [PATCH 0/4] userfaultfd: fixes for sashiko reports
Date: Wed, 02 Dec 2026 20:20:05 +0200
Message-Id: <20261202-fixes-uffd-sashiko-v1-0-a6f5a874334a@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrCMBBEf6Xs2UVTaQv+inhI0k2zionstkUo/
 XcTexl4w5vZQEmYFG7NBkIrK+dUwJwa8NGmiZDHwtBe2t6UwMBfUlxCGFGtRn5lDM4MV2+6biA
 HZfgR+ltld38crIt7kp/rUzWcVUInNvlYqyw8cTq/rc4ksO8/RNcJoJYAAAA=
X-Change-ID: 20261202-fixes-uffd-sashiko-fb173c1557eb
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.1-dev
X-Stat-Signature: 9jh37p7af3jdhqx6bwy7u3gz56o5awdc
X-Rspamd-Queue-Id: 1DD6A80009
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796235611-737647
X-HE-Meta: U2FsdGVkX19iUvtgmK7S6eje9nqsw9uvxZKw49IS9EmASpw7C3Gp7W0vEg55tjwLWcl8YmjUX9JAGjV9eRqN6OgfKl3A0NVfQgw1qgkTMVfwGx1HW/ieqbWDw1E56d2kLNfZ7CGkdCaMnnJ0WhX2fkYFVR580X+2mPj7jjd/Zu1jY4QU6SHeLsBij2z4WbtgsNzcXqfMiZDYY6u9JdmWC9LgrBS5pbkJ8TGmryMTJmIUIUBFaJhdn7owe4sXdQY444LhQRBcMRV1Ny0UoSIgD9lJxrxPKflbPfhmBq85AmA3zi1mPrNYA4qeWfYnkGDqqSO+hLNyHUeoiaeQQP0rpGnIoF7wY8JLkphtFF0I4e9crJ9b+HqvBu5T/eDib6WoJp4xXR3ei39LiisIGVRvZl7XAh/+lztmdrt221JGuSv8L30F+d0jh/zyjtFP1BYQTMktNVsZoM6QazAj5tsJ37Aj+QN948ZAolII/wu78bWNWmgzztE/FUTMAp2xX97L/q6IZBPhK0fjx6nRALVCuIyeH7a7RoDkSy6YPS/8OlOQ+gXQrJqqzZ6d+BPlf9A+yHJsDM+RxaN2hgH7WmCsjk60kA9ueXBRZJpd9plbDj13HWs+oN15zZINjGAk6lgvQk+/xR3w0vQKJvOE/nwWwXdFL6ekhMUyiXm+aIbbuJBTx9ZuicDYFaLwz2WHdgzoEMNU/x5g7VP1HzZSJx8STcEp+K/8E4rv2BMYih2Ck51fg/yQtdcZaEcIPL6SgJtLmHq1g/fVPR3JAgaFIWM1/CS0j4XagTcAbehPff2gwln00/JvzFDtCw4BNdxDbjH4rUA3Dujo6eBz21jspa6KI2hpf9Bp155+SU5YYVzT/XCnpL9gnEwYaLy9RC+C7ps/cICBmeiDRpRHyAsRXPeHXSsYyAM9c9IGPah9cS087jOL49aIQbBU/2kjiYFpcFiGIgEbjjE31TsHPJiyyji
 6fx0Q3ZO
 c1LKGl3UZ4orLwgr/MRN/dXfoKbrkaF/yGbiPfjh/m/0IYuyxdRdovfbP75YIEkoyRfXnTNVjl0JRoz1AxiPQPSNOmpnjnDy9pZZ8sF9AYpSRL2sVHKnCeisD/7wper7U7rqfS+FcrIqCj0Vb+jD7bX43UEXWy0oIPWBQQGzl2AilBJ39pTOPD2gE1PPp8n0HM4G/X54g8OXK7vENbPglXrhWfmMGPdmg5uysZ4XV/tvdwbjI1HkvgNNa/aNiiqWT5m2bQuXVG1MNopoPQWU3lPotCbhuS1J+4see7UfV1Zd8gtVqYS1ij16C0nGYjvhq32Ld1hvdCVZyme/HhywpbHLD4AcphgEEOy1OmYMxcHhQFOXOiE81Fq2fYjBZ3Nn/0/t3GjnCJ/Y8/Ifmhs7DhbV+DxZxiJ5dAFN4foNxaAyKvov/gYq0ty1hgrxODzuApTJgQksOpI577iMYGmdXjKl+rw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These are fixes for userfaultfd bugs reported by sashiko, plus a THP
variant of one of them found while looking at the reports.

The first patch closes a race between closing a userfaultfd and uffd
operations of another userfaultfd of the same mm that can leave a
writable PTE with the uffd marker bit set.

The next two make UFFDIO_MOVE mark moved zero pages and THPs soft-dirty,
like it does for other PTEs and for the huge zero page.

The last one makes uffd-unit-tests free the test context when its setup
fails.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
Mike Rapoport (Microsoft) (4):
      userfaultfd: write-lock the VMA before clearing its uffd state
      userfaultfd: mark zero pages moved by UFFDIO_MOVE soft-dirty
      userfaultfd: mark THPs moved by UFFDIO_MOVE soft-dirty
      selftests/mm: free the test context when uffd_test_ctx_init() fails

 mm/huge_memory.c                         |  1 +
 mm/userfaultfd.c                         |  5 +++++
 tools/testing/selftests/mm/uffd-common.c | 11 ++++++++---
 3 files changed, 14 insertions(+), 3 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261202-fixes-uffd-sashiko-fb173c1557eb

--
Sincerely yours,
Mike.


