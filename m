Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3DE77606A33E
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=idaSi/lX
Received: by kanga.kvack.org (Postfix)
	id 58D426B05E5; Thu,  3 Dec 2026 13:26:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 564736B05E9; Thu,  3 Dec 2026 13:26:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4A1666B05EA; Thu,  3 Dec 2026 13:26:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 20FB16B05E5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:26:58 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AA2BA80740
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:26:57 +0000 (UTC)
X-FDA: 85503503274.02.5F8A1F1
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	by imf21.hostedemail.com (Postfix) with ESMTP id DBBB41C000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:26:55 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="idaSi/lX";
	spf=pass (imf21.hostedemail.com: domain of 3brQRawkKCH0ubsvotbivhpphmf.dpnmjovy-nnlwbdl.psh@flex--tarunsahu.bounces.google.com designates 209.85.221.71 as permitted sender) smtp.mailfrom=3brQRawkKCH0ubsvotbivhpphmf.dpnmjovy-nnlwbdl.psh@flex--tarunsahu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796322416;
	b=j2XLe4dwmjrwGDEJ4hxbW2pWcLwuZKSX81dwwcqRo0J1sytUqFkJPHko2d16kBu93CzS7d
	/5X+IRKAXIOnGWd8WL95p69il0KJgaptZC3bYLQVTB7GwqmZO+pu6QIo2g3C2BcDHhlozN
	CWMRGO4wZkdKAj9enlBqpINRli/LfX8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796322416;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mvDJ4eBVE2HO8VRrQZnMKX6ipreCNaZ92Ao9d46hd8A=;
	b=ab9dowWjnSjW7Jy2CbXFu5j9U4PTgZCZ+7etTJVyKsOf5tQM0OV4OQ2XY2pOaFmyl8obIu
	Bo/zEwSBQdWCkWkgWYS1sCcw5tL3wFzukf1WdlRhM0vtgWP3ojgcvqUP62h1NrhRwtUkcF
	nYMlcBRL1jT4PnnJCEo3u3x1nAePnU4=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="idaSi/lX";
	spf=pass (imf21.hostedemail.com: domain of 3brQRawkKCH0ubsvotbivhpphmf.dpnmjovy-nnlwbdl.psh@flex--tarunsahu.bounces.google.com designates 209.85.221.71 as permitted sender) smtp.mailfrom=3brQRawkKCH0ubsvotbivhpphmf.dpnmjovy-nnlwbdl.psh@flex--tarunsahu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4bbc86e1eb0so128280f8f.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 10:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796322414; x=1796927214; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mvDJ4eBVE2HO8VRrQZnMKX6ipreCNaZ92Ao9d46hd8A=;
        b=idaSi/lXXDvfcYz3CIMeVkh+QRIj6thNJw9Bf6rWeMadXlsPGEVvVMnbOOg1tp/s/w
         XbCMKderdfsTYFsb6jKIbmrN5U4ZFV/hrZdAx8du3kSyuMA/CCQiqWaz3wuOda88z4rN
         4IzfCNJk6OljegZom1SyrRMeVuRMz8rWFet+Ddy5Yl2PSXvUWxI2uePZtSRwN3qxMinp
         KrMeAFRNOcZkNZXzEpvOHc/UD+D+d5M4xKSwTU56BQxlO1NfoQGlfaU/xwrO7IYftyms
         nx7cdwgW3jJEuH84Og1wHdcFmPdiU3aTJ+jfAzRnoQ8uACbLqZxiYLGkiIJxwktP884n
         xtOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322414; x=1796927214;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mvDJ4eBVE2HO8VRrQZnMKX6ipreCNaZ92Ao9d46hd8A=;
        b=B51CPJd4PwQ/x8OcrWU3DfbZ+7yT5AlCO5kls7sXXWAnG9x4vAkGBiritKx1FHr0kK
         HbR7fnvNkLeVM8QthWPn1O9eLJZgJb0l9xmPECFLZ2Nw84nduawAfEe2bBHw6/cYZTdL
         f1Vku5aE0WW0wopWK9m/rT92g8LxAJuSuLRdUACMnOExluQLRsOpAuAUFK2+Lmhpt53x
         6basiMKtqb8hPdtUCaGtU1mfGj2KEcOlZVLU+l2pgzcyzDuGjqLLSW8veOxRS2eIl737
         N9/rNCwLva+Xq1IYRVduEXqhzD8vyr5iG4+yCjtXezT0lpGK/Z+jV3mPveR2/ybdBH1Q
         BvVw==
