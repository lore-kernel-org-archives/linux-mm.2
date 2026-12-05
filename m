Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D88C606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba6MSGE7
Received: by kanga.kvack.org (Postfix)
	id 7FD036B05B7; Sat,  5 Dec 2026 12:52:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7AD9F6B05B8; Sat,  5 Dec 2026 12:52:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 69CBC6B05B9; Sat,  5 Dec 2026 12:52:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3AF7C6B05B7
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:52:23 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 962A21206AC
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:52:21 +0000 (UTC)
X-FDA: 85510673682.29.EA7F839
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id DDFC04000A
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:52:19 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ba6MSGE7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796493140;
	b=iEewAVwWvpphAATmBpsOatl4sQ+tVXeezb39pjLtmPrJ68O8zQyjaLjI+hrAwovlxErYNg
	gqXpUuBcZshKcyZxxSV+eZejJJJjPAsV++TvFe0RXHf20Q2SmsmQolqQy3ZzDkOE1d/Qvl
	IWwEQb73vj1KeJ9tz+mFXzZKhlSK330=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796493140;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+dNiFi0k0s9wdsn/HdbrL95tWH4Lyqp0eEevzIpD2z8=;
	b=HMRPl7gOxc2aOVlbkdItGW0vzdlWaOEBuR9zUh1n5rXefMbxJ/NKjP4/TgscFpmX7Vpcv2
	aM77lRUkpHZtCyTfnGEYtopFkiCJbGUQsi/9LsACDadgy1qxXF110jYG+jL5eFqNOopT7R
	KhW4PFLMdnoT/zG0LG/TjzVp+xoKV0w=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ba6MSGE7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1BEDF44F06;
	Sat,  5 Dec 2026 17:52:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00B271F0092B;
	Sat,  5 Dec 2026 17:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796493139;
	bh=+dNiFi0k0s9wdsn/HdbrL95tWH4Lyqp0eEevzIpD2z8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ba6MSGE7A9ITnf5Cjoe7rwLjiDX8sHrtDfPo2eog6DHQ3QuAcMspjySGy4J+nLJYD
	 dlF1xqQkOtrKUwdxQ65tdKaSf3QsoEqe/InFcpe9VjtGChrgEu3lSV9cmbR6XcNctQ
	 owCM+43Yq9Msap0xy8thI2yW3J+fP/J96s4dOho8S6xyrHcdLAjoEX6isDNs3PLbuq
	 mJmplo+XPa5aqVvuwuHdjW7IH9VkK3SgNskJLuM8yPAim5llFi51XEwgXvaMLgtMgj
	 +p/WwN7CrbwOi3Fg2cIzmXyXWwHcUG/SjmLFsE+JZObD62JrVhvAubn9Iu7QSit4z3
	 Dd4Ep8vJkzL0Q==
Message-ID: <sashiko-outbox-251782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] mm/ksm: prevent zero-page remapping during
 ksmd-triggered THP splits
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TmljbyBQYWNoZSAoUmVkIEhhdCk=?= <nico.pache@linux.dev>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Zi
 Yan" <ziy@nvidia.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Yu Zhao" <yuzhao@google.com>, "Xu
 Xin" <xu.xin@linux.dev>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Matthew
 Brost" <matthew.brost@intel.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Byungchul
 Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Usama Arif" <usamaarif642@gmail.com>, aarcange@redhat.com
