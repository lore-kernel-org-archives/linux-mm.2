Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF8B5606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 20:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g/xlY7sU
Received: by kanga.kvack.org (Postfix)
	id DE3A16B05B0; Mon, 30 Nov 2026 15:55:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D94696B05B1; Mon, 30 Nov 2026 15:55:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C5C066B05B2; Mon, 30 Nov 2026 15:55:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 99F3E6B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:55:09 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BB410140C2C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:55:08 +0000 (UTC)
X-FDA: 85492990296.18.7FDC37A
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf22.hostedemail.com (Postfix) with ESMTP id 49FB0C0010
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:55:06 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="g/xlY7sU";
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf22.hostedemail.com: domain of mst@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mst@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796072106;
	b=ix95s0BQbIDOTNyTc9USJolEQ67AATd8giY9hFA6pDe1k7BmOYwgtiqqWKYCg9RQISg+pU
	2ho66+cD7AMioMy2zbPdcMS0sLJJZz0zOsxV4/ACVd+xKL2yf6mSTn6aUv8NpCBny9Rm09
	TGuIQEH+9NJ0zkq4Djp/n68cF+TYf2o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796072106;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KQvPrbvq2iYtf9D/7eS3ndT7yXakEES4mPXnrhB4mCk=;
	b=d8rnkaKUh92TGQpB6UPfUkVwjFsjt+7bvXij0akKMFT094IILSZwwUruBon/V2MKsxee5l
	nl9CO6cqcmDyzU9415rAUY1/pYr3ueTqeXDlKoZSCfW6789jmQc4LQ8ajm5ok9V5gNBmD8
	YTPJSWmjIbZmbXaxejlEJS6BwPL087A=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="g/xlY7sU";
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf22.hostedemail.com: domain of mst@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mst@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796072106;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KQvPrbvq2iYtf9D/7eS3ndT7yXakEES4mPXnrhB4mCk=;
	b=g/xlY7sULWwkIiL8gRIBaiGxqTPvn76zw4Aeqc7c5XFjqWyVr9wiMMM8/zHGYG2kReNHGX
	POH8ROejzwFFhz392Q3c/FbEnrXPe5k4f3K0v0s1Suho7RH8GrzeJwT3hxLaDOtnft/Amj
	3ehVEoxW19dGX0qhQDxDoRGAgrWsp9w=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-217-xAvSlFgjM5uI52R-ZSz4cA-1; Mon, 30 Nov 2026 20:55:04 +0000
X-MC-Unique: xAvSlFgjM5uI52R-ZSz4cA-1
X-Mimecast-MFC-AGG-ID: xAvSlFgjM5uI52R-ZSz4cA_1796072103
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4915ba023d4so7060868f8f.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:55:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796072103; x=1796676903;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KQvPrbvq2iYtf9D/7eS3ndT7yXakEES4mPXnrhB4mCk=;
        b=W8h1a9OvQdRobKUBxkBjIhhzerpH5L0+hWeCikmUpLC5VFtkGXjxFtbz9tj5+atdY4
         NMrR59LkKPew/OO0V7ZJomwQwU9IAcAgGNNuPBoCW8kcryHLFs6XSxaQB5TtYQ8u4Vqt
         R8s24WniTAhMZ8llbJ1+LDPW0i4Ro2N2LxSGsOETIVWlWVc584NbBInUAd9kckic3Qyz
         t2hrVTOocHhldCsoVup8P3NjFCUbThqfonPBrF53rE0tzlFpsQAxP1/652BkCjLhPXth
         ya/T4uB7ME7e1UkrYsubVl82EJEh1Cgy53VVfJWSq/EYHTTkLi79egJIYYxV6F2Vo0ej
         0k/A==
X-Gm-Message-State: APuU4Z+SLbWg8H0sWXb+0PWt2keiRyrKo1DbTon4SF5Pk6vmLRD7flVo
	FSw/iNwXlDLqdQlH9ULIy1Pd50FBYOUtA4C8lr10E6T7JswkxMMVxmwR3Dnh4GTEt3Vx0Tjq9Ds
	UOtn9U/5HzU06x0cyi1I3DefDYQBfBKCxH8zMxWKsmcZE+ir98mJ1
X-Gm-Gg: AZFdTZfhRlCs3eMziQMq2YP8uGu5tR+cpJlNDnTPJmMqxi9JIOJYNOjDzdGkTAGg62V
	J6rA0ZPMBed1OPjnr86IjJGER532OCVcjV6bIIx5xXDNE3KrXVgh68X9S0Izby/cqifmYjsFEOv
	fvBM5l7sRIhlHBh6mCpJIgGeyAdPVObIXloLC5Ow7MnOpHe4LzOiUtH3DxQnM7e0G6/depc35oU
	EtT+GoBIWFS3Asx2wWN1RZgN4mTKtrg+wEBx5GMEfmaCx72OYyGVGxJKWXw8mBeQb4kvXVt3AX4
	omq+iuMtJVh8o2FX5UmJIuRJiY0X5Kcede5/OLNli5VoyLfD+P2T9KjkaS44wOmTUCReUNCj5J+
	AXIVnvqyR+DS6xCv26K+3sd/50msET13X/Mdj8bsRRzo=
