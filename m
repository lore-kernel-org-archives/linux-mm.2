Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF1F0606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 01:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=O8GEpqg+
Received: by kanga.kvack.org (Postfix)
	id 947B36B05B0; Wed, 30 Dec 2026 20:03:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D0EF6B05B1; Wed, 30 Dec 2026 20:03:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7BF8C6B05B2; Wed, 30 Dec 2026 20:03:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 048B46B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:02:59 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 62BD640C8D
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 01:02:59 +0000 (UTC)
X-FDA: 85602478878.13.28F803B
Received: from out-201.mta0.migadu.com (out-201.mta0.migadu.com [91.218.175.201])
	by imf10.hostedemail.com (Postfix) with ESMTP id 2423CC0005
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 01:02:56 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=O8GEpqg+;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.201 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798678977;
	b=tftnwv/2FMb2tzR4Byan0uvvYFuwuTJzt90Tl6lVh6Lkxnlx4YEe+EhWlxN/Fe6TCWezfv
	CFeiELHdQGYy/ubrGoQnmirU/MSp5sOiLoyPCEPlgW/q/Gg7SjDcoHldlQVtAhB+La41JK
	mjCnDko2qGvow6FQaoOLibZXU0n9b4o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798678977;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DwoUBWmDhzlUS3AxZPmU0Fr544q3wjaso9f9d6J8GiI=;
	b=7PKfeBMZD9xC/iA8OjdFVOJoowe2YasKAVTw16ROUF9IrquH0+roLhVbiVfT/hUgcgAb7q
	5C4qVU1b7jxH3Q5NSU1u9WFJ0rpc6swwxRcZKZWlGjw6Ft/5YZaJg8/V568xK0whdN7hej
	G46hEMTXNbtVJqz8judaWQkKy9Z3YdQ=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=O8GEpqg+;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.201 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=pMZB/HXZcv9k/6xO0LNpSGE8H5vf8XOCLI4jlndFQAQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798678975; v=1; x=1799283775;
 b=O8GEpqg+2pMZz52c05oYs9JAuZ2M4pqXx5BGelXsEwkO39T4YLIlfJwBsgKbRqx/F3+0nPgG
 iKpVMzqFZyDGgVe+1Ry3+o+Y8Dc0gE+r9h29+0cKVbHw7O+IRQlnlqh0gfI8e5lCILPB83CDs/R
 3Y4yYPEgoWd+3YAdfMT3s9go=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id ed9fa27e9a4b5e9c;
	Thu, 31 Dec 2026 01:02:54 +0000
X-Mizu-Trace-ID: ed9fa27e9a4b5e9c
X-Migadu-Flow: FLOW_OUT
Date: Thu, 31 Dec 2026 09:02:46 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Barry Song <baohua@kernel.org>
Cc: linux-mm@kvack.org, akpm@linux-foundation.org, david@kernel.org,
	kasong@tencent.com, ljs@kernel.org, qi.zheng@linux.dev,
	shakeel.butt@linux.dev, axelrasmussen@google.com,
	yuanchu@google.com, weixugc@google.com,
	baolin.wang@linux.alibaba.com, liam@infradead.org,
	vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
	riel@surriel.com, harry@kernel.org, jannh@google.com,
	lance.yang@linux.dev, hannes@cmpxchg.org,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: Re: [PATCH v6 1/4] mm/mglru: add MM_WALK_EMPTY stats and tracepoint
Message-ID: <azWptqEPwSvPhvoC@fedora>
References: <20261127061630.11290-1-baoquan.he@linux.dev>
 <20261127061630.11290-2-baoquan.he@linux.dev>
 <CAGsJ_4yokTDkw4zB9z+ezvqPADB2egRyZ6FYj8VEs5Ruh+h0Dg@mail.gmail.com>
 <azNPIk0xq5F5ZhRs@fedora>
 <CAGsJ_4xp5NgktPhuyKENsj8jde=8=oPpsnTawXLCvob=Nh0JxQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4xp5NgktPhuyKENsj8jde=8=oPpsnTawXLCvob=Nh0JxQ@mail.gmail.com>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 2423CC0005