In-Reply-To: <20261204-b4-ksm_fixv2-v4-1-c5053d804e00@linux.dev>
References: <20261204-b4-ksm_fixv2-v4-1-c5053d804e00@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 17:52:17 +0000
X-Stat-Signature: kopzok1bdszhacmxndxf1m5ejzwn475g
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DDFC04000A
X-HE-Tag: 1796493139-672090
X-HE-Meta: U2FsdGVkX188vPC3AHCyMFY6LMOjuJC3gimRPJsKPPJ7Z/vfWgl/PjLIEEzKFCjP2m8oqivfohcUVfpl5uZ6pyI9KFiFO/nzmCnVuFd1XqraxyDX2EFmEL2abPQUiikxvetVBIJBua15rQf6djRqWvu+AD3LnZhx2AmK0uy1dKuJTQs5QZRCU5omG+U23YcGFV5MC2wcqaWbp0u75H0VX/FZy5SMiGAedUebvjTz08yHamkBG9MIqP4m3pBc7/wwVZYpgEWEmVxKzjt3O3SawzL6j42m+z76R2LZlgK3A+Yt1V9rWZMVGEVKITBQJkKnlDXK66Xa3PdRDeEH5KqYhx88j7W8168NA9S1F2fnlcVGcMP3YTfO0QvWB588ToVmVIT+d9hB8LcqxYuRqkSSbH6LF8nzORWsaneXdyuK2y5hI6xy+kvEpuxSyvs52qfA23mwACRnf0J/Xx0O8WzaPLvQf2eI0/b6+yGizChqH8qEicho5EiiTFB6xjaEAfG+yPUe8Rw0Qsatjx3v0rJ3oCbOVk2iNUbqo5ltjGsl4xRtEv439EVJsA8ZQ4MiMCUWtWn68pZTmcyYGVg/Lo0dc6bfSXiw9v+BZMozJtO51+OUETFWvEcggSPJBi67NxqhG3p60Vq3o7XJhs2MACICYsQj+Swx/rsQydr04G+n5y+XTrki0nCQ3BrqDDyJ+YiBfAgtb/lnw4dQSUvBK0/ptw1AJ9lZTHv6VKtZth32fOYPNpmR2SGZEnBXDpDvjY7ARfm6TDWOZFzdhzEEmBlwrkkQpeSWBU2bQxRKeleNGMICCvL46wMTP968J70sI8itX11DdKp9DM+zSjvkVyMxqj1Ze5YQXlDmZO5azetRz8OfefVn1jMX2BGDhlvYY4Y7gtLgoHf/9+EZ+T85mdpNQN/r1oNR24LFtDdbZ7eOMHMOdSetkBqu4Ds7e0t8gEkRPiLTaOuZjDlaYiQfg1j
 Nia6BRJt
 Kig+M3SuH3xxre0OZTuCOP21SdcgNCs5DB97EQMXWMMaRUs1s36+qJMbXayEvuyln45mFfFJTdD36UrQyypw31bA2X7p1SE+zRoQNSXf1TXOaZqpFbef6Uu0BraKXUqkqEHISZhLyHHG+JCF3XueJCw6AQ4thT2s0rF0g9muHfDc/z/vFyQrrCcp0EEY9eRmkNMKNjD1frDUD4ekvTnJ1ro4JEtSYbN+E12Z3spJ8nPXtum/T40OZ5WOqURukhLU6bd0X7yArrb0EiYuWsl78cV9QQsUGsBfGzDmhXQemmLKQ7/WIruldi1PYg6RupmC3mQrX/ZMtnHG0neFFT+neyMUpQXpNjs/hyC0IjalGlZhrUMKaJczYMjGL4Cy9lmqY5h2YKk9HzTXdcD6vD/5OEsUH8sRXpe09mMwoBlYfbJYFSvL/xcaYaCrs+8MNjyjokE5uVDY5ZAnpMz+w/VBtyJeS+JUwtdxv53fc+SzaaLuYStWB8NaSapHOVFDeoJmpD075lDXLppYGsaYImvmTXLSTZEMiCY8v31s/JpKIOjP2cGTfhJBPBNxW016ATliIPDS/YI0T45KSHSFGoCdk32KzBEhBDIqtTT0kfU/npXlbru4SvKmbGAAKg50knkieVGvaoixkfnYj+jRY9EahW3vcYePcn8cqypl3XNHIjfLrup+QZHP8GOmUEyC66zkGW1ilWdVIA2hWIdPVi5QafrXeVynJXqFEPz7N7zStlVRd6vzXQjpB8qUPiVdHUIHNq+HEt4ItGGYNwu0KLWnxcRuIz/5HXhH6p55KOQipQT30ef9MWLoMjzXxdg0OEBFD5GiJissKN8nnyBdMVPG+y7PnbBN7zsI3uM8iPz1eysGLsp1es8CyyLojCKMCumfG3i/LyeUtuzyYGQFzSpEOTJoByoM7qRIP+Fe296PFNUCAypA=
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
- [Low] mm: reverse check order in try_to_map_unused_to_zeropage() per
  v3 review
--

commit a53defdb23ee83f9b6a62a1f77e077bb1dd6d7de
Author: Nico Pache (Red Hat) <nico.pache@linux.dev>

mm/ksm: prevent zero-page remapping during ksmd-triggered THP splits

This commit adds current_is_ksmd() and uses it in
try_to_map_unused_to_zeropage() to skip remapping zero-filled subpages to
the shared zeropage during ksmd-triggered THP splits, while still allowing
it during reclaim in ksmd's context.

> diff --git a/mm/migrate.c b/mm/migrate.c
> index 7841968dd1f52..29cbb8aecc013 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -305,6 +305,14 @@ static bool try_to_map_unused_to_zeropage(struct pag=
e_vma_mapped_walk *pvmw,
>  	if (PageCompound(page) || PageHWPoison(page))
>  		return false;
> =20
> +	/*
> +	 * When a split is triggered by KSM, let KSM take care of scanning for
> +	 * and deduplicating the shared zeropage. Reclaim in the ksmd context
> +	 * should still be able to reclaim zero-filled pages.
> +	 */
> +	if (unlikely(current_is_ksmd() && !current->reclaim_state))
> +		return false;

[Severity: Low]
As reported by David Hildenbrand (Arm) on v3 [1], should the checks be
reversed to test !current->reclaim_state before current_is_ksmd()?

On reclaim-triggered THP splits such as deferred_split_scan() via
shrink_slab(), current->reclaim_state is non-NULL.  Checking
!current->reclaim_state first short-circuits on a single load from current
and avoids calling out-of-line current_is_ksmd() and kthread_func() on
every subpage.

Inlining current_is_ksmd() in a core-mm header such as mm/internal.h was
also suggested on v3 to drop the extra call layer when
!current->reclaim_state is true.

[1] https://lore.kernel.org/r/27c7a176-cd38-4e2c-b2e6-ad63b79ffc07@kernel.o=
rg

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-b4-ksm_fix=
v2-v4-1-c5053d804e00@linux.dev?part=3D1

