Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B79E5606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 13:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyQYciy9
Received: by kanga.kvack.org (Postfix)
	id BBB8C6B05B2; Thu, 24 Dec 2026 08:50:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B6CF86B05B3; Thu, 24 Dec 2026 08:50:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A5BB56B05B4; Thu, 24 Dec 2026 08:50:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 79EC36B05B2
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:50:33 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0E0661C23B3
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 13:50:33 +0000 (UTC)
X-FDA: 85579011546.21.C079F96
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 3756020006
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 13:50:31 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OyQYciy9;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798120231;
	b=QcflaPD6oqNLlhprGTk/X9PQLI/8VAXaAmKwGSyL6Ma4hEXLq+LPfaQ66iOb7RJENJzbM+
	ZH9/yw437AIjrCsUhVjillLBZa9yg39SnMXe9REnfBxiAhOgYKeS6aJQIiBuCE8g4ssPbj
	fpRSmA0o4UDTPD6ZrPEUcjrQPEWZNMI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798120231;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+XdCjpZgzQoHiE8eIt0pPMaYA+U+HLMHZfVTjmkpeNw=;
	b=wgj5Qo3js9sUnpDDUGSwFMoGVroytKna+GKXqqd5Q+ZBqmQhWuTRiCJtQP/2m49PPVWAvx
	aWvWs5hjelEJgwimJPauZzV327envO/ZFHUlfJajeKWTGHg/Pab4sLh9eZqWjjyaBPpAPw
	8pK4CGlbLHP4f8aPMmcg4xZge7qouTo=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OyQYciy9;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5D38940A99;
	Thu, 24 Dec 2026 13:50:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFB1B1F000D9;
	Thu, 24 Dec 2026 13:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798120230;
	bh=+XdCjpZgzQoHiE8eIt0pPMaYA+U+HLMHZfVTjmkpeNw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OyQYciy9m4T0OnkE+NFvXnLcVVBFyPmYfK6Wmu4db9CHzbCha4BE25sbgxGvPFHeE
	 b63zd/5KDaoyP1/IMbzM7Lf5Db1teaPClBXHeO8h2EFSrOIsSqALIWH/pfeutIWnXA
	 n+HOQHoMx8hqQT9pmrdlzeYBHGwEWjv6YDppnH5C6MXhMulY0Tpj5M8CFkfm9jPNlq
	 29cBqKIACU0D0ewsldRPeQ0ba/ogHPdZ0ax1Y4Buf7vJx4DleeQjukvu3VENlkoP0P
	 /ZYhGhj5yQXtZpZa5iyxavJPkvL8cr31bAsPYzmRSotD8/ER/L3Mbdv+Vp1mmGskOJ
	 9UGftxsgTwNpA==
Message-ID: <5f078a53-9bb3-4695-a30f-be92ec03fe11@kernel.org>
Date: Thu, 24 Dec 2026 14:50:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/migrate_device: skip migration when dst is compound
 and src is not
To: Pavee <pavee.zheng@gmail.com>, Alexandru Elisei <alexandru.elisei@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Alistair Popple <apopple@nvidia.com>, Balbir Singh <balbirs@nvidia.com>,
 Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261217-patch-fix-mm-migrate-device-compound-mismatch-v1-1-c1782910e1e7@gmail.com>
 <aykPgdxMDR4lCsHL@raptor>
 <CA+razEP3c3WyBoLzBSEWtCaX1WAkWmQ7YCnHkLVbSRhWZ4FOEw@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CA+razEP3c3WyBoLzBSEWtCaX1WAkWmQ7YCnHkLVbSRhWZ4FOEw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 3756020006