X-Forwarded-Encrypted: i=1; AL+hErFDNw/314iLaPbNdtFoKZR6pIlPCA0irGfQN8wOZs4HQPbhYXtVbEFxHfF82Isi+IS8zWOcODlalw==@kvack.org
X-Gm-Message-State: APuU4Z/eRnMsXbWx2312jUfPUqmJ7CqjMwEk9jrgrBNQZpMEtkq5QqHq
	F1r0LM13LbWDvMW325RF4RaDW7GAKiS2DZWd/N7FkGHOvhrt+mjRGSFs23Hv1XwRVdWFlVh1BUH
	q+QRZ00eT1WrcLqmJRg==
X-Received: from wrhm4.prod.google.com ([2002:a05:6000:1804:b0:4b8:1610:67ea])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:adf:e014:0:10b0:48f:bcdf:6f7d with SMTP id ffacd0b85a97d-4abb3c37b20mr66869884f8f.34.1796322414143;
 Thu, 03 Dec 2026 10:26:54 -0800 (PST)
Date: Thu, 03 Dec 2026 18:26:53 +0000
In-Reply-To: <20261115203413.eaa54fcba43adc22@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-15-tarunsahu@google.com>
 <20261115203413.eaa54fcba43adc22@chrisdown.name>
Message-ID: <9huza4mmnrte.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 14/19] liveupdate: Add feature header to struct luo_flb_ser
From: tarunsahu@google.com
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, 
	maz@kernel.org, will@kernel.org, David Matlack <dmatlack@google.com>, 
	Alexander Graf <graf@amazon.com>, seanjc@google.com, jgg@nvidia.com, loganodell@google.com, 
	arnd@arndb.de, dwmw2@infradead.org, baolu.lu@linux.intel.com, 
	Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, alex@shazbot.org, 
	gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, 
	kvmarm@lists.linux.dev, linux-pci@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, kvm@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	skhawaja@google.com, sagis@google.com, linux-arch@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: DBBB41C000C