X-Stat-Signature: c5jaehw8unui5njcryqzydj9xhgcehce
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798678976-315521
X-HE-Meta: U2FsdGVkX1890nZYArFtmPE4sYUpVaxSN4iUPui2nB4yiuDrzAXHa4GlDolfJzQxNL7YQhiOCMfD22Mz9qlwWkx5CjIfKL9eTzfN4t9klVvpHquJTQtN3K00CrE7NSlI64YaQvykSg6XQMdu8628E/KZM+d4ygsH5S5s5L5kNngbwcyGItyp3gZq1oTrPO3dl9aYVAaTJucPX6M3SkvxCxiQMha5atG5ClV5gYilzX7AtjO/rpWcw6czYpl72CDnKeufEJPIYCLZqg5JejgE6FY5V1iNso1dImIvrFJg2Zik8qsanIxnBcxXCE2mriwZ+ctrNr2FTQU3dsCaCCaOsqdReQtD6kE0BOCBZ7Ti8Oi/kmdAWUyKPHZv81JvZs3N0bZuZ6NXC/cR1GryxQCXiYQCDtyO2NTRnU1qx6LPqmE2ZGdiM7U8EfHyPo1InoqginHxzET7VcuPcOQZ58Tnz/zizMvi9VWVq+oa6c4ZpudnWW9mt58TTk4+17kxT02OjMowf/gE7RkQmmr1Y5AAuZgEoUwF+6bExZOjz/blaXeqMTd9GAauT1q2wS9Lpg4NhZuigBar1PlUvMWnurLP9fAsZZ3oNyxzkCsDUCOxx0PM5stLjHee5zIp3qUIT9H57STm7HScTQrh1Kp9IYAerxXMOh6ttpv6zYjUeIdHbCI1nfAa/vZYKokOAJ4A51P4xxzW4RFFuyD6k9ERiwmCRwybaN3zAfSZU2nyiCxIeQxQA+Z6tU90GDwXNlFr23sFy0U/0ephRhonBoHh7rzfd79fNONtf86pi+TjtGfT70k5JW/rUVdT3zjMDSAxnwTlQnXUCVyOyytfNeg5Ob2ksy/WF1IEcrY6iFwytejo5DvY3fVXCI5pNID3b93fqg/0E73epIgzJCckzcnwyOpF7Ijc2ub83nG0w3khx9sN3KXs3qSYDOOojxhOS7+fu6tzauqkzDRS1p7VsGy1yXt
 xhzYXEF9
 xa5/ZorIHp8hG8JWs2MfVvdkDYQ9vOT/hlBc5JJrEZEVRWiPTvGVYWZfXimihsrtwdEWxsSjXbNVNWxMitwa9GGKwKB8sm8w0DereA4o/Rs7DTgB+5NZvDmtOjtu7SjQHLn/ywoIH/GRXqUcaSWV4Yw/cbJCHT+3UNDw110gMnxGjVJFnUOOl8aEqHNy3Ji2ldC8NevnvkuOLDYJbSKI8DuDB3DG5i7CA3CcTx8uMdB2u2JeFCOfy2DZhd/pTeQuJOoMqh1uK6HeX25SGBuRPmxjOJy223v1sSsIWXHM4BCND77BdQDESpT5NKTgMB+U5qg497ZqnlM8wh7GZvjS5vWB9JtpAQb+ar2iLyfg2n52oB37Ekee6+DTbANXIUxOv/vRUwmDGhWohk8gJV8TEuoOErTC/N9TH4i9xO4aJNcmk4UyHwCfsXDp6X7Be+qAZDuQ2BkteiV30hfNg6UtB9HmVorI3kQu803gdmJfvU3dEq1ntQScvzkeHY6ETI8eNWQ7rZlJRBAFGtaPTX6CRoAloli+75Pr19osvjHwPtV7Mlg0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/26 at 02:52pm, Barry Song wrote:
> On Tue, Dec 29, 2026 at 2:11 PM Baoquan He <baoquan.he@linux.dev> wrote:
> >
> > On 12/10/26 at 08:56am, Barry Song wrote:
> > > On Fri, Nov 27, 2026 at 2:16 PM Baoquan He <baoquan.he@linux.dev> wrote:
> > ...snip...
> > > > @@ -6010,14 +6034,14 @@ static void lru_gen_seq_show_full(struct seq_file *m, struct lruvec *lruvec,
> > > >
> > > >         seq_puts(m, "                      ");
> > > >         for (i = 0; i < NR_MM_STATS; i++) {
> > > > -               const char *s = "xxxx";
> > > > +               const char *s = "xxxxxxxx";
> > > >                 unsigned long n = 0;
> > > >
> > > >                 if (seq == max_seq && NR_HIST_GENS == 1) {
> > > > -                       s = "TYFA";
> > > > +                       s = "TYFAWEE";
> > > >                         n = READ_ONCE(mm_state->stats[hist][i]);
> > > >                 } else if (seq != max_seq && NR_HIST_GENS > 1) {
> > > > -                       s = "tyfa";
> > > > +                       s = "tyfawee";
> > >
> > >
> > > This is definitely not your fault, of course.
> > >
> > > These magic letters have been driving me crazy for quite some
> > > time. I'm dying here. :-)
> > >
> > > Now that we're touching this code, could we make the output
> > > a bit more human-readable?
> > >
> > > Anyway, it's up to you. We can always address this in a
> > > follow-up patch. Or perhaps we don't need to expose these
> > > stats through debugfs at all, given that you've already
> > > added the tracepoint above. That would also save us some
> > > memory in mm_state.
> >
> > Hi Barry,
> >
> > I am organizing this patch series to prepare for v7 sending. Thanks for
> > the draft patch for the human-readable mm walk stats. I'd like to include
> > it as the first patch of the v7 series. Would you be okay with being the
> > author, and could you provide your Signed-off-by?
> 
> Hi Baoquan,
> 
> Thanks very much for the kind offer! I'm really touched by your
> generosity.
> 
> I see this as part of my review feedback, so I think you should
> be the author. Please feel free to add my Suggested-by.

When I organized it I only adjusted a little, so. Then I will add your
Suggested-by, thanks. Thumbs up for you. 

> 
> >
> >     From: Barry Song <baohua@kernel.org>
> >
> >     Signed-off-by: Barry Song <baohua@kernel.org>
> >     Co-developed-by: Baoquan He <hebaoquan@kylinos.cn>
> >     Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
> >
> 
> Thanks,
> Barry