X-Received: by 2002:a05:6000:989:b0:4a8:2fb7:e610 with SMTP id ffacd0b85a97d-4abaab6344bmr68163545f8f.2.1796072102585;
        Mon, 30 Nov 2026 12:55:02 -0800 (PST)
X-Received: by 2002:a05:6000:989:b0:4a8:2fb7:e610 with SMTP id ffacd0b85a97d-4abaab6344bmr68163525f8f.2.1796072102024;
        Mon, 30 Nov 2026 12:55:02 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f1b2sm62000803f8f.25.2026.11.30.12.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:55:01 -0800 (PST)
Date: Mon, 30 Nov 2026 15:54:57 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: linux-mm@kvack.org, Andrea Arcangeli <aarcange@redhat.com>,
	Dan Williams <dan.j.williams@intel.com>,
	Dave Hansen <dave.hansen@intel.com>,
	David Hildenbrand <david@redhat.com>,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
	Luiz Capitulino <lcapitulino@redhat.com>,
	Matthew Wilcox <willy@infradead.org>,
	Michal Hocko <mhocko@kernel.org>,
	Nitesh Narayan Lal <nitesh@redhat.com>,
	Oscar Salvador <osalvador@suse.de>,
	Pankaj Gupta <pagupta@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@suse.cz>,
	Wei Wang <wei.w.wang@intel.com>,
	Yang Zhang <yang.zhang.wz@gmail.com>, wei qi <weiqi4@huawei.com>,
	Len Brown <lenb@kernel.org>, Pavel Machek <pavel@kernel.org>,
	Mel Gorman <mgorman@techsingularity.net>,
	Andrew Morton <akpm@linux-foundation.org>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH] hibernation: clear PG_reported before saving image
Message-ID: <20261130155348-mutt-send-email-mst@kernel.org>
References: <ffe1dcb7e4c7975e072295af646c69d08f89090d.1796058103.git.mst@redhat.com>
 <CAJZ5v0jRD-KAFeH_RSneS9+hbm8K5h9koN7v8wbUG7-34f4f2Q@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <CAJZ5v0jRD-KAFeH_RSneS9+hbm8K5h9koN7v8wbUG7-34f4f2Q@mail.gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: pmnShRCN0O1gMjDZW4etCSyZrhnPXzoqbBMWhvzu89I_1796072103
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 49FB0C0010
X-Stat-Signature: yut4em8e4csqzgrfexkpob35bwfznbzt
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796072106-521832
X-HE-Meta: U2FsdGVkX1+yirPk7XzBZQzTz3XFMKVQ/gV/cL40gzB8GBntFWor9n0EpXQuuuA+7RbLnfq7BrYc/8+8RCZCFf8OeV2KYjaLODlxhAEqv5dtBGDRjP0t0COvt/r/yJzYgscjFeoPRFsfzjIfV3vyDB92YG4mUQXFKnmgevA/2oX8cCAW7ChaXkGbqVfVDPlJoxxV3/KTCTsUxJam4VzuAKToDei5KkOyozUCdnqzchBeo9sxxyIMLrYnP1+SfOInB2bhdOruU1MpB+hrbtNrLebvPrPbyx3ln/C5zddlB2YdlJjW+lV47BAgGeOMJLeCZc3NeAvRUQhSlpuwBVxq3QqE1osvXmGJ4pAcArHzIAn1sGpLSkSKeMbTlJicTGTBMac/vmSVkkL7ITg19yWFF09l3WNW+rGvP/AvAeOjgSDQiXPrdyTGII5iFe0Hhyp/80JgOw9t+OOYe8jrrY7cHaTdbxW3L6d4bNSEkKKJuHnwvEtymbgYuMSkLD3B9D/ROhmBCbnC7/DqiXgExFgxMDI/RiKOw2xL+/P1Xv/szhD+/1JbaJM9pW0AcZx0x2Sr4BDEBr0K9Q9JPNeBP/M+WCe3XHkRhqKa6kw2ENrvhTI7YvW3m3nQ3WfwH1mXdKPKOJTDqm6jvzFzTLb67ZXnK5QxYXJXc7E9aUXWPeDYQeV30wAjlX97VejcdG2ZPYlg/KFhb7wdHDQm0224JhcP2+YGCMlllpFMfDR6X9Lnqmt6cV1QZWL/k+VmUDwwgEJ0MyoEF/fc5QHpritx9flWtJo9bn1YLKWADlMDBMm3pCB593hp7jy4SFm8THwP1mYdNqF9wJ0DqJ/wfOGZBrhe4iX89W9kgqReq1huqIRKKF+08GaYBqMVd2RMN4rdCGIaosh/0OzMV19rL+vLcr4IWDPivntq9H3apVy72bWMSGIv3MaulPCu1lQZkSzz7xznKzRVPYRUDHb3YdGumYK
 xTNYtT/B
 Z2QR0cG+Erh87797jjYQTYJ+Z30LVykjAnwGZYL5gZ5A/lqmG8tIFwQVHC+SSWetjbggLfqzvHuT2nTKjgO86KqI11QicS6BNZvV4CBkrb2J+Quxcg/OOtV7spXzBBtNVEthz6wpzyEPvgEpBdM42rrbd48QdOUojfOb8jd/a6OnpFLVoPPG6CDhJ/VkhqALpX6dCzH2c4WIZ8cQW3mHfu9++Mhs7OjTDkPtku3kg6o8DJRfjqHPM2phpjmyFdaYSQVAGNLgdOHSt5mRiyTxyUhKcp07Q0EYhgtf8MoTxAuebSQUyZcpoNfwYcYeJQUMeOag4+gwtSv6W45gyD+YTYqEFqbSqYAFDhBiYnZJyY3aM+R6/igg8SO+PzU3RWOZf9l/lxf9oIWWO0lmisHftLEtSxJ+/0LqyjPDpTQS4IoVm8DFbQsrHGRTNAKCJ9HjEWOyR2W2jRaqNZLP76bHHzM9hYORsTh86sGr8m5SqgtPUfS4ZW92vr+WcuAGGbsfpda/jI9Z1hEN0jEMJuAGRzfH/2dzSvTrc68qjrhdfc2mPzpdGcReyh2bKfGbDRlBJeyDPUz9f8a9vGhY34GSTPFIyWJhkQpPUMzNxdzdddZbFEFvboakIbqkmhMoQny27g4ngDVyhbBtbSyIPXFDAaDuXeCIaSVoS/3S0ClKCsGuD8S0mg8GnmCEqgRRQaXwDdlqHftIwmRHPeg/7ewD2kjAD+MNZW8PDIxoFCKvj/3r8rpWWV4zLMk7Pl0g8AuN4JuYvaZ6AGXgnVD4lrr9FeXGorExmzplo/cuORZwnkImn8chfYWAoOf0kz+AYTivGWsIyC0cBGKij6BvSo0+xlIZBYZstlS16pW0DnqWjVa78ePK1s8v7mrOfHfIGLupPOlVxKMQ9o74PM4IAYmRf/w90VjbOCdlNtz94oURE3idhXcw8lNQQ4cHrlBa+T5pV9CfN9yz+MTSbG8VTXZOGXB67Bw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 07:48:25PM +0100, Rafael J. Wysocki (Intel) wrote:
