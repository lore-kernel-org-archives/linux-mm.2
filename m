Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4FF6D606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 13:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEFPACDg
Received: by kanga.kvack.org (Postfix)
	id 091006B00EF; Thu, 24 Dec 2026 08:46:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 019806B05B0; Thu, 24 Dec 2026 08:46:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E23FE6B05B2; Thu, 24 Dec 2026 08:46:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 781746B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:46:42 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D5D35401AE
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 13:46:41 +0000 (UTC)
X-FDA: 85579001802.02.3A70EE0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id E04C2C000B
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 13:46:39 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DEFPACDg;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798120000;
	b=b1YhhQl+IjO/fY6lHTPypmUwIX6NUG6g23uKhdUc6ULmv0sYuOfeP/ubogUQLa5ijbq5jM
	PEzoAWQWuPGiNO7iD1d7rw1I7jTJKq9zCNSfRdMpL2WJculHIjfa8qksWLfdD6QVVzvzeg
	hefOgPYsu7gNyNNIL3W9zJm4b1213II=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798120000;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SzAmbG7b9dhqdHXq4GwoNso0Q0PmFhbUTUMiBQoVx+k=;
	b=2ydUS6jYhRUoplkOVHEqlyhjoj8R5V5FEBj7fKKwSgzcgmjljCRUIXnxD6tdl//6Fsozck
	xzSoI1AHhznN+jQS8DXbOcUPhun9Ft+wlOPAavAT47/0O8yA9mQZUUOEMkf3act9aWD8zp
	UhOtA6+NAL7DhafcL+ZvRnDmwIJCeMY=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DEFPACDg;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 11D1A43401;
	Thu, 24 Dec 2026 13:46:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CC141F000D9;
	Thu, 24 Dec 2026 13:46:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798119999;
	bh=SzAmbG7b9dhqdHXq4GwoNso0Q0PmFhbUTUMiBQoVx+k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DEFPACDgeEpqaptscXM0ty1dlTeK4RimfMU/D0T5JZSGV5wkHSIH/VWLvTu0W8dpV
	 a+pFFXhzIK6PRgerRUtLdqAQ8uxyadzVF56QynW2gau4JElncdNcS+Gst2EUT4ROJs
	 DTwuGaoKG2MKcenPZ/lYj11EQGcdyJoct3Qb0mxS1dEzA2s9MZtPrdhxtxdqrF7UxP
	 xDMUC+NO6xrgiqK28PfXH6bbcihyraMde8j7AW5XARuzld6dOUGARni0asiboQHHkO
	 cJR3AtvIqZsE0li2fybgxC778oD6ZpwPwLOxNg2kJ1CnufdPyC5y4NAcHbzYuERz/5
	 TENPHouaZrCuQ==
Message-ID: <c40b4150-b50f-46b4-ae7a-eaca0110abc7@kernel.org>
Date: Thu, 24 Dec 2026 14:46:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memory_hotplug: handle hwpoisoned large folios in
 do_migrate_range()
To: Ziheng Zhang <zyhengzhang@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>, Oscar Salvador <osalvador@suse.de>
Cc: Zi Yan <ziy@nvidia.com>, Jinjiang Tu <tujinjiang@huawei.com>,
 Miaohe Lin <linmiaohe@huawei.com>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org,
 Ziheng Zhang <zyhengzhang@tencent.com>
References: <20261224110420.1256975-1-zyhengzhang@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261224110420.1256975-1-zyhengzhang@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E04C2C000B
X-Stat-Signature: ys4ss3g8izenxcinbbe38d15sn7ykdkg
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798119999-80770
X-HE-Meta: U2FsdGVkX1+Prjz999ZP/22YRiZR2r9ktXMUPPDo+PFuLADfFce/n370VqCHy+VNoM+487S6makdy8edwvnNPVF/7mFZoFzI5CyJuu2rEXg+qxLREF69Bjp7ih7LqxEZI0J8qgGEEoaL0dPoZwImMUUvHBg6HkxgGl9IeUjbXm8i/Q1pq09+grMW7c2rJCrzIB5609BO9j246QrEUSkxtfhJGhmNPcdNLW52yhvh4CFSPzDSHwgY43GvzhgkzjBa2S8818AO+HsKSqpcx2CrGKiJbChNG7DDUihqucW2wdAnR9rkPcBPQvl7eHz5MpRMHgrZSZebiPxoyjN59D2gErmbPcJi7MbdpFAOLbbxlPNm299lwF/htNOrN/79GtKVmUtMiManMxjazj/IwkswIRGSxUlGrW6RwtPs3O+v/4XVsT2w+G/fg//+TKaXBjXPOAHOCgN8U02qnO10jD3ncLwCov7mJgYRIkMUQcjOuEekLo0zcLkOyYmJ9h4eNv2h1zK9I5lvCXgaV9vVco8xQxKQhPcotRumARVz1UXKvOYH6fYN+ZyvoQugxPA0xeNbE6rJY29PcP7aPu7R7iFz960MjgvAe7lUiZlLC/fIdNaBFPEfuoS4ChNREBjEhxOwdDkv5DWjAGhyCgyGLeMt6lCl6/bJWVqk4friz24gFVPehC2UIFM+YC/nyhMOMfrB5fnujE3gfDn1LHsPmmwZhluTNORbb7D+OEsK3PGrAhFRjAhA5DbozF8jIzNK222DugOIaMPNi5EF1oRQHxUOs407oyXEEUAMcC+b+gZTU7i8nC5+F8KvdxilTe2Rb1V9e/gYrZEoW71gmVVra7ckvjMHsrJHWzdoOVuue1wOIfeLLdKgWWPssOeJ2BNIH3tYnZuwdktXIS35HVLJ50vwrCvJ59AnLEMMVK14lWyel5CUBU5+s03b3LiVk+Cigj23VNpbGd+7g6py+JD8EyO
 jTAA7KQq
 QqsBhyprL0qJGawKrzoRV/es5mOVizJick8VZtVoyTxQy23IcOlgg1jjmcdDKHhbqAZoVjMG2YHPwHYbPad8tAhW6U9wHTugc2pgcoYhM4bXujB2gT3bK/YrBVi8y6yEPZ8gMzXdUY210M/z2JfFtxlGaV09guGqyaMM8MH3Jigmuu8cfLCoMpO7ba7cItYJaMmlXwjBNh6YI7flxYqU21XGLE0AQoScFh3OtMHBpFxoh1omhkuoi/Cmi66Lxv4gn2N/Od/9ph9RIOK+qj98/uA7xsUiYrqDbnERwhbS7RqafM2AkzAWdpJbb2z9eWCuT/oS0IwKZNEXr3SCjsVAfvFkauGCw/bS/8VNV7RMmc/EafZPE60E1i+5aQJGCMNdz42qXKbRmw9yBFZFpXbR2ACgY0TVJKlnIwBFthCJvoKWn8dRy2BTOYkBZk+XUj8yzEGb2PTYTaOyHwQPSZDtnJZpXECs0H4fVNkjFe/FBBBGI0g7pKQOqAYhdFLFE3dyEAE/6TGUfenbD1XUOsOfhvb6U7zcGRtM9nV+wA1zJpAtvxJPeMWYcrPEJ4IOT3ITwT1+R5W0fHX3ipjGuMyJV0zFhyzGiTr2q3br/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/24/26 12:04, Ziheng Zhang wrote:
