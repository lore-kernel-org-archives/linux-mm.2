Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 938D3606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 17:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Td/6/CEp
Received: by kanga.kvack.org (Postfix)
	id 6161B6B05B4; Mon, 14 Dec 2026 12:53:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A0226B05B5; Mon, 14 Dec 2026 12:53:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 442566B05B6; Mon, 14 Dec 2026 12:53:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 180F96B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:53:58 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id DD1C1804AA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:53:56 +0000 (UTC)
X-FDA: 85543336872.13.316095F
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf01.hostedemail.com (Postfix) with ESMTP id 62C9440008
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:53:54 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="Td/6/CEp";
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf01.hostedemail.com: domain of mst@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mst@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797270834;
	b=u7AiL04nHmauzgOovN/AdvkbyJIWGhe9Br9vyWog8ayfWomjb5ZzwSpZmK4hQyqTcOCT+5
	+lk+EtojrUyO9Ipp5rr5ZkW49/oLuTX9kI5GPrrjs6vFIj3clTGIZsVE1c+9yEZmzxVlH4
	QtBAqlv+wgC+rwygrE9xv1d4WU/3BvQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797270834;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h/D2QO0Fs7Y15o97lRo3PesozCibZjY2MWg/bGtbCcU=;
	b=oSIgPIwnSBVc+FhqhVjN3f6FGKwzeO/N1BtFJirkVLGNrzSqFXIebLUD9bHUc2HXVBpJuS
	1q7c6Gc7h4B2ZZErDEERUzsi3uGtFpNCzSqoLASiEJessWGRyPqb7wY1VMn0QKez9DLU1I
	BFyEcvDaHnM0AqT61UqvkYSJAnvhNOQ=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="Td/6/CEp";
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf01.hostedemail.com: domain of mst@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mst@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797270833;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=h/D2QO0Fs7Y15o97lRo3PesozCibZjY2MWg/bGtbCcU=;
	b=Td/6/CEpJlJaq/QWH1P5y2nNC2rqqvaQReNXSYzqfZ36bT4jbSkwyL0RXcr6nb1Gpi7Uea
	2YmJOQJT/CMEHIPnHZgF+R5ED8FNI8jwW2h5/H3D74lyBMrzAy74eU8gzSp8W+fuE+OtU5
	GfN9zLtAXMewrZXp+zsg8a2OTP1OTVc=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-101-4tYwoQlUP_ywDACMxGr_PA-1; Mon, 14 Dec 2026 17:53:50 +0000
X-MC-Unique: 4tYwoQlUP_ywDACMxGr_PA-1
X-Mimecast-MFC-AGG-ID: 4tYwoQlUP_ywDACMxGr_PA_1797270829
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48e0af48c18so2669944f8f.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:53:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270829; x=1797875629;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h/D2QO0Fs7Y15o97lRo3PesozCibZjY2MWg/bGtbCcU=;
        b=lg3UCwjoK0zK5gWGy4R1arOt33WFxEOIXFqgPeoEJg9gNNbak6d8aeC5pu1hK+yH0r
         UqHfLYSoLv26sfRSnQkjycRgwtf6rfvPWsnnHOrRKa9uzLe+NS+cH9Ja0pGOBGeJ7AVG
         lt6JxXzUJty6IS3dqHx321dj542HlRep+D7mp+SMOE7AHKXkt/FBKjT2oHGuzQc1x8Py
         8MDtr1XrRCNiz2w2wGd2ZL7tTTKYfqNfgzECzjVssnsZ6c3xO6ncSvSh7wii5g4N4ym+
         9oUmFlUWod8cpAJ1v6l2rgzJeTumlMbcPeyKz8mRq942ZWIPyMgXjIZ4U68ULmHSvPud
         E/oQ==
X-Forwarded-Encrypted: i=1; AL+hErG/7IPuteNC/GHXlezw/9bkPWfCuC7YCN0lTQyJO/vr2zVlTR44nCVEP9Ahfv/ua6PPWOJQTu4dBw==@kvack.org
X-Gm-Message-State: AB4q+uF4XuUgNWHU/PreIYTktHm8vNoLSrpgwa4W6q4FiNTWOwqKaBLL
	VAkaDXUwO5t7Am+oTKAshHrKCv799ZnDlHtpDuLE0rU/OMGjRPT1NBhs4UZG5p7ObkW3v1XV/an
	zquGQDveJCnXbDriw4XA2AG64x/MUI17yiFgAJJy80VEzt7NIN2KG
