Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2605606A68F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 20:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VE5qPI+K
Received: by kanga.kvack.org (Postfix)
	id AB16A6B05B2; Mon, 14 Dec 2026 15:53:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A625B6B05B3; Mon, 14 Dec 2026 15:53:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 99F736B05B4; Mon, 14 Dec 2026 15:53:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 756036B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:53:58 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5F21A160404
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:53:56 +0000 (UTC)
X-FDA: 85543790472.26.8183EF2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 6A931A0011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:53:54 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VE5qPI+K;
	spf=pass (imf25.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797281634;
	b=nnFvJ07fi8lNPywiCjMhZKjpX1m8g1I0tNbn3vgtftkcMeKpeNHkMLRRe86c7/mFMf/evh
	KIEtQ33Wp0Y737CpvVtfxtBF9ZjNoRJe+Ud6OPeC9X7co0acZWCY2Y5nU7DNzfofVGksQm
	b7VscQ89J707idHncsLOh2tPyhzzyEc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797281634;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QU2pF4KG262d9g7OUGyh2Epl1XVgnp4e0nqm1ALh2KU=;
	b=FpVnjEZXPzHREkrxhyBzmlfljvwSG7ZnV9du+HvvgGY9TmCkVOyTOKjzR56BWVeBtmDPmj
	eZ1p5jc+qr7Rd53FlyNA7aKoFXDyqSL49dKjsZe2JdQPhoxRTJ84yIuAeQP55nJlytIUi6
	PJNfp9hX23gDfTV6IkIRrxuu3ZCCQp0=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VE5qPI+K;
	spf=pass (imf25.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 56B194562F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:53:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DF981F0156B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281633;
	bh=QU2pF4KG262d9g7OUGyh2Epl1XVgnp4e0nqm1ALh2KU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VE5qPI+KCVno9KWHZclwUmZdmFqnwyU4k6Ix5X2MFGqNxi1khe+DDIlGgoxH9kQjV
	 G7pQ3X2nUxbTQjztdvWgjCcKBUB2QPycuhm0G4C/j3boHZThvordboO73i+tfOu1Lu
	 DtG91Ly/bbe4jvXUVSmbsseC+1166lSl5Ead+pV0WriZN3N6Om71gs60Ldo16aPXTF
	 rbza1yPhqRD3LSfVNqwq27uqsQDcqIHvUXYy3ICH0MitAHcqxnBQeBQAYIL2U0Tktt
	 H0jyRNdb+MzRHY571sN7jdV05YbXw7c0xQZCgTkGR7pWzFJKKjtoMB+0fMTtp84pO/
	 CWBeOF9N3p/nw==
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-943e8d35f74so6490685a.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:53:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFsq0hO30s0k23OGxopH5ug3oXHcRx63fqSxDpQ/J+TM2uMhD1FE4r9X1jzd2uBBEtbHGXVOOSN8A==@kvack.org
X-Gm-Message-State: APuU4Z9EgYLZLAysEMmFS+EOrlfqeRxSC6ADbUBi7PNErpBV0Ox9c6JK
	jEofcMexouywILC+mFK2c3ZbOgPo8/+JeNcz/a7sWyF/XFV68QmgXDW4dQzsorNGSBuH58lqO9S
	tZ5GSvDLfOONda+n89baZR22P2O4L+Pw=
X-Received: by 2002:a05:620a:7001:b0:939:f978:c1aa with SMTP id
 af79cd13be357-94cae6e5994mr2767185a.11.1797281632471; Mon, 14 Dec 2026
 12:53:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-mthp_orders_below_swapfile_cluster-v2-1-185b55654ae7@igalia.com>
In-Reply-To: <20261214-mthp_orders_below_swapfile_cluster-v2-1-185b55654ae7@igalia.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 15 Dec 2026 04:53:40 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yUbZOq=CvwiY7V9PuCZnD_L6VP2R35FEiw0AH2K6wG0Q@mail.gmail.com>
X-Gm-Features: Aa3M54o5yroEjujf_lcUtEI5mkD0AckHat9_4bhmfhfVaEyweY7R8CBGF-0T9lY
Message-ID: <CAGsJ_4yUbZOq=CvwiY7V9PuCZnD_L6VP2R35FEiw0AH2K6wG0Q@mail.gmail.com>
Subject: Re: [PATCH v2] mm: swap: do not try to swapin large folios on
 non-THP_SWAP configs
To: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Youngjun Park <youngjun.park@lge.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	linux-mm@kvack.org, Usama Arif <usama.arif@linux.dev>, Alexandre Ghiti <alex@ghiti.fr>, 
	kernel-dev@igalia.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: g4183bfahd1eadp7gcpnuwcm5pyy36oe
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6A931A0011
X-Rspamd-Server: rspam01
X-HE-Tag: 1797281634-468605
X-HE-Meta: U2FsdGVkX19XAq+BeQt7AeegSuRikXFZQWiItGBYSRI2Xm0EoLFd8oBuwuvBqUVqqDUv/HNOk2YDufU9XyOcwkSBYQPU9d0XV4Sr8gShRoBDeK+VHlvNF5NCO7EgFNXRRCnwNBaFv5x9gLrT8MR0AnL3/lL8Dmk1x9Uejdm+uAG0WEjyMnJhodE4UZNoiCfBV8if3N6iy6FG2YXQrxRAiwBIJFOjBzk/zU3ZYGmj81zWETsNYttsS0LHliT8eI42JnzcXdt3dVqw/1aj01Tz2GWSTaMaAIfBdWhVFrMa3GO26L4hksiAXqa06KzuBNvSGv1HfIucS9P2C5BMhm9cb78uQMS1YktNeBJOxfjj51hZ0z4HQHhqXyEdGPD/kscXJ5FnNltYx1nVp6MPl4mQ5PQjo6Wyeludv068mknnyXjLdhMREc9V9mncFhcCnYMurSJslvk2ZmO/QDE1eOPzbqZcOnVVu6aNv/zNhtiFJqiueGdB1TRoXztoV49RX2YgCBvfTnr4WE9yy8v9QuNfqkQcqCaWP13qB5JYkOHrDP54Zgu0yGILO//TcHyPz0SWSGgWBy/2x+F3KkMkxbPfLXEGICHOYjligs4XyQ1QjYCWtB8co3f9Pkysg2kQL3521IOojC6sCiumRmSPl7VkmSl/Cv/6J0C3gGRBRQXjnggwlO09NQEZv1Ty8subU6BPFzpUBUAscZ8zeFZ9hGdNRqLUFYlPClSY+j5E1kEVH2l+zbUyzuMLLsVynxmqnbNaBbNjUBZvZfzWmq7jPqLR0/1nTDxSb4iqwRdOUSgo3keYIgc1w+MTxIlV7FgjVANwJA5ITzBIvyDx63XWw9GFiLvhswCQAOZg+QKr5DPgWdntVNMuwGYE5iPAUCEFIzI4dGVqHrW9jb+UXgdN7KgwS4CjdFLA/w1hZtBQQ81z80gaI0tFCR7xGh69l6wfk5BJhHvx3zh7zM4mvYi3ywX
 /kExV+hH
 R44yUIwcpOk3n6iqDHzYazjWYCI+hWUWA+LkuawWwyoftsbfc2yfd8LRuKXoFjKrl4QZQxf4t5C7gizVrVziEvUd44A8HqkbIjaccC4TauxqRZ4WXpqqnwXFL5VlQo1t+Xheha1C7uDUhBxaqnDSMMwftl08M1B1uXTuqfT4hKDiRCJewUHEy6dguPMNx8YLZxqRoRjYyotmrVbgo1QDRMzHOQCkk3dzcH7gV9VLxIQICBpsOVpOx/3YGSpGFkZpZogJrsQjuy5qi7eEoViVA5lamcTwuvzjwhWAqPprfGPFXhdxxvv9CsEbe+8QMb9D/hgazNs4Br/4V0vWOdeDsXQLArOlXj9xWNnmsb1/Fg2JC7Pu0G/1fmV2LsebEmtswmLjzd2HLQbMX23JadO4qCVmHHlMXJkwtMZ90A8V9QKWBJiNcT8C5IZni0xuYQSeilAejKzpFvXnDI//Tq/RiXPUMlovdIKUxsZ+Ey9+IsEh4SXciKGGFaywQm/Py59cyfnaxh5I9Vb93E2/ZTloaYVDgF/H2vMfyOM+O33nRX0vkBqV/5/8eplrc/96b77WSsI1jw5EsUZnmzKQTf22EFQDqGKIk1Oc0WuV2oTAsW15w/pIX961sqWJy9Xt8mB+RmkEr1b00Kc7jYZU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 4:17=E2=80=AFAM Thadeu Lima de Souza Cascardo
<cascardo@igalia.com> wrote:
>
> On a 32-bit non-PAE x86 system, CONFIG_THP_SWAP is disabled and
> SWAPFILE_CLUSTER is less than HPAGE_PMD_NR. That means that attempting
> to swapin a huge page would try to allocate a swap cache folio larger
> than a cluster, which is not allowed.
>
> That would trigger a WARNING like the one below and an unresolved fault
> that will loop until the process is killed.
>
> [   51.828467] ------------[ cut here ]------------
> [   51.828467] !orders || (1UL << order) > SWAPFILE_CLUSTER
> [   51.828467] WARNING: mm/swap_state.c:551 at __swap_cache_alloc_folio+0=
x88/0x5c0, CPU#0: swap/49
> [   51.828467] CPU: 0 UID: 0 PID: 49 Comm: swap Not tainted 7.4.0-rc6 #23=
9 PREEMPTLAZY
> [   51.828467] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIO=
S 1.16.3-debian-1.16.3-2 04/01/2014
> [   51.828467] EIP: __swap_cache_alloc_folio+0x88/0x5c0
> [   51.828467] Code: e8 b8 ff ff ff ff 0f bd cf 0f 44 c8 85 ff 74 1a 83 f=
9 1f 8b 76 2c 0f 87 60 53 de ff b8 01 00 00 00 d3 e0 3d 00 01 00 00 76 50 <=
0f> 0b be 01 00 00 00 bf ff ff ff ff eb 18 2e 8d b4 26 00  0
> [   51.832762] EAX: 00000200 EBX: 00001200 ECX: 00000009 EDX: dfad4850
> [   51.832762] ESI: c2744000 EDI: 00000301 EBP: c254de30 ESP: c254ddf8
> [   51.832762] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 0068 EFLAGS: 00010=
206
> [   51.832762] CR0: 80050033 CR2: b7200000 CR3: 02572000 CR4: 00000690
> [   51.832762] Call Trace:
> [   51.832762]  ? swap_cache_get_folio+0x35/0x1f0
> [   51.832762]  swapin_sync+0x5b/0xc0
> [   51.832762]  do_swap_page+0x223/0x12f0
> [   51.832762]  ? madvise_do_behavior+0x190/0x4f0
> [   51.832762]  ? folio_add_lru_vma+0x2d/0x70
> [   51.832762]  handle_mm_fault+0x790/0x16c0
> [   51.832762]  exc_page_fault+0x35d/0x7b0
> [   51.832762]  ? __do_fast_syscall_32+0xa8/0x3c0
> [   51.832762]  ? __common_interrupt+0x44/0xd0
> [   51.832762]  ? doublefault_shim+0x160/0x160
> [   51.832762]  handle_exception+0x12f/0x12f
> [   51.832762] EIP: 0x4f2278
> [   51.832762] Code: 72 a2 90 90 c9 c3 55 89 e5 56 53 83 ec 10 e8 7f fe f=
f ff 81 c3 93 2d 00 00 c7 45 f4 00 00 00 00 eb 5d 8b 55 f4 8b 45 08 01 d0 <=
0f> b6 00 0f be f0 83 7d 10 00 75 33 b9 00 10 00 00 8b 45  7
> [   51.836781] EAX: b7200000 EBX: 004f4ff4 ECX: 000004c2 EDX: 004c3000
> [   51.836781] ESI: 0000004c EDI: b7fa5b80 EBP: bff8d558 ESP: bff8d540
> [   51.836781] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 007b EFLAGS: 00010=
286
> [   51.836781]  ? doublefault_shim+0x160/0x160
> [   51.836781] ---[ end trace 0000000000000000 ]---
> [   51.836781] Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying P=
F
> [   51.836781] Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying P=
F
>
> As large folio swapout on such systems will be split into 0-order
> folios, and those will rarely lead to aligned contiguous slots being
> used, such mTHP swapins will rarely happen. That means that checks for
> such alignments will also waste CPU time, so just not try to attempt
> such large swapins in those systems.
>
> Running thp_swap_allocater_test shows no such large swapins happen. That
> is due to the splitting of folios leading to a reverse order swapout of
> the 0-order folios. But even with that fixed, large order swapins rarely
> happen.
>
> Fixes: 242d12c98174 ("mm: support large folios swap-in for sync io device=
s")
> Cc: stable@vger.kernel.org
> Suggested-by: Barry Song <baohua@kernel.org>
> Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
> ---

Acked-by: Barry Song <baohua@kernel.org>

Thanks,
Barry