> From: Ziheng Zhang <zyhengzhang@tencent.com>
> 
> Commit 397f6d14f9c3 ("mm/memory_hotplug: fix hwpoisoned large folio
> handling in do_migrate_range()") avoided passing large non-hugetlb
> folios to unmap_poisoned_folio() by skipping them. When memory_failure()
> cannot split a large folio to order-0, it exits at MF_MSG_UNSPLIT_THP
> with PG_has_hwpoisoned and PG_lru still set. A later offline_pages()
> then loops forever on the same PFN because scan_movable_pages() keeps
> picking it up via PageLRU() and do_migrate_range() skips it. This is
> easy to hit with a THP that was transiently pinned (e.g., via vmsplice)
> during memory_failure(), or with a large block size filesystem like XFS
> where mapping_min_folio_order() > 0 prevents splitting to order-0 even
> without pins.
> 
> For pure anonymous large folios, try-lock and split to order-0 with
> split_folio() as suggested in [1]. On the next pass, healthy subpages
> migrate and the poisoned subpage goes through the existing order-0
> hwpoison path, leaving no page-table mappings or cache references. Check
> folio_expected_ref_count() + 1 first so a transient pin retries without
> repeatedly unmapping and remapping the folio in
> __folio_freeze_split_anon().
> 
> For file-backed or swapcache large folios, log the folio and return
> -EBUSY instead of spinning. Folios with min_order_for_split() > 0 cannot
> be split to order-0, and even when min_order_for_split() == 0,
> memory_failure() returned before removing the folio from the page or
> swap cache (shmem and dirty swapcache keep poisoned folios cached via
> MF_DELAYED anyway). Splitting them here would leave a poisoned order-0
> folio in the cache while offline skips it, allowing
> remove_pfn_range_from_zone() or memory removal to poison or free a live
> struct page. Pre-existing order-0 MF_DELAYED folios (such as order-0
> shmem) have the same cache-lifetime issue, which is out of scope here.
> 
> That earlier commit avoided aborting offlining so a concurrent
> memory_failure() would not fail an offline. Because memory_failure()
> sets PG_has_hwpoisoned before taking folio_lock(), do_migrate_range()
> can still win folio_trylock() on a file-backed or swapcache folio in
> that window and return -EBUSY once; retrying the offline succeeds. Once
> a folio has actually exited at MF_MSG_UNSPLIT_THP, failing with -EBUSY
> avoids hanging sysfs offline, ACPI hot-remove, or virtio-mem unplug, and
> offlining works again after the file is truncated or unlinked.
> 
> Fixes: 397f6d14f9c3 ("mm/memory_hotplug: fix hwpoisoned large folio handling in do_migrate_range()")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/linux-mm/8c9719f0-c072-40bb-b7f6-6f2cc41a31dc@redhat.com/ [1]
> Signed-off-by: Ziheng Zhang <zyhengzhang@tencent.com>
> ---
> Tested on next-20261221 (LOCKDEP + DEBUG_VM) in QEMU: unpinned anon THP
> splits and offlines; transiently pinned anon THP retries without split
> churn and offlines once unpinned; XFS 16K LBS and tmpfs huge=always both
> return -EBUSY while cached (tmpfs pread returns -EIO) and tmpfs offlines
> after unlink.
> 
> Disclosure: An LLM coding assistant helped analyze the code paths and
> draft the patch/changelog. All code changes and patch details were
> reviewed and verified by the author.

Take a look at your (LLM's) do_migrate_range() changes and how they create a
schloppy mess. No thanks.

In any case, this is not urgent and will be ignored:

https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

-- 
Cheers,

David