> On Mon, Nov 30, 2026 at 6:03 PM Michael S. Tsirkin <mst@redhat.com> wrote:
> >
> > Free buddy pages are excluded from the hibernation image, but the struct
> > page entries containing their PG_reported flags are saved.  If
> > PG_reported is set, then after resume, page reporting will never report
> > these pages. But this is wrong: the restore kernel may have written to
> > these free pages while loading the image.
> 
> Why would that matter?
> 
> The image kernel will still regard those pages as free, won't it?

Well there's presumably a point to reporting right?  Specifically, I'm
using it to free up host memory.  Currently, the host will not free this
memory, and it could.


> > Clear the flag on save.
> >
> > Fixes: 36e66c554b5c ("mm: introduce Reported pages")
> > Cc: Andrea Arcangeli <aarcange@redhat.com>
> > Cc: Dan Williams <dan.j.williams@intel.com>
> > Cc: Dave Hansen <dave.hansen@intel.com>
> > Cc: David Hildenbrand <david@redhat.com>
> > Cc: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
> > Cc: Luiz Capitulino <lcapitulino@redhat.com>
> > Cc: Matthew Wilcox <willy@infradead.org>
> > Cc: Michael S. Tsirkin <mst@redhat.com>
> > Cc: Michal Hocko <mhocko@kernel.org>
> > Cc: Nitesh Narayan Lal <nitesh@redhat.com>
> > Cc: Oscar Salvador <osalvador@suse.de>
> > Cc: Pankaj Gupta <pagupta@redhat.com>
> > Cc: Paolo Bonzini <pbonzini@redhat.com>
> > Cc: Rik van Riel <riel@surriel.com>
> > Cc: Vlastimil Babka <vbabka@suse.cz>
> > Cc: Wei Wang <wei.w.wang@intel.com>
> > Cc: Yang Zhang <yang.zhang.wz@gmail.com>
> > Cc: wei qi <weiqi4@huawei.com>
> > Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
> > ---
> >  kernel/power/snapshot.c | 5 +++++
> >  1 file changed, 5 insertions(+)
> >
> > diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
> > index d5dba0e50b2eb..82775e91f79c5 100644
> > --- a/kernel/power/snapshot.c
> > +++ b/kernel/power/snapshot.c
> > @@ -1274,6 +1274,11 @@ static void mark_free_pages(struct zone *zone)
> >                 list_for_each_entry(page, free_list, buddy_list) {
> >                         unsigned long i;
> >
> > +                       /*
> > +                        * Free page contents are not preserved across hibernation.
> > +                        */
> > +                       __ClearPageReported(page);
> > +
> >                         pfn = page_to_pfn(page);
> >                         for (i = 0; i < (1UL << order); i++) {
> >                                 if (!--page_count) {
> > --
> > MST
> >

