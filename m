Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 40A10606A323
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 08:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oaUEIbHA
Received: by kanga.kvack.org (Postfix)
	id 3C93A6B05B0; Fri, 25 Dec 2026 03:00:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 37ADB6B05B2; Fri, 25 Dec 2026 03:00:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 269CE6B05B3; Fri, 25 Dec 2026 03:00:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 005126B05B0
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 03:00:27 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5BFBF140D37
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 08:00:27 +0000 (UTC)
X-FDA: 85581758094.02.7DED2AB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 711734000F
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 08:00:25 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oaUEIbHA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798185625;
	b=YE3kEV3TjNEzFENdT6tsxM7bFD2Xt0S5YC3v1q5McFcjAuzf4t4j6lVKRoRyWV+eEZIXVX
	M9QSplsaUtaKq2vsYwnRdBftToEm5688wA9q/Hdy0nQSedWJA5u4JaoDI9CeNV3+P6UCBG
	ibBrTHRMYF4VDawN8KOzyyI4TOi8SOs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798185625;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LtI0SduO00m61x3Mfdy26UXXvsqBoB9BIabPUsnFBD0=;
	b=z7RBU/hC9V5FuuLEkQyp2VTQ1bMsJjJQXDzY42RFJM9BEa/0ttfz8IN/5+h0HFiYMd511d
	8gZR8+ropCEeZLjEKcx8pKXcKGYV3c9EJjAUtW5S/Aniyte9leR80RPRHSAZdTBpYKb5ma
	PAczd4QHvw+JWwqSK/PHPA4W2T8iS5I=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oaUEIbHA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9E8B560E44
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 08:00:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 552521F000DD
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 08:00:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798185623;
	bh=LtI0SduO00m61x3Mfdy26UXXvsqBoB9BIabPUsnFBD0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=oaUEIbHAANSA6Ovd6oP5txsJuhjbacncAxnBK7vBsKfKrOBAw8ObDpOUcf/7SHFwn
	 Sb5L+UHPtyEVx4Gz4AA2wIMCD8tfaDtnYrCOXFo5JYAF110NzRjR1R1/gA74smy61M
	 OEjKymc+8skvAKLf8U3pkG/98wqfrTrSRp13ETmxNTMWbqs08uXhKjANi3gKNXgHpg
	 nwS7wO9tfwWxTAjlv9DZa3u0PVOb3KziIrWbDFyrXfddxaoqHx1dRF9diOdnVds+E0
	 gfBix2K7mLqzZmrXBiUb/rPrEt6xQlly3g6tllZ5ox60bENrWWW+D4M8j+3HzXCIh0
	 grnpYKrcSjgNA==
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94b0803169eso325017185a.3
        for <linux-mm@kvack.org>; Fri, 25 Dec 2026 00:00:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGELJ8UwArqjKTdtFbH8V1nGhCt0yXXxjAuwAnRCbicqNq+Thj06vizxPnokX3iBS+WbZzjkiOffw==@kvack.org
X-Gm-Message-State: AB4q+uHA82S9eexLXV5zteqmMktT29hRkWFj9UYWi1Pne5KCHNUl2Swn
	KQbpCTwHgs1C2hS94itqVAFSiiVU/+xHFTmZ4T49cCmB3r+sVHjKIBzGtUrkPlbnptTpsZHX3az
	JDph3H4U4A3OYR/gO7rYcBAOQfwodO+w=
X-Received: by 2002:a05:620a:430f:b0:947:7f5e:2b63 with SMTP id
 af79cd13be357-9562b83dcccmr1608056485a.34.1798185622713; Fri, 25 Dec 2026
 00:00:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225070727.135310-1-hui.zhu@linux.dev>
