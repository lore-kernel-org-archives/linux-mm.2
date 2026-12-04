Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33F71606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 18:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=tbRxOtI1
Received: by kanga.kvack.org (Postfix)
	id 339686B05B4; Fri,  4 Dec 2026 13:27:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C4286B05B5; Fri,  4 Dec 2026 13:27:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B2E36B05B6; Fri,  4 Dec 2026 13:27:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id ED59F6B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:26:59 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C6100C055F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:26:56 +0000 (UTC)
X-FDA: 85507132032.24.3827E8E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 05F40140007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:26:54 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=tbRxOtI1;
	spf=pass (imf23.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796408815;
	b=JrrOPd/J4bgcrHJxZqLzZlWbx1W3NHmURo6n1mfIF/+hTXtmt4g2KtD3GM8tn31ESyj5Sb
	IYxDBGGQf8o+3ejLm7Vd/a1cUmGvFWaHlCY6fEPm7jZZOjOPgjVwybiUY70BK90wPDAqnh
	TYm2KL9Dlq26AAKzJ2FchsM/RobnVrk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796408815;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JBqKex6DiqXL6+xEyz/99SdnvHCS/ZDhSblAC/oP6Vw=;
	b=7pPVPx54zTHgO4qoiZCjRMPuucSBDavCj9074iu72rNTt/ZnRcGuNO7gjWX0iN/rCVsgf4
	3/x+PQBmC2vdykhmHp76grdcTuDwz8l2aG/PxLtDL9N3nNMXswvvMKNECMBpS/9SNZqBBU
	E+nzS5yaPPpAdGOZl4AtOjIuiq04lFQ=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=tbRxOtI1;
	spf=pass (imf23.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3A29A45FCE;
	Fri,  4 Dec 2026 18:26:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DDE91F0093B;
	Fri,  4 Dec 2026 18:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796408813;
	bh=JBqKex6DiqXL6+xEyz/99SdnvHCS/ZDhSblAC/oP6Vw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=tbRxOtI1DrWHmhnnANOYQKV8GUA9ewg3ZGZ21GT2VrDr/VCLj+jzdSsKSxQaR/++J
	 a9uPFk4b0XPmklt6dSNsVDQqnk92bKTZSeEhmDs0stwv7ydXIG4x9OD6IiTi1oFwg7
	 Z5h2Qs3nmw+i7EmxAFFfRPqGqFfVNbcekPf3SQlY=
Date: Fri, 4 Dec 2026 10:26:52 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Usama Arif
 <usama.arif@linux.dev>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 hughd@google.com, baolin.wang@linux.alibaba.com, hannes@cmpxchg.org,
 nphamcs@gmail.com, chengming.zhou@linux.dev, chrisl@kernel.org,
 kasong@tencent.com, baohua@kernel.org, shikemeng@huaweicloud.com,
 baoquan.he@linux.dev, youngjun.park@lge.com, alex@ghiti.fr,
 linux-mm@kvack.org, riel@surriel.com, shakeel.butt@linux.dev,
 kernel-team@meta.com, rkeilty@meta.com, atish.patra@linux.dev,
 dgreid@meta.com
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
Message-Id: <20261204102652.df9598f8dbd35ebffcab0937@linux-foundation.org>
In-Reply-To: <CAO9r8zNZUt7-Aaw-xjZiGyZP8CNN2DqoKqMQcVciiinN_rEkFg@mail.gmail.com>
References: <axLYJ4jGuzVBHqZK@gremlin>
	<20261204153215.3310837-1-usama.arif@linux.dev>
	<CAO9r8zMNJ8kr1a2H+yF_Wa7GHoZ6vdSCVnc1RPjdD8y2TYgL8A@mail.gmail.com>
	<c83e5dbd-9649-4133-8d7d-0092928d0572@kernel.org>
	<CAO9r8zNZUt7-Aaw-xjZiGyZP8CNN2DqoKqMQcVciiinN_rEkFg@mail.gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 05F40140007
X-Rspamd-Server: rspam03
X-Stat-Signature: arwncgtaajtfpykt88tqt375xzdi5ciq
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796408814-163923
X-HE-Meta: U2FsdGVkX1+i2T6MzKVNOGWi9zc8KrHcxM8BdqHOqdB9H3iAsurVeMEpFboU0XdkSAOalBFqx3+Jx3RRUZMTMfePxGn7ukdbDjWaAkkas7auR3AQJOwzSdS4M/CQtcdPRp1biSYS6fRxrrFL+ovA1BZMvlgEQIMaIlgcAYr474x7Vf7n4PFinLGuE8Vex3pVIc/oGpR2/ID8wSJoOkkiD3QA0CHFDoU6pqn5KUZGFYS3imU0DxyAdi3CSfZq06t5iRetC9aLMrUA50eb5jrZaXviVm3OUPGjgC6nqSCJD4E9mEbW9pnlCGEyRD+Lbw3f1Clu+pfK3pSB4lRey9uyyVdWHegDmIJ9X6ho+hkvDRTZn/ZZ7VtWiPGCeXqZYLiojhex06udTKoPaPP9TJHT/D4/Q44IDfmUnzmfiLpEEqQGBY4Ub/dVaZCgiedtwQFxmXFo0vrAtygUlG7c7X96rzhXtRdlAd0wE1PF7q7Ctf5iY3spv4FUXjqqqltSXRkFSuZa1MLNYOXxgnCQ1X7gBmsDP4JAnDN2TrzaVthmeJTp/WmYOcZ1Ur9MyK/LXRtmi41ASdcoRQQnjxhoDHs4heLF9kW01pJSfszaxbg98AijGTshd8IEUkRwurjAUtwtKTkzyLpDwW9pxQqPl1X40BTZDjnO0lXphnRU1+zmmlw4HAnmEQ94AcLzW4uNbXIHJm5crTYpN8U/SLOGUUiseSAxffCxS1hHyEg1/Yx4cO/Ly4kZqBC6QRxspdbXbDtJpOeEx3IeAUJnI60POqlTEXDifwnqFSsrMcnBdYeykXam4eso+WGq8KYxpcNO0TlwbJ5sEncUsAkTOTNpuhuBL2f40a9FiBFlNcnIDvy3ZP2A06IWH4KKmIWhTO8ShjdgUs/YyGiXIDiOZyQOczrZDuZpuQBikYRQLtbE6k7B4a9DLNeGEzOeG6TfCqPqVUTB/ur+DoeT3tCQoGRqanx
 stjtS34I
 6AJHN4PsNtEG9Y9EcyDpht9oJGStREWKA8k4y7zNMwyrjCmnk7YMz20xjsPwh6ECElXeC9JU1dhzYfjbKTGbnn68eH4g5fp1ftW1OYBvdy7arAMC8vBNyuQSAatoF4rB8/KMKgwHQtwq6ePYGO7pSMe1XD46p80mHavpxiCt1mo++Fs3aIJ+wmG4WGPTu/mXazZIKXzLurtCwh7eLwJPkHC8rHDV7FsJXL4D0RHSoAsgTEJL8Z/jUxsXL5QHLDAG5WzA4Y6JH3ZGB+FnqLeqZixKf9yTOKROZvA/NAUuVSqqUZXGD90drz9KnJFb3BNebcIDF8L5gJku4Aq4/ETJumhzLuIcAGueAD0Eu4+ukSt4vjuIedLkqDmk1PoXFgh/MQKg3ugfngX03BbloTp/Hpp+Y+xjDUe5jnzq+9bDXIT+ncP4rJIMJzZtS2drNM6YdBOLodI045mVSQ33tW2v/b4KZpJ4iwL3ImUeS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 09:28:05 -0800 Yosry Ahmed <yosry@kernel.org> wrote:

> On Fri, Dec 4, 2026 at 9:23 AM David Hildenbrand (Arm) <david@kernel.org> wrote:
> >
> > On 12/4/26 17:03, Yosry Ahmed wrote:
> > >> Yes the patch depends on [1] that introduced swap_entry_synchronous().
> > >>
> > >> David and Andrew, could the patch go on whichever branch [1] went into?
> > >>
> > >> Also this is a slightly broader topic. I always used to send non fixes
> > >> on top of mm-new. Should I still do this?
> > >>
> > >> I see mm-new, but then I also see feature branches in [2] (or is that
> > >> just sub system fixes?). [2] also doesnt have a zswap tree.
> > >
> > > Yeah I also wanted to ask at some point which tree/branch will be used
> > > to route zswap (and zsmalloc) changes.
> >
> > Yeah, I'm dropping it again, I didn't realize the dependency.
> >
> > I only compiled the integration branch that goes into -next, not core/for-next.
> >
> > So Andrew should just take it.
> 
> Thank you. Is the plan that Andrew will keep taking zswap/zsmalloc
> changes in the short-term?

As far as I know, yes, until something changes.  Maybe not very
"short".