X-Rspam-User:
X-Stat-Signature: wtuo66nd8ickm16efcoxuedxzhxrqiab
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798120231-301680
X-HE-Meta: U2FsdGVkX19lKlm/+3FRn6TXIvDlZG/EFYDdrtt5DyEd8tl8/MM1XJtuWLDPUGDm6EDXLWw3D2bX1ypbTkJhLjHDKd2HcCodVakXidSig9b9V/oWx+qcbgR0aB1wD30UihlbDrMp0RHLZMyuYn9oTiuNnaP7NNDLqyLLgpIWXSVGjZ9h5hdbGu8PZwDqEgvY9k70FouNLOpkE+/gFzHdb+kXrtOft9R+t2jBZtN5Jbsv8LZj/vNEyaAt8gGVyh3/Whlee4v54Fx68OdFp5VvGZ4CvVdTl8qofA50/I9PbTLbjdgVbPtWppCThftcdCbzQw2gjKQB99FmuOegIstIMOep/2qUStcgheB8ioTlY8ucbGYnldiygeVAdWpGo525cKsUQmMxd4nkJaqGdemn6lJMXcnJDMJs0DP+ZIuBuYhQOIq0Gf6JlR0YJZ6NXItXgoi3n6XgMhWX3fZhjYn3QOKkuyNwPTik+bH6g161W3T+iOZEzGJlTiqQw9BbCA3vNkB6p5i3Ll51LoFwwPh6UhPyHXds9m8WZjkEKMe/6IAAGeAAahTwbzvmaxrzabNWFRfCc1Wnr951olO1OfIJv6yt+zCcJzFeZ9ZroFn7SO4Gf78KMuQzTMl7PqkzQDrgeDSjBvpzn8R2L4PT7505B5tgRngntOr1UEhXVNbbcoQtcVJZSM6cWSIvTWQIMjrgwS0ZEe81MPc7qR3tTVrok075F/sthrCMN06SG+Wc11xz6LkGIgKWwHKM4FOgHhqXMHQ85gVFsNkOigQoMZpJq03RiGvBLCDbtsObAYfBgu2d3ZrQeo4PlWXHlbS4VKuw0qLKwbEZSywCaG8NEyi3ll348yxlOwCbUs7zMX42uZywFlmMWXDI9D3o1v/5WBg0Tw/KQRJ1t99j9MgVYgV+USSxkeM2h8izSZ0W3bEST4kO0mD/+OroLqO0tGDvGX3r3XcW1QUmveUhiuGGZ+L
 8mk6Kxcv
 PTm1imr7/uLipNzqbT6wef6ee7ckRi27XlWd6uKhgsHun9jHCV/npCsDnQmw4d5flDsgMMPZacSHWt6N1y4QFwHGf4bHuOKn6ySWGFDvLN6t07pitrGmXgR+X1uZXLE+JFJZYq77pXpBuxdkStysl9O6CsV9nNpEPFKtmbi9WTe3fZXq63k1wWdVedP48Bg50ImMCxOc3HO0PhShixF7Dm1VzD+Zk/RmLalR2Tl3jOfslGFdhgEYsxxXGwb/V6ZgXHr7W4mscdaSYZ/r5VeF1HP0EaRQkE17Yj3+29uloEoLgjq8NCambGWcQ8tll35Xwa7glhHPP/D0ZXUvenH9QfhVJgTmsJlOYi13lUXDixbELZ1ENQPm2q15OPIDw81DgboQ3I1bkwAToLdb0A23Q9olv7l/4vWuACh9BrwFoFdHIKKk4YkJ4/0mMAeKxnZg/xpus6eYZcMp5CNSXZeBQrsXE6U1+AH+/V14tQHYw3Mo0fXuePOlLBZ2Cc7x/Filxy5IXRQnr2EdiX6ZS08EjyCHIGAkEX1sI0NwGbUvEG1r1XGY9QHWxWydO2IEnvZo0OkjEIFSK9lqrOY/7elGZzb79Ahj9IKSBhCbV8VJPyAXk/v7kqVpBxExWligpDmkylBCgxkVj4nxuNYPtbJHYJPps4YneRdLTjldksZ8e9qhSz4dpYT7um413NytZ9K74ODkJyaPGgtdZZSO2ZjjbeUE7bXEtWpUfl3n+M9Roh4iGSqI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/24/26 03:29, Pavee wrote:
