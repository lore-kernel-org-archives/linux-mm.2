Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36C0F606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:22:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kWR1A6gM
Received: by kanga.kvack.org (Postfix)
	id 20E3C6B05B1; Sun,  6 Dec 2026 23:22:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E5676B05B2; Sun,  6 Dec 2026 23:22:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 122D56B05B3; Sun,  6 Dec 2026 23:22:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B958B6B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:22:19 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E96FBA8545
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:22:18 +0000 (UTC)
X-FDA: 85515889956.28.E98269D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 4D79FC0005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:22:17 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kWR1A6gM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796617337;
	b=hbyM4gl9pQSGq/Miq9m6JzExd+EQ5rdIpFSgchbXNxb+N7rv4gEBdOH96wOrnnRKCaO086
	AUqevTOZr3kpA0NVhgm+OpaypkMRfaRlmgk8nsHq3B93I3HnD3UE8025hW4K+K2dCfXF7t
	u7XCdS6uykNqBbmGfGXgt8PiEMR5hng=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796617337;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=X8rPVGgX425a3maECueewp7PPQFCchvRv9oy3cPfsX4=;
	b=s7r+dTIMFocqIVzXwi7pTqlMFDP87HU/svVgdYb215ebmN3QnZsP0LzWz9bGpm9LlzWnnC
	D1T0A7MQTj3cNfyQ5V1rQo85xZjb8qSOPnDduCFpEArI7kvkk9KiKlYouZ5xeUgk+vbl+7
	oFIrlnF5UIcnSI/Q69Fise3BAje/RfM=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kWR1A6gM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D365940497;
	Mon,  7 Dec 2026 04:22:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18C541F0093B;
	Mon,  7 Dec 2026 04:22:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617335;
	bh=X8rPVGgX425a3maECueewp7PPQFCchvRv9oy3cPfsX4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kWR1A6gMKIsRR1GqPOUGuNn3hp59FcHpVwwcnG+m0U2yGVBzkNnniCv720wuWDJxF
	 Aj+6Jo2Wx/CZidHN1+PddzszEoBLQDB+z5d9qwH0cKiCRp5RQDqQo0fTFdIo6nub03
	 FnI82aX3rq/5bHkrBoGqpiLKWnai9at47TPYJZBJ5oukUqu8tlVbYiPFkKpb0UMvdS
	 p+Ga4kuT1nBF3SdDx48M0vO65dcl7/Spa0Q9KK9w79DTY+gxhSYbFO4eidJGVhEM/I
	 dQk1cS5bqdoYx8Yk7n9NFgkpnQQpUmet6iGXGlNbWxdn5rkrn8sra7/PmoARgkSqD5
	 1+kOziOjWSTnQ==
Message-ID: <sashiko-outbox-253261@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/mincore: check each page's own swap slot in a large
 shmem entry
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Zhengyang" <hang.zhengyang1010@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Lorenzo Stoakes" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Pedro Falcato" <pfalcato@suse.de>, "David
 Hildenbrand" <david@kernel.org>, "Jann Horn" <jannh@google.com>, "Hugh
 Dickins" <hughd@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Kairui
 Song" <kasong@tencent.com>, "Kefeng Wang" <wangkefeng.wang@huawei.com>, "Usama
 Arif" <usama.arif@linux.dev>, linux-mm@kvack.org
