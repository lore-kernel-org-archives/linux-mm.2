Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4101606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kO//Naxk
Received: by kanga.kvack.org (Postfix)
	id 653526B05BF; Mon, 14 Dec 2026 20:38:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 62BCF6B05C2; Mon, 14 Dec 2026 20:38:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 541756B05C5; Mon, 14 Dec 2026 20:38:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E0A996B05BF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:38:36 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7130E4048E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:38:35 +0000 (UTC)
X-FDA: 85544507790.08.5DFC0D7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 8313040008
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:38:33 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="kO//Naxk";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797298713;
	b=vcQss8DQTmnXY50UFHow+y32jnUWQ+hc6w/WR8lAJ6p6025ui5dlZ0flt6VWkmJVKnwi4U
	F2118N8I322kRa+oMylqHM8atzoNPYjNShXn83S7X6cP54YtnPlHqCtB5tieQQHqL9m3Hb
	fITtPYdt3Vlr6vw0Du+zGptMW7tuh84=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797298713;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Zz1l/xtNUMo2S+RZJpfEtJ6T6tggboPQMfV4CWZnpmc=;
	b=EhOmb6a453/HjKO25bISzD0XHfaIppp9fCm7qSoRwHLe0ejro8B4F3qU0hrL/LR8cNXsMD
	80f+AX8dbyWe4cSz21OVRPWry1dLBpx0DVsNGVHSL6GctrJXUUhcEHH51X1q5SJa/z2Nt+
	9CZAajeH+Q6mXjTmwocNQQOZmFt5bug=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="kO//Naxk";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C980E4495E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:38:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADCCA1F0156A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:38:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797298712;
	bh=Zz1l/xtNUMo2S+RZJpfEtJ6T6tggboPQMfV4CWZnpmc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kO//NaxkJo1WRGuLIc4sw6kBOPh1FdvWkfbhbvWZiE0UNGMHlN1vKFeeki27Mu+gR
	 /e2zJEb67Xis4AQJqu626Wnz8+h8lYuCLHoMtqibkjRLjWRuLQEoNfSJrHnl6YoEwv
	 8MNd+cIGQ5bHJurju44YCNVWWLna8PRIjA/P4pRatXzrEENr55aM7+mluVZ/ODfKex
	 SIfsxPFWfPh1eELOV3hHs2WbCtXDTO0Ros6QM3Blec5hSZ0Pe1THhcGe/9wnw/mppQ
	 34YGr/uuTpq6kQp9Jc7XOHUThp3wXRmYmcFlYBMxlea8+QqTqd/XMbP7/JzTXYHcN3
	 c1S6t+cW0KNLw==
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-93f20c3aaa5so21089185a.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:38:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHDiD7wu9VUIR64+sLrmUN9psBiPm8FfCN8lWgkZBtXRJ+kwtoKCfzoA4sURYvOac7L4jlSiFeS5A==@kvack.org
X-Gm-Message-State: APuU4Z8XCLFLszkIAe8VUY024Bp9wu3+f09kczzXtuHdmxnp4mgcUgar
	CglhZSEpmB3hPo9/sCLkXIxlGvljJ9X82La71UALEtyhmIKOT8ftMu/EdvdL30EWtlyYA5AKhUi
	0vMZAgWr6YtUzJgk0NVoxtIrq0IEDXqc=
X-Received: by 2002:a05:620a:c44:b0:94c:9f1a:ccbf with SMTP id
 af79cd13be357-94cae950c61mr121226085a.34.1797298712116; Mon, 14 Dec 2026
 17:38:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-mthp_orders_below_swapfile_cluster-v2-1-185b55654ae7@igalia.com>
 <ayCZHK6C5jnW9yf9@fedora>
In-Reply-To: <ayCZHK6C5jnW9yf9@fedora>
From: Barry Song <baohua@kernel.org>
Date: Tue, 15 Dec 2026 09:38:21 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4w+TXgTksqQsfLb9U8eGiE9FAC-vbLMcm8gJT9cMuCmPg@mail.gmail.com>
X-Gm-Features: Aa3M54oDu9mOtx-O3LmO0STQJpcsRrqmdjZEeUPcbx7dFIpaeQh8ViTJmeIDzqk
Message-ID: <CAGsJ_4w+TXgTksqQsfLb9U8eGiE9FAC-vbLMcm8gJT9cMuCmPg@mail.gmail.com>
Subject: Re: [PATCH v2] mm: swap: do not try to swapin large folios on
 non-THP_SWAP configs