> Hi Alex,
> 
> Thanks for taking a look!
> 
> On Mon, Dec 21, 2026 at 11:37:37AM +0000, Alexandru Elisei wrote:
>> I think we should skip nr = folio_nr_pages(newfolio) instead though, and
>> mark all the source pfns up to i+nr as not migrated. Can't put my finger on
>> exactly what will blow up, but it feels wrong to migrate __to__ the tail
>> pages of a compound page, but skip the head page.
> 
> Good point, but I think we're fine here: for a compound dst only the
> head entry is populated, so the tail entries are 0. They hit the
> !newpage check at the top of the loop, which clears MIGRATE_PFN_MIGRATE,
> and nothing gets migrated to the tail pages.
> 
> If a driver did fill in the tails, __migrate_device_finalize() would
> blow up anyway, since it would unlock and put the same folio for each
> entry.
> 
> So I'd lean towards keeping the one-liner, but happy to send a v2 if
> you'd still prefer clearing the whole range explicitly :)
> 
> Thanks,
> Pavee
> 
> On Mon, Dec 21, 2026 at 7:37 PM Alexandru Elisei
> <alexandru.elisei@arm.com> wrote:
>>
>> Hi,
>>
>> On Thu, Dec 17, 2026 at 10:32:28PM +0800, Pavee Zheng via B4 Relay wrote:
>>> From: Pavee Zheng <pavee.zheng@gmail.com>
>>>
>>> When __migrate_device_pages() sees a destination entry with
>>> MIGRATE_PFN_COMPOUND set and a source entry without it, it clears
>>> MIGRATE_PFN_MIGRATE to abort migration of that entry, but does not
>>> jump to the next label.
>>>
>>> Execution therefore falls through to folio_migrate_mapping() and
>>> folio_migrate_flags() with an order-0 source folio and a compound
>>> destination folio. With CONFIG_MEMCG and CONFIG_DEBUG_VM enabled,
>>> mem_cgroup_migrate() triggers
>>> VM_BUG_ON_FOLIO(folio_nr_pages(old) != folio_nr_pages(new), new).
>>
>> That looks to be the case to me.
>>
>>> Otherwise, folio_migrate_mapping() copies the anonymous mapping to the
>>> compound destination without accounting MTHP_STAT_NR_ANON and
>>> mem_cgroup_migrate() moves the single-page charge onto the compound
>>> destination while clearing the source folio's memcg_data. Because
>>> MIGRATE_PFN_MIGRATE was cleared, __migrate_device_finalize() then frees
>>> the destination folio (uncharging a full compound folio and decrementing
>>> MTHP_STAT_NR_ANON) and restores the source folio with its memcg_data
>>> cleared.
>>>
>>> This mismatch can be reached in nouveau_dmem_migrate_to_ram(), which
>>> caches order = folio_order(sfolio) before calling migrate_vma_setup().
>>> If a concurrent partial madvise(MADV_DONTNEED) splits the device-private
>>> PMD after do_huge_pmd_device_private() drops the PMD lock,
>>> migrate_vma_setup() splits the source folio and populates an order-0
>>> src entry without MIGRATE_PFN_COMPOUND, while
>>> nouveau_dmem_migrate_to_ram() still allocates a compound destination
>>> folio and sets MIGRATE_PFN_COMPOUND on dst[0].
>>>
>>> Jump to next after clearing MIGRATE_PFN_MIGRATE so the mismatched entry
>>> is skipped (with nr already 1) and __migrate_device_finalize() cleanly
>>> unlocks and puts the untouched destination folio while restoring the
>>> source folio.
>>>
>>> Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
>>> Cc: stable@vger.kernel.org
>>> Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
>>> ---
>>> This analysis and patch draft were prepared with the assistance of an AI
>>> coding assistant.
>>>
>>> Compile-tested on arm64 (Debian GCC 12.2.0, defconfig with
>>> CONFIG_ZONE_DEVICE=y, CONFIG_DEVICE_PRIVATE=y,
>>> CONFIG_TRANSPARENT_HUGEPAGE=y, CONFIG_MEMCG=y, and CONFIG_DEBUG_VM=y)
>>> via "make W=1 mm/migrate_device.o" (0 errors, 0 warnings), and checked
>>> with scripts/checkpatch.pl --strict. A full kernel build and
>>> runtime/GPU/HMM testing were not performed.
>>> ---
>>>  mm/migrate_device.c | 1 +
>>>  1 file changed, 1 insertion(+)
>>>
>>> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
>>> index b4660eeb975a..8b6396b666ec 100644
>>> --- a/mm/migrate_device.c
>>> +++ b/mm/migrate_device.c
>>> @@ -1223,6 +1223,7 @@ static void __migrate_device_pages(unsigned long *src_pfns,
>>>                               (dst_pfns[i] & MIGRATE_PFN_COMPOUND) &&
>>>                               !(src_pfns[i] & MIGRATE_PFN_COMPOUND)) {
>>>                               src_pfns[i] &= ~MIGRATE_PFN_MIGRATE;
>>> +                             goto next;
>>
>> This is definitely a logic error, because a source pfn without
>> MIGRATE_PFN_MIGRATE communicates to the caller that the pfn wasn't
>> migrated, yet the code migrates the mapping and the folio flags to the
>> destination.
>>
>> I think we should skip nr = folio_nr_pages(newfolio) instead though, and
>> mark all the source pfns up to i+nr as not migrated. Can't put my finger on
>> exactly what will blow up, but it feels wrong to migrate __to__ the tail
>> pages of a compound page, but skip the head page.
>>
>> Any thoughts here?

Note that we are in the holiday season, and non-urgent patches will be ignored
[1]. Please follow up in the new year.

[1] https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

-- 
Cheers,

David