In-Reply-To: <20261206042154.2023282-1-hang.zhengyang1010@gmail.com>
References: <20261206042154.2023282-1-hang.zhengyang1010@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:22:14 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4D79FC0005
X-Stat-Signature: wuoh6up365sk4mt5ird99x6aoahy915o
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796617337-339045
X-HE-Meta: U2FsdGVkX1+WeiMYFWwGmSZy6h+8h+NMT9kTaZeb/BPBJ3DMSg+hl2l3BEmczcYQw4/v/LJJ32DFX+fGXQQ8kDa05+p6Bv4XOTsAVDUtfVlsjXLk8gKCinoayuQhrrIfA1BtThZ6BVWvIgoXvwHb/iAnZjQM/OJ/8jDOybHGKmJYM2k0/NGx3B4Hf8DDtPmT1RTLNAFhJ+ioKKz3AWP4cMbG+sjxN5FNroU7dwiEziWuYYIPWBow45+GO504kXPX/58X6wootk14vnQT4/82ZRCyzTNry4CKiimMyJzEYMH1zT8DDyc6ezDa62yP2Xb/0yTZi/086HfvKzTcU0VkYu+DPpiNQFSX8gbWyPH6LInQRb6Ge9ScZjZ4MWZNIUWc8T2kgp6HNDhSOMONpOUV8VtkT/dyuBIB6BzwCH377Q2eAiEIM/upxvXA8a2uosRLSeu+S6uN0dNCjehKtVTId60L1S8eo6n+ijl6iVyYNeIVn0TEV5xTh/9XDhq02vKvXkN5qWJYjaOZ+Bf9r7WsxKHmfu5f4aavpAh/GQ6/SLE71pnqnC9tamgtRhCWXfKD/o6V5zjPpdKgkivZO1fyiXLOhrcBNOtUJUwzbs2rKf14g1GHrAUrxrQsuu5LqGcOsL2/XCUe4HeJKCefxYELoXSgwA0xj7vIOHLqv7Jw/91aWmzYReraVDlgenlCZkLGh4vnh/S7NYDaXJpBbiczBLZX8R3cgR4Hy3K1rM/iIIZbhLxW+khkPccaNMTudahZt02+gYdoW09Cbh4PwLCL0RagW6NLA3abdW0yUYIdFVdaRrkDMmwS0dsMM0mq7PobIv/q4+jLdWXJ8PHzA8+F+rerQylU/fdex2RJZHvhbMX45a0bCg/MpwU4tRhbsEGxaR7OG8qoaQbUAgKNFXCYCU6hEAGTNAM60mCYkP7jN6343CaUtYhPGiEIcjzruFmTBnmbaYW+KtHdBr/Kn1S
 xUPLK+hs
 0Gw2Ekb55lAx07uJueeWXrg6qABJUIPUDPrbJ2SASjldOukHQmge7bGf3+s1t14b0xXVGU7K/bevM+ngnvmv9dFJ16h6DrfdME1ZAmq46/ydaYkeCHyyCflFipJaTiZXkwZltyyRJUutvgh4hE3Bx9TGy6aIhdKZ1ohIr/fa/rcS5f3edWBuB0ORqdcYMlSxmUbt7Fw4P3epi10/hrz8P/1hHuU6tHzNhZ2sIldRy8I5qNXoihDVj3aClOz+AphubZ8cm+He5wBQq2JYwF4LR5NGOLZp88Pn+yarYEUPHvttBLdtwhFwwRSWB1V7XMh4tVtLhfK8XyH8B5Q/xTRXsRDdOVKGckH2aOld2WC41rmIxe2BuuYkDbHgI5XqBEZ+Ual+34nPYUcW4vJTwil6RIZFf6Q/ismMkiLPTzfBmH55iPp//1NpOncj9tPnYnXwP3k6jltRnNAbPZNdzC1wnc4T2t4tr2ou+MlNn2R/+KEWhQ2U8uX1Rss4lRFK/SOq1zA4fDxRF46k1A4ZzdMB1EJIQnU0pJDmReAaqhQGFPhD+kTviWzB216kjEDs84ZVICdem8f3BvQ4ebx0l3ZBkfAhuUpDlH5LSNYMuEGpFlSYygnRJu4GMBB1IyGK0cgK7j6RlpGJbvervEUZy7WXurBKoAjHzhg1TYZzUXeVOLtfknFMGo8rxYtlHVBM9O4/AE2tUcMm9zhc74JYdsNWGmn4JET0u2dtWgPR1altjoHvIg9bkBGgCJ9eFVEGMo6KSuHJRcDvlaG4SoT7yzuj287RLtwL7lnUuRf9Xkeo9iCsLNqfweu3lGPoZPRpPuE/soHyhPf9RQIHOfNNAcZPWUbRMy8FQRRk7zZBLk5CXpgYOGAYoJy/KBfwrd8AkbVd2GjOHIAuPDJ8hod4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm/mincore: TOCTOU base-slot fallback and double walk in
  mincore_page()
- [Medium] mm/mincore: lockless xas_get_order() race fabricates bogus
  swap offsets
- [Low] mm: redundant second XArray walk in mincore_page() for
  swapped-out shmem
--

commit 921cc3e1255e0cbd6771bb4837f5808310f81db8
Author: Hang Zhengyang <hang.zhengyang1010@gmail.com>

mm/mincore: check each page's own swap slot in a large shmem entry

This commit adds mincore_shmem_entry() to look up the order of a large
shmem swap entry in mapping->i_pages and offset the swap slot by the
page's position within the entry before checking the swap cache.

