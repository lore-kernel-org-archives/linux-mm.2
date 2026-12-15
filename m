Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71CAA606A32D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 10:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZJbwwrxr
Received: by kanga.kvack.org (Postfix)
	id 5CBF26B05B2; Tue, 15 Dec 2026 05:30:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A38A6B05B3; Tue, 15 Dec 2026 05:30:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4E1A16B05B4; Tue, 15 Dec 2026 05:30:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3085B6B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:30:10 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C2F09A85ED
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:30:09 +0000 (UTC)
X-FDA: 85545847338.03.417660B
Received: from mta0.migadu.com (out-232.mta0.migadu.com [91.218.175.232])
	by imf24.hostedemail.com (Postfix) with ESMTP id CDF13180010
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:30:07 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ZJbwwrxr;
	spf=pass (imf24.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.232 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797330608;
	b=rpQm/7h7MbIdXsVc7MMU8mZggau9c4QqrC5//LZmmuTpSLFnaRhz5f7W+GHyXmXDRuiKq5
	vvgyzQFKkImPthk74mJYKy3TeTVr/afAAYwkMQrSI/bGwYeZq6HjzAr/2A/AfzdFLwYcvV
	HtIWeTlop+xxeulM8fcwECVgJN+OR6g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797330608;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Nma+xh48TnikS+/Q78ZneJsOAVT7dO3VWz4+YkfJBas=;
	b=aIY59Qyy8FM3h7hUEXKQvTRIVEZuzPBnCEbWhORSxTeJOsU+M2wnduA+StLWC/hk9GoJqy
	YKbZXOQH5NR3SRfq5WcQXUUdToGlOkUMHN5JBV5JtNh2VvPWcYL1BXfe1v1o7I3kfQXL7N
	3n58Z5Oh9YrzyBpcSO3ysDNOdXMBREs=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ZJbwwrxr;
	spf=pass (imf24.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.232 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=dtnGeHpYXf/51o6cz2NiMRHYqTsoNZmU3YtmG3xsWG4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797330606; v=1; x=1797935406;
 b=ZJbwwrxrY+XCJ0E38oDhEBnYwkeKWsRTaDEJ0lCdrM1dzTjAxvajKjNcZN7HvdpV7zNWCdiM
 JSOF+dTULdB3jT7AabiAHc9elueR8AuNKTfP4hohLv8ZwbxCqMVmyP4UadBJTMHaI+YfZW1SyOe
 Le2mv2tqRdm/ESPGd4qUMM/w=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 090a9329c7c8d309;
	Tue, 15 Dec 2026 10:30:04 +0000
X-Mizu-Trace-ID: 090a9329c7c8d309
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: ziy@nvidia.com,
	david@kernel.org
Cc: hughd@google.com,
	kas@kernel.org,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	oleg@redhat.com,
	songliubraving@fb.com,
	hannes@cmpxchg.org
Subject: [RFC PATCH 0/2] mm/khugepaged: preserve mlocked file/shmem mappings
Date: Tue, 15 Dec 2026 18:29:53 +0800
Message-ID: <20261215102955.60951-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: CDF13180010
X-Stat-Signature: kbye9ue5mdok7ewfkweawpci8m9m4ckj
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797330607-368262
X-HE-Meta: U2FsdGVkX1+WZpUUmPNXyV4bk9wKm+HxvcK5n24FiCHs2rvuATinDITQn0IxEIXYuf0OUz6MN+S1Kf8s7tavD1ZPKUKqICKMILSJ8PPoKZF1F9gu/afIY5ywDOQsVjnIs+u9eh6rP9Rxw//mZw4lWQk6115s6iwkvFYw+30ESezl6MN6xf+2Zpwz5vpT3jC8JeJ6zJnYFQMDYtDsIuvQvYAz4KbFO2c1nI42hjbgf1OmnL0kRzEspCarXALjOqk187E1ziYeIleYBdlFSjkTw2+MiOvJ29om1xtG+kazvNUWy/LD1tqmwwh6PQ3PfRyNRrzgpDBSmMdvtTSf60no64l8hztUGyAKwMSiDpZE+clPWU3itlK2jj0vxYIv79NI+3QrzFh8T12wsHXRGZsfrxPa2jAY2PFc2tkweewz1qM40ya2gA2WAaVooDSvlEl3FVyQymA0ZR0D+UttG0ApCHJgn/kBNr5AW1+EPCbNM3Xb63n3ZE1+49tbipZmg43yrVFFN49BvlgRBkVWEhnDsEqaq03YTFhvkNG9tdcdXg0GWQzZn6Mc9uOdKAaIVCiYmGncmkszT24dAGHy68VfpvZWV0mGYhKqC9kSXkgxkjywahyxRHaEO69Z3Si3ZPWDZSUl5hL8BGOIHA/zAxjH5O+n1C/Xnx7/CxHkGHdu3BGYWFV9PlgvfQD0PUw8jsvEy9zqxWb2GEI+FIJUmMW5+wWyeZhiCNzvZVegs22G7WnXpkOxQbUwmK77CHjS4B3oaYavRgf44N4sYamZgb0h0zh6uWIyH9FvVicPFCV6YW+TWWWrXSGcojL/Ejld3Et620MDrD1SD9D6kKtCIWjQ7f2+EvgeC3rRWKbH370mnCflh/9m8cHSTtI0IeNEHAhsuYJrPhH2dZ+AShZeBxf3uEy7zBXMNcupAXk/f2bFq3T+e049eLP00l7h7aFg13JU3ojsL3osLt3Ob1hb+2s
 yhx2GXZG
 vcqDd8bMnJOLAjVzwzvJuZzvwm8yy35MThrzMpW+EzF42LnbKT5WW3iBAJA6Y8nOrCsUR1m8gjEWDwU6Zvn+xAJJI4xhWr5aIv62k21nkTcsSwWi5TScMKYiJR04o0z0pyVpO/NfC1YUmbwv84McFlwW51dAflH6Dta15dpbiWT2YRVzodlnJB5lYt/TqqeUC5fIXWajW4PnfLv47H2yBOQPFnh3zeiAzR/x8avmEV4nRgLlnqLTTW8dqCWk/2SKlCjAwYTNGsWhgYFxr/96/nXlL/Ai8BQ2AEFppp4eTJB57fut9cILTq7n4Za/5pyP6TGGw6FMiUcjbdEDSXLvZD8PhBoPT0Bv3vq+vjnAxJWmM2loZDArA1rtibuPScmQvY2pYIv0D6O7NicXKS0GtK6EfpME5w0KYOZr0xKhHYwUTZDb6mY3wPhO/UDzsC7J6YQ0zy9AoOJoytAT2JQjItsIhBRyfGuTRUpsyYHgrtLG5iw8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hugh and Kiryl,

Last year I suggested skipping mlocked VMAs in khugepaged [1], and one
concern back then was that some users still want THPs in mlocked VMAs.

David brought mlock up again recently. For anonymous PMD collapse, we
install the new PMD directly into the mlocked VMA, so mlock is preserved.
For file/shmem collapse, we can unmap PTEs in an mlocked VMA without
installing a PMD back into it, so memory reclaim can evict or swap out the
folio.

Instead of skipping mlocked VMAs completely, would it make sense to only
abort when we would have to unmap present PTEs in an mlocked VMA? That
leaves anonymous collapse alone, and we can still collapse an empty PTE
page table in an mlocked VMA to a PMD.

For MADV_COLLAPSE, try_collapse_pte_mapped_thp() does try to install the
PMD immediately, but it can still fail after we already cleared some or all
PTEs. Let's skip these cases for now to keep the fix simple for backporting.
We can revisit MADV_COLLAPSE separately if we make sure PMD installation
cannot fail once we start clearing PTEs.

Note that try_to_unmap() in collapse_file() can still unmap non-mlocked
mappings before hitting an mlocked VMA and aborting.

On a related note, splitting a file/shmem PMD in an mlocked VMA has the
same problem. __split_huge_pmd_locked() zaps the PMD without installing
PTEs (for instance, on a partial mprotect()), so mlock gets lost there too.
Since that is outside khugepaged, I left it out of this series to handle
separately.

[1] https://lore.kernel.org/70da1948-b0f2-f54b-e0eb-ff901e007ccc@google.com

Cheers,
Lance

Lance Yang (2):
  mm/khugepaged: fix loss of mlock in collapse_file()
  mm/khugepaged: fix loss of mlock in try_collapse_pte_mapped_thp()

 mm/khugepaged.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

-- 
2.49.0