X-Gm-Gg: AZFdTZeFlcOhyNBXjdA9n48axx6FuEh/xe0jYz0d8HiHlAhwwmM0JxREEG3cL9tvYZ9
	jMzbRi4Uo11+CK5fEABVaL1O0/8/2+aNF97AGudL3W3s2tWdPTjg28UresY+gtpFidLnziaqBIr
	WT/NNdXKG63wIu+bNgObFIG3UxODpGd6nks2GI1LV3TuQyUYmvIV0fK9C6TzDFVbMvxSpMh8RpW
	J43gwiZW2eAToMCYcEEg5xlxWji3Xti2UGbcDfu7DuM4A13oZY3JEIKgilkO9mHXGZQ3D7J1WDS
	Hq+rqTWAhprYHKv4AM/ClHMcfp5Aq24M4DBPSxpNl/Uio14s+bADVmUDYDSm/4gDV8VS7OXyakR
	rDaM2iNEuClSPFdwpRBbpPPqtDZ9WzEiexRxYtGVsZQ==
X-Received: by 2002:a05:6000:29d3:b0:4e7:6093:3f33 with SMTP id ffacd0b85a97d-4e760933f6cmr4259955f8f.8.1797270828571;
        Mon, 14 Dec 2026 09:53:48 -0800 (PST)
X-Received: by 2002:a05:6000:29d3:b0:4e7:6093:3f33 with SMTP id ffacd0b85a97d-4e760933f6cmr4259909f8f.8.1797270828067;
        Mon, 14 Dec 2026 09:53:48 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2091c4sm12362806f8f.11.2026.12.14.09.53.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:53:47 -0800 (PST)