> diff --git a/mm/mincore.c b/mm/mincore.c
> index 0fe50f8a7e629..2490789900711 100644
> --- a/mm/mincore.c
> +++ b/mm/mincore.c
> @@ -85,6 +85,36 @@ static unsigned char mincore_swap(swp_entry_t entry, b=
ool shmem)
>  	return present;
>  }
> =20
> +/*
> + * A large shmem swap entry holds the swap slot of its first index. If t=
he
> + * entry at @index is still @radswap, return the slot of @index in it;
> + * otherwise return the slot @radswap holds.
> + */
> +static swp_entry_t mincore_shmem_entry(struct address_space *mapping,
> +				       pgoff_t index, void *radswap)
> +{
> +	swp_entry_t entry =3D radix_to_swp_entry(radswap);
> +	XA_STATE(xas, &mapping->i_pages, index);
> +	int order =3D 0;
> +	void *cur;
> +
> +	if (!softleaf_is_swap(entry))
> +		return entry;
> +
> +	rcu_read_lock();
> +	do {
> +		cur =3D xas_load(&xas);
> +		if (cur =3D=3D radswap)
> +			order =3D xas_get_order(&xas);
> +	} while (xas_retry(&xas, cur));
> +	rcu_read_unlock();
> +
> +	if (order)
> +		entry =3D swp_entry(swp_type(entry), swp_offset(entry) +
> +				  index - round_down(index, 1 << order));
> +	return entry;
> +}

[Severity: Medium]
Can calling xas_get_order() locklessly under rcu_read_lock() without
revalidating the slot fabricate a bogus swap offset?

xas_get_order() walks forward from xas->xa_offset checking only
xa_is_sibling(), without verifying that xas->xa_offset still holds radswap
or owns those siblings.  For an order-0 swap entry S at slot 15 of a leaf
xa_node, a concurrent hole punch and order-5 fault can overwrite it:

CPU0                                CPU1
mincore_shmem_entry(..., 15, S)
  rcu_read_lock()
  xas_load(&xas) =3D=3D S
                                    fallocate(FALLOC_FL_PUNCH_HOLE)
                                    shmem_add_to_page_cache() (order 5)
                                      xas_store()
                                        slots[1..31] =3D xa_mk_sibling(0)
  xas_get_order(&xas) -> 5          <-- reads siblings from slot 16..31
  swp_offset(S) + 15                <-- bogus swap offset

If the fabricated offset reaches si->max, get_swap_device() logs a
spurious "Bad swap offset entry" error; otherwise swap_cache_get_folio()
probes an unrelated swap slot belonging to another file or user.

Conversely, a concurrent shmem_split_large_entry() via xas_try_split()
rewrites sibling slots in reverse order, which can truncate order and
query the wrong sub-slot.

Revalidating with smp_rmb() and xas_reload(&xas) =3D=3D radswap after
xas_get_order() and checking that the order covers index from
xas.xa_offset, or taking xa_lock, would prevent both races.

[ ... ]

> @@ -109,7 +139,8 @@ static unsigned char mincore_page(struct address_spac=
e *mapping, pgoff_t index)
>  	if (xa_is_value(folio)) {
>  		if (!shmem_mapping(mapping))
>  			return 0;
> -		return mincore_swap(radix_to_swp_entry(folio), true);
> +		return mincore_swap(mincore_shmem_entry(mapping, index, folio),
> +				    true);
>  	}

[Severity: Medium]
If the large swap entry is split between filemap_get_entry() and
mincore_shmem_entry(), does the fallback to radswap re-introduce the false
residency bug?

Suppose a large shmem swap entry at [0..511] holds base slot S0, where S0
is in the swap cache (after MADV_WILLNEED) while page 255's slot is not:

CPU0                                CPU1
mincore_page(mapping, 255)
  filemap_get_entry() -> S0
                                    shmem_split_large_entry()
                                      stores S0 + 255 at index 255
  mincore_shmem_entry(..., 255, S0)
    xas_load(&xas) -> S0 + 255
    cur !=3D radswap, order stays 0   <-- falls back to S0
  mincore_swap(S0, true) -> 1       <-- reports page 255 resident

Because cur no longer matches radswap, mincore_shmem_entry() returns S0
(page 0's slot) instead of page 255's slot, so mincore() reports a
non-resident page as resident.  Doing a single lookup in mincore_page(),
or retrying from the current entry on mismatch instead of falling back to
radswap, would avoid this window.

[Severity: Low]
Does calling mincore_shmem_entry() after filemap_get_entry() perform a
redundant second XArray walk on every swapped-out shmem page?

filemap_get_entry() already walks mapping->i_pages under rcu_read_lock()
before discarding xa_state.  Repeating the lookup in mincore_shmem_entry()
doubles XArray walks for every swapped-out shmem page (including order-0
and !CONFIG_XARRAY_MULTI) and extends ptl hold time in mincore_pte_range().

Reading the order during a single XArray lookup in mincore_page() (or via
a filemap_get_entry() helper that returns the order while xas is
positioned) would avoid the extra walk.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206042154.2023=
282-1-hang.zhengyang1010@gmail.com?part=3D1

