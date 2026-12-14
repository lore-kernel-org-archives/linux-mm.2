Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75341606A326
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 21:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eKUoVu/H
Received: by kanga.kvack.org (Postfix)
	id 35DAF6B00EF; Mon, 14 Dec 2026 16:36:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 31E106B05B1; Mon, 14 Dec 2026 16:36:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 233986B05B2; Mon, 14 Dec 2026 16:36:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EFE8B6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:36:38 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 798B2804C6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:36:38 +0000 (UTC)
X-FDA: 85543898076.04.DD228AC
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf01.hostedemail.com (Postfix) with ESMTP id 139F740007
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:36:35 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="eKUoVu/H";
	spf=pass (imf01.hostedemail.com: domain of mst@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797284196;
	b=geqYyN+Uekovu11HMyqt5SvBrl6rJtKlWPVVWXZb5y18GI3NFkjor38PzcOUdxe19h+8dP
	Jq0nBd411igOKffR5U3ef7tnGFvQF564wV5E3tcTcgoYqVznf/zlR8t1/JGNP19zrM0+gb
	L9cpEatLamtpMLGeT3SC8siqkxxo8e8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797284196;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=upvGKeWxugEADHegh0PxRiLe/AceBrKAGu/eY5A+ggs=;
	b=GQ60KqYQL1ephZLO56HKozn2bGDIU+I3RxTPO64ycf6qRyNKIfSoLCPldkCwR9cgwS0ZYl
	VmHiaKS2sivVJNc//RCNaxD/4BfTfcVUcTTdhPdYJ0aXC/sgUMFz5ZirAsMCKSYcb6PR9K
	tSGvYuMUw512aEll+Z4WkXV+rEAtC6k=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="eKUoVu/H";
	spf=pass (imf01.hostedemail.com: domain of mst@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797284195;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=upvGKeWxugEADHegh0PxRiLe/AceBrKAGu/eY5A+ggs=;
	b=eKUoVu/HlIXXoA18bqTO5dRsCeYaK5PNx/YenTooepRyzZ04sjw0iz6sHEJ6Vx5zxm5heU
	NAT14iNNAPc7pvDTh2C21dJ36otJJkV8wUDI+XrXiAr89v58EFZOJsWN2CTAT672rz7tmR
	WxKw4Bn7Jv0AL8iAxVHcWkUouubNaMY=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-682-mQmYIqdtOVe4ZiGHfzqxvQ-1; Mon, 14 Dec 2026 21:36:33 +0000
X-MC-Unique: mQmYIqdtOVe4ZiGHfzqxvQ-1
X-Mimecast-MFC-AGG-ID: mQmYIqdtOVe4ZiGHfzqxvQ_1797284192
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4bcda4c853aso50633f8f.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:36:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284192; x=1797888992;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=upvGKeWxugEADHegh0PxRiLe/AceBrKAGu/eY5A+ggs=;
        b=Aio3nDGVBwaXGeJKZbTPgdIr+TNKq3mlbUrWyQ7HhmyFBT2Y84uxZUwFZONBjKcVzd
         o6e7V3zO0SDvnCllEI3+unt1EooLYpN2Kl8z+ob42uYb8a1Wwbr6NAr1s7KggEuvyBA/
         h16s7ldLf53Anci9xeCvpBg+Pkx/OTpLczVGVHo6kW6hvjzqOdPwirVWhrQ9PpPkYS/v
         t2ph05UhmdAVrPowUgoKJCdCbBnd6DYyZ4FDae1+2VWbs7MIR6aEQWlLu0kSyDov/H/D
         zQbo6xExc1uYRYT7WohYPA4QFVeAM3InchNfKr7GCYvaqxPEkeloyBFGeDgFSIDctJir
         sbzQ==
X-Forwarded-Encrypted: i=1; AL+hErEmov8FwcYDbjRovwVxzZzcQaJhlBJPbdJQNRXD2/olw8iX2FTIZP0LwOGnOG5JUsA3ko0g9K22bQ==@kvack.org
X-Gm-Message-State: AB4q+uE2CeJE7yppkZ6dzH4+TDL/uK4dAvpuaEyaWjs7LAhsAaS40wFg
	TPxANLC3wLHZIe5gn4cAsLC6n8jGsEvI+ykKwZJyPxKdy8k2vp44SYt0KsSGDsx1wooBlwvqMU1
	tknqFxoMT76AtfCE97umoqOxIW80aam8XZldEKYoH+qdJcgOU9jin
X-Gm-Gg: AZFdTZfLaZjsI/tYzdk7B+738CAexDabM66otb3zUxWVsuc4PUd2wY6OVxl5ZGP4sJR
	1dg7VoIa944xD4DkppaFb8aUOFsFDkjlvaT8pQuobZlssHbKbJ2pSCd2uOzAurVxWGvMaSP8bus
	EA0LLeEZ3xrpPzimbknG25tIhgfrYQcIr6TDZK2V5B/QaQ9X3UsZFtNGrlAK+bnJ0vUAWD5sRD1
	4N5lCsgq2gN4CTZD0l9GNJ+3adtDIElarPdKJDhtNJAc5XTpES0n6BEliS8Au4FABCGvkyDfsKV
	zH+b2YLeOcCWQYf4mardv9gwY+9hhRd+5IrLhCMeS7XU9Q7q/unRYaiB0NzVimiIkDeTt4vyy5o
	Xnx6l9vs85AQvoRs9OAanxjO3d4vvwOabUdd538i/rg==
X-Received: by 2002:a5d:588d:0:b0:4ab:6077:32a5 with SMTP id ffacd0b85a97d-4e5588f3344mr12842896f8f.30.1797284192211;
        Mon, 14 Dec 2026 13:36:32 -0800 (PST)
X-Received: by 2002:a5d:588d:0:b0:4ab:6077:32a5 with SMTP id ffacd0b85a97d-4e5588f3344mr12842863f8f.30.1797284191698;
        Mon, 14 Dec 2026 13:36:31 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90487c8e5sm486277f8f.48.2026.12.14.13.36.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:36:31 -0800 (PST)
Date: Mon, 14 Dec 2026 16:36:27 -0500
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
Message-ID: <20261214163247-mutt-send-email-mst@kernel.org>
References: <CAJZ5v0jRD-KAFeH_RSneS9+hbm8K5h9koN7v8wbUG7-34f4f2Q@mail.gmail.com>
 <20261130155348-mutt-send-email-mst@kernel.org>
 <7b6ada93-5fc6-41d7-a6d5-afde4b0b550f@kernel.org>
 <20261214062615-mutt-send-email-mst@kernel.org>
 <edd4b732-9aef-4342-a2d7-53b76a7ec716@kernel.org>
 <20261214125230-mutt-send-email-mst@kernel.org>
 <632c8f66-d614-4f62-90fd-4563bf48c4fb@kernel.org>
 <93b8f781-b259-4fd2-a1e4-73d5367411d7@kernel.org>
 <20261214160746-mutt-send-email-mst@kernel.org>
 <975f5984-8257-404f-83fb-df3c72879069@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <975f5984-8257-404f-83fb-df3c72879069@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: deg4OBWylAIyLNXOzRg-X5LN-dEe8NyoiBTT18sdsik_1797284192
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 139F740007
X-Rspam-User:
X-Stat-Signature: 6feg6xmqh31gefxisk319y1i68d4ze4x
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797284195-405264
X-HE-Meta: U2FsdGVkX18QUOF3Hj4O/ymaNrT8yNG/u1o4zvWVUPEok0CHeyGm7+6j+bGkKs/rfEso45rz22NoO58I06HoCHSXr7dedcl3CktAlzhurugSDQofm+/gCdFclfEs3qhqoP4CX9CrSEg6ZOxMBHS77Wg11yA0+QWKUUIvfrRKXJZome+1MNknz3TYqP1LflyYq73kO/GNq/lkNwpV7r0d1CF76FkkmgGQCXzrwX8l50bFjuSd1cthy6Ptdcdm3tGO6Vfl0yZx5gAAgcXWZT9ehlH6sFC3bGLEyI/vOx7+LfuMSAh3OEyqz4zmfoa9UTOKdBSFbydRJg6DWmZ85NSDESUyDz2Rr8Kkly7KoBReQIdlpzSGRX7530SVaupyMFKFbyfN8nNsNRnYSOkRTrsZY1SFVFGxQJltiGgnqGoTbbiEuiCf3O2fxfOEd5VYzf5XYzwE6asFDPeeBQjFgNB8IAkFjXiUF9fNjYx/WXEkL6/T2Le6+AvPEULZUehye8FLNzIyYr0ThsoXlDx8kbnHkTL9KayHtFY+TG+p/Vz9Cmicc4K3J7ETjpQvrSzrvDR7P9XjmdXpkrUk6Z8w6lvE9bEzje8zGxv9PGUEZhzzP8Cmfwzd5E1+fvcxaad6uSF3nz6Pb4f7k6r8wkRT2wjCWtEXwIKd+Agli7HpxZvkugXGthr0CJywIVRBJGQhf8I4DVLZlUow1sJH9rNj29F4BkUFKiiZcoMZ6F0NB2q2q70BL6PwqI+pQp8/4TTwY2FgG1OQDFuUiHtKtgwd21S6PbsWFTjpopowQnDKOaYwIiFU4B5K+Xt0aWmIT2qUNv95dicxrHRgo2fRRxfO/PRqMcyezxeB7ZKcIIQRhK8tYu/sEkWEhI6To4VpC3XwJiDZ2HNKOn0EGvWimisPPCWO3izwVgpfAABxO9OBOnczpbfRWL0PT+aIIcVuUlsI30J1nEFag9KaAQj94mlWRjP
 CqHDVS0e
 Xys2lrNVm8xpX5dx+yVU/vgFhohBssa4eyMmbgetRQVFW0NqxM1cGHVNIjn0y1k/UUWZSbr3Gs/eg7wQbiYE4t+kIl8c1lhQ/dJD3AmJ7sWTFXzfeg6VtW4Nz07RzutzfAX8hWi2kxj++XTdt5gv6FysRILyaqj1p8oZevVK4BC8Hj3H/UeIbphi4ZvR11pz8bzDtGXOpWCq9OSlh+WBACp3gg0LZ9XN8lOFaSM/khDWxjhmBpPYG5g+z25hIGQB4RtN9+Sz71o6sfhE9VwCK3uTHMV9rqpqXBwJC97s+83B0k5bRHw6Lau4foRWCNik7qp9zP/hd5YFz9eVApU2cfGgRia48nVFGNHovIatmgshyButMGRTia27fCdyRe1R7WS5qD6UQq8gGL9lZzqcU7R2t+TWnQjJTH73OaHU8ZUCAAVPRHpRHC08FlMy4P+kkICCmpqa0vj6WS7w2C0MVwhVBqNs15U5wnonzO73f6Nmg/WPSpTkLPhtoXm7zMvKLIIPkNjwqSGZN/CH/yuZHeQC/G+xMCfHbkKGddUm1jYPayJyVZFS3EZTZmwnfw0nwfAuNAHBWjWOL15wCByPVtiMyXPKgAAKQ+7AW3rdpcslVDnm0/ni5KdCOtnRLbJFsLHFki2EmRDUcgMVoU2aK0zUPEjJILdEStqUnhZolgtb+i85rxNfz65OZ/WaSOD1d1bEn3eYM9dh6GbKsfVF6y5USDjx6suDsyksEQmWt+jqWX9UTKDv1WcHC1m6gu4ulq6P+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 10:30:17PM +0100, David Hildenbrand (Arm) wrote:
> On 12/14/26 22:21, Michael S. Tsirkin wrote:
> > On Mon, Dec 14, 2026 at 08:55:27PM +0100, David Hildenbrand (Arm) wrote:
> >> On 12/14/26 20:39, David Hildenbrand (Arm) wrote:
> >>>
> >>> Let's fix it when somebody reports this as a real problem.
> >>>
> >>> NAK
> >>
> >> And just to clarify: primarily because I hate this fix and I don't have the
> >> capacity to think of something that would be clean. It's just not worth it.
> >>
> >> PageReported is stuff for the page allocator to handle, not some random other
> >> subsystems hacking around in page allocator metadata.
> > 
> > Oh I see. You think this can't be reproduced actually.
> > Let's see if I can reproduce the issue.
> 
> I am sure it can. It's just that *nobody cares*.
> 
> An AI found it. Nobody cares.
> 
> We have more important work to do than this.
> 
> -- 
> Cheers,
> 
> David

Alright. But here is the issue. With reporting it's just a perf problem.

But with my zeroing patches exactly same happens to the zeroed flag and
would become a correctness problem and that's a bigger issue, surely? We
are talking memory corruption and a minor information leak.

And if I clear the zeroing flag then hey let's clear the reported flag
as well?


Tell me, if I just add an API in mm along the lines of "prepare page for
hybernation" would that address the issue?

Then mm can do what it wants with page flags in there.



-- 
MST