In-Reply-To: <20261225070727.135310-1-hui.zhu@linux.dev>
From: Barry Song <baohua@kernel.org>
Date: Fri, 25 Dec 2026 16:00:11 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xuMS+CdY-2eem-FabfnWjzUk8MW2pQmu3onoMGywmPaA@mail.gmail.com>
X-Gm-Features: Aa3M54pmd6ShUc7JmfL5sUvOuCXuWwKD5U6te5GyyDZ8J9dqIrhtbb8Ullvb_5o
Message-ID: <CAGsJ_4xuMS+CdY-2eem-FabfnWjzUk8MW2pQmu3onoMGywmPaA@mail.gmail.com>
Subject: Re: [PATCH v2] mm/mglru: unify scan batch sizes across eviction paths
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 711734000F
X-Stat-Signature: ymxq9pwpjxz1obhehsdxfdqeukuhm964
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798185625-931163
X-HE-Meta: U2FsdGVkX18ps3+dXWr8KYn1/JC/rmZU0RMIFSO1P8BQZwpINIFhKidRHPBxiqIf3ew5YLMFIn1RVNiCoN7giSYNKByOgHL+s/K18j/jtrhQOOafCCSV2GsxyUJJd43QePvUCD8eBfZ7MRbG3CmyGxKLydXJq+V1jpTk25El+I1eM/VWyoLir7W1A4TWx+09DQmlM8j5a+y69xWLBCD65r0A9vzCFmROVnre6vYqu0QJIqAJbI+WQM/4bcxmWtwYmfFMSQpWN9mrwNN77E0ShiHfd12/zLlyDjFeHcEy80whSKSj3L9b+HcpPJBw4E/19iKToCtJRNuGZsocQ+K8Bl4qtZr2XkWif3UuDxFmp3cJrBcqXbCdPphJASmOAXdCL19P7fsolmI81rKpJjvgdG90SNb6utTSS6WVGs6O41Tx7kuJ2myAd5RP3BBmsVx6jdxAi9TdW082bZ727MJneJg7Fm/KDQpURS2WgMHmHC5snc2rie+Wbfq0BowhR7nu+VHYHFzO5wjy+J9Edkc2InXmeWSwMKJTCK644Mx3bke2U1Bw2uKpYRDUzcIYC+aFQ5s5fr/9637nyGRPVWF4dr9Dyy0nMkP2CgUWE7nzcRVX6i7xLrUe2iwu6ZLAaFPif/TGd4a3RhHvBF66FldL/sz31KRUdXk5xtHawVx4WHt7TTAeGmDWNk8WtkbKYFqiLPuQ+yn3PELuk3aVsRihbjaeLavRSUNSlPNtZmM1CqfA2Gh/0ruHii9dnol/44IBr62LEhHM9QZ5kKhy+kXoYJTV+l/HCS7ajfl1MriNaZ2WHhQYOmydE7dbixN3esWAWZwHzPIBAdEAk7iUGilO3DAXoilyktTR0dg+jww+sSn6/CffOIEurqtkZ43OKhjWmzhII40ZW/0XXAHjdMZ1BjbUevc3DxbVsnLFQSGc6S+QRefN395DNHpxKy+MT7+YN4zG61R5mwgkiFP0ENC
 3ZNtwsVu
 hPzmnzWvLxcDtcSTqk+Z3dmajq3RDvXR/7BDD1qdtMnc9c1SVUv8HOTveWJlAa8CECs23mpEHLN/F8q5zqTZbNbqOQXgAh5V1nbs/OrKEXKPA3d3INH574lS6NoPR5k+1dRiJx60AFrJ43IP3vtTp2UsDRr87g32uXvkVFI+o+KXBltdr+ZUSNok5zkSPibl+yC9YN7P1jqBGV5LQ55O0siu69wzhaUL8Qwj7iyn5m/4HfJr/Oh9gW9OfueuAhBBvngcqO43AvqHbm5+JTl3bJqOxr/2THmk8nPiNSf0z3V2P2AwnxsWpqsCant4rI5Td/qC8SAF8wW4nbzKu9boThoWpDutLWFNxRkI1glxntRYtEZq/c4Y69afIySfDj2nDuYWbD9ZyweYyZCP5vbozpJRuR1TzeOVDrFJRC+8GkYAbJrb66SEojwjOhJwYb1Te73ufmLr7VOpEM4Sp9r9ikuRBeyPouB7AxBSGZw77kObXXybXxE+tVna4z0fJZpP2RtsE9WyhP8UCqjPA4zudLFA0TxELjPtMzC7QYHyADYpNWb/2mTQ5Senst645n1r9HeCp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 3:07=E2=80=AFPM Hui Zhu <hui.zhu@linux.dev> wrote:
>
> From: Hui Zhu <zhuhui@kylinos.cn>
>
> run_eviction() passed MAX_LRU_BATCH (4096 pages) to evict_folio_lists()
> while try_to_shrink_lruvec() passed MIN_LRU_BATCH (64 pages).  Since
> scan_folios() already caps isolation at MIN_LRU_BATCH internally, the
> larger value does not isolate more pages - it only extends the scanning
> phase under lruvec_lock_irq() when most folios are sorted rather than
> isolated, keeping interrupts disabled for up to 4096 iterations instead
> of 64.
>
> Drop the max_batch parameter and hardcode MIN_LRU_BATCH inside
> evict_folio_lists() so both paths share the same batch limit.  The outer
> while loop in run_eviction() iterates until nr_to_reclaim is satisfied,
> so total reclaim throughput is unchanged.
>
> Suggested-by: Barry Song <baohua@kernel.org>
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
> ---

Sashiko raised a concern about calling lruvec_evictable_size() and
lru_gen_balance_scan() for each small batch. It also suggests that
the batch size might be too small, but we already use the same batch
size in the normal reclaim path.

On the other hand, reducing the batch size also helps shorten the
LRU lock hold time and potentially reduce lock contention.

Given that this is a debugfs interface, I don't think we need to
over-engineer it.

Reviewed-by: Barry Song <baohua@kernel.org>