X-Rspamd-Server: rspam03
X-Stat-Signature: epzpr9149sfzcyusc5pybjbphrq5x9j4
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796322415-440387
X-HE-Meta: U2FsdGVkX19L5tnw4ilpQNk75FLI8BH8bhv2XUEMa9sAPsDfWU0TsuvyI7HmQZFGHnItkymhrRV3/iM3aqyCuCmXYF4X5CnbVuYmi4WMiGSWXJNPDHg8aEDyeuhJIMLDXbPXq1ytth5OjDkSoCydBmzuyQNTFmkLA+aXfKx/lWwjEVw/A4j/iBsU13PHCTW0nZK/f5wUcFgVxvIKoYYdRjKKSfz3lpHDhB3yB5Qriz0rzKw4GxEkxtBqOWEfiHduFgKe0/VJBEdaEc9w3Rzd2W+6e+CegwN9/5yRhh/TniaFnKAfOfF0knMuiE1jDyQJ4jhU/ZO2XNX4KrMGzzdEjidv1MgYD1UToWF6d+x7+PqE9TVvY6W8iTJo4QddiQzUyzPwg3rwkAiLwXf4tGBQo24EKEvBiJR2vAD2YuGRl+HkiXDlMvexSezuRPLasnGcNHqWaXbG+WItOcWRpMTVOSdoJma22Ydyyr92PMj8Yd73wuX3yvPLIEMPAiOIAnPHlUXou6GRWzL+f7fZqo575GyFF+UiDoik4DLbI14frU7XN+ZwlCUeIVNwyGXCOq/3iSOF3MWGQOpvHpZEf21RhuP4bqxFa9fDdDnLvRvl6JV3E5vCZTeJQ4TJ6PfP+mAPZpQT2mb6TMFzs9GqUvlAdEIpP+4BffcXCE6r4xruxk7z8rJoYIb5BcKtr73+4ijW24m8n/LbzMLtCQqUOx2T9EfhyP+JastM6dzyn8Q47aSlLVzV60SY27oog9QTLT5CcWUY0cnGxQ1Eh5rDsP9YXaRgHZ64uaa8jktIL/QL93IVOORn/PPhDpWEhhh/7R4pA01d0tGpTBQEs3lYKqlgU8JqAk/nVofuTEpnS2fwagKWVZA2/DYojaNZD4G26VL7JRJaBdioiJhTT5COIvwA9EgNG/bFKK7NwhyPAt77xpPtUCDQ2VrP2i1Y4UMYpsDTV2j9cgNMBzmCJULMu9t
 Ye78xCD/
 XxsH5m2Cg3GGCKE0sHi0wD3EdX4G6hgVqnmx2GnwIS/9BYlQEgvqTI5uxEmA+TEq47jvuFjeY4lwa0Be78xYts2Kpjh/ZDEFS8nDJSABxXwBa+jxB7s6jTIoWdfnNNFPjNWoBZan4f1SIZbhe7HNSV22PgrZKDcVQc4f6aXS5S2LRLBcwC5TfnRx9oIz7v/sMHh31RYTUsSpZ+4F91UTfilpoo/fJFvlFVNaXpTLCfX0+qSvAJ/XwBGeoosUCzE5g+dXLN2I1j4QqEf63bItzA99zEX5EuIhWSJD6XcbPVHY5I2YhTRHD+HQ95S+kEfFflkyLRAF4iGcBtPUxTcUCGTjXaI+EJqWECDiT5tnOuxRt9pXraTTsA2srJL4XejHpTYMs3NqNt953fa6q7JgFMmbizNA/ZXZ8yN1Wr7T5A3gDetlfuBj3GH6ByZR5w33Fb4aIVilsWwQUDEygkaN/SdgmZjuNeOO43zZcdV2FRhQaQPrxnF8sXEGmEwaT2/MtpKfEou5Fx/HazNX3mURSiJSHeFDA9cMY63QLkLHcone+4ZBnXNVwS0Z0VuZJvH11gMcETqtRb0QJM3Yacs/QNnx5ixAj0v99mete9uyS8zxR/9CxxgfeWs48PU65qjcL9jIF7USfRCuy0YVWC4aTkX7TjncenztkYWPrpaD3ylN5NknWIOip3nmiq4WiOcJzs1nUYwtqflLuWpiYwY563nnvF28hPiI/4A2HPzRYf7QI2ZHVlatXSv784TWH/YaVc0A7ORkbporBp5Unlk9npmEg0uuEkN96oy/tYi3a0XBlYKo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Chris Down <chris@chrisdown.name> writes:

> Hi Tarun,
>
> Tarun Sahu writes:
>>+	for (u64 i = 0; i < fh->header_ser->count;
>>+	     i++, fhdr = (void *)fhdr + fhdr->size) {
>>+		struct luo_flb_ser *ser;
>>+
>>+		err = kho_ser_validate(fhdr, luo_flb_ser);
>>+		if (err)
>>+			return err;
>
> I think there's a problem with returning this error as it is. For an
> unknown required feature kho_ser_validate() returns -EOPNOTSUPP, but
> callers of liveupdate_flb_get_incoming() already take -EOPNOTSUPP to mean
> that live update is disabled. pci_liveupdate_flb_get_incoming() returns
> NULL for it, so instead of panicking, PCI carries on as if nothing was
> preserved, even though those devices may still be doing DMA.

That's good point. After looking at the error tabe, Does -EPROTO sounds
good when kho_ser_validate fails?

>
>  From a quick test with an outgoing kernel hacked to set an unknown
> required bit on its luo_flb_ser entries, that is what happens after the
> kexec, in that the PCI FLB is never retrieved and boot carries on.
>
> Could you validate the entries once in luo_flb_setup_incoming() instead?
> They are all written with the same header by luo_flb_serialize(), so
> there's no need to check them on every lookup. Going by the code, a
> failure there would panic through luo_restore_fail(), like a bad
> luo_flb_header_ser already does. If the per-entry headers end up going
> away as David suggested, then this check goes away with them, of course.
>
As per the recent decision, collection entries will not have their own
header instead they will rely on their parents header. And this
validation per entry will be dropped.

Thanks
Tarun

> Thanks!
>
> Chris

