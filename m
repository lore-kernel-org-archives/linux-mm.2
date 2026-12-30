Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56042606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmCZ0RD8
Received: by kanga.kvack.org (Postfix)
	id 44D256B05BA; Wed, 30 Dec 2026 14:44:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3D5FE6B05BB; Wed, 30 Dec 2026 14:44:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 29DDE6B05BC; Wed, 30 Dec 2026 14:44:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 036A16B05BA
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:44:13 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6D999140C4E
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:44:13 +0000 (UTC)
X-FDA: 85601675586.04.AA37FC5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id C9FEF140012
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:44:11 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PmCZ0RD8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659851;
	b=KKs8OUt2J26ImgAL6lpyEsQVonilJOSCnzi9HddYrqZSv93RapAU5Esdw6AxcrIND+7XeY
	/wn7c8OtGY0KGvW8ju0rB/etyMLLlZFjJxou4iEme5qEeyCjGTnUR50U97USlPv4RWhc/h
	kSAgbdJGgOIkKDOLOkB029Hg4qZEZEI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659851;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lJkv847jhSh2jCFhZJmY3eIT+JjoeyY4imp864TcozM=;
	b=2zUFg3z3gL/oonBUImjnsDA808HOg5gxOqZ6Jpc5XSKMYBsN4/00QFihPt0xOPBtkKt/uT
	69qvQbUM/zuUDKWwBvj0KKjQDLrUxfCv51KyFbh2GzXcM4YiikBMDgDw16WpJ0GyUmZZNd
	pxR27FsMdQkiqZX4n7usxpXtsVnenSw=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PmCZ0RD8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 63D9660CEA;
	Wed, 30 Dec 2026 19:44:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A9B11F000DA;
	Wed, 30 Dec 2026 19:44:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659851;
	bh=lJkv847jhSh2jCFhZJmY3eIT+JjoeyY4imp864TcozM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PmCZ0RD8wW/+PeaiwFPnki6P/im02iRSIZoKpW5qqKYcfed2TgvIKBAztWHKvtpLK
	 Nl5k7ISwGTsy+adTGMtQE2r5xxf5CiGkm10Q42kM4R82IucHFrlVRqGpx4fQ5azFyt
	 1wIt17opdk01otgNKtpYKn+tFgMsEXhni2xF+yPN6ZwSMZMu8FwQMKXRsqZc6K5dTb
	 pth7k3C1GX0PIszE/Mx7ZnoaNHZDUbuTzMACPxoxV70ENVGd1oQk0QolSsQg3Iz2Ak
	 l1yV/hEurSu0PUW4lCRhGmXAYll8r/XOn4u9yPpCK9CtUkKBBKQ7631kflDSKcRGX5
	 8EnqELpFJcLbw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:19 +0200
Subject: [PATCH 05/39] mm/page_alloc: don't export
 alloc_contig_frozen_range_noprof() to modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-5-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: nkwcch7epweshdb54yobf4guu8hg337c
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C9FEF140012
X-HE-Tag: 1798659851-865409
X-HE-Meta: U2FsdGVkX18DXKYOOmza0B9/QZZ0cHOpjo+8jh+fqcmh75LuVijZO/UEbj7jLSgtU3g7T8M2OvgoMLtiwbM8bwGAlJOzTpjYNoRd0bleQtp99TnpHqZGkvzi+/G3E0ybHp5bEz1thxb/hxmv3LAZhvY+Qf6USgcca/gUvFAoCdRUJWy2dKi+iyoOxZdegMVq9pnrX/qZsnRhXJ4W2kQ80NF6kvK+88xnRxyRMZSYHhbLicJOPaoAMFn2bU/SyVZUf8Kc6+sFuxL7QAhU/uRDHJD+FtOFEGfkLYfU/X60ztUFPn8FVDThV5iwU3bV0VncNIx5o6+KdZ5L2Js/oIzHgSW5Q3leFWUNdxevbUsojEwnLNtx2r8qC5fu8HVYuU0F5iaj6sOMaxqrGNtCbiSInFuPDtsPUlkzH6NhMi4DmrzSnNtDVGOrCviFx/O5RPwXMvB/1L/79OY6aXHDzmLm8/hB9q5dkIFoH2s2ll/rQPaBcppV7sdQMSTKh6HoWVBteVtfzRSRXJjS2U4eFwVmDR+EIY20K/CYmfDj4jfYWdXVRSLmxhiXzsXFRZF+bf1UCLIxOAUgQG86gY9MWIgjvT1iEtY3ncvPp76FdcpuhSLmIBZBgXGiYHrhdOSTJcPHg89QEpaM0ErigIMNCZehHN1LLqoAQVAhJP2rjqKM6GjNbqFvF9PnDE5ylPw4MF2/G3yNHzIr7b6YGouijQ4Z6KcOYQ7MCLaX3iShqkul30dLIkoIYV6ioMtKTF8ilTYD1Nbl2YhRqtgZYaTv1UvHzaNgVI3yZ88GetM+0qPh0s1XhE+xXVNyo6MhUyqEKQGFRm9TfVy3gb7rIEMBcdpJF6ZSdZUdw0MQIazCaVY41R4Zgc1CxRPiDerH/09jW+Ys/ICasHcU6PBPu0ZdaoOmPGxJBdnV/2yclW3ZnjILH6gPNDtFWMWPJZLSa7Gg76hwW8nm1YiaoD4L7CpNIOW
 JyhPnmJv
 i7puHNjfacHoW2A9lxrZwVrUdsMLm7/dLoGM67be3zucX5EKH7dVx6KxKvoJ/pqrJk8QZtzY130/xAcGQ15j5nle7ktEyQpBqTg1He6LqraVJnWQAScgUERr6FyVIh5q/uyukEOwdqy6GJkPwMVF5vCeJVF+wvuzK16/u+lKd+/VrNV2943RTOr9ddKyaMtyXY0vR0f6VEWDYs4eiUl/w/fO8vKgOPUDtemkIf+2ZPAhkFwD2/8Gc1rwE1OkI5Kool/rYSY+cz60FpHi2ws9G7Ahr7KaC2Ho5Dhdk9Wy6EFqqWGoWTjHlgZM6lLKw4LbRZTsbQzhfYVk/t3yJywDwhx2CIwKx8mQbMEJV+OsWB8PsSOnZqcugmqqhVW0EoyulfyxeLvxSbxg9zTW+VDYGURY4NeYKP0ozLk4yJNs8c4RrfDnlwkBFo5BGOWWz6lUjrVFhSLqtnmbKFJ06gqKqD4Z2C/MfUM8ucak7+KeNHvY2Jajfka4xk83ePAJ6kjSnSx8TLKVUnwZq6C2rGizcWiFeoyrJgPzqlDHwfVkxhh9m9b9JZmbzweZdUkL0iFEMCOtH9YD7ZK/sbNUuNk/LDrxqSw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No in-tree module has ever used alloc_contig_frozen_range_noprof().

Remove EXPORT_SYMBOL(alloc_contig_frozen_range_noprof).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/page_alloc.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 4d2ba75020551..3a74f7959fca6 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -7592,7 +7592,6 @@ int alloc_contig_frozen_range_noprof(unsigned long start, unsigned long end,
 	undo_isolate_page_range(start, end);
 	return ret;
 }
-EXPORT_SYMBOL(alloc_contig_frozen_range_noprof);
 
 /**
  * alloc_contig_range() -- tries to allocate given range of pages

-- 
2.53.0


