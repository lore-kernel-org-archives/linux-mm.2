Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87850606A6B9
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=alVvEtJF
Received: by kanga.kvack.org (Postfix)
	id ADF2A6B05B3; Fri,  4 Dec 2026 23:01:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AB7756B05B4; Fri,  4 Dec 2026 23:01:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9CD5E6B05B6; Fri,  4 Dec 2026 23:01:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7CC316B05B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:01:14 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 11619120139
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:01:14 +0000 (UTC)
X-FDA: 85508579268.12.22AD107
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 63C5D160010
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:01:12 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=alVvEtJF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796443272;
	b=8ZLfQv1Wlh1tM3krtsLw18STETdFcav7BXJUfywVCAa7Hp0Rcn7a+Blhh9HJmyEhcEMKfy
	T8R/lY2/fM3IqFVCyfIgb4C2Ohujq06oixybIyIx8dbtpllF0eYS8g8hmRB4XVUPXWuuGo
	8ME7NhmuNvjwSB6YAX/XGOdEeCjsLiU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796443272;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZTFQEscq++FtH3LrBg8YNGqy4STUeCM6ze1UKaUPwHI=;
	b=Ts5Skrp+2Mw1hdprwU4Hhaluh5GaUFi0o7TX4/qmKKMqYMZpxJ5lMQtLbjHO8+1lNXIH18
	3bQEdZuJAgQkxdfZ4UhJ/vbRfXYNPaXKAXGdY4jKpg0Xty4vX2dNo/ksVSOGp7z/VSIlNy
	RLMaoytu0dosL1mcZCigjW1MZ5YcsVI=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=alVvEtJF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8FEA2449F1;
	Sat,  5 Dec 2026 04:01:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEE771F0092B;
	Sat,  5 Dec 2026 04:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443271;
	bh=ZTFQEscq++FtH3LrBg8YNGqy4STUeCM6ze1UKaUPwHI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=alVvEtJFg+DkDwpGD5ACpM6izMpFeQJhmSTqwz1ULOpL3RqvfTxNz2OYfMtPyHKTx
	 f6WapftvkDGCWOADImXrNyQZ8XM/5MLumdF45LVlaZ65iKu5Tn5qDSk1PQWys4KkqG
	 GTdRdgZsVbj3sQ+DoI9vihfhTpPlkNgS5jtppFmSGoqkMXWO1iLudlxOErkMVdAt+C
	 61HK40BXnhOZ/9pL5yfP8F1MvIakjgMVwUYcrBa+i3YkebiIrFfBO/bn3J/ZUOKc6+
	 8J0TgyHFzf2moaKWG1eyY5R+VJ+PTYD6nK3Ti+bfCehu/sEIk5ZEwGikzy+chHuS8i
	 gCFzedTrUVu1g==
Message-ID: <sashiko-outbox-251033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/7] mm/sparse-vmemmap: support PMD mappings spanning
 sections
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muchun Song" <songmuchun@bytedance.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Madhavan Srinivasan" <maddy@linux.ibm.com>
Cc: "Muchun Song" <muchun.song@linux.dev>, "David Hildenbrand" <david@kernel.org>, "Michael
 Ellerman" <mpe@ellerman.id.au>, "Ritesh Harjani" <ritesh.list@gmail.com>, "Aneesh
 Kumar K . V" <aneesh.kumar@linux.ibm.com>, "Pavithra Prakash" <pavrampu@linux.ibm.com>, "Lance
 Yang" <lance.yang@linux.dev>, "Qi Zheng" <qi.zheng@linux.dev>, linux-mm@kvack.org, "Chris
 Down" <chris@chrisdown.name>
