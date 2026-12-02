Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4E014606A33D
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 18:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YSYoeX6H
Received: by kanga.kvack.org (Postfix)
	id 6B47C6B0655; Wed,  2 Dec 2026 13:20:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6656D6B0663; Wed,  2 Dec 2026 13:20:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 59FAF6B0655; Wed,  2 Dec 2026 13:20:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 31DF56B0655
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:20:18 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5348A1C3BAF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:20:16 +0000 (UTC)
X-FDA: 85499857632.25.B2241E2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id A272A180003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:20:14 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YSYoeX6H;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796235614;
	b=clPnZtY89HpOlEqpQ5hismsgx1045220uYjQiz8hPXRBcvAWyWKpuon2+ms0/2aSwnWDE8
	DCKN9nyum3y7oOdxyOfxFU/G9QQoCc5AdChW2YLu07/QGhFRLSvPISTddT0Wyz7YcbB3T8
	zOhzg643V1xGcxtLZN0Ol47MSrCTgfQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796235614;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o7wayXSirfkL508dsv7GMuRiFHt3QNhkq1Cd1Dm9go0=;
	b=nkoLZGmlDRIH7S9WnD79mSnHtvPCMDsPci0yifXSV4KQYj27zCJKy7j3KuvKTIXRsIp4uE
	vh9k7cRCmpmDqwBYgTJsd9kkS021DL2JAFi+Q9PzGPVF5a2pkpPE6J8Js5BKZvvJtewTZP
	iC46oaUcgfZdhFQQ+vGMcpwp/MJN0EA=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YSYoeX6H;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E8B7C458E7;
	Wed,  2 Dec 2026 18:20:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8C241F0089A;
	Wed,  2 Dec 2026 18:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796235613;
	bh=o7wayXSirfkL508dsv7GMuRiFHt3QNhkq1Cd1Dm9go0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YSYoeX6HyoSIMg25XTAdiJRFaVaD9A+8YBp7d/hHYtKVT1Aq/WWl1c42hfkjRdF33
	 f0ZRUurFWsgZB3XU8lxBlbA5CHb3KwrOEpF9u9DRERjmuPcTgWJuBJOwL+n/xOWGju
	 qF50SPjydoxqCttCnQWUX3hHyN6pIcryaHTJWEtt3cepFRT1e4+gw8wMUUzZMDrZFA
	 XarBOgJA78rXkibj9KoyMQtgH4PEyylmU6syWawZe1sTdh+RNlnBZi/7tc8aCYZYHw
	 Nygx0BXXoEQwJMcBReoKVchqdVEC5UDbbOwsBgmzYWua/Ni+kV5k9vC/nRS45B2J2H
	 RxO7QO0/H+mYQ==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 02 Dec 2026 20:20:06 +0200
