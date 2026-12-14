Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7220606A336
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 11:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XH2wXvsx
Received: by kanga.kvack.org (Postfix)
	id F02146B00EF; Mon, 14 Dec 2026 06:27:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB5166B05B1; Mon, 14 Dec 2026 06:27:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA29D6B05B4; Mon, 14 Dec 2026 06:27:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id ABE196B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:27:23 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 47D931A0333
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:27:23 +0000 (UTC)
X-FDA: 85542362766.04.3D924B8
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf03.hostedemail.com (Postfix) with ESMTP id CCE9920005
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:27:20 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=XH2wXvsx;
	spf=pass (imf03.hostedemail.com: domain of mst@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797247641;
	b=L+T2TxYm8X+COuYWwOltdCjuHMUV7SZk0oH+d2RUIKWIKhajt+yZ8XzCTdgPeeJWJnk0kH
	rGcBSXvM2jQFY7DD8UiPssJXZUP8wn3esI16ETmBgoNmvbCKNpizZ4IajUta43RJofy44R
	aATBvFN8RK8Vcqsb441JPSQkhm5HwKg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797247641;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o1HV8WwshfPmfEMUdqMW731bxxKDFaBSDBAbWkB0hBA=;
	b=Af8rtcHQWURqJQsh8AQZkrponYko6X6MdnO+zMk3E6XM1TqAdgVF8mU8Exxv3v1YiSNtz3
	NvGarczZ79EabjPHLok8x9CVU/R49ckvnIBos952bEf/CDtU5EmWeK91Wd4/11qwFoTeHE
	ZPree3zi5ZdbjtwBjUrH4ltKZan36UE=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=XH2wXvsx;
	spf=pass (imf03.hostedemail.com: domain of mst@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797247640;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=o1HV8WwshfPmfEMUdqMW731bxxKDFaBSDBAbWkB0hBA=;
	b=XH2wXvsxI5C+pSmE2z75qPV0l3bkDEXJrxKgpJ3uxoCPXQM57000rkSdi46PUt2fTchQpP
	k01mWY+aLLZhVoNfNJRKoWSUgCFUey68cgjDwekCXmpBpHi3crnTpkAievj9sx1AYIvH/8
	3gqMum66RXPlgcf8nabswEHcBerJnAw=
X-MC-Rep: binary re single
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-673-Rl5A758bN-uBQL1N3_P3dw-1; Mon, 14 Dec 2026 11:27:18 +0000
X-MC-Unique: Rl5A758bN-uBQL1N3_P3dw-1
X-Mimecast-MFC-AGG-ID: Rl5A758bN-uBQL1N3_P3dw_1797247637
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48e011829easo1922315f8f.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:27:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247637; x=1797852437;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=o1HV8WwshfPmfEMUdqMW731bxxKDFaBSDBAbWkB0hBA=;
        b=bSWIFzw/m2v2i5huNl80cSbp0AV6gh14Mx4cXI9+i2qXgrbAjI5HKs9RGaMTIyxJC5
         mhSx3hnPbsBEWRRKs143k4Q/gIjq6NlLRczc/QpaLFelX3Bwx3LvzFsjp32Ez72ICJ1P
         o7Secwc2OJqsC7M5PbqHuSNAVybfHrKl8YXHNe573UTctVSNIC/eGd9oE3/SFklyCO5u
         /wTya3jJRmOwwd83cCZb5oJkS2spmDdLwGMrKXksNEg/quxAaG+YW0asRDskzYO+VJM+
         Zmmb+tjtB0xstJLQnsCswxoSiogm3ykMhvXm3Q00kINFV+eMklorxw5LgMedE/e1s2Tu
         BkmQ==
X-Forwarded-Encrypted: i=1; AL+hErGOoe4W4xLSjvqsR7HMbrS+q+mvxTD6dBQeEDbFQJbBI4O2vFvmSWXiLlKsmZli+WttWVQHUHst+Q==@kvack.org
X-Gm-Message-State: AB4q+uGQNoZzfH1Ev4L1D/1wQlhQnHRXh7WF6GTei6Up5hdbtA5V0Sx2
	kPbI6E6clAMQblIshe+tl3GdvyWXKn99iuO9WCfUP+INe6Sa2GJPTWcjBYdrqlAXBODI+pX+Bun
	R+/AXTHlGHWXWclaiUcRI1cVNA4jVcAwGa/MpoAHQVouMZ6IUR2PE
X-Gm-Gg: AZFdTZdlRJgl69ksX/QwOC6WSwCRZE+i3p4agBEPJ+lK2GW3+g/FsXdVU6tdTB1A7b/
	Kj2t2yJhv79ErH/1OqUKdaDLfggQeBSwbxLXdIsaXEXB57UC/vRGOgNfXvQ8taOEoYKoPQ+Wuic
	SKakUDHc7FvhNTR5ZRs/MrLxLpXlJa+O9omor7vpmk6LxcwCntFVjrsSs44YG3V5gWx7goISG0L
	wCH2Z9sIu07frqzMtHeKyjvQqmSD0jOFdW8cBd7aNVyQ+wSxGDZh0CAI7WjpvdeFMK0C7I9RPE9
	NT1b9nYEtIXO5kFbYaYr3wk35mqxm4q64FT33wzUldzJToCG6GdgTOEdtSP/Pm9zyiJ9B6yo6FR
	xvpv+vknCCBNXpKUUI7uyoXzwdf4VBclb0wepAtG4nQ==
X-Received: by 2002:a5d:5d0c:0:b0:4a8:b60c:e129 with SMTP id ffacd0b85a97d-4e55a8ce71amr9767421f8f.11.1797247637130;
        Mon, 14 Dec 2026 03:27:17 -0800 (PST)
X-Received: by 2002:a5d:5d0c:0:b0:4a8:b60c:e129 with SMTP id ffacd0b85a97d-4e55a8ce71amr9767352f8f.11.1797247636553;
        Mon, 14 Dec 2026 03:27:16 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9c235sm9558346f8f.33.2026.12.14.03.27.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:27:15 -0800 (PST)
Date: Mon, 14 Dec 2026 06:27:11 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, linux-mm@kvack.org,
	Andrea Arcangeli <aarcange@redhat.com>,
	Dan Williams <dan.j.williams@intel.com>,
	Dave Hansen <dave.hansen@intel.com>,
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
Message-ID: <20261214062615-mutt-send-email-mst@kernel.org>
References: <ffe1dcb7e4c7975e072295af646c69d08f89090d.1796058103.git.mst@redhat.com>
 <CAJZ5v0jRD-KAFeH_RSneS9+hbm8K5h9koN7v8wbUG7-34f4f2Q@mail.gmail.com>
 <20261130155348-mutt-send-email-mst@kernel.org>
 <7b6ada93-5fc6-41d7-a6d5-afde4b0b550f@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <7b6ada93-5fc6-41d7-a6d5-afde4b0b550f@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: IQ9n5gjHJvQCV0EF8ARg6YNww7W8so20aSjo3oSbWeM_1797247637
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 1nsfh36ny8u9rto84g4kdrjca8nobxrm
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CCE9920005
X-Rspamd-Server: rspam01
X-HE-Tag: 1797247640-622952
X-HE-Meta: U2FsdGVkX1/i/ZZPU6JGpSO/jCQk4yoygGEAyeaBZ0T2Yf1AHvRjZZKC2Ed65YCyeKm/6fTvOLZ7Xcdn4jRmhJ+AprP3BBJGjNlxdakG2GaEwLXRCu/Rveowzal9Tu7u5H0Ck6rZRPKqAGSx7IyRiHDmeswC5XgAz3vxhp3WCvVNcFfwQi953nZskSqjU0FJeYDDwO/r3IOp1hpWmOS0YHHolf1yJSUenOEDMgtVh4cguBPZmJ49mNO+/CgV8Xj9Etu6D6732aajEpuh+35HPK9BX19TcjZdxbhFJfXffpsKplhD1ihf8R0p6L+6ePDhd0M5RYLkp12/q0Z2lUi3RJ57YY4UvBd2eYq1nKpP2Jru/pEFQZOFNK15YebjfFbyMMRROmrpP4DKyrfcwyo9+r2lZ0npgYe4CrCSUlPkQDgnptgk2iiFMn/YIMs7UuIvP+p2vhoopUGzv+NiAwIxqsYfTeKWMVO9moH4OF7tgQmhF/FgxUCYZkqdW5Z/sE2SWKu1dnt+dF77V7JgEffHEAdpkmFDIRh6/ukWOYTW1ylsqV3UKR1FtMzPpmItoTITubQFLClvvYIReCQMy8jTcA0DErF4N1wFRb0IZ7/+ohjuV/Z3o0rq44P+gCmOKaVZSzbpJZjiLWt2T0GZHGbtoTNTyfUjzWbF3uZFM1u7hyzQ5fxz/LGg5hI15GC64odLrMOmvai378Up338lPgSwfZh/4/4Vk9Ii/Nk65/BfUbDw5qHcyg6mHEQ/5o6EeL3sYnnrEThhO/xsRyVyfPCnZyUE+9uQ9BdSiwuAQFH78hP4l35njuimb7eOYLVUpmx8wHWWCk84nld3T42Mxbz1N8eTPvl+gcZTP/vehYv5AvNQV3TNVKuYApXoeDjO5dXpSRl3xW+tk8/dqe5iVXH3WYOEWspIEBzpf5pdF+Sos2CydDXmLwPgrR7jr0Ayj1bL4UcJ+yNtRZXuWLRvc5k
 hLgCeI2K
 tXcSw7adqR4cfv2tIuVDJlVVk7zAmSsPI0hDmVSsQ5HLEnb2PRxW/ra2UZdSVJRTyz0j9nE9T1/cfTG+eOjd63//VIs9C80OvI5nDqCiFNUPe2rOPTjshQ1dX/LBU0LB8/r4dTaSve4yQ6QJOJddIb8Sl8DPoPFMnUlpUJC0k6MNqO+aXqHXv/d7AYcGFgoqczLf63Ibu5EeEcFcksefCwKQv2BLKmc/o7AB+ayV3HBCioCCECKpdQaWwXB6sbftEpCyiN+9ox+V1vLPquNWuKaaEVQEpQyhKWPsOLnDWn/QdngDp8AjDEYvol2hpLcj59YlUFIKQeGpPrNaORDpwX669Gj/Ts3isSCr4i0RkR6wA98LZMO1ORtrgD/oPZqtI3ktSqM/sss88oFvSo1dlRHj63lLvq7IGcXBnPQ8PjqmgwuQlay1EMhmrJmG47LcBFewD6l0DCGg6Pc3RetgmqO2i/crsYWUBGO6mH1Wc+ue+k7IfNg0UT/eI7NORYkmLyS8qZwTgWeN5enMw2JxKPfi7m4eWfbMrC9hOUkNSI7GtBewx2AGJKl+ATGvrglcOhr6B6LYqcchM9D06I96pI/8d6rba6itJhtct6BuLbeDaYzXoWvpliEZPFuySaFh+5ixCHfsTiW7QfqbBo566UF335EaROVNZoVl/gZv5AvwUXEhKC6fwBxkw0OD/TFw9HYkEmvhWqbdBDiZYAWHvoNjv1muDG+BGQVNe2D5+T581I3t87DCJ5XFOnKMa1E9Tu9VLG0dIfHT/KbU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 10:37:10AM +0100, David Hildenbrand (Arm) wrote:
> On 11/30/26 21:54, Michael S. Tsirkin wrote:
> > On Mon, Nov 30, 2026 at 07:48:25PM +0100, Rafael J. Wysocki (Intel) wrote:
> >> On Mon, Nov 30, 2026 at 6:03 PM Michael S. Tsirkin <mst@redhat.com> wrote:
> >>>
> >>> Free buddy pages are excluded from the hibernation image, but the struct
> >>> page entries containing their PG_reported flags are saved.  If
> >>> PG_reported is set, then after resume, page reporting will never report
> >>> these pages. But this is wrong: the restore kernel may have written to
> >>> these free pages while loading the image.
> >>
> >> Why would that matter?
> >>
> >> The image kernel will still regard those pages as free, won't it?
> > 
> > Well there's presumably a point to reporting right?  Specifically, I'm
> > using it to free up host memory.  Currently, the host will not free this
> > memory, and it could.
> 
> Hibernation in VMs is uncommon. Was this found by AI/code inspection or did
> someone run into an actual problem with this?

Inspection, from some code review. I think it's from sashiko, actually,
though I don't remember.

> -- 
> Cheers,
> 
> David