Date: Mon, 14 Dec 2026 12:53:42 -0500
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
Message-ID: <20261214125230-mutt-send-email-mst@kernel.org>
References: <ffe1dcb7e4c7975e072295af646c69d08f89090d.1796058103.git.mst@redhat.com>
 <CAJZ5v0jRD-KAFeH_RSneS9+hbm8K5h9koN7v8wbUG7-34f4f2Q@mail.gmail.com>
 <20261130155348-mutt-send-email-mst@kernel.org>
 <7b6ada93-5fc6-41d7-a6d5-afde4b0b550f@kernel.org>
 <20261214062615-mutt-send-email-mst@kernel.org>
 <edd4b732-9aef-4342-a2d7-53b76a7ec716@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <edd4b732-9aef-4342-a2d7-53b76a7ec716@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: K5i-QM3Heo4_F8_Gleg7HmPWUhOkS4zPwJbh5il1NCM_1797270829
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Stat-Signature: 9d83mxt896wdjx7e6wxy6mygzgd51r93
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 62C9440008
X-HE-Tag: 1797270834-112427
X-HE-Meta: U2FsdGVkX19y9AaPCjy722rrOnw/agjO+ci98osWXvwTwDoHSHujqmbYaQc4vkA7yJcVyPnDy83sraQWtjdTlPb1vqS9W7mZjeDpffZpPuhgOD7ZMfFCnBKWE/E0h/ouh1iAnjFa/ZwzrSaxUGxIEYTniJS1wI1KqFm5nEt4RGFmcUdMur2kY7CxjjzwV5LnCOEUVpvaFnvENOTZRAjGPxZJLNw6wK9cdz66ssvjWzaiWlcdG3rpF/taXMvaMrrZ7fsMYrGZDGq8D5w39JVh25aMCbnfvA+XNzc9JqsNuOjI8TYkX0Byuvvzbhyz7KF8plsmxZSffLI+Ft2VKV3WsRrnL0ez8E0311jGbp9sTVEzoP+poHPFmOmaE9Tu/r+ojp4YCoznfoElutLIvo11g3qyvQDrOt/ZtnMQsM7rEQmNEEx0UZfNgft8nPl603bheDmYdmv8wuEc55PG2WXPTDlDZ6lcMp7nB7TOyn2jr+bFFT2MAbLQ91JHKmrMA4Z3ABGZHI1e7Ld3tWiPhNmLiSeCM/lQ8dy22Se/rXbg1qloE/9+JsqReQIIwsvxMpHYFjjpwoOfKDdg4MyIrxvhc5/fILbmi+DUPvb2dPIZS4AcqvOirTmEE3oZlP0NU+4e8/mm9KxYybCDW7OQ61LJklFhNuq5kistIbCAFOQMi2TU4nR93urtbLvDxDhq+dwOCWsXEiBrUvW+BdcjlXVaPTzEzHBYir7Gxxw/cxrNX7uQcLOv3JmMRs1g3ukWLa4WCQ55MM/3SsZt1WJ8XZ/T6FEkmy+Hn/P0amKwk+4+4yxU4vDLZQPTlpNZttt7XAS4a3y259JL9YzUYrbzC6XMtmBcabs5BFisIeIufYg3VoUGdWbEGWlyyR3JHeWC64FbFY21gvavBGYvkX26hLjHXfvSVXYdpqWbzZnOrCJZg6Pd2ya//gCO5txUzeVBxIlT32ns3u9D2JyrPz6tuQs
 kjTmKJiQ
 41p/CSFDO8fTSM1woYQvW3Ee/gm0skQ4TP6rEyc7CFJkL7RIQX9d7ztz2Unye6BH+peXK8mk9X35jWJeT9usLtVUqCik7utnko5Ovrv5sRnS1rs/IfomVof+06xnjdq19E2q7gJpCCasqNagoiZQGffYf0/w5u704ARszuMTTZiGM/8WD+j7UPfvavMBc28shVLGysSPuJWkzb9yA9m5/3b6WbKMh1UQOk94ZOMgJSgylRrs55SE2scSUA9H/LI8R1QRPp/SO9I8BY/jl/ybXW27jye8uqslyCQ6q2uojTHPaG4gbmnAdGJsIjcQOY5mY3lfvGgNaGWydITUa9EHaGJy4w1s4AsTc80S3Wofiuv403JwXkWnH4L8c252rujTt74Kp7KsbDNwuabJLc7dDM5KpTxRd0NWdotfiIz1OOPphJ7qzI69jYCwzN6zEeSm33QYUAZZN+eTSgg/oYFvGPhLVqufGtov1gJXfJotv+leoRLpvr69dwl2Jenu4CMJ7EftVLjPDI+va+LBNPFpl/HpLSIoscs5aZC0P5GGZ9ubj/QFRnQ6Bn9ilWrczjsv3eeQyQMNiOdVlBUShyUQzvQ+/kdA9dtjyHqOojVOp47IzOhoFy6lT/DaSt1oa1ZoIM1+J0B/23dVs3Y/VcgWjTkO/drXlMEk/XwetZkFuwNUJjNNKu7EBK5iDtqcG9k4dV8ax67RXTGWOVBpmAfakUNHO+l0oya5E1gGIORnwl2UFCUgkjw0IVd8tZMCYjtwhj0X+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 03:10:16PM +0100, David Hildenbrand (Arm) wrote:
> On 12/14/26 12:27, Michael S. Tsirkin wrote:
> > On Tue, Dec 01, 2026 at 10:37:10AM +0100, David Hildenbrand (Arm) wrote:
> >> On 11/30/26 21:54, Michael S. Tsirkin wrote:
> >>>
> >>> Well there's presumably a point to reporting right?  Specifically, I'm
> >>> using it to free up host memory.  Currently, the host will not free this
> >>> memory, and it could.
> >>
> >> Hibernation in VMs is uncommon. Was this found by AI/code inspection or did
> >> someone run into an actual problem with this?
> > 
> > Inspection, from some code review. I think it's from sashiko, actually,
> > though I don't remember.
> 
> Okay, then there is no need to mess with this for now.
> 
> -- 
> Cheers,
> 
> David


Sorry what does for now mean? Users are unlikely to
discover the bug root cause, things are just a bit
slower for them. I'm not saying we need to
merge this urgently before the merge window, but I'd like
to see the fix in next.

-- 
MST