Subject: [PATCH 1/4] userfaultfd: write-lock the VMA before clearing its
 uffd state
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-fixes-uffd-sashiko-v1-1-a6f5a874334a@kernel.org>
References: <20261202-fixes-uffd-sashiko-v1-0-a6f5a874334a@kernel.org>
In-Reply-To: <20261202-fixes-uffd-sashiko-v1-0-a6f5a874334a@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.1-dev
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: A272A180003
X-Rspam-User:
X-Stat-Signature: 64pxobjbcegjm4xw7wid4cyc4uifjeqh
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796235614-987651
X-HE-Meta: U2FsdGVkX18dIZ1H5CihWBskrhmnbpsuMZDaQ1vKGCLqA8G/yw0phmGBShHo7nvOrS0Im+YD1WPXpEoep9FBPVkC+kozhFfVckw+d+N1c3XhHw0XNL1lcUxSsxmSU+aAno6fH/CVG6g1b94CT64HVfBo+XVY/x+Gp5F0FRjXKhYQ4jUlxK+H+tP++iibbWdiCQN89ce8d0b1Q/3NMEtuGKFfUCQMQcvIacGF4KqX0y/YelQv+VB86vvRlEx9aaICZkyP39J1iedcER402P1nmnO9ynzUzKvSyVaiY5QH3zqJOnOm4ynIYE8VPpxaC8JzHy+ANRujseVTHU5AU9mTAzfrjEMGrRjSJ4WNPElj1uW+Fyjb+nkVYZiK2ZlGGGTeMVJBUg3UlE8CDhmLksAc//daZV8rWFq17Xjy+MfWywqU5WE53A6WE5iBvMoeKABmfCAS9tl/ND6GbwtyPFT+57a6JPFPvNF/rcz6fM3S243Ht/4DZY5/Plez5LHGPvbOGiysc9c7Tc5FUePagkXA7rZmIwLjJXgt3JDqmBiKR4Hqpl/2rc2OCO0bLsW0Eh3a9C6xFAykXc4kVEi8lfIXJxfTVUIBD+t5y/sm2RgGxw7WSjMHxVLnSvNwdI1xGXIbnwBVD8FBGd8FhFEsOe5xVmwgcIx0Te/VZrS8jBaW/gOw3PZpCq2bHiF9BUg9RW+kimvdUCXdFobtwnVayw5QaVGxdkuiaeOgwxYLXagCm/B7Yeo80YBnYdD9ae2C1me9CN2/eLl+fnlquVxJGFzaufbRhsCWJ9xOfjq+FKG+hrOP4lbz6JRlbQ1jTR+P04avqdibavxDjXkwsitYSX0h3ZUIbJsClzQiKoDvD/tfQCWeNVWrTX+PjDKTjcezwN0zdWImSN6Mda/cTijTWK3pTrfewAbqiZFPsRKo24qffxQv1Y/kqcpXTJUzNes1ptO2qNyS+TdrBERdo0sccEj
 Qi7uZZms
 bxoHx+XXwGkh7qZTXADCiGT+doZc8Xsd5MG1d8eU3GXl5YR6IBZVZcgouhz9cBAwUgJCe+1hHbKH8o3w/jaFgq3Tw9PVg/toC+nAqlbMUhepJhCwbkn0DxnxMKXLOS+vkKr2y+u3geQCMT2ovLRx9wHKTobbCg2XNRpXaPwknlZHqWZgEWAQoXdI7y/zpG5e/zv36cKblnAAsfCfrTDTAb0n3SGIwaRtmAln2Iwfzgykaczl3/v4eiDMge8nGQQYpbuCGyWjk2tpy7ae4sSf/5+3ztgsmplUCHt3rDQt00PrLu1FRoX/Hz1WwAhrZCBxF0ZDxbpZehVP1vwmITRrzrMbQiZr8EAwvSoPvGPCOnUvG7lNQMiVbdW+rBu0CcFT3snXkvqFZN2jpiGA7qUIvjfHXqw+jHY/oidOFKGo+rHj3rR54qU2sH6X5C3E6tAi8SDEEu+cxzMfWklonv8E6TjuZdvQeUuE2dMFw338VQwSfUUt6hH431GK0Z3yTj9lkEsPVPG9cs2BGyARWfKsLS6E7Pg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UFFDIO_COPY and other uffd operations run under the per-VMA lock. They
check that the VMA is registered with a userfaultfd, but not that it is
registered with the userfaultfd that issued the operation.

When a userfaultfd is closed, userfaultfd_release_all() clears the uffd
state of its VMAs without write-locking them. Another userfaultfd of the
same mm can then install a write-protected PTE in a part of the VMA that
userfaultfd_clear_ptes() has already walked. The PTE keeps its uffd bit
after the VMA is unregistered, and a later write fault makes it writable
with the uffd bit still set.

  close(uffd1)                        UFFDIO_COPY(uffd2, MODE_WP)

  userfaultfd_release_all()
    mmap_write_lock()
    userfaultfd_clear_vma()
      userfaultfd_clear_ptes()
        change_protection()
          // walks past addr
                                      lock_vma_under_rcu()
                                      validate_dst_vma()
                                      // installs PTE with the uffd bit
                                      // at addr
                                      vma_end_read()
      userfaultfd_reset_ctx()
        vma_start_write()
    mmap_write_unlock()

  write fault at addr
    do_wp_page()
      // the PTE becomes writable with the uffd bit set

UFFDIO_UNREGISTER is not affected since
commit 35f7ecd55ce7 ("mm/userfaultfd: write-lock the VMA before waking
waiters when unregistering").

Write-lock the VMA in userfaultfd_clear_ptes() before walking it.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-5cddfd13-146a-47fc-97f8-feca4b2339b4
Fixes: c88033efe9a3 ("mm/userfaultfd: reset ptes when close() for wr-protected ones")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/userfaultfd.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 65f7399e79b65..772adff8883d3 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -2216,6 +2216,9 @@ static void userfaultfd_clear_ptes(struct vm_area_struct *vma,
 	if (!userfaultfd_protected(vma))
 		return;
 
+	/* keep uffd operations under the per-VMA lock away from the walk */
+	vma_start_write(vma);
+
 	if (userfaultfd_wp(vma))
 		mm_cp_flags |= MM_CP_UFFD_WP_RESOLVE;
 	if (userfaultfd_rwp(vma))

-- 
2.53.0