In-Reply-To: <20261205032627.4745-5-songmuchun@bytedance.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
 <20261205032627.4745-5-songmuchun@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 04:01:10 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: zijhiwjtyff84ijop74eotomdxf39abu
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 63C5D160010
X-HE-Tag: 1796443272-240104
X-HE-Meta: U2FsdGVkX1/pokBDNm6xaTE189gcoY8zAiI9KGkaITSc3Br6uOLphrq1GLbZpudv69hVp/dtwA4cjJ/34wPaI5Z03qkftQq/JsbXUrqPm0uU9WsWz7whBAQFdumnY/HiG6jZe9eobsR0SSj1JHNJPwMMpRdSEtfEMqaD6kTON50gOWk/a13mpS2dWY4Ibqr70iFiGDM2V2CmJJSP5zrYYlJXGg3fqfWW3E6+ItUWkJJOKIUmuNkw5o05w4M1aQqCGuT8yRa+hO8ekY/zUF8Y8+PknWPgLHSripzbr3Of5KOapxHlL7YPlgo39FTq8mXbHtnOCtZjBSg+T6cQFQsTdJ1D5WZoJqYpkS0F4R7JCmsPh83xU2vj66UFlse9S8YTSXnNZuEzPPXdZnYvqax7aq8SV+3B8jIgfznZF+gZmOAo7du8Dz/l17BcIhu68duKJ9JuEbi11V1jnN3v8xm/+D8RIxiE63WNMegiZsZDZ6xO8+Tu85JCs9F3X52GOfIPHBfkAKH0sOWVls5cGhrkvuoCE0hj57Ef/7dksAJhbQ6Ru0s2lgEM8K0ocJEf/xiQ/96wBfjA3vfth9y/Xzfa/9olXZ6HGDtfVU+CF5E77coxXogUzJqsdh4byLHM3lsQWrnNaPzJxN8RJ9AammtU5+XM8EmoyxSXS/HZ784KlpgiH5sOsPIvjn3TsexDmhivD7ZEnJchQq6wOn7ocviQ5f/zOos+Neot/94tWFAnYjIfGFlP/23vns4r/UZfwaEaPe8dbDcAMx+dt+wXFGgTqO8wWudEUmk1fzLPtb2vstfcOYuVwaEJBjT2XDfmEv1zFuKhz1om7OWZuD6tzIg9gnzvL8HiR/ZJWP9VtE1Y6CnQeedC/luXG9psIFw/g/3wAxdrPUstzJcKCdDXnWp6ZYOlBQwcW+pyyZAqyjiVl3UOL6TZJCnlY1dDi8y515fTxni0AIxx9eOpz0jzhlA
 MqwCBYld
 abfI8tPL/6/SR3NPojHJ4aajrI4/HOSwzYapOM0iLJ60w4iHwJTb+QTGvw7v+RuBh3henjySCxPSjJaRQ0fJyuo7IhNkb/+gfJxiyQ+oTSEnt4Eq7wry5eNFlZNQ9AP6vKFVAxXYd2jTCC704bywnpUtTwt6cHU5xCaGjLR/FODKtXy7F7Gqc/qz7Fb0yzbYyhEV6VK+NybAhBp003GWQi+85kJZ2+fuXswnlslnDmHP5qyKZV28E7S/2Mtkp3rsadtntCpujKutitepjxN7eFNzyU5p9JNgCKc4I55MtUxm/tkkTNOa+atzG9Ezo6yzueghZvHotZaobEkEON2ova/gwiCG7k6i3R53h/TTi/54ynk+MjCe7q4THk9W7LNVneEftHaHfW0vUpq7WSmuRcWUiur+7pUT3mDQjJlaU8ElRuN/6bw+Dd4KJiSQmCcd8HDu52ARr0Bvs7Mx1odtz+oJNwFbKyXI64ng2LnLklNusVCzC9BL00y3Apa/mrFXpk4RpGvg3yUJ8tKJTmBwIuvUnIf5jLYJwinNdPbV5s1MP0z2xEZzCTPsDNUhvbj3GwosbuA/0rsUXW/PwCjTEN3nY6qElkjgyreTZxGWo/cAfVc+hnbjZg+Jca8XD8rI3dpRbBQqWTJMCmHtmNkWyohi/ITIZwNEmKfC0cnUhr6T4niMnV4uMw01tNNOERzTLCSw5JMxsxyb+l7N6wX3T/2i1c9cNtVTAqWYkMNP2EBGq7TBbrtGXRHlfXj+wzlPjGQDxZuT4Z+0nLFJjdXuJO5cY2/hLkkAM4fcgu5M4QLEyrMh73FXPYUZ8wDIVR6aoyQfC3Y2OZ3VHk/ovLFce2JauoEZb46r+ABFiOn5/ZNekqVBKojrLkYvSovlydVcDt7Ooq4EBwWSKX04=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: vmemmap_populate_hugepages() omits section size in
  existing-PMD guard
