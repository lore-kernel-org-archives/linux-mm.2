Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF08F606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRrhdtUB
Received: by kanga.kvack.org (Postfix)
	id DF18A6B05CE; Fri,  4 Dec 2026 23:03:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC8F16B05CF; Fri,  4 Dec 2026 23:03:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CDEFA6B05D0; Fri,  4 Dec 2026 23:03:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A86FE6B05CE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:03:23 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 33F6514026A
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:03:23 +0000 (UTC)
X-FDA: 85508584686.23.98A36CA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 46BDBA0002
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:03:21 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YRrhdtUB;
	spf=pass (imf25.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796443401;
	b=yhyApI81bamvy9HjqgWk6zlfL9Xq+GG6e/tSiO+emO4/YKP6X2TT2Qundbujr2RrFu8QtK
	cNETQwU0r4BjXG4WMkHHBEwnnhoxJqEnD/OkQcNn7s496e7pZBjndDzeHvfdvHx1BvdSYA
	M5Jr9snBQZXUi91FgGR+pIkwDju+TO0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796443401;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9UNjs06GJIJJd5otxGiGwLMU/uc/mExchc8r9XDOWto=;
	b=X5pZAbdfXk6I3mEmfB+EmdlnS+DBZ4QSfA5LTar2aNctHZTKnwWfivB+oXfROTKtZoDj/g
	JMvoBEfGCavFDcn9DLVIKASInMW7YDFfyK+yUI5Ji0zeMFuzUqycQyencUu6oS4MOGJMXk
	+caYUB+Jnr5cOcd9wVBkKOryEQ5bx5Q=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YRrhdtUB;
	spf=pass (imf25.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9A50146181
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:03:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8231A1F00A1B
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:03:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443400;
	bh=9UNjs06GJIJJd5otxGiGwLMU/uc/mExchc8r9XDOWto=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YRrhdtUBIiStF/OdXWgDzVLSmpk5WOgJj7HAWqZRmiZzBZ5EE3p2X65Z0f2T3QXUM
	 hC1LteoKEy5Ush7ryQulTTgLh0LcBRAFjVTNWw2IRLy0AOSsuULZ1mi8DLo3clw/eh
	 xsmrNKnBcLFqBkzrQiZMutYM5Dc0H2GHKd+2ZTGWzdOngXWfxH2Y1MJx2dNaE2SqQp
	 ki5qYs7DBVBRsxCeN+ajC3RKMRSPZsPg1Br20L2RaGSURFOBrUcMyKxiu+z4fXRAA8
	 AwvQPtDXk8N44H6kWq7t311je9YDZDJmhAbuHhxWOKkf8LDTkxfyek4pUZLuZkL//e
	 KHsNPw+JPagRw==
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921d18b2fdfso13417486d6.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 20:03:20 -0800 (PST)
X-Gm-Message-State: AB4q+uF0IAZA/H+W1BJMPt6A03tcZ0cjFh92aggwF2+kVwTe3xMwvguJ
	md0dSVXVuqELx1hZ1N0YF33Ye6gObvV1VfvILT2LcEDsDehJbN5eCkHWJPS1pTkUhnlGILELL8e
	mJFUxwsTg/OyeldjilKNkyUC9M/pBZck=
X-Received: by 2002:a05:6214:400c:b0:921:8686:1607 with SMTP id
 6a1803df08f44-921e2686bc2mr69406836d6.46.1796443399388; Fri, 04 Dec 2026
 20:03:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com> <20261204-mglru-fg-v8-2-64f81c876c15@tencent.com>
In-Reply-To: <20261204-mglru-fg-v8-2-64f81c876c15@tencent.com>
From: Barry Song <baohua@kernel.org>
Date: Sat, 5 Dec 2026 12:03:08 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4w2tmJAHh-aF2HrRxdd2nqUixw-TJbTzdGsPCT8rtrpDA@mail.gmail.com>
X-Gm-Features: Aa3M54pc6jh4EpUrMLX3enuyVH5CwR-HnR9hXmMn6jFPHUT-b8Vfxfh0xNO-85I
Message-ID: <CAGsJ_4w2tmJAHh-aF2HrRxdd2nqUixw-TJbTzdGsPCT8rtrpDA@mail.gmail.com>
Subject: Re: [PATCH v8 02/19] mm/memcontrol: avoid potential counter leak when
 reparenting local stats
To: kasong@tencent.com
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, 
	Gregory Price <gourry@gourry.net>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
	SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, 
	Vernon Yang <vernon2gm@gmail.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Kairui Song <ryncsn@gmail.com>, 
	Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, 
	Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, 
	Hui Zhu <hui.zhu@linux.dev>, Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
	Aveline Noir <jm5905938@gmail.com>, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
	damon@lists.linux.dev, linux-doc@vger.kernel.org, 
	Ridong Chen <ridong.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: ykii7nu8kp81ngogzmctyezrhszmdh3h
X-Rspam-User:
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 46BDBA0002
X-Rspamd-Server: rspam01
X-HE-Tag: 1796443401-17778
X-HE-Meta: U2FsdGVkX18Zz4H2I797ZWDnTfc18nxwzKbnvyBmaLq9JOPCn7m7bQKInGL1zWfIi0fuyfkt77fq2ha/3BePYdCoB2TV3o6uwWfSY30LZP5DihG0IDuLToZC0IyZ/xxVY8CpKTB/ecsSAC1CBeZKmXIHvOGGoaCHYIaP+wB6lpCrhjVDBsNhB8n5Xedmx0rRp1RqX1/JhCzQWFCYSUoTGSEQfP7qBAMS5uZj5uf4JKU/EK65VweF4BAIfJjWF9myFHX8/Nnyosh69PMWsJc0Ow4ezZK+CZupaq/giye69ScdpE8atJCx/Qo3h0Jw7LADNnYEstgmlwJrxehNc0R7mO8cLkeDw75mPnwkzH019D8X87syVGrM5VaLbajRQuhSov91jsbCz49gQHQPF3V4NbuL0LI7EKVBoppGYu/6KF0MHF26lQrxJTBKj8agh5UA6stBT+NNE/xdEZab4BxcclnOuzu/KigRFcFGk/Qi2/m/K5VCur97+etWIvxZDDR0G6hh/K5Df2VYTcxc+HgzvWY63jQrmoAP0FLBraaKvCXv9U7iUrpV/S3piAcVtXVevOPWa1sHa7d/G88B4byAiwDmvccZqPQyGSI4DFWnoS1VAbvjLskDifg6Wds2e/Kgx16fqgBU+2AwIJrxb1RgVSucgxc1y4NrCUqzc4pC5RZW1uXnSOfnA6rHFaI2yWl/KbiGubaS/2hkqOvqsmJDrzwe4AjK05Id+ktCPz1gC+IrIFWY0hKaREUMUbooNqSWKMcOzVRPxVLQ6ka3C5AUL0QalBPxSz/lEjPat44bzN2GfxW0hlwgwyb9f67V+6Voknqn63bFfZ2nNW1imDwlFHi7cGclquLy9JveFAQffEy1NMQqXEG1hdxdtYX7N/+QaOKsWHrkQJ/pgm/HK4spglbv4SOgrVustNj0SzXpFuA15HBsgzTyFcJvAgBVrFaPSN/WRYLkSVqmb+shupN
 HcUU09OV
 KrHKEpb2qeT0wqvCMl8ABKN2MxxU/3CU+qKahqMLfUrFLmZtcEoDHui0hiXJBrXXrMSlAO10W6Yo35L4VNXG7I6bG8UhtrnlxLh2WGLrTOBsfgwBTSI4BWBatNJjYryqz4TQXfUwbdsnzZHR2b8TVycoinxgoifv9kupjmGYfY3AqOsenD5s/0IZlB4FGIa6djn9jc0BmKU7jAZPrXuqDtME59/1BVt4K7gvrYCdI33d8eS9NxAe2BaPXmMEtYi3nPfg86Z8+X56i2LsAVqNMN6PG558rzhs0tW9PA0IdS0odwiUb2cvnqbTcXpYyHEr3mtrxSgd3QbT7baD4GeVj7FZGhV2e/Phjm9Bu9wklIpr0tzvySQqMtp7mnzjwXxWff6Dphk7JnpvArOOyJFOtmBtzxI8ukLa7xn6H7lPnhi/j1qcfLrt26JRgVjh+z9GT7SUa4/vR0nJezym7aEucE4UJGb5SyCb1aIVdSqF55/IzJ/ngxAj2osvVe4MYgiDHsXQjeU+Jos7p9KTqAKJdajn3g0wwCubOt5/Yg7OjX/4KAiWQWmHT5WEl8pReCowb8zSNdttRWxon0Mjfeb34gF1kGFGZ92lY8FHg4iHexm4lMeTNw5tKzUfH8Szh7q2MJFzvu9tw1SO6fd6ooa0Eo6TG1w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 1:03=E2=80=AFAM Kairui Song via B4 Relay
<devnull+kasong.tencent.com@kernel.org> wrote:
>
> From: Kairui Song <kasong@tencent.com>
>
> lruvec_page_state_local() clamps negative values to zero on SMP.  That
> is right for readers reporting page counts, but can be wrong for
> reparenting once MGLRU updates the counters without the lruvec lock.
>
> Reparenting runs after the forced stats flush, so a negative is a real
> balance that has to move to the parent, not be discarded. We will
> introduce lockless MGLRU promotion which may cause following problem:
>
>  1. A refs CAS on a folio on the child's lruvec moves it from
>     inactive to active, and its active/inactive counter update follows
>     as a separate step.
>
>  2. A concurrent isolation of the folio reads the folio as active,
>     debits the child's NR_ACTIVE_* by delta before CSS_DYING is visible
>     to it.
>
>  3. The child is killed, and the two __update_lru_size() calls from
>     step 1 land on the parent: NR_INACTIVE_* -delta, then NR_ACTIVE_*
>     +delta.
>
> The child is left with NR_ACTIVE_* -delta while the parent holds the
> matching +delta, and reparenting the child's raw value is what cancels
> the parent's credit.  However, if the child happens to hold few enough
> folios for that counter to be negative, lruvec_page_state_local() clamps
> the child's negative to zero, which drops the debit instead, so the
> parent keeps NR_ACTIVE_* overcounted by delta, and its active + inactive
> total overcounted as well, permanently: the child's local counters are
> gone once reparenting is done.
>
> So use a raw signed helper and reparent with that.  Ordinary readers
> still keep the clamp.
>
> Reported-by: Kunwu Chan <kunwu.chan@gmail.com>
> Closes: https://lore.kernel.org/linux-mm/CAN_Opa-+nb0vxQ+HsENCG2fEEMZoxG9=
Sy_DBC4CLkWjNLzDWKw@mail.gmail.com/
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Reviewed-by: SJ Park <sj@kernel.org>
> Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
> Signed-off-by: Kairui Song <kasong@tencent.com>
> ---

Reviewed-by: Barry Song <baohua@kernel.org>

