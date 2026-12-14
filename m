Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4C77606A683
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 21:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DjAegXBb
Received: by kanga.kvack.org (Postfix)
	id E6F876B00EF; Mon, 14 Dec 2026 16:21:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E208C6B05B1; Mon, 14 Dec 2026 16:21:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D0F8E6B05B2; Mon, 14 Dec 2026 16:21:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 57CFD6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:21:46 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D11D3C01FF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:21:45 +0000 (UTC)
X-FDA: 85543860570.24.ABFCAA6
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf09.hostedemail.com (Postfix) with ESMTP id 76909140004
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:21:43 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=DjAegXBb;
	spf=pass (imf09.hostedemail.com: domain of mst@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797283303;
	b=xNtj/23fZJdz2R7EcByCDc5FGMwulhrAsM4C4eDeKOeDsgjYWKOJL04OW11VoLOfGVIfKG
	/SfOaSR6VO6PzYcyMHNNQHZhiqFeNUs4wrdHBGkBpnlqjd40w3NxMhON/M6M8IN87E7nyy
	yI4RXDcXEsh1oKT9BFSdn7DuKl3nxuU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797283303;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XZtEkZCNm7FdAQTZLIWHL9JXYK2Y9PCLAFxq1sT+N3w=;
	b=DhF5gWRfhDF6OMKeITaWTG3wqWaa1QERdQAPEEFIlDyRsK2Q3xswGp1XE8hXKpqmrBaJeC
	en9glCWRsLXlKMWG/A2L5kOtOFkwPDEa2GTnQI391yOd0krU+QiWrHYborfKZMh8X+DmoL
	MT4QUBij61Rpge7z1hzHJR1hrPvhYts=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=DjAegXBb;
	spf=pass (imf09.hostedemail.com: domain of mst@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797283302;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XZtEkZCNm7FdAQTZLIWHL9JXYK2Y9PCLAFxq1sT+N3w=;
	b=DjAegXBbeV+dTekpujvmWZS7gSm3LzA1xZjRsPmfUzVwYvtUt2y1wfcliRXYuTjCvYmUAV
	MW1PGRADyAUibLyAdVX+00STfLr8uFmLDyZED+UZ9dmcIpgSosHTa7M2o5TsTNzht8qFun
	CHYZTyRA45DOHK9u24mj+xvNO+J73js=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-325-9A7-AH7KOGemGcQrGSl_wg-1; Mon, 14 Dec 2026 21:21:40 +0000
X-MC-Unique: 9A7-AH7KOGemGcQrGSl_wg-1
X-Mimecast-MFC-AGG-ID: 9A7-AH7KOGemGcQrGSl_wg_1797283299
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4e8c2910d1cso31938f8f.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:21:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283299; x=1797888099;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XZtEkZCNm7FdAQTZLIWHL9JXYK2Y9PCLAFxq1sT+N3w=;
        b=zdjaQ86l0fD7KLR+In7T31Xiq6h/p+425gQgfzhBlLxo/L4fkjw2kgtEjQBwmsigGC
         5nv7cv9XxYS4UF/Y5ScI9d9I7mFELyF/Q15rf2wYUowco7rx2/FVs66twjp+Tt/8Ic+G
         jdt9Tu9g616Xgo5pjWgwL8ST/rbXXDHTNz2tobBotiYsWU9fCMck/9Ijx1pL3g6c5zU2
         AKXir5mQvr1aAZ5a6nShuEq8k1DUMnTfB0dwLyZRlzBjLyjgj//nmFSmnQA2nFzKlspP
         S/xyAfpB2tKKNKl1siqweHJiYRGz76LNrIXARFwXzstkePb4VT7jCUoCOn6FRhLyTvs4
         O9Lw==
X-Forwarded-Encrypted: i=1; AL+hErGPpeEJuuCq3JMDMNCahTJCTsJvDXeIMpsgkYNw4FIxmqSwV6+PBOL3yWskUCzyRXu+dBVNYT0Uvw==@kvack.org
X-Gm-Message-State: AB4q+uGz0niZ++cjNwLf0IQojAATDeC1+ULHaG2JX0+bnySdVPIZICaz
	meWjrt0Zz/0O5+dDJpnzbuZWrSsI8VBzCdb/y/Z/R2szGvNQ23UIySvSvsdgAvtzUC6mH2jNZPA
	nCiA4jRjocLByhuhzMdm/g47jnkhjbd/Wl3wGcVx+s3riHPLVLmlE
X-Gm-Gg: AZFdTZfLyNzAmYIqKCPeCO39NdC40BmG+XlFq33smZ67H82px4XvBbCRIgx3EolfD7c
	Gjw1yAlMaIEoCl6dIMLi4GTWudaiPENr0JW4vupsRekb4mOCVcDV2vxdGJFWhLCN7DN69dOTpLo
	KcW8cGWxMmybvY1XQbtYOob/qKFVhynCAsHbzSJ5BvkeqPvPNshUyeaiahEpubPW1NnVl+nrKOv
	D9hZxeYwRSK6yyl/Fq+GT+mnuCpy6e1uN0h5BAG77ZAQ5cBSHmSa8CjzhPYu7JGEiPRpAl3vrZ3
	WkgILwAa73GebBihVfi0RsBA/jkrxGSTBMeDx+cIaRl/A70PGGOGIwwNZAopWwTZ6Sqv5w/hKlt
	+uVYzUoxm9jKZJ40w2eQoAiy1Ekag7ZJ32H2DEI96ZA==
X-Received: by 2002:a05:6000:2dc3:b0:491:45bc:d69a with SMTP id ffacd0b85a97d-4e55abafab7mr12128860f8f.44.1797283299385;
        Mon, 14 Dec 2026 13:21:39 -0800 (PST)
X-Received: by 2002:a05:6000:2dc3:b0:491:45bc:d69a with SMTP id ffacd0b85a97d-4e55abafab7mr12128797f8f.44.1797283298763;
        Mon, 14 Dec 2026 13:21:38 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9043ac945sm458782f8f.38.2026.12.14.13.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:21:38 -0800 (PST)
Date: Mon, 14 Dec 2026 16:21:33 -0500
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
Message-ID: <20261214160746-mutt-send-email-mst@kernel.org>
References: <ffe1dcb7e4c7975e072295af646c69d08f89090d.1796058103.git.mst@redhat.com>
 <CAJZ5v0jRD-KAFeH_RSneS9+hbm8K5h9koN7v8wbUG7-34f4f2Q@mail.gmail.com>
 <20261130155348-mutt-send-email-mst@kernel.org>
 <7b6ada93-5fc6-41d7-a6d5-afde4b0b550f@kernel.org>
 <20261214062615-mutt-send-email-mst@kernel.org>
 <edd4b732-9aef-4342-a2d7-53b76a7ec716@kernel.org>
 <20261214125230-mutt-send-email-mst@kernel.org>
 <632c8f66-d614-4f62-90fd-4563bf48c4fb@kernel.org>
 <93b8f781-b259-4fd2-a1e4-73d5367411d7@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <93b8f781-b259-4fd2-a1e4-73d5367411d7@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 1XNgRgm_XRVuI3srnILQPswu30uTtkuFM59ISc61Djc_1797283299
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 76909140004
X-Rspam-User:
X-Stat-Signature: sfwxobnuzx6o3zw7sr9fgt68uqyd7bje
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797283303-895271
X-HE-Meta: U2FsdGVkX19Ank0egAb77xZraaEFCDSat0I4/IoLsTxFhnfncmH9h5TL3wUxUKBeaavVDgsTNLUy369UuNlHh4/w1Tztyfkir3KKVzqm8kVgiMsjzZnc5rwQSRhULmyPgme82HjqPqjB2rDFpG8JzEM3tPmxZln6VbFkyJohpS+1y/v6F7IbSRuqqQsFlf6H708zFxV8m6MUw0E8kCqSU2aNvxTi19fd4lwLZCuIDZNSx3JJT5x2oTKlAqZoa815kYnWzrqgcmm+xEYublEsa/3XzBaR5uWpGcDaTOPPFCM1ruQtJYXPpLGI2Wok6UaD+dEOijZ4VHG2JkoV0izdiAlSRLIkx01dXl6fxBW6kAEYYsXfq38+m+B7Q1iUEr6E5v6ybkI1zVGbGVMrzTDyDsJ9Npt2t5o1ZAj5x5bUmzIsqW8JXPoY/Le8/JAU4OVAjyjCBSLWVCMeqAX8l/G6LwOpJZ5rJNnWa10SmnDHxybr4YMte4QATonSFjy0nGK6If/yBa39Itjrj8zhnPJqie4A/D9z4PrR6wdIElThpTj8wZxWjQbsM3r39Ht7G/x2LjL2eqOFp36Ja0gVYSbbXsiKU9fw0cZKrBTSSGt4zSjMnGqoLMZxJBNVflsiWN3urJMzvQ3sRsZPnX0jCAgPMRbpUMlF/F9MX7EXnyY7Ni2zAYIluzcL6G8CzUqwBHLaCipiVcLSpD8nE7ZjOkaQWQPAZ4MIYYVgIry0++IYQXk5yEAOH84WdfTjRTPvQJ+8PqO+yWUJYcOaq+6ROyRlf6jBYeHXxq4vyN7OcrdaSAJk2EsEvBRcgvF17MytdE6hwr8PPP93A+nYpak/v4yZO92iJBlaO0DNXrPqKyEV6TV6G7aC/amCPHQfLDucHCpIEemv7GK9uVPhcEAHB9fpCkMDyumvmhqUqb1XZK3n3ibMsPvtDNg9JqXzT6jQqbT4kUq1E5ramSwTTtfra0O
 379dMg6Q
 DSUgZwbmH3Uio6y8jTDbgFNip1GebxDJVq4fL+hvWty4MBkUwNNFHI7v249X5I7HWtRwPzhxsre2hmbgrYEmSUdSpcxHPu7DBEGVWZ9sNrzI4vU2tCDf4CpW0zz+IyIAxSFjIQJNbXa/L7t6Xqo1wE3GZVrsDHgQM1F2Y/BibtvOD+EVr9mSGg1kIuUO2ZzW6bQgXEx0RomQJi8xQDjTzYJ/pTPGXnau72mRMlVNdFkYuBtt8qSzU/DFOeq4LyhaAoDMZA+JL7mytu3n1/hVEb13Bs77vYdQ4J2wJAGuztKKGy3gaxPEJEft1w2aPC2F73Ne2tmHzZWHQgb82gHChr0jKiLu14u1v9cfDzD1rZRs3d3wNJ+85tnVhbr9x5kwyt8GAvb4Gzi5LTSrsf/5CKm/zHgTXYQ3FjPwi+YDZNwMnD0sBO9MDZwPnATqc27CuD1SwSNM4071jHoX0lXTtQ1VNRdyLmGcMZW8oYlZaLZwHSErSruAVjgrixa5v0GmZpP3hzn5Np+7GVxQghnHNieULyh5tc+7y1uSCIBvDQs6FjM4ntOa3WmQroaWEthsXIyQyWfYhWblWq1qNd/xnNTUhLAlkRGXBbUL6Dr4MkufQUvgIkXjn3D+f02abJGlwLZlLlcKD39mBhOWMi/xwMDhr6VhM7q+CFWp+VFVYQP8qimqcArBypKE/jVIeXIfZ0YQ0NB0xU6oKOLzlR4IKVKcclPeNssNP0wWGGkQS6i1KxTPSh5IY78Wy2hPysXWFdtTY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 08:55:27PM +0100, David Hildenbrand (Arm) wrote:
> On 12/14/26 20:39, David Hildenbrand (Arm) wrote:
> > On 12/14/26 18:53, Michael S. Tsirkin wrote:
> >> On Mon, Dec 14, 2026 at 03:10:16PM +0100, David Hildenbrand (Arm) wrote:
> >>>
> >>> Okay, then there is no need to mess with this for now.
> >>>
> >>> -- 
> >>> Cheers,
> >>>
> >>> David
> >>
> >>
> >> Sorry what does for now mean? Users are unlikely to
> >> discover the bug root cause, things are just a bit
> >> slower for them. I'm not saying we need to
> >> merge this urgently before the merge window, but I'd like
> >> to see the fix in next.
> > 
> > Let's fix it when somebody reports this as a real problem.
> > 
> > NAK
> 
> And just to clarify: primarily because I hate this fix and I don't have the
> capacity to think of something that would be clean. It's just not worth it.
> 
> PageReported is stuff for the page allocator to handle, not some random other
> subsystems hacking around in page allocator metadata.

Oh I see. You think this can't be reproduced actually.
Let's see if I can reproduce the issue.


> -- 
> Cheers,
> 
> David