--

commit 55f747691766c81eafac3af7d218b9f6c570e480
Author: Muchun Song <muchun.song@linux.dev>

mm/sparse-vmemmap: support PMD mappings spanning sections

This commit updates vmemmap_populate_hugepages() to reuse an existing
PMD vmemmap mapping for an HVO-capable section and disable HVO on that
section, warning and returning -EOPNOTSUPP only when the section's
compound page size is at least PMD_SIZE / sizeof(struct page).

> diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
> index 9bcde4f695232..2dc0b3533c3e6 100644
> --- a/mm/sparse-vmemmap.c
> +++ b/mm/sparse-vmemmap.c

[ ... ]

> @@ -492,8 +492,23 @@ int __meminit vmemmap_populate_hugepages(unsigned lo=
ng start, unsigned long end,
>  				return -ENOMEM;
>  			}
>  		} else if (vmemmap_check_pmd(pmd, node, addr, next)) {
> -			if (WARN_ON_ONCE(section_vmemmap_optimizable(ms)))
> +			unsigned long nr_pages =3D 1UL << section_compound_order(ms);
> +
> +			/*
> +			 * A naturally aligned HVO compound page covering a full
> +			 * PMD-sized vmemmap range cannot share that range with
> +			 * a neighboring section. An existing PMD mapping is
> +			 * therefore unexpected.
> +			 */
> +			if (WARN_ON_ONCE(nr_pages >=3D PMD_SIZE / sizeof(struct page)))
>  				return -EOPNOTSUPP;
> +
> +			/*
> +			 * A PMD mapping from a neighboring section may also cover
> +			 * this section. Reuse its ordinary vmemmap backing and
> +			 * disable HVO.
> +			 */
> +			section_set_compound_order(ms, 0);
>  			continue;
>  		}

[Severity: Medium]
Should this check also reject an existing PMD mapping when the section
itself is at least PMD-sized?

An HVO-capable section is always section-aligned, so when
PAGES_PER_SECTION >=3D PMD_SIZE / sizeof(struct page) it owns one or more
complete PMDs and cannot share one with a neighboring section.

On x86-64 (SECTION_SIZE_BITS =3D 27), a 2 MiB device-dax mapping has
nr_pages =3D 512, which is smaller than PMD_SIZE / sizeof(struct page).
An unexpected leftover PMD therefore bypasses WARN_ON_ONCE() and
-EOPNOTSUPP and silently disables HVO instead.

On a multi-PMD section (such as 128-byte struct page on x86-64), an
earlier PMD can already be populated via
vmemmap_optimizable_pte_populate() with PAGE_KERNEL_RO shared tail PTEs.

If a later PMD in the same section hits section_set_compound_order(ms, 0),
sparse_add_section() and memmap_init_compound_page() treat the whole
section as non-HVO and write to those read-only tail pages, causing a
kernel write fault.

Checking section_vmemmap_optimizable(ms) together with
max(nr_pages, PAGES_PER_SECTION) >=3D PMD_SIZE / sizeof(struct page) would
reject unexpected PMDs on full-PMD and multi-PMD sections while keeping
non-HVO subsection reuse working.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205032627.4745=
-1-songmuchun@bytedance.com?part=3D4