To: Baoquan He <baoquan.he@linux.dev>
Cc: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org, Usama Arif <usama.arif@linux.dev>, 
	Alexandre Ghiti <alex@ghiti.fr>, kernel-dev@igalia.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: cbwyaz5kxw95atakpxi1hbrqxdoqozyt
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8313040008
X-HE-Tag: 1797298713-114485
X-HE-Meta: U2FsdGVkX1/64Umm7WR8CDz8vsiu8YmmndX0gF+DPc7DLlfz/0A6YfToR/l+J7VY9sJ5mqo4st7rA4iZDe06513Q6dKQi7PjD8h37MPhil1xUzYtL47bLUa8ZMY7Jsv1QJ9QVOISbYse8jWGk3P1UQisE8FUBGOcoojxgE+u/nRyzj4/4uteypVN86Qw5zxKpId5F0EKSE2uNgbqf62jKQwHAo3NuK0gMP1FJJnDJryw9820QSET49kHjYrfOa4UBAjOrRmHMNNKccTHI99hsUJsozoCrFiAMo/L21ZM7/IhhaJl5U+IircDu0AFA2sFaCValU9KSfA9n/keUZn3rHRzXRCxmdhErKRwQ0qA14FdvrBDXA2jZAKq6VbvbQ2v3O6NvelFvDSK8WDnc4KJ1PF0WbqsLfPvrhfhEVYCp0ZDsbjTgaXIhxdTj2Q5kWxlw+knH3J2bJr7P1mabpyUnChF6A9qDXFDYj1s97Gw0VKJsprtnQTS672jXRb1YrpzkbhhwQqRR+sm3XG25CUiAJDd7Y/EhLG+O4Em7iAEczleMJ9JU38xgLRcqDqzHowlMoO47hMqUZ3233YRcVJS40o/NRxAtFbN2lMl/iTIusRPmGY5SU084GMaO6Bb5y+wcz1klfra0RwLKFtCoVMjlCFEVHtWsUpXaIPw+B95FHrzGmuXDfsMsArhYTlOXkXQoLv3XRTBwWy+9iFQJJ6Bahd/0o2QFeom3mg9hI7sHvdLQVXNxuZ+oLUgW2sNUCNflRikFXsM5LF4WiBABYtN4oG2qVzVOEs0OixbPIZkHdJPiYadoWIoo6/mb3M/17OIVVrpBbp++ZZ2bqVE/i6BSrULzHx2ci8HoGRJKbmSCg++qFaypfHjugtG/deQ77ND5XvzaYaEGvdWsQ+i+oNu98ZT2tiKRcK1hfNyy2JgsHhlsECLA4+MTWqV/KD3lt3An/rO+U4GiO8lH9QIIdP
 O2vw159g
 ImwP88aybQ8UcIXsO1ozR9uZVclQsBd7YXR6ahrtdaujipAbsTY59+R5GSlWe7H/bjOfHiWj3CBPtpgdKTAYCNIxksfVK8eHRl0TwJkX03FCOpGGSpzWmbOc5klb7fz4U9Ld8dtXlSJIghPa+xjHjE0oAqcjAFAX2dYzCR/ohzC2VA+l16mUdr5wJWZz/I6UJiCsRjmBsQ2Lh1NVvLvbrRcNhhBTm4nGklDzy3YPvGvC3N0HkLYH/gT6XvL0tJzs+Agjc2x1gJAlVL78E/LdVBurNkWNBMSFaRsZTkN1nLD6wlYOJgvlklWI/jvJ5YqmpRN6yYAVsJZmGnRxzdbM48vJZt717ax7N+Sz+ttTSUey3o6nsW9A4fJy++p/S6RqYlD1rQXLKSZKu2BkL460eaMNONRM9gGBaJiDANxbOJfdQHP8InpY/ZdUWtPWgIrZ/IqMNp4D24Uqa4c3pUdPN0wSj7rtYO9YN8Qn8BE/xbux/uRDEvBDB/4gJvu8MHvrr5xwUSF6XbtXwMXHJvcmFbizzOMKrRpyWXhLMHnDpgnNLpdCtGUSmqn0Kis17wfkKa2shbKsUvN8jAjw5KHA315h+qwbKJk1dfJPwqAtxZ0v5tow=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 9:34=E2=80=AFAM Baoquan He <baoquan.he@linux.dev> w=
rote:
[...]
> >
> > As large folio swapout on such systems will be split into 0-order
> > folios, and those will rarely lead to aligned contiguous slots being
> > used, such mTHP swapins will rarely happen. That means that checks for
> > such alignments will also waste CPU time, so just not try to attempt
> > such large swapins in those systems.
> >
> > Running thp_swap_allocater_test shows no such large swapins happen. Tha=
t
>            ~~~~~~~~~~~~~~~~~~~~~ typo?
>
> [~]git grep thp_swap_allocator_test
> tools/mm/.gitignore:thp_swap_allocator_test
> tools/mm/Makefile:BUILD_TARGETS +=3D thp_swap_allocator_test gup_bench
> tools/mm/Makefile:      $(RM) page-types slabinfo page_owner_sort page_ow=
ner_filter thp_swap_allocator_test gup_bench
> tools/mm/thp_swap_allocator_test.c: * thp_swap_allocator_test
>

Good catch! I guess Andrew could update the changelog accordingly?

Thanks,
Barry

