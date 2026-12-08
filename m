Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AC12A606A334
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 18:12:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g3G2ObIp
Received: by kanga.kvack.org (Postfix)
	id BF0806B05B0; Tue,  8 Dec 2026 13:12:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA1756B05B3; Tue,  8 Dec 2026 13:12:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A42196B05B4; Tue,  8 Dec 2026 13:12:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 813016B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:12:24 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 16F84A6413
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:12:24 +0000 (UTC)
X-FDA: 85521610608.27.9AA3335
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 52B574000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:12:22 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g3G2ObIp;
	spf=pass (imf11.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796753542;
	b=ixN1hIFTevT5Lc6GPFQnWZ2abgVXxwkyU52QsxV1TUt7LVYT36Zni+pzqCvgy2nkrcMkDs
	r/QLOos2ZHcTiJJ6KlYtk0X+QDAJzGFEq9WbXVNzFdUgXKRNctSTjx+R8/SUtWFfQLxoT9
	1ysfScR8Z01jd4RNPaR8GFWU5FEpnwA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796753542;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bmDshwDZtYt50JkCHqxIgc1CFTkoZxXx+sv2pjumRKM=;
	b=nNoxXN7XkKvxKQaSzfUaEc2TZLtKL3fQPq0df/tSLgRt1WzPagxChGsqXQcBS5ROMG5AvO
	K10XqED7NCjPjc795xYVIJUGpXKiFWT+j/uEDvZvqZ+ijmOloHoGfREGv7goEQOSvq2CHN
	ZreE6MynBAbbaWQW6TTRMe9U5fmr37E=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g3G2ObIp;
	spf=pass (imf11.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D1CDF618C9;
	Tue,  8 Dec 2026 18:12:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3C321F0092B;
	Tue,  8 Dec 2026 18:12:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753541;
	bh=bmDshwDZtYt50JkCHqxIgc1CFTkoZxXx+sv2pjumRKM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=g3G2ObIphW2qK8FgRUwwYFaQpO1/eWYDzlZDwLtWNCOyyCqqySHiZJB87KDxTWi5E
	 +n+PVkG1kCpaABg2sdoUEiMYeERBvVyXUAAjnCl4GW0Yjy/qpZewgnhz68UPn1i+V7
	 hEC4fgFdZpoVR3hd4EDgPpPXbTLl5o7/4hmYI8UvtHu5sYbpap35eTMUMLM4TudWR9
	 x8r56hrwgGuQ3IVjndm10nq2VW0rjZ0BTc87CcHRZXHSzyyIsSaB+8IyuZXrA9ZhAx
	 VUomM+AgMdA+q43fo9AYyWE1ofwvOsZ4US59jU4iOZaoNjbR1i3FAvMzoiSekYdp4S
	 4/cdn49zlvB9Q==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Tue, 08 Dec 2026 19:12:01 +0100
Subject: [PATCH 1/4] mm, page_alloc: use ac.highest_zoneidx in bulk alloc
 watermark check
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-page_alloc-sashiko-fixes-v1-1-ee7f3bb197d4@kernel.org>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
In-Reply-To: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
To: Alexander Lobakin <alobakin@pm.me>, 
 Mel Gorman <mgorman@techsingularity.net>, 
 "David Hildenbrand (Red Hat)" <david@kernel.org>, 
 David Rientjes <rientjes@google.com>, Gregory Price <gourry@gourry.net>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Usama Arif <usamaarif642@gmail.com>
Cc: "Harry Yoo (Meta)" <harry@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 52B574000C
X-Rspam-User:
X-Stat-Signature: nmu1k4qtsmywgtgapig9dyurii5gqfbo
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796753542-112179
X-HE-Meta: U2FsdGVkX18lH49yu+8woUjsOwfOOdIvm8VuIyvTKqgtUfGYXCLK3TLXIxxZtZG0vW6Qm6qGcxT4FLU/iv8GpcucKv+9KRmZlA1703Nuogxanzdn3qtSmt516QCxvhK1uV/fEEbdotjTLs/gv4nLlxxbopq06XQs3ZAPTsQo2RK9Ig5yNYZdv/foSG+xdnGV+qkCHbPa24ruckxOhIlIrscl1JwWGYbfFjBSJZIWtfJuetmEFZyooLx4IsiNg55YY7AecXTV8PVSqa+50abY4V/MgXHNFN4FdWBX+SDWwXmio28C2nAi2FG3D9j1/kDXCaYq6liwO20b66tDshq1IcrHuYXRPOELMRt32UH6/iwXasrwRztMjA3IZFcbK8C25lJjd09p/JEWoAYbp3qnlP8/IwD+IskI5umLJGuWu/a1T61Db6U1w5XbLxriIC8hyTK9W3qHMVoWL1L3KuZqLI6zFAMuoGiF8DR/k+DEy2+Q1DOniP1l8FneXx44MEa9z7/fbE+e+01CXNBMx7etH2hpYC+DqUINge/Z4qAC3e0zRop8cW/8BC5PI8y+mReTRF3kYQH0eNGjY4yYrtWfA0Bse2RkuhpZ1NLkew5uF3ex5wzLLoAoOEzXz1sN+WhzweFwx/PGVGtvxkVxooA/DMpxG8yELLFp4R+B6XC3cplfYFPHdlaKs9PV91nRsedQ5KRZUUljOV54VWJhVYs9jadUPPbwjnOsJnrkv/SUK6R+y/oOu//tfkH6PCXhwzRp2xjJj9HASXFJuBZRD1qIi2zJiVNi6BaOH9/cZ7NvvSaJy0FwZ7TmdvHhbFfrx0GzTIytkX6EP8Ye6aVfAhQn1HdKq41vuzQA/oz7RFw0UjD39C0zIXbbFvd2u7qKRLDEuJmki8+6KWDFIP51k4uF9ULQCrUsXza4DaglIiYqLop6M3tq4avutjmGGj+rRSYrjCDwTrZ3YHTpG8JASHM
 N989KLqh
 d1DLzmKK15uj9HKrfEa9mzlsbFAVlGOqOHrIJDeykpP/VJVs/zyD6mmaev62OKIjnL8GTjiI9WciycdMpHLE5mjJdevX+IPj+w+3y+2G92BovAFDZ+3VJESVW/TF4JsGtp5LgHQx/x3QhA6ZQWM/EhV3ex0e8SnTv3iVbgof4qF5hhT999gJIZiGmpF8eKmHV98ABpwaJ1+SPoQBk1vjvi3gRvndn99XqJqKjlaOsYZ1KfGuUn1tgxuFZENPGkZuB9hHrCPvu1vyFRjsLbp8CulkI7qKAgjnn8PdRFpfhoOOtJHGieL5+O7qUcPh2cz2OsXm6m4FKba6F2mZPxp2wYCOTcSscX48WQC2zRk29BXfBPtajFdHRzIjvCX6cUi0URRvXnZUKqLI0BwXmf5Nc5g0BMN7HZ9d6jNB0z4ZByEfI76R1uQKwy3ePO1NtADNr3GS11biZhMhOyALaQDPAnCN/ilMYgLDciakKyBt9WdfRBFB3wA95xsnhr+G2gsxL5qmVOH5iqMVXb6GCVHln9Unvf4JNlhfMh8Vri1zcXVRiqt9uRibsfAMx3ICb8VXQD/Pgc4Y+cln8Pis=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The watermark check in alloc_pages_bulk_noprof() uses preferred zone
idx, which might be different from the requested zone idx. Sashiko
claimed this defeats the lowmem_reserve protection. That claim is wrong
because we don't actually iterate over nodes, and for the node we check
the preferred and highest idx will yield the same lowmem_reserve value,
as there are no populated zones between them.

It was the non-bulk page allocation which had this problem and which
was fixed by 3334a45eb9e2 ("mm/page_alloc: use ac->high_zoneidx for
classzone_idx").

Change it thus only for consistency, a bit simpler code and to prevent
future issues in case we decide to visit all nodes one day.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-d5d47ae9-75c8-4360-b07f-3f3b3e0d53bc
Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
 mm/page_alloc.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index a5480f49c69c..aa905f8e4889 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5251,8 +5251,7 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 		cond_accept_memory(zone, 0, alloc_flags);
 retry_this_zone:
 		mark = wmark_pages(zone, alloc_flags & ALLOC_WMARK_MASK) + nr_pages - nr_populated;
-		if (zone_watermark_fast(zone, 0,  mark,
-				zonelist_zone_idx(ac.preferred_zoneref),
+		if (zone_watermark_fast(zone, 0,  mark, ac.highest_zoneidx,
 				alloc_flags, gfp)) {
 			break;
 		}

-- 
2.56.1


